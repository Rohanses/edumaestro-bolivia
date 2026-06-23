-- ════════════════════════════════════════════════════════════════════
-- CATÁLOGO: Matemática · Primaria · 3° · Trimestre 3
-- 3 contenidos × 3 secuencias = 9 secuencias + 36 momentos
-- ════════════════════════════════════════════════════════════════════

DO $seed$
DECLARE
  v_obj1 uuid; v_obj2 uuid;
  v_cri_ser uuid; v_cri_sab uuid; v_cri_hac uuid;
  v_rec_texto uuid; v_rec_pron uuid; v_rec_concreto uuid; v_rec_geo uuid; v_rec_dinero uuid;
  v_cont1 uuid; v_cont2 uuid; v_cont3 uuid;
  v_p uuid; v_t uuid; v_pr uuid; v_v uuid;
  v_recs uuid[]; v_cris uuid[];
BEGIN
  -- ── OBJETIVOS ────────────────────────────────────────────────────
  INSERT INTO public.cat_objetivos_aprendizaje (nivel, area, grado, trimestre, num_pdc, texto, variante, ejes) VALUES
    ('Primaria', 'Matemática', '3°', 3, 1,
     'Desarrollamos el pensamiento lógico-matemático mediante el aprendizaje de la multiplicación, el reconocimiento de figuras y cuerpos geométricos y el manejo del dinero en situaciones cotidianas, aplicándolos a la resolución de problemas y a proyectos productivos, para fortalecer la convivencia y la economía comunitaria.',
     1, ARRAY['Educación productiva y comunitaria']) RETURNING id INTO v_obj1;
  INSERT INTO public.cat_objetivos_aprendizaje (nivel, area, grado, trimestre, num_pdc, texto, variante, ejes) VALUES
    ('Primaria', 'Matemática', '3°', 3, 1,
     'Aplicamos la multiplicación como suma abreviada, identificamos figuras planas y cuerpos geométricos en nuestro entorno y utilizamos el dinero boliviano en compras y ventas simuladas, mediante juegos, construcciones y ferias, fortaleciendo la resolución de problemas de la vida cotidiana.',
     2, ARRAY['Educación productiva', 'Educación matemática para la vida']) RETURNING id INTO v_obj2;

  -- ── CRITERIOS ────────────────────────────────────────────────────
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria', 'Matemática', 'SER',
     'Demuestra perseverancia en la resolución de problemas, comparte estrategias con sus compañeros y valora el uso responsable del dinero y de los recursos en la vida comunitaria.',
     'actitudinal') RETURNING id INTO v_cri_ser;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria', 'Matemática', 'SABER',
     'Comprende la multiplicación como suma abreviada y las tablas hasta el 10, reconoce las figuras planas y los cuerpos geométricos, e identifica las monedas y billetes del sistema monetario boliviano.',
     'conceptual') RETURNING id INTO v_cri_sab;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria', 'Matemática', 'HACER',
     'Resuelve multiplicaciones sencillas, identifica y construye figuras y cuerpos geométricos, y realiza compras, ventas y cálculos de vuelto con dinero en situaciones simuladas.',
     'procedimental') RETURNING id INTO v_cri_hac;

  -- ── RECURSOS ─────────────────────────────────────────────────────
  INSERT INTO public.cat_recursos_didacticos (area, nivel, tipo, titulo, descripcion, autor, anio) VALUES
    ('Matemática', 'Primaria', 'texto',
     'Texto de aprendizaje de Matemática - 3° Primaria',
     'Texto oficial del Ministerio de Educación con contenidos de multiplicación, geometría y dinero.',
     'Ministerio de Educación', 2025) RETURNING id INTO v_rec_texto;
  INSERT INTO public.cat_recursos_didacticos (area, nivel, tipo, titulo, descripcion, autor, anio) VALUES
    ('Matemática', 'Primaria', 'texto',
     'Prontuario de mis aprendizajes - 3° Primaria',
     'Cuadernillo de actividades complementarias del MinEdu.',
     'Ministerio de Educación', 2024) RETURNING id INTO v_rec_pron;
  INSERT INTO public.cat_recursos_didacticos (area, nivel, tipo, titulo, descripcion) VALUES
    ('Matemática', 'Primaria', 'material',
     'Material concreto para multiplicar',
     'Semillas grandes (porotos, maíz), tapitas, palitos, hueveras o cajas para formar grupos iguales, tablero de multiplicar, tarjetas con las tablas.') RETURNING id INTO v_rec_concreto;
  INSERT INTO public.cat_recursos_didacticos (area, nivel, tipo, titulo, descripcion) VALUES
    ('Matemática', 'Primaria', 'material',
     'Material geométrico',
     'Figuras de cartulina (cuadrado, triángulo, círculo, rectángulo), cuerpos geométricos (cajas, latas, pelotas, conos de papel), palitos y plastilina para construir, regla.') RETURNING id INTO v_rec_geo;
  INSERT INTO public.cat_recursos_didacticos (area, nivel, tipo, titulo, descripcion) VALUES
    ('Matemática', 'Primaria', 'material',
     'Dinero didáctico boliviano',
     'Réplicas de monedas (Bs 1, 2, 5) y billetes (Bs 10, 20, 50, 100) en cartulina, etiquetas de precios, productos de juguete o envases vacíos para la tienda del aula.') RETURNING id INTO v_rec_dinero;

  v_recs := ARRAY[v_rec_texto, v_rec_pron, v_rec_concreto, v_rec_geo, v_rec_dinero];
  v_cris := ARRAY[v_cri_ser, v_cri_sab, v_cri_hac];

  -- ── CONTENIDOS ───────────────────────────────────────────────────
  INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador) VALUES
    ('Primaria', 'Matemática', '3°', 3,
     'La multiplicación como suma abreviada',
     'Concepto de multiplicación: suma de sumandos iguales. Las tablas de multiplicar hasta el 10. Multiplicación por una cifra. Resolución de problemas cotidianos con multiplicación.',
     1, 4, 'Educación productiva') RETURNING id INTO v_cont1;
  INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador) VALUES
    ('Primaria', 'Matemática', '3°', 3,
     'Figuras planas y cuerpos geométricos',
     'Figuras planas: cuadrado, rectángulo, triángulo, círculo. Sus lados y vértices. Cuerpos geométricos: cubo, esfera, cilindro, cono. Identificación de formas geométricas en objetos del entorno.',
     2, 4, 'Educación productiva') RETURNING id INTO v_cont2;
  INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador) VALUES
    ('Primaria', 'Matemática', '3°', 3,
     'El dinero y las operaciones',
     'Monedas y billetes de Bolivia. Valor del dinero. Compras y ventas: cálculo del total y del vuelto. Operaciones combinadas con dinero. El ahorro y el uso responsable del dinero.',
     3, 4, 'Educación productiva') RETURNING id INTO v_cont3;

  -- ════════════════════════════════════════════════════════════════
  -- CONTENIDO 1: La multiplicación
  -- ════════════════════════════════════════════════════════════════

  -- 1.1 LÚDICA: Los grupos saltarines
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Matemática', 'Práctica',
     'Empezamos con un juego de agrupar: la maestra pide "fórmense en grupos de 2", luego "de 3", "de 5", y contamos cuántos hay en total. Conversamos: ¿Es más rápido contar de uno en uno o de grupo en grupo? Saltamos contando de 2 en 2 y de 5 en 5. Activamos la idea de sumar grupos iguales. (Práctica)',
     '40 min', v_cont1) RETURNING id INTO v_p;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Matemática', 'Teoría',
     'Aprendemos que MULTIPLICAR es sumar grupos iguales de forma abreviada: 3 grupos de 4 es 4+4+4 = 12, y se escribe 3 × 4 = 12. Conocemos los signos × (por) e = (igual) y las partes (factores y producto). Construimos juntos la tabla del 2 y del 5 saltando en la recta numérica. (Teoría)',
     '40 min', v_cont1) RETURNING id INTO v_t;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Matemática', 'Producción',
     'Con material concreto (porotos en tapitas), cada estudiante representa multiplicaciones: forma los grupos, los suma y escribe la multiplicación correspondiente. Resolvemos en parejas tarjetas de "grupos iguales" (ej. 4 cajas con 3 huevos = 4×3). Jugamos al bingo de las tablas del 2 y del 5. (Producción)',
     '60 min', v_cont1) RETURNING id INTO v_pr;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Matemática', 'Valoración',
     'Reflexionamos: ¿Por qué multiplicar es más rápido que sumar muchas veces? ¿Dónde usamos esto en la vida (comprar 3 panes a 2 Bs)? Cada estudiante dice una multiplicación que aprendió hoy. Valoramos el esfuerzo y la práctica para aprender las tablas. (Valoración)',
     '20 min', v_cont1) RETURNING id INTO v_v;
  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id, recursos_sugeridos, criterios_sugeridos)
  VALUES (v_cont1, 'Los grupos saltarines',
          'La multiplicación como suma de grupos iguales, con material concreto, conteo saltado y bingo de tablas del 2 y del 5.',
          'ludica', 4, 'basicos', 'bs_0_10', 8, v_p, v_t, v_pr, v_v, v_recs, v_cris);

  -- 1.2 PRODUCTIVA: La huerta multiplicadora
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Matemática', 'Práctica',
     'Conversamos sobre cómo se siembra en filas: ¿Han visto un huerto o un sembradío? Las plantas se ordenan en filas y columnas. Mostramos una imagen de un huerto con plantas en filas iguales y preguntamos: ¿Cómo contamos cuántas plantas hay sin contar una por una? (Práctica)',
     '40 min', v_cont1) RETURNING id INTO v_p;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Matemática', 'Teoría',
     'Aprendemos la multiplicación con la idea de FILAS y COLUMNAS (arreglo rectangular): 4 filas de 3 plantas = 4 × 3 = 12 plantas. Vemos que da igual contar por filas o por columnas (propiedad conmutativa: 4×3 = 3×4). Construimos las tablas del 3 y del 4 con arreglos dibujados. (Teoría)',
     '40 min', v_cont1) RETURNING id INTO v_t;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Matemática', 'Producción',
     'Cada grupo diseña en una cartulina su "huerta multiplicadora": dibuja un sembradío con filas y columnas de plantas (semillas pegadas o dibujadas) y escribe la multiplicación que representa cuántas plantas tiene en total. Crean al menos 3 huertas distintas con diferentes multiplicaciones y las resuelven. (Producción)',
     '60 min', v_cont1) RETURNING id INTO v_pr;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Matemática', 'Valoración',
     'Cada grupo presenta su huerta y la multiplicación que la representa. Reflexionamos: ¿Cómo nos ayuda la multiplicación a contar cosas ordenadas en filas? ¿Dónde más vemos arreglos así (azulejos, cajas de huevos, sillas del aula)? Valoramos la utilidad de la multiplicación en el trabajo productivo. (Valoración)',
     '20 min', v_cont1) RETURNING id INTO v_v;
  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id, recursos_sugeridos, criterios_sugeridos)
  VALUES (v_cont1, 'La huerta multiplicadora',
          'La multiplicación como arreglo rectangular (filas y columnas) mediante el diseño de huertas, con tablas del 3 y del 4.',
          'productiva', 4, 'basicos', 'bs_0_10', 8, v_p, v_t, v_pr, v_v, v_recs, v_cris);

  -- 1.3 INVESTIGATIVA: Los descubridores de patrones
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Matemática', 'Práctica',
     'La maestra muestra una tabla de multiplicar completa (cuadro de doble entrada) y propone el reto: "Esta tabla esconde muchos secretos, ¿podemos descubrirlos?" Los estudiantes observan y comentan lo que notan: números que se repiten, filas que crecen. Despertamos la curiosidad por los patrones. (Práctica)',
     '40 min', v_cont1) RETURNING id INTO v_p;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Matemática', 'Teoría',
     'Investigamos patrones de las tablas: la del 2 da números pares; la del 5 termina en 0 o 5; la del 10 solo agrega un cero; multiplicar por 1 deja el mismo número; multiplicar por 0 da 0. Aprendemos estos "trucos" para memorizar más fácil y completamos las tablas del 6 al 10 apoyándonos en lo que ya sabemos. (Teoría)',
     '40 min', v_cont1) RETURNING id INTO v_t;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Matemática', 'Producción',
     'Cada pareja recibe una tabla pitagórica (cuadro de multiplicar) y la colorea buscando patrones: pintan de un color los números pares, de otro los múltiplos de 5, etc. Anotan en una ficha 3 patrones que descubrieron. Luego se ponen a prueba resolviendo multiplicaciones usando los trucos hallados. (Producción)',
     '60 min', v_cont1) RETURNING id INTO v_pr;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Matemática', 'Valoración',
     'Cada pareja comparte un patrón que descubrió. Reflexionamos: ¿Qué truco me ayuda más a recordar las tablas? ¿Por qué las matemáticas tienen patrones tan ordenados? Valoramos el descubrimiento propio como una forma poderosa de aprender. (Valoración)',
     '20 min', v_cont1) RETURNING id INTO v_v;
  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id, recursos_sugeridos, criterios_sugeridos)
  VALUES (v_cont1, 'Los descubridores de patrones',
          'Exploración de patrones en la tabla pitagórica para aprender trucos de memorización y completar las tablas del 6 al 10.',
          'investigativa', 4, 'basicos', 'bs_0_10', 8, v_p, v_t, v_pr, v_v, v_recs, v_cris);

  -- ════════════════════════════════════════════════════════════════
  -- CONTENIDO 2: Figuras planas y cuerpos geométricos
  -- ════════════════════════════════════════════════════════════════

  -- 2.1 INVESTIGATIVA: Cazadores de formas
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Matemática', 'Práctica',
     'Proponemos una "cacería de formas" por el aula: los estudiantes buscan objetos con forma de cuadrado, círculo, triángulo y rectángulo (ventana, reloj, escuadra, puerta). Cada uno señala lo que encontró. Recogemos los hallazgos y los agrupamos por forma en la pizarra. (Práctica)',
     '40 min', v_cont2) RETURNING id INTO v_p;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Matemática', 'Teoría',
     'Aprendemos las FIGURAS PLANAS y sus características: el CUADRADO (4 lados iguales), el RECTÁNGULO (4 lados, 2 largos y 2 cortos), el TRIÁNGULO (3 lados) y el CÍRCULO (sin lados, redondo). Aprendemos qué son los LADOS y los VÉRTICES (las esquinas) y contamos cuántos tiene cada figura. (Teoría)',
     '40 min', v_cont2) RETURNING id INTO v_t;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Matemática', 'Producción',
     'Cada estudiante completa una ficha de investigación: dibuja cada figura plana, escribe cuántos lados y vértices tiene y anota 2 objetos del aula o de su casa que tengan esa forma. Luego, con palitos y plastilina, construyen las figuras (el círculo con una cuerda o tapa). Exponemos las figuras construidas. (Producción)',
     '60 min', v_cont2) RETURNING id INTO v_pr;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Matemática', 'Valoración',
     'Cada estudiante muestra sus figuras y dice sus lados y vértices. Reflexionamos: ¿Qué forma es la más común en el aula? ¿Por qué muchas cosas son rectangulares (puertas, hojas, ventanas)? Valoramos la presencia de la geometría en todo lo que nos rodea. (Valoración)',
     '20 min', v_cont2) RETURNING id INTO v_v;
  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id, recursos_sugeridos, criterios_sugeridos)
  VALUES (v_cont2, 'Cazadores de formas',
          'Identificación de figuras planas en el entorno, estudio de lados y vértices y construcción de figuras con palitos.',
          'investigativa', 4, 'basicos', 'bs_0_10', 9, v_p, v_t, v_pr, v_v, v_recs, v_cris);

  -- 2.2 CREATIVA: El cuadro geométrico
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Matemática', 'Práctica',
     'Mostramos obras de arte o tejidos bolivianos (aguayos) hechos con figuras geométricas. Conversamos: ¿Qué figuras ven en este tejido? ¿Se puede hacer un dibujo bonito solo con cuadrados, triángulos y círculos? Animamos la creatividad con formas. (Práctica)',
     '40 min', v_cont2) RETURNING id INTO v_p;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Matemática', 'Teoría',
     'Repasamos las figuras planas y observamos cómo se combinan: dos triángulos forman un cuadrado, varios cuadrados forman un rectángulo grande. Aprendemos que con figuras simples podemos componer figuras y dibujos más complejos. Vemos cómo el aguayo usa la simetría y la repetición de figuras. (Teoría)',
     '40 min', v_cont2) RETURNING id INTO v_t;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Matemática', 'Producción',
     'Cada estudiante crea un "cuadro geométrico": recorta figuras planas de cartulina de colores (cuadrados, triángulos, círculos, rectángulos) y las combina pegándolas para formar un dibujo (una casa, un animal, un robot, un paisaje). Debajo, cuenta y anota cuántas figuras de cada tipo usó. (Producción)',
     '60 min', v_cont2) RETURNING id INTO v_pr;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Matemática', 'Valoración',
     'Montamos una galería con los cuadros geométricos. Cada estudiante presenta su obra y dice qué figuras usó y cuántas. Reflexionamos: ¿Cómo nos ayudaron las figuras para crear arte? ¿Qué figura fue la más útil? Valoramos la unión de las matemáticas con la creatividad y el arte. (Valoración)',
     '20 min', v_cont2) RETURNING id INTO v_v;
  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id, recursos_sugeridos, criterios_sugeridos)
  VALUES (v_cont2, 'El cuadro geométrico',
          'Composición artística con figuras planas recortadas, inspirada en los tejidos bolivianos, contando las figuras usadas.',
          'creativa', 4, 'basicos', 'bs_0_10', 9, v_p, v_t, v_pr, v_v, v_recs, v_cris);

  -- 2.3 PRODUCTIVA: Constructores de cuerpos
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Matemática', 'Práctica',
     'La maestra muestra objetos reales: una caja (cubo), una pelota (esfera), una lata (cilindro) y un cono de helado o sombrero de fiesta (cono). Los estudiantes los tocan y describen: ¿rueda o no rueda? ¿tiene esquinas? ¿tiene caras planas? Exploramos las diferencias con los cuerpos en la mano. (Práctica)',
     '40 min', v_cont2) RETURNING id INTO v_p;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Matemática', 'Teoría',
     'Aprendemos los CUERPOS GEOMÉTRICOS: el CUBO (6 caras cuadradas, como un dado), el CILINDRO (rueda y tiene 2 caras circulares, como una lata), la ESFERA (rueda en todas direcciones, como una pelota) y el CONO (una punta y una base circular). Diferenciamos los que ruedan de los que no, y relacionamos cada cuerpo con objetos cotidianos. (Teoría)',
     '40 min', v_cont2) RETURNING id INTO v_t;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Matemática', 'Producción',
     'Por grupos, los estudiantes construyen cuerpos geométricos con material reciclado: arman un cubo con cartulina (plantilla), forman un cilindro enrollando papel, hacen un cono y usan una bola de papel como esfera. Con sus cuerpos construyen una "maqueta de la ciudad geométrica" (edificios cúbicos, tanques cilíndricos, etc.). (Producción)',
     '60 min', v_cont2) RETURNING id INTO v_pr;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Matemática', 'Valoración',
     'Cada grupo presenta su ciudad geométrica e identifica los cuerpos usados. Reflexionamos: ¿Qué cuerpo fue más fácil de construir? ¿Por qué los tanques de agua son cilíndricos y las cajas son cúbicas? Valoramos cómo la geometría sirve para construir y diseñar cosas reales. (Valoración)',
     '20 min', v_cont2) RETURNING id INTO v_v;
  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id, recursos_sugeridos, criterios_sugeridos)
  VALUES (v_cont2, 'Constructores de cuerpos',
          'Construcción de cuerpos geométricos con material reciclado y una maqueta de "ciudad geométrica" que los integra.',
          'productiva', 4, 'basicos', 'bs_0_10', 9, v_p, v_t, v_pr, v_v, v_recs, v_cris);

  -- ════════════════════════════════════════════════════════════════
  -- CONTENIDO 3: El dinero y las operaciones
  -- ════════════════════════════════════════════════════════════════

  -- 3.1 PRODUCTIVA: La tienda del aula
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Matemática', 'Práctica',
     'Conversamos: ¿Han ido a comprar a la tienda? ¿Qué monedas y billetes conocen? La maestra muestra réplicas del dinero boliviano (monedas de 1, 2, 5 Bs y billetes de 10, 20, 50, 100). Los estudiantes los reconocen y los ordenan de menor a mayor valor. (Práctica)',
     '40 min', v_cont3) RETURNING id INTO v_p;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Matemática', 'Teoría',
     'Aprendemos el valor de cada moneda y billete boliviano y cómo combinarlos para formar una cantidad (ej. 7 Bs = 5 + 2, o 2+2+2+1). Aprendemos a calcular el TOTAL de una compra sumando los precios, y el VUELTO restando del dinero entregado. Practicamos con ejemplos sencillos en la pizarra. (Teoría)',
     '40 min', v_cont3) RETURNING id INTO v_t;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Matemática', 'Producción',
     'Montamos la "Tienda del aula": exhibimos productos (envases vacíos, frutas de juguete) con etiquetas de precio. Por turnos, unos estudiantes son vendedores y otros compradores con el dinero didáctico. Realizan compras reales: calculan el total, pagan y cobran o reciben el vuelto correctamente. Anotan sus operaciones en una hoja de "caja". (Producción)',
     '60 min', v_cont3) RETURNING id INTO v_pr;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Matemática', 'Valoración',
     'Cerramos la tienda y revisamos las hojas de caja. Reflexionamos: ¿Fue fácil calcular el vuelto? ¿Por qué es importante saber manejar el dinero? Conversamos sobre el ahorro y el uso responsable del dinero en la familia. Cada estudiante dice para qué le gustaría ahorrar. (Valoración)',
     '20 min', v_cont3) RETURNING id INTO v_v;
  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id, recursos_sugeridos, criterios_sugeridos)
  VALUES (v_cont3, 'La tienda del aula',
          'Tienda simulada con dinero didáctico boliviano para calcular totales y vueltos, reflexionando sobre el ahorro.',
          'productiva', 4, 'basicos', 'bs_0_10', 10, v_p, v_t, v_pr, v_v, v_recs, v_cris);

  -- 3.2 LÚDICA: El mercado de las multiplicaciones
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Matemática', 'Práctica',
     'Planteamos situaciones del mercado: "Si una naranja cuesta 2 Bs, ¿cuánto cuestan 4 naranjas?" Los estudiantes resuelven oralmente y notamos que aquí usamos la multiplicación junto con el dinero. Activamos las dos ideas: precios y cantidades. (Práctica)',
     '40 min', v_cont3) RETURNING id INTO v_p;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Matemática', 'Teoría',
     'Aprendemos a resolver problemas de compra con multiplicación: cuando compramos varias unidades del mismo producto, multiplicamos el precio por la cantidad (3 panes a 2 Bs = 3 × 2 = 6 Bs). Combinamos multiplicación y suma para compras de varios productos. Practicamos leyendo bien el problema antes de calcular. (Teoría)',
     '40 min', v_cont3) RETURNING id INTO v_t;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Matemática', 'Producción',
     'Jugamos al "Mercado de las multiplicaciones" por equipos: cada equipo recibe una lista de compras (ej. 4 panes a 2 Bs, 3 jugos a 5 Bs) y, con dinero didáctico, debe calcular cuánto pagar en total usando multiplicación y suma. Resuelven varias tarjetas de problemas y ganan puntos por respuestas correctas y bien explicadas. (Producción)',
     '60 min', v_cont3) RETURNING id INTO v_pr;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Matemática', 'Valoración',
     'Comparamos las soluciones de los equipos y vemos distintas formas de llegar al resultado. Reflexionamos: ¿La multiplicación nos hizo más rápido el cálculo de las compras? ¿Dónde usaré esto cuando ayude a comprar en casa? Valoramos la matemática como herramienta para la vida diaria. (Valoración)',
     '20 min', v_cont3) RETURNING id INTO v_v;
  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id, recursos_sugeridos, criterios_sugeridos)
  VALUES (v_cont3, 'El mercado de las multiplicaciones',
          'Resolución de problemas de compra que combinan multiplicación y suma con dinero didáctico, por equipos.',
          'ludica', 4, 'basicos', 'bs_0_10', 10, v_p, v_t, v_pr, v_v, v_recs, v_cris);

  -- 3.3 INVESTIGATIVA: El proyecto de ahorro
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Matemática', 'Práctica',
     'Conversamos sobre el ahorro: ¿Alguna vez ahorraron para comprar algo? ¿Cómo lo hicieron? Planteamos un reto: "¿Cuánto tiempo nos tomaría ahorrar para comprar algo si guardamos un poco cada día?" Despertamos el interés por planificar el dinero. (Práctica)',
     '40 min', v_cont3) RETURNING id INTO v_p;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Matemática', 'Teoría',
     'Aprendemos qué es AHORRAR: guardar parte del dinero para una meta futura. Vemos cómo calcular un ahorro acumulado usando suma o multiplicación (si guardo 2 Bs por día, en 5 días tengo 2×5 = 10 Bs). Aprendemos a planificar: definir una meta, cuánto cuesta y cuánto ahorrar cada día o semana. (Teoría)',
     '40 min', v_cont3) RETURNING id INTO v_t;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Matemática', 'Producción',
     'Cada estudiante elabora su "plan de ahorro": elige una meta imaginaria (un juguete de 30 Bs, un libro de 20 Bs), decide cuánto ahorrará por día o semana y calcula en una tabla cuántos días o semanas necesitará para juntar el dinero. Investigan también, preguntando en casa, cómo ahorra su familia. (Producción)',
     '60 min', v_cont3) RETURNING id INTO v_pr;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Matemática', 'Valoración',
     'Cada estudiante presenta su plan de ahorro. Reflexionamos: ¿Es difícil ahorrar? ¿Vale la pena esperar para conseguir lo que queremos? ¿Cómo ahorra mi familia? Valoramos el ahorro y el uso responsable del dinero como un hábito importante para la vida y la economía de la familia. (Valoración)',
     '20 min', v_cont3) RETURNING id INTO v_v;
  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id, recursos_sugeridos, criterios_sugeridos)
  VALUES (v_cont3, 'El proyecto de ahorro',
          'Elaboración de un plan de ahorro personal con cálculos de acumulación, vinculando matemática y educación financiera.',
          'investigativa', 4, 'basicos', 'bs_0_10', 10, v_p, v_t, v_pr, v_v, v_recs, v_cris);

END $seed$;
