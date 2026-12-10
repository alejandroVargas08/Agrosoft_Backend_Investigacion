-- ============================================================================
--  AgroSoft - 20 solicitudes de acceso pendientes mas
--  Proyecto formativo SENA - Juan David Perdomo Valencia
-- ============================================================================
--  QUE HACE
--    Crea 20 personas de prueba que piden cuenta: 16 instructores (con 0, 1 o
--    2 fichas a cargo) y 4 administradores (con cargo y motivo), repartidas en
--    los ultimos 10 dias. Quedan 'pendiente', como si se hubieran registrado.
--    Correos @agrosoft.test (dominio que no existe). Contrasena si se
--    aprueban: Instructor123.
--
--    Escrito solo en ASCII (tildes como U&'\00E1') para que PowerShell 5 no
--    las cambie por "?".
--
--  COMO SE CORRE (PowerShell, en la carpeta del backend, con Docker arriba)
--    Get-Content -Raw -Encoding UTF8 database\seed\25-veinte-solicitudes.sql |
--      docker exec -i Agrosoft_DB sh -c 'psql -U "$POSTGRES_USER" -d "$POSTGRES_DB"'
--    No duplica: si el correo o la cedula ya existen, se salta esa persona.
-- ============================================================================

SET timezone = 'America/Bogota';

