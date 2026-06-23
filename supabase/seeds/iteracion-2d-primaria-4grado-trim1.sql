-- ════════════════════════════════════════════════════════════════════
-- ITERACIÓN 2d — Primaria · 4° Grado · Trimestre 1 · PDC N° 1
-- 4 áreas core: Comunicación y Lenguajes · Matemática ·
--               Ciencias Naturales · Ciencias Sociales
-- Progresión desde 3°: textos narrativos/expositivos · números hasta
-- 10.000 · materia/energía/sistemas corporales · geografía boliviana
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
('Primaria','Comunicación y Lenguajes','4°',1,1,
 'Lee comprensivamente fábulas, leyendas y textos expositivos del entorno boliviano identificando ideas principales, secundarias y recursos narrativos, y produce textos escritos (resúmenes y cartas) con estructura adecuada, para fortalecer el pensamiento crítico y la comunicación escrita en la vida escolar y comunitaria.',
 1, ARRAY['Educación intracultural, intercultural y plurilingüe'],
 'Variante A: énfasis en lectura crítica y producción estructurada. Verbo: Lee y produce.'),
('Primaria','Comunicación y Lenguajes','4°',1,1,
 'Comprende y analiza textos narrativos y expositivos de la tradición oral boliviana y de fuentes escritas, amplía su vocabulario a través de estrategias de inferencia y uso del diccionario, y se comunica por escrito con claridad, corrección y adecuación al propósito comunicativo.',
 2, ARRAY['Educación intracultural, intercultural y plurilingüe','Educación comunitaria'],
 'Variante B: énfasis en análisis y comunicación escrita propositiva. Verbo: Comprende y se comunica.'),

-- MATEMÁTICA
('Primaria','Matemática','4°',1,1,
 'Lee, escribe, compara y opera con números naturales hasta 10.000 aplicando el valor posicional de unidades de millar, centenas, decenas y unidades, y resuelve problemas de adición, sustracción y multiplicación con reagrupación en situaciones de la economía familiar y comunitaria.',
 1, ARRAY['Educación productiva territorial'],
 'Variante A: énfasis en sistema numérico ampliado y operaciones con reagrupación. Verbo: Lee y resuelve.'),
('Primaria','Matemática','4°',1,1,
 'Aplica el sistema de numeración decimal hasta 10.000, domina las tablas de multiplicar del 6 al 9 y usa el algoritmo de la multiplicación de 2 cifras × 1 cifra para resolver situaciones problemáticas de producción, comercio y vida cotidiana de la comunidad, desarrollando el cálculo mental y la autonomía matemática.',
 2, ARRAY['Educación productiva territorial','Educación comunitaria'],
 'Variante B: énfasis en multiplicación y resolución de problemas productivos. Verbo: Aplica y usa.'),

-- CIENCIAS NATURALES
('Primaria','Ciencias Naturales','4°',1,1,
 'Identifica las propiedades y estados de la materia, reconoce las formas de energía y sus transformaciones en el entorno, y describe el funcionamiento de los sistemas digestivo, respiratorio y circulatorio del cuerpo humano, para promover hábitos de salud y relaciones responsables con la Madre Tierra.',
 1, ARRAY['Educación productiva territorial','Educación en convivencia con la Madre Tierra'],
 'Variante A: énfasis en materia, energía y sistemas corporales. Verbo: Identifica.'),
('Primaria','Ciencias Naturales','4°',1,1,
 'Experimenta con las propiedades y cambios físicos de la materia, valora las energías renovables del entorno boliviano y explica el recorrido del alimento, el oxígeno y la sangre en el cuerpo humano, relacionando la ciencia con la salud comunitaria y el uso responsable de los recursos naturales.',
 2, ARRAY['Educación productiva territorial','Educación intracultural'],
 'Variante B: énfasis experimental y relación ciencia-salud-territorio. Verbo: Experimenta y explica.'),

-- CIENCIAS SOCIALES
('Primaria','Ciencias Sociales','4°',1,1,
 'Reconoce y valora la diversidad geográfica de Bolivia (relieve, ríos, climas y regiones naturales), los sectores de la economía nacional y las culturas precolombinas (Tiwanaku, Tawantinsuyu, pueblos del Oriente) como fundamento de la identidad plurinacional, para asumir actitudes de respeto y orgullo por el territorio y los saberes ancestrales.',
 1, ARRAY['Educación intracultural, intercultural y plurilingüe','Educación productiva territorial'],
 'Variante A: énfasis en geografía, economía e historia precolonial. Verbo: Reconoce y valora.'),
('Primaria','Ciencias Sociales','4°',1,1,
 'Describe la diversidad geográfica y económica del Estado Plurinacional de Bolivia, investiga las culturas precolombinas que habitaron el territorio, y vincula el pasado ancestral con el presente plurinacional para construir una identidad crítica, solidaria y comprometida con su tierra.',
 2, ARRAY['Educación intracultural, intercultural y plurilingüe','Educación comunitaria'],
 'Variante B: énfasis en investigación histórica y construcción identitaria. Verbo: Describe e investiga.');

-- ──────────────────────────────────────────────────────────────────
-- 2. CONTENIDOS (3 por área = 12 filas)
-- ──────────────────────────────────────────────────────────────────

