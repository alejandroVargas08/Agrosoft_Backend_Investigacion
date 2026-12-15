-- ============================================================================
--  AgroSoft - Estaciones MQTT en Configuracion del Sistema
--  Proyecto formativo SENA - Juan David Perdomo Valencia
-- ============================================================================
--  QUE HACE
--  Registra el broker MQTT de demostracion y una estacion por lote con
--  sensores (La Esperanza, Los Naranjos, El Mirador), y enlaza cada sensor
--  a su estacion. Asi la pestana IoT / MQTT deja de decir "Sin configurar"
--  y "Aun no hay estaciones".
--  El backend no se conecta al broker al arrancar, asi que no hace falta un
--  broker real. Se puede correr varias veces: no duplica.
--  Solo ASCII (PowerShell 5 cambia las tildes por "?").
-- ============================================================================
SET timezone = 'America/Bogota';

DO $$
DECLARE
    v_lote   int;
    v_config int;
    r        record;
BEGIN
    FOR r IN
        SELECT * FROM (VALUES
            ('Estacion La Esperanza', 'Lote La Esperanza', 'agrosoft/esperanza', true),
            ('Estacion Los Naranjos', 'Lote Los Naranjos', 'agrosoft/naranjos',  true),
            ('Estacion El Mirador',   'Lote El Mirador',   'agrosoft/mirador',   false)
        ) AS t(nombre, lote, tema, activo)
    LOOP
        SELECT id INTO v_lote FROM lotes WHERE nombre = r.lote;
        IF v_lote IS NULL THEN
            RAISE NOTICE 'No existe %, se salta', r.lote;
            CONTINUE;
        END IF;

        SELECT id INTO v_config FROM iot_global_config
         WHERE nombre = r.nombre AND eliminado_en IS NULL;

        IF v_config IS NULL THEN
            INSERT INTO iot_global_config (nombre, agente, puerto, protocolo, prefijo_tema,
                    temas_predeterminados, lote_id, nombre_usuario, contrasena, activo)
            VALUES (r.nombre, 'broker.agrosoft.local', 1883, 'mqtt', 'agrosoft',
                    r.tema || '/#', v_lote, 'agrosoft', 'demo1234', r.activo)
            RETURNING id INTO v_config;
        END IF;

        UPDATE sensores SET global_config_id = v_config WHERE lote_id = v_lote;
    END LOOP;
END $$;

SELECT nombre, agente, prefijo_tema, activo FROM iot_global_config
 WHERE eliminado_en IS NULL ORDER BY id;
