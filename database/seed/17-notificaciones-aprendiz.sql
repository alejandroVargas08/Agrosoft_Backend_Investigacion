-- ============================================================================
--  AgroSoft - 10 notificaciones para cada aprendiz
--  Proyecto formativo SENA - Juan David Perdomo Valencia
-- ============================================================================
--  QUE HACE
--    Le agrega a CADA usuario con rol Aprendiz diez notificaciones de las
--    ultimas dos semanas (5 sin leer, 5 leidas), para ver la campana y la
--    pantalla de Notificaciones llenas. El sistema solo emite el tipo 'tarea'.
--
--  COMO SE CORRE (PowerShell, en la carpeta del backend, con Docker arriba)
--    Get-Content -Raw -Encoding UTF8 database\seed\17-notificaciones-aprendiz.sql |
--      docker exec -i Agrosoft_DB sh -c 'psql -U "$POSTGRES_USER" -d "$POSTGRES_DB"'
--    Solo agrega una vez: si ya estan, no las repite.
-- ============================================================================

-- La base guarda las fechas sin zona horaria y el backend las lee en hora de
-- Colombia. Sin esto, NOW() saldria en UTC y todo quedaria 5 horas adelantado.
SET timezone = 'America/Bogota';
DO $$
DECLARE
    v_aprendiz int;
    v_n int := 0;
BEGIN
    FOR v_aprendiz IN
        SELECT u.id FROM usuarios u JOIN roles r ON r.id = u.rol_id
         WHERE r.nombre = 'Aprendiz' AND u.eliminado_en IS NULL
    LOOP
        CONTINUE WHEN EXISTS (SELECT 1 FROM notificaciones
                               WHERE usuario_id = v_aprendiz AND titulo = 'Recordatorio: tarea por vencer');
        INSERT INTO notificaciones (usuario_id, titulo, mensaje, tipo, leida, creado_en) VALUES
            (v_aprendiz, 'Recordatorio: tarea por vencer',
             '"Aplicacion foliar en lulo" vence manana. Recuerda entregarla con evidencias.', 'tarea', false, NOW() - INTERVAL '10 minutes'),
            (v_aprendiz, 'Nueva tarea asignada',
             'Te asignaron "Muestreo de suelo para analisis" en el Lote Los Naranjos.', 'tarea', false, NOW() - INTERVAL '45 minutes'),
            (v_aprendiz, 'Comentario del instructor',
             'Tu instructor dejo un comentario en "Control de antracnosis en mora".', 'tarea', false, NOW() - INTERVAL '2 hours'),
            (v_aprendiz, 'Entrega recibida',
             'Tu instructor recibio "Monitoreo de broca en cafe" y la esta revisando.', 'tarea', false, NOW() - INTERVAL '5 hours'),
            (v_aprendiz, 'Cambio de fecha',
             'La fecha limite de "Cosecha de mora" se movio dos dias.', 'tarea', false, NOW() - INTERVAL '20 hours'),
            (v_aprendiz, 'Tarea aprobada',
             'Tu instructor aprobo "Poda de formacion en aguacate". Sumaste 6 horas.', 'tarea', true, NOW() - INTERVAL '2 days'),
            (v_aprendiz, 'Novedad atendida',
             'Tu instructor respondio tu reporte sobre la guadana.', 'tarea', true, NOW() - INTERVAL '3 days'),
            (v_aprendiz, 'Nueva tarea asignada',
             'Te asignaron "Revision de goteros en El Mirador".', 'tarea', true, NOW() - INTERVAL '5 days'),
            (v_aprendiz, 'Tarea aprobada',
             'Tu instructor aprobo "Recoleccion de cafe - tercer pase". Sumaste 8 horas.', 'tarea', true, NOW() - INTERVAL '9 days'),
            (v_aprendiz, 'Bienvenido a la ficha',
             'Ya haces parte de la ficha de tu instructor. Aqui veras tus tareas y avisos.', 'tarea', true, NOW() - INTERVAL '14 days');

        v_n := v_n + 1;
    END LOOP;

    RAISE NOTICE 'Listo: 10 notificaciones para % aprendiz(es).', v_n;
END
$$;

SELECT u.correo, COUNT(n.id) AS total, COUNT(n.id) FILTER (WHERE NOT n.leida) AS sin_leer
FROM usuarios u
JOIN roles r ON r.id = u.rol_id AND r.nombre = 'Aprendiz'
LEFT JOIN notificaciones n ON n.usuario_id = u.id AND n.eliminado_en IS NULL
WHERE u.eliminado_en IS NULL
GROUP BY u.correo
ORDER BY u.correo;
