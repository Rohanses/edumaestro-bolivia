-- ════════════════════════════════════════════════════════════════════
-- CATÁLOGO: Matemática · Primaria · 3° · Trimestre 2
-- 3 contenidos × 3 secuencias = 9 secuencias + 36 momentos
-- ════════════════════════════════════════════════════════════════════

DO $seed$
DECLARE
  v_obj1 uuid; v_obj2 uuid;
  v_cri_ser uuid; v_cri_sab uuid; v_cri_hac uuid;
  v_rec_minedu1 uuid; v_rec_minedu2 uuid; v_rec_concreto uuid; v_rec_medida uuid; v_rec_fracc uuid;
  v_cont1 uuid; v_cont2 uuid; v_cont3 uuid;
  v_p uuid; v_t uuid; v_pr uuid; v_v uuid;
  v_recs uuid[]; v_cris uuid[];
BEGIN
  -- ── OBJETIVOS ────────────────────────────────────────────────────
  INSERT INTO public.cat_objetivos_aprendizaje (nivel, area, grado, trimestre, num_pdc, texto, variante, ejes) VALUES
    ('Primaria', 'Matemática', '3°', 2, 1,
     'Desarrollamos el pensamiento lógico-matemático mediante el aprendizaje de la división, las fracciones simples y las medidas de longitud y tiempo, aplicándolos a situaciones de la vida cotidiana y comunitaria, para fortalecer la resolución de problemas y la convivencia productiva.',
     1, ARRAY['Educación productiva y comunitaria']) RETURNING id INTO v_obj1;
  INSERT INTO public.cat_objetivos_aprendizaje (nivel, area, grado, trimestre, num_pdc, texto, variante, ejes) VALUES
    ('Primaria', 'Matemática', '3°', 2, 1,
     'Aplicamos la división como reparto equitativo, reconocemos las fracciones de uso cotidiano (1/2, 1/3, 1/4) y utilizamos unidades de longitud y tiempo mediante juegos, mediciones reales y proyectos productivos en el aula y la familia.',
     2, ARRAY['Educación productiva', 'Educación matemática para la vida']) RETURNING id INTO v_obj2;

  -- ── CRITERIOS ────────────────────────────────────────────────────
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria', 'Matemática', 'SER',
     'Demuestra perseverancia en la resolución de problemas, comparte estrategias con sus compañeros y valora el sentido práctico de las matemáticas en la vida cotidiana.',
     'actitudinal') RETURNING id INTO v_cri_ser;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria', 'Matemática', 'SABER',
     'Identifica la división como reparto equitativo, reconoce fracciones simples (medio, tercio, cuarto) y conoce las unidades básicas de longitud (cm, m) y tiempo (hora, día, semana).',
     'conceptual') RETURNING id INTO v_cri_sab;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria', 'Matemática', 'HACER',
     'Resuelve divisiones sencillas, representa fracciones con material concreto, mide longitudes con regla y registra el paso del tiempo en relojes y calendarios de la vida cotidiana.',
     'procedimental') RETURNING id INTO v_cri_hac;

  -- ── RECURSOS ─────────────────────────────────────────────────────
  INSERT INTO public.cat_recursos_didacticos (area, nivel, tipo, titulo, descripcion, autor, anio) VALUES
    ('Matemática', 'Primaria', 'texto',
     'Texto de aprendizaje de Matemática - 3° Primaria',
     'Texto oficial del Ministerio de Educación con contenidos de división, fracciones y medidas.',
     'Ministerio de Educación', 2025) RETURNING id INTO v_rec_minedu1;
  INSERT INTO public.cat_recursos_didacticos (area, nivel, tipo, titulo, descripcion, autor, anio) VALUES
    ('Matemática', 'Primaria', 'texto',
     'Prontuario de mis aprendizajes - 3° Primaria',
     'Cuadernillo de actividades complementarias del MinEdu.',
     'Ministerio de Educación', 2024) RETURNING id INTO v_rec_minedu2;
  INSERT INTO public.cat_recursos_didacticos (area, nivel, tipo, titulo, descripcion) VALUES
    ('Matemática', 'Primaria', 'material',
     'Material concreto para reparto y fracciones',
     'Semillas grandes (porotos, maíz), tapitas, palitos, frutas y panes para repartir, papel de colores para recortar fracciones, cuerdas para representar medidas.') RETURNING id INTO v_rec_concreto;
  INSERT INTO public.cat_recursos_didacticos (area, nivel, tipo, titulo, descripcion) VALUES
    ('Matemática', 'Primaria', 'material',
     'Reglas, cintas métricas y reloj de aula',
     'Reglas de 30 cm (una por estudiante), una cinta métrica de 1 m o 1.5 m, un reloj de pared con números visibles, un calendario del año en curso.') RETURNING id INTO v_rec_medida;
  INSERT INTO public.cat_recursos_didacticos (area, nivel, tipo, titulo, descripcion) VALUES
    ('Matemática', 'Primaria', 'material',
     'Tarjetas de fracciones y rompecabezas',
     'Conjunto de tarjetas con dibujos de fracciones (medios, tercios, cuartos) usando círculos, cuadrados y barras. Rompecabezas de fracciones para armar.') RETURNING id INTO v_rec_fracc;

  v_recs := ARRAY[v_rec_minedu1, v_rec_minedu2, v_rec_concreto, v_rec_medida, v_rec_fracc];
  v_cris := ARRAY[v_cri_ser, v_cri_sab, v_cri_hac];

  -- ── CONTENIDOS ───────────────────────────────────────────────────
  INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador) VALUES
    ('Primaria', 'Matemática', '3°', 2,
     'La división como reparto equitativo',
     'Concepto de división. Reparto en partes iguales. Tablas de dividir hasta 10. Resolución de problemas sencillos de la vida cotidiana.',
     1, 4, 'Educación productiva') RETURNING id INTO v_cont1;
  INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador) VALUES
    ('Primaria', 'Matemática', '3°', 2,
     'Fracciones simples: medios, tercios y cuartos',
     'La fracción como parte de un todo. Representación gráfica. Las fracciones 1/2, 1/3, 1/4 en situaciones cotidianas: cocina, reparto, dinero.',
     2, 4, 'Educación productiva') RETURNING id INTO v_cont2;
  INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador) VALUES
    ('Primaria', 'Matemática', '3°', 2,
     'Medidas de longitud y tiempo',
     'Unidades de longitud: centímetro y metro. Uso de la regla y la cinta métrica. Unidades de tiempo: hora, día, semana, mes. Lectura del reloj y el calendario.',
     3, 4, 'Educación matemática para la vida') RETURNING id INTO v_cont3;

  -- ════════════════════════════════════════════════════════════════
  -- CONTENIDO 1: La división como reparto equitativo
  -- ════════════════════════════════════════════════════════════════

  -- 1.1 LÚDICA: El reparto justo
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Matemática', 'Práctica',
     'Empezamos con una historia: "Pedrito tiene 12 caramelos y quiere repartirlos entre sus 4 amigos. ¿Cuántos caramelos le tocan a cada uno?". Usamos tapitas, semillas o papelitos para representar los caramelos. En grupos, los estudiantes hacen el reparto físicamente: separan 12 objetos en 4 montoncitos iguales. Comparamos los resultados. Después la maestra propone otros problemas: 15 panes para 5 niños, 18 lápices para 6 amigos, 20 mandarinas para 4 personas. (Práctica)',
     '40 min', v_cont1) RETURNING id INTO v_p;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Matemática', 'Teoría',
     'Aprendemos que la DIVISIÓN es REPARTIR EN PARTES IGUALES. Conocemos el símbolo ÷ y los términos: DIVIDENDO (cuántos hay), DIVISOR (entre cuántos repartimos), COCIENTE (cuántos toca a cada uno). Ejemplo: 12 ÷ 4 = 3. Aprendemos a leer: "doce dividido entre cuatro es igual a tres". Practicamos divisiones de las tablas: 2, 5, 10, después 3, 4, 6. Hacemos un cartel grande con la "Tabla del reparto justo". (Teoría)',
     '40 min', v_cont1) RETURNING id INTO v_t;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Matemática', 'Producción',
     'Jugamos al "Repartidor del 3°": cada estudiante recibe una tarjeta con un problema de reparto (ej: "Repartir 24 galletas entre 6 niños"). Los compañeros, en parejas, resuelven con material concreto y escriben la división en su cuaderno. Después intercambian tarjetas con otra pareja. Al final cada estudiante inventa su propio problema de reparto de su vida cotidiana (con hermanos, animales, dulces) y lo dibuja en una cartulina. (Producción)',
     '60 min', v_cont1) RETURNING id INTO v_pr;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Matemática', 'Valoración',
     'Reflexionamos: ¿Por qué es importante repartir en partes iguales? ¿Qué pasa cuando el reparto no es justo? ¿En qué situaciones de mi familia hacemos divisiones? ¿Qué problema me costó más resolver hoy? Compartimos un caso de "reparto justo" de la vida real. (Valoración)',
     '20 min', v_cont1) RETURNING id INTO v_v;
  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id, recursos_sugeridos, criterios_sugeridos)
  VALUES (v_cont1, 'El reparto justo',
          'Reparto físico con semillas/tapitas, juego del repartidor con tarjetas y problemas inventados de la vida cotidiana.',
          'ludica', 4, 'basicos', 'bs_0_10', 5, v_p, v_t, v_pr, v_v, v_recs, v_cris);

  -- 1.2 CULTURAL: La cosecha de la familia
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Matemática', 'Práctica',
     'Conversamos: ¿Qué se cosecha en tu familia o en tu pueblo? ¿Cómo se reparte? La maestra cuenta una historia: "Don Mariano cosechó 30 papas y las quiere repartir entre sus 5 hijos para que cada uno tenga lo mismo". Usamos papas reales o piedritas y representamos. Discutimos: ¿qué pasa si tiene 31? ¿qué hace con la que sobra? Compartimos cómo se reparte en nuestras casas la cosecha, la comida, el dinero. (Práctica)',
     '40 min', v_cont1) RETURNING id INTO v_p;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Matemática', 'Teoría',
     'Aprendemos sobre la DIVISIÓN EXACTA (cuando no sobra nada: 30 ÷ 5 = 6) y la DIVISIÓN INEXACTA o con RESIDUO (cuando sobra: 31 ÷ 5 = 6 y sobra 1). Conocemos el concepto de RESIDUO. Vinculamos con prácticas de la vida boliviana: el "ayni" como ayuda mutua, el "minka" como trabajo comunitario, donde el reparto del fruto se hace siempre con justicia. Aprendemos que en la cultura andina y amazónica el reparto equitativo es un valor fundamental. (Teoría)',
     '40 min', v_cont1) RETURNING id INTO v_t;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Matemática', 'Producción',
     'Cada estudiante elabora "Mi cuaderno de cosechas": dibuja al menos 3 situaciones reales de su familia donde se hace un reparto (la comida, los caramelos, las tareas de casa, el dinero para la merienda). Escribe la operación de división correspondiente. Después, en grupos, los estudiantes inventan una historia del "ayni del 3°": un problema de división con residuo donde se debe decidir qué hacer con lo que sobra (compartirlo, guardarlo, regalarlo). Presentan sus historias. (Producción)',
     '60 min', v_cont1) RETURNING id INTO v_pr;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Matemática', 'Valoración',
     'Reflexionamos: ¿Qué aprendí del reparto en mi familia? ¿Por qué nuestros abuelos siempre han repartido todo? ¿Qué hago yo cuando algo sobra: lo guardo o lo comparto? ¿Cómo aplica el ayni en mi vida diaria? Compartimos un valor que aprendimos del reparto justo. (Valoración)',
     '20 min', v_cont1) RETURNING id INTO v_v;
  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id, recursos_sugeridos, criterios_sugeridos)
  VALUES (v_cont1, 'La cosecha de la familia',
          'Reparto con cosecha familiar, ayni y minka, división exacta vs con residuo en contexto cultural boliviano.',
          'cultural', 4, 'basicos', 'bs_0_10', 5, v_p, v_t, v_pr, v_v, v_recs, v_cris);

  -- 1.3 PRODUCTIVA: La empresa del aula
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Matemática', 'Práctica',
     'Conversamos: ¿Sabes cuánto cuesta una galleta? ¿Cuánto el pan? Si compras una bolsa de caramelos, ¿cuántos hay y cuánto cuesta cada uno? La maestra propone que el 3° forme una "Empresa del aula": imagina que producen 60 galletas para vender en el recreo a sus compañeros, y deben repartir las ganancias entre los 12 trabajadores. Empezamos a planear con materiales (papelitos como galletas, tapitas como bolivianos). (Práctica)',
     '40 min', v_cont1) RETURNING id INTO v_p;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Matemática', 'Teoría',
     'Aprendemos a APLICAR la división en situaciones productivas: si producimos 60 galletas y queremos vender en bolsitas de 5, ¿cuántas bolsitas haremos? (60 ÷ 5 = 12 bolsitas). Si la ganancia total es Bs. 36 y somos 12 trabajadores, ¿cuánto le toca a cada uno? (36 ÷ 12 = 3). Aprendemos también el concepto de TOTAL, AGRUPACIÓN y REPARTO de ganancias. Conocemos cómo en una empresa todo se planifica con divisiones y multiplicaciones. (Teoría)',
     '40 min', v_cont1) RETURNING id INTO v_t;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Matemática', 'Producción',
     'En grupos de 4-5, los estudiantes forman "mini-empresas del aula" y eligen un producto imaginario para vender (jugos, panes, galletas, manualidades). Para cada producto deciden: cantidad total a producir, precio unitario, número de "trabajadores", cómo repartir las ganancias. Resuelven 3 divisiones por grupo y las escriben en una cartulina como "Plan de mi empresa". Presentan al curso. La maestra los felicita con monedas didácticas de premio. (Producción)',
     '60 min', v_cont1) RETURNING id INTO v_pr;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Matemática', 'Valoración',
     'Reflexionamos como empresarios: ¿Qué fue lo más difícil de planificar mi empresa? ¿Por qué necesitamos las matemáticas para emprender? ¿En qué situaciones de mi casa hay "empresa" (negocio, taller, tienda)? ¿Qué le contaré a mi familia sobre mi plan? Compartimos lo que aprendimos sobre planificación. (Valoración)',
     '20 min', v_cont1) RETURNING id INTO v_v;
  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id, recursos_sugeridos, criterios_sugeridos)
  VALUES (v_cont1, 'La empresa del aula',
          'Mini-empresas: producción, agrupación en bolsitas, reparto de ganancias entre trabajadores. Matemática aplicada al emprendimiento.',
          'productiva', 4, 'basicos', 'bs_0_10', 5, v_p, v_t, v_pr, v_v, v_recs, v_cris);

  -- ════════════════════════════════════════════════════════════════
  -- CONTENIDO 2: Fracciones simples
  -- ════════════════════════════════════════════════════════════════

  -- 2.1 LÚDICA: La pizza fraccionada
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Matemática', 'Práctica',
     'La maestra trae círculos grandes de cartulina (uno por grupo) que serán "pizzas". Los estudiantes en grupos las recortan: una pizza en 2 partes iguales (medios), otra en 3 (tercios), otra en 4 (cuartos). Juegan a "vender pedazos": ¿quién quiere 1 medio? ¿quién 1 tercio? ¿quién 2 cuartos? Comparan tamaños: ¿qué pedazo es más grande, 1/2 o 1/4? Lo verifican visualmente. (Práctica)',
     '40 min', v_cont2) RETURNING id INTO v_p;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Matemática', 'Teoría',
     'Aprendemos que la FRACCIÓN es una PARTE de un TODO. Conocemos los términos: NUMERADOR (arriba, las partes que tomamos) y DENOMINADOR (abajo, en cuántas partes está dividido el todo). Las fracciones más usadas son: 1/2 (un medio), 1/3 (un tercio), 1/4 (un cuarto). Aprendemos a leerlas y a representarlas en círculos, cuadrados y barras. Comparamos: 1/2 > 1/3 > 1/4 (mientras más partes, más pequeño cada pedazo). (Teoría)',
     '40 min', v_cont2) RETURNING id INTO v_t;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Matemática', 'Producción',
     'Cada estudiante elabora "Mi álbum de fracciones": dibuja en su cuaderno 6 figuras (3 círculos, 3 cuadrados) y las divide en medios, tercios y cuartos, pintando con colores diferentes cada parte. Bajo cada figura escribe la fracción correspondiente. Después jugamos al "Bingo de fracciones": la maestra dice "tengo 3/4 de pizza", "tengo 1/2 manzana", y los estudiantes marcan en sus tarjetas. Quien complete su tarjeta gana un aplauso del curso. (Producción)',
     '60 min', v_cont2) RETURNING id INTO v_pr;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Matemática', 'Valoración',
     'Reflexionamos: ¿Qué fracción me costó más entender? ¿Dónde veo fracciones en mi casa? (medio pan, un cuarto de queso, media hora). ¿Qué fracción uso más en la vida diaria? ¿Cómo voy a explicar a mi familia lo que aprendí? Compartimos un ejemplo de fracción de la vida real. (Valoración)',
     '20 min', v_cont2) RETURNING id INTO v_v;
  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id, recursos_sugeridos, criterios_sugeridos)
  VALUES (v_cont2, 'La pizza fraccionada',
          'Pizzas de cartulina, recortes en medios/tercios/cuartos, álbum de fracciones y Bingo de fracciones.',
          'ludica', 4, 'basicos', 'bs_0_10', 6, v_p, v_t, v_pr, v_v, v_recs, v_cris);

  -- 2.2 PRODUCTIVA: La cocina del 3°
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Matemática', 'Práctica',
     'Conversamos: ¿Ayudas a cocinar en casa? ¿Has visto cómo se mide la harina, el arroz, el azúcar? La maestra trae una receta sencilla en papelógrafo: "Marraqueta del 3°: 2 tazas de harina, 1/2 taza de agua, 1/4 cucharadita de sal, 1/3 de cucharadita de levadura". Los estudiantes en grupos imaginan que van a preparar la receta y miden con cucharas, vasos y tazas. Conversamos: ¿qué pasa si ponemos 1 cucharadita en vez de 1/4? (Práctica)',
     '40 min', v_cont2) RETURNING id INTO v_p;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Matemática', 'Teoría',
     'Aprendemos que las FRACCIONES son fundamentales en la cocina: las recetas usan medios, tercios, cuartos para medir ingredientes. Conocemos las EQUIVALENCIAS sencillas: 2/4 = 1/2, 4/4 = 1 entero, 2/2 = 1 entero. Aprendemos a SUMAR fracciones de igual denominador: 1/4 + 1/4 = 2/4 = 1/2. Repasamos el cálculo "cuánta harina necesito si quiero hacer el doble de la receta" (2 tazas × 2 = 4 tazas). (Teoría)',
     '40 min', v_cont2) RETURNING id INTO v_t;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Matemática', 'Producción',
     'Cada estudiante elige una receta de su casa o inventa una (jugo, ensalada, marraqueta, api, sopa) y elabora "Mi tarjeta de receta del 3°" con: nombre, ingredientes con fracciones, y dibujos. Después en grupos comparan recetas y resuelven 3 problemas matemáticos: "Si la receta es para 4 personas y somos 8, ¿cuánta harina necesito?" / "Si solo tengo 1/2 taza de azúcar, ¿alcanza para esta receta?". Armamos un "Recetario fraccionado del 3°". (Producción)',
     '60 min', v_cont2) RETURNING id INTO v_pr;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Matemática', 'Valoración',
     'Reflexionamos como pequeños cocineros: ¿Qué fracción uso más cuando ayudo a cocinar? ¿Por qué es importante medir bien? ¿Qué receta de la familia me trae mejores recuerdos? ¿Voy a ayudar más en casa a cocinar? Compartimos qué receta queremos hacer con nuestra familia este fin de semana. (Valoración)',
     '20 min', v_cont2) RETURNING id INTO v_v;
  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id, recursos_sugeridos, criterios_sugeridos)
  VALUES (v_cont2, 'La cocina del 3°',
          'Recetas reales con fracciones, equivalencias 2/4=1/2, ajustar receta para más comensales. Recetario colectivo.',
          'productiva', 4, 'mixto', 'bs_0_10', 6, v_p, v_t, v_pr, v_v, v_recs, v_cris);

  -- 2.3 CREATIVA: El mural de fracciones
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Matemática', 'Práctica',
     'Empezamos observando obras de arte (cuadros, mosaicos, banderas) donde haya divisiones del espacio en partes iguales. La maestra muestra ejemplos: la bandera boliviana dividida en 3 franjas iguales (cada una 1/3), un cuadro con 4 cuadrantes (cada uno 1/4), un mosaico con 2 mitades (1/2). Los estudiantes observan y conversan: ¿qué fracción ven en cada uno? ¿Pueden inventar su propia obra? (Práctica)',
     '40 min', v_cont2) RETURNING id INTO v_p;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Matemática', 'Teoría',
     'Aprendemos a REPRESENTAR FRACCIONES con diferentes figuras geométricas: en CÍRCULO (más usado), en RECTÁNGULO/CUADRADO (común en arquitectura y diseño), en BARRAS (común en gráficas). Conocemos que en la naturaleza también hay fracciones: una manzana cortada por la mitad (1/2), una rebanada de pan (1/4 del pan total), las patas de un perro (4 de 4 partes iguales = 4/4 = 1 entero). Aprendemos a colorear fracciones de forma artística. (Teoría)',
     '40 min', v_cont2) RETURNING id INTO v_t;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Matemática', 'Producción',
     'Elaboramos "El mural de fracciones del 3°" en un papelógrafo grande pegado en la pared. Cada estudiante recibe un cuadrado o círculo en blanco y debe dividirlo creativamente en medios, tercios o cuartos, pintando cada parte de un color diferente con motivos libres (figuras geométricas, animalitos, paisajes pequeños). Bajo cada obra escribe la fracción que predomina. Pegamos todas las obras en el mural y firmamos como "artistas del 3°". (Producción)',
     '60 min', v_cont2) RETURNING id INTO v_pr;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Matemática', 'Valoración',
     'Reflexionamos como artistas-matemáticos: ¿Qué fracción usé en mi obra y por qué? ¿Qué obra de mis compañeros me gustó más? ¿Cómo se mezclan el arte y la matemática? ¿Veré las fracciones diferentes en mi entorno desde ahora? Compartimos un lugar de la escuela o la casa donde habrá fracciones que antes no veíamos. (Valoración)',
     '20 min', v_cont2) RETURNING id INTO v_v;
  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id, recursos_sugeridos, criterios_sugeridos)
  VALUES (v_cont2, 'El mural de fracciones',
          'Arte y matemática: representación creativa de fracciones en figuras geométricas. Mural colaborativo del aula.',
          'creativa', 4, 'mixto', 'bs_10_30', 6, v_p, v_t, v_pr, v_v, v_recs, v_cris);

  -- ════════════════════════════════════════════════════════════════
  -- CONTENIDO 3: Medidas de longitud y tiempo
  -- ════════════════════════════════════════════════════════════════

  -- 3.1 INVESTIGATIVA: Los detectives de medidas
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Matemática', 'Práctica',
     'Nos transformamos en "Detectives de medidas" con regla y libreta. Conversamos: ¿cuánto crees que mide tu lápiz? ¿y tu mesa? ¿y el aula? Hacemos primero estimaciones con las manos extendidas. Después salimos a medir con reglas y cinta métrica todo lo que podamos: nuestro lápiz, el cuaderno, la mesa, la silla, la puerta, el ancho del aula. Anotamos las medidas y comparamos con nuestras estimaciones iniciales. (Práctica)',
     '40 min', v_cont3) RETURNING id INTO v_p;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Matemática', 'Teoría',
     'Aprendemos las unidades de LONGITUD: CENTÍMETRO (cm) para cosas pequeñas (el lápiz mide 15 cm), METRO (m) para cosas grandes (la puerta mide 2 m). Conocemos la equivalencia básica: 1 metro = 100 centímetros. Aprendemos a leer la regla (líneas pequeñas = mm, líneas grandes = cm) y a medir correctamente (poner el 0 en el inicio del objeto). Practicamos a convertir: 1 m = 100 cm, 1/2 m = 50 cm, 1/4 m = 25 cm. (Teoría)',
     '40 min', v_cont3) RETURNING id INTO v_t;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Matemática', 'Producción',
     'Elaboramos "El informe del detective de medidas": cada estudiante mide 10 objetos del aula y registra en una tabla con 3 columnas (objeto, mi estimación, medida real con la regla). Después en grupos compiten: ¿qué grupo midió con más precisión? ¿cuál hizo mejores estimaciones? Finalmente, cada grupo mide algo grande (largo del aula, alto de la pizarra) con la cinta métrica y registra los resultados. (Producción)',
     '60 min', v_cont3) RETURNING id INTO v_pr;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Matemática', 'Valoración',
     'Reflexionamos como detectives: ¿Qué estimación me sorprendió más? ¿En qué fui más exacto? ¿En qué fallé más? ¿Para qué me sirve medir en la vida diaria? ¿Qué quiero medir en mi casa esta semana? Compartimos un objeto curioso que queremos medir en casa. (Valoración)',
     '20 min', v_cont3) RETURNING id INTO v_v;
  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id, recursos_sugeridos, criterios_sugeridos)
  VALUES (v_cont3, 'Los detectives de medidas',
          'Estimación vs medición real con regla y cinta métrica. Informe del detective con tabla de comparaciones.',
          'investigativa', 4, 'mixto', 'bs_10_30', 7, v_p, v_t, v_pr, v_v, v_recs, v_cris);

  -- 3.2 LÚDICA: El reloj viviente
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Matemática', 'Práctica',
     'Salimos al patio y dibujamos con tiza un gran reloj en el suelo: un círculo grande con números del 1 al 12. Algunos estudiantes se ponen como números, 2 estudiantes son las manecillas (uno la corta = horas, otro la larga = minutos). Jugamos: la maestra dice una hora ("9 en punto", "12 y media") y las manecillas-niños se colocan correctamente. Después jugamos al "Reloj parlante": cada niño dice qué hace en su casa a esa hora. (Práctica)',
     '40 min', v_cont3) RETURNING id INTO v_p;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Matemática', 'Teoría',
     'Aprendemos las unidades de TIEMPO: SEGUNDO, MINUTO, HORA, DÍA, SEMANA, MES, AÑO. Conocemos las equivalencias: 1 minuto = 60 segundos, 1 hora = 60 minutos, 1 día = 24 horas, 1 semana = 7 días, 1 mes ≈ 30 días, 1 año = 12 meses. Aprendemos a leer el reloj de manecillas: hora en punto (10:00), media (10:30), y cuarto (10:15), tres cuartos (10:45). Conocemos también el reloj digital. (Teoría)',
     '40 min', v_cont3) RETURNING id INTO v_t;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Matemática', 'Producción',
     'Cada estudiante elabora "Mi día en el reloj": dibuja 6 relojes en su cuaderno y dibuja las manecillas marcando los momentos importantes de su día (despertarme: 6:30, llegar al colegio: 7:30, almuerzo: 12:00, hacer tareas: 16:00, cenar: 19:00, dormir: 21:00). Al lado de cada reloj escribe la actividad. Después armamos el "Calendario del 3°" en un papelógrafo grande del mes con días, semanas, fechas especiales (cumpleaños, feriados, pruebas). (Producción)',
     '60 min', v_cont3) RETURNING id INTO v_pr;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Matemática', 'Valoración',
     'Reflexionamos: ¿En qué cosas me sirve saber leer la hora? ¿Cuánto tiempo dedico a estudiar al día? ¿Cuál es mi momento favorito del día? ¿Por qué el tiempo es valioso? ¿Voy a ser más puntual desde ahora? Cada estudiante comparte su "hora más feliz del día". (Valoración)',
     '20 min', v_cont3) RETURNING id INTO v_v;
  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, requiere_salir_aula, fuera_aula_descripcion, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id, recursos_sugeridos, criterios_sugeridos)
  VALUES (v_cont3, 'El reloj viviente',
          'Reloj humano en el patio, mi día en relojes y Calendario del 3° con fechas especiales del mes.',
          'ludica', 4, 'basicos', 'bs_0_10', true, 'Patio o cancha para hacer el reloj gigante con tiza.', 7,
          v_p, v_t, v_pr, v_v, v_recs, v_cris);

  -- 3.3 INTEGRADA: El cronómetro de la escuela
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Matemática', 'Práctica',
     'Conversamos: ¿Cuánto tiempo te toma llegar a la escuela? ¿Cuánto duran las clases? ¿Cuánto el recreo? Hoy vamos a cronometrar y medir todo en la escuela. La maestra trae cronómetros (o usa celulares) y los grupos miden: ¿cuánto demora alguien en correr de un extremo a otro del patio? ¿cuántos pasos hay desde el aula a la dirección? ¿cuánto mide el perímetro del patio caminando? Anotamos todo. (Práctica)',
     '40 min', v_cont3) RETURNING id INTO v_p;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Matemática', 'Teoría',
     'Aprendemos a INTEGRAR longitud y tiempo: la velocidad es "cuánto recorro en cuánto tiempo". Practicamos problemas combinados: "Si camino 100 metros en 2 minutos, ¿cuánto camino en 4 minutos?". Conocemos también que la jornada escolar dura aprox. 4 horas = 240 minutos. Calculamos: si cada clase es de 40 minutos, ¿cuántas clases hay? Hacemos también cuentas de planificación: "Tengo 30 minutos para hacer tareas, ¿cuántas tareas puedo hacer si cada una dura 10 min?". (Teoría)',
     '40 min', v_cont3) RETURNING id INTO v_t;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Matemática', 'Producción',
     'Elaboramos "El gran informe de medidas del 3°" en grupos. Cada grupo recibe una tarea: 1) Medir el perímetro del patio. 2) Cronometrar cuánto tarda un compañero en correrlo. 3) Medir el largo del aula. 4) Calcular cuántos pasos hay del aula al baño y cuánto tarda ir. Cada grupo presenta sus resultados en un papelógrafo con tabla y dibujo. Cerramos comparando los datos de todos. (Producción)',
     '60 min', v_cont3) RETURNING id INTO v_pr;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Matemática', 'Valoración',
     'Reflexionamos: ¿Qué medida fue la más sorprendente? ¿Tardo más o menos de lo que pensaba en llegar a un lugar? ¿Cómo me organizo mejor con el tiempo? ¿Qué quiero medir/cronometrar en casa? Compartimos un compromiso de mejor uso del tiempo. (Valoración)',
     '20 min', v_cont3) RETURNING id INTO v_v;
  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, requiere_salir_aula, fuera_aula_descripcion, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id, recursos_sugeridos, criterios_sugeridos)
  VALUES (v_cont3, 'El cronómetro de la escuela',
          'Cronometrar y medir en patio/aula/pasillos. Combinación tiempo + longitud, planificación de jornada.',
          'integrada', 4, 'mixto', 'bs_10_30', true, 'Patio, pasillos, aula y dirección de la unidad educativa para mediciones reales.', 7,
          v_p, v_t, v_pr, v_v, v_recs, v_cris);

END;
$seed$;

SELECT 'secuencias' AS tabla, count(*) AS n
  FROM public.cat_secuencias_didacticas s
  JOIN public.cat_contenidos c ON c.id = s.contenido_id
 WHERE c.area = 'Matemática' AND c.nivel = 'Primaria' AND c.grado = '3°' AND c.trimestre = 2;