DO $$
DECLARE
    v_rol_ins int;
    v_rol_adm int;
    v_hash text := '$2b$10$sn90gQ38hO25DVUZdePPMeDpFDFiCO5PUcTw4lw.K1wlpf1lkZvuW';
    v_fichas int[];
    v_mis int[];
    r record;
    v_n int := 0;
    v_i int := 0;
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
            ('Carolina', U&'Berm\00FAdez Salas', '1080400000', '3110000000', 'carolina.bermudez@agrosoft.test', 'Instructor', NULL, NULL, 2, 0),
            (U&'Sebasti\00E1n', U&'C\00E1rdenas Polo', '1080407919', '3110373591', 'sebastian.cardenas@agrosoft.test', 'Instructor', NULL, NULL, 1, 1),
            ('Valentina', 'Ospina Trujillo', '1080415838', '3110747182', 'valentina.ospina@agrosoft.test', 'Instructor', NULL, NULL, 0, 2),
            ('Mauricio', 'Quintero Lasso', '1080423757', '3111120773', 'mauricio.quintero@agrosoft.test', 'Administrador', U&'Coordinador de formaci\00F3n profesional', U&'Necesito aprobar a los instructores nuevos y revisar los reportes de producci\00F3n.', 0, 3),
            ('Natalia', U&'Hern\00E1ndez Vargas', '1080431676', '3111494364', 'natalia.hernandez@agrosoft.test', 'Instructor', NULL, NULL, 2, 4),
            (U&'Juli\00E1n David', U&'Ram\00EDrez Losada', '1080439595', '3111867955', 'julian.ramirez@agrosoft.test', 'Instructor', NULL, NULL, 1, 5),
            ('Paola Andrea', U&'Casta\00F1o Rivas', '1080447514', '3112241546', 'paola.castano@agrosoft.test', 'Instructor', NULL, NULL, 0, 6),
            (U&'H\00E9ctor Fabio', U&'Melo Guzm\00E1n', '1080455433', '3112615137', 'hector.melo@agrosoft.test', 'Administrador', U&'L\00EDder de la unidad productiva de caf\00E9', 'Voy a administrar los sensores y los usuarios de la granja del centro.', 0, 7),
            ('Luisa Fernanda', U&'S\00E1nchez Ibarra', '1080463352', '3112988728', 'luisa.sanchez@agrosoft.test', 'Instructor', NULL, NULL, 2, 8),
            ('Cristian Camilo', U&'Ortiz Pe\00F1a', '1080471271', '3113362319', 'cristian.ortiz@agrosoft.test', 'Instructor', NULL, NULL, 1, 9),
            (U&'Mar\00EDa Jos\00E9', U&'Valencia Qui\00F1ones', '1080479190', '3113735910', 'maria.valencia@agrosoft.test', 'Instructor', NULL, NULL, 0, 0),
            (U&'\00D3scar Iv\00E1n', 'Lozano Murcia', '1080487109', '3114109501', 'oscar.lozano@agrosoft.test', 'Instructor', NULL, NULL, 1, 1),
            ('Daniela', U&'Pati\00F1o Correa', '1080495028', '3114483092', 'daniela.patino@agrosoft.test', 'Instructor', NULL, NULL, 2, 2),
            ('Edwin Alberto', U&'Rinc\00F3n Tovar', '1080502947', '3114856683', 'edwin.rincon@agrosoft.test', 'Administrador', 'Subdirector del centro', U&'Debo supervisar las fichas del \00E1rea agropecuaria y sus programas.', 0, 3),
            ('Lorena', U&'Guti\00E9rrez Mora', '1080510866', '3115230274', 'lorena.gutierrez@agrosoft.test', 'Instructor', NULL, NULL, 0, 4),
            ('Felipe', 'Arango Bonilla', '1080518785', '3115603865', 'felipe.arango@agrosoft.test', 'Instructor', NULL, NULL, 1, 5),
            ('Yuliana', U&'C\00F3rdoba Erazo', '1080526704', '3115977456', 'yuliana.cordoba@agrosoft.test', 'Instructor', NULL, NULL, 2, 6),
            ('Ricardo', U&'Mendoza Calder\00F3n', '1080534623', '3116351047', 'ricardo.mendoza@agrosoft.test', 'Administrador', U&'Coordinador de bienestar y producci\00F3n agropecuaria', 'Me encargo de las ventas y el inventario de la unidad productiva.', 0, 7),
            ('Tatiana', 'Salazar Duque', '1080542542', '3116724638', 'tatiana.salazar@agrosoft.test', 'Instructor', NULL, NULL, 0, 8),
            ('Brayan Stiven', U&'Ch\00E1vez Ruiz', '1080550461', '3117098229', 'brayan.chavez@agrosoft.test', 'Instructor', NULL, NULL, 1, 9)
        ) AS t(nombre, apellido, identificacion, telefono, correo, rol, cargo, motivo, n_fichas, dias)
    LOOP
        v_i := v_i + 1;
        CONTINUE WHEN EXISTS (SELECT 1 FROM usuarios WHERE LOWER(correo) = LOWER(r.correo))
                   OR EXISTS (SELECT 1 FROM usuarios WHERE identificacion = r.identificacion);

        -- Fichas distintas para cada uno, rotando por las que existen
        v_mis := '{}';
        IF r.n_fichas > 0 AND array_length(v_fichas, 1) > 0 THEN
            v_mis := ARRAY[v_fichas[1 + (v_i % array_length(v_fichas, 1))]];
            IF r.n_fichas > 1 AND array_length(v_fichas, 1) > 1 THEN
                v_mis := v_mis || v_fichas[1 + ((v_i + 1) % array_length(v_fichas, 1))];
            END IF;
        END IF;

        INSERT INTO usuarios (nombre, apellido, identificacion, telefono, correo, contrasena_hash,
                              estado, rol_id, solicitud_registro, creado_en, actualizado_en)
        VALUES (r.nombre, r.apellido, r.identificacion, r.telefono, r.correo, v_hash, 'pendiente',
                CASE r.rol WHEN 'Administrador' THEN v_rol_adm ELSE v_rol_ins END,
                jsonb_build_object(
                    'rolSolicitado', r.rol, 'cargo', r.cargo, 'motivo', r.motivo,
                    'fichasACargo', to_jsonb(v_mis),
                    'solicitadoEn', to_char((NOW() - make_interval(days => r.dias, hours => v_i % 9)) AT TIME ZONE 'America/Bogota' AT TIME ZONE 'UTC', 'YYYY-MM-DD"T"HH24:MI:SS"Z"'),
                    'resueltoEn', NULL, 'motivoRechazo', NULL),
                NOW() - make_interval(days => r.dias, hours => v_i % 9),
                NOW() - make_interval(days => r.dias, hours => v_i % 9));
        v_n := v_n + 1;
    END LOOP;

    RAISE NOTICE 'Listo: % solicitud(es) nuevas.', v_n;
END
$$;

SELECT solicitud_registro->>'rolSolicitado' AS pide, COUNT(*) AS pendientes
FROM usuarios WHERE estado = 'pendiente' AND eliminado_en IS NULL
GROUP BY 1 ORDER BY 1;
