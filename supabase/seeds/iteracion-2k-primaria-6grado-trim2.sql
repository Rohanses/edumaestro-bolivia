-- ════════════════════════════════════════════════════════════════════
-- ITERACIÓN 2k — Primaria · 6° Grado · Trimestre 2 · PDC N° 1
-- 4 áreas core: Comunicación y Lenguajes · Matemática ·
--               Ciencias Naturales · Ciencias Sociales
-- Progresión desde 6° T1 (cierre de primaria, mirada al mundo):
--   gramática/medios/lenguas de Bolivia · geometría 3D, estadística y
--   números enteros · cuerpo y defensas, fuerzas y máquinas, biodiversidad ·
--   geografía mundial, diversidad cultural y ciudadanía global
-- 8 objetivos · 12 contenidos · 12 secuencias · 48 momentos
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
('Primaria','Comunicación y Lenguajes','6°',2,1,
 'Reflexiona sobre la lengua analizando la oración y sus clases de palabras, lee críticamente los mensajes de los medios de comunicación y valora la diversidad lingüística de Bolivia, para fortalecer la comunicación consciente, el pensamiento crítico y la identidad plurilingüe.',
 1, ARRAY['Educación intracultural, intercultural y plurilingüe'],
 'Variante A: énfasis en reflexión gramatical, lectura crítica de medios y plurilingüismo. Verbo: Reflexiona y valora.'),
('Primaria','Comunicación y Lenguajes','6°',2,1,
 'Analiza la estructura de la oración, interpreta de manera crítica la información y la publicidad de los medios, e investiga las lenguas y variedades del Estado Plurinacional, asumiendo una actitud crítica ante la información y de respeto hacia la diversidad lingüística y cultural.',
 2, ARRAY['Educación intracultural, intercultural y plurilingüe','Educación comunitaria'],
 'Variante B: énfasis en análisis lingüístico y consumo crítico de medios. Verbo: Analiza e interpreta.'),

-- MATEMÁTICA
('Primaria','Matemática','6°',2,1,
 'Reconoce los cuerpos geométricos y calcula volúmenes, organiza e interpreta datos estadísticos y probabilidades, y opera con números enteros iniciándose en el álgebra, aplicándolos a situaciones de la vida productiva y social, para fortalecer el razonamiento matemático y la preparación a la secundaria.',
 1, ARRAY['Educación productiva territorial'],
 'Variante A: énfasis en geometría del espacio, estadística y números enteros. Verbo: Reconoce y opera.'),
('Primaria','Matemática','6°',2,1,
 'Aplica el cálculo de volúmenes de cuerpos geométricos, la representación e interpretación de datos y la probabilidad, y las operaciones con números enteros y expresiones algebraicas sencillas en la resolución de problemas, desarrollando el pensamiento lógico y la autonomía matemática.',
 2, ARRAY['Educación productiva territorial','Educación comunitaria'],
 'Variante B: énfasis en aplicación, análisis de datos e iniciación algebraica. Verbo: Aplica y resuelve.'),

-- CIENCIAS NATURALES
('Primaria','Ciencias Naturales','6°',2,1,
 'Comprende los sistemas de coordinación y defensa del cuerpo humano y el cuidado de la salud integral, explica las fuerzas, el movimiento y las máquinas simples, y valora la biodiversidad y las áreas protegidas de Bolivia, para promover la salud, la ciencia y la conservación de la Madre Tierra.',
 1, ARRAY['Educación en convivencia con la Madre Tierra','Educación productiva territorial'],
 'Variante A: énfasis en salud integral, física de fuerzas y conservación. Verbo: Comprende y valora.'),
('Primaria','Ciencias Naturales','6°',2,1,
 'Investiga el funcionamiento del cuerpo y su defensa, experimenta con las fuerzas y las máquinas simples, y analiza la biodiversidad y la conservación de las áreas protegidas de Bolivia, relacionando la ciencia con la salud, la tecnología y el cuidado del ambiente.',
 2, ARRAY['Educación en convivencia con la Madre Tierra','Educación productiva territorial'],
 'Variante B: énfasis experimental y en conservación de la biodiversidad. Verbo: Investiga y analiza.'),

-- CIENCIAS SOCIALES
('Primaria','Ciencias Sociales','6°',2,1,
 'Reconoce los continentes, océanos y la diversidad cultural del mundo, y comprende los grandes problemas globales y el papel de los organismos internacionales, para asumir una ciudadanía global solidaria, respetuosa de la diversidad y comprometida con la paz y el cuidado del planeta.',
 1, ARRAY['Educación intracultural, intercultural y plurilingüe','Educación para la convivencia con valores sociocomunitarios'],
 'Variante A: énfasis en geografía mundial, diversidad cultural y ciudadanía global. Verbo: Reconoce y comprende.'),
('Primaria','Ciencias Sociales','6°',2,1,
 'Investiga la geografía y las culturas del mundo, y analiza los problemas globales y la acción de los organismos internacionales, vinculando lo local con lo global para construir una identidad abierta, crítica y solidaria con la humanidad y el planeta.',
 2, ARRAY['Educación intracultural, intercultural y plurilingüe','Educación comunitaria'],
 'Variante B: énfasis en investigación global y pensamiento crítico planetario. Verbo: Investiga y analiza.');

-- ──────────────────────────────────────────────────────────────────
-- 2. CONTENIDOS (3 por área = 12 filas)
-- ──────────────────────────────────────────────────────────────────

