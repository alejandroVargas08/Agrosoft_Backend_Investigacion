-- ============================================================================
--  AgroSoft - Limpieza de datos raros antes de la sustentacion
--  Proyecto formativo SENA - Juan David Perdomo Valencia
-- ============================================================================
--  QUE HACE
--  1. Renombra el vuelo de dron "ShitPujk" a un nombre normal.
--  2. Renombra al aprendiz "Turcol TUCSON".
--  3. Llena las fichas 3010782 y 2967334 con 4 aprendices activos cada una
--     (contrasena de prueba: Instructor123, correos @agrosoft.test).
--  Se puede correr varias veces: no duplica.
--  Solo ASCII (PowerShell 5 cambia las tildes por "?").
-- ============================================================================
SET timezone = 'America/Bogota';

-- 1. Vuelo de dron
UPDATE drone_vuelos
   SET nombre = 'Vuelo de monitoreo - Lote La Esperanza'
 WHERE nombre ILIKE '%shitpujk%';

-- 2. Aprendiz con nombre de prueba
UPDATE usuarios
   SET nombre = U&'Tom\00E1s Andr\00E9s', apellido = U&'Cu\00E9llar Rojas'
 WHERE nombre ILIKE 'turcol%' OR apellido ILIKE '%tucson%';

-- 3. Aprendices para las fichas vacias
DO $$
DECLARE
    v_hash     text := '$2b$10$sn90gQ38hO25DVUZdePPMeDpFDFiCO5PUcTw4lw.K1wlpf1lkZvuW';
    v_rol      int;
    v_programa int;
    r          record;
BEGIN
    SELECT id INTO v_rol FROM roles WHERE nombre = 'Aprendiz';

    FOR r IN
        SELECT * FROM (VALUES
            ('3010782', 'Camila',         U&'Restrepo Pe\00F1a',  '1080611201', '3121100201', 'camila.restrepo@agrosoft.test'),
            ('3010782', 'Santiago',       'Molina Trujillo',       '1080611202', '3121100202', 'santiago.molina@agrosoft.test'),
            ('3010782', 'Valeria',        U&'G\00F3mez Cabrera',   '1080611203', '3121100203', 'valeria.gomez@agrosoft.test'),
            ('3010782', 'Juan Esteban',   'Rojas Silva',           '1080611204', '3121100204', 'juanesteban.rojas@agrosoft.test'),
            ('2967334', U&'Mar\00EDa Paula', U&'D\00EDaz Losada', '1080611205', '3121100205', 'mariapaula.diaz@agrosoft.test'),
            ('2967334', U&'Andr\00E9s Felipe', 'Vargas Polanco',  '1080611206', '3121100206', 'andresfelipe.vargas@agrosoft.test'),
            ('2967334', 'Laura Sofia',    U&'Mu\00F1oz Ortega',   '1080611207', '3121100207', 'laurasofia.munoz@agrosoft.test'),
            ('2967334', 'Kevin Alexis',   'Perdomo Ramos',         '1080611208', '3121100208', 'kevin.perdomo@agrosoft.test')
        ) AS t(ficha, nombre, apellido, identificacion, telefono, correo)
    LOOP
        SELECT id INTO v_programa FROM programas_formacion
         WHERE ficha = r.ficha LIMIT 1;
        IF v_programa IS NULL THEN
            RAISE NOTICE 'No existe la ficha %, se salta', r.ficha;
            CONTINUE;
        END IF;
        CONTINUE WHEN EXISTS (SELECT 1 FROM usuarios WHERE LOWER(correo) = LOWER(r.correo))
                   OR EXISTS (SELECT 1 FROM usuarios WHERE identificacion = r.identificacion);

        INSERT INTO usuarios (nombre, apellido, identificacion, telefono, correo, contrasena_hash,
                              estado, rol_id, programa_formacion_id, id_ficha, creado_en, actualizado_en)
        VALUES (r.nombre, r.apellido, r.identificacion, r.telefono, r.correo, v_hash,
                'activo', v_rol, v_programa, r.ficha, NOW() - INTERVAL '40 days', NOW());
    END LOOP;
END $$;

-- Resultado
SELECT nombre FROM drone_vuelos WHERE eliminado_en IS NULL ORDER BY id DESC LIMIT 5;
SELECT p.ficha, COUNT(u.id) AS aprendices
  FROM programas_formacion p
  LEFT JOIN usuarios u ON u.programa_formacion_id = p.id AND u.estado = 'activo' AND u.eliminado_en IS NULL
 WHERE p.ficha IN ('3010782', '2967334')
 GROUP BY p.ficha;
