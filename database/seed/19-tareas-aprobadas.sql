-- ============================================================================
--  AgroSoft - Historial de tareas aprobadas para los aprendices
--  Proyecto formativo SENA - Juan David Perdomo Valencia
-- ============================================================================
--  QUE HACE
--    Crea 8 actividades ya completadas de los ultimos dos meses y se las
--    deja APROBADAS a cada aprendiz, con sus horas y el comentario del
--    instructor. Suma 8 tareas aprobadas y 48 horas por aprendiz, para ver
--    llenos el Perfil ("Mi resumen"), Mis Tareas > Aprobadas y el contador de
--    horas del Inicio.
--
--  REQUISITO
--    Los lotes y cultivos del seed 02.
--
--  COMO SE CORRE (PowerShell, en la carpeta del backend, con Docker arriba)
--    Get-Content -Raw -Encoding UTF8 database\seed\19-tareas-aprobadas.sql |
--      docker exec -i Agrosoft_DB sh -c 'psql -U "$POSTGRES_USER" -d "$POSTGRES_DB"'
--    Solo corre una vez: si ya se corrio, avisa y no hace nada.
-- ============================================================================

-- La base guarda las fechas sin zona horaria y el backend las lee en hora de
-- Colombia. Sin esto, NOW() saldria en UTC y todo quedaria 5 horas adelantado.
SET timezone = 'America/Bogota';

DO $$
DECLARE
    v_instructor int;
    v_l1 int; v_l2 int; v_l3 int;
    v_s1 int; v_s2 int; v_s3 int;
    v_c_cafe int; v_c_mora int; v_c_lulo int; v_c_agua int;
    v_act int;
    v_apr int;
    v_n_apr int := 0;
    r record;
