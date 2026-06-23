-- ════════════════════════════════════════════════════════════════════
-- CATÁLOGO: Ciencias Naturales · Primaria · 3° · Trimestre 2
-- 3 contenidos × 3 secuencias = 9 secuencias + 36 momentos
-- ════════════════════════════════════════════════════════════════════

DO $seed$
DECLARE
  v_obj1 uuid; v_obj2 uuid;
  v_cri_ser uuid; v_cri_sab uuid; v_cri_hac uuid;
  v_rec_texto uuid; v_rec_pron uuid; v_rec_lab uuid; v_rec_lupa uuid; v_rec_semillas uuid;
  v_cont1 uuid; v_cont2 uuid; v_cont3 uuid;
  v_p uuid; v_t uuid; v_pr uuid; v_v uuid;
  v_recs uuid[]; v_cris uuid[];
BEGIN
  -- ── OBJETIVOS ────────────────────────────────────────────────────
  INSERT INTO public.cat_objetivos_aprendizaje (nivel, area, grado, trimestre, num_pdc, texto, variante, ejes) VALUES
    ('Primaria', 'Ciencias Naturales', '3°', 2, 1,
     'Desarrollamos la comprensión del agua y sus estados, las partes y funciones de las plantas y la clasificación de los animales, mediante la observación, la experimentación sencilla y el cuidado de seres vivos, para fortalecer la conciencia ambiental y la convivencia armónica con la Madre Tierra.',
     1, ARRAY['Educación en convivencia con la naturaleza y salud comunitaria']) RETURNING id INTO v_obj1;
  INSERT INTO public.cat_objetivos_aprendizaje (nivel, area, grado, trimestre, num_pdc, texto, variante, ejes) VALUES
    ('Primaria', 'Ciencias Naturales', '3°', 2, 1,
     'Identificamos los estados y el ciclo del agua, reconocemos las partes de la planta y su utilidad, y clasificamos a los animales según sus características, a través de experimentos, cultivos y observación de la fauna, valorando el cuidado de la naturaleza y los recursos de nuestra comunidad.',
     2, ARRAY['Educación en convivencia con la naturaleza y salud comunitaria']) RETURNING id INTO v_obj2;

  -- ── CRITERIOS ────────────────────────────────────────────────────
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria', 'Ciencias Naturales', 'SER',
     'Valora el agua y los seres vivos como parte de la Madre Tierra, demuestra responsabilidad en el cuidado de plantas y animales y muestra actitudes de respeto y solidaridad en el trabajo en equipo.',
     'actitudinal') RETURNING id INTO v_cri_ser;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria', 'Ciencias Naturales', 'SABER',
     'Conoce los estados y el ciclo del agua, las partes de la planta y sus funciones, y los criterios de clasificación de los animales (vertebrados e invertebrados, hábitat y alimentación).',
     'conceptual') RETURNING id INTO v_cri_sab;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria', 'Ciencias Naturales', 'HACER',
     'Realiza experimentos sencillos sobre los estados del agua, cultiva y observa el crecimiento de una planta y elabora cuadros de clasificación de animales de su entorno.',
     'procedimental') RETURNING id INTO v_cri_hac;

  -- ── RECURSOS ─────────────────────────────────────────────────────
  INSERT INTO public.cat_recursos_didacticos (area, nivel, tipo, titulo, descripcion, autor, anio) VALUES
    ('Ciencias Naturales', 'Primaria', 'texto',
     'Texto de aprendizaje de Ciencias Naturales - 3° Primaria',
     'Texto oficial del Ministerio de Educación con contenidos sobre el agua, las plantas y los animales.',
     'Ministerio de Educación', 2025) RETURNING id INTO v_rec_texto;
  INSERT INTO public.cat_recursos_didacticos (area, nivel, tipo, titulo, descripcion, autor, anio) VALUES
    ('Ciencias Naturales', 'Primaria', 'texto',
     'Prontuario de mis aprendizajes - 3° Primaria',
     'Cuadernillo de actividades complementarias del MinEdu para 3° de Primaria.',
     'Ministerio de Educación', 2024) RETURNING id INTO v_rec_pron;
  INSERT INTO public.cat_recursos_didacticos (area, nivel, tipo, titulo, descripcion) VALUES
    ('Ciencias Naturales', 'Primaria', 'material',
     'Material para experimentos con agua',
     'Recipientes transparentes, agua, hielo, una olla o jarra caliente (con apoyo del docente), platos, plástico transparente, sal, colorante vegetal, vasos.') RETURNING id INTO v_rec_lab;
  INSERT INTO public.cat_recursos_didacticos (area, nivel, tipo, titulo, descripcion) VALUES
    ('Ciencias Naturales', 'Primaria', 'material',
     'Lupas, cartulinas y material de observación',
     'Lupas sencillas, cartulinas, marcadores, lápices de colores, hojas para registro, cinta adhesiva, imágenes de animales y plantas.') RETURNING id INTO v_rec_lupa;
  INSERT INTO public.cat_recursos_didacticos (area, nivel, tipo, titulo, descripcion) VALUES
    ('Ciencias Naturales', 'Primaria', 'material',
     'Semillas, vasos y tierra para cultivo',
     'Semillas de poroto o maíz, vasos descartables o botellas recortadas, algodón, tierra, agua, etiquetas para registrar el crecimiento.') RETURNING id INTO v_rec_semillas;

  v_recs := ARRAY[v_rec_texto, v_rec_pron, v_rec_lab, v_rec_lupa, v_rec_semillas];
  v_cris := ARRAY[v_cri_ser, v_cri_sab, v_cri_hac];

  -- ── CONTENIDOS ───────────────────────────────────────────────────
  INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador) VALUES
    ('Primaria', 'Ciencias Naturales', '3°', 2,
     'El agua: estados, ciclo y cuidado',
     'El agua en la naturaleza. Estados del agua: sólido, líquido y gaseoso. El ciclo del agua: evaporación, condensación y precipitación. La importancia del agua para la vida y su cuidado en la comunidad.',
     1, 4, 'Educación en convivencia con la naturaleza') RETURNING id INTO v_cont1;
  INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador) VALUES
    ('Primaria', 'Ciencias Naturales', '3°', 2,
     'Las plantas: partes, funciones y utilidad',
     'Partes de la planta: raíz, tallo, hojas, flor y fruto. Funciones de cada parte. Lo que la planta necesita para vivir: agua, luz, aire y suelo. Utilidad de las plantas: alimento, medicina, oxígeno. Plantas de Bolivia.',
     2, 4, 'Educación en convivencia con la naturaleza') RETURNING id INTO v_cont2;
  INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador) VALUES
    ('Primaria', 'Ciencias Naturales', '3°', 2,
     'Los animales: clasificación y hábitats',
     'Animales vertebrados e invertebrados. Clasificación por alimentación: herbívoros, carnívoros y omnívoros. Hábitats: terrestre, acuático y aéreo. Animales de las regiones de Bolivia: altiplano, valles y llanos. El cuidado de los animales.',
     3, 4, 'Educación en convivencia con la naturaleza') RETURNING id INTO v_cont3;

  -- ════════════════════════════════════════════════════════════════
  -- CONTENIDO 1: El agua
  -- ════════════════════════════════════════════════════════════════

  -- 1.1 INVESTIGATIVA: Los estados del agua en vivo
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Ciencias Naturales', 'Práctica',
     'Conversamos: ¿Dónde vemos agua en nuestra comunidad? ¿El agua siempre está líquida? ¿Han visto hielo, vapor, escarcha? La maestra muestra un cubo de hielo, agua en un vaso y el vapor de una jarra caliente. Los estudiantes observan y describen qué ven en cada caso. Anotamos sus ideas previas en la pizarra. (Práctica)',
     '40 min', v_cont1) RETURNING id INTO v_p;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Ciencias Naturales', 'Teoría',
     'Aprendemos que el agua tiene 3 estados: SÓLIDO (hielo, nieve, granizo), LÍQUIDO (ríos, lluvia, agua del grifo) y GASEOSO (vapor, nubes). El agua cambia de estado con el calor y el frío: con calor se derrite y se evapora; con frío se congela. Relacionamos cada estado con ejemplos de Bolivia: la nieve del Illimani, los ríos de los llanos, el vapor de las ollas. (Teoría)',
     '40 min', v_cont1) RETURNING id INTO v_t;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Ciencias Naturales', 'Producción',
     'Realizamos experimentos por grupos. Experimento 1: ponemos hielo en un plato y observamos cómo se derrite (sólido → líquido). Experimento 2: la maestra calienta agua y observamos el vapor y cómo empaña un plato frío encima (líquido → gaseoso → condensación). Cada grupo registra en una ficha con dibujos qué observó y qué estado del agua vio. (Producción)',
     '60 min', v_cont1) RETURNING id INTO v_pr;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Ciencias Naturales', 'Valoración',
     'Cada grupo comparte su ficha de observación. Reflexionamos: ¿Qué hace que el agua cambie de estado? ¿Por qué es importante entender esto? Conversamos sobre el valor del agua: ¿de dónde viene el agua que tomamos? ¿cómo podemos cuidarla? Cada estudiante propone una acción para no desperdiciar agua en casa. (Valoración)',
     '20 min', v_cont1) RETURNING id INTO v_v;
  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id, recursos_sugeridos, criterios_sugeridos)
  VALUES (v_cont1, 'Los estados del agua en vivo',
          'Experimentos de observación de los cambios de estado del agua (derretir y evaporar) con registro en ficha y reflexión sobre su cuidado.',
          'investigativa', 4, 'basicos', 'bs_0_10', 5, v_p, v_t, v_pr, v_v, v_recs, v_cris);

  -- 1.2 LÚDICA: El viaje de la gotita
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Ciencias Naturales', 'Práctica',
     'La maestra cuenta el cuento de "Gotita", una gota de agua que viaja por el mundo. Los estudiantes escuchan y luego responden: ¿Por dónde viajó Gotita? ¿Subió al cielo? ¿Volvió a bajar? Recogemos sus ideas sobre cómo el agua sube y baja en la naturaleza. (Práctica)',
     '40 min', v_cont1) RETURNING id INTO v_p;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Ciencias Naturales', 'Teoría',
     'Aprendemos el CICLO DEL AGUA con 3 pasos: EVAPORACIÓN (el sol calienta el agua de ríos y lagos y sube como vapor), CONDENSACIÓN (el vapor se enfría arriba y forma las nubes) y PRECIPITACIÓN (cae como lluvia, nieve o granizo). Dibujamos el ciclo en la pizarra con flechas. Relacionamos con el clima de nuestra región. (Teoría)',
     '40 min', v_cont1) RETURNING id INTO v_t;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Ciencias Naturales', 'Producción',
     'Jugamos a "El viaje de la gotita": el aula se divide en 3 estaciones (río, nube, lluvia) y los estudiantes, con un collar de gota, se mueven entre estaciones según una ruleta o un dado que indica el paso del ciclo. Después, cada estudiante elabora una rueda del ciclo del agua en cartulina con las 3 fases dibujadas y rotuladas. (Producción)',
     '60 min', v_cont1) RETURNING id INTO v_pr;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Ciencias Naturales', 'Valoración',
     'Cada estudiante explica su rueda del ciclo del agua a un compañero usando las palabras evaporación, condensación y precipitación. Reflexionamos: ¿El agua se acaba o se recicla en la naturaleza? ¿Por qué entonces debemos cuidarla? Cerramos cantando o repitiendo el recorrido de la gotita. (Valoración)',
     '20 min', v_cont1) RETURNING id INTO v_v;
  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id, recursos_sugeridos, criterios_sugeridos)
  VALUES (v_cont1, 'El viaje de la gotita',
          'Juego de movimiento por estaciones para vivenciar el ciclo del agua, con elaboración de una rueda del ciclo en cartulina.',
          'ludica', 4, 'basicos', 'bs_0_10', 5, v_p, v_t, v_pr, v_v, v_recs, v_cris);

  -- 1.3 PRODUCTIVA: Guardianes del agua
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Ciencias Naturales', 'Práctica',
     'Conversamos sobre el agua en nuestra escuela y casa: ¿De dónde viene? ¿Cómo llega? ¿Alguna vez faltó el agua? ¿Qué pasó? Los estudiantes comparten experiencias de cortes de agua o sequía. Hacemos una lista de todos los usos del agua en un día (beber, lavar, cocinar, regar, asearse). (Práctica)',
     '40 min', v_cont1) RETURNING id INTO v_p;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Ciencias Naturales', 'Teoría',
     'Aprendemos que el agua dulce es escasa y muy valiosa: solo una pequeña parte del agua del planeta sirve para beber. Conocemos problemas como la contaminación de ríos y el desperdicio. Aprendemos acciones de cuidado: cerrar el grifo, reparar fugas, no botar basura a los ríos, reutilizar el agua. Relacionamos con la idea de la Madre Tierra. (Teoría)',
     '40 min', v_cont1) RETURNING id INTO v_t;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Ciencias Naturales', 'Producción',
     'En grupos, los estudiantes elaboran afiches de campaña "Guardianes del agua" con un lema y dibujos de buenas prácticas. También diseñan un cartel para pegar junto a los grifos de la escuela ("Cierra la llave"). Si es posible, hacen un recorrido por la escuela para colocar los carteles y revisar si hay fugas. (Producción)',
     '60 min', v_cont1) RETURNING id INTO v_pr;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Ciencias Naturales', 'Valoración',
     'Cada grupo presenta su afiche y su lema. Asumimos compromisos como "Guardianes del agua" del 3°. Reflexionamos: ¿Qué cambio haré en mi casa desde hoy? ¿Cómo puedo enseñar a mi familia a cuidar el agua? Registramos los compromisos en un mural del aula. (Valoración)',
     '20 min', v_cont1) RETURNING id INTO v_v;
  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id, recursos_sugeridos, criterios_sugeridos)
  VALUES (v_cont1, 'Guardianes del agua',
          'Campaña de cuidado del agua con afiches y carteles para la escuela, partiendo de la realidad del agua en la comunidad.',
          'productiva', 4, 'basicos', 'bs_0_10', 5, v_p, v_t, v_pr, v_v, v_recs, v_cris);

  -- ════════════════════════════════════════════════════════════════
  -- CONTENIDO 2: Las plantas
  -- ════════════════════════════════════════════════════════════════

  -- 2.1 INVESTIGATIVA: El cultivo del 3°
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Ciencias Naturales', 'Práctica',
     'La maestra muestra una planta completa con raíz, tallo, hojas y, si es posible, flor. Los estudiantes observan con lupa y describen las partes que ven. Conversamos: ¿Qué necesita una planta para crecer? ¿Las plantas comen, beben, respiran? Recogemos sus hipótesis antes de iniciar el cultivo. (Práctica)',
     '40 min', v_cont2) RETURNING id INTO v_p;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Ciencias Naturales', 'Teoría',
     'Aprendemos las partes de la planta y su función: la RAÍZ sujeta y absorbe agua; el TALLO sostiene y transporta; las HOJAS capturan la luz y fabrican el alimento; la FLOR permite reproducirse; el FRUTO protege las semillas. Aprendemos qué necesita la planta para vivir: agua, luz, aire y suelo. (Teoría)',
     '40 min', v_cont2) RETURNING id INTO v_t;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Ciencias Naturales', 'Producción',
     'Cada estudiante siembra una semilla de poroto en un vaso con algodón húmedo o tierra y lo etiqueta con su nombre. Colocamos los vasos junto a la ventana. Creamos un "diario de la planta" donde, durante los días siguientes, cada estudiante dibujará y anotará el crecimiento (cuándo brota la raíz, el tallo, las hojas) y cuánta agua le dio. (Producción)',
     '60 min', v_cont2) RETURNING id INTO v_pr;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Ciencias Naturales', 'Valoración',
     'Revisamos los primeros registros del diario de la planta. Reflexionamos: ¿Qué responsabilidad tengo con mi planta? ¿Qué pasa si me olvido de regarla? Relacionamos el cuidado de la planta con el cuidado de la Madre Tierra. Cada estudiante se compromete a cuidar su planta hasta que crezca. (Valoración)',
     '20 min', v_cont2) RETURNING id INTO v_v;
  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id, recursos_sugeridos, criterios_sugeridos)
  VALUES (v_cont2, 'El cultivo del 3°',
          'Siembra de una semilla con diario de observación del crecimiento, vinculando las partes de la planta y sus necesidades.',
          'investigativa', 4, 'basicos', 'bs_0_10', 6, v_p, v_t, v_pr, v_v, v_recs, v_cris);

  -- 2.2 CULTURAL: Las plantas de mi tierra
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Ciencias Naturales', 'Práctica',
     'Conversamos: ¿Qué plantas crecen cerca de tu casa? ¿Cuáles se comen? ¿Cuáles sirven de remedio? Los estudiantes nombran plantas que conocen (papa, maíz, quinua, coca, manzanilla, eucalipto). La maestra anota y agrupamos en alimenticias, medicinales y otras. (Práctica)',
     '40 min', v_cont2) RETURNING id INTO v_p;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Ciencias Naturales', 'Teoría',
     'Aprendemos la utilidad de las plantas: nos dan ALIMENTO (papa, maíz, frutas), MEDICINA (manzanilla, wira wira, eucalipto), OXÍGENO (todas, al respirar), y materiales (madera, fibras). Conocemos plantas propias de Bolivia y su uso en la cultura: la quinua como alimento ancestral, la coca en la tradición andina, plantas medicinales de los abuelos. (Teoría)',
     '40 min', v_cont2) RETURNING id INTO v_t;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Ciencias Naturales', 'Producción',
     'Cada estudiante investiga (preguntando en casa) sobre una planta útil de su comunidad y elabora una ficha ilustrada: nombre de la planta, para qué sirve, qué parte se usa y un dato que le contó su familia o abuelos. Reunimos todas las fichas en un "Herbario del 3°: las plantas de mi tierra". Si es posible, pegan una hoja seca real. (Producción)',
     '60 min', v_cont2) RETURNING id INTO v_pr;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Ciencias Naturales', 'Valoración',
     'Cada estudiante presenta su planta y comparte el saber familiar que recogió. Reflexionamos: ¿Por qué es importante conocer las plantas de nuestra tierra? ¿Qué saberes nos enseñan los abuelos? Valoramos los conocimientos ancestrales sobre las plantas como parte de nuestra identidad cultural. (Valoración)',
     '20 min', v_cont2) RETURNING id INTO v_v;
  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id, recursos_sugeridos, criterios_sugeridos)
  VALUES (v_cont2, 'Las plantas de mi tierra',
          'Investigación familiar sobre plantas útiles de la comunidad y elaboración de un herbario con saberes ancestrales.',
          'cultural', 4, 'basicos', 'bs_0_10', 6, v_p, v_t, v_pr, v_v, v_recs, v_cris);

  -- 2.3 CREATIVA: La planta gigante del aula
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Ciencias Naturales', 'Práctica',
     'La maestra propone un reto: "Vamos a construir una planta gigante para el aula, ¡pero tiene que tener todas sus partes correctas!" Recordamos juntos qué partes tiene una planta y conversamos cómo podríamos representarlas con materiales reciclados (cartón, papeles, botellas). (Práctica)',
     '40 min', v_cont2) RETURNING id INTO v_p;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Ciencias Naturales', 'Teoría',
     'Repasamos las partes de la planta y sus funciones con un esquema en la pizarra, asegurándonos de que todos sepan qué hace la raíz, el tallo, las hojas, la flor y el fruto. Asignamos a cada grupo una parte de la planta para que sea responsable de construirla y de explicar su función. (Teoría)',
     '40 min', v_cont2) RETURNING id INTO v_t;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Ciencias Naturales', 'Producción',
     'Cada grupo construye su parte con materiales reciclados: las raíces con cuerdas o tiras de papel café, el tallo con un tubo de cartón, las hojas con cartulina verde, la flor con papeles de colores y el fruto con papel arrugado. Armamos la planta gigante en una pared del aula y rotulamos cada parte con una tarjeta que dice su nombre y su función. (Producción)',
     '60 min', v_cont2) RETURNING id INTO v_pr;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Ciencias Naturales', 'Valoración',
     'Cada grupo presenta la parte que construyó y explica su función ante la clase. Reflexionamos: ¿Qué pasaría si a la planta le faltara una parte? Comprobamos que todas las partes son necesarias y trabajan juntas, igual que nosotros en el equipo. Dejamos la planta gigante como decoración educativa del aula. (Valoración)',
     '20 min', v_cont2) RETURNING id INTO v_v;
  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id, recursos_sugeridos, criterios_sugeridos)
  VALUES (v_cont2, 'La planta gigante del aula',
          'Construcción colaborativa de una planta gigante con material reciclado, rotulando cada parte con su función.',
          'creativa', 4, 'basicos', 'bs_0_10', 6, v_p, v_t, v_pr, v_v, v_recs, v_cris);

  -- ════════════════════════════════════════════════════════════════
  -- CONTENIDO 3: Los animales
  -- ════════════════════════════════════════════════════════════════

  -- 3.1 INVESTIGATIVA: Los clasificadores de animales
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Ciencias Naturales', 'Práctica',
     'La maestra muestra imágenes de varios animales (vaca, pez, águila, lombriz, mariposa, llama, sapo). Los estudiantes los observan y proponen formas de agruparlos: ¿Por dónde viven? ¿Por lo que comen? ¿Por su tamaño? Recogemos las ideas de clasificación que surgen espontáneamente. (Práctica)',
     '40 min', v_cont3) RETURNING id INTO v_p;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Ciencias Naturales', 'Teoría',
     'Aprendemos a clasificar animales con varios criterios: por su esqueleto, VERTEBRADOS (tienen huesos, como la vaca y el pez) e INVERTEBRADOS (no tienen huesos, como la lombriz y la mariposa); por su alimentación, HERBÍVOROS, CARNÍVOROS y OMNÍVOROS; y por su hábitat, TERRESTRE, ACUÁTICO y AÉREO. Damos ejemplos de cada grupo. (Teoría)',
     '40 min', v_cont3) RETURNING id INTO v_t;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Ciencias Naturales', 'Producción',
     'En grupos, los estudiantes reciben tarjetas con imágenes de animales y un cuadro de clasificación de doble entrada. Ubican cada animal según los criterios aprendidos (vertebrado/invertebrado, qué come, dónde vive). Luego cada grupo elige un animal y elabora una ficha completa con su clasificación y un dibujo. (Producción)',
     '60 min', v_cont3) RETURNING id INTO v_pr;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Ciencias Naturales', 'Valoración',
     'Cada grupo presenta su cuadro de clasificación y su ficha. Verificamos juntos si las clasificaciones son correctas y corregimos los casos dudosos. Reflexionamos: ¿Por qué es útil clasificar a los animales? ¿Qué aprendimos de observar bien antes de agrupar? (Valoración)',
     '20 min', v_cont3) RETURNING id INTO v_v;
  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id, recursos_sugeridos, criterios_sugeridos)
  VALUES (v_cont3, 'Los clasificadores de animales',
          'Clasificación de animales por esqueleto, alimentación y hábitat usando un cuadro de doble entrada y fichas.',
          'investigativa', 4, 'basicos', 'bs_0_10', 7, v_p, v_t, v_pr, v_v, v_recs, v_cris);

  -- 3.2 CULTURAL: La fauna de mi Bolivia
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Ciencias Naturales', 'Práctica',
     'Conversamos sobre los animales de Bolivia: ¿Qué animales conocen del altiplano? ¿De los valles? ¿De los llanos o la selva? Los estudiantes mencionan la llama, la vicuña, el cóndor, el jucumari (oso andino), el jaguar, el bufeo. La maestra ubica en un mapa de Bolivia las tres grandes regiones. (Práctica)',
     '40 min', v_cont3) RETURNING id INTO v_p;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Ciencias Naturales', 'Teoría',
     'Aprendemos que cada región de Bolivia tiene su fauna adaptada al clima: en el ALTIPLANO viven la llama, la alpaca, la vicuña y el cóndor; en los VALLES, el jucumari y aves diversas; en los LLANOS y la AMAZONÍA, el jaguar, el bufeo, el caimán y muchas aves. Conocemos que algunos animales están en peligro y debemos protegerlos. (Teoría)',
     '40 min', v_cont3) RETURNING id INTO v_t;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Ciencias Naturales', 'Producción',
     'Elaboramos entre todos un gran mapa de Bolivia con sus 3 regiones. Cada estudiante elige un animal boliviano, lo dibuja o recorta y escribe una mini-ficha (nombre, región donde vive, qué come). Pegamos cada animal en su región correspondiente del mapa, creando el "Mapa vivo de la fauna boliviana". (Producción)',
     '60 min', v_cont3) RETURNING id INTO v_pr;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Ciencias Naturales', 'Valoración',
     'Recorremos el mapa vivo y cada estudiante presenta su animal y su región. Reflexionamos: ¿Por qué Bolivia tiene tantos animales diferentes? ¿Qué animal me gustaría proteger y por qué? Valoramos la biodiversidad de nuestro país como una riqueza que debemos cuidar. (Valoración)',
     '20 min', v_cont3) RETURNING id INTO v_v;
  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id, recursos_sugeridos, criterios_sugeridos)
  VALUES (v_cont3, 'La fauna de mi Bolivia',
          'Estudio de la fauna de las regiones de Bolivia con un mapa vivo y reflexión sobre la biodiversidad y su cuidado.',
          'cultural', 4, 'basicos', 'bs_0_10', 7, v_p, v_t, v_pr, v_v, v_recs, v_cris);

  -- 3.3 LÚDICA: El gran juego de los animales
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Ciencias Naturales', 'Práctica',
     'Empezamos con el juego "¿Qué animal soy?": un estudiante imita los movimientos y sonidos de un animal y los demás adivinan. Tras varias rondas, conversamos: ¿Cómo supimos qué animal era? ¿Por sus movimientos, su sonido, dónde vive? Esto activa lo que ya saben sobre las características de los animales. (Práctica)',
     '40 min', v_cont3) RETURNING id INTO v_p;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Ciencias Naturales', 'Teoría',
     'Repasamos las características que distinguen a los animales: si tienen o no huesos (vertebrado/invertebrado), qué comen (herbívoro/carnívoro/omnívoro), cómo se desplazan (caminan, nadan, vuelan, reptan) y dónde viven. Preparamos juntos las "tarjetas pista" con estas características para el juego siguiente. (Teoría)',
     '40 min', v_cont3) RETURNING id INTO v_t;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Ciencias Naturales', 'Producción',
     'Jugamos al "Gran juego de los animales" por equipos: cada equipo recibe un animal secreto y debe dar 3 pistas usando las características científicas (ej. "soy vertebrado, vuelo y soy carnívoro") para que los otros equipos adivinen. Cada acierto suma un punto. También jugamos a una lotería de animales con sus clasificaciones. (Producción)',
     '60 min', v_cont3) RETURNING id INTO v_pr;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Ciencias Naturales', 'Valoración',
     'Sumamos los puntos y felicitamos a todos los equipos. Reflexionamos: ¿Qué características nos ayudaron más a adivinar? ¿Aprendimos a usar las palabras científicas para describir animales? Cada estudiante dice un animal y su clasificación completa antes de cerrar. (Valoración)',
     '20 min', v_cont3) RETURNING id INTO v_v;
  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id, recursos_sugeridos, criterios_sugeridos)
  VALUES (v_cont3, 'El gran juego de los animales',
          'Juegos de adivinanza y lotería para aplicar la clasificación de animales usando vocabulario científico.',
          'ludica', 4, 'basicos', 'bs_0_10', 7, v_p, v_t, v_pr, v_v, v_recs, v_cris);

END $seed$;
