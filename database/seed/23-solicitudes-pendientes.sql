-- ============================================================================
--  AgroSoft - Solicitudes de acceso pendientes (para ver la pantalla llena)
--  Proyecto formativo SENA - Juan David Perdomo Valencia
-- ============================================================================
--  QUE HACE
--    Crea 4 personas de prueba que pidieron cuenta y esperan al administrador:
--    3 instructores (con las fichas que dicen tener a cargo) y 1 administrador
--    (con cargo y motivo). Quedan en estado 'pendiente', igual que si se
--    hubieran registrado desde la pantalla de Registro.
--
--    Los correos son @agrosoft.test, un dominio que no existe: son cuentas de
--    prueba. Si se aprueban, la contrasena es Instructor123 (el mismo hash de
--    la cuenta de prueba del instructor).
--
--  COMO SE CORRE (PowerShell, en la carpeta del backend, con Docker arriba)
--    Get-Content -Raw -Encoding UTF8 database\seed\23-solicitudes-pendientes.sql |
--      docker exec -i Agrosoft_DB sh -c 'psql -U "$POSTGRES_USER" -d "$POSTGRES_DB"'
--    No duplica: si el correo ya existe, se salta esa persona.
-- ============================================================================

-- La base guarda las fechas sin zona horaria y el backend las lee en hora de
-- Colombia. Sin esto, NOW() saldria en UTC y todo quedaria 5 horas adelantado.
SET timezone = 'America/Bogota';

DO $$
DECLARE
    v_rol_ins int;
    v_rol_adm int;
    v_hash text := '$2b$10$sn90gQ38hO25DVUZdePPMeDpFDFiCO5PUcTw4lw.K1wlpf1lkZvuW';
    v_fichas int[];
    r record;
    v_n int := 0;
BEGIN
    SELECT id INTO v_rol_ins FROM roles WHERE nombre = 'Instructor';
    SELECT id INTO v_rol_adm FROM roles WHERE nombre = 'Administrador';
    IF v_rol_ins IS NULL OR v_rol_adm IS NULL THEN
        RAISE EXCEPTION 'Faltan los roles Instructor o Administrador.';
    END IF;

    SELECT array_agg(id ORDER BY id) INTO v_fichas FROM programas_formacion;
    v_fichas := COALESCE(v_fichas, '{}');

    FOR r IN
        SELECT * FROM (VALUES
            ('Laura Marcela', U&'G\00F3mez Restrepo', '1083912045', '3157784120', 'laura.gomez@agrosoft.test',
             'Instructor', NULL::text, NULL::text, v_fichas[1:2], 2),
            (U&'Andr\00E9s Felipe', U&'Mu\00F1oz Cer\00F3n', '1080345671', '3204417852', 'andres.munoz@agrosoft.test',
             'Instructor', NULL, NULL, v_fichas[3:3], 1),
            ('Diana Patricia', 'Rojas Ortiz', '36285914', '3112093348', 'diana.rojas@agrosoft.test',
             'Instructor', NULL, NULL, '{}'::int[], 0),
            (U&'Jorge Eli\00E9cer', 'Paredes Gil', '12273658', '3186650241', 'jorge.paredes@agrosoft.test',
             'Administrador', U&'Coordinador acad\00E9mico del centro',
             U&'Necesito administrar las fichas y aprobar a los instructores nuevos del programa de caf\00E9.',
             '{}'::int[], 0)
        ) AS t(nombre, apellido, identificacion, telefono, correo, rol, cargo, motivo, fichas, dias)
    LOOP
        CONTINUE WHEN EXISTS (SELECT 1 FROM usuarios WHERE LOWER(correo) = LOWER(r.correo))
                   OR EXISTS (SELECT 1 FROM usuarios WHERE identificacion = r.identificacion);

        INSERT INTO usuarios (nombre, apellido, identificacion, telefono, correo, contrasena_hash,
                              estado, rol_id, solicitud_registro, creado_en, actualizado_en)
        VALUES (r.nombre, r.apellido, r.identificacion, r.telefono, r.correo, v_hash,
                'pendiente',
                CASE r.rol WHEN 'Administrador' THEN v_rol_adm ELSE v_rol_ins END,
                jsonb_build_object(
                    'rolSolicitado', r.rol,
                    'cargo', r.cargo,
                    'motivo', r.motivo,
                    'fichasACargo', to_jsonb(COALESCE(r.fichas, '{}'::int[])),
                    'solicitadoEn', to_char((NOW() - make_interval(days => r.dias, hours => 3)) AT TIME ZONE 'America/Bogota' AT TIME ZONE 'UTC', 'YYYY-MM-DD"T"HH24:MI:SS"Z"'),
                    'resueltoEn', NULL,
                    'motivoRechazo', NULL
                ),
                NOW() - make_interval(days => r.dias, hours => 3),
                NOW() - make_interval(days => r.dias, hours => 3));
        v_n := v_n + 1;
    END LOOP;

    RAISE NOTICE 'Listo: % solicitud(es) nuevas.', v_n;
END
$$;

-- Comprobacion
SELECT nombre || ' ' || apellido AS persona, correo,
       solicitud_registro->>'rolSolicitado' AS pide,
       solicitud_registro->'fichasACargo' AS fichas, creado_en
FROM usuarios
WHERE estado = 'pendiente' AND eliminado_en IS NULL
ORDER BY creado_en;
