-- ============================================================================
--  AgroSoft - Sitio lleno (datos de demostracion adicionales)
--  Proyecto formativo SENA - Juan David Perdomo Valencia
-- ============================================================================
--  QUE HACE
--    Agrega contenido encima de lo que ya hay (no borra nada) para ver las
--    pantallas llenas:
--      10 actividades nuevas (3 completadas, 1 en progreso, 6 pendientes)
--       8 tareas para el aprendiz Juan13 en todos los estados
--       + tareas para los demas aprendices (pendientes, por revisar, aprobadas)
--       4 cosechas del ultimo mes, 2 clientes, 3 ventas y 6 movimientos de finanzas
--       3 incidencias nuevas con 1 tratamiento
--       3 novedades del aprendiz y 9 notificaciones
--
--    Todas las fechas son relativas al dia en que se corre: siempre quedan
--    tareas "por vencer esta semana" y ventas "del mes".
--
--  NUMEROS QUE SUMA AL INICIO DEL APRENDIZ (Juan13)
--    Tareas pendientes ......... +5  (1 en progreso, 3 asignadas, 1 devuelta)
--    Por vencer esta semana .... +6
--    Devueltas ................. +1
--    Horas acumuladas .......... +21h
--
--  REQUISITO
--    Los datos de 02-datos-sustentacion.sql (lotes, cultivos, productos).
--
--  COMO SE CORRE (PowerShell, en la carpeta del backend, con Docker arriba)
--    Get-Content -Raw -Encoding UTF8 database\seed\14-sitio-lleno.sql |
--      docker exec -i Agrosoft_DB sh -c 'psql -U "$POSTGRES_USER" -d "$POSTGRES_DB"'
--
--    Solo corre una vez: si ya se corrio, avisa y no hace nada.
--    Todo va en un bloque DO: si algo falla no queda nada a medias.
-- ============================================================================

-- La base guarda las fechas sin zona horaria y el backend las lee en hora de
-- Colombia. Sin esto, NOW() saldria en UTC y todo quedaria 5 horas adelantado.
SET timezone = 'America/Bogota';

DO $lleno$
DECLARE
    v_admin int; v_instructor int; v_aprendiz int;
    v_otros int[];
    v_x int;

    v_l1 int; v_l2 int; v_l3 int;
    v_s1 int; v_s2 int; v_s3 int;
    v_c_cafe int; v_c_mora int; v_c_lulo int; v_c_agua int;
    v_p_cafe int; v_p_mora int; v_p_lulo int; v_p_agua int;

    a1 int; a2 int; a3 int; a4 int; a5 int; a6 int; a7 int; a8 int; a9 int; a10 int;
    v_lpA int; v_lpB int; v_lpC int;
    v_cl1 int; v_cl2 int; v_cl3 int;
    v_v1 int; v_v2 int; v_v3 int;
    v_inc int;
    v_mancozeb int;
