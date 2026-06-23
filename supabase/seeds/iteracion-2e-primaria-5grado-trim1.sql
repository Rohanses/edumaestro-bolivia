-- ════════════════════════════════════════════════════════════════════
-- ITERACIÓN 2e — Primaria · 5° Grado · Trimestre 1 · PDC N° 1
-- 4 áreas core: Comunicación y Lenguajes · Matemática ·
--               Ciencias Naturales · Ciencias Sociales
-- Progresión desde 4°: texto argumentativo/periodístico · números
-- hasta 1.000.000/fracciones/división · la célula/sistemas locomotor
-- y nervioso/ecosistemas bolivianos · Colonia/Independencia/Estado
-- ════════════════════════════════════════════════════════════════════
-- PRERREQUISITO: schema-v2.sql ejecutado.
-- ════════════════════════════════════════════════════════════════════

-- ──────────────────────────────────────────────────────────────────
-- 1. OBJETIVOS DE APRENDIZAJE (2 variantes × 4 áreas = 8 filas)
-- ──────────────────────────────────────────────────────────────────

INSERT INTO public.cat_objetivos_aprendizaje
  (nivel, area, grado, trimestre, num_pdc, texto, variante, ejes, notas)
VALUES

-- COMUNICACIÓN Y LENGUAJES
('Primaria','Comunicación y Lenguajes','5°',1,1,
 'Lee, analiza y produce textos argumentativos, crónicas y reportajes del entorno boliviano identificando la intención comunicativa, las ideas del autor y los recursos del lenguaje periodístico, para desarrollar el pensamiento crítico, la expresión fundamentada y la participación ciudadana informada.',
 1, ARRAY['Educación intracultural, intercultural y plurilingüe'],
 'Variante A: énfasis en análisis crítico y producción periodística. Verbo: Lee, analiza y produce.'),
('Primaria','Comunicación y Lenguajes','5°',1,1,
 'Comprende la estructura y los recursos del texto argumentativo y del texto periodístico boliviano, construye argumentos fundados en evidencia y produce textos expositivo-argumentativos breves con coherencia, cohesión y corrección ortográfica, ejercitando la ciudadanía comunicativa activa.',
 2, ARRAY['Educación intracultural, intercultural y plurilingüe','Educación comunitaria'],
 'Variante B: énfasis en argumentación con evidencia y escritura cohesionada. Verbo: Comprende y construye.'),

-- MATEMÁTICA
('Primaria','Matemática','5°',1,1,
 'Lee, escribe, ordena y opera números naturales hasta 1.000.000 y números decimales en contextos reales, aplica los algoritmos de multiplicación de 2×2 cifras y de la división exacta e inexacta, e introduce el concepto de fracción y sus operaciones básicas para resolver situaciones problemáticas de la economía, la ciencia y la vida cotidiana boliviana.',
 1, ARRAY['Educación productiva territorial'],
 'Variante A: énfasis en sistema numérico ampliado, algoritmos y fracciones. Verbo: Lee y opera.'),
('Primaria','Matemática','5°',1,1,
 'Aplica el valor posicional extendido hasta el millón y los números decimales, domina los algoritmos de multiplicación y división con reagrupación, y utiliza el concepto de fracción como parte de un todo y como cociente para resolver situaciones de reparto, producción y medición en contextos de la comunidad boliviana, fortaleciendo el razonamiento proporcional.',
 2, ARRAY['Educación productiva territorial','Educación comunitaria'],
 'Variante B: énfasis en fracciones y razonamiento proporcional. Verbo: Aplica y utiliza.'),

-- CIENCIAS NATURALES
('Primaria','Ciencias Naturales','5°',1,1,
 'Describe la célula como unidad fundamental de la vida diferenciando la célula animal de la vegetal, explica el funcionamiento del sistema locomotor y nervioso del cuerpo humano, y analiza las relaciones tróficas y el equilibrio de los ecosistemas bolivianos para promover actitudes de cuidado de la salud y del medio ambiente.',
 1, ARRAY['Educación productiva territorial','Educación en convivencia con la Madre Tierra'],
 'Variante A: énfasis en célula, sistemas corporales y ecosistemas. Verbo: Describe y analiza.'),
('Primaria','Ciencias Naturales','5°',1,1,
 'Investiga la célula como unidad de vida comparando tipos y organelos, relaciona el cuidado del sistema locomotor y nervioso con hábitos saludables concretos, y construye cadenas y redes tróficas de ecosistemas bolivianos reconociendo el impacto humano en el equilibrio ecológico de la Madre Tierra.',
 2, ARRAY['Educación productiva territorial','Educación en convivencia con la Madre Tierra'],
 'Variante B: énfasis en investigación y relación salud-ecosistema. Verbo: Investiga y construye.'),

-- CIENCIAS SOCIALES
('Primaria','Ciencias Sociales','5°',1,1,
 'Comprende y valora críticamente el proceso histórico de Bolivia desde la Colonia hasta el Estado Plurinacional (Constitución 2009), reconociendo la resistencia indígena, los actores de la Independencia y la organización del Estado boliviano actual para construir una identidad ciudadana crítica, plural y comprometida.',
 1, ARRAY['Educación intracultural, intercultural y plurilingüe','Educación comunitaria'],
 'Variante A: énfasis en proceso histórico y ciudadanía. Verbo: Comprende y valora.'),
('Primaria','Ciencias Sociales','5°',1,1,
 'Investiga los procesos históricos coloniales, independentistas y republicanos de Bolivia identificando las causas, los actores y las consecuencias de cada período, y describe la organización del Estado Plurinacional (CPE 2009, tres órganos, autonomías) para ejercer sus derechos ciudadanos con conciencia histórica y sentido de pertenencia.',
 2, ARRAY['Educación intracultural, intercultural y plurilingüe','Educación comunitaria'],
 'Variante B: énfasis en investigación histórica y derechos ciudadanos. Verbo: Investiga y describe.');

-- ──────────────────────────────────────────────────────────────────
-- 2. CONTENIDOS (3 por área = 12 filas)
-- ──────────────────────────────────────────────────────────────────

