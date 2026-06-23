-- ════════════════════════════════════════════════════════════════════
-- ITERACIÓN 2f — Primaria · 6° Grado · Trimestre 1 · PDC N° 1
-- 4 áreas core: Comunicación y Lenguajes · Matemática ·
--               Ciencias Naturales · Ciencias Sociales
-- Progresión desde 5°: texto literario/informe/exposición oral ·
-- fracciones ampliadas/porcentaje/geometría · reproducción/mezclas
-- y reacciones/cambio climático · Bolivia en Sudamérica/DDHH/democracia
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
('Primaria','Comunicación y Lenguajes','6°',1,1,
 'Lee, analiza y disfruta textos literarios bolivianos (cuentos, poemas, fragmentos de novela) identificando recursos estilísticos y voces narrativas, produce informes y monografías escolares con estructura académica básica, y se expresa oralmente en presentaciones formales con claridad, dicción y seguridad, fortaleciendo la identidad cultural y la comunicación académica como herramientas de participación ciudadana.',
 1, ARRAY['Educación intracultural, intercultural y plurilingüe'],
 'Variante A: énfasis en lectura literaria, escritura académica y exposición oral. Verbo: Lee, produce y se expresa.'),
('Primaria','Comunicación y Lenguajes','6°',1,1,
 'Comprende y valora la literatura boliviana como expresión del pensamiento y la identidad pluricultural, aplica las convenciones del texto académico (informe, cita, parafraseo, referencias) y expone sus ideas con argumentos organizados ante un público, desarrollando la autonomía comunicativa necesaria para el nivel secundario.',
 2, ARRAY['Educación intracultural, intercultural y plurilingüe','Educación comunitaria'],
 'Variante B: énfasis en valoración literaria, producción académica y autonomía comunicativa. Verbo: Comprende y aplica.'),

-- MATEMÁTICA
('Primaria','Matemática','6°',1,1,
 'Opera con fracciones y números decimales en las cuatro operaciones, calcula porcentajes y resuelve problemas de proporcionalidad directa e inversa, y aplica los conceptos de geometría plana (ángulos, polígonos, perímetro y área) en situaciones reales de construcción, diseño y economía del entorno boliviano, desarrollando el razonamiento geométrico y proporcional.',
 1, ARRAY['Educación productiva territorial'],
 'Variante A: énfasis en fracciones avanzadas, porcentaje y geometría. Verbo: Opera, calcula y aplica.'),
('Primaria','Matemática','6°',1,1,
 'Aplica las cuatro operaciones con fracciones y decimales, usa el porcentaje y la regla de tres como herramientas de análisis económico y social en Bolivia, y resuelve problemas de geometría plana calculando perímetros y áreas de figuras compuestas del entorno cotidiano, fortaleciendo el pensamiento espacial y cuantitativo.',
 2, ARRAY['Educación productiva territorial','Educación comunitaria'],
 'Variante B: énfasis en proporcionalidad, análisis económico y pensamiento espacial. Verbo: Aplica y usa.'),

-- CIENCIAS NATURALES
('Primaria','Ciencias Naturales','6°',1,1,
 'Comprende los mecanismos de reproducción sexual y asexual de los seres vivos relacionándolos con la continuidad de la vida, distingue los cambios físicos de los químicos en la materia, y analiza el impacto del cambio climático en los ecosistemas bolivianos para desarrollar una conciencia científica y ambiental comprometida con el cuidado de la Madre Tierra.',
 1, ARRAY['Educación productiva territorial','Educación en convivencia con la Madre Tierra'],
 'Variante A: énfasis en reproducción, transformaciones de la materia y cambio climático. Verbo: Comprende, distingue y analiza.'),
('Primaria','Ciencias Naturales','6°',1,1,
 'Investiga la reproducción de los seres vivos valorando la diversidad de estrategias de perpetuación de la vida, experimenta con mezclas y reacciones químicas del entorno cotidiano, y propone acciones concretas de mitigación del cambio climático en su comunidad a partir del conocimiento científico y los saberes ancestrales bolivianos.',
 2, ARRAY['Educación productiva territorial','Educación en convivencia con la Madre Tierra'],
 'Variante B: énfasis en diversidad reproductiva, experimentación y propuesta de acción climática. Verbo: Investiga y propone.'),

-- CIENCIAS SOCIALES
('Primaria','Ciencias Sociales','6°',1,1,
 'Sitúa a Bolivia en el contexto sudamericano reconociendo sus fronteras, relaciones regionales e integración latinoamericana, comprende y ejerce los Derechos Humanos y los derechos de la niñez en la vida cotidiana, y participa en la vida democrática escolar y comunitaria con responsabilidad, solidaridad y conciencia ciudadana.',
 1, ARRAY['Educación intracultural, intercultural y plurilingüe','Educación comunitaria'],
 'Variante A: énfasis en integración regional, DDHH y ciudadanía activa. Verbo: Sitúa, comprende y participa.'),
('Primaria','Ciencias Sociales','6°',1,1,
 'Analiza la posición geopolítica de Bolivia en América del Sur y sus vínculos de integración, investiga los Derechos Humanos y los mecanismos de protección de la niñez desde la CPE y la Convención Internacional, y ejerce la ciudadanía democrática participando activamente en las decisiones de la escuela y la comunidad.',
 2, ARRAY['Educación intracultural, intercultural y plurilingüe','Educación comunitaria'],
 'Variante B: énfasis en geopolítica, investigación de derechos y ciudadanía participativa. Verbo: Analiza, investiga y ejerce.');

-- ──────────────────────────────────────────────────────────────────
-- 2. CONTENIDOS (3 por área = 12 filas)
-- ──────────────────────────────────────────────────────────────────

