-- ============================================================================
--  AgroSoft - Ponerle lecturas recientes a las estaciones IoT
--  Proyecto formativo SENA - Juan David Perdomo Valencia
-- ============================================================================
--  QUE HACE
--    Las lecturas del seed 06 quedan con la fecha del dia en que se corrio.
--    Pasados unos dias, la grafica del detalle dice "no registro lecturas en
--    las ultimas 24h". Este script rellena, cada 30 minutos, desde la ultima
--    lectura de cada sensor (o desde hace 7 dias) hasta ahora, con la misma
--    curva de dia y noche del seed 06.
--
--  QUE NO TOCA
--    No borra nada. No cambia el ultimo valor que muestran las tarjetas, solo
--    la hora de la ultima medicion. Las estaciones desconectadas siguen sin
--    reportar.
--
--  COMO SE CORRE (PowerShell, en la carpeta del backend, con Docker arriba)
--    Get-Content -Raw -Encoding UTF8 database\seed\15-lecturas-recientes.sql |
--      docker exec -i Agrosoft_DB sh -c 'psql -U "$POSTGRES_USER" -d "$POSTGRES_DB"'
--    Se puede correr cuando haga falta: solo agrega lo que falta hasta ahora.
-- ============================================================================

-- La base guarda las fechas sin zona horaria y el backend las lee en hora de
-- Colombia. Sin esto, NOW() saldria en UTC y todo quedaria 5 horas adelantado.
SET timezone = 'America/Bogota';
BEGIN;

INSERT INTO sensor_lecturas (sensor_id, valor, fecha_lectura, unidad)
SELECT
    s.id,
    GREATEST(0, ROUND(
        CASE
            WHEN t.nombre LIKE 'Temperatura%' THEN 18 + 16 * c.curva_dia + (random() - 0.5)
            WHEN t.nombre LIKE 'Humedad%'     THEN 78 - 40 * c.curva_dia + (random() - 0.5) * 2
            WHEN t.nombre LIKE 'Indice UV%'   THEN 9 * c.curva_sol
            WHEN t.nombre LIKE 'Luminosidad%' THEN
                CASE WHEN c.curva_sol > 0 THEN 91000 * c.curva_sol + (random() - 0.5) * 1500 ELSE 0 END
            ELSE 4.9 + (random() - 0.5) * 0.2
        END::numeric,
        CASE WHEN t.nombre LIKE 'Temperatura%' OR t.nombre LIKE 'pH%' THEN 1 ELSE 0 END
    ))::text,
    c.momento,
    COALESCE(NULLIF(t.unidad, ''), '')
FROM sensores s
JOIN tipos_sensores t ON t.id = s.tipo_sensor_id
CROSS JOIN LATERAL (
    SELECT GREATEST(
               COALESCE((SELECT MAX(l.fecha_lectura) FROM sensor_lecturas l WHERE l.sensor_id = s.id),
                        NOW() - INTERVAL '7 days'),
               NOW() - INTERVAL '7 days'
           ) + INTERVAL '30 minutes' AS desde
) d
CROSS JOIN LATERAL (
    SELECT
        momento,
        GREATEST(0, sin(pi() * (EXTRACT(hour FROM momento) + EXTRACT(minute FROM momento) / 60.0 - 6) / 13)) AS curva_sol,
        GREATEST(0, sin(pi() * (EXTRACT(hour FROM momento) + EXTRACT(minute FROM momento) / 60.0 - 5) / 15)) AS curva_dia
    FROM generate_series(d.desde, NOW(), INTERVAL '30 minutes') AS momento
) c
WHERE s.estado_conexion = 'conectado';

UPDATE sensores
SET ultima_medicion = NOW() - INTERVAL '2 minutes',
    ultima_vista_en = NOW() - INTERVAL '2 minutes'
WHERE estado_conexion = 'conectado';

COMMIT;

-- Comprobacion: lecturas de las ultimas 24 horas por sensor
SELECT s.nombre_sensor AS sensor, COUNT(l.fecha_lectura) AS "lecturas 24h"
FROM sensores s
LEFT JOIN sensor_lecturas l ON l.sensor_id = s.id AND l.fecha_lectura >= NOW() - INTERVAL '24 hours'
GROUP BY s.nombre_sensor
ORDER BY s.nombre_sensor;
