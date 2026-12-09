-- ============================================================================
--  AgroSoft - Responsable, destino y observaciones de las cosechas
--  Proyecto formativo SENA - Juan David Perdomo Valencia
-- ============================================================================
--  QUE HACE
--    Las cosechas de prueba quedaron sin responsable, destino ni
--    observaciones (salen con "—" en la tabla del cultivo). Este script:
--      responsable   -> el nombre completo de juandavidpv2006@gmail.com
--      destino       -> "Venta" si algo de la cosecha se vendio,
--                       "Almacenamiento" si sigue todo en bodega
--      observaciones -> una nota segun el producto y la calidad
--    Solo llena lo que esta vacio: no cambia lo que ya se haya escrito.
--
--  COMO SE CORRE (PowerShell, en la carpeta del backend, con Docker arriba)
--    Get-Content -Raw -Encoding UTF8 database\seed\21-cosechas-responsable.sql |
--      docker exec -i Agrosoft_DB sh -c 'psql -U "$POSTGRES_USER" -d "$POSTGRES_DB"'
-- ============================================================================
BEGIN;

UPDATE lotes_produccion lp
SET responsable = COALESCE(NULLIF(lp.responsable, ''), (
        SELECT TRIM(u.nombre || ' ' || COALESCE(u.apellido, ''))
        FROM usuarios u WHERE LOWER(u.correo) = 'juandavidpv2006@gmail.com' LIMIT 1
    )),
    destino = COALESCE(NULLIF(lp.destino, ''),
        CASE WHEN lp.stock_disponible_kg < lp.cantidad_kg THEN 'Venta' ELSE 'Almacenamiento' END),
    observaciones = COALESCE(NULLIF(lp.observaciones, ''),
        CASE
            WHEN p.nombre ILIKE 'cafe%'     THEN 'Cafe secado al 11 % de humedad, grano parejo.'
            WHEN p.nombre ILIKE 'aguacate%' THEN 'Fruta de buen calibre, sin golpes. Se recogio en la manana.'
            WHEN p.nombre ILIKE 'mora%'     THEN 'Recogida en canastillas, fruta pinton y madura.'
            WHEN p.nombre ILIKE 'lulo%'     THEN 'Calibre comercial, se descartaron frutos con espinas danadas.'
            WHEN p.nombre ILIKE 'platano%'  THEN 'Racimos seleccionados, se dejaron en sombra para el transporte.'
            ELSE 'Cosecha sin novedades.'
        END
        || CASE lp.calidad WHEN 'B' THEN ' Calidad segunda por tamano.' WHEN 'C' THEN ' Calidad tercera.' ELSE '' END),
    updated_at = NOW()
FROM productos_agro p
WHERE p.id = lp.producto_agro_id
  AND lp.deleted_at IS NULL
  AND (lp.responsable IS NULL OR lp.responsable = ''
       OR lp.destino IS NULL OR lp.destino = ''
       OR lp.observaciones IS NULL OR lp.observaciones = '');

COMMIT;

-- Comprobacion
SELECT lp.id, p.nombre AS producto, lp.cantidad_kg AS kg, lp.responsable, lp.destino, lp.observaciones
FROM lotes_produccion lp JOIN productos_agro p ON p.id = lp.producto_agro_id
WHERE lp.deleted_at IS NULL
ORDER BY lp.id;
