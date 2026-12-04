-- =====================================================================
-- DATOS DE PRUEBA - AGROSOFT
-- Cultivos, tareas (actividades), insumos, herramientas y cosechas.
-- Todo va dentro de una transacción: si algo falla, no se guarda nada.
-- =====================================================================

BEGIN;

-- ---------------------------------------------------------------------
-- 1. CULTIVOS
-- ---------------------------------------------------------------------
INSERT INTO cultivos
  ("nombreCultivo", "tipoCultivo", lote_id, "fechaSiembra", "fechaFinalizacion",
   "costoTotal", estado, area_m2, costo_estimado)
VALUES
  ('Tomate chonto',     'Hortaliza',  1, '2026-09-01', NULL,         850000,  'Activo',     500,  1200000),
  ('Maíz amarillo',     'Cereal',     1, '2026-08-15', NULL,         600000,  'Activo',     1500, 900000),
  ('Café castillo',     'Permanente', 2, '2025-03-10', NULL,         3200000, 'Activo',     2000, 4000000),
  ('Frijol cargamanto', 'Leguminosa', 2, '2026-10-05', NULL,         300000,  'Activo',     800,  500000),
  ('Plátano hartón',    'Frutal',     3, '2025-11-20', '2026-11-10', 1800000, 'Finalizado', 1000, 2000000);

-- ---------------------------------------------------------------------
-- 2. TAREAS (tabla actividades)
-- ---------------------------------------------------------------------
INSERT INTO actividades
  (nombre, tipo, lote_id, cultivo_id, fecha, horas_actividad, precio_hora_actividad,
   descripcion, creado_por_usuario_id, estado, "kgRecolectados")
VALUES
  ('Fertilización del tomate', 'Fertilización', 1,
   (SELECT id FROM cultivos WHERE "nombreCultivo" = 'Tomate chonto' LIMIT 1),
   '2026-11-25', 4, 8000, 'Aplicar urea alrededor de cada planta', 1, 'Pendiente', NULL),

  ('Fumigación preventiva del tomate', 'Control fitosanitario', 1,
   (SELECT id FROM cultivos WHERE "nombreCultivo" = 'Tomate chonto' LIMIT 1),
   '2026-11-27', 3, 8000, 'Aplicar fungicida Mancozeb para prevenir gota', 1, 'Pendiente', NULL),

  ('Deshierbe del maíz', 'Mantenimiento', 1,
   (SELECT id FROM cultivos WHERE "nombreCultivo" = 'Maíz amarillo' LIMIT 1),
   '2026-11-20', 6, 7000, 'Limpieza de malezas entre surcos', 1, 'En progreso', NULL),

  ('Siembra del frijol', 'Siembra', 2,
   (SELECT id FROM cultivos WHERE "nombreCultivo" = 'Frijol cargamanto' LIMIT 1),
   '2026-10-05', 8, 7000, 'Siembra a 50 cm entre surcos', 1, 'Completada', NULL),

  ('Cosecha del plátano', 'Cosecha', 3,
   (SELECT id FROM cultivos WHERE "nombreCultivo" = 'Plátano hartón' LIMIT 1),
   '2026-11-10', 10, 8000, 'Corte y transporte de racimos al centro de acopio', 1, 'Completada', 1200);

-- ---------------------------------------------------------------------
-- 3. INSUMOS Y HERRAMIENTAS (las herramientas viven en la tabla insumos)
-- ---------------------------------------------------------------------
INSERT INTO insumos
  (nombre, descripcion, presentacion_tipo, presentacion_cantidad, presentacion_unidad,
   unidad_uso, factor_conversion_uso, stock_presentacion, stock_uso, stock_minimo,
   precio_unitario_presentacion, precio_unitario_uso, almacen_id, proveedor_id,
   categoria_id, tipo_insumo, estado, costo_adquisicion, vida_util_horas,
   horas_usadas, creado_por_usuario_id)
VALUES
  -- Consumibles
  ('Urea 46%',          'Fertilizante nitrogenado',          'Bulto', 50, 'kg', 'kg', 1,    8, 400,  100,  135000, 2700,  1, 1, 1, 'Consumible',  'Disponible', NULL,   NULL, NULL, 1),
  ('Mancozeb 80%',      'Fungicida preventivo',              'Bolsa', 1,  'kg', 'g',  1000, 5, 5000, 2000, 38000,  38,    1, 1, 2, 'Consumible',  'Disponible', NULL,   NULL, NULL, 1),
  ('Semilla de maíz',   'Semilla certificada maíz amarillo', 'Bulto', 20, 'kg', 'kg', 1,    1, 20,   40,   180000, 9000,  1, 1, 3, 'Consumible',  'Disponible', NULL,   NULL, NULL, 1),
  -- Herramientas
  ('Machete',              'Machete de 22 pulgadas',  'Unidad', 1, 'unidad', 'unidad', 1, 6, 6, 2, 25000,  25000,  1, 1, 4, 'Herramienta', 'Disponible', 25000,  2000, 350, 1),
  ('Fumigadora de espalda','Fumigadora manual 20 L',  'Unidad', 1, 'unidad', 'unidad', 1, 2, 2, 1, 280000, 280000, 1, 1, 4, 'Herramienta', 'Disponible', 280000, 1500, 420, 1),
  ('Azadón',               'Azadón con cabo de madera','Unidad', 1, 'unidad', 'unidad', 1, 4, 4, 2, 32000,  32000,  1, 1, 4, 'Herramienta', 'Disponible', 32000,  2500, 600, 1);

-- ---------------------------------------------------------------------
-- 4. COSECHAS (tabla lotes_produccion)
-- ---------------------------------------------------------------------
INSERT INTO lotes_produccion
  (producto_agro_id, cultivo_id, lote_id, actividades_cosecha_id, calidad, cantidad_kg,
   stock_disponible_kg, costo_unitario_kg, costo_total, precio_sugerido_kg, destino,
   responsable, observaciones, fecha_cosecha, cantidad, unidad)
VALUES
  (1, (SELECT id FROM cultivos WHERE "nombreCultivo" = 'Plátano hartón' LIMIT 1), 3,
   (SELECT id FROM actividades WHERE nombre = 'Cosecha del plátano' LIMIT 1),
   'Primera', 1200, 800, 1500, 1800000, 2500, 'Venta local', 'Encargado de finca',
   'Racimos de buen tamaño', '2026-11-10', 1200, 'kg'),

  (2, (SELECT id FROM cultivos WHERE "nombreCultivo" = 'Tomate chonto' LIMIT 1), 1, NULL,
   'Primera', 300, 300, 1800, 540000, 3200, 'Plaza de mercado', 'Encargado de finca',
   'Primera recolección del ciclo', '2026-11-18', 300, 'kg'),

  (2, (SELECT id FROM cultivos WHERE "nombreCultivo" = 'Tomate chonto' LIMIT 1), 1, NULL,
   'Segunda', 80, 80, 1800, 144000, 1800, 'Venta local', 'Encargado de finca',
   'Tomate pequeño o con manchas leves', '2026-11-18', 80, 'kg');

COMMIT;

-- ---------------------------------------------------------------------
-- Verificación: cuántos registros quedaron en cada tabla
-- ---------------------------------------------------------------------
SELECT 'cultivos' AS tabla, COUNT(*) FROM cultivos
UNION ALL SELECT 'actividades', COUNT(*) FROM actividades
UNION ALL SELECT 'insumos', COUNT(*) FROM insumos
UNION ALL SELECT 'lotes_produccion', COUNT(*) FROM lotes_produccion;
