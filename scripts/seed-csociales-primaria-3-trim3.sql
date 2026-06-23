-- ════════════════════════════════════════════════════════════════════
-- CATÁLOGO: Ciencias Sociales · Primaria · 3° · Trimestre 3
-- 3 contenidos × 3 secuencias = 9 secuencias + 36 momentos
-- ════════════════════════════════════════════════════════════════════

DO $seed$
DECLARE
  v_obj1 uuid; v_obj2 uuid;
  v_cri_ser uuid; v_cri_sab uuid; v_cri_hac uuid;
  v_rec_texto uuid; v_rec_pron uuid; v_rec_derechos uuid; v_rec_oficios uuid; v_rec_demo uuid;
  v_cont1 uuid; v_cont2 uuid; v_cont3 uuid;
  v_p uuid; v_t uuid; v_pr uuid; v_v uuid;
  v_recs uuid[]; v_cris uuid[];
BEGIN
  -- ── OBJETIVOS ────────────────────────────────────────────────────
  INSERT INTO public.cat_objetivos_aprendizaje (nivel, area, grado, trimestre, num_pdc, texto, variante, ejes) VALUES
    ('Primaria', 'Ciencias Sociales', '3°', 3, 1,
     'Reconocemos y ejercemos nuestros derechos y deberes como niños y niñas, valoramos el trabajo de las personas de nuestra comunidad y practicamos la convivencia democrática, mediante el diálogo, la participación y la toma de decisiones en grupo, para fortalecer una ciudadanía responsable y la convivencia armónica con valores sociocomunitarios.',
     1, ARRAY['Educación para la convivencia con valores sociocomunitarios']) RETURNING id INTO v_obj1;
  INSERT INTO public.cat_objetivos_aprendizaje (nivel, area, grado, trimestre, num_pdc, texto, variante, ejes) VALUES
    ('Primaria', 'Ciencias Sociales', '3°', 3, 1,
     'Identificamos los derechos y deberes de la niñez, reconocemos los oficios y el valor del trabajo en nuestra comunidad y aplicamos normas y acuerdos de convivencia democrática, a través de juegos de roles, ferias y decisiones colectivas, valorando la responsabilidad ciudadana y el bien común.',
     2, ARRAY['Educación para la producción']) RETURNING id INTO v_obj2;

  -- ── CRITERIOS ────────────────────────────────────────────────────
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria', 'Ciencias Sociales', 'SER',
     'Valora sus derechos y los de los demás, respeta el trabajo de todas las personas y demuestra actitudes de responsabilidad, solidaridad y participación democrática en la convivencia del aula y la comunidad.',
     'actitudinal') RETURNING id INTO v_cri_ser;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria', 'Ciencias Sociales', 'SABER',
     'Reconoce los principales derechos y deberes de la niñez, identifica los oficios y profesiones de su comunidad y el valor del trabajo, y conoce las normas y formas de decisión democrática para la convivencia.',
     'conceptual') RETURNING id INTO v_cri_sab;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria', 'Ciencias Sociales', 'HACER',
     'Representa sus derechos y deberes, investiga los oficios de su comunidad y participa en la elaboración de normas y en decisiones colectivas mediante el diálogo y el voto.',
     'procedimental') RETURNING id INTO v_cri_hac;

  -- ── RECURSOS ─────────────────────────────────────────────────────
  INSERT INTO public.cat_recursos_didacticos (area, nivel, tipo, titulo, descripcion, autor, anio) VALUES
    ('Ciencias Sociales', 'Primaria', 'texto',
     'Texto de aprendizaje de Ciencias Sociales - 3° Primaria',
     'Texto oficial del Ministerio de Educación con contenidos sobre derechos de la niñez, el trabajo y la convivencia ciudadana.',
     'Ministerio de Educación', 2025) RETURNING id INTO v_rec_texto;
  INSERT INTO public.cat_recursos_didacticos (area, nivel, tipo, titulo, descripcion, autor, anio) VALUES
    ('Ciencias Sociales', 'Primaria', 'texto',
     'Prontuario de mis aprendizajes - 3° Primaria',
     'Cuadernillo de actividades complementarias del MinEdu para 3° de Primaria.',
     'Ministerio de Educación', 2024) RETURNING id INTO v_rec_pron;
  INSERT INTO public.cat_recursos_didacticos (area, nivel, tipo, titulo, descripcion) VALUES
    ('Ciencias Sociales', 'Primaria', 'material',
     'Láminas de los derechos de la niñez',
     'Láminas e imágenes de los derechos del niño (educación, salud, juego, identidad, protección, familia), cartillas de la Convención sobre los Derechos del Niño adaptadas, cartulinas y marcadores.') RETURNING id INTO v_rec_derechos;
  INSERT INTO public.cat_recursos_didacticos (area, nivel, tipo, titulo, descripcion) VALUES
    ('Ciencias Sociales', 'Primaria', 'material',
     'Imágenes de oficios y monedas didácticas',
     'Imágenes de oficios y profesiones (panadero, albañil, médica, agricultor, maestra, comerciante, mecánica), herramientas de juguete o dibujadas, monedas y billetes didácticos para el mercado del aula.') RETURNING id INTO v_rec_oficios;
  INSERT INTO public.cat_recursos_didacticos (area, nivel, tipo, titulo, descripcion) VALUES
    ('Ciencias Sociales', 'Primaria', 'material',
     'Urna, papeletas y cartel de normas',
     'Una caja decorada como urna de votación, papeletas, cartulinas para escribir las normas del aula, fichas de acuerdos y un buzón de sugerencias para la convivencia.') RETURNING id INTO v_rec_demo;

  v_recs := ARRAY[v_rec_texto, v_rec_pron, v_rec_derechos, v_rec_oficios, v_rec_demo];
  v_cris := ARRAY[v_cri_ser, v_cri_sab, v_cri_hac];

  -- ── CONTENIDOS ───────────────────────────────────────────────────
  INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador) VALUES
    ('Primaria', 'Ciencias Sociales', '3°', 3,
     'Mis derechos y deberes como niño y niña',
     'Los derechos de la niñez: a un nombre e identidad, a la educación, a la salud, al juego y la recreación, a la familia y a la protección. Los deberes que acompañan a cada derecho. El buen trato y el rechazo a toda forma de maltrato. El Código Niña, Niño y Adolescente.',
     1, 4, 'Educación para la convivencia con valores sociocomunitarios') RETURNING id INTO v_cont1;
  INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador) VALUES
    ('Primaria', 'Ciencias Sociales', '3°', 3,
     'El trabajo en mi comunidad',
     'Los oficios y profesiones de la comunidad. El valor y la dignidad de todo trabajo. Las herramientas y los servicios. La economía familiar: ingresos, gastos y ahorro. El comercio local y el intercambio justo.',
     2, 4, 'Educación para la producción') RETURNING id INTO v_cont2;
  INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador) VALUES
    ('Primaria', 'Ciencias Sociales', '3°', 3,
     'Vivimos en democracia',
     'Las normas y acuerdos para convivir. La toma de decisiones en grupo: el diálogo, el consenso y el voto. El cuidado de los bienes y espacios públicos. La resolución pacífica de conflictos. La participación como ejercicio de ciudadanía.',
     3, 4, 'Educación para la convivencia con valores sociocomunitarios') RETURNING id INTO v_cont3;

  -- ════════════════════════════════════════════════════════════════
  -- CONTENIDO 1: Mis derechos y deberes como niño y niña
  -- ════════════════════════════════════════════════════════════════

  -- 1.1 INVESTIGATIVA: Detectives de mis derechos
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Ciencias Sociales', 'Práctica',
     'Conversamos: ¿Qué cosas necesitan los niños para vivir bien y felices? Los estudiantes mencionan ir a la escuela, jugar, comer, tener una familia, ser cuidados. La maestra anota todas las ideas en la pizarra. Despertamos la noción de que estas necesidades son derechos que todo niño tiene. (Práctica)',
     '40 min', v_cont1) RETURNING id INTO v_p;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Ciencias Sociales', 'Teoría',
     'Aprendemos que todos los niños y niñas tienen DERECHOS reconocidos en el Código Niña, Niño y Adolescente de Bolivia: a un NOMBRE e identidad, a la EDUCACIÓN, a la SALUD, al JUEGO y la recreación, a una FAMILIA y a la PROTECCIÓN contra el maltrato. Aprendemos que cada derecho viene con un DEBER (si tengo derecho a la educación, tengo el deber de estudiar y respetar a mis compañeros). (Teoría)',
     '40 min', v_cont1) RETURNING id INTO v_t;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Ciencias Sociales', 'Producción',
     'En grupos, cada equipo investiga un derecho de la niñez con las láminas y el texto, y elabora una ficha: cuál es el derecho, por qué es importante, qué deber lo acompaña y un dibujo que lo represente. Reunimos todas las fichas en el "Libro de los derechos del 3°" que exponemos en el aula. (Producción)',
     '60 min', v_cont1) RETURNING id INTO v_pr;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Ciencias Sociales', 'Valoración',
     'Cada grupo presenta su derecho. Reflexionamos sobre lo aprendido: ¿Qué aprendí hoy sobre mis derechos? ¿Cómo lo aprendí? ¿Qué derecho siento que es más importante para mí y por qué? ¿Qué deber voy a cumplir mejor desde ahora? Valoramos nuestros derechos y los de los demás niños. (Valoración)',
     '20 min', v_cont1) RETURNING id INTO v_v;
  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id, recursos_sugeridos, criterios_sugeridos)
  VALUES (v_cont1, 'Detectives de mis derechos',
          'Investigación por equipos de los derechos de la niñez y sus deberes, con un libro colectivo de derechos del aula.',
          'investigativa', 4, 'basicos', 'bs_0_10', 8, v_p, v_t, v_pr, v_v, v_recs, v_cris);

  -- 1.2 CREATIVA: El árbol de los derechos y deberes
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Ciencias Sociales', 'Práctica',
     'Observamos un árbol (real o dibujado) y conversamos: el árbol tiene raíces que lo sostienen y frutos que da. Proponemos la idea de que nuestros derechos son como los frutos y nuestros deberes como las raíces que los sostienen. Los estudiantes opinan sobre esta comparación. (Práctica)',
     '40 min', v_cont1) RETURNING id INTO v_p;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Ciencias Sociales', 'Teoría',
     'Repasamos los derechos de la niñez y los relacionamos con sus deberes: derecho a la educación → deber de estudiar; derecho a la salud → deber de cuidar mi cuerpo; derecho al juego → deber de respetar el turno de los demás; derecho a la familia → deber de ayudar en casa. Aprendemos que derechos y deberes van siempre juntos para una buena convivencia. (Teoría)',
     '40 min', v_cont1) RETURNING id INTO v_t;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Ciencias Sociales', 'Producción',
     'Construimos entre todos "El árbol de los derechos y deberes" en un papelógrafo grande: en las RAÍCES escribimos y dibujamos los deberes, y en los FRUTOS los derechos correspondientes. Cada estudiante aporta al menos una hoja o un fruto. Decoramos el árbol y lo colocamos en un lugar visible del aula. (Producción)',
     '60 min', v_cont1) RETURNING id INTO v_pr;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Ciencias Sociales', 'Valoración',
     'Contemplamos el árbol terminado. Reflexionamos: ¿Qué aprendí sobre la relación entre derechos y deberes? ¿Cómo me sentí construyendo el árbol con mis compañeros? ¿Qué deber me comprometo a cuidar como una raíz fuerte? Valoramos que cumplir nuestros deberes hace posibles los derechos de todos. (Valoración)',
     '20 min', v_cont1) RETURNING id INTO v_v;
  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id, recursos_sugeridos, criterios_sugeridos)
  VALUES (v_cont1, 'El árbol de los derechos y deberes',
          'Construcción colectiva de un árbol que relaciona cada derecho de la niñez con su deber correspondiente.',
          'creativa', 4, 'basicos', 'bs_0_10', 8, v_p, v_t, v_pr, v_v, v_recs, v_cris);

  -- 1.3 LÚDICA: El juego del buen trato
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Ciencias Sociales', 'Práctica',
     'Representamos pequeñas escenas: una donde un niño es tratado con respeto y otra donde es excluido o tratado mal. Los estudiantes observan y comentan: ¿Cómo se sintió cada niño? ¿Qué estuvo bien y qué estuvo mal? Recogemos sus emociones e ideas sobre el buen y el mal trato. (Práctica)',
     '40 min', v_cont1) RETURNING id INTO v_p;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Ciencias Sociales', 'Teoría',
     'Aprendemos qué es el BUEN TRATO: tratar a todos con respeto, sin golpes, insultos ni burlas. Reconocemos que ningún niño debe sufrir maltrato y que, si algo así ocurre, debe contarlo a un adulto de confianza (sus padres, su maestra). Aprendemos que en Bolivia los niños están protegidos por la ley y que pedir ayuda es un acto de valentía, no de debilidad. (Teoría)',
     '40 min', v_cont1) RETURNING id INTO v_t;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Ciencias Sociales', 'Producción',
     'Jugamos "El juego del buen trato": en grupos, los estudiantes reciben tarjetas con situaciones y deben decidir si son buen trato o mal trato y, en este último caso, representar cómo transformarlo en buen trato. Cada acierto y cada buena solución suma puntos. Luego elaboran juntos un "Cartel de acuerdos de buen trato del 3°". (Producción)',
     '60 min', v_cont1) RETURNING id INTO v_pr;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Ciencias Sociales', 'Valoración',
     'Leemos juntos el cartel de acuerdos de buen trato. Reflexionamos: ¿Qué aprendí sobre el buen trato? ¿Cómo lo aprendí jugando? ¿Qué haré si veo que tratan mal a un compañero? Cada estudiante asume un compromiso de buen trato. Valoramos el respeto como base de la convivencia. (Valoración)',
     '20 min', v_cont1) RETURNING id INTO v_v;
  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id, recursos_sugeridos, criterios_sugeridos)
  VALUES (v_cont1, 'El juego del buen trato',
          'Juego de situaciones para distinguir el buen del mal trato y construir acuerdos de respeto y protección de la niñez.',
          'ludica', 4, 'basicos', 'bs_0_10', 8, v_p, v_t, v_pr, v_v, v_recs, v_cris);

  -- ════════════════════════════════════════════════════════════════
  -- CONTENIDO 2: El trabajo en mi comunidad
  -- ════════════════════════════════════════════════════════════════

  -- 2.1 INVESTIGATIVA: Exploradores de oficios
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Ciencias Sociales', 'Práctica',
     'Conversamos: ¿En qué trabajan tus papás, tus tíos, tus vecinos? ¿Qué oficios y profesiones conoces en tu comunidad? Los estudiantes nombran trabajos (panadero, albañil, médica, agricultor, comerciante, maestra) y la maestra los anota. Notamos cuántos trabajos diferentes hacen funcionar a la comunidad. (Práctica)',
     '40 min', v_cont2) RETURNING id INTO v_p;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Ciencias Sociales', 'Teoría',
     'Aprendemos la diferencia entre OFICIOS (se aprenden con la práctica, como el carpintero o la tejedora) y PROFESIONES (se estudian, como el médico o el ingeniero). Aprendemos que TODO trabajo es digno e importante: cada uno aporta algo a la comunidad. Conocemos las herramientas y los servicios que brinda cada trabajo y por qué nos necesitamos unos a otros. (Teoría)',
     '40 min', v_cont2) RETURNING id INTO v_t;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Ciencias Sociales', 'Producción',
     'Cada estudiante investiga (preguntando en casa) un oficio o profesión de su comunidad y elabora una ficha: nombre del trabajo, qué hace, qué herramientas usa, qué servicio brinda y un dibujo. Reunimos las fichas en el "Catálogo de oficios de mi comunidad". Identificamos juntos cuáles son más comunes en nuestra zona. (Producción)',
     '60 min', v_cont2) RETURNING id INTO v_pr;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Ciencias Sociales', 'Valoración',
     'Cada estudiante presenta el oficio que investigó. Reflexionamos: ¿Qué aprendí sobre los trabajos de mi comunidad? ¿Cómo lo aprendí? ¿Qué trabajo me gustaría hacer cuando sea grande y por qué? Valoramos el trabajo de todas las personas como un aporte necesario para vivir bien. (Valoración)',
     '20 min', v_cont2) RETURNING id INTO v_v;
  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id, recursos_sugeridos, criterios_sugeridos)
  VALUES (v_cont2, 'Exploradores de oficios',
          'Investigación familiar de los oficios y profesiones de la comunidad con un catálogo de trabajos del aula.',
          'investigativa', 4, 'basicos', 'bs_0_10', 9, v_p, v_t, v_pr, v_v, v_recs, v_cris);

  -- 2.2 PRODUCTIVA: El mercado del aula
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Ciencias Sociales', 'Práctica',
     'Conversamos sobre el dinero y el comercio: ¿Has acompañado a comprar al mercado? ¿Cómo se hace una compra? ¿Qué es pagar, dar el vuelto, regatear? Los estudiantes comparten experiencias de ir al mercado o la tienda. Despertamos la idea del intercambio y el valor del dinero. (Práctica)',
     '40 min', v_cont2) RETURNING id INTO v_p;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Ciencias Sociales', 'Teoría',
     'Aprendemos sobre la ECONOMÍA FAMILIAR: la familia recibe INGRESOS por el trabajo, tiene GASTOS para vivir (comida, ropa, servicios) y puede AHORRAR para el futuro. Aprendemos qué es comprar, vender y dar el vuelto, y la importancia de un intercambio JUSTO donde nadie engaña a nadie. Conocemos el valor de no gastar en cosas innecesarias. (Teoría)',
     '40 min', v_cont2) RETURNING id INTO v_t;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Ciencias Sociales', 'Producción',
     'Organizamos "El mercado del aula": en grupos, montan puestos con productos (dibujados o de juguete) y les ponen precios. Con monedas didácticas, por turnos unos son vendedores y otros compradores, practicando comprar, pagar y dar el vuelto correctamente. Cada estudiante anota una compra que hizo y cuánto le sobró de su dinero. (Producción)',
     '60 min', v_cont2) RETURNING id INTO v_pr;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Ciencias Sociales', 'Valoración',
     'Cerramos el mercado y reflexionamos: ¿Qué aprendí sobre el dinero y el comercio? ¿Cómo lo aprendí en el mercado del aula? ¿Por qué es importante ahorrar y no malgastar? ¿Cómo ayudo en la economía de mi casa? Valoramos el esfuerzo de nuestras familias para conseguir lo que tenemos. (Valoración)',
     '20 min', v_cont2) RETURNING id INTO v_v;
  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id, recursos_sugeridos, criterios_sugeridos)
  VALUES (v_cont2, 'El mercado del aula',
          'Mercado simulado con monedas didácticas para practicar compra, vuelto e intercambio justo, y la economía familiar.',
          'productiva', 4, 'basicos', 'bs_0_10', 9, v_p, v_t, v_pr, v_v, v_recs, v_cris);

  -- 2.3 CULTURAL: Los oficios de mis abuelos
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Ciencias Sociales', 'Práctica',
     'Conversamos: ¿Sabes en qué trabajaban tus abuelos? ¿Existen trabajos de antes que ya casi no se ven? Los estudiantes comparten lo que saben de los oficios de sus mayores (tejedora, alfarero, herrero, agricultor con yunta). Despertamos el interés por los saberes y trabajos tradicionales. (Práctica)',
     '40 min', v_cont2) RETURNING id INTO v_p;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Ciencias Sociales', 'Teoría',
     'Aprendemos que muchos oficios tradicionales de Bolivia guardan saberes ancestrales: el tejido en telar, la cerámica, la agricultura con saberes del calendario andino, la medicina natural. Aprendemos que estos trabajos son parte de nuestra cultura y que algunos se están perdiendo. Valoramos a quienes los mantienen vivos como guardianes de nuestra identidad. (Teoría)',
     '40 min', v_cont2) RETURNING id INTO v_t;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Ciencias Sociales', 'Producción',
     'Cada estudiante, con ayuda de su familia, recoge la historia de un oficio tradicional de sus abuelos o de su comunidad y elabora una ficha ilustrada: qué oficio es, cómo se hace, qué herramientas usa y un saber o consejo que le compartieron. Reunimos las fichas en el "Álbum de oficios de nuestros abuelos". (Producción)',
     '60 min', v_cont2) RETURNING id INTO v_pr;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Ciencias Sociales', 'Valoración',
     'Cada estudiante comparte el oficio tradicional que investigó. Reflexionamos: ¿Qué aprendí de los trabajos de antes? ¿Cómo lo aprendí conversando con mi familia? ¿Por qué es importante no perder estos saberes? Valoramos los oficios tradicionales como un tesoro cultural de Bolivia. (Valoración)',
     '20 min', v_cont2) RETURNING id INTO v_v;
  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id, recursos_sugeridos, criterios_sugeridos)
  VALUES (v_cont2, 'Los oficios de mis abuelos',
          'Investigación familiar de oficios tradicionales con un álbum que rescata los saberes ancestrales del trabajo en Bolivia.',
          'cultural', 4, 'basicos', 'bs_0_10', 9, v_p, v_t, v_pr, v_v, v_recs, v_cris);

  -- ════════════════════════════════════════════════════════════════
  -- CONTENIDO 3: Vivimos en democracia
  -- ════════════════════════════════════════════════════════════════

  -- 3.1 LÚDICA: Las reglas del juego justo
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Ciencias Sociales', 'Práctica',
     'Jugamos un juego sencillo primero SIN reglas claras y observamos qué pasa (desorden, discusiones). Luego conversamos: ¿Por qué se armó lío? ¿Qué necesitábamos para jugar bien? Los estudiantes descubren que sin reglas la convivencia se vuelve difícil. (Práctica)',
     '40 min', v_cont3) RETURNING id INTO v_p;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Ciencias Sociales', 'Teoría',
     'Aprendemos que las NORMAS y los ACUERDOS sirven para convivir mejor y que todos seamos tratados con justicia. Conocemos que las normas se cumplen mejor cuando se construyen entre todos y se aceptan libremente. Relacionamos las reglas del aula con las leyes del país, que ordenan la vida de toda la comunidad. (Teoría)',
     '40 min', v_cont3) RETURNING id INTO v_t;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Ciencias Sociales', 'Producción',
     'Entre todos elaboramos las "Normas de convivencia del 3°": cada estudiante propone una norma, las dialogamos y elegimos las más importantes para escribirlas en un cartel que todos firmamos. Acordamos también qué pasa si no se cumplen. Colocamos el cartel de normas en un lugar visible del aula. (Producción)',
     '60 min', v_cont3) RETURNING id INTO v_pr;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Ciencias Sociales', 'Valoración',
     'Leemos juntos nuestras normas firmadas. Reflexionamos: ¿Qué aprendí sobre la importancia de las normas? ¿Cómo lo aprendí jugando? ¿Qué norma me comprometo a cumplir mejor? Valoramos los acuerdos construidos entre todos como base de una convivencia justa y democrática. (Valoración)',
     '20 min', v_cont3) RETURNING id INTO v_v;
  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id, recursos_sugeridos, criterios_sugeridos)
  VALUES (v_cont3, 'Las reglas del juego justo',
          'Vivencia de la necesidad de normas y construcción participativa de los acuerdos de convivencia del aula.',
          'ludica', 4, 'basicos', 'bs_0_10', 10, v_p, v_t, v_pr, v_v, v_recs, v_cris);

  -- 3.2 PRODUCTIVA: La elección del aula
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Ciencias Sociales', 'Práctica',
     'Planteamos una decisión real del curso (por ejemplo, elegir el nombre del aula, un proyecto o a un representante). Preguntamos: ¿Cómo decidimos cuando todos opinamos distinto? Los estudiantes proponen formas de decidir y descubrimos que necesitamos un modo justo para que todos participen. (Práctica)',
     '40 min', v_cont3) RETURNING id INTO v_p;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Ciencias Sociales', 'Teoría',
     'Aprendemos cómo se toman decisiones en DEMOCRACIA: el DIÁLOGO para escucharnos, el CONSENSO cuando llegamos a un acuerdo común y el VOTO cuando elegimos por mayoría respetando a la minoría. Aprendemos que en Bolivia las autoridades se eligen por voto y que votar es un derecho y una responsabilidad de la ciudadanía. (Teoría)',
     '40 min', v_cont3) RETURNING id INTO v_t;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Ciencias Sociales', 'Producción',
     'Realizamos "La elección del aula": los estudiantes proponen candidatos o propuestas, hacen una breve campaña, y luego votamos con papeletas y urna de forma secreta. Contamos los votos juntos, de manera transparente, y proclamamos el resultado. Cada estudiante vive el proceso completo de una elección democrática. (Producción)',
     '60 min', v_cont3) RETURNING id INTO v_pr;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Ciencias Sociales', 'Valoración',
     'Reflexionamos sobre la elección: ¿Qué aprendí sobre votar y decidir en grupo? ¿Cómo lo aprendí? ¿Cómo me sentí al respetar el resultado, aunque no ganara mi opción? Valoramos el voto y el diálogo como formas justas de decidir y aprendemos a respetar las decisiones de la mayoría. (Valoración)',
     '20 min', v_cont3) RETURNING id INTO v_v;
  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id, recursos_sugeridos, criterios_sugeridos)
  VALUES (v_cont3, 'La elección del aula',
          'Simulacro de elección democrática con campaña, voto secreto y conteo transparente para vivenciar la toma de decisiones.',
          'productiva', 4, 'basicos', 'bs_0_10', 10, v_p, v_t, v_pr, v_v, v_recs, v_cris);

  -- 3.3 CREATIVA: Guardianes de lo nuestro
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Ciencias Sociales', 'Práctica',
     'Conversamos sobre los espacios y bienes que compartimos todos: la plaza, el parque, la escuela, los pupitres, la posta, las calles. Preguntamos: ¿De quién son? ¿Qué pasa cuando alguien los ensucia o los rompe? Los estudiantes reconocen que los bienes públicos son de toda la comunidad. (Práctica)',
     '40 min', v_cont3) RETURNING id INTO v_p;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Ciencias Sociales', 'Teoría',
     'Aprendemos qué son los BIENES y ESPACIOS PÚBLICOS: pertenecen a todos y todos debemos cuidarlos (la plaza, la escuela, los parques, las calles). Aprendemos que cuidar lo público es un deber ciudadano y que también debemos resolver nuestros conflictos de forma PACÍFICA, dialogando en lugar de pelear. Cuidar lo de todos es construir el bien común. (Teoría)',
     '40 min', v_cont3) RETURNING id INTO v_t;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Ciencias Sociales', 'Producción',
     'Elaboramos entre todos el "Mural de los Guardianes de lo nuestro": cada estudiante aporta un dibujo o mensaje sobre cómo cuidar un bien público y cómo resolver un conflicto en paz. Definimos compromisos concretos para cuidar nuestra escuela y nuestra comunidad. Colocamos el mural en un lugar visible de la escuela. (Producción)',
     '60 min', v_cont3) RETURNING id INTO v_pr;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Ciencias Sociales', 'Valoración',
     'Contemplamos el mural y repasamos todo el año. Reflexionamos: ¿Qué aprendí sobre cuidar lo que es de todos y convivir en paz? ¿Cómo lo aprendí? ¿Qué tipo de ciudadano quiero ser? Cada estudiante dice un compromiso final de ciudadanía. Valoramos nuestro papel como guardianes del bien común y de la convivencia democrática. (Valoración)',
     '20 min', v_cont3) RETURNING id INTO v_v;
  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id, recursos_sugeridos, criterios_sugeridos)
  VALUES (v_cont3, 'Guardianes de lo nuestro',
          'Mural colectivo sobre el cuidado de los bienes públicos y la resolución pacífica de conflictos, cerrando el año con compromisos de ciudadanía.',
          'creativa', 4, 'basicos', 'bs_0_10', 10, v_p, v_t, v_pr, v_v, v_recs, v_cris);

END $seed$;
