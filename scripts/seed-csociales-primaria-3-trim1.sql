-- ════════════════════════════════════════════════════════════════════
-- CATÁLOGO: Ciencias Sociales · Primaria · 3° · Trimestre 1
-- 3 contenidos × 3 secuencias = 9 secuencias + 36 momentos
-- ════════════════════════════════════════════════════════════════════

DO $seed$
DECLARE
  v_obj1 uuid; v_obj2 uuid;
  v_cri_ser uuid; v_cri_sab uuid; v_cri_hac uuid;
  v_rec_minedu1 uuid; v_rec_minedu2 uuid; v_rec_mapa uuid; v_rec_simbolos uuid; v_rec_papeles uuid;
  v_cont1 uuid; v_cont2 uuid; v_cont3 uuid;
  v_p uuid; v_t uuid; v_pr uuid; v_v uuid;
  v_recs uuid[]; v_cris uuid[];
BEGIN
  -- ── OBJETIVOS ────────────────────────────────────────────────────
  INSERT INTO public.cat_objetivos_aprendizaje (nivel, area, grado, trimestre, num_pdc, texto, variante, ejes) VALUES
    ('Primaria', 'Ciencias Sociales', '3°', 1, 1,
     'Reconocemos y valoramos la organización de la familia, la comunidad, la escuela y nuestro país Bolivia, mediante el reconocimiento de sus integrantes, normas de convivencia, espacios y símbolos patrios, para fortalecer la identidad cultural y el ejercicio de la convivencia armónica con respeto a la diversidad plurinacional.',
     1, ARRAY['Educación para la convivencia con valores sociocomunitarios']) RETURNING id INTO v_obj1;
  INSERT INTO public.cat_objetivos_aprendizaje (nivel, area, grado, trimestre, num_pdc, texto, variante, ejes) VALUES
    ('Primaria', 'Ciencias Sociales', '3°', 1, 1,
     'Identificamos las formas de organización de la familia, la comunidad, la escuela y el Estado Plurinacional de Bolivia a través del diálogo, la observación y la participación, en el marco del respeto a las diferencias culturales y la práctica de los valores comunitarios.',
     2, ARRAY['Educación intracultural, intercultural y plurilingüe']) RETURNING id INTO v_obj2;

  -- ── CRITERIOS ────────────────────────────────────────────────────
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria', 'Ciencias Sociales', 'SER',
     'Valora a su familia, a sus compañeros y a su país, respeta las diferencias culturales y demuestra actitudes de convivencia, solidaridad y responsabilidad en su comunidad escolar.',
     'actitudinal') RETURNING id INTO v_cri_ser;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria', 'Ciencias Sociales', 'SABER',
     'Identifica los integrantes y roles de la familia, las normas de convivencia de su escuela y comunidad, los símbolos patrios de Bolivia y reconoce la diversidad de pueblos del Estado Plurinacional.',
     'conceptual') RETURNING id INTO v_cri_sab;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria', 'Ciencias Sociales', 'HACER',
     'Representa gráficamente su árbol familiar y los espacios de su escuela/barrio, participa en actividades comunitarias del aula y reconoce los símbolos y regiones de Bolivia con sus características.',
     'procedimental') RETURNING id INTO v_cri_hac;

  -- ── RECURSOS ─────────────────────────────────────────────────────
  INSERT INTO public.cat_recursos_didacticos (area, nivel, tipo, titulo, descripcion, autor, anio) VALUES
    ('Ciencias Sociales', 'Primaria', 'texto',
     'Texto de aprendizaje de Ciencias Sociales - 3° Primaria',
     'Texto oficial del Ministerio de Educación con contenidos sobre familia, comunidad, escuela y Estado Plurinacional.',
     'Ministerio de Educación', 2025) RETURNING id INTO v_rec_minedu1;
  INSERT INTO public.cat_recursos_didacticos (area, nivel, tipo, titulo, descripcion, autor, anio) VALUES
    ('Ciencias Sociales', 'Primaria', 'texto',
     'Prontuario de mis aprendizajes - 3° Primaria',
     'Cuadernillo de actividades complementarias del MinEdu para 3° de Primaria.',
     'Ministerio de Educación', 2024) RETURNING id INTO v_rec_minedu2;
  INSERT INTO public.cat_recursos_didacticos (area, nivel, tipo, titulo, descripcion) VALUES
    ('Ciencias Sociales', 'Primaria', 'material',
     'Mapa del Estado Plurinacional de Bolivia',
     'Mapa físico-político de Bolivia con los 9 departamentos, capitales y principales ciudades. Versión impresa de pared y/o mapa imprimible tamaño A3 para cada estudiante.') RETURNING id INTO v_rec_mapa;
  INSERT INTO public.cat_recursos_didacticos (area, nivel, tipo, titulo, descripcion) VALUES
    ('Ciencias Sociales', 'Primaria', 'material',
     'Símbolos patrios y wiphala',
     'Imágenes o réplicas en cartulina de la bandera tricolor, el escudo nacional, la wiphala, el patujú, el cantuta, la kantuta y el cóndor. Letra impresa del Himno Nacional de Bolivia.') RETURNING id INTO v_rec_simbolos;
  INSERT INTO public.cat_recursos_didacticos (area, nivel, tipo, titulo, descripcion) VALUES
    ('Ciencias Sociales', 'Primaria', 'material',
     'Cartulinas, marcadores, fotos familiares y papelógrafos',
     'Cartulinas de colores tamaño carta, marcadores, lápices de colores, fotos familiares (los estudiantes traen de casa), papelógrafos blancos para murales colaborativos.') RETURNING id INTO v_rec_papeles;

  v_recs := ARRAY[v_rec_minedu1, v_rec_minedu2, v_rec_mapa, v_rec_simbolos, v_rec_papeles];
  v_cris := ARRAY[v_cri_ser, v_cri_sab, v_cri_hac];

  -- ── CONTENIDOS ───────────────────────────────────────────────────
  INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador) VALUES
    ('Primaria', 'Ciencias Sociales', '3°', 1,
     'Mi familia y mi comunidad',
     'Tipos de familias: nuclear, extendida, monoparental, ensamblada. Integrantes y roles. La comunidad como conjunto de familias: oficios, autoridades y servicios. Valores de convivencia familiar y comunitaria.',
     1, 4, 'Educación para la convivencia') RETURNING id INTO v_cont1;
  INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador) VALUES
    ('Primaria', 'Ciencias Sociales', '3°', 1,
     'Mi escuela y mi barrio',
     'Espacios de la escuela: aula, dirección, biblioteca, patio, baños. Personas que trabajan en la escuela. El barrio y sus servicios: plaza, posta, mercado, iglesia, parque. Normas básicas de convivencia y mapas sencillos.',
     2, 4, 'Educación para la convivencia') RETURNING id INTO v_cont2;
  INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador) VALUES
    ('Primaria', 'Ciencias Sociales', '3°', 1,
     'Bolivia, mi país: símbolos y diversidad',
     'Símbolos patrios: bandera tricolor, escudo nacional, himno, wiphala, patujú, cantuta y cóndor. División política: 9 departamentos. Diversidad de pueblos del Estado Plurinacional: pueblos indígena originario campesinos.',
     3, 4, 'Educación intracultural, intercultural y plurilingüe') RETURNING id INTO v_cont3;

  -- ════════════════════════════════════════════════════════════════
  -- CONTENIDO 1: Mi familia y mi comunidad
  -- ════════════════════════════════════════════════════════════════

  -- 1.1 CULTURAL: El árbol de mi familia
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Ciencias Sociales', 'Práctica',
     'Conversamos en círculo: ¿Quiénes viven contigo? ¿Tienes hermanos, abuelos, tíos cerca? ¿Cómo se ayudan en tu familia? Cada estudiante comparte brevemente cuántas personas viven en su casa y qué hace cada una. La maestra dibuja un árbol grande en la pizarra para hablar del "árbol genealógico". Pedimos que para el día siguiente cada estudiante traiga, si puede, una foto familiar o un dibujo de su familia. (Práctica)',
     '40 min', v_cont1) RETURNING id INTO v_p;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Ciencias Sociales', 'Teoría',
     'Aprendemos que hay diferentes tipos de familias y todas son valiosas: familia NUCLEAR (papá, mamá e hijos), familia EXTENDIDA (incluye abuelos, tíos, primos), familia MONOPARENTAL (uno solo de los padres con sus hijos) y familia ENSAMBLADA (formada con personas de familias anteriores). Conocemos los roles dentro de la familia: cuidar, proveer, enseñar, acompañar. Aprendemos los valores de convivencia: respeto, amor, ayuda mutua, comunicación. (Teoría)',
     '40 min', v_cont1) RETURNING id INTO v_t;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Ciencias Sociales', 'Producción',
     'Cada estudiante elabora "El árbol de mi familia" en una cartulina: dibuja un árbol grande con ramas. En cada rama escribe el nombre y dibuja a un integrante de su familia (papá, mamá, hermanos, abuelos). Si tiene foto, la pega. Bajo el árbol escribe una frase: "Lo que más me gusta de mi familia es...". Compartimos los árboles en una "Galería de familias" pegándolos en las paredes del aula. (Producción)',
     '60 min', v_cont1) RETURNING id INTO v_pr;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Ciencias Sociales', 'Valoración',
     'Reflexionamos: ¿Qué descubrí de mi familia que no había pensado antes? ¿Qué familia de mis compañeros me llamó la atención? ¿Por qué todas las familias son valiosas aunque sean diferentes? ¿Qué quiero agradecer a mi familia hoy? Cada uno comparte su agradecimiento al cierre. (Valoración)',
     '20 min', v_cont1) RETURNING id INTO v_v;
  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id, recursos_sugeridos, criterios_sugeridos)
  VALUES (v_cont1, 'El árbol de mi familia',
          'Tipos de familia, árbol genealógico personal con fotos o dibujos, galería de familias diversas. Valores de convivencia.',
          'cultural', 4, 'basicos', 'bs_0_10', 2, v_p, v_t, v_pr, v_v, v_recs, v_cris);

  -- 1.2 PRODUCTIVA: Los oficios de mi comunidad
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Ciencias Sociales', 'Práctica',
     'Conversamos: ¿Qué trabajan tu papá, tu mamá, tus tíos? ¿Quiénes son las personas que más ves trabajar en tu barrio? Cada estudiante comparte 2 oficios que ve a diario (carpintero, comerciante, profesora, panadero, costurera, conductor de minibús, médico, policía, agricultor, sastre, peluquero, etc.). La maestra anota en la pizarra todos los oficios mencionados. Vemos cuántos hay. (Práctica)',
     '40 min', v_cont1) RETURNING id INTO v_p;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Ciencias Sociales', 'Teoría',
     'Aprendemos que la COMUNIDAD es el conjunto de familias y personas que viven cerca y se necesitan mutuamente. Cada oficio aporta a la comunidad: el panadero nos da pan, el médico nos cura, el maestro nos enseña, el agricultor nos da alimentos. Sin estos oficios la comunidad no funciona. Aprendemos también que hay AUTORIDADES de la comunidad: junta vecinal, dirigentes indígenas, alcaldía, policía, todos al servicio del bien común. (Teoría)',
     '40 min', v_cont1) RETURNING id INTO v_t;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Ciencias Sociales', 'Producción',
     'Cada estudiante elabora "Mi tarjeta del oficio": elige un oficio de su barrio, lo dibuja en una cartulina mediana, escribe el nombre del oficio, qué hace esa persona y cómo ayuda a la comunidad. Después armamos un "Pueblo del 3°" en una pared grande: pegamos una calle dibujada y vamos colocando las tarjetas como casas o tiendas del pueblo. Caminamos por el "Pueblo" y cada estudiante presenta su oficio. (Producción)',
     '60 min', v_cont1) RETURNING id INTO v_pr;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Ciencias Sociales', 'Valoración',
     'Reflexionamos: ¿Qué oficio me parece más necesario en mi barrio? ¿Qué oficio me gustaría hacer cuando sea grande? ¿Cómo me siento ahora cuando veo trabajar a las personas de mi comunidad? ¿A quién voy a agradecer por su trabajo? Cada estudiante elige una persona trabajadora de su comunidad y le hace mentalmente o por escrito una breve nota de agradecimiento. (Valoración)',
     '20 min', v_cont1) RETURNING id INTO v_v;
  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id, recursos_sugeridos, criterios_sugeridos)
  VALUES (v_cont1, 'Los oficios de mi comunidad',
          'Inventario de oficios del barrio, autoridades, "Pueblo del 3°" colaborativo en pared y notas de agradecimiento.',
          'productiva', 4, 'basicos', 'bs_0_10', 2, v_p, v_t, v_pr, v_v, v_recs, v_cris);

  -- 1.3 LÚDICA: Adivina mi rol
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Ciencias Sociales', 'Práctica',
     'Empezamos con un juego corto: la maestra hace mímica de una acción de un integrante familiar (mecer un bebé, cocinar, manejar, sembrar) y los estudiantes adivinan "¿Quién soy?". Después dividimos al curso en familias de 5-6 estudiantes. A cada familia se le da una situación: una mudanza, una fiesta, un familiar enfermo, un cumpleaños. Cada miembro inventa su rol (mamá, papá, abuelo, hermano mayor) y dramatizan la situación. (Práctica)',
     '40 min', v_cont1) RETURNING id INTO v_p;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Ciencias Sociales', 'Teoría',
     'Aprendemos los ROLES dentro de la familia: los adultos cuidan, proveen, deciden y enseñan; los niños aprenden, ayudan, juegan y obedecen; los abuelos comparten sabiduría y cariño; los hermanos se acompañan. Aprendemos también que los ROLES cambian: a veces los hermanos mayores cuidan a los pequeños, a veces los niños ayudan en casa con tareas pequeñas. Lo más importante es la AYUDA MUTUA. Compartimos cómo es esto en nuestras familias. (Teoría)',
     '40 min', v_cont1) RETURNING id INTO v_t;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Ciencias Sociales', 'Producción',
     'Cada familia del juego anterior elabora una "Mini-obra teatral" de su situación. Tienen 20 minutos para definir el rol de cada uno, los diálogos y los gestos. Después presentan la mini-obra al curso (3-5 minutos cada una). Los espectadores adivinan qué rol cumple cada actor y qué situación familiar están dramatizando. Finalmente, cada estudiante escribe en su cuaderno: "En mi familia yo ayudo con..." y "Lo que más necesito de mi familia es...". (Producción)',
     '60 min', v_cont1) RETURNING id INTO v_pr;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Ciencias Sociales', 'Valoración',
     'Reflexionamos después de las obras: ¿Qué rol fue el más divertido de interpretar? ¿Qué situación familiar es la que más me costó imaginar? ¿Cómo me ayuda mi familia cada día? ¿Qué puedo hacer mejor para ayudar yo a mi familia? Cada uno comparte un compromiso de ayuda en casa. (Valoración)',
     '20 min', v_cont1) RETURNING id INTO v_v;
  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id, recursos_sugeridos, criterios_sugeridos)
  VALUES (v_cont1, 'Adivina mi rol',
          'Mímica, dramatización de situaciones familiares en grupos y mini-obras teatrales. Aprendizaje sobre roles y ayuda mutua.',
          'ludica', 4, 'basicos', 'bs_0_10', 2, v_p, v_t, v_pr, v_v, v_recs, v_cris);

  -- ════════════════════════════════════════════════════════════════
  -- CONTENIDO 2: Mi escuela y mi barrio
  -- ════════════════════════════════════════════════════════════════

  -- 2.1 CREATIVA: El mapa de mi escuela y mi barrio
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Ciencias Sociales', 'Práctica',
     'Hacemos un recorrido por la unidad educativa: aula, pasillos, dirección, baños, patio, biblioteca, comedor, kiosco, sala de profesores. En cada espacio nos detenemos brevemente y conversamos qué se hace ahí y quién trabaja ahí. Vamos anotando o dibujando sencillo en una hoja. Después en el aula compartimos lo observado. La maestra dibuja en la pizarra un plano sencillo de la escuela y vamos completándolo entre todos. (Práctica)',
     '40 min', v_cont2) RETURNING id INTO v_p;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Ciencias Sociales', 'Teoría',
     'Aprendemos qué es un MAPA o PLANO: es un dibujo visto desde arriba que nos ayuda a ubicarnos en un espacio. Conocemos los símbolos sencillos: cuadrado para aulas, líneas para pasillos, círculo para árboles del patio, flecha para indicar la entrada. Aprendemos también las personas que trabajan en la escuela: director/a, maestros/as, portero, personal de limpieza, dirigente de padres, kiosquero. Cada quien tiene un rol importante para que la escuela funcione. (Teoría)',
     '40 min', v_cont2) RETURNING id INTO v_t;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Ciencias Sociales', 'Producción',
     'En grupos de 4-5, elaboramos en un papelógrafo grande "El mapa de nuestra escuela" con sus espacios principales, usando los símbolos aprendidos y agregando nombres. Después cada estudiante dibuja individualmente en su cuaderno "El mapa de mi barrio" con los lugares que recorre cada día: su casa, la escuela, la tienda, la plaza, la iglesia, el mercado, la posta. Usa la flecha para indicar el camino casa-escuela. (Producción)',
     '60 min', v_cont2) RETURNING id INTO v_pr;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Ciencias Sociales', 'Valoración',
     'Reflexionamos sobre nuestros mapas: ¿Qué lugar de mi escuela me gusta más y por qué? ¿Qué lugar de mi barrio es el más importante para mí? ¿A quién de la escuela quiero agradecer hoy por su trabajo? ¿Qué descubrí dibujando mi mapa? Cada uno comparte un lugar especial. (Valoración)',
     '20 min', v_cont2) RETURNING id INTO v_v;
  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, requiere_salir_aula, fuera_aula_descripcion, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id, recursos_sugeridos, criterios_sugeridos)
  VALUES (v_cont2, 'El mapa de mi escuela y mi barrio',
          'Recorrido escolar, mapa colaborativo en papelógrafo y mapa individual del barrio con casa-escuela.',
          'creativa', 4, 'basicos', 'bs_0_10', true, 'Recorrido por toda la unidad educativa: aulas, dirección, biblioteca, patio, baños, kiosco.', 3,
          v_p, v_t, v_pr, v_v, v_recs, v_cris);

  -- 2.2 INVESTIGATIVA: Exploradores del barrio
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Ciencias Sociales', 'Práctica',
     'Conversamos: ¿Qué hay alrededor de tu casa? ¿Cómo se llama tu zona o barrio? ¿Hay plaza, mercado, posta? ¿Hay basurales o lugares peligrosos? La maestra propone el rol de "Exploradores del barrio" como tarea de campo (con ayuda de un adulto en casa). Cada estudiante recibe una hoja de investigación con preguntas: ¿cuántas calles hay cerca? ¿qué servicios tiene mi barrio? ¿qué se necesita mejorar? La completan en casa con su familia. (Práctica)',
     '40 min', v_cont2) RETURNING id INTO v_p;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Ciencias Sociales', 'Teoría',
     'Al día siguiente compartimos lo que investigamos. Aprendemos qué son los SERVICIOS BÁSICOS de un barrio: agua, luz, recojo de basura, transporte público, salud (postas, hospitales), educación (escuelas), seguridad (policía), comercio (mercados, tiendas), recreación (plazas, parques). Conocemos que la mayoría son responsabilidad del MUNICIPIO o ALCALDÍA y que como ciudadanos podemos pedir lo que falta participando en juntas vecinales. (Teoría)',
     '40 min', v_cont2) RETURNING id INTO v_t;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Ciencias Sociales', 'Producción',
     'Elaboramos un "Informe del explorador" en grupo: comparamos los barrios investigados. Hacemos un cuadro grande en la pizarra con 3 columnas: servicios que SÍ tenemos, servicios que NO tenemos, problemas que se repiten en varios barrios. En grupos pequeños proponemos 3 ideas concretas para mejorar el barrio (más áreas verdes, mejor recojo de basura, una posta más cerca). Cada grupo presenta su propuesta al curso. (Producción)',
     '60 min', v_cont2) RETURNING id INTO v_pr;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Ciencias Sociales', 'Valoración',
     'Reflexionamos como exploradores: ¿Qué descubrí de mi barrio que no sabía? ¿Qué barrio de mis compañeros me sorprendió? ¿Qué problema de mi barrio me preocupa más? ¿Qué podría hacer yo, aunque sea pequeño, para mejorar mi barrio? Cada uno comparte una acción posible para hacer en casa o con su familia. (Valoración)',
     '20 min', v_cont2) RETURNING id INTO v_v;
  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id, recursos_sugeridos, criterios_sugeridos)
  VALUES (v_cont2, 'Exploradores del barrio',
          'Investigación de campo con familia, comparación de barrios y propuestas concretas de mejora ciudadana.',
          'investigativa', 4, 'basicos', 'bs_0_10', 3, v_p, v_t, v_pr, v_v, v_recs, v_cris);

  -- 2.3 INTEGRADA: La asamblea del 3°
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Ciencias Sociales', 'Práctica',
     'Conversamos: ¿Hay reglas en tu casa? ¿Hay reglas en la escuela? ¿Para qué sirven? Cada estudiante comparte 1 o 2 reglas que conoce. Después la maestra presenta una situación problemática del aula: discusiones por el material, golpes accidentales en la fila, ruido durante las explicaciones, basura en el patio. Conversamos en grupos pequeños: ¿qué reglas necesitaríamos para convivir mejor en el 3°? Cada grupo escribe sus propuestas en una hoja. (Práctica)',
     '40 min', v_cont2) RETURNING id INTO v_p;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Ciencias Sociales', 'Teoría',
     'Aprendemos qué son las NORMAS DE CONVIVENCIA: son acuerdos que un grupo se da para vivir bien juntos. Conocemos la diferencia entre reglas autoritarias (impuestas) y reglas dialogadas (acordadas entre todos). Aprendemos sobre la ASAMBLEA: una forma democrática donde todos opinan, discuten y deciden juntos. Conocemos pasos sencillos: presentar el problema, escuchar opiniones, proponer soluciones, votar, escribir el acuerdo. (Teoría)',
     '40 min', v_cont2) RETURNING id INTO v_t;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Ciencias Sociales', 'Producción',
     'Realizamos "La asamblea del 3°" siguiendo los pasos aprendidos. Elegimos a 2 moderadores y 1 secretario que anote. Discutimos las 4-5 normas más importantes para el aula. Por cada propuesta se vota a mano alzada. Las normas más votadas se escriben en un papelógrafo grande titulado "Nuestras 5 reglas de oro". Todos firmamos al pie del papelógrafo en señal de compromiso. Pegamos el papelógrafo en un lugar visible del aula. (Producción)',
     '60 min', v_cont2) RETURNING id INTO v_pr;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Ciencias Sociales', 'Valoración',
     'Reflexionamos después de la asamblea: ¿Cómo me sentí participando? ¿Mi opinión fue escuchada? ¿Hubo desacuerdos? ¿Cómo los resolvimos? ¿Qué regla me parece la más importante y por qué? ¿Cómo voy a recordar las normas durante el trimestre? Cada uno expresa un compromiso personal con una de las normas. (Valoración)',
     '20 min', v_cont2) RETURNING id INTO v_v;
  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id, recursos_sugeridos, criterios_sugeridos)
  VALUES (v_cont2, 'La asamblea del 3°',
          'Práctica democrática del aula: problemas, propuestas, votación y firma de "5 reglas de oro". Convivencia escolar.',
          'integrada', 4, 'basicos', 'bs_0_10', 3, v_p, v_t, v_pr, v_v, v_recs, v_cris);

  -- ════════════════════════════════════════════════════════════════
  -- CONTENIDO 3: Bolivia, mi país: símbolos y diversidad
  -- ════════════════════════════════════════════════════════════════

  -- 3.1 CULTURAL: Los colores de Bolivia
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Ciencias Sociales', 'Práctica',
     'Empezamos cantando todos juntos el Himno Nacional de Bolivia. Conversamos: ¿Qué colores tiene nuestra bandera? ¿Has visto la wiphala? ¿Qué representa? La maestra muestra la bandera tricolor, la wiphala, el escudo, el patujú, la cantuta, el cóndor. Por cada uno pregunta: ¿qué saben de él? ¿qué representa? Compartimos lo que sabemos y lo que nos enseñaron en casa o en otros años. (Práctica)',
     '40 min', v_cont3) RETURNING id INTO v_p;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Ciencias Sociales', 'Teoría',
     'Aprendemos los SÍMBOLOS PATRIOS de Bolivia: BANDERA TRICOLOR (rojo = sangre de héroes, amarillo = riqueza de la tierra, verde = esperanza y naturaleza). ESCUDO NACIONAL (cerro de Potosí, sol, alpaca, palmera, espigas de trigo). HIMNO NACIONAL (composición de José Ignacio de Sanjinés y Benedetto Vincenti). WIPHALA (símbolo de los pueblos indígenas, 7 colores en cuadros). PATUJÚ (flor de oriente). CANTUTA (flor de occidente). CÓNDOR (ave nacional). (Teoría)',
     '40 min', v_cont3) RETURNING id INTO v_t;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Ciencias Sociales', 'Producción',
     'Cada estudiante elabora "Mi álbum de símbolos patrios" en un cuadernillo de 6 hojas. En cada hoja dibuja, pinta y rotula un símbolo: bandera, escudo, wiphala, patujú, cantuta, cóndor. Al lado de cada dibujo escribe en 2 líneas qué representa. Después en grupos preparamos una pequeña "Demostración patriótica": cada grupo presenta un símbolo, lo explica y propone cuándo se usa (fiestas patrias, escolares, oficiales). Cerramos cantando una estrofa del Himno. (Producción)',
     '60 min', v_cont3) RETURNING id INTO v_pr;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Ciencias Sociales', 'Valoración',
     'Reflexionamos: ¿Qué símbolo nuevo aprendí mejor? ¿Qué siento cuando veo la bandera o canto el Himno? ¿Por qué los símbolos son importantes para un país? ¿Cómo voy a respetarlos siempre? ¿Qué le voy a contar a mi familia sobre lo que aprendí? Cerramos con orgullo cantando otra vez el coro del Himno Nacional. (Valoración)',
     '20 min', v_cont3) RETURNING id INTO v_v;
  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id, recursos_sugeridos, criterios_sugeridos)
  VALUES (v_cont3, 'Los colores de Bolivia',
          'Símbolos patrios: bandera, escudo, himno, wiphala, patujú, cantuta, cóndor. Álbum personal y demostración cívica.',
          'cultural', 4, 'mixto', 'bs_10_30', 4, v_p, v_t, v_pr, v_v, v_recs, v_cris);

  -- 3.2 LÚDICA: El gran juego de Bolivia
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Ciencias Sociales', 'Práctica',
     'La maestra coloca un mapa grande de Bolivia en el suelo (puede ser dibujado con tiza en el patio o impreso en papelógrafos). Jugamos al "Atlas vivo": cada estudiante saca un papelito con el nombre de un departamento (La Paz, Cochabamba, Santa Cruz, Oruro, Potosí, Sucre/Chuquisaca, Tarija, Beni, Pando). Tienen que pararse en su departamento en el mapa y decir su nombre. Después decimos un dato curioso (la ciudad capital, qué se produce, qué fiestas tiene). (Práctica)',
     '40 min', v_cont3) RETURNING id INTO v_p;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Ciencias Sociales', 'Teoría',
     'Aprendemos la DIVISIÓN POLÍTICA de Bolivia: 9 DEPARTAMENTOS con sus capitales. LA PAZ (La Paz), COCHABAMBA (Cochabamba), SANTA CRUZ (Santa Cruz de la Sierra), ORURO (Oruro), POTOSÍ (Potosí), CHUQUISACA (Sucre, ciudad capital del país), TARIJA (Tarija), BENI (Trinidad), PANDO (Cobija). Conocemos las 3 regiones geográficas: ALTIPLANO (oeste, frío), VALLES (centro, templado) y LLANOS (este, cálido). Cada región tiene comidas, vestimentas y bailes propios. (Teoría)',
     '40 min', v_cont3) RETURNING id INTO v_t;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Ciencias Sociales', 'Producción',
     'Jugamos al "Gran juego de Bolivia": en grupos de 4, los estudiantes diseñan un juego de mesa simple en una cartulina con casillas que representan los 9 departamentos. En cada casilla escriben una pregunta o un dato sobre ese departamento. Usan dados y fichas (pueden ser piedritas o tapitas). Después intercambian los juegos con otro grupo y juegan. Antes de terminar, cada estudiante completa en su cuaderno un mapa mudo de Bolivia rotulando los 9 departamentos. (Producción)',
     '60 min', v_cont3) RETURNING id INTO v_pr;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Ciencias Sociales', 'Valoración',
     'Reflexionamos: ¿Qué departamento me sorprendió más? ¿En qué región vivo? ¿Qué departamento me gustaría conocer? ¿Qué dato curioso me llevo a casa? ¿Por qué es importante conocer todo nuestro país? Cada uno comparte su "departamento favorito de hoy" y un motivo. (Valoración)',
     '20 min', v_cont3) RETURNING id INTO v_v;
  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id, recursos_sugeridos, criterios_sugeridos)
  VALUES (v_cont3, 'El gran juego de Bolivia',
          'Mapa en el patio, juego de mesa por departamentos y mapa mudo individual. División política y regiones.',
          'ludica', 4, 'mixto', 'bs_10_30', 4, v_p, v_t, v_pr, v_v, v_recs, v_cris);

  -- 3.3 PRODUCTIVA: La feria de los pueblos
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Ciencias Sociales', 'Práctica',
     'Conversamos: ¿Sabes que en Bolivia hay más de 30 pueblos indígenas? ¿Conoces algún pueblo originario? ¿De dónde viene tu familia? Cada estudiante comparte si conoce a alguien que hable una lengua originaria (quechua, aymara, guaraní, mojeño, etc.). La maestra muestra fotos o imágenes de vestimentas, instrumentos musicales, comidas y bailes típicos de diferentes pueblos: quechuas, aymaras, guaraníes, mojeños, chiquitanos, ayoreos, weenhayek, entre otros. (Práctica)',
     '40 min', v_cont3) RETURNING id INTO v_p;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Ciencias Sociales', 'Teoría',
     'Aprendemos que Bolivia es un ESTADO PLURINACIONAL: significa que está formado por muchas NACIONES y pueblos indígena originario campesinos. En Bolivia se hablan más de 36 lenguas oficiales. Cada pueblo tiene su lengua, vestimenta, música, comida, fiestas y forma de vida propia. Esta diversidad es nuestra riqueza más grande. Aprendemos a respetar y valorar todas las culturas por igual: ninguna es mejor que otra, todas son hermanas. (Teoría)',
     '40 min', v_cont3) RETURNING id INTO v_t;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Ciencias Sociales', 'Producción',
     'Preparamos "La feria de los pueblos del 3°": dividimos al curso en 5-6 grupos. Cada grupo investiga (con ayuda de la maestra y materiales) y presenta un pueblo indígena originario boliviano: nombre, dónde vive, qué lengua habla, qué comida tiene, qué baile o fiesta hacen. Cada grupo arma un stand con cartulinas, dibujos y, si pueden, traen pequeños objetos (una cuchara de palo, un tejido, etc.). Recorremos la feria entre todos visitando cada stand. (Producción)',
     '60 min', v_cont3) RETURNING id INTO v_pr;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Ciencias Sociales', 'Valoración',
     'Reflexionamos después de la feria: ¿Qué pueblo me llamó más la atención? ¿Qué dato nuevo aprendí de un pueblo que no conocía? ¿Cómo me siento siendo de un país tan diverso? ¿Cómo voy a respetar todas las culturas en mi vida diaria? ¿Mi propia familia tiene raíces en algún pueblo? Cada uno comparte un orgullo o un saludo en alguna lengua originaria si lo conoce. (Valoración)',
     '20 min', v_cont3) RETURNING id INTO v_v;
  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id, recursos_sugeridos, criterios_sugeridos)
  VALUES (v_cont3, 'La feria de los pueblos',
          'Pueblos indígena originario campesinos, lenguas oficiales, feria por grupos con stands de cada cultura.',
          'productiva', 4, 'mixto', 'bs_10_30', 4, v_p, v_t, v_pr, v_v, v_recs, v_cris);

END;
$seed$;

-- Verificación
SELECT 'secuencias_total' AS tabla, count(*) AS n
  FROM public.cat_secuencias_didacticas s
  JOIN public.cat_contenidos c ON c.id = s.contenido_id
 WHERE c.area = 'Ciencias Sociales' AND c.nivel = 'Primaria' AND c.grado = '3°' AND c.trimestre = 1;
