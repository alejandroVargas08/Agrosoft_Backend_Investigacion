-- ============================================================================
--  AgroSoft - Llenar el detalle de las actividades
--  Proyecto formativo SENA - Juan David Perdomo Valencia
-- ============================================================================
--  QUE HACE
--    Las pestanas del detalle de cada actividad salian vacias. Para cada
--    actividad que todavia no tenga datos en esa pestana, agrega:
--
--      Responsables     -> los aprendices asignados (o el primer aprendiz),
--                          con las horas y el precio hora de la actividad
--      Insumos          -> segun el tipo: fertilizacion DAP, fitosanitario
--                          Mancozeb, siembra y labores abono organico
--      Herramientas     -> labores y cosecha: tijera de podar; desyerba,
--                          plateo y deshije: guadana
--      Insumos usados   -> en las completadas, lo mismo que se planeo
--      Uso de herramientas (depreciacion) -> en las completadas
--      Evidencias       -> en las completadas, una nota de lo que se hizo;
--                          las de cafe llevan la foto que ya esta en
--                          uploads/evidencias
--      Historial        -> en las completadas, el cambio de estado
--
--    No descuenta stock del inventario: es informacion de muestra.
--
--  COMO SE CORRE (PowerShell, en la carpeta del backend, con Docker arriba)
--    Get-Content -Raw -Encoding UTF8 database\seed\22-detalle-actividades.sql |
--      docker exec -i Agrosoft_DB sh -c 'psql -U "$POSTGRES_USER" -d "$POSTGRES_DB"'
--    Se puede correr las veces que haga falta: solo llena lo que esta vacio.
-- ============================================================================

-- La base guarda las fechas sin zona horaria y el backend las lee en hora de
-- Colombia. Sin esto, NOW() saldria en UTC y todo quedaria 5 horas adelantado.
SET timezone = 'America/Bogota';

BEGIN;

-- Las actividades, con su clase de trabajo deducida del tipo y el subtipo
CREATE TEMP TABLE _act ON COMMIT DROP AS
SELECT a.*,
       LOWER(a.tipo || ' ' || COALESCE(a.subtipo, '')) AS texto,
       (a.estado = 'Completada') AS hecha
FROM actividades a
WHERE a.deleted_at IS NULL;

-- Los insumos y herramientas de la finca (seed 02)
CREATE TEMP TABLE _ins ON COMMIT DROP AS
SELECT
    (SELECT id FROM insumos WHERE nombre LIKE 'Fertilizante DAP%'   AND deleted_at IS NULL ORDER BY id LIMIT 1) AS dap,
    (SELECT id FROM insumos WHERE nombre LIKE 'Fungicida Mancozeb%' AND deleted_at IS NULL ORDER BY id LIMIT 1) AS mancozeb,
    (SELECT id FROM insumos WHERE nombre LIKE 'Abono organico%'     AND deleted_at IS NULL ORDER BY id LIMIT 1) AS abono,
    (SELECT id FROM insumos WHERE nombre LIKE 'Tijera de podar%'    AND deleted_at IS NULL ORDER BY id LIMIT 1) AS tijera,
    (SELECT id FROM insumos WHERE nombre LIKE 'Guadana%'            AND deleted_at IS NULL ORDER BY id LIMIT 1) AS guadana;

-- Que insumo y cuanto lleva cada actividad
CREATE TEMP TABLE _plan_ins ON COMMIT DROP AS
SELECT x.id AS actividad_id, x.insumo_id, x.cantidad
FROM (
    SELECT a.id,
        CASE
            WHEN a.texto LIKE '%fertiliz%' OR a.texto LIKE '%enmienda%' THEN i.dap
            WHEN a.texto LIKE '%fitosanit%' OR a.texto LIKE '%fungic%' OR a.texto LIKE '%trampeo%' THEN i.mancozeb
            WHEN a.texto LIKE '%siembra%' OR a.texto LIKE '%plateo%' OR a.texto LIKE '%tutorado%' THEN i.abono
        END AS insumo_id,
        CASE
            WHEN a.texto LIKE '%fertiliz%' OR a.texto LIKE '%enmienda%' THEN 25 + (a.id % 4) * 5      -- kg
            WHEN a.texto LIKE '%fitosanit%' OR a.texto LIKE '%fungic%' OR a.texto LIKE '%trampeo%' THEN 400 + (a.id % 3) * 100  -- ml
            ELSE 20 + (a.id % 3) * 10                                                                 -- kg
        END AS cantidad
    FROM _act a CROSS JOIN _ins i
) x
WHERE x.insumo_id IS NOT NULL;

