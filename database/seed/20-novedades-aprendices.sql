-- ============================================================================
--  AgroSoft - Novedades reportadas por los aprendices
--  Proyecto formativo SENA - Juan David Perdomo Valencia
-- ============================================================================
--  QUE HACE
--    Le agrega a cada aprendiz 8 novedades de las ultimas semanas, de los
--    cuatro tipos (insumo bajo, herramienta danada, problema de cultivo y
--    otro), con urgencia baja, media y alta, y en los tres estados:
--    3 pendientes, 4 atendidas con la respuesta del instructor y 1 descartada.
--    Asi se ven llenas "Mis Novedades" del aprendiz y la bandeja del instructor.
--
--  COMO SE CORRE (PowerShell, en la carpeta del backend, con Docker arriba)
--    Get-Content -Raw -Encoding UTF8 database\seed\20-novedades-aprendices.sql |
--      docker exec -i Agrosoft_DB sh -c 'psql -U "$POSTGRES_USER" -d "$POSTGRES_DB"'
--    Solo agrega una vez por aprendiz: si ya las tiene, no las repite.
-- ============================================================================

-- La base guarda las fechas sin zona horaria y el backend las lee en hora de
-- Colombia. Sin esto, NOW() saldria en UTC y todo quedaria 5 horas adelantado.
SET timezone = 'America/Bogota';

DO $$
DECLARE
    v_instructor int;
    v_apr int;
    v_n int := 0;
    v_dap int; v_mancozeb int; v_abono int;
    v_act_goteros int; v_act_mora int; v_act_cafe int;