INSERT INTO public.cat_contenidos
  (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
VALUES

-- COMUNICACIÓN Y LENGUAJES
('Primaria','Comunicación y Lenguajes','6°',1,
 'El texto literario: cuento, poema y recursos estilísticos',
 'El cuento literario: diferencia con el cuento popular. Elementos narrativos: narrador (1ª/3ª persona, omnisciente, testigo), personajes (protagonista, antagonista, secundarios), espacio (físico, psicológico), tiempo (cronológico, analepsis/prolepsis), trama (nudo-conflicto). Recursos estilísticos: metáfora (A es B), comparación o símil (A es como B), hipérbole (exageración), personificación (dar cualidades humanas a objetos), aliteración (repetición de sonidos). La poesía boliviana: verso, estrofa, rima (consonante/asonante), ritmo, poemas de Yolanda Bedregal, Oscar Alfaro, Pedro Shimose (referentes). Lectura comprensiva de textos literarios bolivianos con análisis de recursos.',
 1, 4, 'Educación intracultural, intercultural y plurilingüe', ''),
('Primaria','Comunicación y Lenguajes','6°',1,
 'El informe escolar: estructura, fuentes y referencias básicas',
 'El informe como texto académico: presentar resultados de una investigación o actividad. Estructura: PORTADA (título, autor, fecha, institución), INTRODUCCIÓN (tema, objetivos, metodología), DESARROLLO (hallazgos organizados por subtemas con datos y evidencias), CONCLUSIONES (síntesis y respuesta a objetivos), REFERENCIAS (lista de fuentes consultadas). Fuentes de información: libros (autor, título, año, editorial), páginas web (URL, fecha de consulta). El PARAFRASEO: explicar con palabras propias sin copiar. La CITA TEXTUAL (entre comillas, indicando autor). Diferencia entre copia y plagio vs. uso ético de fuentes. Organización del cuaderno de investigación.',
 2, 4, 'Educación comunitaria', ''),
('Primaria','Comunicación y Lenguajes','6°',1,
 'La exposición oral: organización, dicción y recursos visuales',
 'La exposición oral formal: diferencia con la conversación cotidiana. Estructura: INTRODUCCIÓN (tema + gancho: pregunta, dato sorprendente, anécdota), DESARROLLO (3-5 puntos organizados con conectores), CONCLUSIÓN (síntesis + llamada a la acción o reflexión). La dicción: pronunciación clara, velocidad adecuada, volumen, pausas. El lenguaje no verbal: postura, contacto visual, gestos. Recursos visuales de apoyo: papelógrafo, ficha-guía, póster, esquema en la pizarra. Manejo de la ansiedad ante el público: respiración, práctica previa. La escucha activa del público: preguntas y respuestas. Evaluación entre pares con rúbrica oral sencilla.',
 4, 4, 'Educación comunitaria', ''),

-- MATEMÁTICA
('Primaria','Matemática','6°',1,
 'Operaciones con fracciones y decimales: las cuatro operaciones',
 'FRACCIONES: suma y resta con distinto denominador (MCM para igualar). Multiplicación de fracciones: numerador × numerador / denominador × denominador. División de fracciones: multiplicar por el recíproco (invertir y multiplicar). Simplificación previa. Problemas con fracciones en contextos de reparto, recetas y producción. DECIMALES: suma, resta, multiplicación (contar decimales en el resultado) y división de decimales (desplazar la coma). Conversión: fracción → decimal (dividir), decimal → fracción (posición del último decimal). Operaciones mixtas: fracción + decimal (convertir primero). Resolución de problemas de múltiples pasos con fracciones y decimales.',
 1, 4, 'Educación productiva territorial', ''),
('Primaria','Matemática','6°',1,
 'El porcentaje y la proporcionalidad directa e inversa',
 'El porcentaje como "tantos por ciento": a% = a/100. Calcular el % de una cantidad: 25% de 80 = (25/100)×80 = 20. Calcular qué % representa una parte: (parte/total)×100. Calcular el total si se conoce el %: total = parte ÷ (a/100). Aplicaciones: descuentos, IVA, notas escolares, estadísticas. PROPORCIONALIDAD DIRECTA: si A sube, B sube en la misma razón (velocidad-tiempo a distancia fija). Tabla de proporcionalidad y regla de tres directa: A₁/B₁ = A₂/B₂. PROPORCIONALIDAD INVERSA: si A sube, B baja (más obreros, menos tiempo). Regla de tres inversa. Contextos bolivianos: precios de mercado, producción agrícola, estadísticas de salud y educación.',
 2, 4, 'Educación productiva territorial', ''),
('Primaria','Matemática','6°',1,
 'Geometría plana: ángulos, polígonos, perímetro y área',
 'ÁNGULOS: clasificación (agudo <90°, recto =90°, obtuso 90°-180°, llano =180°, completo =360°). Ángulos complementarios (suman 90°) y suplementarios (suman 180°). TRIÁNGULOS: clasificación por ángulos (acutángulo, rectángulo, obtusángulo) y por lados (equilátero, isósceles, escaleno). La suma de ángulos interiores = 180°. CUADRILÁTEROS: cuadrado, rectángulo, paralelogramo, trapecio, rombo. PERÍMETRO: suma de todos los lados. Fórmulas: cuadrado = 4l; rectángulo = 2(l+a). ÁREA: cuadrado = l²; rectángulo = l×a; triángulo = (b×h)/2. Aplicaciones reales: calcular el área del aula, el patio, una parcela agrícola. Figuras compuestas (dividir en figuras simples).',
 4, 4, 'Educación productiva territorial', ''),

-- CIENCIAS NATURALES
('Primaria','Ciencias Naturales','6°',1,
 'Reproducción de los seres vivos: sexual, asexual y ciclos de vida',
 'REPRODUCCIÓN ASEXUAL (un solo progenitor, sin gametos): gemación (levaduras, hidra), fragmentación (planarias, estrellas de mar), esporulación (hongos, helechos), propagación vegetativa (esquejes, estolones, tubérculos, bulbos). REPRODUCCIÓN SEXUAL (dos progenitores, unión de gametos): externa (peces, anfibios: huevos fertilizados fuera) e interna (reptiles, aves, mamíferos: fertilización dentro). OVÍPAROS (desarrollo en huevo externo), VIVÍPAROS (desarrollo dentro de la madre), OVOVIVÍPAROS (huevo dentro de la madre). En las plantas con flor: polinización (viento, insectos) → fecundación → formación del fruto y semilla → germinación. PUBERTAD Y ADOLESCENCIA: cambios físicos, emocionales y sociales; el cuerpo como proceso de vida digno de cuidado y respeto.',
 1, 4, 'Educación inclusiva', ''),
('Primaria','Ciencias Naturales','6°',1,
 'Transformaciones de la materia: mezclas, soluciones y reacciones químicas',
 'Repaso CAMBIOS FÍSICOS: sin cambio en la composición (fundir, romper, disolver). CAMBIOS QUÍMICOS o REACCIONES QUÍMICAS: se forman nuevas sustancias con propiedades diferentes. Indicadores de reacción: cambio de color, producción de gas, precipitado, calor o luz, olor nuevo. REACCIONES COTIDIANAS: combustión (madera + O₂ → CO₂ + H₂O + calor), oxidación (hierro + O₂ → óxido de hierro), fermentación (azúcar → alcohol + CO₂ por acción de levaduras), neutralización (ácido + base → sal + agua). ÁCIDOS Y BASES: indicadores naturales (jugo de remolacha: rojo en ácido, verde en base). MEZCLAS: homogéneas (soluciones: sal en agua) y heterogéneas (arena en agua). Métodos de separación ampliados: destilación, cristalización, cromatografía (tiza y agua). SUSTANCIAS PURAS: elementos (O, H, Fe) y compuestos (H₂O, CO₂, NaCl).',
 2, 4, 'Educación productiva territorial', ''),
('Primaria','Ciencias Naturales','6°',1,
 'Bolivia y el cambio climático: evidencias, impactos y acción local',
 'EL CAMBIO CLIMÁTICO: calentamiento global por acumulación de gases de efecto invernadero (CO₂, CH₄, N₂O, vapor de agua) en la atmósfera. El efecto invernadero natural vs. efecto invernadero potenciado. CAUSAS humanas: quema de combustibles fósiles, deforestación, ganadería industrial, industria. EVIDENCIAS EN BOLIVIA: retroceso de glaciares del Illimani y Chearoco (30-40% desde 1980), desecación del lago Poopó (2015), sequías más largas en el Chaco, inundaciones en el oriente, pérdida de biodiversidad. IMPACTOS: seguridad alimentaria, agua potable, salud, desplazamiento de comunidades. DESARROLLO SOSTENIBLE (Brundtland, 1987): satisfacer las necesidades presentes sin comprometer las futuras. LOS 17 ODS (Agenda 2030). Acciones locales: reforestación, eficiencia energética, reciclaje, VIVIR BIEN (Suma Qamaña) como alternativa filosófica andina al desarrollo extractivista.',
 4, 4, 'Educación en convivencia con la Madre Tierra', ''),

-- CIENCIAS SOCIALES
('Primaria','Ciencias Sociales','6°',1,
 'Bolivia en América del Sur: fronteras, vecinos e integración regional',
 'GEOGRAFÍA POLÍTICA DE BOLIVIA: país sin litoral, corazón de Sudamérica. Fronteras: 6 países limítrofes (Perú al NO, Chile al SO, Argentina al S, Paraguay al SE, Brasil al E y N, con el Beni). Extensión: 1.098.581 km², 11° país más grande del mundo. DEMANDA MARÍTIMA: Bolivia perdió su litoral en la Guerra del Pacífico (1879-1884) con Chile. Frase de Simón Bolívar: "El día que Bolivia tenga mar...". Negociaciones históricas y fallo CIJ 2018. ORGANISMOS DE INTEGRACIÓN: CELAC (Comunidad de Estados Latinoamericanos y Caribeños), UNASUR (Unión de Naciones Suramericanas), CAN (Comunidad Andina: Bolivia, Colombia, Ecuador, Perú), MERCOSUR (Bolivia es Estado asociado), ALBA (Alianza Bolivariana). Ventajas de la integración: comercio, turismo, solidaridad, seguridad. FRONTERAS VIVAS: comunidades indígenas transfronterizas que comparten idioma, cultura y cosmovisión.',
 1, 4, 'Educación productiva territorial', ''),
('Primaria','Ciencias Sociales','6°',1,
 'Los Derechos Humanos y los derechos de la niñez',
 'LOS DERECHOS HUMANOS: declarados en 1948 (DUDH). Características: universales (para todos), inalienables (no se pueden quitar), indivisibles (todos son igualmente importantes), interdependientes. Generaciones: 1ª (civiles y políticos: vida, libertad, expresión), 2ª (económicos, sociales y culturales: educación, salud, trabajo), 3ª (colectivos y de solidaridad: medio ambiente, paz, desarrollo). LA CONVENCIÓN SOBRE LOS DERECHOS DEL NIÑO (CDN, ONU 1989): Bolivia la ratificó. Derechos fundamentales de la niñez: a la vida y a un nombre, a la identidad (registro de nacimiento), a la educación, a la salud, a la familia, a no ser discriminado, a la participación, a la protección contra el trabajo infantil y la violencia. En la CPE 2009: Arts. 58-61 sobre derechos de la niñez. Instituciones de protección: SEDEGES, Defensorías de la Niñez y Adolescencia, UNICEF.',
 2, 4, 'Educación comunitaria', ''),
('Primaria','Ciencias Sociales','6°',1,
 'Ciudadanía y participación democrática en Bolivia',
 'LA DEMOCRACIA: sistema de gobierno en el que el poder reside en el pueblo. Tipos según la CPE boliviana: REPRESENTATIVA (ciudadanos eligen a sus representantes: presidente, asamblea, concejales), DIRECTA Y PARTICIPATIVA (referéndum, iniciativa legislativa ciudadana, revocatoria de mandato, asamblea, cabildo), COMUNITARIA (autoridades elegidas según usos y costumbres de los pueblos indígena originario campesinos). EL SUFRAGIO en Bolivia: universal, obligatorio, secreto desde los 18 años. ORGANISMOS ELECTORALES: TSE (Tribunal Supremo Electoral) y TEDs departamentales. LA DEMOCRACIA EN LA ESCUELA: directiva de curso, consejo de estudiantes, asambleas escolares. CIUDADANÍA PLENA: derechos (votar, expresarse, asociarse, petición) y deberes (respetar la ley, pagar impuestos, participar). Participación juvenil: organizaciones estudiantiles, voluntariado, activismo ambiental.',
 4, 4, 'Educación comunitaria', '');

-- ══════════════════════════════════════════════════════════════════
-- 3. SECUENCIAS
-- ══════════════════════════════════════════════════════════════════

-- ────────────────────────────────────────────────────────
-- SEQ 1: Com. y Lenguajes · C1 · "El taller literario boliviano"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Primaria' AND area='Comunicación y Lenguajes' AND grado='6°'
      AND trimestre=1 AND titulo='El texto literario: cuento, poema y recursos estilísticos';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Comunicación y Lenguajes','Práctica',
   'Leemos en voz alta un poema boliviano corto (sugerido: "A mis alpargatas" de Yolanda Bedregal, o un poema de Oscar Alfaro sobre los niños). Luego leemos el primer párrafo de un cuento boliviano contemporáneo. Pedimos que cada estudiante subraye tres palabras o frases que "les hayan llegado" o que les parecieron especiales. Compartimos en ronda: ¿cuál eligieron? ¿Por qué esa y no otra? ¿El autor usó comparaciones, exageraciones, imágenes? Las anotamos en la pizarra sin ponerles nombre todavía. (Práctica)',
   '40 min') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Comunicación y Lenguajes','Teoría',
   'Aprendemos los RECURSOS ESTILÍSTICOS que encontramos: METÁFORA (A es B sin "como": "tus ojos son dos soles"), COMPARACIÓN/SÍMIL (A es como B: "la luna, como una moneda de plata"), HIPÉRBOLE (exageración que no pretende ser literal: "te lo he dicho un millón de veces"), PERSONIFICACIÓN (dar características humanas a animales u objetos: "el viento susurró su secreto"), ALITERACIÓN (repetición de sonidos: "tres tristes tigres"). Analizamos el NARRADOR en el cuento: 1ª persona (yo cuento mi historia), 3ª persona omnisciente (sabe todo de todos), testigo (observa pero no sabe todo). En el poema: verso (cada línea), estrofa (conjunto de versos), rima (consonante: mismos sonidos desde la última vocal; asonante: solo las vocales). (Teoría)',
   '35 min') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Comunicación y Lenguajes','Producción',
   'El "Taller literario boliviano" en 3 etapas. (1) ANÁLISIS: en parejas, analizan el cuento leído: identifican narrador, personajes, espacio, conflicto y 3 recursos estilísticos con cita textual y nombre del recurso. (2) CREACIÓN DE POEMA: individualmente escriben un poema de al menos 3 estrofas de 4 versos sobre un tema boliviano (la Pachamama, el lago Titicaca, el Carnaval de Oruro, el Illimani) usando obligatoriamente: 1 metáfora, 1 comparación y 1 personificación. (3) RECITAL: cada estudiante lee su poema al aula con expresividad. Los compañeros identifican los recursos usados. (Producción)',
   '80 min') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Comunicación y Lenguajes','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre la literatura y los recursos estilísticos? ¿Cuál recurso me pareció más poderoso al leer y por qué? ¿Qué fue lo más difícil de crear mi poema: la idea, la rima o los recursos? ¿Qué autor boliviano me gustaría leer completo? ¿Cómo cambia la literatura cuando está escrita en aymara o quechua en lugar de español? (Valoración)',
   '20 min') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Comunicación y Lenguajes','SER',
   'Valora la literatura boliviana como expresión artística de la identidad cultural plurinacional y participa en el recital con respeto y apreciación hacia las creaciones propias y ajenas.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Comunicación y Lenguajes','SABER',
   'Identifica y define los recursos estilísticos (metáfora, comparación, hipérbole, personificación, aliteración), diferencia los tipos de narrador y conoce los elementos formales del poema (verso, estrofa, rima consonante y asonante).',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Comunicación y Lenguajes','HACER',
   'Analiza el cuento boliviano identificando narrador, personajes, conflicto y 3 recursos estilísticos con cita, y crea un poema de tema boliviano (3 estrofas) que incluye obligatoriamente metáfora, comparación y personificación; lo lee en el recital.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'El taller literario boliviano',
    'Análisis de cuento boliviano con narrador y recursos estilísticos; creación de poema de tema boliviano con metáfora, comparación y personificación; recital en el aula.',
    'cultural', 6, 'basicos', 'bs_0_10', 3,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 2: Com. y Lenguajes · C2 · "Mi primer informe de investigación"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Primaria' AND area='Comunicación y Lenguajes' AND grado='6°'
      AND trimestre=1 AND titulo='El informe escolar: estructura, fuentes y referencias básicas';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Comunicación y Lenguajes','Práctica',
   'La maestra muestra dos textos que dicen lo mismo: (A) un párrafo copiado literalmente de internet sobre el lago Titicaca, y (B) el mismo contenido parafraseado por un estudiante, con las fuentes citadas. Leemos ambos. ¿Cuál está hecho con mayor honestidad intelectual? ¿Cuál demuestra que el estudiante realmente entendió? Conversamos sobre el plagio: ¿qué es? ¿por qué es un problema en la escuela y en la vida profesional? Luego analizamos la portada de un informe escolar real: ¿qué datos tiene? ¿qué secciones tiene el informe? (Práctica)',
   '40 min') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Comunicación y Lenguajes','Teoría',
   'Aprendemos la estructura del INFORME ESCOLAR. PORTADA: nombre del estudiante, título, nombre de la institución, materia, fecha. INTRODUCCIÓN: ¿sobre qué es? ¿por qué lo investigo? ¿qué quiero responder? DESARROLLO: los hallazgos organizados por subtemas con datos y evidencias. CONCLUSIONES: ¿qué aprendí? ¿pude responder mi pregunta inicial? REFERENCIAS: lista de fuentes en orden alfabético (para libros: Apellido, Nombre. Año. Título. Editorial; para web: Título. [Fecha de consulta]. URL). El PARAFRASEO: leer → cerrar el libro → escribir con mis palabras → comparar para no distorsionar el significado. La CITA TEXTUAL: copiar exactamente entre comillas con "según (Autor, Año)". (Teoría)',
   '35 min') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Comunicación y Lenguajes','Producción',
   'Producimos "Mi primer informe de investigación" sobre un tema de cualquiera de las materias del trimestre (el lago Titicaca, las fracciones en la vida real, el cambio climático en Bolivia, los derechos de la niñez). Proceso: (1) Elegir el tema y formular 3 preguntas que quiero responder; (2) Buscar información en al menos 2 fuentes distintas (libro de texto, enciclopedia escolar u otra fuente indicada por la maestra); (3) Tomar notas en el cuaderno de investigación (parafraseo + citas textuales marcadas con ""); (4) Redactar el informe completo con las 5 secciones; (5) Elaborar la lista de referencias. En parejas revisamos: ¿tiene todas las secciones? ¿hay parafraseo y citas? ¿las referencias están completas? (Producción)',
   '80 min') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Comunicación y Lenguajes','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre el informe escolar? ¿Qué diferencia hay entre copiar y parafrasear? ¿Por qué es importante citar las fuentes? ¿Qué fue lo más difícil de mi informe: encontrar información, organizar las ideas o escribir las referencias? ¿Para qué me servirá saber hacer informes cuando llegue a la secundaria y a la universidad? (Valoración)',
   '20 min') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Comunicación y Lenguajes','SER',
   'Reconoce el plagio como una práctica deshonesta y asume el compromiso de producir textos académicos propios, citando las fuentes con honestidad intelectual.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Comunicación y Lenguajes','SABER',
   'Conoce la estructura del informe escolar (portada, introducción, desarrollo, conclusiones, referencias), comprende la diferencia entre copia y parafraseo, y sabe cómo elaborar una referencia básica para libro y para sitio web.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Comunicación y Lenguajes','HACER',
   'Produce el informe escolar completo con las 5 secciones, usa al menos 2 fuentes con parafraseo y una cita textual marcada, y elabora la lista de referencias en formato básico.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Mi primer informe de investigación',
    'Informe escolar completo sobre tema elegido del trimestre: portada, introducción, desarrollo con parafraseo y citas, conclusiones y referencias en formato básico.',
    'investigativa', 6, 'basicos', 'bs_0_10', 3,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 3: Com. y Lenguajes · C3 · "Experto por un día"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Primaria' AND area='Comunicación y Lenguajes' AND grado='6°'
      AND trimestre=1 AND titulo='La exposición oral: organización, dicción y recursos visuales';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Comunicación y Lenguajes','Práctica',
   'Dos voluntarios exponen el mismo tema de 2 maneras contrarias: el primero lee en voz monótona sin levantar la vista, con el papel pegado a la nariz; el segundo usa un póster, establece contacto visual, varía el tono y hace una pregunta al inicio. El aula evalúa: ¿cuál fue más efectivo? ¿por qué? ¿qué hizo de diferente? Listamos en la pizarra lo que hace BUENA a una exposición oral. Luego cada estudiante intenta presentarse en 30 segundos con una "Mini-presentación espontánea": nombre, de dónde es y algo que le apasiona. Compartimos las sensaciones: ¿nervios, entusiasmo? (Práctica)',
   '40 min') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Comunicación y Lenguajes','Teoría',
   'Aprendemos los pilares de la exposición oral. ESTRUCTURA: Introducción con GANCHO (pregunta retórica, dato sorprendente, anécdota: "¿Sabían que Bolivia tiene más de 3.000 especies de mariposas?") → Desarrollo con 3-5 puntos organizados y conectores ("primero… además… sin embargo… finalmente…") → Conclusión con síntesis y reflexión o llamada a la acción. LA DICCIÓN: pronunciar con claridad, velocidad media (no demasiado rápido), volumen adecuado para el aula, pausas para enfatizar. LENGUAJE NO VERBAL: postura erguida, contacto visual rotando por el público (no fijar en un punto), gestos naturales. RECURSOS VISUALES: póster o papelógrafo (letra grande, dibujos, pocos puntos), ficha-guía de apoyo (no leer de ella, solo guiarse). MANEJO DE LA ANSIEDAD: respiración previa, practicar en voz alta, mirar a personas amigables al inicio. (Teoría)',
   '35 min') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Comunicación y Lenguajes','Producción',
   '"Experto por un día": cada estudiante elige el tema del que se siente más seguro de lo aprendido en el trimestre (célula, fracciones, la Colonia, el Estado Plurinacional, etc.) y prepara una exposición oral de 3-5 minutos. Proceso: (1) Organizar el contenido en la estructura (gancho + 3 puntos + conclusión); (2) Elaborar UNO de estos recursos visuales: póster en hoja grande o esquema en la pizarra; (3) Ensayo en voz alta (2 min en parejas, el compañero da feedback); (4) Exposición formal ante la clase; (5) Ronda de preguntas (1-2 del público). Los compañeros evalúan con rúbrica sencilla: estructura (3 pts), dicción (2 pts), recursos visuales (2 pts), contacto visual (2 pts), respuesta a preguntas (1 pt). (Producción)',
   '100 min') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Comunicación y Lenguajes','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre la exposición oral? ¿Qué fue lo más difícil: la estructura, el recurso visual o los nervios? ¿Qué feedback de mis compañeros voy a aplicar? ¿En qué situaciones de la vida real necesitaré exponer en público: en la secundaria, en el trabajo, en la comunidad? ¿Qué habilidad de comunicación oral quiero seguir desarrollando? (Valoración)',
   '20 min') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Comunicación y Lenguajes','SER',
   'Asume la exposición oral con responsabilidad y valentía, escucha activamente las presentaciones de los compañeros y ofrece retroalimentación respetuosa y constructiva.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Comunicación y Lenguajes','SABER',
   'Conoce la estructura de la exposición oral (gancho, desarrollo con conectores, conclusión), los elementos de la dicción (pronunciación, velocidad, volumen, pausas) y el lenguaje no verbal (postura, contacto visual, gestos).',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Comunicación y Lenguajes','HACER',
   'Prepara y expone oralmente un tema del trimestre (3-5 min) con estructura, gancho, recurso visual propio, contacto visual rotativo y responde preguntas del público; evalúa a sus compañeros con rúbrica.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Experto por un día',
    'Exposición oral formal (3-5 min) de un tema del trimestre con gancho, recurso visual y ronda de preguntas; evaluación con rúbrica entre pares.',
    'productiva', 8, 'basicos', 'bs_0_10', 3,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 4: Matemática · C1 · "Las cuatro del taller de fracciones"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Primaria' AND area='Matemática' AND grado='6°'
      AND trimestre=1 AND titulo='Operaciones con fracciones y decimales: las cuatro operaciones';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Matemática','Práctica',
   'Presentamos la situación: "La maestra compró 3/4 de kg de queso. Usó 1/3 de kg para la ensalada. ¿Cuánto queso le queda?" Cada grupo intenta resolverlo con un método distinto: dibujos de barras, convertir a decimales, operar con fracciones. Compartimos métodos y comparamos resultados. ¿Funcionan todos? ¿Cuál es más preciso? También: una receta pide 2/3 de taza de azúcar, pero queremos hacer el doble. ¿Cuánto azúcar necesitamos? ¿Y si queremos hacer la mitad? Exploramos la multiplicación y división de fracciones de forma intuitiva. (Práctica)',
   '40 min') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Matemática','Teoría',
   'Formalizamos las cuatro operaciones con fracciones. SUMA/RESTA con distinto denominador: hallar el MCM de los denominadores → convertir cada fracción → operar los numeradores. Ej: 1/3 + 1/4 → MCM(3,4)=12 → 4/12 + 3/12 = 7/12. MULTIPLICACIÓN: a/b × c/d = (a×c)/(b×d), simplificar antes si posible. Ej: 2/3 × 3/4 = 6/12 = 1/2. DIVISIÓN: multiplicar por el recíproco: a/b ÷ c/d = a/b × d/c. Ej: 2/3 ÷ 4/5 = 2/3 × 5/4 = 10/12 = 5/6. Con DECIMALES: suma/resta (alinear la coma), multiplicación (operar sin coma, contar decimales al final), división (mover coma). Conversión fracción↔decimal. Resolución de problemas mixtos. (Teoría)',
   '40 min') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Matemática','Producción',
   'Elaboramos en grupos el "Recetario matemático boliviano": cada grupo elige un plato típico (fricasé, salteña, sopa de maní, api con pastel) y escala la receta para distintas cantidades de personas usando las 4 operaciones con fracciones. Presente la receta original con fracciones, escala para el doble (multiplicación), para la mitad (división) y para 3/4 (combinación). Individualmente resolvemos en el cuaderno: 4 sumas/restas con distinto denominador, 4 multiplicaciones, 4 divisiones y 4 problemas con decimales. Verificamos con la fracción equivalente decimal. (Producción)',
   '80 min') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Matemática','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre las cuatro operaciones con fracciones y decimales? ¿Cuál operación con fracciones me resultó más difícil y cuál más fácil? ¿Para qué usan las fracciones y los decimales los cocineros, los médicos y los constructores en Bolivia? ¿Cuál es el truco que más me ayudó a no confundirme? (Valoración)',
   '20 min') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Matemática','SER',
   'Trabaja con precisión y comparte las estrategias de resolución con el grupo, reconociendo que los errores en el proceso de calcular son parte del aprendizaje matemático.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Matemática','SABER',
   'Comprende los algoritmos de suma/resta con MCM, multiplicación (numerador por numerador) y división (por el recíproco) de fracciones, y las reglas de operación con decimales (alinear coma en suma, contar decimales en multiplicación).',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Matemática','HACER',
   'Resuelve sumas, restas, multiplicaciones y divisiones con fracciones de distinto denominador y con decimales en contextos de recetas y economía boliviana, convirtiendo entre fracción y decimal para verificar.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Las cuatro del taller de fracciones',
    'Recetario matemático boliviano: escalar recetas típicas usando las 4 operaciones con fracciones; tabla de verificación fracción-decimal.',
    'productiva', 6, 'basicos', 'bs_0_10', 3,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 5: Matemática · C2 · "El economista del aula"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
  v_rec_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Primaria' AND area='Matemática' AND grado='6°'
      AND trimestre=1 AND titulo='El porcentaje y la proporcionalidad directa e inversa';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Matemática','Práctica',
   'Traemos al aula etiquetas de productos con descuentos: "30% de descuento", "IVA incluido 13%", "2 por el precio de 1 (50% de descuento)". Preguntamos: ¿cuánto pagas realmente? ¿cuánto ahorras? Cada grupo intenta calcular con el método que conoce. Comparamos resultados. ¿Alguien usó multiplicación? ¿Alguien dividió entre 100? Presentamos también este caso: "Si 2 obreros hacen un muro en 6 días, ¿cuántos días tardan 3 obreros?" vs. "Si 2 kg de quinua cuestan 30 Bs, ¿cuánto cuestan 5 kg?" ¿En qué se diferencian? (Práctica)',
   '40 min') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Matemática','Teoría',
   'Aprendemos el PORCENTAJE: a% = a/100 = a·0,01. CALCULAR EL % DE UN TOTAL: 30% de 120 = 120 × 30/100 = 36. CALCULAR QUÉ % ES UNA PARTE: (parte ÷ total) × 100. CALCULAR EL TOTAL desde el %: total = parte ÷ (a/100). DESCUENTO: precio final = precio original × (1 - a/100). IVA: precio con IVA = precio sin IVA × 1,13. PROPORCIONALIDAD DIRECTA: cuando A sube, B sube en la misma razón (precio-cantidad). REGLA DE TRES DIRECTA: A₁/B₁ = A₂/B₂ → B₂ = B₁ × A₂ ÷ A₁. TABLA DE PROPORCIONALIDAD: construirla y graficarla. PROPORCIONALIDAD INVERSA: cuando A sube, B baja (más obreros, menos días). REGLA DE TRES INVERSA: A₁ × B₁ = A₂ × B₂ → B₂ = A₁ × B₁ ÷ A₂. (Teoría)',
   '40 min') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Matemática','Producción',
   'Simulamos "El economista del aula": cada grupo recibe un "caso económico boliviano": (a) el mercado: calcular precios con IVA, descuentos y propina; (b) la chacra: cuánto producto si siembro más terreno (proporcional directa); (c) la construcción: cuántos días si cambio el número de trabajadores (proporcional inversa); (d) la cooperativa: calcular % de ganancia y distribución. Resuelven con tablas de proporcionalidad y regla de tres documentadas. Individualmente en el cuaderno: 5 cálculos de porcentaje, 4 reglas de tres directas y 3 inversas con su verificación. (Producción)',
   '80 min') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Matemática','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre el porcentaje y la proporcionalidad? ¿Cuándo es directa y cuándo es inversa? ¿Por qué es importante entender los porcentajes para comprar, vender y organizarse económicamente? ¿Qué truco uso para no confundir proporcionalidad directa e inversa? ¿Dónde veo el porcentaje en mi vida cotidiana esta semana? (Valoración)',
   '20 min') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Matemática','SER',
   'Valora el dominio del porcentaje y la proporcionalidad como herramientas de autonomía económica ciudadana y participa con honestidad en la simulación de situaciones de mercado.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Matemática','SABER',
   'Comprende el porcentaje como fracción de 100 y sus tres tipos de cálculo (% de total, % que representa una parte, total desde el %), distingue proporcionalidad directa e inversa y conoce la regla de tres para cada caso.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Matemática','HACER',
   'Calcula descuentos, IVA y porcentajes de ganancia/pérdida; resuelve reglas de tres directas e inversas en contextos de mercado, producción agrícola y construcción boliviana, con tabla de proporcionalidad documentada.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_recursos_didacticos (area, nivel, tipo, titulo, descripcion) VALUES
  ('Matemática','Primaria','material',
   'Etiquetas y carteles de precios con porcentajes',
   'Colección de etiquetas impresas de productos bolivianos con precios, descuentos y porcentajes de IVA para practicar cálculo de porcentaje en contexto real de mercado. Se pueden imprimir o recortar de folletos.')
  RETURNING id INTO v_rec_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'El economista del aula',
    'Casos económicos bolivianos (mercado, chacra, construcción, cooperativa) para aplicar porcentaje, regla de tres directa e inversa con tablas de proporcionalidad documentadas.',
    'productiva', 6, 'basicos', 'bs_0_10', 3,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[v_rec_id], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 6: Matemática · C3 · "Arquitectos del aula"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Primaria' AND area='Matemática' AND grado='6°'
      AND trimestre=1 AND titulo='Geometría plana: ángulos, polígonos, perímetro y área';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Matemática','Práctica',
   'Salimos al patio de la escuela. En grupos, medimos con cuerda y regla: el largo y el ancho del patio, el largo de la cancha, el ancho de la puerta, el lado de un loseta del piso. Anotamos las medidas. Al regresar, calculamos "a ojo": ¿cuántas losetas caben en el patio? ¿Cuánta pintura necesitamos para la pared del fondo? Dibujamos el aula en papel cuadriculado a escala simple (1 cuadrito = 1 metro). Identificamos qué figuras geométricas vemos en el aula: rectángulos, cuadrados, triángulos, trapecios. (Práctica)',
   '40 min') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Matemática','Teoría',
   'Aprendemos ÁNGULOS: clasificación por su amplitud (agudo <90°, recto =90°, obtuso entre 90°-180°, llano =180°, completo =360°). Ángulos complementarios (suman 90°) y suplementarios (suman 180°). Ángulos opuestos por el vértice son iguales. TRIÁNGULOS: por ángulos (acutángulo: 3 agudos; rectángulo: 1 recto; obtusángulo: 1 obtuso); por lados (equilátero: 3 iguales; isósceles: 2 iguales; escaleno: todos distintos). Suma de ángulos = 180°. CUADRILÁTEROS: cuadrado (4 lados iguales, 4 ángulos rectos), rectángulo (2 pares iguales, 4 ángulos rectos), paralelogramo (2 pares paralelos), trapecio (1 par paralelo), rombo (4 lados iguales). PERÍMETRO: suma de los lados. ÁREA: cuadrado = l²; rectángulo = b×h; triángulo = (b×h)÷2. FIGURAS COMPUESTAS: dividir en figuras conocidas, calcular cada área, sumar. (Teoría)',
   '40 min') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Matemática','Producción',
   'Somos "Arquitectos del aula": diseñamos el plano de una vivienda típica boliviana sencilla (2 habitaciones, sala, cocina, baño, patio) en papel cuadriculado, escala 1 cuadrito = 1 metro. Calculamos: perímetro total de la vivienda (para el cerco), área de cada habitación (para el piso), área del patio, área total de la vivienda. Identificamos y clasificamos todos los ángulos del plano. Individualmente resolvemos en el cuaderno: 6 cálculos de perímetro, 6 de área (incluyendo 2 figuras compuestas). Calculamos cuántas baldosas de 0,5 m × 0,5 m necesitamos para la sala de 4 m × 3 m. (Producción)',
   '80 min') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Matemática','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre la geometría? ¿Cuál fue el cálculo de área más difícil y cómo lo resolví? ¿En qué trabajos de la vida real se usan el perímetro y el área (arquitectura, agricultura, costura, pintura)? ¿Por qué es útil saber dividir una figura compuesta en partes más simples? ¿Qué figura geométrica encuentro más en la arquitectura de mi comunidad? (Valoración)',
   '20 min') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Matemática','SER',
   'Valora la geometría como herramienta práctica de los constructores, artesanos y agricultores de la comunidad, y trabaja con precisión y creatividad en el diseño del plano.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Matemática','SABER',
   'Clasifica ángulos y triángulos por sus propiedades, reconoce los cuadriláteros principales, conoce las fórmulas de perímetro y área de cuadrado, rectángulo y triángulo, y comprende el método de división de figuras compuestas.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Matemática','HACER',
   'Diseña el plano de una vivienda boliviana en papel cuadriculado calculando perímetro total, área de cada habitación y área de figuras compuestas; clasifica los ángulos del plano y resuelve el problema de las baldosas.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Arquitectos del aula',
    'Plano de vivienda boliviana en papel cuadriculado con cálculo de perímetros y áreas por habitación, figuras compuestas y problema de baldosas.',
    'productiva', 6, 'basicos', 'bs_0_10', 3,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 7: Ciencias Naturales · C1 · "La vida se reproduce"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
  v_rec_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Primaria' AND area='Ciencias Naturales' AND grado='6°'
      AND trimestre=1 AND titulo='Reproducción de los seres vivos: sexual, asexual y ciclos de vida';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Ciencias Naturales','Práctica',
   'Llevamos al aula (o mostramos imágenes) de 6 seres vivos reproduciéndose de formas distintas: una hoja de geranio en agua echando raíces (propagación vegetativa), un mango con su semilla, una imagen de huevos de tortuga en la arena, una imagen de una ballena amamantando a su cría, una imagen de una abeja polinizando, una imagen de hongos con esporas. Preguntamos de cada uno: ¿cómo se reproducen? ¿necesitan pareja? ¿ponen huevo o nace vivo? ¿cómo llega la semilla a otro lugar? Anotamos hipótesis grupales. (Práctica)',
   '40 min') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Ciencias Naturales','Teoría',
   'Aprendemos los dos grandes tipos de reproducción. ASEXUAL (un solo progenitor, sin gametos, la descendencia es clon): GEMACIÓN (la hidra o las levaduras forman una yema que se desprende), FRAGMENTACIÓN (la planaria o la estrella de mar se divide y cada parte regenera el organismo completo), ESPORULACIÓN (hongos, helechos: producen miles de esporas microscópicas), PROPAGACIÓN VEGETATIVA (plantas: esquejes de tallos, estolones del frutillero, tubérculos de papa, bulbos de cebolla). SEXUAL (dos progenitores, unión de gametos, descendencia con variación genética): EXTERNA (peces, anfibios: huevos y espermatozoides se unen en el agua), INTERNA (reptiles, aves, mamíferos: fertilización dentro de la hembra). Clasificación de animales: OVÍPAROS (desarrollo en huevo fuera: patos, cocodrilos), VIVÍPAROS (desarrollo dentro de la madre: llama, humano), OVOVIVÍPAROS (huevo dentro de la madre: algunas serpientes). En PLANTAS CON FLOR: polinización (insecto, viento) → fecundación → fruto y semilla → germinación. La PUBERTAD: proceso natural de maduración sexual con cambios físicos, emocionales y sociales; requiere cuidado, respeto e información. (Teoría)',
   '45 min') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Ciencias Naturales','Producción',
   'Realizamos el experimento "Una planta de tres formas": (a) plantamos un esqueje (reproducción asexual vegetativa); (b) plantamos una semilla (reproducción sexual); (c) observamos cómo la levadura produce CO₂ en agua azucarada (gemación y fermentación). Documentamos en el cuaderno científico: hipótesis, procedimiento, observación al día 1 y predicción para el día 7. Elaboramos en grupos el "Álbum de reproducción del reino animal y vegetal": 8 tarjetas con animales o plantas de Bolivia (llama, condor, suri, oca, quinua, palta, carpa del Titicaca, vicuña) indicando tipo de reproducción, ovíparo/vivíparo y ciclo de vida simplificado. (Producción)',
   '80 min') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Ciencias Naturales','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre la reproducción de los seres vivos? ¿Qué ventajas tiene la reproducción asexual y cuáles tiene la sexual? ¿Por qué la diversidad de formas de reproducción es importante para la vida en la Tierra? ¿Cómo cuido mi propio proceso de maduración física y emocional con respeto y responsabilidad? (Valoración)',
   '20 min') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Ciencias Naturales','SER',
   'Valora la diversidad de estrategias reproductivas como expresión de la biodiversidad, y aborda los cambios de la pubertad con respeto, información y responsabilidad hacia su propio cuerpo y el de los demás.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Ciencias Naturales','SABER',
   'Diferencia reproducción asexual (gemación, fragmentación, esporulación, propagación vegetativa) de sexual (interna/externa), clasifica animales en ovíparos, vivíparos y ovovivíparos, y describe el ciclo reproductivo de una planta con flor.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Ciencias Naturales','HACER',
   'Realiza el experimento de esqueje, semilla y levadura documentando en el cuaderno científico, y elabora el álbum de reproducción de seres vivos bolivianos con tipo de reproducción, clasificación y ciclo de vida.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_recursos_didacticos (area, nivel, tipo, titulo, descripcion) VALUES
  ('Ciencias Naturales','Primaria','material',
   'Kit de propagación vegetativa y germinación',
   'Esquejes de geranio o crotón, semillas de tomate o poroto, levadura de pan, agua tibia, azúcar, vasos transparentes, tierra, pequeñas macetas o bolsas plásticas. Materiales de bajo costo para observar tres tipos de reproducción en el aula.')
  RETURNING id INTO v_rec_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'La vida se reproduce',
    'Experimento de esqueje, semilla y levadura documentado; álbum de reproducción de 8 seres vivos bolivianos con tipo, clasificación y ciclo de vida.',
    'investigativa', 6, 'basicos', 'bs_10_30', 3,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[v_rec_id], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 8: Ciencias Naturales · C2 · "El laboratorio de los cambios"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Primaria' AND area='Ciencias Naturales' AND grado='6°'
      AND trimestre=1 AND titulo='Transformaciones de la materia: mezclas, soluciones y reacciones químicas';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Ciencias Naturales','Práctica',
   'Realizamos 5 observaciones rápidas: (1) Doblamos una hoja de papel: ¿es un cambio físico o químico? (2) Quemamos un papel pequeño (con mucha precaución, solo la maestra): ¿qué queda? ¿podemos revertirlo? (3) Mezclamos vinagre con bicarbonato de sodio en un vaso: ¿qué pasa? ¿hay gas? ¿la temperatura cambió? (4) Disolvemos sal en agua: ¿dónde fue la sal? ¿podemos recuperarla? (5) Partimos una manzana y la dejamos 10 min: ¿qué le pasa? ¿es reversible? Para cada observación registramos: ¿se forman nuevas sustancias? ¿es reversible o irreversible? (Práctica)',
   '40 min') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Ciencias Naturales','Teoría',
   'Formalizamos la diferencia clave: CAMBIO FÍSICO (no se crea ninguna sustancia nueva: se puede revertir; ejemplos: fundir, congelar, romper, disolver), CAMBIO QUÍMICO o REACCIÓN QUÍMICA (se forman nuevas sustancias con propiedades distintas a las originales; generalmente irreversible). INDICADORES de reacción: cambio de color, producción de gas (burbujeo), formación de precipitado (sólido en líquido), cambio de temperatura, nuevo olor, producción de luz. REACCIONES COTIDIANAS: COMBUSTIÓN (madera + O₂ → CO₂ + agua + calor), OXIDACIÓN (hierro + O₂ → óxido), FERMENTACIÓN (azúcar + levadura → alcohol + CO₂, base de la chicha y el pan), NEUTRALIZACIÓN (ácido + base → sal + agua). ÁCIDOS vs. BASES: indicador natural de remolacha (rojo = ácido, verde/azul = base). Mezclas: homogéneas (soluciones) vs. heterogéneas. Sustancias puras: ELEMENTOS (una sola clase de átomos: O, H, Au) y COMPUESTOS (dos o más elementos unidos: H₂O, NaCl, CO₂). (Teoría)',
   '40 min') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Ciencias Naturales','Producción',
   'Realizamos 4 experimentos documentados en "El cuaderno del laboratorio". Exp. 1: VINAGRE + BICARBONATO (neutralización con CO₂): observar burbujeo, medir si el gas infla un globo. Exp. 2: INDICADOR DE REMOLACHA: extraer el jugo con agua y probar con vinagre, bicarbonato y agua del grifo. Documentar colores y clasificar como ácido, base o neutro. Exp. 3: OXIDACIÓN DE LA MANZANA: media manzana al aire vs. media con jugo de limón. ¿Por qué el limón previene la oxidación? Exp. 4: FERMENTACIÓN: mezcla de azúcar + levadura + agua tibia en botella con globo en el cuello. Observar 15 min. Para cada experimento: hipótesis → procedimiento → observación → conclusión → tipo de cambio. (Producción)',
   '100 min') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Ciencias Naturales','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre los cambios físicos y químicos? ¿Cuál de los 4 experimentos me sorprendió más y por qué? ¿Qué reacciones químicas ocurren en mi cocina o en mi comunidad? ¿Cómo sé ahora que un cambio es químico y no solo físico? ¿Qué pregunta científica nueva me generó el laboratorio? (Valoración)',
   '20 min') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Ciencias Naturales','SER',
   'Trabaja con rigor y cuidado en el laboratorio, registra resultados con honestidad aunque difieran de su hipótesis, y reconoce las reacciones químicas de la vida cotidiana como parte de la ciencia que todos podemos entender.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Ciencias Naturales','SABER',
   'Diferencia cambio físico de cambio químico por sus indicadores, describe las reacciones de combustión, oxidación, fermentación y neutralización con ejemplos cotidianos, y distingue mezclas de sustancias puras (elementos y compuestos).',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Ciencias Naturales','HACER',
   'Realiza y documenta 4 experimentos (neutralización, indicador ácido-base, oxidación, fermentación) con hipótesis, procedimiento, observación, conclusión y clasificación del tipo de cambio en el cuaderno de laboratorio.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'El laboratorio de los cambios',
    'Cuatro experimentos documentados: vinagre+bicarbonato, indicador de remolacha, oxidación de manzana con limón, fermentación con levadura; cuaderno de laboratorio completo.',
    'investigativa', 8, 'basicos', 'bs_10_30', 3,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 9: Ciencias Naturales · C3 · "Bolivia en tiempos de cambio climático"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Primaria' AND area='Ciencias Naturales' AND grado='6°'
      AND trimestre=1 AND titulo='Bolivia y el cambio climático: evidencias, impactos y acción local';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Ciencias Naturales','Práctica',
   'Mostramos dos imágenes del nevado Chearoco (o Chacaltaya): una de 1990 con glaciar visible y otra actual con muy poco hielo. Preguntamos: ¿qué cambió? ¿qué puede haber causado esto? También mostramos imagen del lago Poopó en 2014 (lleno) y en 2016 (seco). ¿Qué consecuencias tiene para las comunidades que dependían del lago? Cada grupo responde: ¿han notado cambios en el clima de su comunidad en los últimos años? ¿Llueve más o menos que antes? ¿Hay sequías o inundaciones que antes no había? Compartimos y anotamos. (Práctica)',
   '40 min') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Ciencias Naturales','Teoría',
   'Aprendemos el CAMBIO CLIMÁTICO. EFECTO INVERNADERO NATURAL: la atmósfera retiene parte del calor solar como una manta, manteniendo la temperatura promedio en ~15°C (sin ella sería -18°C). EFECTO INVERNADERO POTENCIADO: la quema de combustibles fósiles y la deforestación aumentan los gases de efecto invernadero (GEI: CO₂, CH₄, N₂O, vapor de agua) → más calor retenido → temperatura global sube. CAUSAS: transporte, industria, ganadería, quemas, deforestación. EVIDENCIAS GLOBALES: aumento de temperatura +1,1°C desde 1880, deshielo de polos y glaciares, subida del nivel del mar, eventos extremos más frecuentes. IMPACTOS EN BOLIVIA: retroceso de glaciares del Illimani (menos agua potable para La Paz), desecación del lago Poopó (2015), sequías en el Chaco, inundaciones en los llanos, pérdida de cultivos de papa y quinua. RESPUESTAS: MITIGACIÓN (reducir emisiones: energías renovables, transporte limpio, reforestación), ADAPTACIÓN (ajustarse a los cambios: cultivos resistentes, siembra de agua). VIVIR BIEN (Suma Qamaña): filosofía indígena que propone armonía con la naturaleza en lugar de explotación. (Teoría)',
   '40 min') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Ciencias Naturales','Producción',
   'Elaboramos en grupos el "Plan de Acción Climática de nuestra escuela": (1) DIAGNÓSTICO: ¿qué fuentes de emisión hay en la escuela y la comunidad? (quemas, transporte, residuos). (2) PROPUESTAS DE MITIGACIÓN: al menos 3 acciones realizables (arbolado del patio, compostaje, reducir plástico de un solo uso, campaña de ahorro de agua). (3) PROPUESTAS DE ADAPTACIÓN: qué haría la comunidad si hay una sequía larga o una inundación. (4) VINCULACIÓN CON EL VIVIR BIEN: cómo se conecta la filosofía andina con la acción climática. Presentamos el Plan ante el aula y votamos cuál acción implementamos realmente esta semana. Individualmente: carta a una autoridad escolar o municipal solicitando una acción climática concreta. (Producción)',
   '80 min') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Ciencias Naturales','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre el cambio climático y su impacto en Bolivia? ¿Qué me generó más preocupación al conocer las evidencias? ¿Cuál acción de mi Plan de Acción Climática creo que tendría más impacto? ¿Cómo se relaciona el Vivir Bien con el cuidado del planeta? ¿Qué cambio concreto haré en mi vida cotidiana esta semana? (Valoración)',
   '20 min') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Ciencias Naturales','SER',
   'Asume compromisos de acción climática local con responsabilidad, conectando el cuidado del medio ambiente con la filosofía del Vivir Bien como postura ética ante la Madre Tierra.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Ciencias Naturales','SABER',
   'Explica el mecanismo del efecto invernadero potenciado, identifica las causas del cambio climático, describe las evidencias en Bolivia (glaciares, lago Poopó, sequías) y diferencia mitigación de adaptación.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Ciencias Naturales','HACER',
   'Elabora el Plan de Acción Climática de la escuela con diagnóstico, propuestas de mitigación y adaptación y vinculación con el Vivir Bien, y redacta una carta formal a una autoridad solicitando una acción climática concreta.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Bolivia en tiempos de cambio climático',
    'Plan de Acción Climática de la escuela (diagnóstico, mitigación, adaptación, Vivir Bien) y carta formal a autoridad local; votación de la acción a implementar.',
    'productiva', 6, 'basicos', 'bs_0_10', 3,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 10: Ciencias Sociales · C1 · "Bolivia, corazón de Sudamérica"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Primaria' AND area='Ciencias Sociales' AND grado='6°'
      AND trimestre=1 AND titulo='Bolivia en América del Sur: fronteras, vecinos e integración regional';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Ciencias Sociales','Práctica',
   'Extendemos el mapa de América del Sur. Cada grupo recibe una misión: ubicar a Bolivia y sus 6 países vecinos con sus capitales. Marcamos con hilo las fronteras. Luego preguntamos: ¿cuál es el único país de Sudamérica sin litoral marítimo junto con Paraguay? ¿Por qué Bolivia no tiene costa hoy? ¿Qué significa para Bolivia no tener mar? Conversamos sobre los efectos: importaciones y exportaciones más caras, sin marina de guerra, sin puertos propios. ¿Alguien tiene familiares en los países vecinos? ¿Qué idiomas se hablan cerca de las fronteras? (Práctica)',
   '40 min') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Ciencias Sociales','Teoría',
   'Aprendemos la posición geopolítica de Bolivia. FRONTERAS: Perú (NO, 1.075 km), Chile (SO, 861 km), Argentina (S, 832 km), Paraguay (SE, 750 km), Brasil (E y N, 3.423 km), sin costa marítima. DEMANDA MARÍTIMA: la Guerra del Pacífico (1879-1884) entre Chile, Perú y Bolivia terminó con Bolivia sin salida al mar. Bolivia ha mantenido la demanda por décadas; en 2018 la CIJ (Corte Internacional de Justicia) falló que Chile no tiene obligación de negociar, pero la aspiración sigue vigente. DÍA DEL MAR: 23 de marzo (aniversario de la Batalla del Topáter, 1879). INTEGRACIÓN REGIONAL: CELAC (todos los países de AL y el Caribe), UNASUR (Sudamérica), CAN (Bolivia, Colombia, Ecuador, Perú: libre comercio andino), MERCOSUR (Bolivia es Estado asociado: acceso al gran mercado del sur), ALBA (Venezuela, Cuba, Bolivia: cooperación política). Ventajas: libre circulación de mercancías, cooperación en salud y educación, viajes sin visa dentro de algunos bloques. FRONTERAS VIVAS: comunidades aymaras y guaraníes en Bolivia, Perú y Chile que comparten cultura. (Teoría)',
   '40 min') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Ciencias Sociales','Producción',
   'Elaboramos en grupos el "Mapa de relaciones de Bolivia": en el mapa de Sudamérica marcamos: (a) los 6 países vecinos con su capital y bandera pequeña; (b) los bloques de integración con colores distintos (CAN, MERCOSUR, ALBA); (c) el litoral perdido con una franja punteada; (d) las rutas de exportación del gas, la quinua y el litio hacia los países vecinos. Individualmente: completamos una tabla de los 6 países vecinos con capital, idioma oficial, organismo de integración compartido y 1 dato curioso. Escribimos 3 argumentos por los que Bolivia debe integrarse con sus vecinos. (Producción)',
   '60 min') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Ciencias Sociales','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre la posición de Bolivia en América del Sur? ¿Por qué Bolivia es el "corazón de Sudamérica"? ¿Qué siento cuando pienso en la demanda marítima? ¿Cuál organismo de integración me parece más útil para Bolivia y por qué? ¿Qué responsabilidad tengo yo como ciudadano/a boliviano/a frente a la integración latinoamericana? (Valoración)',
   '20 min') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Ciencias Sociales','SER',
   'Valora la integración latinoamericana como proyecto colectivo de bienestar y reconoce la demanda marítima como una justa reivindicación histórica del pueblo boliviano.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Ciencias Sociales','SABER',
   'Identifica los 6 países limítrofes de Bolivia con sus capitales, describe el origen de la demanda marítima y el Día del Mar, y diferencia los organismos de integración regional (CELAC, CAN, MERCOSUR, ALBA) por sus miembros y objetivos.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Ciencias Sociales','HACER',
   'Elabora el mapa de relaciones de Bolivia con países vecinos, banderas, bloques de integración, litoral perdido y rutas de exportación; completa la tabla de los 6 vecinos y argumenta la importancia de la integración regional.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Bolivia, corazón de Sudamérica',
    'Mapa de relaciones de Bolivia: 6 países vecinos con banderas, bloques de integración, litoral perdido y rutas de exportación; tabla comparativa de vecinos.',
    'investigativa', 4, 'basicos', 'bs_0_10', 3,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 11: Ciencias Sociales · C2 · "Mis derechos, nuestra responsabilidad"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Primaria' AND area='Ciencias Sociales' AND grado='6°'
      AND trimestre=1 AND titulo='Los Derechos Humanos y los derechos de la niñez';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Ciencias Sociales','Práctica',
   'Presentamos 8 tarjetas con situaciones de la vida real boliviana: (a) "Una niña de 10 años trabaja todo el día en el mercado y no va a la escuela"; (b) "Un estudiante no puede ir al médico porque su familia no tiene dinero"; (c) "Un maestro insulta a un estudiante frente a toda la clase"; (d) "Una niña indígena no puede hablar su idioma en la escuela"; (e) "Una familia en una comunidad rural no tiene agua potable"; (f) "Un niño de 13 años trabaja en una mina". Los grupos analizan: ¿qué derecho se está violando en cada caso? ¿quién es responsable de proteger ese derecho? (Práctica)',
   '40 min') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Ciencias Sociales','Teoría',
   'Aprendemos los DERECHOS HUMANOS. Historia: Declaración Universal de Derechos Humanos (ONU, 10 dic. 1948) tras las atrocidades de la 2ª Guerra Mundial. Características: UNIVERSALES (para todas las personas), INALIENABLES (no se pueden renunciar ni quitar), INDIVISIBLES (todos son igual de importantes). GENERACIONES: 1ª (civiles y políticos: vida, libertad, igualdad, expresión, no tortura), 2ª (económicos, sociales y culturales: salud, educación, trabajo, vivienda), 3ª (colectivos: medio ambiente sano, paz, desarrollo, identidad de pueblos). CONVENCIÓN SOBRE LOS DERECHOS DEL NIÑO (CDN, 1989): Bolivia la firmó. DERECHOS CLAVE de la niñez: a la vida y la identidad (registro), a la educación, a la salud y la alimentación, a la familia, a no ser discriminado, al juego y el descanso, a la participación (ser escuchado), a la protección contra el trabajo infantil, la violencia y el abuso. En la CPE 2009: Arts. 58-61. Instituciones de protección: SEDEGES (Servicio Departamental de Gestión Social), Defensorías de la Niñez y Adolescencia (municipio), Fiscalía, UNICEF. (Teoría)',
   '40 min') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Ciencias Sociales','Producción',
   'Elaboramos el "Mural de los derechos del aula": en un papelógrafo grande cada estudiante dibuja y escribe UN derecho que le parece más importante, con: nombre del derecho, dibujo, situación en Bolivia donde se viola, situación donde se respeta, y quién tiene la responsabilidad de garantizarlo (familia, Estado, escuela, comunidad, yo mismo). Compilamos el mural en el aula. Individualmente: escribimos "Mi carta de derechos personal": 5 derechos que me corresponden y 5 deberes que asumo a cambio, vinculando derecho con deber. (Producción)',
   '60 min') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Ciencias Sociales','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre los Derechos Humanos y los derechos de la niñez? ¿Cuál de los derechos analizados me pareció más urgente de garantizar en Bolivia? ¿Qué debo hacer si veo que se viola un derecho de un niño en mi comunidad? ¿Cuál es el derecho que más cuido en mi vida diaria y cuál el que más olvido? (Valoración)',
   '20 min') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Ciencias Sociales','SER',
   'Reconoce la dignidad universal de cada persona como base de los Derechos Humanos y asume compromisos concretos de respetar los derechos propios y ajenos en la convivencia escolar y comunitaria.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Ciencias Sociales','SABER',
   'Conoce el origen y las características de los Derechos Humanos (universales, inalienables, indivisibles), las tres generaciones de derechos, los derechos clave de la CDN y los mecanismos de protección de la niñez en Bolivia (SEDEGES, Defensoría).',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Ciencias Sociales','HACER',
   'Identifica violaciones a los derechos en situaciones concretas bolivianas, contribuye al mural de derechos del aula con su derecho ilustrado, y elabora su carta personal de derechos y deberes vinculando cada derecho con un deber correspondiente.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Mis derechos, nuestra responsabilidad',
    'Mural de derechos del aula (un derecho por estudiante con violación, respeto y responsables) y carta personal de 5 derechos + 5 deberes correspondientes.',
    'productiva', 4, 'basicos', 'bs_0_10', 3,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 12: Ciencias Sociales · C3 · "Yo soy ciudadano/a"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Primaria' AND area='Ciencias Sociales' AND grado='6°'
      AND trimestre=1 AND titulo='Ciudadanía y participación democrática en Bolivia';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Ciencias Sociales','Práctica',
   'Realizamos una elección de directiva de curso siguiendo el proceso democrático completo: (1) Convocatoria: anunciamos que habrá elecciones (2 min); (2) Inscripción de candidatos: quienes quieran postulan y presentan su propuesta en 1 min; (3) Campaña: cada candidato/a tiene 2 min para convencer; (4) Votación: voto secreto en papeletas dobladas; (5) Conteo público y transparente; (6) Posesión del elegido/a. Al final reflexionamos: ¿fue justo el proceso? ¿todos participaron? ¿se respetó el voto secreto? ¿cómo se sintió quien perdió? ¿y quien ganó? (Práctica)',
   '50 min') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Ciencias Sociales','Teoría',
   'Aprendemos los tipos de democracia en la CPE boliviana. DEMOCRACIA REPRESENTATIVA: los ciudadanos eligen a sus representantes (presidente, vicepresidente, senadores, diputados, alcaldes, concejales) mediante voto. En Bolivia el voto es universal (todos los mayores de 18), secreto, directo y obligatorio. EL TSE (Tribunal Supremo Electoral): organiza y certifica las elecciones. DEMOCRACIA DIRECTA Y PARTICIPATIVA: los ciudadanos deciden directamente sobre asuntos importantes: REFERÉNDUM (votan sí o no sobre una ley o propuesta), INICIATIVA LEGISLATIVA CIUDADANA (los ciudadanos proponen una ley), REVOCATORIA DE MANDATO (destituir a un funcionario por voto), CABILDO y ASAMBLEA (reuniones ciudadanas de decisión directa). DEMOCRACIA COMUNITARIA: pueblos indígenas eligen autoridades según sus usos y costumbres (turno, consenso, deliberación colectiva). CIUDADANÍA: DERECHOS (votar, expresarse, asociarse, petición, acceso a la justicia) y DEBERES (respetar las leyes, tributar, cuidar el bien común, votar, participar). La democracia en la escuela: directiva, asamblea estudiantil, acuerdos de convivencia. (Teoría)',
   '35 min') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Ciencias Sociales','Producción',
   'Simulamos "La Asamblea Boliviana en miniatura": el aula se convierte en la Asamblea Legislativa Plurinacional. Hay un problema real de la escuela o comunidad que debe resolverse por votación (por ejemplo: ¿armar un huerto escolar, pintar el mural del patio, organizar una feria cultural?). Proceso: (1) Presentación del problema por la maestra; (2) Debate: grupos de 4 presentan su propuesta (3 min c/u); (3) Votación secreta sobre cuál propuesta ejecutar; (4) Redacción del "Proyecto de Resolución del aula" con los acuerdos. Individualmente: completamos el "Pasaporte del ciudadano boliviano": mis derechos políticos, mis deberes, cómo participo ahora (en la escuela) y cómo participaré a los 18 años. (Producción)',
   '80 min') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Ciencias Sociales','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre la democracia y la ciudadanía? ¿Cuál tipo de democracia (representativa, directa o comunitaria) me pareció más adecuado para la Bolivia de hoy? ¿Cómo me sentí siendo parte de una decisión colectiva? ¿Qué responsabilidad tengo como ciudadano/a aunque todavía no tenga 18 años? ¿Qué haré diferente en la escuela para ejercer mejor mi ciudadanía? (Valoración)',
   '20 min') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Ciencias Sociales','SER',
   'Asume la ciudadanía como responsabilidad activa desde la niñez, respeta el proceso democrático (voto secreto, resultado, minorías) y participa con compromiso en la toma de decisiones colectivas del aula.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Ciencias Sociales','SABER',
   'Diferencia los tres tipos de democracia de la CPE boliviana (representativa, directa y participativa, comunitaria), conoce las características del sufragio boliviano y los mecanismos de participación directa (referéndum, cabildo, iniciativa legislativa).',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Ciencias Sociales','HACER',
   'Participa en la elección democrática del curso y en la Asamblea Boliviana en miniatura siguiendo el proceso formal, elabora el Proyecto de Resolución del aula y completa el Pasaporte del Ciudadano con derechos, deberes y compromisos de participación.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Yo soy ciudadano/a',
    'Elección democrática del curso + Asamblea Boliviana en miniatura con debate y votación sobre problema real; Pasaporte del Ciudadano individual con derechos y compromisos.',
    'productiva', 6, 'basicos', 'bs_0_10', 3,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ════════════════════════════════════════════════════════════════════
-- FIN ITERACIÓN 2f — Primaria · 6° Grado · Trimestre 1
-- Resumen:
--   8  objetivos de aprendizaje (2 variantes × 4 áreas)
--  12  contenidos (3 × 4 áreas)
--  12  secuencias didácticas completas
--  48  momentos formativos (4 por secuencia)
--  ~36 criterios de evaluación SER/SABER/HACER
--   3  recursos didácticos específicos
-- ════════════════════════════════════════════════════════════════════
