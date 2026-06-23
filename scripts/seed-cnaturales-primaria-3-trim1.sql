-- ════════════════════════════════════════════════════════════════════
-- CATÁLOGO: Ciencias Naturales · Primaria · 3° · Trimestre 1
-- 3 contenidos × 3 secuencias = 9 secuencias + 36 momentos
-- ════════════════════════════════════════════════════════════════════

DO $seed$
DECLARE
  v_obj1 uuid; v_obj2 uuid;
  v_cri_ser uuid; v_cri_sab uuid; v_cri_hac uuid;
  v_rec_minedu1 uuid; v_rec_minedu2 uuid; v_rec_lupa uuid; v_rec_lamina uuid; v_rec_huerto uuid;
  v_cont1 uuid; v_cont2 uuid; v_cont3 uuid;
  v_p uuid; v_t uuid; v_pr uuid; v_v uuid;
  v_recs uuid[]; v_cris uuid[];
BEGIN
  -- ── OBJETIVOS ────────────────────────────────────────────────────
  INSERT INTO public.cat_objetivos_aprendizaje (nivel, area, grado, trimestre, num_pdc, texto, variante, ejes) VALUES
    ('Primaria', 'Ciencias Naturales', '3°', 1, 1,
     'Desarrollamos saberes y conocimientos sobre los seres vivos, el cuerpo humano y los elementos del entorno natural (agua, suelo y aire), mediante la observación, la experimentación y el diálogo con la comunidad, para fortalecer prácticas de cuidado de la salud y de la Madre Tierra.',
     1, ARRAY['Educación en convivencia con la Madre Tierra y salud comunitaria']) RETURNING id INTO v_obj1;
  INSERT INTO public.cat_objetivos_aprendizaje (nivel, area, grado, trimestre, num_pdc, texto, variante, ejes) VALUES
    ('Primaria', 'Ciencias Naturales', '3°', 1, 1,
     'Identificamos y valoramos los seres vivos del entorno, las funciones básicas del cuerpo humano y los elementos naturales esenciales para la vida, a través de actividades de investigación, producción y reflexión, en armonía con los saberes ancestrales y la convivencia con la naturaleza.',
     2, ARRAY['Educación en convivencia con la Madre Tierra', 'Educación intracultural']) RETURNING id INTO v_obj2;

  -- ── CRITERIOS ────────────────────────────────────────────────────
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria', 'Ciencias Naturales', 'SER',
     'Demuestra respeto y curiosidad por los seres vivos del entorno, cuida su cuerpo con hábitos de higiene y alimentación, y manifiesta actitudes de protección hacia la Madre Tierra.',
     'actitudinal') RETURNING id INTO v_cri_ser;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria', 'Ciencias Naturales', 'SABER',
     'Identifica las características de los seres vivos, las partes y funciones básicas del cuerpo humano, y reconoce la importancia del agua, el suelo y el aire para la vida en la comunidad.',
     'conceptual') RETURNING id INTO v_cri_sab;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria', 'Ciencias Naturales', 'HACER',
     'Observa, clasifica y registra seres vivos del entorno; practica hábitos de cuidado personal; y aplica acciones concretas de cuidado del agua, el suelo y el aire en la escuela y la familia.',
     'procedimental') RETURNING id INTO v_cri_hac;

  -- ── RECURSOS ─────────────────────────────────────────────────────
  INSERT INTO public.cat_recursos_didacticos (area, nivel, tipo, titulo, descripcion, autor, anio) VALUES
    ('Ciencias Naturales', 'Primaria', 'texto',
     'Texto de aprendizaje de Ciencias Naturales - 3° Primaria',
     'Texto oficial del Ministerio de Educación con contenidos sobre seres vivos, cuerpo humano y elementos naturales.',
     'Ministerio de Educación', 2025) RETURNING id INTO v_rec_minedu1;
  INSERT INTO public.cat_recursos_didacticos (area, nivel, tipo, titulo, descripcion, autor, anio) VALUES
    ('Ciencias Naturales', 'Primaria', 'texto',
     'Prontuario de mis aprendizajes - 3° Primaria',
     'Cuadernillo de actividades complementarias del MinEdu para 3° de Primaria.',
     'Ministerio de Educación', 2024) RETURNING id INTO v_rec_minedu2;
  INSERT INTO public.cat_recursos_didacticos (area, nivel, tipo, titulo, descripcion) VALUES
    ('Ciencias Naturales', 'Primaria', 'material',
     'Lupas, frascos transparentes y libreta de campo',
     'Lupas plásticas (al menos 6 por aula), frascos de vidrio transparentes con tapa para observación de pequeños seres vivos, libretas y lápices para registro de campo.') RETURNING id INTO v_rec_lupa;
  INSERT INTO public.cat_recursos_didacticos (area, nivel, tipo, titulo, descripcion) VALUES
    ('Ciencias Naturales', 'Primaria', 'material',
     'Láminas del cuerpo humano y de seres vivos',
     'Láminas didácticas con dibujos del cuerpo humano (sistemas), animales y plantas comunes del entorno boliviano. Pueden ser impresas o dibujadas en papelógrafos.') RETURNING id INTO v_rec_lamina;
  INSERT INTO public.cat_recursos_didacticos (area, nivel, tipo, titulo, descripcion) VALUES
    ('Ciencias Naturales', 'Primaria', 'material',
     'Materiales para huerto escolar y experimentos',
     'Semillas (rabanito, perejil, cebolla), tierra, macetas o cajones de madera, regadera, palitas pequeñas. Para experimentos: vasos transparentes, agua, sal, aceite, vinagre, papel filtro.') RETURNING id INTO v_rec_huerto;

  v_recs := ARRAY[v_rec_minedu1, v_rec_minedu2, v_rec_lupa, v_rec_lamina, v_rec_huerto];
  v_cris := ARRAY[v_cri_ser, v_cri_sab, v_cri_hac];

  -- ── CONTENIDOS ───────────────────────────────────────────────────
  INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador) VALUES
    ('Primaria', 'Ciencias Naturales', '3°', 1,
     'Los seres vivos: características y diversidad',
     'Características de los seres vivos: nacen, crecen, se alimentan, se reproducen y mueren. Diversidad de animales (mamíferos, aves, peces, reptiles, anfibios, insectos) y plantas (árboles, arbustos, hierbas) del entorno boliviano.',
     1, 4, 'Educación en convivencia con la Madre Tierra') RETURNING id INTO v_cont1;
  INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador) VALUES
    ('Primaria', 'Ciencias Naturales', '3°', 1,
     'El cuerpo humano: partes y cuidado básico',
     'Partes del cuerpo humano y sus funciones generales. Importancia de la alimentación saludable, la higiene personal y el descanso. Hábitos diarios de cuidado de la salud.',
     2, 4, 'Educación para la producción') RETURNING id INTO v_cont2;
  INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador) VALUES
    ('Primaria', 'Ciencias Naturales', '3°', 1,
     'El agua, el suelo y el aire: cuidemos la Madre Tierra',
     'Características y usos del agua, el suelo y el aire. Su importancia para los seres vivos. Acciones cotidianas de cuidado y conservación. Contaminación y formas de prevenirla en la escuela y la familia.',
     3, 4, 'Educación en convivencia con la Madre Tierra') RETURNING id INTO v_cont3;

  -- ════════════════════════════════════════════════════════════════
  -- CONTENIDO 1: Los seres vivos
  -- ════════════════════════════════════════════════════════════════

  -- 1.1 INVESTIGATIVA: Cazadores de seres vivos
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Ciencias Naturales', 'Práctica',
     'Conversamos en círculo: ¿Qué seres vivos has visto hoy? ¿Cuáles viven cerca de tu casa? Nos transformamos en "Cazadores de seres vivos" con lupa y libreta de campo. Salimos al patio, jardín o zona verde de la unidad educativa. Observamos durante 20 minutos buscando hormigas, mariposas, arañas, lombrices, hierbas, árboles, musgos. Anotamos en la libreta con dibujos lo que vemos: ¿dónde está? ¿cuántos hay? ¿qué hace? (Práctica)',
     '40 min', v_cont1) RETURNING id INTO v_p;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Ciencias Naturales', 'Teoría',
     'De vuelta al aula, aprendemos las características de los seres vivos: NACEN, CRECEN, SE ALIMENTAN, SE REPRODUCEN y MUEREN. Conocemos los grupos: animales (mamíferos como el perro, aves como el gorrión, insectos como la hormiga) y plantas (árboles, arbustos, hierbas). Comparamos un ser vivo con un objeto no vivo (una piedra): ¿qué los diferencia? Hacemos un cuadro grande con dos columnas en la pizarra. (Teoría)',
     '40 min', v_cont1) RETURNING id INTO v_t;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Ciencias Naturales', 'Producción',
     'Cada estudiante elabora una "Ficha del cazador" con los seres vivos que descubrió: dibuja a uno (animal o planta), escribe dónde lo encontró, qué grupo es y qué características de los seres vivos demuestra (¿cómo se alimenta? ¿dónde vive?). Reunimos todas las fichas en un "Catálogo de seres vivos del 3°" que pegamos en la pared. Lo presentamos al curso. (Producción)',
     '60 min', v_cont1) RETURNING id INTO v_pr;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Ciencias Naturales', 'Valoración',
     'Reflexionamos como cazadores-investigadores: ¿Qué ser vivo me sorprendió más? ¿Qué aprendí sobre los seres vivos que no sabía antes? ¿Por qué es importante respetar a todos los seres vivos por más pequeños que sean? ¿Cómo voy a cuidarlos desde hoy? Nos despedimos con un compromiso personal de cuidado. (Valoración)',
     '20 min', v_cont1) RETURNING id INTO v_v;
  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, requiere_salir_aula, fuera_aula_descripcion, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id, recursos_sugeridos, criterios_sugeridos)
  VALUES (v_cont1, 'Cazadores de seres vivos',
          'Observación de campo con lupa y libreta, identificación de características y elaboración de un catálogo del aula.',
          'investigativa', 4, 'basicos', 'bs_10_30', true, 'Recorrido por patio, jardín o zona verde cercana. Lupas recomendadas pero no imprescindibles.', 2,
          v_p, v_t, v_pr, v_v, v_recs, v_cris);

  -- 1.2 CULTURAL: Los seres vivos de mi comunidad
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Ciencias Naturales', 'Práctica',
     'Conversamos en círculo: ¿Qué animales hay en tu casa o cerca? ¿Qué plantas crece tu familia? ¿Para qué las usan? Cada estudiante comparte uno o dos seres vivos que conoce de su entorno familiar. La maestra anota en la pizarra y agrupa: animales de granja (gallina, oveja, vaca, cerdo, llama), animales silvestres (ratón, lagartija, pájaros), plantas de comida (papa, maíz, quinua, frutas) y plantas medicinales (manzanilla, coca, eucalipto, malva). (Práctica)',
     '40 min', v_cont1) RETURNING id INTO v_p;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Ciencias Naturales', 'Teoría',
     'Aprendemos sobre la relación entre los seres vivos y la comunidad: nuestros abuelos saben mucho sobre plantas medicinales y crianza de animales. Conocemos que en Bolivia tenemos seres vivos únicos: la llama, el alpaca, el cóndor, el oso jucumari, la quinua, la chirimoya, la cantuta. Aprendemos que cada ser vivo cumple un rol importante en la comunidad: nos da alimento, abrigo, medicina, compañía, alegría. (Teoría)',
     '40 min', v_cont1) RETURNING id INTO v_t;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Ciencias Naturales', 'Producción',
     'Como tarea breve, los estudiantes preguntan en casa a sus padres o abuelos: ¿qué planta o animal era importante para ellos cuando eran niños? Al día siguiente compartimos. Elaboramos juntos un "Álbum de los seres vivos de nuestra comunidad" en papelógrafos grandes con tres columnas: nombre del ser vivo, ¿para qué nos sirve?, y quién en mi familia sabe sobre él. Cada estudiante aporta al menos 2 entradas. (Producción)',
     '60 min', v_cont1) RETURNING id INTO v_pr;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Ciencias Naturales', 'Valoración',
     'Reflexionamos: ¿Qué aprendí de los seres vivos de mi comunidad? ¿Por qué es importante que los abuelos compartan sus saberes? ¿Qué pasaría si un animal o planta de nuestra comunidad desapareciera? ¿Cómo voy a cuidar los seres vivos que conozco? Cada uno cuenta su saber favorito aprendido en casa. (Valoración)',
     '20 min', v_cont1) RETURNING id INTO v_v;
  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id, recursos_sugeridos, criterios_sugeridos)
  VALUES (v_cont1, 'Los seres vivos de mi comunidad',
          'Diálogo con saberes familiares: animales de granja, plantas medicinales y especies bolivianas únicas. Álbum colectivo.',
          'cultural', 4, 'basicos', 'bs_0_10', 2, v_p, v_t, v_pr, v_v, v_recs, v_cris);

  -- 1.3 LÚDICA: El juego de los reinos
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Ciencias Naturales', 'Práctica',
     'Empezamos con el juego "Soy un ser vivo": cada estudiante recibe una tarjeta con el nombre de un ser vivo (gato, mariposa, eucalipto, rosa, hormiga, llama, etc.) y debe imitar cómo se mueve, se alimenta o suena, sin decir su nombre. Los demás adivinan. Después, hacemos el juego "¿A qué grupo perteneces?": los estudiantes se agrupan según si su ser vivo es animal o planta, y dentro de animales si es mamífero, ave, pez, reptil o insecto. (Práctica)',
     '40 min', v_cont1) RETURNING id INTO v_p;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Ciencias Naturales', 'Teoría',
     'Aprendemos a clasificar los seres vivos en dos grandes grupos: ANIMALES y PLANTAS. Dentro de los animales conocemos los subgrupos: MAMÍFEROS (tienen pelo, dan leche), AVES (tienen plumas, ponen huevos), PECES (viven en agua, tienen escamas), REPTILES (piel con escamas, ponen huevos), INSECTOS (6 patas, antenas). Dentro de las plantas: ÁRBOLES (grandes, tronco leñoso), ARBUSTOS (medianos), HIERBAS (pequeñas, tallo blando). Hacemos un esquema en la pizarra. (Teoría)',
     '40 min', v_cont1) RETURNING id INTO v_t;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Ciencias Naturales', 'Producción',
     'Cada estudiante elabora "Mi tarjeta de identidad de ser vivo": elige un ser vivo, lo dibuja, escribe su nombre y a qué grupo pertenece, qué come, dónde vive y qué característica especial tiene. Después jugamos al "memorice de seres vivos" intercambiando tarjetas con compañeros. Finalmente armamos un "Árbol gigante de la clasificación" en la pared con todas las tarjetas pegadas en sus ramas correspondientes. (Producción)',
     '60 min', v_cont1) RETURNING id INTO v_pr;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Ciencias Naturales', 'Valoración',
     'Reflexionamos: ¿Qué fue lo más divertido del juego? ¿Qué grupo de seres vivos me cuesta más recordar? ¿Qué ser vivo me gustaría conocer en persona? ¿Aprendí algo nuevo sobre la diversidad de la vida? Compartimos un dato curioso sobre nuestro ser vivo favorito. (Valoración)',
     '20 min', v_cont1) RETURNING id INTO v_v;
  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id, recursos_sugeridos, criterios_sugeridos)
  VALUES (v_cont1, 'El juego de los reinos',
          'Juego corporal de imitar seres vivos, clasificación animal/planta y árbol gigante de la diversidad en el aula.',
          'ludica', 4, 'basicos', 'bs_0_10', 2, v_p, v_t, v_pr, v_v, v_recs, v_cris);

  -- ════════════════════════════════════════════════════════════════
  -- CONTENIDO 2: El cuerpo humano
  -- ════════════════════════════════════════════════════════════════

  -- 2.1 PRODUCTIVA: Mi lonchera saludable
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Ciencias Naturales', 'Práctica',
     'Comenzamos preguntando: ¿Qué desayunaste hoy? ¿Qué traes para el recreo? Compartimos lo que cada uno trae en su lonchera o mochila. Conversamos qué les hace sentirse fuertes y con energía. La maestra trae frutas, panes integrales, frutos secos o lo que esté disponible. Los estudiantes los observan, los huelen y los prueban. Hablamos sobre cómo nuestro cuerpo necesita alimentos para crecer fuerte y sano. (Práctica)',
     '40 min', v_cont2) RETURNING id INTO v_p;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Ciencias Naturales', 'Teoría',
     'Aprendemos sobre las partes del cuerpo humano (cabeza, tronco, extremidades) y las funciones básicas: respirar (con los pulmones), comer (con la boca y digerir con el estómago), moverse (con músculos y huesos), pensar (con el cerebro). Conocemos los tres grupos de alimentos: ENERGÉTICOS (cereales, papa, pan, dan energía), CONSTRUCTORES (carne, huevo, leche, queso, forman músculos) y REGULADORES (frutas y verduras, dan vitaminas). Dibujamos el plato saludable en la pizarra. (Teoría)',
     '40 min', v_cont2) RETURNING id INTO v_t;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Ciencias Naturales', 'Producción',
     'Cada estudiante diseña en su cuaderno "Mi lonchera saludable de la semana": dibuja 5 loncheras (una por cada día de clase), incluyendo un alimento de cada grupo (un energético, un constructor y un regulador). En grupos, preparamos una "Lonchera modelo" usando alimentos reales o dibujados en cartulina, la presentamos y explicamos por qué es saludable. Llevamos a casa el dibujo del plato saludable para compartir con la familia. (Producción)',
     '60 min', v_cont2) RETURNING id INTO v_pr;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Ciencias Naturales', 'Valoración',
     'Reflexionamos: ¿Qué alimento nuevo aprendí a valorar? ¿Cuál es mi grupo de alimentos favorito? ¿Qué voy a cambiar en mi alimentación desde mañana? ¿Cómo le voy a explicar a mi mamá o papá lo del plato saludable? Cada uno comparte su compromiso de salud personal. (Valoración)',
     '20 min', v_cont2) RETURNING id INTO v_v;
  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id, recursos_sugeridos, criterios_sugeridos)
  VALUES (v_cont2, 'Mi lonchera saludable',
          'Cuerpo humano, grupos de alimentos, plato saludable boliviano y diseño de loncheras semanales para casa.',
          'productiva', 4, 'mixto', 'bs_10_30', 3, v_p, v_t, v_pr, v_v, v_recs, v_cris);

  -- 2.2 CREATIVA: El gran mapa del cuerpo
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Ciencias Naturales', 'Práctica',
     'En el patio, los estudiantes se acuestan en parejas sobre papelógrafos grandes. Uno se acuesta y el otro dibuja su silueta del cuerpo con marcador grueso. Después intercambian. Cada quien recorta su propia silueta. De regreso al aula, observamos las siluetas y conversamos: ¿qué partes del cuerpo vemos por fuera? ¿qué hay por dentro que no se ve? Compartimos lo que sabemos del cuerpo. (Práctica)',
     '40 min', v_cont2) RETURNING id INTO v_p;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Ciencias Naturales', 'Teoría',
     'Aprendemos las partes del cuerpo humano: CABEZA (cabello, cara con ojos, nariz, boca, orejas), CUELLO, TRONCO (pecho, espalda, abdomen), EXTREMIDADES SUPERIORES (hombros, brazos, manos), EXTREMIDADES INFERIORES (piernas, pies). Por dentro tenemos órganos importantes: el corazón que late, los pulmones que respiran, el estómago que digiere, el cerebro que piensa. Aprendemos los hábitos de higiene: bañarse, lavarse los dientes, lavar las manos antes de comer, dormir bien. (Teoría)',
     '40 min', v_cont2) RETURNING id INTO v_t;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Ciencias Naturales', 'Producción',
     'Cada estudiante decora "su mapa del cuerpo": pinta y rotula las partes externas (cabello, ojos, boca, brazos, etc.) con marcadores y crayolas. Después dibuja por dentro los órganos básicos: el corazón en el pecho, los pulmones al lado, el estómago en el abdomen, el cerebro en la cabeza. Agrega ícono de un cepillo de dientes en la boca, jabón en las manos, una cama al lado para representar los hábitos de cuidado. Montamos una "Galería del cuerpo humano" en las paredes del aula. (Producción)',
     '60 min', v_cont2) RETURNING id INTO v_pr;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Ciencias Naturales', 'Valoración',
     'Reflexionamos frente a nuestra silueta decorada: ¿Qué cuido bien de mi cuerpo? ¿Qué necesito cuidar más? ¿Qué órgano me parece más asombroso? ¿Cómo me sentí dibujándome a tamaño real? Cada uno escribe en la silueta un hábito de cuidado que se compromete a hacer todos los días. (Valoración)',
     '20 min', v_cont2) RETURNING id INTO v_v;
  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id, recursos_sugeridos, criterios_sugeridos)
  VALUES (v_cont2, 'El gran mapa del cuerpo',
          'Siluetas a tamaño real en papelógrafo, rotulado de partes externas y órganos internos, hábitos de cuidado.',
          'creativa', 4, 'mixto', 'bs_10_30', 3, v_p, v_t, v_pr, v_v, v_recs, v_cris);

  -- 2.3 INTEGRADA: El doctor del aula
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Ciencias Naturales', 'Práctica',
     'Conversamos en círculo: ¿Alguna vez te enfermaste? ¿Quién te cuidó? ¿Qué hizo para que te sientas mejor? Compartimos historias breves. Después la maestra presenta una "Consulta médica imaginaria": coloca un paciente de juguete (o un dibujo grande) y trae síntomas (dolor de panza, tos, herida en la rodilla, ojos rojos). Los estudiantes en grupos proponen qué le pasa al paciente y qué consejos darle. (Práctica)',
     '40 min', v_cont2) RETURNING id INTO v_p;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Ciencias Naturales', 'Teoría',
     'Aprendemos las partes principales del cuerpo y sus funciones (boca-comer, pulmones-respirar, corazón-latir, piernas-caminar, manos-tomar). Conocemos las enfermedades comunes en niños y cómo prevenirlas: gripe (lavarse las manos, taparse al toser), diarrea (lavar bien los alimentos, hervir el agua), dolor de muelas (cepillarse 2 veces al día). Aprendemos los pasos básicos: lavar herida con agua y jabón, decirle a un adulto cuando algo duele, no automedicarse. (Teoría)',
     '40 min', v_cont2) RETURNING id INTO v_t;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Ciencias Naturales', 'Producción',
     'Montamos "El consultorio del 3°" en un rincón del aula con un escritorio, un papelógrafo de receta y un estetoscopio de juguete (puede ser de cartón). Por turnos, los estudiantes hacen el rol de "doctor del día" y "paciente del día". Atienden 4-5 casos: dolor de panza, herida, gripe, dolor de muelas, ojo rojo. El doctor pregunta al paciente, da consejos de cuidado y prevención (no recetas), y escribe la "receta" en el papelógrafo. Finalmente cada estudiante elabora su "Diario del cuidado": un cuadro con sus hábitos saludables del día. (Producción)',
     '60 min', v_cont2) RETURNING id INTO v_pr;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Ciencias Naturales', 'Valoración',
     'Reflexionamos: ¿Cómo me sentí siendo doctor? ¿Cómo me sentí siendo paciente? ¿Qué consejo me llevo de hoy? ¿Por qué es importante prevenir antes de curar? ¿A quién le voy a contar lo que aprendí? Compartimos los hábitos que vamos a empezar a hacer en casa. (Valoración)',
     '20 min', v_cont2) RETURNING id INTO v_v;
  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id, recursos_sugeridos, criterios_sugeridos)
  VALUES (v_cont2, 'El doctor del aula',
          'Juego de rol con consultorio médico, casos comunes y diario de hábitos saludables. Integra cuerpo, salud y prevención.',
          'integrada', 4, 'basicos', 'bs_0_10', 3, v_p, v_t, v_pr, v_v, v_recs, v_cris);

  -- ════════════════════════════════════════════════════════════════
  -- CONTENIDO 3: El agua, el suelo y el aire
  -- ════════════════════════════════════════════════════════════════

  -- 3.1 INVESTIGATIVA: Mini-laboratorio del medio ambiente
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Ciencias Naturales', 'Práctica',
     'Convertimos el aula en un "mini-laboratorio del medio ambiente". La maestra trae 3 vasos transparentes y 3 muestras: agua de la pila, agua con tierra y agua con un poco de aceite. Los estudiantes observan, huelen y describen. Luego, recogemos 3 muestras de suelo de diferentes lugares (jardín, patio cerca de basura, suelo natural) y las observamos con lupa. Soplamos un globo y conversamos: ¿qué llenó el globo? ¿qué es el aire? (Práctica)',
     '40 min', v_cont3) RETURNING id INTO v_p;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Ciencias Naturales', 'Teoría',
     'Aprendemos sobre los tres elementos esenciales para la vida: AGUA (sin ella no podemos vivir; viene de ríos, lagos, lluvia; debe ser limpia para beber), SUELO (donde crecen las plantas, vive lombrices, gusanos; nos da el alimento) y AIRE (lo respiramos sin parar; sin él no vivimos ni un minuto). Conocemos qué pasa cuando se contaminan: agua con basura mata peces, suelo con químicos mata plantas, aire con humo nos enferma los pulmones. (Teoría)',
     '40 min', v_cont3) RETURNING id INTO v_t;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Ciencias Naturales', 'Producción',
     'Hacemos 3 experimentos cortos en grupos. EXPERIMENTO 1: Filtramos agua con tierra usando papel filtro o tela; observamos qué queda. EXPERIMENTO 2: Plantamos una semilla de rabanito o frijol en un vaso con tierra de jardín y otra en arena seca; las regamos diariamente para ver cuál crece mejor. EXPERIMENTO 3: Atrapamos aire en una bolsa transparente y la apretamos para sentir su presencia. Cada estudiante anota observaciones en su "Cuaderno del científico" con dibujos. (Producción)',
     '60 min', v_cont3) RETURNING id INTO v_pr;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Ciencias Naturales', 'Valoración',
     'Reflexionamos como mini-científicos: ¿Qué experimento me sorprendió más? ¿Qué descubrí del agua, el suelo o el aire? ¿Qué hago en casa que ayuda a cuidarlos? ¿Qué quiero cambiar? Nos comprometemos cada uno con una acción concreta: cerrar la pila al cepillarse, no botar basura al suelo, no quemar plásticos. Anotamos nuestro compromiso en el cuaderno. (Valoración)',
     '20 min', v_cont3) RETURNING id INTO v_v;
  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id, recursos_sugeridos, criterios_sugeridos)
  VALUES (v_cont3, 'Mini-laboratorio del medio ambiente',
          '3 experimentos científicos: filtrar agua, comparar suelos para sembrar, atrapar aire. Cuaderno del científico.',
          'investigativa', 4, 'mixto', 'bs_10_30', 4, v_p, v_t, v_pr, v_v, v_recs, v_cris);

  -- 3.2 CULTURAL: Los cuidadores de la Pachamama
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Ciencias Naturales', 'Práctica',
     'Conversamos en círculo: ¿Has escuchado hablar de la Pachamama o Madre Tierra? ¿Qué te han contado en tu casa? Cada estudiante comparte lo que sabe. La maestra cuenta una historia breve sobre cómo nuestros abuelos siempre han pedido permiso a la Madre Tierra antes de sembrar, cómo han cuidado el agua de los ríos y han respetado a los animales. Conversamos: ¿qué hacemos hoy que cuida o daña la Madre Tierra? (Práctica)',
     '40 min', v_cont3) RETURNING id INTO v_p;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Ciencias Naturales', 'Teoría',
     'Aprendemos sobre el agua, el suelo y el aire desde la cosmovisión boliviana: en muchas culturas la Tierra es vista como nuestra madre que nos provee de alimento y agua. Conocemos prácticas tradicionales: la "ayni" o trabajo recíproco para cuidar fuentes de agua, la chacra rotativa para no agotar el suelo, las "challas" para agradecer. Aprendemos que el cuidado no es solo conocimiento, sino una forma de ser y relacionarse. Vinculamos con los 3 elementos: agua = vida, suelo = alimento, aire = respiración. (Teoría)',
     '40 min', v_cont3) RETURNING id INTO v_t;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Ciencias Naturales', 'Producción',
     'Elaboramos un "Decálogo de cuidadores de la Pachamama" en grupos: cada grupo escribe 3 compromisos para cuidar el agua, 3 para cuidar el suelo y 3 para cuidar el aire. Los presentamos en papelógrafos decorados con motivos andinos, amazónicos o de la región. Después, en una pequeña ceremonia en el patio, cada estudiante riega una planta o esparce un puñado de semillas como gesto simbólico de cuidado y agradecimiento. (Producción)',
     '60 min', v_cont3) RETURNING id INTO v_pr;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Ciencias Naturales', 'Valoración',
     'Reflexionamos como cuidadores: ¿Qué aprendí de mis abuelos sobre el cuidado de la Tierra? ¿Por qué es importante el agradecimiento? ¿Qué compromiso me llevo a casa? ¿Qué le voy a contar a mi familia? Cada estudiante elige uno de los 9 compromisos del decálogo y lo lleva escrito en un papelito a casa para recordarlo. (Valoración)',
     '20 min', v_cont3) RETURNING id INTO v_v;
  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, requiere_salir_aula, fuera_aula_descripcion, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id, recursos_sugeridos, criterios_sugeridos)
  VALUES (v_cont3, 'Los cuidadores de la Pachamama',
          'Cosmovisión boliviana del cuidado: ayni, challas, chacra rotativa. Decálogo de cuidadores y ceremonia simbólica en el patio.',
          'cultural', 4, 'basicos', 'bs_0_10', true, 'Pequeña ceremonia simbólica en el patio o jardín de la unidad educativa.', 4,
          v_p, v_t, v_pr, v_v, v_recs, v_cris);

  -- 3.3 LÚDICA: Detectives de la contaminación
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Ciencias Naturales', 'Práctica',
     'Nos transformamos en "Detectives de la contaminación" con libreta y lápiz. Recorremos el aula, los pasillos, el patio y los alrededores cercanos buscando situaciones que dañan al agua, suelo o aire: una pila abierta goteando, basura en el suelo, humo de un vehículo cerca, papeles sueltos. Cada uno anota o dibuja al menos 5 "pruebas". Volvemos al aula y compartimos lo que encontramos. (Práctica)',
     '40 min', v_cont3) RETURNING id INTO v_p;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Ciencias Naturales', 'Teoría',
     'Aprendemos los tipos de contaminación: del AGUA (jabones, aceites, basura en ríos), del SUELO (plásticos, pilas, químicos), y del AIRE (humo, polvo, gases). Conocemos sus consecuencias: peces que mueren, plantas que no crecen, niños con tos. Aprendemos las 3 acciones clave: REDUCIR (usar menos plástico), REUTILIZAR (dar segundo uso a las cosas) y RECICLAR (separar basura). Jugamos al "Bingo de la contaminación" con tarjetas. (Teoría)',
     '40 min', v_cont3) RETURNING id INTO v_t;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Ciencias Naturales', 'Producción',
     'Cada estudiante elabora un "Cartel de detective ambiental": elige una situación de contaminación que vio y dibuja en grande "ANTES" y "DESPUÉS" mostrando la solución. Pegamos todos los carteles en una "Galería de soluciones" en los pasillos de la unidad educativa para que toda la escuela los vea. Después montamos un "Rincón de las 3 R" con cajas para separar plástico, papel y orgánico, decoradas por los estudiantes. (Producción)',
     '60 min', v_cont3) RETURNING id INTO v_pr;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Ciencias Naturales', 'Valoración',
     'Reflexionamos como detectives: ¿Qué situación de contaminación me impresionó más? ¿Cuál fue la pista más oculta que descubrí? ¿Qué solución me parece más fácil de hacer? ¿A quién voy a invitar a ser detective conmigo? Compartimos un compromiso de detective ambiental para el siguiente trimestre. (Valoración)',
     '20 min', v_cont3) RETURNING id INTO v_v;
  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, requiere_salir_aula, fuera_aula_descripcion, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id, recursos_sugeridos, criterios_sugeridos)
  VALUES (v_cont3, 'Detectives de la contaminación',
          'Recorrido detectivesco buscando pistas de contaminación, las 3 Rs y Galería de soluciones de antes-después.',
          'ludica', 4, 'basicos', 'bs_0_10', true, 'Recorrido por aula, pasillos, patio y alrededores cercanos de la unidad educativa.', 4,
          v_p, v_t, v_pr, v_v, v_recs, v_cris);

END;
$seed$;

-- Verificación
SELECT 'secuencias_total' AS tabla, count(*) AS n
  FROM public.cat_secuencias_didacticas s
  JOIN public.cat_contenidos c ON c.id = s.contenido_id
 WHERE c.area = 'Ciencias Naturales' AND c.nivel = 'Primaria' AND c.grado = '3°' AND c.trimestre = 1;