BEGIN
    SELECT id INTO v_instructor FROM usuarios WHERE LOWER(correo) = 'carlos12@gmail.com' AND eliminado_en IS NULL;
    IF v_instructor IS NULL THEN
        SELECT u.id INTO v_instructor FROM usuarios u JOIN roles r ON r.id = u.rol_id
         WHERE r.nombre = 'Instructor' AND u.eliminado_en IS NULL ORDER BY u.id LIMIT 1;
    END IF;

    -- Insumos y actividades a los que se refieren (si no existen, quedan en NULL)
    SELECT id INTO v_dap      FROM insumos WHERE nombre LIKE 'Fertilizante DAP%'   ORDER BY id LIMIT 1;
    SELECT id INTO v_mancozeb FROM insumos WHERE nombre LIKE 'Fungicida Mancozeb%' ORDER BY id LIMIT 1;
    SELECT id INTO v_abono    FROM insumos WHERE nombre LIKE 'Abono organico%'     ORDER BY id LIMIT 1;
    SELECT id INTO v_act_goteros FROM actividades WHERE nombre = 'Revision de goteros en El Mirador' ORDER BY id DESC LIMIT 1;
    SELECT id INTO v_act_mora    FROM actividades WHERE nombre = 'Cosecha de mora'                   ORDER BY id DESC LIMIT 1;
    SELECT id INTO v_act_cafe    FROM actividades WHERE nombre = 'Monitoreo de broca en cafe'        ORDER BY id DESC LIMIT 1;

    FOR v_apr IN
        SELECT u.id FROM usuarios u JOIN roles r ON r.id = u.rol_id
         WHERE r.nombre = 'Aprendiz' AND u.eliminado_en IS NULL
    LOOP
        CONTINUE WHEN EXISTS (SELECT 1 FROM novedades WHERE reportada_por_usuario_id = v_apr
                               AND descripcion LIKE 'Las canastillas de cosecha%');

        INSERT INTO novedades (tipo, urgencia, estado, descripcion, reportada_por_usuario_id, actividad_id, insumo_id,
                nombre_herramienta, respuesta_instructor, respondida_por_usuario_id, respondida_en, created_at, updated_at)
        VALUES
            -- Pendientes
            ('otro', 'medium', 'pendiente',
             'Las canastillas de cosecha estan rotas, no alcanzan para la cosecha de mora de manana.',
             v_apr, v_act_mora, NULL, NULL, NULL, NULL, NULL,
             NOW() - INTERVAL '3 hours', NOW() - INTERVAL '3 hours'),
            ('problema_cultivo', 'high', 'pendiente',
             'Varias plantas de mora tienen frutos con manchas oscuras y hundidas. Parece antracnosis.',
             v_apr, v_act_mora, NULL, NULL, NULL, NULL, NULL,
             NOW() - INTERVAL '1 day', NOW() - INTERVAL '1 day'),
            ('insumo_bajo', 'low', 'pendiente',
             'Quedan pocos bultos de DAP en la bodega principal para la proxima fertilizacion.',
             v_apr, NULL, v_dap, NULL, NULL, NULL, NULL,
             NOW() - INTERVAL '2 days', NOW() - INTERVAL '2 days'),

            -- Atendidas
            ('herramienta_danada', 'high', 'atendida',
             'La bomba de espalda pierde liquido por la manguera, no se puede fumigar con seguridad.',
             v_apr, NULL, NULL, 'Bomba de espalda 20 L',
             'Se cambio el empaque y la manguera. Ya se puede usar, revisala antes de cargarla.',
             v_instructor, NOW() - INTERVAL '4 days', NOW() - INTERVAL '5 days', NOW() - INTERVAL '4 days'),
            ('problema_cultivo', 'medium', 'atendida',
             'Encontre frutos de cafe perforados en el sublote alto, cerca de las trampas.',
             v_apr, v_act_cafe, NULL, NULL,
             'Bien visto. Es broca: aumentamos las trampas y programamos el control biologico.',
             v_instructor, NOW() - INTERVAL '8 days', NOW() - INTERVAL '9 days', NOW() - INTERVAL '8 days'),
            ('insumo_bajo', 'high', 'atendida',
             'Se acabo el fungicida Mancozeb y falta tratar la mitad del lote de mora.',
             v_apr, NULL, v_mancozeb, NULL,
             'Ya se hizo el pedido a Distriagro, llega el jueves. Mientras tanto prioriza las plantas mas afectadas.',
             v_instructor, NOW() - INTERVAL '12 days', NOW() - INTERVAL '13 days', NOW() - INTERVAL '12 days'),
            ('otro', 'low', 'atendida',
             'Una gotera en la bodega de campo esta mojando los costales de abono.',
             v_apr, v_act_goteros, v_abono, NULL,
             'Se movieron los costales a la estiba alta y el techo se arregla esta semana.',
             v_instructor, NOW() - INTERVAL '18 days', NOW() - INTERVAL '20 days', NOW() - INTERVAL '18 days'),

            -- Descartada
            ('herramienta_danada', 'low', 'descartada',
             'La tijera de podar esta dura para cerrar.',
             v_apr, NULL, NULL, 'Tijera de podar Felco 2',
             'Solo le faltaba aceite en el resorte, ya quedo bien. No hace falta cambiarla.',
             v_instructor, NOW() - INTERVAL '24 days', NOW() - INTERVAL '25 days', NOW() - INTERVAL '24 days');

        v_n := v_n + 1;
    END LOOP;

    RAISE NOTICE 'Listo: 8 novedades para % aprendiz(es).', v_n;
END
$$;

-- Comprobacion: novedades por aprendiz y estado
SELECT u.correo,
       COUNT(n.id) FILTER (WHERE n.estado = 'pendiente')  AS pendientes,
       COUNT(n.id) FILTER (WHERE n.estado = 'atendida')   AS atendidas,
       COUNT(n.id) FILTER (WHERE n.estado = 'descartada') AS descartadas
FROM usuarios u
JOIN roles r ON r.id = u.rol_id AND r.nombre = 'Aprendiz'
LEFT JOIN novedades n ON n.reportada_por_usuario_id = u.id AND n.deleted_at IS NULL
WHERE u.eliminado_en IS NULL
GROUP BY u.correo
ORDER BY u.correo;