INSERT INTO public.cat_contenidos
  (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
VALUES

-- COMUNICACIÓN Y LENGUAJES
('Primaria','Comunicación y Lenguajes','5°',1,
 'El texto argumentativo: opinión, argumentos y contraargumentos',
 'Definición de texto argumentativo: texto que defiende una postura con razones. Estructura: TESIS (postura clara), ARGUMENTOS (razones con ejemplos, datos o citas), CONTRAARGUMENTOS (reconocer la postura contraria y refutarla), CONCLUSIÓN (reafirmar la tesis). Conectores argumentativos: porque, por lo tanto, sin embargo, aunque, en conclusión. Diferencia entre hecho (verificable) y opinión (subjetiva). El debate oral como forma de argumentación colectiva. Recursos retóricos básicos: pregunta retórica, ejemplo, cita de autoridad.',
 1, 4, 'Educación intracultural, intercultural y plurilingüe', ''),
('Primaria','Comunicación y Lenguajes','5°',1,
 'La crónica y el reportaje: textos periodísticos informativos',
 'El texto periodístico como registro de la realidad social. La NOTICIA: estructura de la pirámide invertida (lo más importante primero): titular, lead (qué, quién, cuándo, dónde, por qué), cuerpo con datos, fuentes. La CRÓNICA: relato periodístico de un evento en orden cronológico con descripción vívida. El REPORTAJE: investigación más profunda con contexto, testimonios y análisis. Tipos de fuentes: primarias (testigos, documentos originales) y secundarias (libros, noticias previas). Verificación de la información: distinción entre fuente confiable y rumor.',
 2, 4, 'Educación comunitaria', ''),
('Primaria','Comunicación y Lenguajes','5°',1,
 'Producción de textos argumentativos y expositivo-argumentativos',
 'El párrafo argumentativo: oración temática (tesis mini) + 2-3 argumentos con conectores + oración de cierre. La producción del ensayo corto (3-4 párrafos): introducción con tesis → desarrollo argumentativo (2 párrafos) → conclusión. Proceso de escritura: planificación (mapa argumental) → borrador → revisión (coherencia, conectores, ortografía) → versión final. Revisión entre pares con rúbrica sencilla. Uso de diccionario de sinónimos para evitar repeticiones. Corrección ortográfica: uso del punto y seguido, punto y aparte, dos puntos y comillas.',
 4, 4, 'Educación comunitaria', ''),

-- MATEMÁTICA
('Primaria','Matemática','5°',1,
 'Números naturales hasta 1.000.000 y números decimales',
 'Lectura, escritura y valor posicional hasta el millón: C.M. | D.M. | U.M. | C | D | U. Descomposición: 543.217 = 500.000 + 40.000 + 3.000 + 200 + 10 + 7. Números decimales: décimas, centésimas, milésimas. Representación en la recta numérica. Lectura: "tres coma catorce" (3,14). Comparación de decimales. Contextos reales: población de ciudades bolivianas, precios de mercado, medidas (1,5 m, 2,35 kg). Redondeo al entero, décima o centésima más cercana.',
 1, 4, 'Educación productiva territorial', ''),
('Primaria','Matemática','5°',1,
 'Multiplicación y división de números naturales',
 'Algoritmo de multiplicación de 2 cifras × 2 cifras (23 × 45) con reagrupación. Productos parciales. Propiedades: distributiva en el algoritmo. División exacta (12 ÷ 3 = 4) e inexacta (13 ÷ 3 = 4 resto 1). Algoritmo de la división: dividendo, divisor, cociente, resto. División por una cifra y por dos cifras (simplificado). Prueba de la división: (cociente × divisor) + resto = dividendo. Resolución de problemas de múltiples pasos con las cuatro operaciones. Relación multiplicación-división (operaciones inversas).',
 2, 4, 'Educación productiva territorial', ''),
('Primaria','Matemática','5°',1,
 'Fracciones: concepto, tipos, equivalencia y operaciones básicas',
 'Fracción como parte de un todo: numerador/denominador. Representación gráfica con figuras partidas. Tipos: propias (numerador < denominador), impropias (numerador ≥ denominador), mixtas (entero + fracción). Fracciones equivalentes: 1/2 = 2/4 = 3/6. Simplificación: dividir numerador y denominador por el MCD. Comparación de fracciones con igual denominador y con denominadores distintos. Suma y resta de fracciones con igual denominador. Fracción como cociente: 3/4 = 3 ÷ 4. Contextos: recetas, distancias, reparto de tierras, producción.',
 4, 4, 'Educación productiva', ''),

-- CIENCIAS NATURALES
('Primaria','Ciencias Naturales','5°',1,
 'La célula: unidad fundamental de la vida',
 'La célula como unidad básica de todos los seres vivos (Teoría celular de Schleiden y Schwann, 1839). Tipos de células: PROCARIOTAS (sin núcleo definido: bacterias) y EUCARIOTAS (con núcleo: animales, plantas, hongos). Célula animal vs. vegetal: semejanzas (membrana, citoplasma, núcleo, mitocondrias, ribosomas) y diferencias (pared celular, cloroplastos y vacuola grande solo en vegetal). Funciones básicas: membrana (selecciona qué entra y sale), núcleo (ADN, información hereditaria), mitocondria (energía), ribosoma (proteínas). Niveles de organización: célula → tejido → órgano → sistema → organismo.',
 1, 4, 'Educación productiva territorial', ''),
('Primaria','Ciencias Naturales','5°',1,
 'Sistemas locomotor y nervioso del cuerpo humano',
 'SISTEMA ÓSEO: 206 huesos en el adulto, clasificación (largos, cortos, planos, irregulares), articulaciones (fijas, semimóviles, móviles). SISTEMA MUSCULAR: músculos voluntarios (esqueléticos) e involuntarios (lisos, cardíaco). Trabajo conjunto: tendón une músculo a hueso; contracción y relajación. Higiene postural y prevención de lesiones. SISTEMA NERVIOSO: central (encéfalo: cerebro, cerebelo, bulbo + médula espinal) y periférico (nervios). La neurona: dendritas → cuerpo → axón → terminales. El arco reflejo: estímulo → receptor → nervio sensitivo → médula → nervio motor → efector → respuesta. Hábitos: descanso, alimentación, lectura, no drogas.',
 2, 4, 'Educación inclusiva', ''),
('Primaria','Ciencias Naturales','5°',1,
 'Ecosistemas bolivianos: cadenas tróficas y equilibrio ecológico',
 'Ecosistema: conjunto de seres vivos (biocenosis) + factores físicos (biotopo) en interacción. Componentes: PRODUCTORES (plantas: fotosíntesis), CONSUMIDORES primarios (herbívoros), secundarios (carnívoros), terciarios (superdepredadores), DESCOMPONEDORES (bacterias, hongos). Cadena trófica: pasto → llama → puma → descomponedores (Altiplano). Red trófica: múltiples cadenas interconectadas. Ecosistemas de Bolivia: bosque amazónico (biodiversidad), Altiplano (puna, fauna endémica: vicuña, suri, flamenco), Chaco (sequía y adaptaciones), yungas (transición). Amenazas: deforestación, minería, quema, caza furtiva. Equilibrio ecológico: si se extingue un eslabón, colapsa la cadena.',
 4, 4, 'Educación en convivencia con la Madre Tierra', ''),

-- CIENCIAS SOCIALES
('Primaria','Ciencias Sociales','5°',1,
 'La Colonia en Bolivia: conquista, mita y resistencia indígena',
 'Llegada de los españoles al Tawantinsuyu (1532): conquista violenta, Pizarro y Atahualpa. Fundación de ciudades coloniales: La Plata (Sucre, 1538), La Paz (1548), Potosí (1545). La mita minera de Potosí: trabajo forzado de indígenas en el Cerro Rico; millones de muertos. La encomienda y el tributo. La Iglesia y la evangelización: sincretismo religioso. Resistencias indígenas: Gran Rebelión Katarista 1781 (Tupac Katari y Bartolina Sisa, La Paz), Santos Marka Tola. El Cerro Rico y la economía colonial: "La ciudad que valía más que Europa". Legado colonial: idiomas, arquitectura, mestizaje.',
 1, 4, 'Educación intracultural, intercultural y plurilingüe', ''),
('Primaria','Ciencias Sociales','5°',1,
 'La Independencia de Bolivia: causas, proceso y fundación',
 'Causas de la Independencia: ideas ilustradas (Rousseau, Locke), crisis del Imperio Español (invasión napoleónica 1808), desigualdad colonial, criollos que quieren el poder. El Primer Grito Libertario: 25 de mayo de 1809 en Chuquisaca (La Paz fue el 16 de julio). Las guerras de independencia (1809-1825): guerrilleros y montoneras, Juana Azurduy de Padilla. Bolívar y Sucre: la Batalla de Ayacucho (1824) y la liberación del Alto Perú. 6 de agosto de 1825: Acta de la Independencia en Sucre. Fundadores: Simón Bolívar (nombre), Antonio José de Sucre (primer presidente). La primera Constitución (1826).',
 2, 4, 'Educación intracultural, intercultural y plurilingüe', ''),
('Primaria','Ciencias Sociales','5°',1,
 'El Estado Plurinacional de Bolivia: Constitución 2009 y organización',
 'Bolivia como Estado Plurinacional: reconocimiento de 36 naciones y pueblos indígena originario campesinos (CPE 2009, Art. 1). La Nueva Constitución Política del Estado (2009): proceso constituyente, Asamblea Constituyente, referéndum. Los CUATRO ÓRGANOS del Estado: Ejecutivo (presidente + ministros), Legislativo (Asamblea: Cámara de Senadores y Cámara de Diputados), Judicial (Tribunal Supremo, Agroambiental, Constitucional Plurinacional), Electoral (TSE). Las AUTONOMÍAS: departamental, regional, municipal e indígena origina campesina. Derechos fundamentales en la CPE: a la vida, educación, salud, tierra, idioma propio. La democracia intercultural: representativa, directa y comunitaria.',
 4, 4, 'Educación comunitaria', '');

-- ══════════════════════════════════════════════════════════════════
-- 3. SECUENCIAS
-- ══════════════════════════════════════════════════════════════════

-- ────────────────────────────────────────────────────────
-- SEQ 1: Com. y Lenguajes · C1 · "El gran debate del aula"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Primaria' AND area='Comunicación y Lenguajes' AND grado='5°'
      AND trimestre=1 AND titulo='El texto argumentativo: opinión, argumentos y contraargumentos';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Comunicación y Lenguajes','Práctica',
   'Presentamos un tema polémico del entorno escolar: "¿Debería haber recreo más largo en la escuela?" o "¿Los celulares deberían permitirse en clase?" Cada estudiante escribe en una tarjeta SU POSTURA (a favor / en contra) con UNA razón. Leemos las tarjetas en voz alta sin juzgar. Separamos el aula en dos lados: a favor y en contra. Cada lado tiene 3 minutos para conversar sus razones. Un vocero de cada lado las comparte. La maestra anota en la pizarra las razones de ambos lados. ¿Podemos convencer al otro lado? (Práctica)',
   '40 min') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Comunicación y Lenguajes','Teoría',
   'Aprendemos la estructura del texto argumentativo: TESIS (postura clara en 1-2 oraciones), ARGUMENTOS (razones + ejemplos o datos que la apoyan; mínimo 2-3), CONTRAARGUMENTO (reconocer la postura contraria: "Si bien es cierto que...") + REFUTACIÓN ("sin embargo, ..."), CONCLUSIÓN (reafirmar la tesis con una frase memorable). Conectores clave: PARA ARGUMENTAR (porque, ya que, por lo tanto, esto demuestra que), PARA CONTRAARGUMENTAR (aunque, si bien, a pesar de), PARA CONCLUIR (en conclusión, en definitiva, por todo lo anterior). La diferencia entre HECHO (comprobable: "Bolivia tiene 36 naciones") y OPINIÓN ("Bolivia es el mejor país"). (Teoría)',
   '35 min') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Comunicación y Lenguajes','Producción',
   'Realizamos "El gran debate del aula" sobre un tema boliviano: "¿Debería Bolivia producir más litio o proteger el salar?" o "¿Es importante aprender una lengua originaria en la escuela?". Paso 1: individualmente escribimos el esquema argumental: tesis + 3 argumentos + 1 contraargumento + conclusión (10 minutos). Paso 2: debate oral por equipos de 4 (2 a favor, 2 en contra): 2 min para argumentar, 1 min para refutar, 1 min para concluir. Paso 3: individualmente redactamos el texto argumentativo completo (12-15 oraciones) aplicando la estructura y los conectores aprendidos. (Producción)',
   '80 min') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Comunicación y Lenguajes','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre el texto argumentativo? ¿Cuál fue el argumento más difícil de construir y por qué? ¿Cambié de opinión durante el debate? ¿Qué diferencia hay entre argumentar y discutir? ¿Para qué me sirve saber argumentar en la vida cotidiana, en la familia y en la comunidad? (Valoración)',
   '20 min') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Comunicación y Lenguajes','SER',
   'Escucha activamente las posturas contrarias, respeta las opiniones ajenas durante el debate y reconoce que el desacuerdo fundamentado es una forma de aprendizaje colectivo.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Comunicación y Lenguajes','SABER',
   'Reconoce la estructura del texto argumentativo (tesis, argumentos, contraargumento, conclusión), diferencia hecho de opinión y conoce los conectores argumentativos, contrastivos y conclusivos.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Comunicación y Lenguajes','HACER',
   'Elabora el esquema argumental de un tema boliviano, participa en el debate oral con argumentos y refutaciones, y redacta el texto argumentativo completo aplicando la estructura y los conectores adecuados.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'El gran debate del aula',
    'Debate oral estructurado sobre tema boliviano (litio o salar, lenguas originarias) y producción del texto argumentativo completo con esquema previo.',
    'productiva', 6, 'basicos', 'bs_0_10', 3,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 2: Com. y Lenguajes · C2 · "El periódico de la escuela"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Primaria' AND area='Comunicación y Lenguajes' AND grado='5°'
      AND trimestre=1 AND titulo='La crónica y el reportaje: textos periodísticos informativos';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Comunicación y Lenguajes','Práctica',
   'La maestra trae 2 noticias bolivianas recortadas o escritas (sin fuente visible): una noticia verificable (actividad oficial, dato oficial) y una noticia falsa o exagerada. Las leemos en voz alta. Los estudiantes votan cuál es verdadera y cuál falsa, explicando por qué. Analizamos: ¿qué señales usaron para decidir? ¿Hay titular sensacionalista? ¿Hay fuentes citadas? ¿Hay fecha y lugar? ¿Podemos verificar el dato? Conversamos sobre la responsabilidad del periodismo y los riesgos de la desinformación. (Práctica)',
   '40 min') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Comunicación y Lenguajes','Teoría',
   'Aprendemos los géneros periodísticos. La NOTICIA: responde 6 preguntas (qué, quién, cuándo, dónde, cómo, por qué), estructura de pirámide invertida (lo más importante primero). La CRÓNICA: relato en orden cronológico de un evento con descripción vívida (feria, partido, acto cívico). El REPORTAJE: investigación amplia con contexto histórico, testimonios de fuentes y análisis; puede tener entrevistas. FUENTES: primaria (testigo directo, documento original, comunicado oficial) vs. secundaria (libro, noticia anterior, enciclopedia). Verificar = confirmar con al menos 2 fuentes distintas. El titular: breve, preciso, no engañoso. (Teoría)',
   '35 min') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Comunicación y Lenguajes','Producción',
   'Producimos "El periódico de la escuela": grupos de 3-4 eligen un evento real de la escuela o comunidad (un acto cívico, un problema del barrio, el inicio del año escolar, una actividad cultural). Cada grupo produce: (a) UNA NOTICIA con titular + lead (las 6 W) + 3 párrafos del cuerpo; (b) UNA CRÓNICA del mismo evento en orden cronológico con detalles vívidos (descripción de ambiente, diálogos, sensaciones). Maquetamos en una hoja grande como periódico mural. Exponemos el periódico al resto del curso; los lectores identifican qué género es cada texto y dicen si convencen. (Producción)',
   '80 min') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Comunicación y Lenguajes','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre los textos periodísticos? ¿Cuál fue lo más difícil de redactar: el titular, el lead o el cuerpo? ¿Cómo voy a leer las noticias de ahora en adelante? ¿Por qué es peligrosa la información falsa en la comunidad? ¿Qué tipo de periodista me gustaría ser si eligiera esa carrera? (Valoración)',
   '20 min') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Comunicación y Lenguajes','SER',
   'Desarrolla sentido crítico ante la información mediática, valora la verificación de fuentes como responsabilidad ciudadana y respeta la privacidad de las personas al informar sobre eventos reales.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Comunicación y Lenguajes','SABER',
   'Diferencia los géneros periodísticos (noticia, crónica, reportaje) por su estructura y propósito, conoce la pirámide invertida, las 6 preguntas de la noticia y la distinción entre fuentes primarias y secundarias.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Comunicación y Lenguajes','HACER',
   'Redacta una noticia con titular, lead (las 6 W) y cuerpo en 3 párrafos, y una crónica del mismo evento en orden cronológico con detalles descriptivos, presentando ambos en formato de periódico mural.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'El periódico de la escuela',
    'Producción de noticia + crónica de un evento real escolar o comunitario, maquetado como periódico mural y expuesto al curso.',
    'productiva', 6, 'basicos', 'bs_0_10', 3,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 3: Com. y Lenguajes · C3 · "Mi primer ensayo"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Primaria' AND area='Comunicación y Lenguajes' AND grado='5°'
      AND trimestre=1 AND titulo='Producción de textos argumentativos y expositivo-argumentativos';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Comunicación y Lenguajes','Práctica',
   'Leemos juntos un ensayo corto escrito por un estudiante de 6° grado sobre "por qué debería haber más árboles en nuestra escuela". Identificamos en el texto: ¿cuál es la tesis? ¿cuántos argumentos hay? ¿usa conectores? ¿hay contraargumento? ¿cómo termina? Luego cada uno elige UN tema que le interese de la vida escolar o comunitaria boliviana y escribe en 3 minutos el mayor número de ideas a favor que se le ocurran. Compartimos en parejas y elegimos el argumento más fuerte de cada uno. (Práctica)',
   '35 min') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Comunicación y Lenguajes','Teoría',
   'Aprendemos el proceso de escritura del ensayo corto (3-4 párrafos). PLANIFICACIÓN: el mapa argumental (tesis central + 2-3 razones + 1 contra + 1 conclusión). BORRADOR: escribir sin borrar, concentrándose en las ideas. REVISIÓN con la lista de control: ¿la tesis es clara? ¿cada párrafo tiene oración temática? ¿uso conectores variados? ¿hay ortografía incorrecta? ¿las palabras se repiten mucho? CORRECCIÓN: usar el diccionario de sinónimos para la variedad léxica. El PÁRRAFO ARGUMENTATIVO: oración temática → 2-3 razones con ejemplos → oración de cierre. Correctores de ortografía: puntuación, uso de b/v, h, ll/y, mayúsculas al inicio de oración y en nombres propios. (Teoría)',
   '30 min') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Comunicación y Lenguajes','Producción',
   'Escribimos "Mi primer ensayo" sobre un tema boliviano elegido: sugerencias: la importancia del idioma aymara/quechua en la escuela, por qué Bolivia debe proteger la Amazonía, la importancia del deporte en la educación, por qué debería haber más libros en la biblioteca. Proceso completo: (1) Mapa argumental en 10 min; (2) Borrador en 20 min; (3) Revisión con lista de control en 10 min; (4) Revisión en parejas (cada uno lee el ensayo del compañero y señala 2 puntos fuertes y 1 para mejorar); (5) Versión final en limpio. El ensayo debe tener: mínimo 12 oraciones, 3 conectores argumentativos distintos, un contraargumento y corrección ortográfica. (Producción)',
   '80 min') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Comunicación y Lenguajes','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre la escritura de ensayos? ¿Cuál fue el paso más difícil: planificar, escribir o revisar? ¿Cambié algo de mi borrador al releerlo? ¿Por qué es importante revisar lo que escribimos? ¿Sobre qué otro tema boliviano me gustaría escribir un ensayo? (Valoración)',
   '20 min') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Comunicación y Lenguajes','SER',
   'Asume la escritura como proceso que implica planificar, revisar y mejorar, valorando la retroalimentación del compañero como herramienta de crecimiento y no como crítica personal.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Comunicación y Lenguajes','SABER',
   'Conoce el proceso de escritura (planificación, borrador, revisión, versión final), la estructura del ensayo corto y del párrafo argumentativo, y las normas ortográficas de puntuación, b/v, h y mayúsculas.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Comunicación y Lenguajes','HACER',
   'Escribe un ensayo corto sobre tema boliviano completando las 4 etapas del proceso (mapa argumental, borrador, revisión con lista de control, versión final), con tesis clara, conectores variados, contraargumento y corrección ortográfica.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Mi primer ensayo',
    'Proceso completo de escritura del ensayo corto sobre tema boliviano: mapa argumental → borrador → revisión en parejas → versión final.',
    'productiva', 6, 'basicos', 'bs_0_10', 3,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 4: Matemática · C1 · "Un millón de bolivianos"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
  v_rec_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Primaria' AND area='Matemática' AND grado='5°'
      AND trimestre=1 AND titulo='Números naturales hasta 1.000.000 y números decimales';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Matemática','Práctica',
   'Presentamos datos reales de Bolivia en la pizarra: población de Santa Cruz (2.312.000 hab.), extensión de Bolivia (1.098.581 km²), precio del litio por tonelada ($18.000 USD), altitud del vuelo de avión (10.600 m), distancia La Paz–Buenos Aires (1.934 km), goles en el campeonato mundial de 1930 (70 goles). Cada estudiante elige un dato y lo representa en la tabla de valor posicional ampliada. También presentamos precios de mercado con decimales: 1 kg de papa = Bs. 2,50. Leemos en voz alta los decimales: "dos coma cincuenta". (Práctica)',
   '40 min') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Matemática','Teoría',
   'Ampliamos la tabla de valor posicional: C.M. | D.M. | U.M. | C | D | U (centenas de millar, decenas de millar, unidades de millar, centenas, decenas, unidades). 1.000.000 = 10 centenas de millar. Descomponemos: 743.256 = 700.000 + 40.000 + 3.000 + 200 + 50 + 6. Para decimales: la coma separa los enteros de los decimales. Primera decimal = décimas (1/10), segunda = centésimas (1/100), tercera = milésimas (1/1000). 2,75 = 2 + 7/10 + 5/100. Comparación de decimales: 2,5 > 2,49 porque la décima es mayor. Redondeo: 3,67 → décima más cercana = 3,7; al entero = 4. (Teoría)',
   '35 min') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Matemática','Producción',
   'Elaboramos "El libro de los números grandes de Bolivia": cada grupo recibe 3 fichas con datos reales de Bolivia (población, extensión, producción, precios). Para cada dato: escribe el número en cifras y en palabras, descompone, ubica en la tabla de valor posicional y redondea al millar o centena más cercana. Individualmente en el cuaderno: (a) completar 10 ejercicios de lectura, escritura y descomposición hasta 1.000.000; (b) ordenar 8 números decimales de menor a mayor; (c) resolver 5 problemas contextualizados con decimales (precios de mercado, medidas). (Producción)',
   '60 min') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Matemática','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre los números hasta el millón y los decimales? ¿Qué me resulta más difícil: los números grandes o los decimales? ¿En qué situaciones de la vida real usamos números hasta el millón? ¿Cuándo usamos los decimales en el mercado, en recetas, en el deporte? ¿Qué truco uso para no confundirme con los decimales? (Valoración)',
   '20 min') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Matemática','SER',
   'Muestra curiosidad por los datos numéricos de Bolivia y trabaja con exactitud al representar, descomponer y comparar números grandes y decimales.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Matemática','SABER',
   'Comprende el valor posicional hasta 1.000.000 con las columnas C.M., D.M., U.M., C, D, U; conoce la notación decimal (décimas, centésimas, milésimas) y el procedimiento de redondeo al entero, décima o centésima.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Matemática','HACER',
   'Lee, escribe, descompone y ordena números naturales hasta 1.000.000 y números decimales con hasta tres cifras decimales en contextos reales de Bolivia, y los redondea al orden indicado.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_recursos_didacticos (area, nivel, tipo, titulo, descripcion) VALUES
  ('Matemática','Primaria','material',
   'Tabla de valor posicional ampliada hasta el millón',
   'Cartel o ficha imprimible con las columnas C.M. | D.M. | U.M. | C | D | U y la extensión decimal (décimas, centésimas, milésimas), con fichas de colores para insertar cifras y visualizar la posición.')
  RETURNING id INTO v_rec_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Un millón de bolivianos',
    'Datos reales de Bolivia (población, extensión, precios) para leer, escribir, descomponer y comparar números hasta 1.000.000 y decimales.',
    'investigativa', 4, 'basicos', 'bs_0_10', 3,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[v_rec_id], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 5: Matemática · C2 · "La fábrica del aula: multiplicar y dividir"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Primaria' AND area='Matemática' AND grado='5°'
      AND trimestre=1 AND titulo='Multiplicación y división de números naturales';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Matemática','Práctica',
   'Presentamos la situación: "Una cooperativa textil de Cochabamba produce 34 chompas por día. ¿Cuántas produce en 28 días? Si esas chompas se envían en cajas de 6, ¿cuántas cajas completas hay y cuántas chompas sobran?" Los estudiantes intentan resolver con los algoritmos que conocen. Cada grupo propone su método (suma repetida, estimación, algoritmo vertical). Debatimos qué método es más eficiente para números grandes. Estimamos el resultado antes de calcular. (Práctica)',
   '40 min') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Matemática','Teoría',
   'Formalizamos el ALGORITMO DE MULTIPLICACIÓN 2×2 cifras. Ejemplo: 34 × 28. Método por productos parciales: 34 × 8 = 272 (primer parcial); 34 × 20 = 680 (segundo parcial); 272 + 680 = 952. Método vertical con reagrupación: se organiza igual pero sin separar. Verificación con estimación (30 × 30 = 900, cercano a 952 ✓). Para la DIVISIÓN: términos (dividendo ÷ divisor = cociente, resto). Algoritmo de la división (galera): dividir → multiplicar → restar → bajar. División exacta: resto = 0. División inexacta: queda resto ≠ 0. Prueba: cociente × divisor + resto = dividendo. Relación inversa: si 34 × 28 = 952, entonces 952 ÷ 28 = 34. (Teoría)',
   '40 min') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Matemática','Producción',
   'Simulamos "La fábrica del aula": grupos de 4 reciben una tarjeta de producción con datos de una empresa boliviana inventada (productores de quinua, tejedoras, panadería, ganadería). Deben resolver 4 problemas usando multiplicación y división: ¿cuánto producen en N días? ¿cuántas cajas de M se llenan? ¿cuánto gana cada trabajador si se divide el total en partes iguales? ¿cuánto sobra? Presentamos los resultados con la verificación de cada operación. Individualmente: 8 multiplicaciones de 2×2 cifras y 6 divisiones con prueba en el cuaderno. (Producción)',
   '80 min') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Matemática','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre multiplicar y dividir números grandes? ¿Cuál de los dos algoritmos me resultó más difícil de aprender? ¿Por qué es importante verificar el resultado? ¿Cómo usan la multiplicación y la división los productores, los comerciantes y las familias en la vida real? ¿Qué error cometí más seguido y cómo lo evitaré? (Valoración)',
   '20 min') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Matemática','SER',
   'Trabaja con precisión y perseverancia en los cálculos, verifica sus resultados y valora la exactitud matemática como herramienta de la vida productiva y económica de la comunidad.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Matemática','SABER',
   'Comprende el algoritmo de multiplicación de 2×2 cifras por productos parciales y el algoritmo de la división (dividir, multiplicar, restar, bajar), diferencia división exacta de inexacta y conoce la relación inversa entre multiplicación y división.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Matemática','HACER',
   'Resuelve multiplicaciones de 2 cifras × 2 cifras y divisiones con su verificación (prueba) en situaciones de producción y economía boliviana, estimando el resultado antes de calcular.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'La fábrica del aula: multiplicar y dividir',
    'Simulación de empresa boliviana con problemas de multiplicación 2×2 y división con prueba; verificación de cada operación en contexto productivo.',
    'productiva', 6, 'basicos', 'bs_0_10', 3,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 6: Matemática · C3 · "El mercado de las fracciones"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Primaria' AND area='Matemática' AND grado='5°'
      AND trimestre=1 AND titulo='Fracciones: concepto, tipos, equivalencia y operaciones básicas';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Matemática','Práctica',
   'Traemos al aula una naranja, una hoja de papel y una barra de chocolate (o dibujos en papel). Dividimos la naranja en 4 partes iguales. Preguntamos: si me como 3 partes, ¿qué fracción comí? ¿Qué fracción sobra? Dividimos la hoja en 8 partes, sombreamos 3. ¿Es la misma cantidad que 3/4 de la naranja? Comparamos. Luego presentamos el escenario: "En la feria, una señora tiene 12 litros de aceite. Vendió 3/4 de su aceite. ¿Cuántos litros vendió?" Discutimos cómo resolver. (Práctica)',
   '40 min') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Matemática','Teoría',
   'Aprendemos qué es una FRACCIÓN: parte de un todo, representada como a/b (numerador/denominador). El denominador dice en cuántas partes iguales se divide el todo; el numerador dice cuántas partes tomamos. TIPOS: PROPIA (3/4: numerador < denominador, menor que 1), IMPROPIA (5/4: numerador ≥ denominador, igual o mayor que 1), MIXTA (1¼: entero + fracción propia). EQUIVALENCIA: 1/2 = 2/4 = 3/6 (multiplicamos o dividimos numerador y denominador por el mismo número). SIMPLIFICACIÓN: dividir por el MCD. COMPARACIÓN con igual denominador: 3/7 > 2/7. SUMA Y RESTA con igual denominador: 3/7 + 2/7 = 5/7 (solo se suman los numeradores). FRACCIÓN COMO COCIENTE: 3/4 = 3 ÷ 4 = 0,75. (Teoría)',
   '40 min') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Matemática','Producción',
   'Simulamos "El mercado de las fracciones": 5 puestos con situaciones de reparto boliviano. Cada grupo rota por los puestos (5 min c/u): (1) Puesto de quinua: representar fracciones con dibujos y clasificar propias/impropias; (2) Puesto de leche: encontrar fracciones equivalentes; (3) Puesto de charque: comparar fracciones con igual denominador; (4) Puesto de pan: sumar y restar fracciones con igual denominador; (5) Puesto de mote: convertir fracción en decimal y en mixta. Al final, cada estudiante elabora individualmente "Mi receta con fracciones" usando al menos 5 fracciones con nombres de ingredientes bolivianos. (Producción)',
   '80 min') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Matemática','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre las fracciones? ¿Qué tipo de fracción me confunde más: propia, impropia o mixta? ¿Para qué usan las fracciones los cocineros, los constructores o los médicos? ¿Cómo saber si dos fracciones son equivalentes sin calcular? ¿Qué conexión hay entre las fracciones y los números decimales que aprendí antes? (Valoración)',
   '20 min') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Matemática','SER',
   'Valora las fracciones como herramienta de reparto justo y colabora con equidad en los puestos del mercado, asumiendo con responsabilidad los roles de cada actividad.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Matemática','SABER',
   'Comprende el concepto de fracción (parte de un todo y como cociente), diferencia los tipos (propia, impropia, mixta), explica la equivalencia y simplificación, y conoce la operación de suma y resta con igual denominador.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Matemática','HACER',
   'Representa, clasifica, compara y opera fracciones (suma y resta con igual denominador) en situaciones de reparto y mercado boliviano, y convierte fracciones a su equivalente decimal y mixto.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'El mercado de las fracciones',
    'Cinco puestos rotatorios de mercado boliviano para clasificar, comparar, operar y convertir fracciones; receta con ingredientes en fracciones.',
    'ludica', 6, 'basicos', 'bs_0_10', 3,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 7: Ciencias Naturales · C1 · "Somos células"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
  v_rec_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Primaria' AND area='Ciencias Naturales' AND grado='5°'
      AND trimestre=1 AND titulo='La célula: unidad fundamental de la vida';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Ciencias Naturales','Práctica',
   'Si hay microscopio disponible en la escuela o comunidad, observamos una muestra de cebolla o de la mucosa bucal (raspado del interior de la mejilla con hisopo). Si no hay microscopio, usamos imágenes ampliadas en carteles o proyectadas. Hacemos la pregunta: ¿qué es lo más pequeño que vemos en un ser vivo? ¿De qué están hechos los seres vivos? Exploramos objetos vivos e inertes: ¿una piedra tiene células? ¿una hoja? ¿una bacteria? ¿un hueso seco? Registramos hipótesis en el cuaderno. (Práctica)',
   '40 min') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Ciencias Naturales','Teoría',
   'Aprendemos la TEORÍA CELULAR: todos los seres vivos están compuestos de células (Schleiden y Schwann, 1839); la célula es la unidad básica de la vida; toda célula proviene de otra célula. TIPOS: PROCARIOTA (sin núcleo definido, sin membrana nuclear: bacterias) y EUCARIOTA (con núcleo definido: animales, plantas, hongos). CÉLULA ANIMAL vs. VEGETAL: ambas tienen membrana plasmática, citoplasma, núcleo (con ADN), mitocondrias, ribosomas. SOLO LA VEGETAL tiene: pared celular (rigidez), cloroplastos (fotosíntesis, dan color verde) y vacuola central grande. FUNCIÓN de cada parte: membrana (controla entradas y salidas), núcleo (información genética), mitocondria (produce energía ATP), ribosoma (fabrica proteínas), cloroplasto (fabrica glucosa con luz solar). NIVELES: célula → tejido → órgano → sistema → organismo. (Teoría)',
   '40 min') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Ciencias Naturales','Producción',
   'Elaboramos el "Modelo celular 3D": con materiales reciclados (bolsas plásticas, canicas, pelotas, plastilina, cajas, etc.) construimos en grupos una célula animal Y una célula vegetal en tamaño grande. Cada organelo tiene una etiqueta con su nombre y función. Presentamos el modelo al aula explicando las diferencias. Individualmente dibujamos en el cuaderno las dos células con rótulos y completamos la tabla comparativa: organelo | está en animal | está en vegetal | función. (Producción)',
   '80 min') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Ciencias Naturales','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre la célula? ¿Qué me sorprendió más al conocer los organelos? ¿Por qué la célula vegetal tiene cloroplastos y la animal no? ¿Qué pasaría si las mitocondrias dejaran de funcionar? ¿Cómo se relaciona lo que aprendí sobre las células con cuidar mi alimentación y mi salud? (Valoración)',
   '20 min') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Ciencias Naturales','SER',
   'Desarrolla asombro científico ante la complejidad del mundo microscópico y valora la vida en sus formas más pequeñas, relacionando la salud celular con los hábitos cotidianos.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Ciencias Naturales','SABER',
   'Enuncia los principios de la Teoría Celular, diferencia célula procariota de eucariota, compara la célula animal y la vegetal por sus organelos exclusivos (pared, cloroplasto, vacuola) y describe la función de membrana, núcleo, mitocondria, ribosoma y cloroplasto.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Ciencias Naturales','HACER',
   'Construye un modelo 3D de célula animal y vegetal con organelos rotulados, dibuja ambas células con rótulos y completa la tabla comparativa de organelos y funciones.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_recursos_didacticos (area, nivel, tipo, titulo, descripcion) VALUES
  ('Ciencias Naturales','Primaria','material',
   'Materiales reciclados para modelo celular 3D',
   'Bolsas zip transparentes (membrana), canicas de distintos tamaños (organelos), plastilina de colores, cajas pequeñas, papel celofán verde (cloroplasto), pelotas de ping-pong (núcleo). Sin costo significativo si se usan materiales de casa.')
  RETURNING id INTO v_rec_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Somos células',
    'Modelo 3D con materiales reciclados de célula animal y vegetal con organelos rotulados; tabla comparativa y observación (con o sin microscopio).',
    'investigativa', 6, 'basicos', 'bs_0_10', 3,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[v_rec_id], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 8: Ciencias Naturales · C2 · "Mi cuerpo en movimiento"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Primaria' AND area='Ciencias Naturales' AND grado='5°'
      AND trimestre=1 AND titulo='Sistemas locomotor y nervioso del cuerpo humano';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Ciencias Naturales','Práctica',
   'Hacemos 4 actividades corporales registrando qué ocurre. (1) Levantamos el brazo lentamente mientras palamos el bíceps: ¿qué sentimos? (2) Golpeamos suavemente la rodilla con el canto de la mano (reflejo rotuliano): ¿qué pasa con la pierna? ¿lo controlamos o fue automático? (3) Cerramos los ojos y la maestra toca el hombro de un estudiante: ¿cómo reaccionó? (4) Mantenemos el equilibrio en un pie 30 segundos: ¿qué parte del cuerpo trabaja para no caer? Anotamos las observaciones y formulamos preguntas: ¿qué sistemas permiten todo esto? (Práctica)',
   '40 min') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Ciencias Naturales','Teoría',
   'Aprendemos los tres sistemas en equipo. SISTEMA ÓSEO: esqueleto = armazón del cuerpo (206 huesos en adulto). Huesos largos (fémur, húmero), cortos (muñeca), planos (cráneo, costillas), irregulares (vértebras). Articulaciones: fijas (cráneo), semimóviles (vértebras), móviles (rodilla, codo, hombro). SISTEMA MUSCULAR: 600 músculos aproximadamente. Voluntarios (esqueléticos, los movemos a voluntad) e involuntarios (lisos: intestinos; cardíaco: corazón). Tendón: une músculo a hueso. Contracción + relajación. Higiene postural: sentarse bien, cargar mochilas con las dos correas. SISTEMA NERVIOSO: Central (cerebro: pensamiento/memoria; cerebelo: equilibrio/coordinación; bulbo: funciones vitales/respiración+latido; médula espinal: impulsos) y Periférico (nervios). La neurona: dendritas → cuerpo → axón. El arco reflejo: estímulo → receptor → neurona sensitiva → médula → neurona motora → músculo. (Teoría)',
   '45 min') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Ciencias Naturales','Producción',
   'Elaboramos en grupos "El atlas del movimiento": un papelógrafo con silueta humana grande donde marcamos los 3 sistemas superpuestos: huesos (gris/azul) en una capa, músculos principales (rojo) en otra capa, sistema nervioso central y periférico (amarillo) en la tercera. Cada grupo documenta: 5 huesos con nombre y tipo, 5 músculos con movimiento, el recorrido del arco reflejo con flechas. Individualmente escribimos "El diario de mis sistemas": qué le pasó a mi sistema locomotor y nervioso hoy (al correr en el recreo, al escribir, al dormir). Incluimos 3 hábitos de cuidado para cada sistema. (Producción)',
   '80 min') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Ciencias Naturales','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre los sistemas locomotor y nervioso? ¿Qué sistema usa más mi cuerpo cuando estudio, cuando hago deporte y cuando duermo? ¿Por qué el reflejo rotuliano fue automático? ¿Qué hábito concreto adoptaré para cuidar mis huesos, mis músculos o mi cerebro esta semana? ¿Qué me falta conocer sobre el cuerpo humano? (Valoración)',
   '20 min') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Ciencias Naturales','SER',
   'Adopta hábitos concretos de higiene postural, ejercicio y descanso para cuidar el sistema locomotor, y evita el consumo de sustancias que dañan el sistema nervioso reconociendo la integridad del cuerpo como bien propio.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Ciencias Naturales','SABER',
   'Describe los componentes del sistema óseo (tipos de huesos y articulaciones), muscular (voluntarios e involuntarios, tendón) y nervioso (SNC/SNP, neurona, arco reflejo), y explica cómo trabajan coordinadamente en el movimiento y la respuesta a estímulos.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Ciencias Naturales','HACER',
   'Elabora el atlas del movimiento con los 3 sistemas superpuestos en la silueta humana, identifica 5 huesos y 5 músculos con nombre y función, y diagrama el arco reflejo con flechas desde estímulo hasta respuesta.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Mi cuerpo en movimiento',
    'Atlas del movimiento: silueta humana con los 3 sistemas superpuestos (óseo, muscular, nervioso); arco reflejo diagramado; diario corporal con hábitos de cuidado.',
    'investigativa', 6, 'basicos', 'bs_0_10', 3,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 9: Ciencias Naturales · C3 · "La red de la vida en Bolivia"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Primaria' AND area='Ciencias Naturales' AND grado='5°'
      AND trimestre=1 AND titulo='Ecosistemas bolivianos: cadenas tróficas y equilibrio ecológico';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Ciencias Naturales','Práctica',
   'Presentamos el juego "¿Quién se come a quién?": cada estudiante recibe una tarjeta con el nombre de un ser vivo boliviano (pasto del altiplano, vicuña, puma, cóndor, bacteria del suelo, totora, pato del Titicaca, trucha, etc.). Sin ayuda, los estudiantes se organizan físicamente formando una cadena: "yo me como a..." Descubrimos que algunos seres son comidos por varios y que hay eslabones que conectan a muchos: ¡una red! ¿Qué pasa si sacamos un eslabón? Simulamos: si el puma desaparece, ¿qué le pasa a las vicuñas? ¿y al pasto? (Práctica)',
   '40 min') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Ciencias Naturales','Teoría',
   'Aprendemos los conceptos del ecosistema. ECOSISTEMA = biocenosis (seres vivos) + biotopo (factores físicos: luz, suelo, agua, temperatura). COMPONENTES tróficos: PRODUCTORES (plantas y algas: fabrican su alimento por fotosíntesis), CONSUMIDORES PRIMARIOS (herbívoros: come plantas), SECUNDARIOS (carnívoro que come herbívoro), TERCIARIOS o superdepredadores (come carnívoros), DESCOMPONEDORES (hongos y bacterias: degradan materia orgánica y devuelven nutrientes al suelo). CADENA TRÓFICA: relación lineal (pasto → vicuña → puma → descomponedor). RED TRÓFICA: múltiples cadenas interconectadas. ECOSISTEMAS DE BOLIVIA: bosque amazónico (biodiversidad mundial), altiplano-puna (vicuña, suri, flamenco, puma), Chaco seco (pecarí, armadillo, quebracho), yungas (tucán, mono, helechos). EQUILIBRIO: la extinción de un eslabón afecta toda la red (efecto cascada). Amenazas: deforestación, quemas, minería, caza furtiva. (Teoría)',
   '40 min') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Ciencias Naturales','Producción',
   'Elaboramos la "Red de la vida" de un ecosistema boliviano elegido por grupos (altiplano, Amazonia, Chaco, yungas). En un papelógrafo grande: (1) Dibujan los seres vivos del ecosistema con nombre y imagen; (2) Conectan con flechas de quién come a quién; (3) Identifican con colores los productores (verde), consumidores primarios (amarillo), secundarios (naranja), terciarios (rojo) y descomponedores (café); (4) Identifican una amenaza real y su efecto en cascada con flechas punteadas. Presentamos la red al aula y respondemos: ¿dónde habita este ecosistema en Bolivia? ¿cuál es el superdepredador? ¿qué pasa si desaparece el productor? (Producción)',
   '80 min') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Ciencias Naturales','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre los ecosistemas de Bolivia? ¿Por qué se dice que la biodiversidad es una riqueza? ¿Qué pasaría si desaparecieran los descomponedores? ¿Qué acción cotidiana mía afecta o protege algún ecosistema boliviano? ¿Qué compromiso concreto asumo con la Madre Tierra esta semana? (Valoración)',
   '20 min') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Ciencias Naturales','SER',
   'Asume compromisos concretos de protección de los ecosistemas bolivianos reconociendo que el equilibrio ecológico es responsabilidad colectiva y que afectar un eslabón daña la red de vida.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Ciencias Naturales','SABER',
   'Define ecosistema y sus componentes (biotopo y biocenosis), diferencia productores, consumidores y descomponedores, explica la diferencia entre cadena y red trófica, y describe las amenazas y el efecto cascada en los ecosistemas bolivianos.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Ciencias Naturales','HACER',
   'Construye la red trófica de un ecosistema boliviano con seres vivos dibujados y rotulados, flechas de relaciones alimentarias, identificación de niveles por color y diagrama del efecto cascada ante una amenaza real.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'La red de la vida en Bolivia',
    'Juego corporal "¿quién se come a quién?" y elaboración de la red trófica de un ecosistema boliviano elegido con niveles por color y efecto cascada ante amenaza real.',
    'investigativa', 6, 'basicos', 'bs_0_10', 3,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 10: Ciencias Sociales · C1 · "El Cerro Rico no brilla para todos"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Primaria' AND area='Ciencias Sociales' AND grado='5°'
      AND trimestre=1 AND titulo='La Colonia en Bolivia: conquista, mita y resistencia indígena';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Ciencias Sociales','Práctica',
   'Mostramos una imagen del Cerro Rico de Potosí y preguntamos: ¿qué ven? ¿Qué saben sobre este cerro? ¿Por qué se llama "Rico"? La maestra muestra dos perspectivas: (a) "En el siglo XVI, la plata del Cerro Rico pagó las guerras de Europa durante 200 años" y (b) "Se estima que entre 4 y 8 millones de personas murieron trabajando en las minas de Potosí". ¿Qué sienten al escuchar eso? ¿A quién benefició más la plata: a los indígenas que la extrajeron o a los que se la llevaron? Conversamos con respeto sobre lo que conocen de sus propias familias y comunidades. (Práctica)',
   '40 min') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Ciencias Sociales','Teoría',
   'Aprendemos el período colonial. LA CONQUISTA (1532): Francisco Pizarro captura y ejecuta al Inca Atahualpa en Cajamarca. Los españoles aprovechan las divisiones internas del Tawantinsuyu. Fundación de ciudades: La Plata (1538), Potosí (1545, al descubrirse el Cerro Rico), La Paz (1548). LA MITA MINERA: sistema de trabajo forzado obligatorio para los pueblos originarios. Cada comunidad debía enviar un séptimo de sus hombres a las minas. Condiciones terribles: frío, polvo, mercurio. La ENCOMIENDA: los españoles recibían indígenas como trabajadores forzados a cambio de "evangelizarlos". La EVANGELIZACIÓN: imposición del catolicismo; sincretismo (mezcla de creencias). RESISTENCIAS INDÍGENAS: Tupac Katari y Bartolina Sisa (La Paz, 1781): cercaron La Paz durante 6 meses con 40.000 guerreros; fueron capturados y ejecutados. Frase de Katari: "A mí solo me matarán, pero mañana volveré y seré millones". (Teoría)',
   '40 min') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Ciencias Sociales','Producción',
   'Elaboramos el "Tribunal de la historia": grupos de 4 simulan un juicio histórico sobre la mita de Potosí. Roles: (a) Fiscal (acusa al sistema colonial por injusticia), (b) Defensor (argumenta desde la visión española/colonial de la época), (c) Testigo 1: mitayo indígena que vivió la mita, (d) Testigo 2: Bartolina Sisa. Cada rol prepara 3 argumentos. El juicio dura 10 min por grupo. El aula decide el veredicto. Individualmente redactamos en el cuaderno "La carta de Bartolina Sisa" (qué le diría ella a los estudiantes de hoy sobre justicia, resistencia e identidad). (Producción)',
   '80 min') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Ciencias Sociales','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre la Colonia en Bolivia? ¿Qué sentí al conocer lo de la mita de Potosí? ¿Cómo respondieron los pueblos indígenas ante la injusticia? ¿Por qué es importante conocer esta historia? ¿Qué cosas de la época colonial todavía existen en nuestra sociedad y cuáles hemos superado? (Valoración)',
   '20 min') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Ciencias Sociales','SER',
   'Reconoce la injusticia del sistema colonial con empatía histórica, valora la resistencia indígena (Katari, Bartolina Sisa) como antecedente de la dignidad plurinacional y reflexiona críticamente sobre las consecuencias históricas que persisten.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Ciencias Sociales','SABER',
   'Describe el proceso de conquista, los sistemas de explotación colonial (mita, encomienda), la función de Potosí en la economía colonial y las principales resistencias indígenas del siglo XVIII (Katari y Bartolina Sisa).',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Ciencias Sociales','HACER',
   'Participa en el tribunal histórico asumiendo un rol con argumentos preparados, y redacta la carta de Bartolina Sisa a los estudiantes de hoy relacionando la historia colonial con los valores de justicia e identidad del presente.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'El Cerro Rico no brilla para todos',
    'Tribunal histórico sobre la mita de Potosí (fiscal, defensor, testigos Katari y Bartolina) y carta de Bartolina Sisa a los estudiantes de hoy.',
    'investigativa', 6, 'basicos', 'bs_0_10', 3,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 11: Ciencias Sociales · C2 · "El 6 de agosto que cambió todo"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Primaria' AND area='Ciencias Sociales' AND grado='5°'
      AND trimestre=1 AND titulo='La Independencia de Bolivia: causas, proceso y fundación';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Ciencias Sociales','Práctica',
   'Mostramos el escudo de Bolivia con el año "1825" y preguntamos: ¿qué significa? ¿Qué pasó ese año? ¿Qué nombre tenía Bolivia antes? (Alto Perú). ¿Por qué se llama Bolivia? (por Simón Bolívar). Luego planteamos: "Imagina que eres un criollo en 1809 en Chuquisaca. Tus padres son españoles pero tú naciste en América. Los impuestos que pagas van a España. Los cargos importantes los tienen solo los españoles peninsulares. ¿Qué pensarías?" Discutimos qué injusticias empujarían a alguien a querer la independencia. (Práctica)',
   '40 min') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Ciencias Sociales','Teoría',
   'Aprendemos el proceso de independencia. CAUSAS: ideas ilustradas europeas (libertad, igualdad, soberanía popular), ejemplo de la independencia norteamericana (1776) y de la Revolución Francesa (1789), desigualdad colonial (criollos vs. peninsulares), debilitamiento español por invasión napoleónica (1808). PRIMEROS GRITOS: 25 de mayo de 1809 en Chuquisaca (primera manifestación independentista de América del Sur); 16 de julio de 1809 en La Paz (Pedro Domingo Murillo). LAS GUERRILLAS: resistencia popular durante 16 años. JUANA AZURDUY DE PADILLA: guerrillera mestiza que lideró ejércitos en los valles de Chuquisaca y Potosí; alcanzó el rango de teniente coronela del ejército patriota. BOLÍVAR Y SUCRE: Batalla de Ayacucho (9 dic. 1824, Perú) sella la independencia del continente; Sucre libera el Alto Perú. 6 DE AGOSTO DE 1825: Acta de Independencia firmada en Sucre. BOLIVIA: nombre en honor a Simón Bolívar. ANTONIO JOSÉ DE SUCRE: primer presidente. (Teoría)',
   '40 min') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Ciencias Sociales','Producción',
   'Elaboramos "La línea del tiempo de la Independencia" (de 1789 a 1825): en un papel largo marcamos: 1789 (Revolución Francesa), 1809 (Gritos de Chuquisaca y La Paz), 1815 (guerrillas de Juana Azurduy), 1824 (Ayacucho), 1825 (Independencia). Cada evento tiene: fecha, nombre, breve descripción (2-3 oraciones) y dibujo. En grupos elaboramos una "Galería de héroes y heroínas": cartel sobre un personaje (Juana Azurduy, Bartolina Sisa, Murillo, Sucre, Bolívar) con imagen, datos biográficos, frases y legado. Individualmente: responde en el cuaderno por qué el 6 de agosto es feriado nacional y qué significa para ti. (Producción)',
   '80 min') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Ciencias Sociales','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre la Independencia de Bolivia? ¿Cuál de los personajes me parece más importante y por qué? ¿Por qué tardaron 16 años entre el primer grito y la independencia? ¿Fue solo cosa de criollos o también de indígenas y mestizos? ¿Qué habría pasado si no hubiera habido independencia? ¿Cómo celebra mi familia o comunidad el 6 de agosto? (Valoración)',
   '20 min') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Ciencias Sociales','SER',
   'Valora la diversidad de actores (criollos, mestizos, indígenas, mujeres) que participaron en la independencia boliviana y siente orgullo por la historia de lucha que dio origen a la nación.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Ciencias Sociales','SABER',
   'Identifica las causas de la independencia boliviana, describe los hechos clave (1809-1825) y los actores principales (Murillo, Juana Azurduy, Bolívar, Sucre), y explica el significado del 6 de agosto de 1825.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Ciencias Sociales','HACER',
   'Elabora la línea del tiempo de la independencia (1789-1825) con eventos ilustrados, y produce la galería de héroes y heroínas con datos biográficos, legado y frases de un personaje del proceso independentista.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'El 6 de agosto que cambió todo',
    'Línea del tiempo 1789-1825 con eventos ilustrados y galería de héroes/heroínas de la independencia (Azurduy, Katari, Sucre, Bolívar).',
    'investigativa', 6, 'basicos', 'bs_0_10', 3,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 12: Ciencias Sociales · C3 · "Somos el Estado Plurinacional"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Primaria' AND area='Ciencias Sociales' AND grado='5°'
      AND trimestre=1 AND titulo='El Estado Plurinacional de Bolivia: Constitución 2009 y organización';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Ciencias Sociales','Práctica',
   'Llevamos al aula (o dibujamos en la pizarra) la portada de la Constitución Política del Estado de Bolivia (2009). Preguntamos: ¿alguien ha escuchado hablar de la Constitución? ¿Para qué sirve? ¿Qué diferencia hay entre Bolivia antes de 2009 y después? Leemos juntos el Artículo 1: "Bolivia se constituye en un Estado Unitario Social de Derecho Plurinacional Comunitario, libre, independiente, soberano, democrático, intercultural, descentralizado y con autonomías." ¿Cuántas palabras importantes hay? Identificamos cada una y preguntamos qué significa. (Práctica)',
   '40 min') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Ciencias Sociales','Teoría',
   'Aprendemos el Estado Plurinacional. ¿QUÉ ES?: Estado que reconoce la existencia de múltiples naciones y pueblos dentro de su territorio. Bolivia reconoce 36 naciones y pueblos indígena originario campesinos (CPE Art. 30). LA CONSTITUCIÓN 2009: proceso constituyente 2006-2007 con participación popular; Asamblea Constituyente electa; aprobada en referéndum enero 2009. LOS CUATRO ÓRGANOS DEL ESTADO: (1) EJECUTIVO: Presidente, Vicepresidente y Ministros — ejecutan las leyes; (2) LEGISLATIVO: Asamblea Legislativa Plurinacional (Senadores y Diputados) — crean las leyes; (3) JUDICIAL: Tribunal Supremo, Tribunal Agroambiental, Tribunal Constitucional — interpretan y aplican las leyes; (4) ELECTORAL: TSE — organiza y garantiza los procesos electorales. LAS AUTONOMÍAS: departamental (gobernación), regional, municipal (alcaldía) e indígena originario campesina. DEMOCRACIA INTERCULTURAL: representativa (votar), directa y participativa (referéndum, iniciativa popular) y comunitaria (usos y costumbres). (Teoría)',
   '40 min') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Ciencias Sociales','Producción',
   'Elaboramos "La Constitución del aula": adaptamos los elementos del Estado Plurinacional a nuestra aula. Paso 1 (grupal): cada grupo diseña una "sección" de la Constitución del aula: (a) Quiénes somos (diversidad), (b) Nuestros derechos (como estudiantes), (c) Nuestros deberes, (d) Nuestra organización (los 4 órganos: Directiva de curso = Legislativo, Maestro = Ejecutivo, Consejo de Mediación = Judicial, Comité Electoral = Electoral). Paso 2 (individual): elaboramos el "Organigrama del Estado boliviano" con los 4 órganos, sus nombres y funciones en dibujo. Firmamos simbólicamente nuestra Constitución del aula. (Producción)',
   '80 min') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Ciencias Sociales','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre el Estado Plurinacional y la Constitución de 2009? ¿Por qué Bolivia se llama "Plurinacional"? ¿Cuál de los cuatro órganos me parece más importante y por qué? ¿Cómo puedo participar en la democracia ahora que soy estudiante? ¿Qué derecho de la CPE quiero conocer mejor? (Valoración)',
   '20 min') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Ciencias Sociales','SER',
   'Reconoce el Estado Plurinacional como conquista histórica de los pueblos bolivianos, valora la diversidad cultural como riqueza y asume deberes y derechos ciudadanos con responsabilidad desde la escuela.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Ciencias Sociales','SABER',
   'Explica el concepto de Estado Plurinacional, describe los cuatro órganos del Estado boliviano (Ejecutivo, Legislativo, Judicial, Electoral) con sus funciones, y distingue los tipos de autonomía (departamental, municipal, indígena) y de democracia (representativa, directa, comunitaria).',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Ciencias Sociales','HACER',
   'Elabora la Constitución del aula aplicando la estructura del Estado Plurinacional, produce el organigrama de los 4 órganos del Estado con nombres y funciones, y relaciona la organización estatal con la organización de la vida escolar.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Somos el Estado Plurinacional',
    'Constitución del aula con los 4 órganos del Estado adaptados a la vida escolar; organigrama del Estado Plurinacional con funciones.',
    'productiva', 6, 'basicos', 'bs_0_10', 3,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ════════════════════════════════════════════════════════════════════
-- FIN ITERACIÓN 2e — Primaria · 5° Grado · Trimestre 1
-- Resumen:
--   8  objetivos de aprendizaje (2 variantes × 4 áreas)
--  12  contenidos (3 × 4 áreas)
--  12  secuencias didácticas completas
--  48  momentos formativos (4 por secuencia)
--  ~36 criterios de evaluación SER/SABER/HACER
--   3  recursos didácticos específicos
-- ════════════════════════════════════════════════════════════════════
