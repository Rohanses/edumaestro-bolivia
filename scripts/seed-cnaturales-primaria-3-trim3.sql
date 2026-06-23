-- ════════════════════════════════════════════════════════════════════
-- CATÁLOGO: Ciencias Naturales · Primaria · 3° · Trimestre 3
-- 3 contenidos × 3 secuencias = 9 secuencias + 36 momentos
-- ════════════════════════════════════════════════════════════════════

DO $seed$
DECLARE
  v_obj1 uuid; v_obj2 uuid;
  v_cri_ser uuid; v_cri_sab uuid; v_cri_hac uuid;
  v_rec_texto uuid; v_rec_pron uuid; v_rec_cuerpo uuid; v_rec_exp uuid; v_rec_recic uuid;
  v_cont1 uuid; v_cont2 uuid; v_cont3 uuid;
  v_p uuid; v_t uuid; v_pr uuid; v_v uuid;
  v_recs uuid[]; v_cris uuid[];
BEGIN
  -- ── OBJETIVOS ────────────────────────────────────────────────────
  INSERT INTO public.cat_objetivos_aprendizaje (nivel, area, grado, trimestre, num_pdc, texto, variante, ejes) VALUES
    ('Primaria', 'Ciencias Naturales', '3°', 3, 1,
     'Desarrollamos el conocimiento del cuerpo humano y sus cuidados, las características de la materia y sus cambios, y el cuidado del medio ambiente, mediante la observación, la experimentación y acciones de conservación, para fortalecer la salud integral y la convivencia armónica con la Madre Tierra.',
     1, ARRAY['Educación en convivencia con la naturaleza y salud comunitaria']) RETURNING id INTO v_obj1;
  INSERT INTO public.cat_objetivos_aprendizaje (nivel, area, grado, trimestre, num_pdc, texto, variante, ejes) VALUES
    ('Primaria', 'Ciencias Naturales', '3°', 3, 1,
     'Identificamos las partes y funciones del cuerpo humano y su cuidado, reconocemos los estados y cambios de la materia, y practicamos acciones de cuidado del medio ambiente, a través de experimentos, hábitos saludables y proyectos de reciclaje, valorando la vida y la naturaleza.',
     2, ARRAY['Educación en convivencia con la naturaleza y salud comunitaria']) RETURNING id INTO v_obj2;

  -- ── CRITERIOS ────────────────────────────────────────────────────
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria', 'Ciencias Naturales', 'SER',
     'Valora su cuerpo y su salud, demuestra responsabilidad en el cuidado del medio ambiente y muestra actitudes de higiene, alimentación sana y respeto por la naturaleza.',
     'actitudinal') RETURNING id INTO v_cri_ser;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria', 'Ciencias Naturales', 'SABER',
     'Conoce las principales partes y funciones del cuerpo humano y sus cuidados, los estados y cambios de la materia, y las acciones para el cuidado del medio ambiente.',
     'conceptual') RETURNING id INTO v_cri_sab;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria', 'Ciencias Naturales', 'HACER',
     'Identifica y representa las partes del cuerpo humano, realiza experimentos sencillos sobre los cambios de la materia y participa en acciones de reciclaje y cuidado ambiental.',
     'procedimental') RETURNING id INTO v_cri_hac;

  -- ── RECURSOS ─────────────────────────────────────────────────────
  INSERT INTO public.cat_recursos_didacticos (area, nivel, tipo, titulo, descripcion, autor, anio) VALUES
    ('Ciencias Naturales', 'Primaria', 'texto',
     'Texto de aprendizaje de Ciencias Naturales - 3° Primaria',
     'Texto oficial del Ministerio de Educación con contenidos sobre el cuerpo humano, la materia y el medio ambiente.',
     'Ministerio de Educación', 2025) RETURNING id INTO v_rec_texto;
  INSERT INTO public.cat_recursos_didacticos (area, nivel, tipo, titulo, descripcion, autor, anio) VALUES
    ('Ciencias Naturales', 'Primaria', 'texto',
     'Prontuario de mis aprendizajes - 3° Primaria',
     'Cuadernillo de actividades complementarias del MinEdu para 3° de Primaria.',
     'Ministerio de Educación', 2024) RETURNING id INTO v_rec_pron;
  INSERT INTO public.cat_recursos_didacticos (area, nivel, tipo, titulo, descripcion) VALUES
    ('Ciencias Naturales', 'Primaria', 'material',
     'Material sobre el cuerpo humano',
     'Láminas del cuerpo humano, papelógrafos, siluetas de cuerpo en papel kraft, marcadores, alimentos reales o de juguete para el plato saludable, espejo.') RETURNING id INTO v_rec_cuerpo;
  INSERT INTO public.cat_recursos_didacticos (area, nivel, tipo, titulo, descripcion) VALUES
    ('Ciencias Naturales', 'Primaria', 'material',
     'Material para experimentos con la materia',
     'Agua, hielo, sal, azúcar, vasos transparentes, globos, objetos sólidos, líquidos y gaseosos para clasificar, cucharas, recipientes.') RETURNING id INTO v_rec_exp;
  INSERT INTO public.cat_recursos_didacticos (area, nivel, tipo, titulo, descripcion) VALUES
    ('Ciencias Naturales', 'Primaria', 'material',
     'Materiales reciclables y para clasificar',
     'Envases plásticos, papeles, cartones, latas limpias, cajas rotuladas para separar residuos, materiales para manualidades con reciclaje.') RETURNING id INTO v_rec_recic;

  v_recs := ARRAY[v_rec_texto, v_rec_pron, v_rec_cuerpo, v_rec_exp, v_rec_recic];
  v_cris := ARRAY[v_cri_ser, v_cri_sab, v_cri_hac];

  -- ── CONTENIDOS ───────────────────────────────────────────────────
  INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador) VALUES
    ('Primaria', 'Ciencias Naturales', '3°', 3,
     'El cuerpo humano y su cuidado',
     'Partes del cuerpo humano. Los sentidos. Órganos principales y sus funciones básicas (corazón, pulmones, estómago). La alimentación saludable. La higiene personal. El cuidado del cuerpo y la prevención de enfermedades.',
     1, 4, 'Educación en convivencia con la naturaleza y salud comunitaria') RETURNING id INTO v_cont1;
  INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador) VALUES
    ('Primaria', 'Ciencias Naturales', '3°', 3,
     'La materia y sus cambios',
     'La materia: todo lo que ocupa un lugar. Estados de la materia: sólido, líquido y gaseoso. Características de cada estado. Cambios de la materia por el calor y el frío. Mezclas sencillas en la vida cotidiana.',
     2, 4, 'Educación en convivencia con la naturaleza') RETURNING id INTO v_cont2;
  INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador) VALUES
    ('Primaria', 'Ciencias Naturales', '3°', 3,
     'El cuidado del medio ambiente',
     'El medio ambiente y la Madre Tierra. La contaminación: causas y consecuencias. Las 3R: reducir, reutilizar y reciclar. La separación de residuos. Acciones para cuidar la naturaleza en la escuela y la comunidad.',
     3, 4, 'Educación en convivencia con la naturaleza') RETURNING id INTO v_cont3;

  -- ════════════════════════════════════════════════════════════════
  -- CONTENIDO 1: El cuerpo humano y su cuidado
  -- ════════════════════════════════════════════════════════════════

  -- 1.1 INVESTIGATIVA: El mapa de mi cuerpo
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Ciencias Naturales', 'Práctica',
     'Jugamos a "Simón dice" señalando partes del cuerpo (cabeza, hombros, rodillas). Conversamos: ¿Qué partes del cuerpo conocemos por fuera? ¿Y por dentro? ¿Saben qué hay dentro de nuestro pecho y nuestra barriga? Recogemos sus ideas sobre el interior del cuerpo. (Práctica)',
     '40 min', v_cont1) RETURNING id INTO v_p;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Ciencias Naturales', 'Teoría',
     'Aprendemos las partes externas (cabeza, tronco, extremidades) y algunos órganos internos importantes y su función: el CORAZÓN bombea la sangre, los PULMONES nos permiten respirar, el ESTÓMAGO digiere los alimentos, el CEREBRO piensa y dirige el cuerpo. Vemos que todos los órganos trabajan juntos para mantenernos vivos y sanos. (Teoría)',
     '40 min', v_cont1) RETURNING id INTO v_t;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Ciencias Naturales', 'Producción',
     'En grupos, dibujan la silueta de un compañero en papel kraft grande. Luego ubican y dibujan dentro los órganos principales (corazón, pulmones, estómago, cerebro) y los rotulan con su función. Creamos el "Mapa de nuestro cuerpo" que exhibimos en el aula. (Producción)',
     '60 min', v_cont1) RETURNING id INTO v_pr;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Ciencias Naturales', 'Valoración',
     'Cada grupo presenta su mapa del cuerpo y explica un órgano. Reflexionamos: ¿Por qué es importante conocer nuestro cuerpo? ¿Cómo podemos cuidar el corazón y los pulmones? Valoramos nuestro cuerpo como algo maravilloso que debemos cuidar. (Valoración)',
     '20 min', v_cont1) RETURNING id INTO v_v;
  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id, recursos_sugeridos, criterios_sugeridos)
  VALUES (v_cont1, 'El mapa de mi cuerpo',
          'Construcción de una silueta corporal con los órganos principales y sus funciones rotuladas.',
          'investigativa', 4, 'basicos', 'bs_0_10', 8, v_p, v_t, v_pr, v_v, v_recs, v_cris);

  -- 1.2 PRODUCTIVA: El plato saludable
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Ciencias Naturales', 'Práctica',
     'Conversamos sobre lo que comemos: ¿Qué desayunaste hoy? ¿Qué comidas te gustan? ¿Cuáles crees que son sanas y cuáles no? Cada estudiante comparte su comida favorita y la maestra las anota agrupando en "más sanas" y "menos sanas". (Práctica)',
     '40 min', v_cont1) RETURNING id INTO v_p;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Ciencias Naturales', 'Teoría',
     'Aprendemos sobre la ALIMENTACIÓN SALUDABLE: necesitamos comer variado: frutas y verduras (vitaminas), cereales y tubérculos como la papa y el arroz (energía), carnes, huevos y legumbres (para crecer fuertes), y tomar mucha agua. Aprendemos a preferir alimentos naturales de nuestra tierra frente a las golosinas y gaseosas. (Teoría)',
     '40 min', v_cont1) RETURNING id INTO v_t;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Ciencias Naturales', 'Producción',
     'Cada estudiante elabora su "Plato saludable": en un plato de cartulina dibuja o pega recortes de una comida equilibrada con frutas, verduras, cereales y proteínas de la región. Diseñan también un menú saludable para un día. Exponemos los platos en una "Feria de la buena alimentación". (Producción)',
     '60 min', v_cont1) RETURNING id INTO v_pr;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Ciencias Naturales', 'Valoración',
     'Recorremos la feria y comentamos los platos. Reflexionamos: ¿Mi alimentación es saludable? ¿Qué podría mejorar? ¿Qué alimento sano de mi región voy a comer más? Cada estudiante asume un compromiso de alimentación saludable. (Valoración)',
     '20 min', v_cont1) RETURNING id INTO v_v;
  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id, recursos_sugeridos, criterios_sugeridos)
  VALUES (v_cont1, 'El plato saludable',
          'Diseño de un plato y menú saludable con alimentos de la región, valorando la buena alimentación.',
          'productiva', 4, 'basicos', 'bs_0_10', 8, v_p, v_t, v_pr, v_v, v_recs, v_cris);

  -- 1.3 LÚDICA: Los detectives de los sentidos
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Ciencias Naturales', 'Práctica',
     'Jugamos a explorar con los sentidos: con los ojos cerrados, los estudiantes adivinan un sonido, un olor (una fruta), una textura (algodón, lija) y un sabor seguro. Conversamos: ¿Cómo supimos qué era sin ver? ¿Qué partes del cuerpo usamos? Activamos la idea de los 5 sentidos. (Práctica)',
     '40 min', v_cont1) RETURNING id INTO v_p;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Ciencias Naturales', 'Teoría',
     'Aprendemos los 5 SENTIDOS y sus órganos: la VISTA (ojos), el OÍDO (oídos), el OLFATO (nariz), el GUSTO (lengua) y el TACTO (piel). Cada sentido nos da información del mundo y nos ayuda a cuidarnos del peligro. Aprendemos a cuidar nuestros sentidos (no gritar al oído, proteger los ojos del sol, lavarnos las manos). (Teoría)',
     '40 min', v_cont1) RETURNING id INTO v_t;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Ciencias Naturales', 'Producción',
     'Montamos 5 estaciones, una por sentido, con retos: en "vista" identifican colores y formas; en "oído" adivinan sonidos; en "olfato" reconocen olores; en "gusto" prueban sabores (dulce, salado, ácido); en "tacto" adivinan texturas. Cada estudiante registra en una ficha qué sentido usó en cada estación y qué descubrió. (Producción)',
     '60 min', v_cont1) RETURNING id INTO v_pr;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Ciencias Naturales', 'Valoración',
     'Comentamos la experiencia de las estaciones. Reflexionamos: ¿Qué sentido me pareció más sorprendente? ¿Cómo viviría una persona que no puede ver u oír? ¿Cómo cuido mis sentidos? Valoramos los sentidos como regalos que nos conectan con el mundo y aprendemos a respetar a quienes tienen alguna discapacidad. (Valoración)',
     '20 min', v_cont1) RETURNING id INTO v_v;
  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id, recursos_sugeridos, criterios_sugeridos)
  VALUES (v_cont1, 'Los detectives de los sentidos',
          'Estaciones de exploración de los 5 sentidos con retos sensoriales y reflexión sobre su cuidado.',
          'ludica', 4, 'basicos', 'bs_0_10', 8, v_p, v_t, v_pr, v_v, v_recs, v_cris);

  -- ════════════════════════════════════════════════════════════════
  -- CONTENIDO 2: La materia y sus cambios
  -- ════════════════════════════════════════════════════════════════

  -- 2.1 INVESTIGATIVA: Sólido, líquido o gas
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Ciencias Naturales', 'Práctica',
     'La maestra muestra varios objetos y sustancias: una piedra, agua en un vaso, aire en un globo. Conversamos: ¿En qué se parecen y en qué se diferencian? ¿Cuál tiene forma fija? ¿Cuál toma la forma del recipiente? ¿El aire es algo? Recogemos sus ideas sobre la materia. (Práctica)',
     '40 min', v_cont2) RETURNING id INTO v_p;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Ciencias Naturales', 'Teoría',
     'Aprendemos que la MATERIA es todo lo que ocupa un lugar y tiene peso. Tiene 3 estados: SÓLIDO (forma fija, como la piedra y la madera), LÍQUIDO (toma la forma del recipiente y se puede verter, como el agua) y GASEOSO (no tiene forma y llena todo el espacio, como el aire). Damos ejemplos de cada estado de nuestro entorno. (Teoría)',
     '40 min', v_cont2) RETURNING id INTO v_t;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Ciencias Naturales', 'Producción',
     'En grupos, los estudiantes reciben varios objetos y sustancias y los clasifican en una tabla de 3 columnas: SÓLIDO, LÍQUIDO, GASEOSO. Hacen experimentos: vierten agua en distintos recipientes para ver que cambia de forma, inflan un globo para "atrapar" aire. Registran sus observaciones con dibujos en una ficha. (Producción)',
     '60 min', v_cont2) RETURNING id INTO v_pr;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Ciencias Naturales', 'Valoración',
     'Cada grupo comparte su clasificación. Reflexionamos: ¿Cómo distinguimos un sólido de un líquido? ¿El aire es materia aunque no lo veamos? ¿Dónde vemos los 3 estados en la cocina de casa? Valoramos la observación cuidadosa como herramienta de la ciencia. (Valoración)',
     '20 min', v_cont2) RETURNING id INTO v_v;
  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id, recursos_sugeridos, criterios_sugeridos)
  VALUES (v_cont2, 'Sólido, líquido o gas',
          'Clasificación experimental de objetos y sustancias según su estado, comprobando la forma de cada uno.',
          'investigativa', 4, 'basicos', 'bs_0_10', 9, v_p, v_t, v_pr, v_v, v_recs, v_cris);

  -- 2.2 LÚDICA: El laboratorio de los cambios
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Ciencias Naturales', 'Práctica',
     'Mostramos un cubo de hielo y preguntamos: ¿Qué le pasará si lo dejamos al sol? ¿Y si calentamos agua? ¿La materia puede cambiar? Los estudiantes predicen qué ocurrirá. Anotamos las predicciones para comprobarlas luego en el "laboratorio". (Práctica)',
     '40 min', v_cont2) RETURNING id INTO v_p;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Ciencias Naturales', 'Teoría',
     'Aprendemos que la materia puede CAMBIAR DE ESTADO con el calor y el frío: el hielo se DERRITE y se vuelve agua (sólido a líquido); el agua se EVAPORA y se vuelve vapor (líquido a gas); el vapor frío se vuelve agua (gas a líquido); el agua en el congelador se vuelve hielo (líquido a sólido). El calor y el frío son los responsables de estos cambios. (Teoría)',
     '40 min', v_cont2) RETURNING id INTO v_t;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Ciencias Naturales', 'Producción',
     'En el "laboratorio de los cambios" realizamos experimentos guiados: derretimos hielo y medimos cuánto tarda; observamos cómo el agua caliente produce vapor; disolvemos sal y azúcar en agua (mezclas). Cada estudiante completa una "bitácora del científico" anotando qué hizo, qué predijo y qué ocurrió realmente. (Producción)',
     '60 min', v_cont2) RETURNING id INTO v_pr;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Ciencias Naturales', 'Valoración',
     'Comparamos las predicciones con los resultados. Reflexionamos: ¿Acertamos en nuestras predicciones? ¿Qué hace que la materia cambie de estado? ¿Dónde vemos estos cambios al cocinar o al hacer dulces? Valoramos el método de predecir, observar y comprobar como forma de hacer ciencia. (Valoración)',
     '20 min', v_cont2) RETURNING id INTO v_v;
  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id, recursos_sugeridos, criterios_sugeridos)
  VALUES (v_cont2, 'El laboratorio de los cambios',
          'Experimentos de cambios de estado (derretir, evaporar, disolver) con predicción y bitácora científica.',
          'ludica', 4, 'basicos', 'bs_0_10', 9, v_p, v_t, v_pr, v_v, v_recs, v_cris);

  -- 2.3 PRODUCTIVA: Pequeños cocineros científicos
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Ciencias Naturales', 'Práctica',
     'Conversamos: ¿Han visto cómo cambian los alimentos al cocinarlos? ¿Qué le pasa al huevo cuando se fríe? ¿Y a la gelatina cuando se enfría? Los estudiantes comparten cambios que han observado en la cocina de casa. Notamos que cocinar es pura ciencia. (Práctica)',
     '40 min', v_cont2) RETURNING id INTO v_p;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Ciencias Naturales', 'Teoría',
     'Aprendemos que al preparar alimentos también ocurren cambios de la materia: el agua que hierve se evapora, la gelatina líquida se vuelve sólida al enfriar, el azúcar se disuelve en el agua formando una mezcla. Diferenciamos los cambios que se pueden revertir (derretir/congelar) de los que no (cocinar un huevo). (Teoría)',
     '40 min', v_cont2) RETURNING id INTO v_t;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Ciencias Naturales', 'Producción',
     'Preparamos una receta sencilla y segura que muestre cambios de la materia (por ejemplo, una limonada donde se disuelve azúcar, o gelatina si hay condiciones). Los estudiantes observan y registran cada cambio en una "ficha de cocina científica": qué estado tenía el ingrediente antes y después, y qué provocó el cambio (mezclar, enfriar). (Producción)',
     '60 min', v_cont2) RETURNING id INTO v_pr;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Ciencias Naturales', 'Valoración',
     'Disfrutamos del resultado y reflexionamos: ¿Qué cambios de la materia vimos al preparar nuestra receta? ¿Cuáles se pueden deshacer y cuáles no? Valoramos que la ciencia está presente en la cocina de nuestras casas y en el trabajo diario de nuestras familias. (Valoración)',
     '20 min', v_cont2) RETURNING id INTO v_v;
  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id, recursos_sugeridos, criterios_sugeridos)
  VALUES (v_cont2, 'Pequeños cocineros científicos',
          'Preparación de una receta sencilla para observar los cambios de la materia, distinguiendo los reversibles de los irreversibles.',
          'productiva', 4, 'basicos', 'bs_0_10', 9, v_p, v_t, v_pr, v_v, v_recs, v_cris);

  -- ════════════════════════════════════════════════════════════════
  -- CONTENIDO 3: El cuidado del medio ambiente
  -- ════════════════════════════════════════════════════════════════

  -- 3.1 INVESTIGATIVA: Los guardianes de la Madre Tierra
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Ciencias Naturales', 'Práctica',
     'Salimos a observar (o miramos imágenes de) nuestro entorno: ¿Hay basura en la calle o el patio? ¿El aire está limpio? ¿Los ríos están sanos? Los estudiantes identifican problemas ambientales de su comunidad y conversamos sobre cómo los hacemos las personas. (Práctica)',
     '40 min', v_cont3) RETURNING id INTO v_p;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Ciencias Naturales', 'Teoría',
     'Aprendemos qué es la CONTAMINACIÓN: cuando ensuciamos el aire, el agua o la tierra y dañamos la naturaleza. Conocemos sus causas (basura, humo, quema) y consecuencias (enfermedades, animales que mueren, ríos sucios). Aprendemos que la Madre Tierra (Pachamama) nos da todo y debemos cuidarla y devolverle el respeto. (Teoría)',
     '40 min', v_cont3) RETURNING id INTO v_t;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Ciencias Naturales', 'Producción',
     'Cada grupo investiga un problema ambiental de su comunidad y elabora un cartel-diagnóstico: cuál es el problema, qué lo causa, a qué afecta y una solución que proponen. Realizamos una pequeña acción concreta: una limpieza del patio o aula separando lo que recogemos. Documentamos la acción con dibujos. (Producción)',
     '60 min', v_cont3) RETURNING id INTO v_pr;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Ciencias Naturales', 'Valoración',
     'Cada grupo presenta su diagnóstico y su solución. Reflexionamos: ¿Qué problema ambiental me preocupa más? ¿Qué puedo hacer yo, aunque sea pequeño? Nos comprometemos como "Guardianes de la Madre Tierra" del 3°. Valoramos el cuidado del ambiente como una responsabilidad de todos. (Valoración)',
     '20 min', v_cont3) RETURNING id INTO v_v;
  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id, recursos_sugeridos, criterios_sugeridos)
  VALUES (v_cont3, 'Los guardianes de la Madre Tierra',
          'Diagnóstico de un problema ambiental de la comunidad con propuesta de solución y una acción concreta de limpieza.',
          'investigativa', 4, 'basicos', 'bs_0_10', 10, v_p, v_t, v_pr, v_v, v_recs, v_cris);

  -- 3.2 PRODUCTIVA: La estación de reciclaje
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Ciencias Naturales', 'Práctica',
     'Mostramos una bolsa con residuos limpios variados (papel, plástico, lata, cáscara). Preguntamos: ¿Toda la basura es igual? ¿Se puede aprovechar algo de esto? Los estudiantes opinan sobre qué se puede volver a usar. Despertamos la idea de separar y aprovechar los residuos. (Práctica)',
     '40 min', v_cont3) RETURNING id INTO v_p;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Ciencias Naturales', 'Teoría',
     'Aprendemos las 3R: REDUCIR (usar menos y no desperdiciar), REUTILIZAR (volver a usar las cosas, como un frasco) y RECICLAR (transformar materiales en cosas nuevas, como el papel). Aprendemos a separar los residuos: papel, plástico, orgánico (restos de comida). Cada tipo va a un lugar distinto para poder aprovecharlo. (Teoría)',
     '40 min', v_cont3) RETURNING id INTO v_t;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Ciencias Naturales', 'Producción',
     'Montamos la "Estación de reciclaje del aula": decoramos y rotulamos cajas para separar papel, plástico y orgánico. Además, cada estudiante reutiliza un material reciclable para crear algo útil (un portalápices con una lata, un florero con una botella). Exponemos las creaciones recicladas. (Producción)',
     '60 min', v_cont3) RETURNING id INTO v_pr;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Ciencias Naturales', 'Valoración',
     'Presentamos las creaciones recicladas y la estación de reciclaje. Reflexionamos: ¿Es difícil separar la basura? ¿Qué cosa reutilizable hice? ¿Cómo enseño a mi familia a reciclar? Nos comprometemos a usar la estación de reciclaje todos los días. Valoramos el reciclaje como una forma de cuidar la Madre Tierra. (Valoración)',
     '20 min', v_cont3) RETURNING id INTO v_v;
  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id, recursos_sugeridos, criterios_sugeridos)
  VALUES (v_cont3, 'La estación de reciclaje',
          'Montaje de una estación de separación de residuos y creación de objetos útiles con material reutilizado, aplicando las 3R.',
          'productiva', 4, 'basicos', 'bs_0_10', 10, v_p, v_t, v_pr, v_v, v_recs, v_cris);

  -- 3.3 CREATIVA: El mural verde de mi escuela
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Ciencias Naturales', 'Práctica',
     'Imaginamos juntos: ¿Cómo sería nuestra comunidad si todos cuidáramos la naturaleza? Los estudiantes describen una comunidad limpia, con árboles, aire puro y animales sanos. Proponemos crear un gran mural que muestre ese sueño y nos inspire a cuidarla. (Práctica)',
     '40 min', v_cont3) RETURNING id INTO v_p;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Ciencias Naturales', 'Teoría',
     'Repasamos e integramos todo lo aprendido sobre el cuidado del ambiente: no contaminar, aplicar las 3R, cuidar el agua, las plantas y los animales, respetar la Madre Tierra. Acordamos los mensajes y elementos que tendrá el mural para transmitir estas ideas a toda la escuela. (Teoría)',
     '40 min', v_cont3) RETURNING id INTO v_t;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Ciencias Naturales', 'Producción',
     'Elaboramos entre todos el "Mural verde de mi escuela" en un papelógrafo grande: cada estudiante aporta un elemento (un árbol, un río limpio, un cartel con un mensaje ecológico, un animal, una acción de reciclaje). Usamos material reciclado en el mural. Lo colocamos en un lugar visible de la escuela. (Producción)',
     '60 min', v_cont3) RETURNING id INTO v_pr;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Ciencias Naturales', 'Valoración',
     'Contemplamos el mural terminado y cada estudiante explica su aporte. Reflexionamos sobre todo el año: ¿Qué aprendí sobre cuidar la naturaleza y mi cuerpo? ¿Qué hábito nuevo tengo? Cada estudiante dice un compromiso final con la Madre Tierra. Valoramos nuestro papel como cuidadores de la vida. (Valoración)',
     '20 min', v_cont3) RETURNING id INTO v_v;
  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id, recursos_sugeridos, criterios_sugeridos)
  VALUES (v_cont3, 'El mural verde de mi escuela',
          'Creación colectiva de un mural ecológico con material reciclado que integra los aprendizajes del cuidado ambiental del año.',
          'creativa', 4, 'basicos', 'bs_0_10', 10, v_p, v_t, v_pr, v_v, v_recs, v_cris);

END $seed$;