-- Que herramienta usa cada actividad
CREATE TEMP TABLE _plan_her ON COMMIT DROP AS
SELECT x.id AS actividad_id, x.insumo_id, x.horas, x.fecha, x.hecha
FROM (
    SELECT a.id, a.horas_actividad AS horas, a.fecha, a.hecha,
        CASE
            WHEN a.texto LIKE '%desyerba%' OR a.texto LIKE '%plateo%' OR a.texto LIKE '%deshije%' THEN i.guadana
            WHEN a.texto LIKE '%poda%' OR a.texto LIKE '%labor%' OR a.texto LIKE '%cosecha%' OR a.texto LIKE '%recolec%' THEN i.tijera
        END AS insumo_id
    FROM _act a CROSS JOIN _ins i
) x
WHERE x.insumo_id IS NOT NULL;

-- 1. Responsables: los aprendices asignados; si no hay, el primer aprendiz
INSERT INTO actividades_responsables ("actividadId", "usuarioId", horas, "precioHora", costo, created_at, updated_at)
SELECT a.id, r.usuario_id, a.horas_actividad, a.precio_hora_actividad,
       a.horas_actividad * a.precio_hora_actividad, NOW(), NOW()
FROM _act a
CROSS JOIN LATERAL (
    SELECT DISTINCT aa.aprendiz_id AS usuario_id
    FROM actividad_asignaciones aa
    WHERE aa.actividad_id = a.id AND aa.eliminado_en IS NULL
    UNION
    SELECT u.id FROM usuarios u JOIN roles ro ON ro.id = u.rol_id
    WHERE ro.nombre = 'Aprendiz' AND u.eliminado_en IS NULL
      AND NOT EXISTS (SELECT 1 FROM actividad_asignaciones aa2
                      WHERE aa2.actividad_id = a.id AND aa2.eliminado_en IS NULL)
      AND u.id = (SELECT MIN(u2.id) FROM usuarios u2 JOIN roles r2 ON r2.id = u2.rol_id
                  WHERE r2.nombre = 'Aprendiz' AND u2.eliminado_en IS NULL)
) r
WHERE NOT EXISTS (SELECT 1 FROM actividades_responsables x
                  WHERE x."actividadId" = a.id AND x.deleted_at IS NULL);

-- 2. Insumos planeados
INSERT INTO actividad_insumos (actividad_id, insumo_id, cantidad_usada, unidad, costo_unitario, costo_total, created_at, updated_at)
SELECT p.actividad_id, p.insumo_id, p.cantidad, ins.unidad_uso, ins.precio_unitario_uso,
       p.cantidad * ins.precio_unitario_uso, NOW(), NOW()
FROM _plan_ins p JOIN insumos ins ON ins.id = p.insumo_id
WHERE NOT EXISTS (SELECT 1 FROM actividad_insumos x
                  WHERE x.actividad_id = p.actividad_id AND x.deleted_at IS NULL);

-- 3. Insumos usados (solo en las completadas)
INSERT INTO actividades_insumos_uso ("actividadId", "insumoId", "cantidadUso", "costoUnitarioUso", "costoTotal", created_at, updated_at)
SELECT p.actividad_id, p.insumo_id, p.cantidad, ins.precio_unitario_uso,
       p.cantidad * ins.precio_unitario_uso, NOW(), NOW()
FROM _plan_ins p
JOIN insumos ins ON ins.id = p.insumo_id
JOIN _act a ON a.id = p.actividad_id AND a.hecha
WHERE NOT EXISTS (SELECT 1 FROM actividades_insumos_uso x
                  WHERE x."actividadId" = p.actividad_id AND x.deleted_at IS NULL);

-- 4. Herramientas planeadas
INSERT INTO actividades_herramientas ("actividadId", "insumoId", "horasEstimadas", created_at, updated_at)
SELECT h.actividad_id, h.insumo_id, h.horas, NOW(), NOW()
FROM _plan_her h
WHERE NOT EXISTS (SELECT 1 FROM actividades_herramientas x
                  WHERE x."actividadId" = h.actividad_id AND x.deleted_at IS NULL);

-- 5. Uso de herramientas con su depreciacion (solo en las completadas)
--    depreciacion por hora = (costo de adquisicion - valor residual) / vida util
INSERT INTO usos_herramientas ("actividadId", "insumoId", "horasUsadas", "depreciacionGenerada",
                               "valorLibrosAntes", "valorLibrosDespues", "fechaUso", created_at, updated_at)
