-- ============================================================================
--  AgroSoft - Corregir las tildes de las solicitudes del seed 23
--  Proyecto formativo SENA - Juan David Perdomo Valencia
-- ============================================================================
--  QUE PASO
--    PowerShell 5 manda el texto a docker en ASCII y cambia la a, e, o con
--    tilde y la n por "?": "G?mez", "Mu?oz". Este archivo esta escrito solo
--    en ASCII (las tildes van como U&'\00F3'), asi que llega bien.
--    (El seed 23 ya quedo escrito igual.)
--
--  COMO SE CORRE (PowerShell, en la carpeta del backend, con Docker arriba)
--    Get-Content -Raw -Encoding UTF8 database\seed\24-corregir-tildes-solicitudes.sql |
--      docker exec -i Agrosoft_DB sh -c 'psql -U "$POSTGRES_USER" -d "$POSTGRES_DB"'
-- ============================================================================
BEGIN;

UPDATE usuarios SET apellido = U&'G\00F3mez Restrepo'
 WHERE correo = 'laura.gomez@agrosoft.test';

UPDATE usuarios SET nombre = U&'Andr\00E9s Felipe', apellido = U&'Mu\00F1oz Cer\00F3n'
 WHERE correo = 'andres.munoz@agrosoft.test';

UPDATE usuarios SET nombre = U&'Jorge Eli\00E9cer',
       solicitud_registro = solicitud_registro
           || jsonb_build_object('cargo', U&'Coordinador acad\00E9mico del centro',
                                 'motivo', U&'Necesito administrar las fichas y aprobar a los instructores nuevos del programa de caf\00E9.')
 WHERE correo = 'jorge.paredes@agrosoft.test';

COMMIT;

SELECT nombre || ' ' || apellido AS persona, solicitud_registro->>'motivo' AS motivo
FROM usuarios WHERE correo LIKE '%@agrosoft.test' ORDER BY id;