BEGIN
    IF EXISTS (SELECT 1 FROM actividades WHERE nombre = 'Deshije de platano y aguacate') THEN
        RAISE NOTICE 'Este script ya se corrio antes. No se agrego nada.';
        RETURN;
    END IF;

    SELECT id INTO v_instructor FROM usuarios WHERE LOWER(correo) = 'carlos12@gmail.com' AND eliminado_en IS NULL;
    IF v_instructor IS NULL THEN
        SELECT u.id INTO v_instructor FROM usuarios u JOIN roles r ON r.id = u.rol_id
         WHERE r.nombre = 'Instructor' AND u.eliminado_en IS NULL ORDER BY u.id LIMIT 1;
    END IF;
    IF v_instructor IS NULL THEN
        SELECT MIN(id) INTO v_instructor FROM usuarios WHERE eliminado_en IS NULL;
    END IF;

    SELECT id INTO v_l1 FROM lotes WHERE nombre = 'Lote La Esperanza' ORDER BY id LIMIT 1;
    SELECT id INTO v_l2 FROM lotes WHERE nombre = 'Lote El Mirador'   ORDER BY id LIMIT 1;
    SELECT id INTO v_l3 FROM lotes WHERE nombre = 'Lote Los Naranjos' ORDER BY id LIMIT 1;
    SELECT id INTO v_s1 FROM sublotes WHERE nombre = 'La Esperanza - Cafe Alto' ORDER BY id LIMIT 1;
    SELECT id INTO v_s2 FROM sublotes WHERE nombre = 'La Esperanza - Mora'      ORDER BY id LIMIT 1;
    SELECT id INTO v_s3 FROM sublotes WHERE nombre = 'El Mirador - Lulo'        ORDER BY id LIMIT 1;
    SELECT id INTO v_c_cafe FROM cultivos WHERE "nombreCultivo" = 'Cafe Castillo'    ORDER BY id LIMIT 1;
    SELECT id INTO v_c_mora FROM cultivos WHERE "nombreCultivo" = 'Mora de Castilla' ORDER BY id LIMIT 1;
    SELECT id INTO v_c_lulo FROM cultivos WHERE "nombreCultivo" = 'Lulo La Selva'    ORDER BY id LIMIT 1;
    SELECT id INTO v_c_agua FROM cultivos WHERE "nombreCultivo" = 'Aguacate Hass'    ORDER BY id LIMIT 1;

    IF v_l1 IS NULL OR v_l2 IS NULL OR v_l3 IS NULL OR v_c_cafe IS NULL
       OR v_c_mora IS NULL OR v_c_lulo IS NULL OR v_c_agua IS NULL THEN
        RAISE EXCEPTION 'Faltan lotes o cultivos del seed 02.';
    END IF;

    -- nombre, tipo, subtipo, lote, sublote, cultivo, hace cuantos dias, horas, comentario aprendiz, comentario instructor
    FOR r IN
        SELECT * FROM (VALUES
            ('Deshije de platano y aguacate', 'Labor cultural', 'Deshije', v_l3, NULL::int, v_c_agua, 58, 5,
             'Deshije terminado en todo el borde oriental.', 'Bien hecho, dejaste el hijo correcto.'),
            ('Fertilizacion de mora - segunda aplicacion', 'Fertilizacion', 'Edafica', v_l1, v_s2, v_c_mora, 51, 6,
             'Aplicados 80 g por planta.', 'Dosis correcta. Aprobada.'),
            ('Instalacion de trampas para broca', 'Fitosanitario', 'Trampeo', v_l1, v_s1, v_c_cafe, 45, 4,
             'Instaladas 28 trampas con alcohol-metanol.', 'Buena distribucion de las trampas.'),
            ('Recoleccion de cafe - primer pase', 'Cosecha', 'Recoleccion', v_l1, v_s1, v_c_cafe, 38, 8,
             'Recolectados 150 kg de cafe cereza.', 'Aprobada. Poco grano verde.'),
            ('Limpieza de canales de riego', 'Riego', 'Mantenimiento', v_l2, v_s3, v_c_lulo, 31, 5,
             'Canales limpios y sin fugas.', 'Aprobada.'),
            ('Tutorado de plantas de lulo', 'Labor cultural', 'Tutorado', v_l2, v_s3, v_c_lulo, 24, 6,
             'Tutorado 90 plantas con estaca y fibra.', 'Muy ordenado, buen trabajo.'),
            ('Recoleccion de cafe - segundo pase', 'Cosecha', 'Recoleccion', v_l1, v_s1, v_c_cafe, 19, 8,
             'Recolectados 210 kg de cafe cereza.', 'Aprobada. Grano bien seleccionado.'),
            ('Aplicacion de cal en aguacate', 'Fertilizacion', 'Enmienda', v_l3, NULL::int, v_c_agua, 15, 6,
             'Aplicada cal dolomita alrededor de 120 arboles.', 'Aprobada.')
        ) AS t(nombre, tipo, subtipo, lote, sublote, cultivo, dias, horas, com_apr, com_ins)
    LOOP
        INSERT INTO actividades (nombre, tipo, subtipo, lote_id, sub_lote_id, cultivo_id, fecha, horas_actividad,
                precio_hora_actividad, descripcion, creado_por_usuario_id, estado, "costoManoObra")
        VALUES (r.nombre, r.tipo, r.subtipo, r.lote, r.sublote, r.cultivo, CURRENT_DATE - r.dias, r.horas, 8000,
                r.com_apr, v_instructor, 'Completada', r.horas * 8000)
        RETURNING id INTO v_act;

        FOR v_apr IN
            SELECT u.id FROM usuarios u JOIN roles ro ON ro.id = u.rol_id
             WHERE ro.nombre = 'Aprendiz' AND u.eliminado_en IS NULL
        LOOP
            INSERT INTO actividad_asignaciones (actividad_id, aprendiz_id, asignado_por_id, estado, fecha_limite,
                    horas_trabajadas, comentario_aprendiz, comentario_instructor,
                    iniciada_en, entregada_en, revisada_en, revisada_por_id)
            VALUES (v_act, v_apr, v_instructor, 'APROBADA', CURRENT_DATE - r.dias + 2, r.horas,
                    r.com_apr, r.com_ins,
                    NOW() - make_interval(days => r.dias), NOW() - make_interval(days => r.dias - 1),
                    NOW() - make_interval(days => r.dias - 2), v_instructor);
        END LOOP;
    END LOOP;

    SELECT COUNT(*) INTO v_n_apr FROM usuarios u JOIN roles ro ON ro.id = u.rol_id
     WHERE ro.nombre = 'Aprendiz' AND u.eliminado_en IS NULL;
    RAISE NOTICE 'Listo: 8 tareas aprobadas y 48 horas para cada uno de los % aprendices.', v_n_apr;
END
$$;

-- Comprobacion: aprobadas y horas por aprendiz
SELECT u.correo,
       COUNT(a.id) FILTER (WHERE a.estado = 'APROBADA')  AS aprobadas,
       COALESCE(SUM(a.horas_trabajadas), 0)::text || 'h' AS horas
FROM usuarios u
JOIN roles r ON r.id = u.rol_id AND r.nombre = 'Aprendiz'
LEFT JOIN actividad_asignaciones a ON a.aprendiz_id = u.id AND a.eliminado_en IS NULL
WHERE u.eliminado_en IS NULL
GROUP BY u.correo
ORDER BY u.correo;
