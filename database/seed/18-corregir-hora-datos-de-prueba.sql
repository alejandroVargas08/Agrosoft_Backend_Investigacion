-- ============================================================================
--  AgroSoft - Corregir la hora de los datos de prueba 14 y 17
--  Proyecto formativo SENA - Juan David Perdomo Valencia
-- ============================================================================
--  QUE PASO
--    Los scripts 14 y 17 se corrieron con la base en hora UTC. Las columnas
--    de fecha no guardan zona horaria y el backend las lee como hora de
--    Colombia, asi que lo sembrado quedo 5 horas en el futuro: una
--    notificacion de hace 2 horas salia como "Ahora".
--    (Los scripts ya traen SET timezone y no vuelve a pasar.)
--
--  QUE HACE
--    Le resta 5 horas a las fechas de lo que sembraron esos dos scripts:
--    notificaciones, novedades y asignaciones de sus actividades.
--
--  COMO SE CORRE (UNA SOLA VEZ)
--    Get-Content -Raw -Encoding UTF8 database\seed\18-corregir-hora-datos-de-prueba.sql |
--      docker exec -i Agrosoft_DB sh -c 'psql -U "$POSTGRES_USER" -d "$POSTGRES_DB"'
--    Si se corre dos veces, resta otras 5 horas: no hace falta repetirlo.
-- ============================================================================
BEGIN;

UPDATE notificaciones
SET creado_en = creado_en - INTERVAL '5 hours'
WHERE mensaje IN (
    'Te asignaron "Plateo y desyerba en aguacate". Vence manana.',
    'Te asignaron "Cosecha de mora".',
    'Te asignaron "Revision de goteros en El Mirador".',
    'Tu instructor devolvio "Control de antracnosis en mora" con comentarios.',
    'Tu instructor aprobo "Recoleccion de cafe - tercer pase".',
    'Tu instructor respondio tu reporte de la guadana.',
    'Hay entregas nuevas de "Monitoreo de broca en cafe".',
    'Un aprendiz reporto insumo bajo para el control de antracnosis.',
    'Un aprendiz reporto hojas amarillas en el lulo.',
    '"Aplicacion foliar en lulo" vence manana. Recuerda entregarla con evidencias.',
    'Te asignaron "Muestreo de suelo para analisis" en el Lote Los Naranjos.',
    'Tu instructor dejo un comentario en "Control de antracnosis en mora".',
    'Tu instructor recibio "Monitoreo de broca en cafe" y la esta revisando.',
    'La fecha limite de "Cosecha de mora" se movio dos dias.',
    'Tu instructor aprobo "Poda de formacion en aguacate". Sumaste 6 horas.',
    'Tu instructor respondio tu reporte sobre la guadana.',
    'Te asignaron "Revision de goteros en El Mirador".',
    'Tu instructor aprobo "Recoleccion de cafe - tercer pase". Sumaste 8 horas.',
    'Ya haces parte de la ficha de tu instructor. Aqui veras tus tareas y avisos.'
);

UPDATE novedades
SET created_at    = created_at - INTERVAL '5 hours',
    respondida_en = respondida_en - INTERVAL '5 hours'
WHERE descripcion IN (
    'Queda muy poco fungicida para el control de antracnosis, no alcanza para todo el sublote.',
    'La guadana no arranca, parece que es la bujia.',
    'Vi hojas amarillas en varias plantas de lulo cerca de la valvula de riego.'
);

UPDATE actividad_asignaciones aa
SET iniciada_en  = iniciada_en  - INTERVAL '5 hours',
    entregada_en = entregada_en - INTERVAL '5 hours',
    revisada_en  = revisada_en  - INTERVAL '5 hours'
FROM actividades a
WHERE a.id = aa.actividad_id
  AND a.nombre IN ('Poda de formacion en aguacate', 'Recoleccion de cafe - tercer pase',
                   'Monitoreo de broca en cafe', 'Aplicacion foliar en lulo',
                   'Control de antracnosis en mora');

COMMIT;