SELECT h.actividad_id, h.insumo_id, h.horas,
       ROUND((h.horas * (COALESCE(ins.costo_adquisicion, 0) - COALESCE(ins.valor_residual, 0))
              / NULLIF(ins.vida_util_horas, 0))::numeric, 0),
       COALESCE(ins.costo_adquisicion, 0) - COALESCE(ins.depreciacion_acumulada, 0),
       COALESCE(ins.costo_adquisicion, 0) - COALESCE(ins.depreciacion_acumulada, 0)
           - ROUND((h.horas * (COALESCE(ins.costo_adquisicion, 0) - COALESCE(ins.valor_residual, 0))
                    / NULLIF(ins.vida_util_horas, 0))::numeric, 0),
       h.fecha, NOW(), NOW()
FROM _plan_her h JOIN insumos ins ON ins.id = h.insumo_id
WHERE h.hecha
  AND NOT EXISTS (SELECT 1 FROM usos_herramientas x
                  WHERE x."actividadId" = h.actividad_id AND x.deleted_at IS NULL);

-- 6. Evidencias (solo en las completadas)
INSERT INTO actividades_evidencias ("actividadId", descripcion, imagenes, created_at, updated_at)
SELECT a.id,
       CASE
           WHEN a.texto LIKE '%cosecha%' OR a.texto LIKE '%recolec%' THEN 'Cosecha terminada. Fruta seleccionada y pesada en la bodega.'
           WHEN a.texto LIKE '%fertiliz%' OR a.texto LIKE '%enmienda%' THEN 'Aplicacion terminada en todo el sublote, dosis segun la recomendacion.'
           WHEN a.texto LIKE '%fitosanit%' OR a.texto LIKE '%trampeo%' THEN 'Tratamiento aplicado. Se marcaron las plantas para revisarlas en 15 dias.'
           WHEN a.texto LIKE '%riego%' THEN 'Sistema revisado: sin fugas y con goteros destapados.'
           WHEN a.texto LIKE '%monitoreo%' OR a.texto LIKE '%muestreo%' THEN 'Muestreo terminado. Se adjunta la planilla con los conteos.'
           ELSE 'Labor terminada en el area asignada.'
       END,
       CASE WHEN a.cultivo_id IN (SELECT id FROM cultivos WHERE "nombreCultivo" ILIKE 'cafe%')
            THEN ARRAY['/uploads/evidencias/act4-1795445386868-ea40ce8a.jpg']
            ELSE '{}'::text[] END,
       a.fecha::timestamp + TIME '16:30', a.fecha::timestamp + TIME '16:30'
FROM _act a
WHERE a.hecha
  AND NOT EXISTS (SELECT 1 FROM actividades_evidencias x
                  WHERE x."actividadId" = a.id AND x.deleted_at IS NULL);

-- 7. Historial: el cambio de estado de las completadas
INSERT INTO actividad_historial ("actividadId", "cultivoId", "usuarioId", motivo, cambios, fecha)
SELECT a.id, a.cultivo_id, a.creado_por_usuario_id,
       'La actividad se termino y se marco como completada.',
       json_build_object('estado', json_build_object('anterior', 'Pendiente', 'nuevo', 'Completada')),
       a.fecha::timestamp + TIME '17:00'
FROM _act a
WHERE a.hecha
  AND NOT EXISTS (SELECT 1 FROM actividad_historial x WHERE x."actividadId" = a.id);

COMMIT;

-- Comprobacion: cuantas actividades tienen algo en cada pestana
SELECT
    (SELECT COUNT(*) FROM actividades WHERE deleted_at IS NULL)                                          AS actividades,
    (SELECT COUNT(DISTINCT "actividadId") FROM actividades_responsables WHERE deleted_at IS NULL)       AS con_responsables,
    (SELECT COUNT(DISTINCT actividad_id)  FROM actividad_insumos        WHERE deleted_at IS NULL)       AS con_insumos,
    (SELECT COUNT(DISTINCT "actividadId") FROM actividades_herramientas WHERE deleted_at IS NULL)       AS con_herramientas,
    (SELECT COUNT(DISTINCT "actividadId") FROM actividades_insumos_uso  WHERE deleted_at IS NULL)       AS con_insumos_usados,
    (SELECT COUNT(DISTINCT "actividadId") FROM actividades_evidencias   WHERE deleted_at IS NULL)       AS con_evidencias,
    (SELECT COUNT(DISTINCT "actividadId") FROM actividad_historial)                                     AS con_historial;