BEGIN
    IF EXISTS (SELECT 1 FROM clientes WHERE identificacion = '900778812-3') THEN
        RAISE NOTICE 'Este script ya se corrio antes. No se agrego nada.';
        RETURN;
    END IF;

    -- -- Personas ------------------------------------------------------------
    SELECT id INTO v_aprendiz   FROM usuarios WHERE LOWER(correo) = 'juan13@gmail.com'   AND eliminado_en IS NULL;
    SELECT id INTO v_instructor FROM usuarios WHERE LOWER(correo) = 'carlos12@gmail.com' AND eliminado_en IS NULL;
    SELECT id INTO v_admin      FROM usuarios WHERE LOWER(correo) = 'itsjuan12@gmail.com' AND eliminado_en IS NULL;
    IF v_admin IS NULL THEN SELECT MIN(id) INTO v_admin FROM usuarios WHERE eliminado_en IS NULL; END IF;
    IF v_instructor IS NULL THEN
        SELECT u.id INTO v_instructor FROM usuarios u JOIN roles r ON r.id = u.rol_id
         WHERE r.nombre = 'Instructor' AND u.eliminado_en IS NULL ORDER BY u.id LIMIT 1;
    END IF;
    v_instructor := COALESCE(v_instructor, v_admin);
    IF v_aprendiz IS NULL THEN
        RAISE EXCEPTION 'No existe el aprendiz juan13@gmail.com.';
    END IF;

    SELECT array_agg(u.id ORDER BY u.id) INTO v_otros
      FROM usuarios u JOIN roles r ON r.id = u.rol_id
     WHERE r.nombre = 'Aprendiz' AND u.eliminado_en IS NULL AND u.id <> v_aprendiz;

    -- -- Territorio y cultivos que ya existen (seed 02) ----------------------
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

    SELECT id INTO v_p_cafe FROM productos_agro WHERE nombre = 'Cafe pergamino seco' ORDER BY id LIMIT 1;
    SELECT id INTO v_p_mora FROM productos_agro WHERE nombre = 'Mora de Castilla'    ORDER BY id LIMIT 1;
    SELECT id INTO v_p_lulo FROM productos_agro WHERE nombre = 'Lulo La Selva'       ORDER BY id LIMIT 1;
    SELECT id INTO v_p_agua FROM productos_agro WHERE nombre = 'Aguacate Hass'       ORDER BY id LIMIT 1;

    IF v_l1 IS NULL OR v_l2 IS NULL OR v_l3 IS NULL
       OR v_c_cafe IS NULL OR v_c_mora IS NULL OR v_c_lulo IS NULL OR v_c_agua IS NULL
       OR v_p_cafe IS NULL OR v_p_mora IS NULL OR v_p_lulo IS NULL OR v_p_agua IS NULL THEN
        RAISE EXCEPTION 'Faltan lotes, cultivos o productos del seed 02. Revisa que existan con sus nombres originales.';
    END IF;

    -- =======================================================================
    -- 1. ACTIVIDADES
    -- =======================================================================
    INSERT INTO actividades (nombre, tipo, subtipo, lote_id, sub_lote_id, cultivo_id, fecha, horas_actividad,
            precio_hora_actividad, descripcion, creado_por_usuario_id, cantidad_plantas, estado, "costoManoObra", "kgRecolectados")
    VALUES ('Poda de formacion en aguacate', 'Labor cultural', 'Poda', v_l3, NULL, v_c_agua, CURRENT_DATE - 18, 6, 8000,
            'Retirar chupones y ramas bajeras de los arboles del borde norte.', v_instructor, 120, 'Completada', 48000, NULL)
    RETURNING id INTO a1;

    INSERT INTO actividades (nombre, tipo, subtipo, lote_id, sub_lote_id, cultivo_id, fecha, horas_actividad,
            precio_hora_actividad, descripcion, creado_por_usuario_id, producto_agro_id, estado, "costoManoObra", "kgRecolectados")
    VALUES ('Recoleccion de cafe - tercer pase', 'Cosecha', 'Recoleccion', v_l1, v_s1, v_c_cafe, CURRENT_DATE - 12, 8, 8000,
            'Recoger solo grano maduro. Llevar canastos y costales limpios.', v_instructor, v_p_cafe, 'Completada', 64000, 180)
    RETURNING id INTO a2;

    INSERT INTO actividades (nombre, tipo, subtipo, lote_id, sub_lote_id, cultivo_id, fecha, horas_actividad,
            precio_hora_actividad, descripcion, creado_por_usuario_id, estado, "costoManoObra")
    VALUES ('Monitoreo de broca en cafe', 'Monitoreo', 'Muestreo', v_l1, v_s1, v_c_cafe, CURRENT_DATE - 4, 4, 8000,
            'Muestrear 30 arboles al azar y contar frutos perforados por rama.', v_instructor, 'Completada', 32000)
    RETURNING id INTO a3;

    INSERT INTO actividades (nombre, tipo, subtipo, lote_id, sub_lote_id, cultivo_id, fecha, horas_actividad,
            precio_hora_actividad, descripcion, creado_por_usuario_id, estado)
    VALUES ('Aplicacion foliar en lulo', 'Fertilizacion', 'Foliar', v_l2, v_s3, v_c_lulo, CURRENT_DATE + 1, 3, 8000,
            'Aplicar el foliar a primera hora, antes de que suba el sol.', v_instructor, 'En_progreso')
    RETURNING id INTO a4;

    INSERT INTO actividades (nombre, tipo, subtipo, lote_id, sub_lote_id, cultivo_id, fecha, horas_actividad,
            precio_hora_actividad, descripcion, creado_por_usuario_id, estado)
    VALUES ('Plateo y desyerba en aguacate', 'Labor cultural', 'Desyerba', v_l3, NULL, v_c_agua, CURRENT_DATE + 1, 5, 8000,
            'Plateo de un metro de radio alrededor de cada arbol.', v_instructor, 'Pendiente')
    RETURNING id INTO a5;

    INSERT INTO actividades (nombre, tipo, subtipo, lote_id, sub_lote_id, cultivo_id, fecha, horas_actividad,
            precio_hora_actividad, descripcion, creado_por_usuario_id, producto_agro_id, estado)
    VALUES ('Cosecha de mora', 'Cosecha', 'Recoleccion', v_l1, v_s2, v_c_mora, CURRENT_DATE + 2, 4, 8000,
            'Recoger fruta pinton y madura en canastillas plasticas.', v_instructor, v_p_mora, 'Pendiente')
    RETURNING id INTO a6;

    INSERT INTO actividades (nombre, tipo, subtipo, lote_id, sub_lote_id, cultivo_id, fecha, horas_actividad,
            precio_hora_actividad, descripcion, creado_por_usuario_id, estado)
    VALUES ('Revision de goteros en El Mirador', 'Riego', 'Mantenimiento', v_l2, v_s3, v_c_lulo, CURRENT_DATE + 3, 2, 8000,
            'Destapar goteros y revisar fugas en la manguera principal.', v_instructor, 'Pendiente')
    RETURNING id INTO a7;

    INSERT INTO actividades (nombre, tipo, subtipo, lote_id, sub_lote_id, cultivo_id, fecha, horas_actividad,
            precio_hora_actividad, descripcion, creado_por_usuario_id, estado)
    VALUES ('Muestreo de suelo para analisis', 'Monitoreo', 'Suelo', v_l3, NULL, v_c_agua, CURRENT_DATE + 5, 3, 8000,
            'Tomar 15 submuestras en zigzag a 20 cm de profundidad.', v_instructor, 'Pendiente')
    RETURNING id INTO a8;

    INSERT INTO actividades (nombre, tipo, subtipo, lote_id, sub_lote_id, cultivo_id, fecha, horas_actividad,
            precio_hora_actividad, descripcion, creado_por_usuario_id, estado)
    VALUES ('Control de antracnosis en mora', 'Fitosanitario', 'Fungicida', v_l1, v_s2, v_c_mora, CURRENT_DATE + 6, 3, 8000,
            'Retirar frutos enfermos y aplicar fungicida en las plantas afectadas.', v_instructor, 'Pendiente')
    RETURNING id INTO a9;

    INSERT INTO actividades (nombre, tipo, subtipo, lote_id, sub_lote_id, cultivo_id, fecha, horas_actividad,
            precio_hora_actividad, descripcion, creado_por_usuario_id, cantidad_plantas, estado)
    VALUES ('Resiembra de cafe', 'Siembra', 'Resiembra', v_l1, v_s1, v_c_cafe, CURRENT_DATE + 10, 6, 8000,
            'Reponer los arboles perdidos con colinos de vivero.', v_instructor, 150, 'Pendiente')
    RETURNING id INTO a10;

    -- =======================================================================
    -- 2. TAREAS DEL APRENDIZ Juan13 (una por estado)
    -- =======================================================================
    INSERT INTO actividad_asignaciones (actividad_id, aprendiz_id, asignado_por_id, estado, fecha_limite,
            horas_trabajadas, comentario_aprendiz, comentario_instructor, iniciada_en, entregada_en, revisada_en, revisada_por_id)
    VALUES
        (a4, v_aprendiz, v_instructor, 'EN_PROGRESO', CURRENT_DATE + 1, NULL, NULL, NULL,
         NOW() - INTERVAL '1 day', NULL, NULL, NULL),
        (a5, v_aprendiz, v_instructor, 'ASIGNADA', CURRENT_DATE + 1, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
        (a6, v_aprendiz, v_instructor, 'ASIGNADA', CURRENT_DATE + 2, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
        (a7, v_aprendiz, v_instructor, 'ASIGNADA', CURRENT_DATE + 3, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
        (a9, v_aprendiz, v_instructor, 'DEVUELTA', CURRENT_DATE + 6, 3,
         'Retire los frutos enfermos de las primeras 40 plantas.',
         'Falta anotar cuantas plantas quedaron tratadas y la dosis que usaste.',
         NOW() - INTERVAL '3 days', NOW() - INTERVAL '2 days', NOW() - INTERVAL '1 day', v_instructor),
        (a3, v_aprendiz, v_instructor, 'ENTREGADA', CURRENT_DATE, 4,
         'Encontre 3,8 % de frutos brocados. Adjunto la planilla del muestreo.', NULL,
         NOW() - INTERVAL '4 days', NOW() - INTERVAL '5 hours', NULL, NULL),
        (a1, v_aprendiz, v_instructor, 'APROBADA', CURRENT_DATE - 16, 6,
         'Podados 120 arboles del borde norte.', 'Buen trabajo, quedo parejo.',
         NOW() - INTERVAL '18 days', NOW() - INTERVAL '17 days', NOW() - INTERVAL '16 days', v_instructor),
        (a2, v_aprendiz, v_instructor, 'APROBADA', CURRENT_DATE - 10, 8,
         'Recolectados 180 kg de cafe cereza.', 'Aprobada. Grano bien seleccionado.',
         NOW() - INTERVAL '12 days', NOW() - INTERVAL '11 days', NOW() - INTERVAL '10 days', v_instructor);

    -- Los demas aprendices: pendientes, una por revisar y dos aprobadas
    IF v_otros IS NOT NULL THEN
        FOREACH v_x IN ARRAY v_otros LOOP
            INSERT INTO actividad_asignaciones (actividad_id, aprendiz_id, asignado_por_id, estado, fecha_limite,
                    horas_trabajadas, comentario_aprendiz, iniciada_en, entregada_en, revisada_en, revisada_por_id)
            VALUES
                (a5, v_x, v_instructor, 'ASIGNADA', CURRENT_DATE + 1, NULL, NULL, NULL, NULL, NULL, NULL),
                (a7, v_x, v_instructor, 'ASIGNADA', CURRENT_DATE + 3, NULL, NULL, NULL, NULL, NULL, NULL),
                (a8, v_x, v_instructor, 'ASIGNADA', CURRENT_DATE + 5, NULL, NULL, NULL, NULL, NULL, NULL),
                (a3, v_x, v_instructor, 'ENTREGADA', CURRENT_DATE, 4, 'Muestreo terminado, planilla adjunta.',
                 NOW() - INTERVAL '4 days', NOW() - INTERVAL '8 hours', NULL, NULL),
                (a1, v_x, v_instructor, 'APROBADA', CURRENT_DATE - 16, 6, 'Poda terminada.',
                 NOW() - INTERVAL '18 days', NOW() - INTERVAL '17 days', NOW() - INTERVAL '16 days', v_instructor),
                (a2, v_x, v_instructor, 'APROBADA', CURRENT_DATE - 10, 8, 'Recoleccion terminada.',
                 NOW() - INTERVAL '12 days', NOW() - INTERVAL '11 days', NOW() - INTERVAL '10 days', v_instructor);
        END LOOP;
    END IF;

    -- =======================================================================
    -- 3. NOVEDADES DEL APRENDIZ
    -- =======================================================================
    SELECT id INTO v_mancozeb FROM insumos WHERE nombre LIKE 'Fungicida Mancozeb%' ORDER BY id LIMIT 1;

    INSERT INTO novedades (tipo, urgencia, estado, descripcion, reportada_por_usuario_id, actividad_id, insumo_id,
            nombre_herramienta, respuesta_instructor, respondida_por_usuario_id, respondida_en, created_at)
    VALUES
        ('insumo_bajo', 'high', 'pendiente',
         'Queda muy poco fungicida para el control de antracnosis, no alcanza para todo el sublote.',
         v_aprendiz, a9, v_mancozeb, NULL, NULL, NULL, NULL, NOW() - INTERVAL '6 hours'),
        ('herramienta_danada', 'medium', 'atendida',
         'La guadana no arranca, parece que es la bujia.',
         v_aprendiz, a5, NULL, 'Guadana Stihl FS 250',
         'Ya se cambio la bujia, puedes recogerla en la bodega de campo.', v_instructor, NOW() - INTERVAL '1 day',
         NOW() - INTERVAL '2 days'),
        ('problema_cultivo', 'medium', 'pendiente',
         'Vi hojas amarillas en varias plantas de lulo cerca de la valvula de riego.',
         v_aprendiz, a7, NULL, NULL, NULL, NULL, NULL, NOW() - INTERVAL '1 hour');

    -- =======================================================================
    -- 4. NOTIFICACIONES (el sistema solo emite 'tarea' y 'solicitud')
    -- =======================================================================
    INSERT INTO notificaciones (usuario_id, titulo, mensaje, tipo, leida, creado_en) VALUES
        (v_aprendiz, 'Nueva tarea asignada', 'Te asignaron "Plateo y desyerba en aguacate". Vence manana.', 'tarea', false, NOW() - INTERVAL '30 minutes'),
        (v_aprendiz, 'Nueva tarea asignada', 'Te asignaron "Cosecha de mora".', 'tarea', false, NOW() - INTERVAL '3 hours'),
        (v_aprendiz, 'Nueva tarea asignada', 'Te asignaron "Revision de goteros en El Mirador".', 'tarea', false, NOW() - INTERVAL '5 hours'),
        (v_aprendiz, 'Tarea devuelta', 'Tu instructor devolvio "Control de antracnosis en mora" con comentarios.', 'tarea', false, NOW() - INTERVAL '1 day'),
        (v_aprendiz, 'Tarea aprobada', 'Tu instructor aprobo "Recoleccion de cafe - tercer pase".', 'tarea', true, NOW() - INTERVAL '10 days'),
        (v_aprendiz, 'Novedad atendida', 'Tu instructor respondio tu reporte de la guadana.', 'tarea', true, NOW() - INTERVAL '1 day'),
        (v_instructor, 'Entrega por revisar', 'Hay entregas nuevas de "Monitoreo de broca en cafe".', 'tarea', false, NOW() - INTERVAL '5 hours'),
        (v_instructor, 'Nueva novedad', 'Un aprendiz reporto insumo bajo para el control de antracnosis.', 'tarea', false, NOW() - INTERVAL '6 hours'),
        (v_instructor, 'Nueva novedad', 'Un aprendiz reporto hojas amarillas en el lulo.', 'tarea', false, NOW() - INTERVAL '1 hour');

    -- =======================================================================
    -- 5. INCIDENCIAS
    -- =======================================================================
    INSERT INTO incidencias (titulo, tipo, severidad, estado, cultivo_id, fecha, descripcion, creado_por_usuario_id)
    VALUES ('Clorosis en hojas de lulo', 'Nutricional', 'medium', 'open', v_c_lulo, CURRENT_DATE,
            'Hojas amarillas entre nervaduras cerca de la valvula de riego. Posible falta de magnesio.', v_admin);

    INSERT INTO incidencias (titulo, tipo, severidad, estado, cultivo_id, fecha, descripcion, creado_por_usuario_id)
    VALUES ('Trips en flores de aguacate', 'Plaga', 'high', 'in_treatment', v_c_agua, CURRENT_DATE - 6,
            'Flores con raspaduras y caida prematura en el borde sur.', v_admin)
    RETURNING id INTO v_inc;

    INSERT INTO tratamientos (incidencia_id, producto, dosis, fecha, costo, notas, estado, creado_por_usuario_id)
    VALUES (v_inc, 'Spinosad', '0,5 ml/L', CURRENT_DATE - 4, 145000,
            'Aplicacion al atardecer para no afectar polinizadores.', 'applied', v_admin);

    INSERT INTO incidencias (titulo, tipo, severidad, estado, cultivo_id, fecha, descripcion, creado_por_usuario_id)
    VALUES ('Encharcamiento en calle de cafe', 'Ambiental', 'low', 'resolved', v_c_cafe, CURRENT_DATE - 20,
            'Agua estancada despues del aguacero. Se abrio una zanja de drenaje.', v_admin);

    -- =======================================================================
    -- 6. COSECHAS, CLIENTES, VENTAS Y FINANZAS DEL ULTIMO MES
    --    stock_disponible_kg ya viene descontado de las ventas de abajo.
    -- =======================================================================
    INSERT INTO lotes_produccion (producto_agro_id, cultivo_id, lote_id, sub_lote_id, calidad,
            cantidad_kg, stock_disponible_kg, costo_unitario_kg, costo_total, precio_sugerido_kg, fecha_cosecha,
            cantidad, unidad, created_at, updated_at)
    VALUES (v_p_cafe, v_c_cafe, v_l1, v_s1, 'A', 380, 80, 7900, 3002000, 15200, CURRENT_DATE - 12,
            380, 'kg', NOW() - INTERVAL '12 days', NOW() - INTERVAL '12 days')
    RETURNING id INTO v_lpA;

    INSERT INTO lotes_produccion (producto_agro_id, cultivo_id, lote_id, sub_lote_id, calidad,
            cantidad_kg, stock_disponible_kg, costo_unitario_kg, costo_total, precio_sugerido_kg, fecha_cosecha,
            cantidad, unidad, created_at, updated_at)
    VALUES (v_p_lulo, v_c_lulo, v_l2, v_s3, 'A', 240, 120, 3500, 840000, 6800, CURRENT_DATE - 9,
            240, 'kg', NOW() - INTERVAL '9 days', NOW() - INTERVAL '9 days')
    RETURNING id INTO v_lpB;

    INSERT INTO lotes_produccion (producto_agro_id, cultivo_id, lote_id, sub_lote_id, calidad,
            cantidad_kg, stock_disponible_kg, costo_unitario_kg, costo_total, precio_sugerido_kg, fecha_cosecha,
            cantidad, unidad, created_at, updated_at)
    VALUES (v_p_agua, v_c_agua, v_l3, NULL, 'A', 650, 450, 2200, 1430000, 5000, CURRENT_DATE - 4,
            650, 'kg', NOW() - INTERVAL '4 days', NOW() - INTERVAL '4 days')
    RETURNING id INTO v_lpC;

    INSERT INTO lotes_produccion (producto_agro_id, cultivo_id, lote_id, sub_lote_id, calidad,
            cantidad_kg, stock_disponible_kg, costo_unitario_kg, costo_total, precio_sugerido_kg, fecha_cosecha,
            cantidad, unidad, created_at, updated_at)
    VALUES (v_p_mora, v_c_mora, v_l1, v_s2, 'A', 150, 150, 3000, 450000, 5400, CURRENT_DATE - 1,
            150, 'kg', NOW() - INTERVAL '1 day', NOW() - INTERVAL '1 day');

    INSERT INTO clientes (nombre, identificacion, telefono, email, direccion, notas) VALUES
        ('Tienda Agroecologica El Cafetal', '900778812-3', '3175523410', 'pedidos@elcafetal.co',
         'Carrera 4 # 7-15, Pitalito', 'Compra lulo y mora cada semana.') RETURNING id INTO v_cl1;
    INSERT INTO clientes (nombre, identificacion, telefono, email, direccion, notas) VALUES
        ('Restaurante Sabores del Huila', '901556230-8', '3204417785', 'compras@saboresdelhuila.com',
         'Calle 9 # 3-40, Pitalito', 'Aguacate para la cocina, pago de contado.') RETURNING id INTO v_cl2;

    SELECT id INTO v_cl3 FROM clientes WHERE nombre = 'Cooperativa de Caficultores del Huila' ORDER BY id LIMIT 1;
    v_cl3 := COALESCE(v_cl3, v_cl2);

    INSERT INTO ventas (fecha, cliente_id, subtotal, impuestos, descuento, total, estado, usuario_id)
    VALUES (NOW() - INTERVAL '8 days', v_cl3, 4560000, 0, 0, 4560000, 'pagada', v_admin) RETURNING id INTO v_v1;
    INSERT INTO ventas (fecha, cliente_id, subtotal, impuestos, descuento, total, estado, usuario_id)
    VALUES (NOW() - INTERVAL '3 days', v_cl1, 816000, 0, 0, 816000, 'pendiente', v_admin) RETURNING id INTO v_v2;
    INSERT INTO ventas (fecha, cliente_id, subtotal, impuestos, descuento, total, estado, usuario_id)
    VALUES (NOW() - INTERVAL '2 days', v_cl2, 1000000, 0, 0, 1000000, 'pagada', v_admin) RETURNING id INTO v_v3;

    INSERT INTO ventas_detalles ("ventaId", "productoAgroId", "loteProduccionId", "cultivoId",
            "cantidadKg", "precioUnitarioKg", "precioTotal", "costoUnitarioKg", "costoTotal") VALUES
        (v_v1, v_p_cafe, v_lpA, v_c_cafe, 300, 15200, 4560000, 7900, 2370000),
        (v_v2, v_p_lulo, v_lpB, v_c_lulo, 120,  6800,  816000, 3500,  420000),
        (v_v3, v_p_agua, v_lpC, v_c_agua, 200,  5000, 1000000, 2200,  440000);

    IF EXISTS (SELECT 1 FROM information_schema.columns
               WHERE table_name = 'ventas_detalles' AND column_name = 'producto_agro_id') THEN
        EXECUTE 'UPDATE ventas_detalles SET producto_agro_id = "productoAgroId" WHERE producto_agro_id IS NULL';
    END IF;

    INSERT INTO finanzas (tipo, monto, descripcion, fecha, "ventaId") VALUES
        ('egreso',   640000, 'Jornales del tercer pase de cafe',          NOW() - INTERVAL '12 days', NULL),
        ('egreso',   210000, 'Fertilizante foliar para lulo',             NOW() - INTERVAL '7 days',  NULL),
        ('egreso',   180000, 'Repuestos para el sistema de riego',        NOW() - INTERVAL '3 days',  NULL),
        ('egreso',   145000, 'Spinosad para trips en aguacate',           NOW() - INTERVAL '4 days',  NULL),
        ('ingreso', 4560000, 'Pago Cooperativa de Caficultores',          NOW() - INTERVAL '6 days',  v_v1),
        ('ingreso', 1000000, 'Pago Restaurante Sabores del Huila',        NOW() - INTERVAL '2 days',  v_v3);

    RAISE NOTICE 'Listo: 10 actividades, % tareas, 3 novedades, 9 notificaciones, 3 incidencias, 4 cosechas, 3 ventas.',
        8 + 6 * COALESCE(array_length(v_otros, 1), 0);
END
$lleno$;

-- -- Comprobacion: lo que debe mostrar el Inicio del aprendiz ---------------
SELECT
    COUNT(*) FILTER (WHERE a.estado IN ('ASIGNADA','EN_PROGRESO','DEVUELTA'))           AS "Tareas pendientes",
    COUNT(*) FILTER (WHERE a.estado <> 'APROBADA'
                       AND a.fecha_limite BETWEEN CURRENT_DATE AND CURRENT_DATE + 7)    AS "Por vencer esta semana",
    COUNT(*) FILTER (WHERE a.estado = 'DEVUELTA')                                       AS "Devueltas",
    COALESCE(SUM(a.horas_trabajadas), 0)::text || 'h'                                   AS "Horas acumuladas"
FROM actividad_asignaciones a
JOIN usuarios u ON u.id = a.aprendiz_id
WHERE LOWER(u.correo) = 'juan13@gmail.com' AND a.eliminado_en IS NULL;
