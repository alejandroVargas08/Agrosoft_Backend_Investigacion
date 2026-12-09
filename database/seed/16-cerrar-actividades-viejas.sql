-- ============================================================================
--  AgroSoft - Cerrar las actividades de prueba que quedaron vencidas
--  Proyecto formativo SENA - Juan David Perdomo Valencia
-- ============================================================================
--  QUE HACE
--    Las actividades del seed 02 se crearon con fechas relativas al dia en
--    que se corrio. Semanas despues siguen "Pendiente" o "En_progreso" y la
--    pantalla de Alertas las muestra como vencidas hace 25 a 49 dias.
--    Este script marca como Completada toda actividad abierta cuya fecha
--    haya pasado hace mas de 7 dias, y le pone el costo de mano de obra.
--
--  QUE NO TOCA
--    Las vencidas de esta semana (siguen avisando), las asignaciones de los
--    aprendices ni nada fuera de la tabla actividades.
--
--  COMO SE CORRE (PowerShell, en la carpeta del backend, con Docker arriba)
--    Get-Content -Raw -Encoding UTF8 database\seed\16-cerrar-actividades-viejas.sql |
--      docker exec -i Agrosoft_DB sh -c 'psql -U "$POSTGRES_USER" -d "$POSTGRES_DB"'
--    Se puede correr las veces que haga falta.
-- ============================================================================

-- La base guarda las fechas sin zona horaria y el backend las lee en hora de
-- Colombia. Sin esto, NOW() saldria en UTC y todo quedaria 5 horas adelantado.
SET timezone = 'America/Bogota';
BEGIN;

-- Lo que se va a cerrar
SELECT id, nombre, fecha, estado
FROM actividades
WHERE deleted_at IS NULL
  AND estado IN ('Pendiente', 'En_progreso')
  AND fecha < CURRENT_DATE - 7
ORDER BY fecha;

UPDATE actividades
SET estado = 'Completada',
    "costoManoObra" = COALESCE("costoManoObra", horas_actividad * precio_hora_actividad),
    updated_at = NOW()
WHERE deleted_at IS NULL
  AND estado IN ('Pendiente', 'En_progreso')
  AND fecha < CURRENT_DATE - 7;

COMMIT;