INSERT INTO public.cat_contenidos
  (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
VALUES

-- COMUNICACIÓN Y LENGUAJES
('Primaria','Comunicación y Lenguajes','4°',1,
 'Lectura comprensiva: fábulas y leyendas bolivianas',
 'La fábula: personajes animales, moraleja explícita o implícita, lenguaje figurado. La leyenda boliviana: relato oral de origen real o mitológico que explica fenómenos naturales o costumbres (leyenda del lago Titicaca, el cóndor, la cantuta). Niveles de comprensión lectora: literal (¿qué dice?), inferencial (¿qué quiere decir?) y crítico-valorativo (¿qué pienso?). Estrategias: subrayado, anotaciones al margen, relectura.',
 1, 4, 'Educación intracultural, intercultural y plurilingüe', ''),
('Primaria','Comunicación y Lenguajes','4°',1,
 'El texto expositivo: párrafos, ideas principales e ideas secundarias',
 'Estructura del texto expositivo: introducción (tema y propósito), desarrollo (explicación con datos), conclusión (síntesis). El párrafo como unidad del texto: oración temática y oraciones de apoyo. Estrategias de identificación: la pregunta-guía (¿de qué habla este párrafo?). Esquemas y mapas conceptuales como herramienta de comprensión. Uso del subrayado diferenciado: una línea para idea principal, raya lateral para ideas secundarias.',
 2, 4, 'Educación productiva', ''),
('Primaria','Comunicación y Lenguajes','4°',1,
 'Producción de textos: el resumen y la carta',
 'El resumen: reducir un texto conservando lo esencial sin copiar literalmente. Pasos: leer todo → identificar ideas principales → redactar con propias palabras → revisar. La carta: formal (institución, empresa, autoridad) e informal (amigo, familiar). Partes de la carta: lugar y fecha, destinatario, saludo, cuerpo (exposición, petición), despedida y firma. Diferencia entre carta impresa y mensaje digital. Uso de mayúsculas y signos de puntuación en textos propios.',
 4, 4, 'Educación comunitaria', ''),

-- MATEMÁTICA
('Primaria','Matemática','4°',1,
 'Números naturales hasta 10.000: valor posicional y operaciones de orden',
 'Lectura y escritura de números hasta 10.000 (diez mil). Tabla de valor posicional: UM | C | D | U. Descomposición: 7.348 = 7.000 + 300 + 40 + 8. Antecesor y sucesor. Comparación con los signos >, < e =. Ordenamiento ascendente y descendente. Uso en contextos reales: altitudes, distancias, precios, censos de población. Lectura de números en cifras y en palabras.',
 1, 4, 'Educación productiva territorial', ''),
('Primaria','Matemática','4°',1,
 'Adición y sustracción hasta 10.000 con reagrupación',
 'Algoritmo vertical de la adición con reagrupación hasta 10.000. Algoritmo de la sustracción con desagrupación. Propiedades de la adición: conmutativa, asociativa. Estimación antes de calcular. Prueba de la sustracción. Resolución de problemas con dos operaciones del contexto de compra-venta, producción y economía familiar. Identificar palabras-clave: "en total/juntos" (suma), "sobra/diferencia/más que" (resta).',
 2, 4, 'Educación productiva territorial', ''),
('Primaria','Matemática','4°',1,
 'Multiplicación: tablas del 6 al 9 y algoritmo de 2 × 1 cifras',
 'Repaso de tablas del 2 al 5. Tablas de multiplicar del 6, 7, 8 y 9: patrones y estrategias nemotécnicas. Propiedad conmutativa y de la multiplicación por 0 y 1. Algoritmo de la multiplicación de dos cifras por una cifra (24 × 3): descomposición y reagrupación. Verificación. Resolución de situaciones problemáticas multiplicativas: igual número de grupos, precio por cantidad, producción diaria.',
 4, 4, 'Educación productiva', ''),

-- CIENCIAS NATURALES
('Primaria','Ciencias Naturales','4°',1,
 'La materia: propiedades, estados y cambios físicos',
 'La materia y sus propiedades generales: masa, volumen, forma, color, textura, olor. Estados de la materia: sólido (forma y volumen fijos), líquido (volumen fijo, forma variable), gaseoso (forma y volumen variables). Cambios de estado: fusión (sólido → líquido), solidificación (líquido → sólido), evaporación (líquido → gaseoso), condensación (gaseoso → líquido). Mezclas: homogéneas (sal en agua) y heterogéneas (agua con tierra). Métodos de separación: filtrado, decantación, evaporación.',
 1, 4, 'Educación productiva territorial', ''),
('Primaria','Ciencias Naturales','4°',1,
 'La energía: formas, transformaciones y recursos de Bolivia',
 'Definición de energía: capacidad para producir cambios. Formas de energía: solar, eólica, hídrica, calorífica, mecánica, eléctrica, química. Transformaciones: el molino convierte eólica → mecánica; el panel solar convierte solar → eléctrica. Energías renovables (solar, eólica, hídrica, geotérmica) y no renovables (petróleo, carbón, gas natural). Bolivia y sus recursos energéticos: gas natural del sur (Tarija), potencial solar del Altiplano, potencial hídrico del norte. Uso responsable de la energía.',
 2, 4, 'Educación productiva territorial', ''),
('Primaria','Ciencias Naturales','4°',1,
 'Sistemas del cuerpo humano: digestivo, respiratorio y circulatorio',
 'Sistema digestivo: boca (masticación + saliva) → esófago (conducción) → estómago (digestión química) → intestino delgado (absorción) → intestino grueso (agua) → ano. Sistema respiratorio: nariz → faringe → tráquea → bronquios → pulmones → alvéolos (intercambio gaseoso O₂/CO₂). Sistema circulatorio: corazón (bomba) → arterias (llevan sangre con O₂) → capilares (intercambio) → venas (regresan sangre con CO₂). Relaciones entre los tres sistemas. Hábitos de salud: alimentación, ejercicio, no fumar.',
 4, 4, 'Educación inclusiva', ''),

-- CIENCIAS SOCIALES
('Primaria','Ciencias Sociales','4°',1,
 'Geografía de Bolivia: relieve, ríos, climas y regiones naturales',
 'Regiones naturales: Altiplano/Puna (3.500-4.000 msnm, frío, lago Titicaca), Valles (1.000-3.500 msnm, templado, cultivos), Yungas (húmedos y cálidos, vertiente este), Llanos orientales/Trópico (caluroso, ríos grandes, ganadería). Ríos principales: Beni, Mamoré, Pilcomayo, Pilcomaya, Grande. Lagos: Titicaca, Poopó (seco desde 2015), Uru-Uru. Climas: variabilidad según altitud. La cordillera: Occidental (volcanes) y Oriental (nevados: Illimani, Huayna Potosí). Recursos naturales según región.',
 1, 4, 'Educación productiva territorial', ''),
('Primaria','Ciencias Sociales','4°',1,
 'La economía boliviana: sectores productivos y recursos naturales',
 'Sectores económicos: PRIMARIO (extracción: gas natural, minerales, agricultura, ganadería, madera, pesca); SECUNDARIO (industria/manufactura: alimentos procesados, textiles, cementos); TERCIARIO (servicios: comercio, turismo, transporte, educación, salud). Principales recursos: gas natural (Tarija/Chuquisaca), litio (Uyuni/Potosí), plata/zinc/estaño (Potosí/Oruro), quinua y soya (Altiplano/Santa Cruz), madera y biodiversidad (Amazonía). Exportaciones e importaciones básicas. Relación economía-territorio.',
 2, 4, 'Educación productiva territorial', ''),
('Primaria','Ciencias Sociales','4°',1,
 'Culturas precolombinas de Bolivia: Tiwanaku, Tawantinsuyu y pueblos originarios',
 'Tiwanaku (600-1.100 d.C.): ubicación (orillas del Titicaca), arquitectura (Puerta del Sol, Akapana, Kalasasaya), tecnología agrícola (camellones/sukakollos), escritura mnemónica (kipus). Tawantinsuyu (Incas, 1.400-1.532 d.C.): organización (4 suyos), el camino inca (Qhapaq Ñan), el quipu, mita y ayni. Pueblos del Oriente y Chaco: guaraníes, ayoreos, mojeños, chiquitanos — organización, territorio y resistencia. Legado: lenguas, agricultura, cosmovisión que perviven hoy.',
 4, 4, 'Educación intracultural, intercultural y plurilingüe', '');

-- ══════════════════════════════════════════════════════════════════
-- 3. SECUENCIAS
-- ══════════════════════════════════════════════════════════════════

-- ────────────────────────────────────────────────────────
-- SEQ 1: Com. y Lenguajes · C1 · "El mural de la fábula"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Primaria' AND area='Comunicación y Lenguajes' AND grado='4°'
      AND trimestre=1 AND titulo='Lectura comprensiva: fábulas y leyendas bolivianas';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Comunicación y Lenguajes','Práctica',
   'La maestra narra oralmente "El cóndor y el zorro" (u otra fábula boliviana de la tradición oral) con expresividad y cambios de voz. Al terminar, los estudiantes responden en parejas: ¿Qué pasó en la historia? ¿Qué personajes hay? ¿Qué lección nos deja? Anotamos las respuestas en la pizarra. Después leemos una segunda fábula de forma independiente (texto impreso o en pizarra) y marcamos las palabras desconocidas. (Práctica)',
   '40 min') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Comunicación y Lenguajes','Teoría',
   'Aprendemos las características de la fábula: protagonistas son animales con comportamientos humanos; hay un conflicto breve; termina con una MORALEJA (lección de vida). La diferenciamos de la leyenda: la leyenda mezcla lo real y lo mítico, nació en una comunidad real y explica un fenómeno o costumbre (¿por qué el cóndor vive en las alturas? ¿por qué el Titicaca es sagrado?). Practicamos los 3 niveles de comprensión: LITERAL (subrayamos), INFERENCIAL (¿qué quiso decir el autor?) y CRÍTICO (¿estás de acuerdo con la moraleja?). (Teoría)',
   '30 min') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Comunicación y Lenguajes','Producción',
   'En grupos de 4 elaboramos el "Mural de la fábula": dividimos un papelógrafo en 4 secciones: (1) Título y personajes con dibujos, (2) Inicio del conflicto (3-4 oraciones), (3) Desenlace (3-4 oraciones), (4) Moraleja con ilustración. Luego cada estudiante responde individualmente en el cuaderno las preguntas de los 3 niveles de comprensión de la leyenda leída en clase. Presentamos el mural al aula explicando los elementos. (Producción)',
   '60 min') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Comunicación y Lenguajes','Valoración',
   'Reflexionamos: ¿Qué diferencia hay entre una fábula y una leyenda? ¿Cuál de los 3 niveles de comprensión me resultó más difícil y por qué? ¿Qué moraleja de una fábula se aplica a mi vida hoy? ¿Qué leyenda de mi comunidad o región conozco? ¿Qué quiero leer la próxima semana? (Valoración)',
   '20 min') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Comunicación y Lenguajes','SER',
   'Valora la tradición oral boliviana como patrimonio cultural vivo y muestra curiosidad por las fábulas y leyendas de diferentes regiones del país.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Comunicación y Lenguajes','SABER',
   'Diferencia fábula y leyenda por sus características, identifica la moraleja en una fábula y aplica los tres niveles de comprensión lectora (literal, inferencial, crítico).',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Comunicación y Lenguajes','HACER',
   'Lee fábulas y leyendas bolivianas aplicando los tres niveles de comprensión, elabora el mural de la fábula con los elementos estructurales identificados y responde preguntas de los tres niveles por escrito.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'El mural de la fábula',
    'Narración oral, lectura en dos niveles y elaboración del mural de la fábula boliviana con los elementos estructurales y la moraleja.',
    'cultural', 4, 'basicos', 'bs_0_10', 3,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 2: Com. y Lenguajes · C2 · "Radiografía del párrafo"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Primaria' AND area='Comunicación y Lenguajes' AND grado='4°'
      AND trimestre=1 AND titulo='El texto expositivo: párrafos, ideas principales e ideas secundarias';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Comunicación y Lenguajes','Práctica',
   'La maestra muestra un texto expositivo breve (3 párrafos) sobre un tema del entorno: "El Altiplano boliviano" o "El gas natural en Bolivia". Lo leemos juntos en voz alta. Luego cada estudiante intenta subrayar lo que cree más importante con lápiz. Comparamos en grupos: ¿subrayaron lo mismo o cosas diferentes? Conversamos sobre qué hace difícil elegir lo más importante. (Práctica)',
   '35 min') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Comunicación y Lenguajes','Teoría',
   'Aprendemos la estructura del texto expositivo: INTRODUCCIÓN (¿de qué habla y para qué?) → DESARROLLO (explicación con datos y ejemplos, organizado en párrafos) → CONCLUSIÓN (síntesis). Dentro de cada párrafo hay una IDEA PRINCIPAL (la más importante, responde "¿de qué trata el párrafo?") e IDEAS SECUNDARIAS (datos, ejemplos, detalles que la apoyan). Estrategia: la pregunta-guía por párrafo. El subrayado diferenciado: línea simple = idea principal, línea al margen = ideas secundarias. Aplicamos con el texto trabajado. (Teoría)',
   '30 min') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Comunicación y Lenguajes','Producción',
   'Hacemos la "Radiografía del párrafo": cada grupo recibe un párrafo distinto del mismo texto. En una hoja grande dibujan una "caja de rayos X" con dos columnas: IDEA PRINCIPAL (1 oración) e IDEAS SECUNDARIAS (lista). Presentamos la radiografía al aula ensamblando el texto completo. Luego cada estudiante elabora individualmente un mapa conceptual del texto completo con: título → 3 ideas principales → 2 ideas secundarias por cada una. (Producción)',
   '60 min') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Comunicación y Lenguajes','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre los textos expositivos? ¿Qué estrategia me ayuda más a encontrar la idea principal: la pregunta-guía o el subrayado? ¿Cuándo en la vida real necesito entender un texto expositivo (instrucciones, libros de texto, noticias)? ¿Qué haré diferente la próxima vez que lea un texto difícil? (Valoración)',
   '20 min') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Comunicación y Lenguajes','SER',
   'Muestra perseverancia ante textos más complejos, compartiendo sus dificultades con el grupo y reconociendo las estrategias de los demás como aprendizaje colectivo.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Comunicación y Lenguajes','SABER',
   'Reconoce la estructura del texto expositivo (introducción, desarrollo, conclusión), diferencia idea principal de ideas secundarias en un párrafo y conoce las estrategias del subrayado diferenciado y la pregunta-guía.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Comunicación y Lenguajes','HACER',
   'Identifica la idea principal e ideas secundarias de cada párrafo de un texto expositivo usando el subrayado diferenciado y elabora un mapa conceptual del texto completo.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Radiografía del párrafo',
    'Análisis colaborativo del texto expositivo: subrayado diferenciado, pregunta-guía por párrafo y mapa conceptual individual.',
    'investigativa', 4, 'basicos', 'bs_0_10', 3,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 3: Com. y Lenguajes · C3 · "La carta que cambia algo"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Primaria' AND area='Comunicación y Lenguajes' AND grado='4°'
      AND trimestre=1 AND titulo='Producción de textos: el resumen y la carta';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Comunicación y Lenguajes','Práctica',
   'La maestra muestra dos cartas: una informal (de una niña a su abuela) y una formal (de una estudiante al director pidiendo materiales para la biblioteca). Las leemos juntos. Conversamos: ¿En qué se parecen? ¿En qué son diferentes? ¿Cuál usa "estimado señor" y cuál "hola abuelita"? ¿Por qué? Listamos en la pizarra las diferencias de tono, vocabulario y estructura. (Práctica)',
   '35 min') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Comunicación y Lenguajes','Teoría',
   'Aprendemos las PARTES DE LA CARTA: lugar y fecha (arriba a la derecha), destinatario (nombre + cargo o relación), saludo ("Estimado/a" para formal, "Querido/a" para informal), CUERPO (exposición del asunto y petición o mensaje), despedida ("Atentamente" / "Con cariño"), firma. Diferenciamos FORMAL (para institución/autoridad: tono serio, vocabulario preciso, estructura exacta) e INFORMAL (para amigos/familia: tono cálido, vocabulario personal). Aprendemos también a hacer un RESUMEN en 3 pasos: leer → destacar ideas principales → redactar en propias palabras. (Teoría)',
   '30 min') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Comunicación y Lenguajes','Producción',
   'Cada estudiante elige UNA de dos opciones: (A) Escribir una carta formal al alcalde, director o subalcalde de su comunidad solicitando algo concreto (arreglo de la calle, árboles para el patio, libros para la biblioteca); o (B) Escribir una carta informal a un familiar que vive lejos contando algo importante que aprendió este trimestre. Aplicamos la estructura aprendida. En parejas revisamos: ¿tiene todas las partes? ¿el tono es adecuado? Pasamos en limpio en una hoja especial (puede ser decorada). También escribimos el resumen de un texto corto leído en clase aplicando los 3 pasos. (Producción)',
   '80 min') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Comunicación y Lenguajes','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre la carta y el resumen? ¿Cuál fue la parte más difícil de escribir mi carta? ¿Para qué sirve saber escribir cartas formales en la vida adulta? ¿Qué diferencia hay entre copiar un texto y hacer un resumen? ¿Cuándo usaré estas habilidades fuera del aula? (Valoración)',
   '20 min') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Comunicación y Lenguajes','SER',
   'Asume la escritura como herramienta de participación ciudadana, valorando la carta como medio de comunicación y petición responsable ante las autoridades e instituciones.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Comunicación y Lenguajes','SABER',
   'Conoce las partes de la carta (fecha, destinatario, saludo, cuerpo, despedida, firma), diferencia carta formal e informal, y comprende los tres pasos del resumen.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Comunicación y Lenguajes','HACER',
   'Escribe una carta (formal o informal) con las partes completas, tono adecuado y propósito claro; y elabora el resumen de un texto breve en sus propias palabras.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'La carta que cambia algo',
    'Producción de carta formal o informal con propósito real (petición a autoridad o mensaje familiar) y resumen de texto breve.',
    'productiva', 6, 'basicos', 'bs_0_10', 3,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 4: Matemática · C1 · "Ciudad de números: UM, C, D, U"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
  v_rec_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Primaria' AND area='Matemática' AND grado='4°'
      AND trimestre=1 AND titulo='Números naturales hasta 10.000: valor posicional y operaciones de orden';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Matemática','Práctica',
   'Presentamos datos reales en la pizarra: altitud de La Paz (3.640 m), altitud del lago Titicaca (3.810 m), distancia Cochabamba-Santa Cruz (494 km), precio aproximado de un televisor (2.500 Bs), habitantes de un barrio (8.300 personas). Leemos cada número en voz alta. Los estudiantes acomodan tarjetas-cifras para formar los números y dicen cuántas unidades de millar, centenas, decenas y unidades tienen. Jugamos a "¿Quién es mayor?": la maestra escribe dos números en la pizarra y los estudiantes deciden cuál es mayor y por qué. (Práctica)',
   '40 min') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Matemática','Teoría',
   'Construimos la tabla de valor posicional extendida: UM | C | D | U. Aprendemos que al pasar a la columna de la izquierda el valor se multiplica por 10. Descomponemos: 7.348 = 7.000 + 300 + 40 + 8 = 7 UM + 3 C + 4 D + 8 U. Leemos en palabras: siete mil trescientos cuarenta y ocho. Conocemos el antecesor (número anterior) y sucesor (número siguiente). Aprendemos la regla de comparación: si la cifra de UM es diferente, la de UM decide; si es igual, pasamos a la C, etc. Ordenamos series de números en forma ascendente y descendente. (Teoría)',
   '35 min') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Matemática','Producción',
   'Elaboramos la "Ciudad de números": en grupos, construimos en papel una ciudad con edificios que tienen alturas representadas por números de 4 cifras (un edificio de 1.250 m, una montaña de 6.430 m, un río de 3.000 km, etc.). Rotulamos cada elemento con el número en cifras, en palabras y en forma descompuesta. Organizamos un "ranking de los 10 números más grandes de Bolivia" con datos reales (altitudes, distancias, poblaciones). Individualmente resolvemos en el cuaderno 15 ejercicios de lectura, escritura, descomposición y ordenamiento de números hasta 10.000. (Producción)',
   '60 min') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Matemática','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre los números hasta 10.000? ¿En qué situaciones de la vida cotidiana aparecen números de 4 cifras? ¿Cuál es el truco para comparar dos números grandes? ¿Qué número de la ciudad me resultó más difícil de leer y por qué? ¿Cómo explicaría el valor posicional a alguien que no lo sabe? (Valoración)',
   '20 min') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Matemática','SER',
   'Muestra interés por los datos numéricos del entorno boliviano (altitudes, distancias, precios) y trabaja con precisión al manipular y registrar números de cuatro cifras.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Matemática','SABER',
   'Comprende el valor posicional de UM, C, D y U en números hasta 10.000, descompone números, los lee y escribe en cifras y en palabras, y aplica la regla de comparación entre números de igual cantidad de cifras.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Matemática','HACER',
   'Lee, escribe, descompone y ordena números naturales hasta 10.000 en contextos reales de Bolivia, y ubica correctamente las cifras en la tabla de valor posicional UM|C|D|U.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_recursos_didacticos (area, nivel, tipo, titulo, descripcion) VALUES
  ('Matemática','Primaria','material',
   'Tarjetas-cifra para valor posicional',
   'Juego de tarjetas de cartulina con las cifras del 0 al 9, en 4 tamaños que corresponden a UM (más grandes), C, D y U (más pequeñas), para armar números y visualizar el valor posicional de forma concreta.')
  RETURNING id INTO v_rec_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Ciudad de números: UM, C, D, U',
    'Uso de datos reales de Bolivia para leer, escribir, descomponer y ordenar números hasta 10.000; construcción de una ciudad numérica colaborativa.',
    'investigativa', 4, 'basicos', 'bs_0_10', 3,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[v_rec_id], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 5: Matemática · C2 · "El gran libro de cuentas de la comunidad"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Primaria' AND area='Matemática' AND grado='4°'
      AND trimestre=1 AND titulo='Adición y sustracción hasta 10.000 con reagrupación';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Matemática','Práctica',
   'Presentamos una situación real: el presupuesto de la directiva de padres de la unidad educativa. La maestra escribe en la pizarra: "Ingresó por cuota escolar: 3.750 Bs. Gastaron en pinturas: 1.895 Bs. Recibieron donación de alcaldía: 2.340 Bs. ¿Cuánto tienen ahora?" En grupos resolvemos con ábaco de cartón o palillos agrupados. Verbalizamos cada paso: "En las unidades 0 + 5 = 5. En las decenas 5 + 9 = 14, escribo 4 llevo 1…" Verificamos con la estimación previa. (Práctica)',
   '40 min') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Matemática','Teoría',
   'Formalizamos el algoritmo de la adición con reagrupación hasta 10.000: comenzamos por las unidades y cuando la suma supera 9 llevamos a la columna siguiente. Lo mismo para la sustracción con desagrupación: cuando no podemos restar en una columna, pedimos prestado a la columna inmediata superior. Practicamos la estimación: antes de calcular, redondeamos los números para tener una idea del resultado y detectar errores. Aprendemos a identificar qué operación usar con palabras-clave en el enunciado. (Teoría)',
   '30 min') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Matemática','Producción',
   'Elaboramos en grupos "El libro de cuentas de la comunidad": un cuadernillo con 10 problemas reales inventados sobre situaciones de la vida comunitaria (ganancias de la feria, costos de reparación del salón comunal, donaciones recibidas, costos del festival del aula). Cada problema tiene: datos, operación(es), procedimiento y respuesta. Intercambiamos los libros con otro grupo para resolver y verificar. Individualmente completamos 12 operaciones de adición y sustracción con reagrupación con su estimación y prueba. (Producción)',
   '60 min') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Matemática','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre la suma y la resta con reagrupación hasta 10.000? ¿Cuándo es útil estimar antes de calcular exacto? ¿Qué error cometí más y cómo lo corrijo? ¿Cómo usamos la suma y la resta en la economía familiar o de la comunidad? ¿Qué consejo le daría a alguien que confunde la reagrupación? (Valoración)',
   '20 min') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Matemática','SER',
   'Trabaja con responsabilidad y exactitud en la resolución de problemas económicos de la comunidad, reconociendo la importancia de la precisión matemática para la toma de decisiones colectivas.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Matemática','SABER',
   'Comprende los algoritmos de adición con reagrupación y sustracción con desagrupación hasta 10.000, conoce la técnica de estimación previa y las palabras-clave para identificar la operación en un problema.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Matemática','HACER',
   'Resuelve adiciones y sustracciones con reagrupación hasta 10.000 aplicando los algoritmos verticales, estima el resultado antes de calcular y verifica con la prueba en situaciones problemáticas de la economía comunitaria.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'El libro de cuentas de la comunidad',
    'Presupuesto real de la directiva escolar para aprender suma y resta con reagrupación hasta 10.000, y producción de un libro de problemas comunitarios.',
    'productiva', 4, 'basicos', 'bs_0_10', 3,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 6: Matemática · C3 · "El taller de multiplicación del 6 al 9"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Primaria' AND area='Matemática' AND grado='4°'
      AND trimestre=1 AND titulo='Multiplicación: tablas del 6 al 9 y algoritmo de 2 × 1 cifras';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Matemática','Práctica',
   'Empezamos con el juego "El reloj de las tablas": colocamos los números del 1 al 12 como un reloj en la pizarra. La maestra dice un factor (p. ej. 7) y señala un número del reloj (p. ej. 8). El primero que dice el producto correcto (56) gana un punto. Practicamos 5 minutos las tablas del 2 al 5 (repaso) y luego presentamos las del 6 y 7 mediante el juego. Identificamos patrones: la tabla del 6 son múltiplos pares, la del 9 los dígitos siempre suman 9. (Práctica)',
   '40 min') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Matemática','Teoría',
   'Aprendemos las tablas del 6, 7, 8 y 9 con estrategias: tabla del 9 (el dígito de las decenas sube de 0 a 9 y el de las unidades baja de 9 a 0; la suma de dígitos siempre da 9). Tabla del 8 (se puede calcular como 2 × tabla del 4). Tabla del 6 (todos los productos de número par × 6 son pares). El algoritmo de multiplicación 2×1: (24 × 3 = 12 en unidades → 2 llevo 1 → 2×3=6 más 1 = 7 → resultado: 72). Practicamos 6 ejemplos en la pizarra con pasos verbalizados. (Teoría)',
   '35 min') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Matemática','Producción',
   'Elaboramos el "Taller de multiplicación": cada grupo produce un "Memorice de tablas" (fichas con la multiplicación en un lado y el resultado en el otro) para las tablas del 6 al 9. Jugamos el memorice inter-grupos. Individualmente resolvemos en el cuaderno: (a) completar las 4 tablas del 6 al 9 con los patrones descubiertos; (b) 10 multiplicaciones de 2 cifras × 1 cifra con el algoritmo; (c) 5 situaciones problemáticas de producción (si una señora hace 37 empanadas por día, ¿cuántas hace en 6 días?). (Producción)',
   '60 min') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Matemática','Valoración',
   'Reflexionamos: ¿Qué tabla del 6 al 9 me cuesta más? ¿Cuál estrategia me ayudó más a recordarla? ¿Para qué me sirve el algoritmo de multiplicar en la vida real? ¿Qué patrón descubrí en las tablas que no conocía antes? ¿Cómo seguiré practicando las tablas en casa? (Valoración)',
   '20 min') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Matemática','SER',
   'Persevera en la memorización de las tablas del 6 al 9 reconociendo los patrones como herramientas y compartiendo las estrategias con los compañeros.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Matemática','SABER',
   'Conoce las tablas de multiplicar del 6 al 9 con sus patrones (suma de dígitos en tabla del 9, paridad en tabla del 6), y comprende el algoritmo de multiplicación de 2 cifras por 1 cifra con reagrupación.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Matemática','HACER',
   'Calcula con fluidez las tablas del 6 al 9 usando patrones, resuelve multiplicaciones de 2 cifras × 1 cifra con el algoritmo vertical y las aplica en situaciones problemáticas de producción y comercio.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'El taller de multiplicación del 6 al 9',
    'Juego del reloj de tablas, patrones descubiertos, memorice producido por los estudiantes y algoritmo de 2×1 con situaciones productivas.',
    'ludica', 4, 'basicos', 'bs_0_10', 3,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 7: Ciencias Naturales · C1 · "Laboratorio de la materia"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
  v_rec_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Primaria' AND area='Ciencias Naturales' AND grado='4°'
      AND trimestre=1 AND titulo='La materia: propiedades, estados y cambios físicos';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Ciencias Naturales','Práctica',
   'Preparamos el "laboratorio de la materia" con materiales del aula: piedra, agua, globo con aire, sal, aceite, vinagre. Exploramos cada uno: ¿tiene forma propia o toma la del recipiente? ¿ocupa un espacio fijo? ¿se puede comprimir? Anotamos observaciones en una tabla de 4 columnas: objeto | estado | forma | volumen. Observamos también el vapor sobre un recipiente con agua caliente (si es posible) y el hielo si hay disponible. Planteamos: ¿cuándo el agua es sólida, líquida o gaseosa? (Práctica)',
   '40 min') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Ciencias Naturales','Teoría',
   'Aprendemos que la MATERIA es todo lo que ocupa un lugar en el espacio y tiene masa. Sus propiedades: color, olor, textura, dureza, solubilidad. ESTADOS: SÓLIDO (forma y volumen propios, moléculas ordenadas), LÍQUIDO (volumen fijo, forma variable, fluye), GASEOSO (sin forma ni volumen propios, se expande). CAMBIOS DE ESTADO: fusión (hielo → agua al calentarse), solidificación (agua → hielo al enfriarse), evaporación (agua → vapor), condensación (vapor → agua al enfriarse). MEZCLAS: homogénea (sal en agua, parecen una sola cosa) y heterogénea (arena en agua, se ven las dos partes). (Teoría)',
   '35 min') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Ciencias Naturales','Producción',
   'Realizamos 3 experimentos documentados en el "Cuaderno del científico": (1) Mezcla y separación: mezclamos sal con agua → la separamos por evaporación (al sol) y anotamos. (2) Mezcla heterogénea: mezclamos aceite con agua → observamos que no se mezclan → los separamos por decantación. (3) Cambio de estado: observamos mantequilla derritiéndose (o chocolate si hay) → sólido → líquido → anotamos. Para cada experimento: hipótesis inicial, observación, resultado, conclusión. Compartimos resultados en el plenario. (Producción)',
   '80 min') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Ciencias Naturales','Valoración',
   'Reflexionamos como científicos: ¿Qué aprendí sobre la materia y sus estados? ¿Qué experimento me sorprendió más? ¿Por qué la sal desaparece en el agua pero no se pierde? ¿Qué ejemplos de cambios de estado veo en la cocina de mi casa? ¿Cómo aplicaré el método científico en mi vida para resolver preguntas? (Valoración)',
   '20 min') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Ciencias Naturales','SER',
   'Desarrolla actitudes científicas: observa con cuidado, registra con honestidad sus resultados, aunque difieran de sus hipótesis, y trabaja en equipo respetando los procedimientos acordados.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Ciencias Naturales','SABER',
   'Define materia y sus propiedades, describe los tres estados y sus características, explica los cambios de estado (fusión, solidificación, evaporación, condensación) y diferencia mezcla homogénea de heterogénea.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Ciencias Naturales','HACER',
   'Experimenta los cambios de estado y la separación de mezclas, documenta en el cuaderno científico con hipótesis, observación y conclusión, y clasifica materiales según su estado y tipo de mezcla.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_recursos_didacticos (area, nivel, tipo, titulo, descripcion) VALUES
  ('Ciencias Naturales','Primaria','material',
   'Materiales para experimentos de materia y mezclas',
   'Vasos transparentes, platos, sal de cocina, azúcar, aceite vegetal, vinagre, arena fina, tela o papel filtro, recipiente resistente al calor, palitos o cucharas de madera. Materiales de bajo costo para laboratorio casero.')
  RETURNING id INTO v_rec_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Laboratorio de la materia',
    'Tres experimentos documentados: separación de mezcla homogénea por evaporación, mezcla heterogénea por decantación, y cambio de estado sólido-líquido.',
    'investigativa', 6, 'basicos', 'bs_10_30', 3,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[v_rec_id], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 8: Ciencias Naturales · C2 · "La energía que mueve Bolivia"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Primaria' AND area='Ciencias Naturales' AND grado='4°'
      AND trimestre=1 AND titulo='La energía: formas, transformaciones y recursos de Bolivia';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Ciencias Naturales','Práctica',
   'Preguntamos: ¿Cómo llegó la luz a tu casa esta mañana? ¿Tu familia usa gas, leña o carbón para cocinar? ¿Has visto molinillos de viento? ¿Hay ríos grandes cerca de tu comunidad? Compartimos las respuestas y anotamos en la pizarra. Hacemos el experimento "molino de papel": doblamos papel en forma de hélice y lo ponemos bajo una lamparita encendida (o al sol). Observamos que el aire caliente lo hace girar. Preguntamos: ¿qué convierte la energía calorífica en movimiento? (Práctica)',
   '40 min') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Ciencias Naturales','Teoría',
   'Aprendemos que la ENERGÍA es la capacidad de producir un cambio. Formas: SOLAR (del sol), EÓLICA (del viento), HÍDRICA (del agua en movimiento), CALORÍFICA (del calor), ELÉCTRICA (de los cables), MECÁNICA (del movimiento), QUÍMICA (del combustible). TRANSFORMACIONES: un ventilador convierte eléctrica → mecánica; un panel solar convierte solar → eléctrica; una central hidroeléctrica convierte hídrica → eléctrica. RENOVABLES (se reponen: sol, viento, agua) vs. NO RENOVABLES (se agotan: petróleo, carbón, gas). Bolivia: gas del sur, potencial solar del altiplano, hidroeléctricas del norte. (Teoría)',
   '35 min') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Ciencias Naturales','Producción',
   'En grupos elaboramos el "Mapa energético de Bolivia": un mapa de silueta de Bolivia donde marcamos las fuentes de energía de cada región: sol (altiplano), gas (sur), hidroeléctricas (norte/este), viento (altiplano y valles). Añadimos flechas de transformaciones: solar → eléctrica en paneles. Individualmente completamos en el cuaderno una tabla: Forma de energía | Fuente | Renovable (S/N) | Ejemplo en Bolivia | Acción de cuidado. Elaboramos un "Afiche de ahorro energético" para el aula con 5 compromisos concretos. (Producción)',
   '60 min') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Ciencias Naturales','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre la energía y sus formas? ¿Cuál forma de energía usa más mi familia y es renovable o no? ¿Por qué Bolivia tiene tanto potencial energético? ¿Qué acción concreta haré para ahorrar energía esta semana? ¿Qué le recomendaría a mi familia sobre el uso de la energía? (Valoración)',
   '20 min') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Ciencias Naturales','SER',
   'Adopta compromisos concretos de ahorro energético y valora los recursos energéticos de Bolivia como patrimonio común a cuidar para las generaciones futuras.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Ciencias Naturales','SABER',
   'Identifica las formas de energía (solar, eólica, hídrica, calorífica, eléctrica, mecánica, química), explica las transformaciones energéticas con ejemplos y diferencia energías renovables de no renovables relacionándolas con recursos de Bolivia.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Ciencias Naturales','HACER',
   'Elabora el mapa energético de Bolivia ubicando fuentes de energía por región, completa la tabla de formas de energía y propone acciones de ahorro energético en la familia y la escuela.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'La energía que mueve Bolivia',
    'Mapa energético de Bolivia por regiones y formas de transformación; afiche de compromisos de ahorro energético para el aula.',
    'investigativa', 4, 'basicos', 'bs_0_10', 3,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 9: Ciencias Naturales · C3 · "El viaje de un bocado de comida"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Primaria' AND area='Ciencias Naturales' AND grado='4°'
      AND trimestre=1 AND titulo='Sistemas del cuerpo humano: digestivo, respiratorio y circulatorio';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Ciencias Naturales','Práctica',
   'Hacemos 3 observaciones en silencio: (1) Masticamos lentamente un trozo de pan y describimos qué sentimos: dureza, sabor cambiante, salivación. ¿A dónde va al tragar? (2) Ponemos la mano en el pecho y contamos latidos en 30 segundos, luego salimos a correr al patio 1 minuto y volvemos a contar: ¿qué cambió y por qué? (3) Respiramos profundo 3 veces: ¿qué entra, qué sale? ¿cómo se mueve el pecho? Anotamos en el cuaderno las 3 observaciones. (Práctica)',
   '40 min') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Ciencias Naturales','Teoría',
   'Aprendemos los 3 sistemas como un equipo coordinado. DIGESTIVO: boca (masticación + saliva) → esófago (conducción) → estómago (jugos gástricos) → intestino delgado (absorción de nutrientes al torrente sanguíneo) → intestino grueso (absorción de agua) → ano (expulsión). RESPIRATORIO: nariz (filtra y calienta) → faringe → tráquea → bronquios → pulmones → alvéolos (intercambio: O₂ entra a la sangre, CO₂ sale). CIRCULATORIO: corazón (bomba de 4 cámaras) → arterias (sangre con O₂) → capilares → venas (sangre con CO₂) → pulmones de nuevo. Los 3 trabajan juntos: los nutrientes del digestivo y el O₂ del respiratorio viajan por el circulatorio a todas las células. (Teoría)',
   '40 min') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Ciencias Naturales','Producción',
   'Elaboramos en grupos "El viaje de un bocado de comida": una tira de papel larga (2 m) doblada que simula el aparato digestivo. Dibujamos y rotulamos cada órgano en su sección correspondiente (boca, esófago, estómago, intestinos). Luego dibujamos en el cuaderno los 3 sistemas del cuerpo en siluetas separadas con todos los órganos, flechas y nombres. Para el sistema circulatorio usamos rojo para arterias y azul para venas. Individualmente escribimos "El informe médico del cuerpo": qué ocurre en cada sistema cuando hacemos ejercicio. (Producción)',
   '80 min') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Ciencias Naturales','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre cómo trabajan juntos el digestivo, el respiratorio y el circulatorio? ¿Qué le pasa a mi cuerpo cuando no como bien o no hago ejercicio? ¿Qué hábito me comprometo a mejorar para cuidar estos 3 sistemas? ¿Cómo le explicaría a un familiar menor lo que aprendí hoy usando el "viaje del bocado"? (Valoración)',
   '20 min') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Ciencias Naturales','SER',
   'Adopta hábitos concretos de alimentación, ejercicio e higiene para cuidar sus sistemas corporales, reconociendo que la salud personal impacta en la salud comunitaria.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Ciencias Naturales','SABER',
   'Describe el recorrido del alimento por el sistema digestivo, el intercambio gaseoso en el sistema respiratorio y el circuito de la sangre en el sistema circulatorio, explicando cómo los tres sistemas trabajan en coordinación.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Ciencias Naturales','HACER',
   'Elabora la tira del sistema digestivo, dibuja los 3 sistemas con órganos rotulados y flechas de circulación, y redacta el informe médico de qué ocurre en cada sistema durante el ejercicio.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'El viaje de un bocado de comida',
    'Tira de papel de 2 m simulando el sistema digestivo; dibujo de los 3 sistemas corporales con flechas e informe médico sobre el ejercicio.',
    'ludica', 6, 'basicos', 'bs_0_10', 3,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 10: Ciencias Sociales · C1 · "Exploradores del territorio boliviano"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
  v_rec_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Primaria' AND area='Ciencias Sociales' AND grado='4°'
      AND trimestre=1 AND titulo='Geografía de Bolivia: relieve, ríos, climas y regiones naturales';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Ciencias Sociales','Práctica',
   'Cada estudiante cierra los ojos y recuerda: ¿Cómo es el paisaje de mi comunidad? ¿Hay cerros, ríos, pampa, selva? ¿Hace frío o calor? ¿Qué plantas y animales hay? Compartimos brevemente. La maestra extiende el mapa de Bolivia en el suelo (o en la pared). Los estudiantes buscan y señalan: su departamento, el lago Titicaca, la capital del país (Sucre), el punto más alto (nevado Sajama), un río grande. Cada uno señala en el mapa dónde cree que está su comunidad. (Práctica)',
   '40 min') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Ciencias Sociales','Teoría',
   'Aprendemos las 4 grandes regiones naturales: ALTIPLANO/PUNA (oeste, 3.500-4.000 msnm, frío, lago Titicaca, cultivos de papa y quinua, llamas/alpacas, pocos árboles). VALLES INTERANDINOS (centro, 1.000-3.500 msnm, clima templado, maíz, frutas, trigo). YUNGAS (este de los Andes, húmedos, cálidos, cítricos, coca, biodiversidad). LLANOS/ORIENTE (este, menos de 500 msnm, caluroso y húmedo, ganadería, soya, ríos Beni, Mamoré). RÍOS: Beni, Mamoré, Pilcomayo, Grande. LAGOS: Titicaca (el más alto del mundo navegable), Uru-Uru. CORDILLERAS: Occidental (volcanes) y Oriental (nevados como Illimani, Huayna Potosí). (Teoría)',
   '35 min') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Ciencias Sociales','Producción',
   'Elaboramos en grupos el "Perfil geográfico de Bolivia": un corte transversal de oeste a este (cordillera → altiplano → valles → yungas → llanos) dibujado en papel largo, con altitudes aproximadas, nombres de regiones, climas, productos y animales de cada zona. Individualmente completamos un mapa mudo de Bolivia marcando: las 4 regiones con colores, 5 ríos, 2 lagos, los nevados Illimani y Sajama y el departamento al que pertenece la comunidad del estudiante. Escribimos 3 características de la región donde vivimos. (Producción)',
   '60 min') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Ciencias Sociales','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre la geografía de Bolivia? ¿A qué región pertenece mi comunidad y cuáles son sus ventajas y desafíos geográficos? ¿Por qué Bolivia tiene tanta diversidad de paisajes? ¿Qué región que no conozco me gustaría visitar y por qué? ¿Cómo cuido el territorio de mi región? (Valoración)',
   '20 min') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Ciencias Sociales','SER',
   'Valora la diversidad geográfica de Bolivia como riqueza compartida y siente orgullo por la región donde vive, asumiendo compromisos de cuidado del territorio.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Ciencias Sociales','SABER',
   'Describe las 4 regiones naturales de Bolivia (Altiplano, Valles, Yungas, Llanos) con sus características de relieve, clima y producción, e identifica los principales ríos, lagos y cordilleras del territorio.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Ciencias Sociales','HACER',
   'Elabora el perfil geográfico transversal de Bolivia y completa el mapa mudo con las 4 regiones, 5 ríos, 2 lagos y los principales nevados, ubicando su departamento y describiendo su región.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_recursos_didacticos (area, nivel, tipo, titulo, descripcion) VALUES
  ('Ciencias Sociales','Primaria','material',
   'Mapa de Bolivia imprimible y perfil geográfico transversal',
   'Mapa político-físico de Bolivia en tamaño A3 (imprimible) y papel kraft o craft grande para elaborar el perfil geográfico transversal de oeste a este. Incluye referencia de altitudes y regiones naturales.')
  RETURNING id INTO v_rec_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Exploradores del territorio boliviano',
    'Perfil geográfico transversal de Bolivia (de los Andes a los llanos) y mapa mudo individual con regiones, ríos y nevados.',
    'investigativa', 4, 'basicos', 'bs_0_10', 3,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[v_rec_id], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 11: Ciencias Sociales · C2 · "La economía de mi Bolivia"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Primaria' AND area='Ciencias Sociales' AND grado='4°'
      AND trimestre=1 AND titulo='La economía boliviana: sectores productivos y recursos naturales';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Ciencias Sociales','Práctica',
   'Traemos al aula 10 objetos o imágenes de objetos: una papa, un lingote de sal (imagen), un carnet de identidad, un tejido de lana, un celular, un litro de aceite, una botella de gas (imagen), un libro, un boleto de bus, una barra de chocolate boliviano. Preguntamos de cada uno: ¿viene de la naturaleza directamente (sector primario), fue fabricado (secundario) o es un servicio (terciario)? Clasificamos entre todos. Conversamos: ¿qué trabajos hacen en la familia para obtener dinero? (Práctica)',
   '40 min') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Ciencias Sociales','Teoría',
   'Aprendemos los SECTORES ECONÓMICOS. PRIMARIO (extracción de la naturaleza): agricultura (papa, quinua, soya, maíz), minería (plata, zinc, estaño, litio), gas natural, ganadería, pesca, forestería. SECUNDARIO (transformación/industria): cementos, textiles, alimentos procesados, refinerías de gas. TERCIARIO (servicios): comercio, turismo, transporte, banca, educación, salud. RECURSOS NATURALES de Bolivia: gas (sur), litio (Uyuni, el mayor depósito del mundo), minerales (Potosí, Oruro), biodiversidad (norte amazónico), agua (muchos ríos). Debatimos: ¿estos recursos son infinitos o hay que cuidarlos? (Teoría)',
   '35 min') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Ciencias Sociales','Producción',
   'En grupos elaboramos el "Periódico económico de Bolivia": cada grupo cubre un tema: (a) el gas natural en el sur, (b) el litio de Uyuni, (c) la agricultura del Altiplano y los valles, (d) el turismo (salar, Tiwanaku, carnaval), (e) el comercio en las ferias locales. Cada artículo tiene: título, 5 oraciones de información, un dato sorprendente y un dibujo. Ensamblamos el periódico y lo leemos en voz alta. Individualmente completamos en el cuaderno el "Árbol económico de Bolivia" con ramas por sector y hojas con ejemplos. (Producción)',
   '60 min') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Ciencias Sociales','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre la economía de Bolivia? ¿En qué sector económico trabaja mi familia? ¿Cuál recurso natural de Bolivia me parece más importante y por qué? ¿Qué pasaría si agotamos nuestros recursos? ¿Qué puede hacer Bolivia para desarrollarse sin destruir la Madre Tierra? (Valoración)',
   '20 min') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Ciencias Sociales','SER',
   'Valora el trabajo de las personas en todos los sectores económicos y reconoce la responsabilidad colectiva de usar los recursos naturales con criterio de sostenibilidad.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Ciencias Sociales','SABER',
   'Diferencia los tres sectores económicos (primario, secundario, terciario) con ejemplos bolivianos, e identifica los principales recursos naturales del país y las regiones donde se encuentran.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Ciencias Sociales','HACER',
   'Clasifica actividades económicas en los tres sectores, redacta un artículo periodístico sobre un recurso natural boliviano y elabora el árbol económico de Bolivia con ejemplos por sector.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'La economía de mi Bolivia',
    'Periódico económico por grupos (gas, litio, agricultura, turismo, comercio) y árbol económico de Bolivia con los tres sectores.',
    'productiva', 4, 'basicos', 'bs_0_10', 3,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 12: Ciencias Sociales · C3 · "Viajeros en el tiempo: Tiwanaku y el Tawantinsuyu"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Primaria' AND area='Ciencias Sociales' AND grado='4°'
      AND trimestre=1 AND titulo='Culturas precolombinas de Bolivia: Tiwanaku, Tawantinsuyu y pueblos originarios';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Ciencias Sociales','Práctica',
   'Mostramos imágenes: la Puerta del Sol de Tiwanaku, la ciudadela de Machu Picchu (Perú, del Tawantinsuyu), el camino inca (Qhapaq Ñan), una comunidad guaraní, un tejido aymara. Preguntamos: ¿Qué ven? ¿Qué les llama la atención? ¿Cuándo creen que fue construido? ¿Quiénes lo construyeron? Anotamos las hipótesis del grupo. La maestra muestra en el mapa dónde estaban estas civilizaciones en lo que hoy es Bolivia. Conversamos: ¿Qué sabemos de nuestros antepasados? ¿Nos parecemos en algo a ellos? (Práctica)',
   '40 min') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Ciencias Sociales','Teoría',
   'Aprendemos sobre las 3 grandes culturas precolombinas del territorio boliviano. TIWANAKU (600-1.100 d.C.): junto al lago Titicaca, desarrollaron la arquitectura megalítica (Puerta del Sol, pirámide Akapana, Kalasasaya), los camellones o sukakollos (caminos agrícolas en zonas inundadas), el sistema de kipus (cuerdas con nudos para contar). TAWANTINSUYU/INCAS (siglo XIV-1532): organización en 4 suyos, el Qhapaq Ñan (red de caminos de 30.000 km, declarado Patrimonio de la Humanidad), el quipu, la mita (trabajo rotativo), el ayni (reciprocidad). PUEBLOS DEL ORIENTE Y CHACO (guaraníes, ayoreos, mojeños, chiquitanos): organización en comunidades autónomas, economía de caza, pesca, recolección y agricultura rotativa. Su legado vive hoy. (Teoría)',
   '40 min') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Ciencias Sociales','Producción',
   'Elaboramos el "Libro de los ancestros" en grupos: cada grupo recibe una cultura (Tiwanaku, Incas, Guaraníes/Pueblos del Oriente). Crean 3 páginas: (1) ¿Dónde y cuándo vivieron? (mapa pequeño + línea de tiempo), (2) ¿Cómo se organizaban? (dibujo + 5 oraciones), (3) ¿Qué legado dejaron que usamos hoy? (lista de al menos 4 ejemplos). Compilamos los tres libros en una "Exposición de los ancestros de Bolivia". Individualmente completamos una línea de tiempo con las 3 culturas, sus fechas y sus principales aportes. (Producción)',
   '80 min') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Ciencias Sociales','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre las culturas que vivieron en Bolivia antes de la colonia? ¿Qué me sorprendió más de Tiwanaku, de los Incas o de los pueblos del oriente? ¿Qué legados de estas culturas veo en mi comunidad hoy (lengua, alimentos, prácticas)? ¿Por qué es importante conocer y valorar nuestra historia ancestral? ¿Me siento heredero de estas culturas? (Valoración)',
   '20 min') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Ciencias Sociales','SER',
   'Reconoce y valora el legado de las culturas precolombinas bolivianas como parte de su identidad plurinacional, asumiendo actitudes de respeto y orgullo por el pasado ancestral.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Ciencias Sociales','SABER',
   'Describe las características principales de Tiwanaku (Puerta del Sol, sukakollos), el Tawantinsuyu (Qhapaq Ñan, quipu, mita) y los pueblos del oriente y chaco, situándolos en el tiempo y el espacio del territorio boliviano.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Ciencias Sociales','HACER',
   'Elabora el libro de los ancestros con mapa, línea de tiempo y análisis del legado, y completa una línea de tiempo con las tres culturas, sus fechas y sus principales aportes a la civilización boliviana.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Viajeros en el tiempo: Tiwanaku y el Tawantinsuyu',
    'Libro de los ancestros por grupos (Tiwanaku, Incas, pueblos del oriente) y línea de tiempo individual con legados que perviven hoy.',
    'investigativa', 6, 'basicos', 'bs_0_10', 3,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ════════════════════════════════════════════════════════════════════
-- FIN ITERACIÓN 2d — Primaria · 4° Grado · Trimestre 1
-- Resumen:
--   8  objetivos de aprendizaje (2 variantes × 4 áreas)
--  12  contenidos (3 × 4 áreas)
--  12  secuencias didácticas completas
--  48  momentos formativos (4 por secuencia)
--  ~36 criterios de evaluación SER/SABER/HACER
--   3  recursos didácticos específicos
-- ════════════════════════════════════════════════════════════════════