INSERT INTO public.cat_contenidos
  (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
VALUES

-- COMUNICACIÓN Y LENGUAJES
('Primaria','Comunicación y Lenguajes','6°',2,
 'Gramática: la oración y la oración compuesta',
 'Repaso de las clases de palabras (sustantivo, adjetivo, verbo, adverbio, artículo, pronombre, preposición, conjunción). La oración simple: sujeto y predicado con sus núcleos; complementos básicos (directo e indirecto, nociones). La oración compuesta por coordinación: copulativas (y), adversativas (pero), disyuntivas (o). Los conectores y nexos. La concordancia y el orden de las palabras. La gramática como herramienta para escribir con claridad y precisión.',
 1, 4, 'Educación comunitaria', ''),
('Primaria','Comunicación y Lenguajes','6°',2,
 'La comunicación, los medios y el pensamiento crítico',
 'Los medios de comunicación: prensa, radio, televisión e internet/redes sociales. El propósito de los mensajes: informar, entretener, persuadir. La publicidad y sus estrategias (eslogan, imagen, emoción). La información veraz frente a las noticias falsas (fake news): cómo verificar una fuente. El uso responsable de internet y las redes sociales. La diferencia entre hecho y opinión en los medios. Lectura e interpretación crítica de mensajes.',
 3, 4, 'Educación comunitaria', ''),
('Primaria','Comunicación y Lenguajes','6°',2,
 'Las lenguas de Bolivia y la diversidad lingüística',
 'Bolivia plurilingüe: el castellano y los 36 idiomas oficiales de las naciones y pueblos indígena originario campesinos (CPE 2009, Art. 5). Las lenguas más habladas: quechua, aymara y guaraní. Préstamos lingüísticos entre el castellano y las lenguas originarias (palabras como cancha, poncho, chuño). Las variedades del castellano boliviano. El valor de hablar más de una lengua. El respeto y la revitalización de las lenguas originarias como patrimonio cultural.',
 5, 4, 'Educación intracultural, intercultural y plurilingüe', ''),

-- MATEMÁTICA
('Primaria','Matemática','6°',2,
 'Geometría del espacio: cuerpos geométricos y volumen',
 'Cuerpos geométricos: poliedros (prismas y pirámides) y cuerpos redondos (cilindro, cono, esfera). Elementos: caras, aristas y vértices. Desarrollo plano de un cuerpo (la plantilla para armarlo). El volumen como espacio que ocupa un cuerpo. Unidades de volumen (cm³, m³) y su relación con la capacidad (1 l = 1.000 cm³). Volumen del cubo (arista³) y del prisma o caja (largo × ancho × alto). Resolución de problemas de volumen en envases, cajas y construcciones.',
 1, 4, 'Educación productiva territorial', ''),
('Primaria','Matemática','6°',2,
 'Estadística y probabilidad',
 'La estadística: recolección y organización de datos. La encuesta y la muestra. Tablas de frecuencia. Gráficos estadísticos: de barras, de líneas y circular (de sectores). Interpretación y construcción de gráficos. Medidas: la media o promedio, la moda y el valor máximo y mínimo. Introducción a la PROBABILIDAD: sucesos seguro, posible e imposible; más probable y menos probable. Experimentos sencillos (dado, moneda). Uso de datos para tomar decisiones en la vida de la comunidad.',
 3, 4, 'Educación productiva territorial', ''),
('Primaria','Matemática','6°',2,
 'Números enteros e iniciación al álgebra',
 'Los números enteros: positivos y negativos. La recta numérica. Situaciones cotidianas: temperaturas bajo cero, altitudes y profundidades, deudas y ganancias, pisos sobre y bajo el suelo. Comparación y orden de enteros. Suma y resta sencilla de enteros. Las potencias y la raíz cuadrada exacta (introducción). Patrones numéricos y la incógnita: las ecuaciones simples (x + 3 = 8). El lenguaje algebraico básico como preparación para la secundaria.',
 5, 4, 'Educación productiva', ''),

-- CIENCIAS NATURALES
('Primaria','Ciencias Naturales','6°',2,
 'El cuerpo humano: coordinación, defensa y salud integral',
 'Los sistemas de coordinación: el sistema NERVIOSO (repaso) y el sistema ENDOCRINO (las hormonas regulan el cuerpo: crecimiento, ánimo). El sistema EXCRETOR: los riñones y la eliminación de desechos. El sistema INMUNOLÓGICO: las defensas del cuerpo contra microbios; la importancia de las vacunas. La salud integral: alimentación equilibrada, higiene, actividad física, descanso y salud emocional. Prevención de enfermedades comunes. Nociones de primeros auxilios básicos.',
 1, 4, 'Educación inclusiva', ''),
('Primaria','Ciencias Naturales','6°',2,
 'Fuerzas, movimiento y máquinas simples',
 'La fuerza: empujar, jalar, su efecto sobre los objetos (movimiento, deformación). La gravedad. El movimiento: rápido y lento, trayectoria. La fricción o rozamiento. Las MÁQUINAS SIMPLES que facilitan el trabajo: la palanca, la polea, el plano inclinado, la rueda y el tornillo. Cómo las máquinas simples multiplican o cambian la dirección de la fuerza. Máquinas simples en la vida cotidiana y en el trabajo de la comunidad. La tecnología al servicio de las personas.',
 3, 4, 'Educación productiva territorial', ''),
('Primaria','Ciencias Naturales','6°',2,
 'Biodiversidad y áreas protegidas de Bolivia',
 'La BIODIVERSIDAD: Bolivia entre los países más megadiversos del mundo. Diversidad de ecosistemas, especies y genes. Especies endémicas y emblemáticas (cóndor, jucumari, vicuña, bufeo, paraba). Especies en peligro de extinción y sus causas (caza, tráfico, pérdida de hábitat). Las ÁREAS PROTEGIDAS de Bolivia: parques nacionales (Madidi, Noel Kempff Mercado, Sajama, Amboró). La conservación: por qué y cómo proteger la biodiversidad. El rol de las comunidades en el cuidado de la naturaleza.',
 5, 4, 'Educación en convivencia con la Madre Tierra', ''),

-- CIENCIAS SOCIALES
('Primaria','Ciencias Sociales','6°',2,
 'Los continentes y océanos: geografía del mundo',
 'El planeta Tierra: los continentes (América, Europa, África, Asia, Oceanía y la Antártida) y los océanos (Pacífico, Atlántico, Índico, Ártico y Antártico). Líneas imaginarias: ecuador, meridianos y paralelos; los hemisferios. Los husos horarios. Características generales de cada continente: relieve, clima y población. La ubicación de Bolivia y América del Sur en el mundo. El uso del mapamundi, el globo terráqueo y las coordenadas geográficas básicas.',
 1, 4, 'Educación productiva territorial', ''),
('Primaria','Ciencias Sociales','6°',2,
 'La diversidad cultural del mundo y el patrimonio de la humanidad',
 'La diversidad de culturas, pueblos y religiones del mundo. Las lenguas y tradiciones de distintos continentes. El respeto y la convivencia entre culturas (interculturalidad a escala global). El PATRIMONIO DE LA HUMANIDAD (UNESCO): patrimonio cultural y natural. Sitios de Bolivia reconocidos por la UNESCO (Tiwanaku, ciudad de Potosí, misiones jesuíticas de Chiquitos, Carnaval de Oruro, Sucre). La importancia de conocer y respetar otras culturas sin perder la propia identidad.',
 3, 4, 'Educación intracultural, intercultural y plurilingüe', ''),
('Primaria','Ciencias Sociales','6°',2,
 'Ciudadanía global: problemas mundiales y organismos internacionales',
 'Los grandes problemas globales: la pobreza y la desigualdad, el hambre, las guerras y conflictos, las migraciones, la contaminación y el cambio climático. La interdependencia entre los países. Los ORGANISMOS INTERNACIONALES: la ONU (Organización de las Naciones Unidas) y sus agencias (UNICEF por la niñez, UNESCO por la educación y cultura, OMS por la salud). Los Objetivos de Desarrollo Sostenible (ODS, Agenda 2030). La ciudadanía global: pensar globalmente y actuar localmente por la paz, la justicia y el planeta.',
 5, 4, 'Educación para la convivencia con valores sociocomunitarios', '');

-- ══════════════════════════════════════════════════════════════════
-- 3. SECUENCIAS DIDÁCTICAS (12 — una por contenido)
-- ══════════════════════════════════════════════════════════════════

-- ────────────────────────────────────────────────────────
-- SEQ 1: Com. y Lenguajes · C1 · "El taller de la oración compuesta"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Primaria' AND area='Comunicación y Lenguajes' AND grado='6°'
      AND trimestre=2 AND titulo='Gramática: la oración y la oración compuesta';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Comunicación y Lenguajes','Práctica',
   'La maestra escribe en la pizarra oraciones simples y otras unidas por nexos ("Llovió. Salió el sol." / "Llovió y salió el sol." / "Estudié, pero no aprobé."). Los estudiantes notan la diferencia y proponen cómo unir dos ideas en una sola oración. Conversamos: ¿Qué palabras nos sirven para enlazar ideas? Recogemos sus ideas sobre los nexos. (Práctica)',
   '40 min') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Comunicación y Lenguajes','Teoría',
   'Repasamos las CLASES DE PALABRAS (sustantivo, adjetivo, verbo, adverbio, artículo, pronombre, preposición, conjunción) y la ORACIÓN SIMPLE con sujeto y predicado y sus núcleos. Aprendemos la ORACIÓN COMPUESTA por coordinación: COPULATIVA (une con "y"), ADVERSATIVA (contrapone con "pero") y DISYUNTIVA (da opción con "o"). Reconocemos los NEXOS o conectores y cómo cambian el sentido de lo que decimos. Practicamos uniendo oraciones simples en compuestas. (Teoría)',
   '30 min') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Comunicación y Lenguajes','Producción',
   'En el "Taller de la oración compuesta", cada grupo recibe pares de oraciones simples y las une con distintos nexos, observando cómo cambia el significado. Luego cada estudiante escribe un párrafo propio de al menos 5 oraciones, usando al menos dos oraciones compuestas (copulativa, adversativa o disyuntiva), subraya los nexos e identifica sujeto y predicado en dos de ellas. Intercambian para revisión entre pares. (Producción)',
   '60 min') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Comunicación y Lenguajes','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre la oración compuesta y los nexos? ¿Cómo lo aprendí? ¿Cómo me ayuda a escribir mejor unir ideas con conectores? ¿Qué nexo uso más y cuál quiero usar más seguido? Valoramos la gramática como una herramienta para expresar ideas con claridad y precisión. (Valoración)',
   '20 min') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Comunicación y Lenguajes','SER',
   'Valora la reflexión sobre la lengua como medio para comunicarse con claridad y muestra cuidado al escribir y revisar sus textos.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Comunicación y Lenguajes','SABER',
   'Reconoce las clases de palabras, la oración simple con sus núcleos y la oración compuesta por coordinación y sus nexos.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Comunicación y Lenguajes','HACER',
   'Construye oraciones compuestas con distintos nexos y produce un texto aplicando la coordinación y el análisis de la oración.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'El taller de la oración compuesta',
    'Unión de oraciones simples en compuestas con distintos nexos y producción de un texto con análisis de la oración.',
    'investigativa', 4, 'basicos', 'bs_0_10', 6,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 2: Com. y Lenguajes · C2 · "Lectores críticos de los medios"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Primaria' AND area='Comunicación y Lenguajes' AND grado='6°'
      AND trimestre=2 AND titulo='La comunicación, los medios y el pensamiento crítico';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Comunicación y Lenguajes','Práctica',
   'La maestra muestra distintos mensajes: una noticia, un anuncio publicitario y un mensaje de redes sociales. Los estudiantes responden: ¿Cuál informa? ¿Cuál quiere venderme algo? ¿Cuál busca emocionarme? Conversamos sobre cuántos mensajes recibimos cada día y si todos dicen la verdad. Despertamos la mirada crítica. (Práctica)',
   '40 min') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Comunicación y Lenguajes','Teoría',
   'Aprendemos sobre los MEDIOS DE COMUNICACIÓN (prensa, radio, TV, internet y redes) y los propósitos de los mensajes: INFORMAR, ENTRETENER y PERSUADIR. Analizamos la PUBLICIDAD y sus estrategias (eslogan, imágenes atractivas, apelar a emociones). Aprendemos a distinguir la información VERAZ de las NOTICIAS FALSAS (fake news) y cómo VERIFICAR una fuente (¿quién lo dice?, ¿hay pruebas?, ¿otras fuentes lo confirman?). Reflexionamos sobre el uso responsable de internet y las redes. (Teoría)',
   '30 min') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Comunicación y Lenguajes','Producción',
   'Como "Lectores críticos de los medios", cada grupo analiza un mensaje real (noticia, anuncio o publicación) usando una guía: ¿Quién lo emite? ¿Cuál es su propósito? ¿Es hecho u opinión? ¿Es confiable? Luego, cada grupo crea su propio mensaje responsable (un afiche informativo o una campaña sobre el buen uso de las redes) aplicando lo aprendido. Presentamos los análisis y campañas. (Producción)',
   '60 min') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Comunicación y Lenguajes','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre los medios y el pensamiento crítico? ¿Cómo lo aprendí? ¿Cómo voy a reaccionar la próxima vez que vea una noticia dudosa o un anuncio? ¿Uso las redes de forma responsable? Valoramos el pensamiento crítico como una herramienta para no dejarnos engañar. (Valoración)',
   '20 min') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Comunicación y Lenguajes','SER',
   'Asume una actitud crítica y responsable frente a los mensajes de los medios y el uso de internet y las redes sociales.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Comunicación y Lenguajes','SABER',
   'Reconoce los medios y los propósitos de los mensajes, las estrategias de la publicidad y cómo verificar la veracidad de la información.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Comunicación y Lenguajes','HACER',
   'Analiza críticamente un mensaje de los medios y crea un mensaje propio responsable e informativo.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Lectores críticos de los medios',
    'Análisis crítico de mensajes de los medios y la publicidad y creación de un mensaje propio responsable.',
    'productiva', 4, 'basicos', 'bs_0_10', 7,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 3: Com. y Lenguajes · C3 · "El mapa de nuestras lenguas"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Primaria' AND area='Comunicación y Lenguajes' AND grado='6°'
      AND trimestre=2 AND titulo='Las lenguas de Bolivia y la diversidad lingüística';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Comunicación y Lenguajes','Práctica',
   'Conversamos: ¿Qué lenguas se hablan en tu familia o comunidad además del castellano? ¿Conoces palabras en quechua, aymara o guaraní? Los estudiantes comparten palabras y saludos en lenguas originarias (kamisaraki, imaynalla). Anotamos las lenguas que conocemos. Despertamos el orgullo por la riqueza lingüística de Bolivia. (Práctica)',
   '40 min') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Comunicación y Lenguajes','Teoría',
   'Aprendemos que Bolivia es un país PLURILINGÜE: la CPE 2009 reconoce el castellano y 36 IDIOMAS OFICIALES de las naciones y pueblos indígena originario campesinos. Las lenguas originarias más habladas son el QUECHUA, el AYMARA y el GUARANÍ. Conocemos los PRÉSTAMOS lingüísticos: palabras que pasaron de las lenguas originarias al castellano (cancha, poncho, chuño, palta) y viceversa. Valoramos hablar más de una lengua y la importancia de mantener vivas las lenguas originarias. (Teoría)',
   '30 min') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Comunicación y Lenguajes','Producción',
   'Elaboramos "El mapa de nuestras lenguas": en un mapa de Bolivia, ubicamos las principales lenguas originarias por región. Cada estudiante, con ayuda de su familia, recoge al menos 5 palabras o una frase corta en una lengua originaria con su significado, y arma una mini-ficha ilustrada. Reunimos un "Diccionario plurilingüe del 6°" con saludos y palabras en varias lenguas de Bolivia. (Producción)',
   '60 min') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Comunicación y Lenguajes','Valoración',
   'Compartimos las palabras recogidas. Reflexionamos: ¿Qué aprendí sobre las lenguas de Bolivia? ¿Cómo lo aprendí con mi familia? ¿Por qué es importante que no se pierdan las lenguas originarias? ¿Qué lengua me gustaría aprender? Valoramos la diversidad lingüística como un tesoro de la identidad plurinacional. (Valoración)',
   '20 min') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Comunicación y Lenguajes','SER',
   'Valora la diversidad lingüística de Bolivia como patrimonio cultural y muestra respeto y orgullo por las lenguas originarias.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Comunicación y Lenguajes','SABER',
   'Conoce el carácter plurilingüe de Bolivia, las principales lenguas originarias y los préstamos lingüísticos con el castellano.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Comunicación y Lenguajes','HACER',
   'Investiga palabras en una lengua originaria y participa en la elaboración de un mapa y un diccionario plurilingüe.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'El mapa de nuestras lenguas',
    'Investigación familiar de las lenguas de Bolivia con un mapa lingüístico y un diccionario plurilingüe del aula.',
    'cultural', 4, 'basicos', 'bs_0_10', 8,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 4: Matemática · C1 · "Constructores en 3D"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Primaria' AND area='Matemática' AND grado='6°'
      AND trimestre=2 AND titulo='Geometría del espacio: cuerpos geométricos y volumen';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Matemática','Práctica',
   'Traemos cajas, latas, pelotas y conos del entorno. Los estudiantes los agrupan por su forma y describen sus diferencias con las figuras planas: "estos tienen volumen, ocupan espacio". Preguntamos: ¿Cuánto cabe en esta caja? ¿Cómo lo calculamos? Despertamos la noción de cuerpo geométrico y volumen. (Práctica)',
   '40 min') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Matemática','Teoría',
   'Aprendemos los CUERPOS GEOMÉTRICOS: poliedros (PRISMAS y PIRÁMIDES) y cuerpos redondos (CILINDRO, CONO, ESFERA). Identificamos sus elementos: CARAS, ARISTAS y VÉRTICES, y el DESARROLLO PLANO (la plantilla para armarlos). Aprendemos el VOLUMEN como el espacio que ocupa un cuerpo, sus unidades (cm³, m³) y la relación con la capacidad (1 l = 1.000 cm³). Calculamos el volumen del CUBO (arista³) y del PRISMA o caja (largo × ancho × alto). (Teoría)',
   '30 min') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Matemática','Producción',
   'Como "Constructores en 3D", cada grupo arma cuerpos geométricos a partir de su desarrollo plano (plantillas en cartulina) e identifica sus caras, aristas y vértices. Luego miden cajas reales y calculan su volumen con la fórmula. Resuelven problemas: ¿cuántas cajitas caben en una caja grande?, ¿cuánta agua cabe en un recipiente? Cada estudiante crea un cuerpo y calcula su volumen. (Producción)',
   '60 min') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Matemática','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre los cuerpos geométricos y el volumen? ¿Cómo lo aprendí construyendo? ¿En qué se diferencia el área del volumen? ¿Dónde calculo volúmenes en la vida real (envases, depósitos, construcción)? Compartimos el cuerpo que más nos costó armar. (Valoración)',
   '20 min') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Matemática','SER',
   'Trabaja con precisión y orden en la construcción y el cálculo, colabora con su grupo y valora la geometría en la vida productiva.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Matemática','SABER',
   'Reconoce los cuerpos geométricos y sus elementos y comprende el concepto y el cálculo del volumen del cubo y el prisma.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Matemática','HACER',
   'Arma cuerpos geométricos desde su desarrollo plano y calcula el volumen de cajas y recipientes reales.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Constructores en 3D',
    'Armado de cuerpos geométricos desde su desarrollo plano y cálculo del volumen de cajas y recipientes reales.',
    'creativa', 4, 'mixto', 'bs_0_10', 6,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 5: Matemática · C2 · "El laboratorio de datos"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Primaria' AND area='Matemática' AND grado='6°'
      AND trimestre=2 AND titulo='Estadística y probabilidad';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Matemática','Práctica',
   'Planteamos una pregunta de interés del curso: "¿Cuál es el deporte favorito del 6°?" o "¿Cómo vienen los estudiantes a la escuela?". Hacemos una votación rápida y anotamos los resultados en la pizarra de forma desordenada. Conversamos: ¿Cómo organizamos estos datos para entenderlos mejor? Despertamos la necesidad de la estadística. (Práctica)',
   '40 min') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Matemática','Teoría',
   'Aprendemos la ESTADÍSTICA: recolectar datos (encuesta, muestra) y organizarlos en TABLAS DE FRECUENCIA. Conocemos los GRÁFICOS: de BARRAS, de LÍNEAS y CIRCULAR (de sectores), y cuándo usar cada uno. Aprendemos a calcular la MEDIA o promedio (sumar y dividir entre la cantidad), la MODA (el dato que más se repite) y el máximo y el mínimo. Introducimos la PROBABILIDAD: sucesos SEGURO, POSIBLE e IMPOSIBLE, y más o menos probable (dado, moneda). (Teoría)',
   '30 min') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Matemática','Producción',
   'En "El laboratorio de datos", cada grupo realiza una encuesta corta a sus compañeros sobre un tema, organiza los datos en una tabla de frecuencia y construye un gráfico (de barras o circular). Calculan la moda y el promedio. Además, realizan un experimento de probabilidad (lanzar un dado o moneda varias veces) y registran los resultados. Presentan sus conclusiones al curso. (Producción)',
   '60 min') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Matemática','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre la estadística y la probabilidad? ¿Cómo lo aprendí con la encuesta? ¿Para qué sirven los gráficos y el promedio en la vida real? ¿Dónde veo estadísticas (deportes, salud, noticias)? Valoramos los datos como una forma de conocer la realidad y tomar buenas decisiones. (Valoración)',
   '20 min') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Matemática','SER',
   'Trabaja con honestidad en la recolección de datos, colabora en el equipo y valora la estadística para comprender la realidad.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Matemática','SABER',
   'Comprende la organización de datos en tablas y gráficos, las medidas de media y moda y las nociones básicas de probabilidad.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Matemática','HACER',
   'Realiza una encuesta, organiza los datos en tabla y gráfico, calcula media y moda y experimenta con la probabilidad.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'El laboratorio de datos',
    'Encuesta, organización de datos en tablas y gráficos, cálculo de media y moda y experimentos de probabilidad.',
    'investigativa', 4, 'basicos', 'bs_0_10', 7,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 6: Matemática · C3 · "El mundo de los enteros"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Primaria' AND area='Matemática' AND grado='6°'
      AND trimestre=2 AND titulo='Números enteros e iniciación al álgebra';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Matemática','Práctica',
   'Conversamos sobre situaciones de la vida con "menos que cero": la temperatura bajo cero en el altiplano en invierno, las profundidades del lago, los pisos de un sótano, una deuda. Los estudiantes proponen ejemplos. Preguntamos: ¿Cómo escribimos "5 grados bajo cero"? Despertamos la idea de los números negativos. (Práctica)',
   '40 min') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Matemática','Teoría',
   'Aprendemos los NÚMEROS ENTEROS: positivos (+) y negativos (−), y el cero, ubicados en la RECTA NUMÉRICA. Los relacionamos con la vida: temperaturas, altitudes y profundidades, deudas y ganancias. Aprendemos a COMPARAR y ORDENAR enteros y a SUMAR y RESTAR enteros sencillos. Conocemos las POTENCIAS y la RAÍZ CUADRADA exacta (introducción). Iniciamos el ÁLGEBRA: los patrones numéricos y la incógnita en ecuaciones simples (x + 3 = 8), como preparación para la secundaria. (Teoría)',
   '30 min') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Matemática','Producción',
   'En "El mundo de los enteros", cada grupo trabaja con una recta numérica gigante en el piso y se desplaza según operaciones con enteros (avanzar = positivo, retroceder = negativo). Resuelven problemas con temperaturas, altitudes y deudas. Luego cada estudiante resuelve ecuaciones simples (hallar la incógnita) y crea un problema con números enteros de su entorno. (Producción)',
   '60 min') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Matemática','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre los números enteros y las ecuaciones? ¿Cómo lo aprendí en la recta numérica? ¿Dónde uso los números negativos en la vida diaria? ¿Cómo me preparo para las matemáticas de la secundaria? Compartimos un ejemplo de número negativo de nuestro entorno. (Valoración)',
   '20 min') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Matemática','SER',
   'Muestra perseverancia ante los nuevos conceptos, comparte estrategias y valora la utilidad de los números enteros en la vida real.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Matemática','SABER',
   'Comprende los números enteros y su orden en la recta, la suma y resta sencilla de enteros y la noción de incógnita en ecuaciones simples.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Matemática','HACER',
   'Ubica y opera con números enteros, resuelve ecuaciones simples y plantea problemas con números negativos del contexto.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'El mundo de los enteros',
    'Trabajo con números enteros en la recta numérica y resolución de ecuaciones simples como preparación a la secundaria.',
    'ludica', 4, 'basicos', 'bs_0_10', 8,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 7: Ciencias Naturales · C1 · "Las defensas de mi cuerpo"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Primaria' AND area='Ciencias Naturales' AND grado='6°'
      AND trimestre=2 AND titulo='El cuerpo humano: coordinación, defensa y salud integral';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Ciencias Naturales','Práctica',
   'Conversamos: ¿Por qué nos enfermamos a veces y otras no? ¿Qué hace el cuerpo cuando entra un microbio? ¿Para qué sirven las vacunas? Los estudiantes comparten experiencias de enfermedades comunes y cómo se cuidaron. Despertamos el interés por las defensas del cuerpo y la salud integral. (Práctica)',
   '40 min') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Ciencias Naturales','Teoría',
   'Aprendemos los sistemas de COORDINACIÓN: el NERVIOSO (repaso) y el ENDOCRINO (las hormonas regulan el crecimiento y el ánimo). Conocemos el sistema EXCRETOR (los riñones eliminan desechos) y el sistema INMUNOLÓGICO (las defensas contra los microbios y el papel de las VACUNAS). Aprendemos la SALUD INTEGRAL: alimentación equilibrada, higiene, actividad física, descanso y salud emocional, y la prevención de enfermedades comunes. Conocemos primeros auxilios básicos. (Teoría)',
   '30 min') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Ciencias Naturales','Producción',
   'Como "Defensores de la salud", cada grupo elabora un cartel o esquema sobre un tema: cómo nos defienden las vacunas, cómo cuidar los riñones, o los hábitos de la salud integral. Crean también una "guía de primeros auxilios básicos" para el aula (qué hacer ante una herida pequeña, un golpe, una hemorragia nasal). Cada estudiante diseña su plan personal de vida saludable. (Producción)',
   '60 min') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Ciencias Naturales','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre las defensas del cuerpo y la salud integral? ¿Cómo lo aprendí? ¿Por qué son importantes las vacunas y los buenos hábitos? ¿Qué hábito voy a mejorar en mi vida? Valoramos nuestro cuerpo y asumimos el compromiso de cuidar nuestra salud integral. (Valoración)',
   '20 min') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Ciencias Naturales','SER',
   'Valora el cuidado de su cuerpo y su salud integral y asume hábitos saludables y de prevención con responsabilidad.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Ciencias Naturales','SABER',
   'Comprende los sistemas de coordinación, excreción y defensa del cuerpo, el papel de las vacunas y los pilares de la salud integral.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Ciencias Naturales','HACER',
   'Elabora material sobre la defensa del cuerpo y la salud integral y una guía de primeros auxilios básicos.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Las defensas de mi cuerpo',
    'Estudio de los sistemas de defensa y la salud integral con carteles y una guía de primeros auxilios del aula.',
    'investigativa', 4, 'basicos', 'bs_0_10', 6,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 8: Ciencias Naturales · C2 · "Inventores de máquinas"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Primaria' AND area='Ciencias Naturales' AND grado='6°'
      AND trimestre=2 AND titulo='Fuerzas, movimiento y máquinas simples';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Ciencias Naturales','Práctica',
   'Proponemos un reto: levantar un objeto pesado o subir una carga. Los estudiantes prueban con sus manos y luego con una tabla inclinada o un palo como palanca. Conversamos: ¿Por qué con la tabla o el palo cuesta menos? ¿Qué herramientas usamos en casa para hacer fuerza más fácil? Despertamos la idea de las máquinas simples. (Práctica)',
   '40 min') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Ciencias Naturales','Teoría',
   'Aprendemos qué es una FUERZA (empujar o jalar) y sus efectos (mover o deformar). Conocemos la GRAVEDAD, el MOVIMIENTO y la FRICCIÓN o rozamiento. Aprendemos las MÁQUINAS SIMPLES que facilitan el trabajo: la PALANCA, la POLEA, el PLANO INCLINADO, la RUEDA y el TORNILLO, y cómo multiplican o cambian la dirección de la fuerza. Identificamos máquinas simples en herramientas cotidianas (tijera, carretilla, rampa, sacapuntas) y en el trabajo de la comunidad. (Teoría)',
   '30 min') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Ciencias Naturales','Producción',
   'Como "Inventores de máquinas", cada grupo construye una máquina simple con material reciclado (una palanca con una regla, una polea con un carrete, un plano inclinado) y comprueba cómo facilita el trabajo. Identifican máquinas simples escondidas en objetos cotidianos. Cada estudiante diseña en papel una máquina que combine al menos dos máquinas simples para resolver un problema real. (Producción)',
   '60 min') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Ciencias Naturales','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre las fuerzas y las máquinas simples? ¿Cómo lo aprendí construyendo? ¿Cómo nos ayudan las máquinas en el trabajo diario? ¿Qué máquina simple es la más útil en mi comunidad? Valoramos la tecnología y el ingenio humano al servicio del trabajo. (Valoración)',
   '20 min') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Ciencias Naturales','SER',
   'Demuestra curiosidad e ingenio, trabaja en equipo con cuidado y valora la tecnología al servicio del trabajo de la comunidad.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Ciencias Naturales','SABER',
   'Comprende la fuerza y sus efectos, el movimiento y la fricción, y las máquinas simples y cómo facilitan el trabajo.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Ciencias Naturales','HACER',
   'Construye una máquina simple con material reciclado y diseña una máquina que combina máquinas simples para un problema real.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Inventores de máquinas',
    'Construcción de máquinas simples con material reciclado y diseño de una máquina compuesta para un problema real.',
    'productiva', 4, 'mixto', 'bs_0_10', 7,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 9: Ciencias Naturales · C3 · "Guardianes de la biodiversidad"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Primaria' AND area='Ciencias Naturales' AND grado='6°'
      AND trimestre=2 AND titulo='Biodiversidad y áreas protegidas de Bolivia';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Ciencias Naturales','Práctica',
   'Mostramos imágenes de animales y plantas únicos de Bolivia (cóndor, jucumari, vicuña, bufeo, paraba, puya raimondi). Conversamos: ¿Conoces estos seres? ¿Sabías que muchos solo viven en Bolivia? ¿Cuáles están en peligro? Los estudiantes comparten lo que saben. Despertamos el orgullo y la preocupación por la biodiversidad del país. (Práctica)',
   '40 min') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Ciencias Naturales','Teoría',
   'Aprendemos que Bolivia es uno de los países MEGADIVERSOS del mundo: gran diversidad de ecosistemas, especies y genes. Conocemos especies ENDÉMICAS y emblemáticas y las que están en PELIGRO DE EXTINCIÓN por la caza, el tráfico y la pérdida de hábitat. Aprendemos sobre las ÁREAS PROTEGIDAS de Bolivia (parques nacionales Madidi, Noel Kempff Mercado, Sajama, Amboró) y por qué la CONSERVACIÓN es importante. Reconocemos el rol de las comunidades en cuidar la naturaleza. (Teoría)',
   '30 min') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Ciencias Naturales','Producción',
   'Como "Guardianes de la biodiversidad", cada grupo investiga un área protegida o una especie en peligro de Bolivia y elabora una ficha-afiche: dónde está, qué la hace especial, qué la amenaza y cómo protegerla. Construimos un mapa de las áreas protegidas de Bolivia. Cada estudiante diseña una campaña o mensaje para proteger una especie boliviana. (Producción)',
   '60 min') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Ciencias Naturales','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre la biodiversidad y las áreas protegidas de Bolivia? ¿Cómo lo aprendí? ¿Por qué Bolivia es tan rica en naturaleza y por qué debemos cuidarla? ¿Qué puedo hacer yo para proteger la biodiversidad? Asumimos el compromiso de ser guardianes de la Madre Tierra. (Valoración)',
   '20 min') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Ciencias Naturales','SER',
   'Valora la biodiversidad de Bolivia como patrimonio natural y asume compromisos concretos para su conservación.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Ciencias Naturales','SABER',
   'Comprende la megadiversidad de Bolivia, las especies en peligro y el sentido de las áreas protegidas y la conservación.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Ciencias Naturales','HACER',
   'Investiga un área protegida o especie en peligro y crea una ficha-afiche y una campaña de conservación.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Guardianes de la biodiversidad',
    'Investigación de áreas protegidas y especies en peligro de Bolivia con fichas-afiche y una campaña de conservación.',
    'creativa', 4, 'basicos', 'bs_0_10', 8,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 10: Ciencias Sociales · C1 · "La vuelta al mundo"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Primaria' AND area='Ciencias Sociales' AND grado='6°'
      AND trimestre=2 AND titulo='Los continentes y océanos: geografía del mundo';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Ciencias Sociales','Práctica',
   'Presentamos un mapamundi y un globo terráqueo. Los estudiantes ubican Bolivia y observan lo grande que es el planeta. Conversamos: ¿Cuántos continentes hay? ¿Cuál es el océano más grande? ¿Por qué cuando aquí es de día en otro lugar es de noche? Despertamos la curiosidad por la geografía del mundo. (Práctica)',
   '40 min') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Ciencias Sociales','Teoría',
   'Aprendemos los CONTINENTES (América, Europa, África, Asia, Oceanía y la Antártida) y los OCÉANOS (Pacífico, Atlántico, Índico, Ártico y Antártico). Conocemos las LÍNEAS IMAGINARIAS: el ecuador, los meridianos y paralelos, y los hemisferios, y la idea de los HUSOS HORARIOS. Aprendemos características generales de cada continente (relieve, clima, población) y ubicamos a Bolivia y América del Sur en el mundo, usando coordenadas geográficas básicas. (Teoría)',
   '30 min') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Ciencias Sociales','Producción',
   'En "La vuelta al mundo", cada grupo recibe un continente para investigar y elaborar una ficha: países destacados, idiomas, relieve, clima y un dato curioso. Ubican los continentes y océanos en un mapamundi mudo. Cada estudiante elige un país del mundo que le gustaría conocer y explica por qué, ubicándolo en el mapa. Armamos un gran mapamundi del 6°. (Producción)',
   '60 min') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Ciencias Sociales','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre los continentes y océanos del mundo? ¿Cómo lo aprendí? ¿Cómo me ayuda conocer la geografía mundial a entender las noticias y el mundo? ¿Qué lugar del planeta me gustaría conocer? Valoramos pertenecer a un mundo grande y diverso del que Bolivia forma parte. (Valoración)',
   '20 min') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Ciencias Sociales','SER',
   'Muestra interés por conocer el mundo y valora la pertenencia de Bolivia a un planeta grande y diverso.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Ciencias Sociales','SABER',
   'Reconoce los continentes y océanos, las líneas imaginarias y los hemisferios, y ubica a Bolivia en el mundo.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Ciencias Sociales','HACER',
   'Investiga un continente, ubica continentes y océanos en un mapamundi y localiza países usando nociones de coordenadas.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'La vuelta al mundo',
    'Investigación de los continentes y océanos y construcción de un mapamundi del aula con la ubicación de Bolivia en el mundo.',
    'investigativa', 4, 'basicos', 'bs_0_10', 6,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 11: Ciencias Sociales · C2 · "El mosaico de culturas"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Primaria' AND area='Ciencias Sociales' AND grado='6°'
      AND trimestre=2 AND titulo='La diversidad cultural del mundo y el patrimonio de la humanidad';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Ciencias Sociales','Práctica',
   'Mostramos imágenes de personas, vestimentas, comidas y fiestas de distintos países del mundo. Los estudiantes observan las diferencias y semejanzas con nuestra cultura. Conversamos: ¿Todas las personas del mundo viven igual? ¿Qué tenemos en común a pesar de ser distintos? Despertamos el respeto por la diversidad cultural global. (Práctica)',
   '40 min') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Ciencias Sociales','Teoría',
   'Aprendemos sobre la DIVERSIDAD CULTURAL del mundo: distintas culturas, pueblos, lenguas, religiones y tradiciones en cada continente. Aprendemos el valor de la INTERCULTURALIDAD a escala global: respetar y convivir con otras culturas sin perder la propia. Conocemos el PATRIMONIO DE LA HUMANIDAD (UNESCO), cultural y natural, y los sitios de BOLIVIA reconocidos (Tiwanaku, ciudad de Potosí, misiones de Chiquitos, Carnaval de Oruro, Sucre). (Teoría)',
   '30 min') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Ciencias Sociales','Producción',
   'Organizamos "El mosaico de culturas": cada grupo investiga una cultura del mundo (su país, vestimenta, comida, fiesta, lengua) y prepara un stand o cartel. Realizamos una pequeña feria cultural del mundo. Otro grupo investiga un sitio del Patrimonio de la Humanidad de Bolivia. Cada estudiante reflexiona por escrito qué valora de otra cultura y qué valora de la suya. (Producción)',
   '60 min') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Ciencias Sociales','Valoración',
   'Recorremos la feria cultural. Reflexionamos: ¿Qué aprendí sobre la diversidad cultural del mundo? ¿Cómo lo aprendí? ¿Por qué es importante respetar otras culturas sin perder la nuestra? ¿Por qué nuestro patrimonio es valioso para toda la humanidad? Valoramos la riqueza cultural del mundo y la nuestra. (Valoración)',
   '20 min') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Ciencias Sociales','SER',
   'Respeta y valora la diversidad cultural del mundo y reconoce el patrimonio propio y de la humanidad como un tesoro compartido.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Ciencias Sociales','SABER',
   'Comprende la diversidad cultural del mundo, la interculturalidad y el concepto de patrimonio de la humanidad con ejemplos de Bolivia.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Ciencias Sociales','HACER',
   'Investiga y presenta una cultura del mundo o un sitio patrimonial y reflexiona sobre el respeto intercultural.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'El mosaico de culturas',
    'Feria de culturas del mundo y estudio del patrimonio de la humanidad, valorando la interculturalidad y la identidad propia.',
    'cultural', 4, 'basicos', 'bs_0_10', 7,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 12: Ciencias Sociales · C3 · "Ciudadanos del mundo"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Primaria' AND area='Ciencias Sociales' AND grado='6°'
      AND trimestre=2 AND titulo='Ciudadanía global: problemas mundiales y organismos internacionales';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Ciencias Sociales','Práctica',
   'Conversamos sobre noticias del mundo: ¿Has oído de guerras, hambre, niños sin escuela, desastres por el clima en otros países? ¿Crees que lo que pasa lejos nos afecta? Los estudiantes comparten lo que conocen. Despertamos la idea de que compartimos un solo planeta y problemas comunes. (Práctica)',
   '40 min') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Ciencias Sociales','Teoría',
   'Aprendemos los grandes PROBLEMAS GLOBALES: la pobreza y la desigualdad, el hambre, las guerras, las migraciones y la contaminación. Comprendemos la INTERDEPENDENCIA entre los países. Conocemos los ORGANISMOS INTERNACIONALES: la ONU y sus agencias (UNICEF por la niñez, UNESCO por la educación y cultura, OMS por la salud), y los OBJETIVOS DE DESARROLLO SOSTENIBLE (ODS, Agenda 2030). Aprendemos qué es la CIUDADANÍA GLOBAL: pensar globalmente y actuar localmente por la paz, la justicia y el planeta. (Teoría)',
   '30 min') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Ciencias Sociales','Producción',
   'Como "Ciudadanos del mundo", cada grupo elige un problema global o un ODS y elabora un afiche con el problema, sus causas y propuestas de acción local. Simulamos una pequeña "asamblea de la ONU" donde cada grupo presenta su tema y propone soluciones. Cada estudiante escribe un compromiso personal de acción local por un mundo mejor (cuidar el agua, no discriminar, ayudar). (Producción)',
   '60 min') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Ciencias Sociales','Valoración',
   'Cerrando la primaria, reflexionamos: ¿Qué aprendí sobre los problemas del mundo y la ciudadanía global? ¿Cómo lo aprendí? ¿Cómo puedo, desde mi comunidad, aportar a un mundo mejor? ¿Qué clase de ciudadano del mundo quiero ser? Valoramos nuestro papel como ciudadanos responsables de Bolivia y del planeta. (Valoración)',
   '20 min') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Ciencias Sociales','SER',
   'Asume una actitud solidaria y responsable como ciudadano de Bolivia y del mundo, comprometido con la paz, la justicia y el planeta.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Ciencias Sociales','SABER',
   'Comprende los principales problemas globales, la interdependencia entre países y el papel de la ONU, sus agencias y los ODS.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Ciencias Sociales','HACER',
   'Investiga un problema global o un ODS, propone acciones locales y participa en una simulación de asamblea internacional.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Ciudadanos del mundo',
    'Estudio de los problemas globales y la ONU con una simulación de asamblea internacional y compromisos de acción local.',
    'cultural', 4, 'basicos', 'bs_0_10', 8,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ── VERIFICACIÓN ─────────────────────────────────────────────────────
SELECT 'Primaria 6 T2' AS lote, count(*) AS secuencias
  FROM public.cat_secuencias_didacticas s
  JOIN public.cat_contenidos c ON c.id = s.contenido_id
 WHERE c.nivel = 'Primaria' AND c.grado = '6°' AND c.trimestre = 2;
