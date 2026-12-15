-- ============================================================================
--  AgroSoft - Ortografia de la Wiki EPA
--  Proyecto formativo SENA - Juan David Perdomo Valencia
-- ============================================================================
--  QUE HACE
--  1. Pone tildes y enes a las 5 fichas del seed 02 (se escribieron sin tildes
--     por el problema de PowerShell) y a sus etiquetas y temporadas.
--  2. Corrige los nombres de las fichas de AgroVision a minuscula despues de
--     la primera palabra ("Mancha de hierro", no "Mancha de Hierro").
--  3. Quita el punto doble de "spp.." en los nombres cientificos.
--  4. Corrige los tipos de EPA y los cultivos de la wiki (Cafe -> Cafe con tilde).
--  Se puede correr varias veces. Solo ASCII: las tildes van como U&'\00E9'.
-- ============================================================================
BEGIN;

UPDATE epas SET nombre = U&'Broca del caf\00E9',
       descripcion = U&'Hypothenemus hampei. Es la plaga de mayor impacto econ\00F3mico en el caf\00E9 colombiano. La hembra perfora el fruto y pone los huevos dentro del grano.',
       sintomas = 'Orificio de 1 mm en la corona del fruto, polvillo claro en la base, granos perforados y de bajo peso al beneficiar.',
       manejo_y_control = U&'Re-re cada ocho d\00EDas en \00E9poca seca para no dejar fruto en el \00E1rbol. Trampas con alcohol-metanol en los bordes. Beauveria bassiana cuando la infestaci\00F3n pasa del 2 %.',
       notas_estacionalidad = 'El pico coincide con los dos picos de cosecha del Huila: marzo-mayo y septiembre-noviembre.',
       temporadas = ARRAY['Lluvias', 'Cosecha'],
       etiquetas = ARRAY[U&'Caf\00E9', 'Fruto', 'Hypothenemus hampei']
 WHERE nombre IN ('Broca del cafe', U&'Broca del caf\00E9');

UPDATE epas SET nombre = 'Roya del cafeto',
       descripcion = U&'Hemileia vastatrix. Hongo que ataca la hoja y provoca defoliaci\00F3n severa, con p\00E9rdidas de hasta el 30 % de la producci\00F3n del a\00F1o siguiente.',
       sintomas = U&'Manchas amarillas en el env\00E9s de la hoja con polvo naranja. Ca\00EDda temprana de hojas y ramas desnudas.',
       manejo_y_control = U&'Sembrar variedades resistentes como Castillo o Cenicaf\00E9 1. Fertilizaci\00F3n balanceada. Fungicida sist\00E9mico si el porcentaje de hojas enfermas pasa del 5 %.',
       notas_estacionalidad = U&'Avanza m\00E1s r\00E1pido con lluvia continua y sombra excesiva.',
       temporadas = ARRAY['Lluvias'],
       etiquetas = ARRAY[U&'Caf\00E9', 'Hoja', 'Hemileia vastatrix']
 WHERE nombre IN ('Roya del cafeto', 'Roya del cafeto');

UPDATE epas SET nombre = 'Antracnosis de la mora',
       descripcion = U&'Colletotrichum spp. Afecta flores, frutos y ramas de la mora de Castilla; es la principal causa de p\00E9rdida en poscosecha.',
       sintomas = U&'Lesiones hundidas de color oscuro en el fruto, momificaci\00F3n y secamiento de las puntas de las ramas.',
       manejo_y_control = U&'Poda de ventilaci\00F3n y retiro de fruto momificado. Evitar riego por aspersi\00F3n. Mancozeb o productos a base de cobre en rotaci\00F3n.',
       notas_estacionalidad = U&'Se dispara en periodos de alta humedad relativa, sobre todo al final del a\00F1o.',
       temporadas = ARRAY['Lluvias'],
       etiquetas = ARRAY['Mora', 'Fruto', 'Colletotrichum']
 WHERE nombre IN ('Antracnosis de la mora', 'Antracnosis de la mora');

UPDATE epas SET nombre = 'Hormiga arriera',
       descripcion = U&'Atta spp. Corta hojas y brotes tiernos para cultivar su hongo. Un nido grande puede defoliar \00E1rboles j\00F3venes en pocas noches.',
       sintomas = U&'Hojas cortadas en forma de media luna, senderos limpios en el suelo y mont\00EDculos de tierra suelta sobre el nido.',
       manejo_y_control = U&'Ubicar la boca del nido y aplicar cebo granulado. No remover el mont\00EDculo antes de aplicar. Revisar a los 15 d\00EDas.',
       notas_estacionalidad = U&'M\00E1s activa en \00E9poca seca, cuando sale a forrajear de noche.',
       temporadas = ARRAY['Verano'],
       etiquetas = ARRAY['Aguacate', U&'Pl\00E1tano', 'Atta']
 WHERE nombre IN ('Hormiga arriera', 'Hormiga arriera');

UPDATE epas SET nombre = 'Coquito',
       descripcion = U&'Cyperus rotundus. Arvense de hoja angosta muy agresiva; se reproduce por tub\00E9rculos y compite fuerte por nitr\00F3geno.',
       sintomas = U&'Macollas de hojas acanaladas y brillantes, inflorescencia pardo-rojiza. Cadenas de tub\00E9rculos al arrancar la planta.',
       manejo_y_control = U&'Manejo integrado: cobertura noble, plateo manual y solo en \00FAltimo caso herbicida sist\00E9mico. Arrancarlo sin sacar el tub\00E9rculo lo multiplica.',
       notas_estacionalidad = U&'Presente todo el a\00F1o; se nota m\00E1s cuando el cultivo est\00E1 reci\00E9n sembrado.',
       temporadas = ARRAY[U&'Todo el a\00F1o'],
       etiquetas = ARRAY['Arvense', 'Suelo', 'Cyperus rotundus']
 WHERE nombre IN ('Coquito', 'Coquito');

UPDATE epas SET nombre = 'Mancha de hierro' WHERE nombre = 'Mancha de Hierro';
UPDATE epas SET nombre = 'Minador de la hoja' WHERE nombre = 'Minador de la Hoja';
UPDATE epas SET nombre = 'Quema del cogollo' WHERE nombre = 'Quema del Cogollo';
UPDATE epas SET nombre = U&'Antracnosis del caf\00E9' WHERE nombre = U&'Antracnosis del Caf\00E9';

-- Punto doble al final ("Phoma spp..")
UPDATE epas SET descripcion = regexp_replace(descripcion, '\.\.$', '.') WHERE descripcion LIKE '%..';

UPDATE wiki_tipo_epa SET descripcion = U&'Insectos, \00E1caros y otros animales que da\00F1an el cultivo.' WHERE nombre = 'Plaga';
UPDATE wiki_tipo_epa SET descripcion = 'Plantas que compiten con el cultivo por agua y nutrientes.' WHERE nombre = 'Arvense';
UPDATE tipos_cultivos_wiki SET nombre = U&'Caf\00E9' WHERE nombre = 'Cafe';
UPDATE tipos_cultivos_wiki SET nombre = U&'Pl\00E1tano', descripcion = U&'Musa paradisiaca, variedad hart\00F3n.' WHERE nombre = 'Platano';

COMMIT;

SELECT id, nombre, left(descripcion, 60) AS descripcion FROM epas WHERE eliminado_en IS NULL ORDER BY id;
SELECT nombre FROM tipos_cultivos_wiki ORDER BY id;
