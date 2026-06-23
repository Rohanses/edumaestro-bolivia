-- ════════════════════════════════════════════════════════════════════
-- CATÁLOGO: Matemática · Primaria · 3° · Trimestre 1
-- 3 contenidos × 3 secuencias = 9 secuencias didácticas + 36 momentos
-- ════════════════════════════════════════════════════════════════════

DO $seed$
DECLARE
  v_obj1 uuid; v_obj2 uuid;
  v_cri_ser uuid; v_cri_sab uuid; v_cri_hac uuid;
  v_rec_minedu1 uuid; v_rec_minedu2 uuid; v_rec_mat uuid; v_rec_abaco uuid; v_rec_billete uuid;
  v_cont1 uuid; v_cont2 uuid; v_cont3 uuid;
  v_p uuid; v_t uuid; v_pr uuid; v_v uuid;
  v_recs uuid[];
  v_cris uuid[];
BEGIN
  -- ── OBJETIVOS ────────────────────────────────────────────────────
  INSERT INTO public.cat_objetivos_aprendizaje (nivel, area, grado, trimestre, num_pdc, texto, variante, ejes) VALUES
    ('Primaria', 'Matemática', '3°', 1, 1,
     'Comprende la lectura, escritura y comparación de números naturales hasta cuatro cifras, aplicando el sistema de numeración decimal en situaciones cotidianas de la comunidad, para fortalecer el pensamiento lógico-matemático y la resolución de problemas en el aula.',
     1, ARRAY['Educación productiva territorial']) RETURNING id INTO v_obj1;
  INSERT INTO public.cat_objetivos_aprendizaje (nivel, area, grado, trimestre, num_pdc, texto, variante, ejes) VALUES
    ('Primaria', 'Matemática', '3°', 1, 1,
     'Resuelve adiciones, sustracciones y multiplicaciones con números naturales hasta cuatro cifras, aplicando procedimientos ordenados en situaciones de compra-venta y producción de la familia y la comunidad, con el propósito de desarrollar el cálculo y la autonomía matemática.',
     2, ARRAY['Educación productiva territorial', 'Educación intracultural e intercultural']) RETURNING id INTO v_obj2;

  -- ── CRITERIOS ────────────────────────────────────────────────────
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria', 'Matemática', 'SER',
     'Demuestra responsabilidad y compromiso al trabajar en grupos comunitarios durante las actividades matemáticas, respetando los aportes y ritmos de aprendizaje de sus compañeros.',
     'actitudinal') RETURNING id INTO v_cri_ser;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria', 'Matemática', 'SABER',
     'Identifica el valor posicional de cada cifra en números naturales hasta cuatro cifras, comprende los procedimientos de adición, sustracción y multiplicación, y los aplica correctamente.',
     'conceptual') RETURNING id INTO v_cri_sab;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria', 'Matemática', 'HACER',
     'Resuelve operaciones de adición, sustracción y multiplicación con números naturales hasta cuatro cifras, con y sin reagrupación, aplicando procedimientos ordenados en situaciones problemáticas del contexto familiar y comunitario.',
     'procedimental') RETURNING id INTO v_cri_hac;

  -- ── RECURSOS ─────────────────────────────────────────────────────
  INSERT INTO public.cat_recursos_didacticos (area, nivel, tipo, titulo, descripcion, autor, anio) VALUES
    ('Matemática', 'Primaria', 'texto',
     'Texto de aprendizaje de Matemática - 3° Primaria',
     'Texto oficial del Ministerio de Educación con contenidos alineados al currículo SEP.',
     'Ministerio de Educación', 2025) RETURNING id INTO v_rec_minedu1;
  INSERT INTO public.cat_recursos_didacticos (area, nivel, tipo, titulo, descripcion, autor, anio) VALUES
    ('Matemática', 'Primaria', 'texto',
     'Prontuario de mis aprendizajes - 3° Primaria',
     'Cuadernillo de actividades complementarias con ejercicios prácticos.',
     'Ministerio de Educación', 2024) RETURNING id INTO v_rec_minedu2;
  INSERT INTO public.cat_recursos_didacticos (area, nivel, tipo, titulo, descripcion) VALUES
    ('Matemática', 'Primaria', 'recurso_natural',
     'Material concreto del entorno',
     'Semillas (maíz, frejol, habas), piedritas, tapas plásticas, vasos descartables, billetes y monedas didácticas, fideos secos. Usados como base 10 para representar valor posicional.') RETURNING id INTO v_rec_mat;
  INSERT INTO public.cat_recursos_didacticos (area, nivel, tipo, titulo, descripcion) VALUES
    ('Matemática', 'Primaria', 'material',
     'Ábaco escolar o ábaco casero',
     'Ábaco de madera tradicional o ábaco casero con palillos y bolitas de colores agrupadas en columnas (UM, C, D, U). Útil para representar valor posicional y operaciones.') RETURNING id INTO v_rec_abaco;
  INSERT INTO public.cat_recursos_didacticos (area, nivel, tipo, titulo, descripcion) VALUES
    ('Matemática', 'Primaria', 'material',
     'Billetes y monedas didácticas',
     'Réplicas de los billetes (10, 20, 50, 100, 200) y monedas (1, 2, 5 Bs) del Estado Plurinacional de Bolivia para simulaciones de mercado y operaciones aritméticas.') RETURNING id INTO v_rec_billete;

  v_recs := ARRAY[v_rec_minedu1, v_rec_minedu2, v_rec_mat, v_rec_abaco, v_rec_billete];
  v_cris := ARRAY[v_cri_ser, v_cri_sab, v_cri_hac];

  -- ── CONTENIDOS ───────────────────────────────────────────────────
  INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador) VALUES
    ('Primaria', 'Matemática', '3°', 1,
     'Números naturales hasta cuatro cifras',
     'Lectura y escritura de números naturales. Valor posicional en la unidad, decena, centena y unidad de mil. Comparación y orden de números: mayor que, menor que, igual a. Composición y descomposición numérica.',
     1, 4, 'Educación productiva territorial') RETURNING id INTO v_cont1;
  INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador) VALUES
    ('Primaria', 'Matemática', '3°', 1,
     'Adición y sustracción con números de hasta cuatro cifras',
     'Adición sin y con reagrupación. Sustracción sin y con desagrupación. Resolución de problemas con una y dos operaciones del contexto familiar y comunitario. Estimación y verificación de resultados.',
     2, 4, 'Educación productiva territorial') RETURNING id INTO v_cont2;
  INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador) VALUES
    ('Primaria', 'Matemática', '3°', 1,
     'Multiplicación como adición reiterada',
     'Concepto de multiplicación como suma repetida. Tablas de multiplicar del 2 al 5. Resolución de problemas multiplicativos sencillos del contexto. Doble, triple y cuádruple de cantidades.',
     3, 4, 'Educación productiva') RETURNING id INTO v_cont3;

  -- ════════════════════════════════════════════════════════════════
  -- CONTENIDO 1: Números naturales hasta cuatro cifras
  -- ════════════════════════════════════════════════════════════════

  -- 1.1 LÚDICA: La tienda del aula
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Matemática', 'Práctica',
     'Recuperamos saberes previos preguntando a los estudiantes: ¿Cuántos años tiene tu hermana o hermano mayor? ¿Cuántos panes compra tu familia en un día? ¿Cuántos estudiantes hay en la unidad educativa? Observamos billetes y monedas reales (o réplicas) y los agrupamos en unidades, decenas, centenas y miles. Organizados en grupos, ordenamos tarjetas con números de cuatro cifras de menor a mayor en una recta numérica en el piso del aula. (Práctica)',
     '40 min', v_cont1) RETURNING id INTO v_p;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Matemática', 'Teoría',
     'Construimos colectivamente, en la pizarra, una tabla de valor posicional: UM | C | D | U. Explicamos que cada posición vale diez veces más que la siguiente a su derecha. Conceptualizamos las palabras unidad de mil, centena, decena y unidad con ejemplos del entorno: la cantidad de habitantes del distrito (millares), los días del año (centenas), las semanas del mes (decenas), los miembros de una familia (unidades). Diferenciamos los signos mayor, menor e igual con ejemplos contextualizados. (Teoría)',
     '40 min', v_cont1) RETURNING id INTO v_t;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Matemática', 'Producción',
     'Elaboramos en grupos un "ábaco de papel" con vasos descartables y semillas (o piedritas, fideos secos, tapas de gaseosa) representando unidades, decenas, centenas y unidades de mil. Resolvemos en el cuaderno tres situaciones problemáticas: el costo de los útiles escolares de un grupo, la cantidad de litros de leche que produce la comunidad en una semana, y la suma de habitantes de dos comunidades vecinas. Compartimos nuestros procedimientos y resultados con la clase. (Producción)',
     '80 min', v_cont1) RETURNING id INTO v_pr;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Matemática', 'Valoración',
     'Reflexionamos en círculo sobre el trabajo realizado y respondemos en nuestro cuaderno: ¿Qué aprendí sobre los números hasta cuatro cifras? ¿Cómo lo aprendí: trabajando solo, con mis compañeros o con material concreto? ¿En qué situaciones de mi vida diaria me servirá saber comparar y operar con números grandes? ¿Qué dificultades tuve al resolver los problemas? ¿Cómo puedo superar esas dificultades en la próxima clase? (Valoración)',
     '30 min', v_cont1) RETURNING id INTO v_v;
  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id, recursos_sugeridos, criterios_sugeridos)
  VALUES (v_cont1, 'La tienda del aula',
          'Ábaco de papel con semillas y resolución de problemas reales del entorno. Material básico y accesible.',
          'ludica', 4, 'naturales', 'bs_0_10', 2, v_p, v_t, v_pr, v_v, v_recs, v_cris);

  -- 1.2 PRODUCTIVA: El censo de mi curso
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Matemática', 'Práctica',
     'Recorremos el aula y la escuela contando: cuántos estudiantes hay en cada curso, cuántas mesas, cuántas sillas, cuántos libros en la biblioteca. Anotamos los datos en una "ficha del censo" con dos columnas. Después, en parejas, comparamos qué cantidades son mayores y cuáles menores usando los signos >, < o =. Conversamos sobre la importancia de contar bien para tomar decisiones en la comunidad. (Práctica)',
     '40 min', v_cont1) RETURNING id INTO v_p;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Matemática', 'Teoría',
     'Estudiamos el sistema de numeración decimal: descubrimos que con solo 10 cifras (0 al 9) podemos escribir cualquier número. Aprendemos a leer y escribir números de cuatro cifras: tres mil quinientos doce = 3.512. Practicamos descomponer un número en sus partes: 3.512 = 3.000 + 500 + 10 + 2. Conocemos la regla del valor posicional: cada cifra vale según la columna donde está. (Teoría)',
     '40 min', v_cont1) RETURNING id INTO v_t;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Matemática', 'Producción',
     'Elaboramos en grupos un "cartel del censo escolar" con los datos reales recolectados, escribiendo los números con cifras y con letras. Diseñamos también una "lotería de números" con tarjetas grandes que tengan números de cuatro cifras y la representación con bloques de base 10 dibujados. Cada grupo presenta su cartel y juega la lotería con el resto del aula. (Producción)',
     '80 min', v_cont1) RETURNING id INTO v_pr;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Matemática', 'Valoración',
     'Reflexionamos sobre el censo y nuestras producciones: ¿Por qué es importante contar bien en nuestra comunidad? ¿Qué nuevo descubrí sobre los números grandes? ¿Cómo me sentí siendo parte del censo del aula? ¿En qué trabajo de mi familia se usan números de cuatro cifras? ¿Qué quiero mejorar la próxima semana? (Valoración)',
     '30 min', v_cont1) RETURNING id INTO v_v;
  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, requiere_salir_aula, fuera_aula_descripcion, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id, recursos_sugeridos, criterios_sugeridos)
  VALUES (v_cont1, 'El censo de mi curso',
          'Recorrido por la unidad educativa contando cantidades reales y elaborando carteles y loterías para practicar valor posicional.',
          'productiva', 4, 'basicos', 'bs_0_10', true, 'Recorrido por las aulas, biblioteca y patio de la unidad educativa para contar elementos reales.', 2,
          v_p, v_t, v_pr, v_v, v_recs, v_cris);

  -- 1.3 INVESTIGATIVA: Detectives de números grandes
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Matemática', 'Práctica',
     'Nos convertimos en "Detectives de números grandes" con lupas de papel y libretas. Buscamos en periódicos, revistas, etiquetas de productos del aula y carteles de la unidad educativa números de cuatro cifras: precios, fechas, distancias, kilometrajes. Recortamos o copiamos los números encontrados en nuestra libreta de detective y conversamos sobre qué representa cada número. (Práctica)',
     '40 min', v_cont1) RETURNING id INTO v_p;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Matemática', 'Teoría',
     'Aprendemos las características de los números de cuatro cifras: tienen un dígito en la unidad de mil. Conocemos el "predecesor" y el "sucesor" de un número: el predecesor es el número anterior (3.511) y el sucesor es el número siguiente (3.513). Investigamos juntos: ¿Cuál es el número más pequeño de cuatro cifras? (1.000) ¿Cuál es el más grande? (9.999). Aprendemos a leer los números de derecha a izquierda y de izquierda a derecha. (Teoría)',
     '40 min', v_cont1) RETURNING id INTO v_t;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Matemática', 'Producción',
     'Elaboramos un "libro de los números grandes" donde cada equipo investiga 5 contextos donde aparezcan números de cuatro cifras (el km de una ruta entre ciudades, el costo aproximado de una bicicleta, la altura de una montaña, la cantidad de habitantes de un pueblo, la cantidad de semillas en un saco). Para cada uno, dibujamos el contexto y escribimos el número con cifras y con letras. Encuadernamos el libro y lo dejamos en la biblioteca del aula. (Producción)',
     '80 min', v_cont1) RETURNING id INTO v_pr;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Matemática', 'Valoración',
     'Reflexionamos como detectives: ¿Qué descubrimos sobre los números grandes en nuestra vida diaria? ¿Cuál fue el número más interesante que encontré? ¿Qué pregunta nueva tengo sobre los números? ¿Cómo me sentí buscando números como un detective? ¿Qué quiero seguir investigando? (Valoración)',
     '30 min', v_cont1) RETURNING id INTO v_v;
  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id, recursos_sugeridos, criterios_sugeridos)
  VALUES (v_cont1, 'Detectives de números grandes',
          'Investigación de números reales en periódicos, etiquetas y carteles. Elaboración de un libro colectivo del aula.',
          'investigativa', 4, 'basicos', 'bs_0_10', 2, v_p, v_t, v_pr, v_v, v_recs, v_cris);

  -- ════════════════════════════════════════════════════════════════
  -- CONTENIDO 2: Adición y sustracción con cuatro cifras
  -- ════════════════════════════════════════════════════════════════

  -- 2.1 LÚDICA: La feria del aula
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Matemática', 'Práctica',
     'Recuperamos saberes de la semana anterior preguntando: ¿Qué números aprendimos? ¿Cómo se leen? Después transformamos el aula en una "feria boliviana": cada grupo monta un puesto con productos hechos en papel (frutas, panes, verduras, juguetes) y pone precios entre 100 y 999 Bs. Recibimos billetes y monedas didácticas y compramos productos en otros puestos, calculando vuelto en monedas. Anotamos cada transacción en nuestra "libreta del comerciante". (Práctica)',
     '40 min', v_cont2) RETURNING id INTO v_p;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Matemática', 'Teoría',
     'Aprendemos el algoritmo de la suma con reagrupación: cuando la suma de una columna supera 9, llevamos una unidad a la columna siguiente. Practicamos con ejemplos: 2.345 + 1.876. Aprendemos también la resta con desagrupación: cuando no podemos quitar, pedimos prestado a la siguiente columna. Practicamos con ejemplos: 5.000 - 2.347. Conocemos las propiedades de la suma: conmutativa (3+4 = 4+3) y asociativa. (Teoría)',
     '40 min', v_cont2) RETURNING id INTO v_t;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Matemática', 'Producción',
     'Volvemos a la feria del aula y ahora vendemos en cantidades más grandes: calcular el ingreso total de un puesto, el cambio para un cliente que paga con un billete grande, comparar cuál puesto vendió más. Elaboramos un "registro del comerciante" en el cuaderno con la fecha, los productos vendidos, el precio y el total. Al final de la feria, cada grupo presenta su balance y verificamos juntos las cuentas. (Producción)',
     '80 min', v_cont2) RETURNING id INTO v_pr;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Matemática', 'Valoración',
     'Reflexionamos en círculo: ¿Qué fue lo más útil que aprendí en la feria? ¿En qué momentos de mi vida diaria voy a usar las sumas y restas con cuatro cifras? ¿Qué error cometí y cómo lo corregí? ¿Me siento más seguro calculando ahora? ¿Qué quiero practicar más en casa? (Valoración)',
     '30 min', v_cont2) RETURNING id INTO v_v;
  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id, recursos_sugeridos, criterios_sugeridos)
  VALUES (v_cont2, 'La feria del aula',
          'Simulación de feria boliviana con billetes y monedas didácticas. Sumas, restas y cálculo de vuelto en situaciones reales.',
          'ludica', 4, 'mixto', 'bs_10_30', 2, v_p, v_t, v_pr, v_v, v_recs, v_cris);

  -- 2.2 CULTURAL: La chacra y el mercado del pueblo
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Matemática', 'Práctica',
     'Conversamos en círculo sobre el trabajo de nuestras familias: ¿Quién en tu casa vende algo? ¿Qué venden? ¿Cómo cuentan el dinero al final del día? Recordamos cómo nuestros abuelos y abuelas hacían cuentas antes sin calculadora, usando piedritas, semillas o un ábaco. Escuchamos un breve relato del maestro sobre cómo la gente de las comunidades resuelve problemas matemáticos en el día a día (peso de la cosecha, kilos de carne, precio de la madera). (Práctica)',
     '40 min', v_cont2) RETURNING id INTO v_p;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Matemática', 'Teoría',
     'Aprendemos el algoritmo de la suma y resta con cuatro cifras conectándolo con la sabiduría de la comunidad: descomponemos los números en grupos de mil, cien, diez y uno como nuestros abuelos contaban con piedritas. Practicamos en el cuaderno: si un agricultor vendió 3.250 Bs en el mercado del lunes y 2.480 Bs el martes, ¿cuánto vendió en total? Y si gastó 1.350 Bs en semillas, ¿cuánto le quedó? Conocemos también las palabras "suma", "diferencia", "resultado" en castellano. (Teoría)',
     '40 min', v_cont2) RETURNING id INTO v_t;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Matemática', 'Producción',
     'Elaboramos en grupos pequeños un "Libro de cuentas de mi familia" donde cada estudiante inventa una historia matemática inspirada en el trabajo de su familia: un papá panadero que vende panes, una mamá que teje aguayos y los lleva al mercado, un abuelo que cría ovejas. Cada historia tiene 3 problemas: uno de suma, uno de resta y uno mixto. Compartimos las historias y resolvemos las de los compañeros. (Producción)',
     '80 min', v_cont2) RETURNING id INTO v_pr;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Matemática', 'Valoración',
     'Reflexionamos sobre lo aprendido: ¿Qué descubrí sobre cómo mi familia y mi comunidad usan las matemáticas? ¿Cómo me ayudan las sumas y restas en mi vida? ¿Qué historia matemática me gustó más y por qué? ¿Cómo puedo ayudar a mi mamá o papá con las cuentas de la casa? Cantamos juntos una pequeña rima inventada sobre los números. (Valoración)',
     '30 min', v_cont2) RETURNING id INTO v_v;
  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id, recursos_sugeridos, criterios_sugeridos)
  VALUES (v_cont2, 'La chacra y el mercado del pueblo',
          'Sumas y restas con historias inspiradas en el trabajo de las familias bolivianas. Conexión con saberes comunitarios.',
          'cultural', 4, 'basicos', 'bs_0_10', 3, v_p, v_t, v_pr, v_v, v_recs, v_cris);

  -- 2.3 INTEGRADA: El gran torneo de problemas
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Matemática', 'Práctica',
     'Organizamos un "Gran torneo de problemas" en el aula. Formamos equipos de 4 estudiantes. Cada equipo recibe una hoja con 6 problemas reales con números de cuatro cifras: distancias entre ciudades, cantidades de semillas, ingresos de la semana, ahorros de la familia. Resolvemos los problemas en equipo aplicando estrategias diferentes (con ábaco de papel, con dibujos, con el algoritmo escrito). Cada equipo elige su "matemático del día" para presentar. (Práctica)',
     '40 min', v_cont2) RETURNING id INTO v_p;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Matemática', 'Teoría',
     'Aprendemos a identificar qué operación usar leyendo bien el problema: palabras como "en total", "juntos", "más", "agregar" indican suma. Palabras como "quedó", "diferencia", "menos", "perdió", "regaló" indican resta. Hacemos un cartel grande con estas pistas. Conocemos también la importancia de la estimación: antes de calcular exacto, podemos aproximar para saber si el resultado tiene sentido. (Teoría)',
     '40 min', v_cont2) RETURNING id INTO v_t;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Matemática', 'Producción',
     'Cada equipo inventa 3 problemas nuevos para retar a otros equipos: uno fácil, uno mediano y uno difícil. Los problemas deben tener una historia que tenga sentido en nuestra comunidad. Intercambiamos los problemas entre equipos y los resolvemos. Al final, premiamos al equipo ganador con un aplauso del aula y todos colocamos los problemas en un "Mural de problemas matemáticos" del aula. (Producción)',
     '80 min', v_cont2) RETURNING id INTO v_pr;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Matemática', 'Valoración',
     'Reflexionamos como matemáticos: ¿Qué problemas me costaron más? ¿Qué estrategia funcionó mejor: el ábaco, los dibujos o el cálculo escrito? ¿Cómo trabajamos en equipo? ¿Qué le diría a un amigo que tiene miedo a las matemáticas? ¿Qué quiero aprender mejor? (Valoración)',
     '30 min', v_cont2) RETURNING id INTO v_v;
  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id, recursos_sugeridos, criterios_sugeridos)
  VALUES (v_cont2, 'El gran torneo de problemas',
          'Trabajo en equipo resolviendo e inventando problemas. Combina práctica, estrategias y comunidad.',
          'integrada', 4, 'basicos', 'bs_0_10', 3, v_p, v_t, v_pr, v_v, v_recs, v_cris);

  -- ════════════════════════════════════════════════════════════════
  -- CONTENIDO 3: Multiplicación como adición reiterada
  -- ════════════════════════════════════════════════════════════════

  -- 3.1 LÚDICA: Los grupos del corral
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Matemática', 'Práctica',
     'Recuperamos saberes con un juego: nos paramos en grupos de 2, después de 3, después de 5 y contamos cuántos somos en total. Después jugamos a "el corral del campesino": dibujamos en el patio o el aula corrales con tiza y ponemos en cada corral la misma cantidad de tarjetas-animalitos. ¿Cuántos animalitos hay en total? Sumamos repetidamente: 5+5+5+5 = 20. Descubrimos que podemos decir "4 veces 5" o "4 x 5". (Práctica)',
     '40 min', v_cont3) RETURNING id INTO v_p;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Matemática', 'Teoría',
     'Aprendemos qué es la multiplicación: es una forma rápida de sumar varias veces el mismo número. 3 x 4 significa "3 veces 4" o "4 + 4 + 4". Conocemos las palabras: factor (los números que multiplicamos) y producto (el resultado). Construimos juntos en una cartulina las tablas del 2, del 3, del 4 y del 5 usando dibujos de grupos. Aprendemos también el signo x y descubrimos que 3x4 da el mismo resultado que 4x3 (propiedad conmutativa). (Teoría)',
     '40 min', v_cont3) RETURNING id INTO v_t;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Matemática', 'Producción',
     'Elaboramos en parejas un "abanico de multiplicaciones" con cartulina recortada en forma de pájaro o flor: cada hoja tiene una multiplicación de las tablas del 2 al 5 con su resultado y un dibujo que la representa (ej: 3x4 = 12 con 3 grupos de 4 mariposas). Practicamos también con un "dominó multiplicador" donde cada ficha tiene una multiplicación de un lado y un resultado del otro. Jugamos al dominó en grupos. (Producción)',
     '80 min', v_cont3) RETURNING id INTO v_pr;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Matemática', 'Valoración',
     'Reflexionamos: ¿Qué descubrí sobre la multiplicación? ¿En qué situaciones del corral o de mi casa uso la multiplicación sin darme cuenta? ¿Qué tabla me cuesta más recordar? ¿Cómo me sentí jugando el dominó? ¿Qué quiero aprender la próxima semana? Cantamos juntos la canción de las tablas que sepamos. (Valoración)',
     '30 min', v_cont3) RETURNING id INTO v_v;
  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id, recursos_sugeridos, criterios_sugeridos)
  VALUES (v_cont3, 'Los grupos del corral',
          'Juegos del corral, abanico de multiplicaciones y dominó multiplicador. Aprendizaje activo de las tablas del 2 al 5.',
          'ludica', 4, 'basicos', 'bs_0_10', 4, v_p, v_t, v_pr, v_v, v_recs, v_cris);

  -- 3.2 PRODUCTIVA: El taller de costura del aula
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Matemática', 'Práctica',
     'Conversamos sobre talleres y producción en nuestra comunidad: ¿Quién hace ropa en tu familia? ¿Cuántos botones tiene una camisa? ¿Cuántas tazas hay en una caja? Después armamos en el aula un "taller de costura": cada estudiante recibe cartulinas con dibujos de camisas y debe pegar 4 botones a cada una. Si hace 5 camisas, ¿cuántos botones usa? Lo descubrimos sumando y multiplicando. (Práctica)',
     '40 min', v_cont3) RETURNING id INTO v_p;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Matemática', 'Teoría',
     'Aprendemos que la multiplicación es la operación perfecta para los talleres y la producción: nos permite calcular rápido cuánto necesitamos producir y cuánto material usar. Estudiamos el doble (multiplicar por 2), el triple (multiplicar por 3) y el cuádruple (multiplicar por 4) de cantidades. Aplicamos en problemas reales: si una panadera hace 250 panes por día, ¿cuántos hace en 3 días? El triple de 250 es 750. (Teoría)',
     '40 min', v_cont3) RETURNING id INTO v_t;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Matemática', 'Producción',
     'Cada grupo elabora un "taller productivo" en miniatura: el taller de zapatos (cada zapatero hace 6 zapatos al día, calculamos cuántos en una semana), el taller de pan (cada hornero hace 200 panes por hora, calculamos para 4 horas), el taller de tejido (cada tejedora hace 3 chalinas en una semana, ¿cuántas en un mes?). Cada grupo presenta su taller con dibujos y operaciones. Hacemos también un "Cuadro de la producción semanal" en cartulina grande. (Producción)',
     '80 min', v_cont3) RETURNING id INTO v_pr;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Matemática', 'Valoración',
     'Reflexionamos como pequeños empresarios: ¿Qué descubrí sobre la producción y la multiplicación? ¿Por qué es útil saber multiplicar rápido en un taller? ¿Qué trabajo de mi comunidad usa la multiplicación todos los días? ¿Cómo me sentí trabajando en mi taller? ¿Qué tipo de trabajo me gustaría hacer cuando sea grande? (Valoración)',
     '30 min', v_cont3) RETURNING id INTO v_v;
  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id, recursos_sugeridos, criterios_sugeridos)
  VALUES (v_cont3, 'El taller de costura del aula',
          'Simulación de talleres productivos para calcular doble, triple y cuádruple. Vincula matemática con trabajo comunitario.',
          'productiva', 4, 'mixto', 'bs_0_10', 4, v_p, v_t, v_pr, v_v, v_recs, v_cris);

  -- 3.3 CREATIVA: El gran mural de las tablas
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Matemática', 'Práctica',
     'Comenzamos con una "rueda matemática": nos paramos en círculo, lanzamos un dado (o dos dados) y todos los del círculo multiplicamos los números que salen. El primero que dice el resultado correcto gana un punto. Después convertimos el aula en un "estudio de arte" cubriendo las mesas con periódicos y preparando témperas, marcadores y crayolas. (Práctica)',
     '40 min', v_cont3) RETURNING id INTO v_p;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Matemática', 'Teoría',
     'Estudiamos las tablas del 2, 3, 4 y 5 con un enfoque artístico: cada tabla tiene su propio "ritmo" y patrón. La tabla del 2 son números pares (2, 4, 6, 8, 10). La tabla del 5 termina siempre en 0 o 5. Descubrimos los patrones jugando con los números. Aprendemos también una canción o rima para cada tabla para memorizarlas con alegría. (Teoría)',
     '40 min', v_cont3) RETURNING id INTO v_t;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Matemática', 'Producción',
     'Elaboramos en grupos un "Gran mural de las tablas" en papel craft grande pegado en la pared del aula. Cada grupo se encarga de una tabla (2, 3, 4 o 5) y la representa creativamente: con dibujos de animales, frutas, motivos andinos, flores, instrumentos musicales. La tabla del 4 puede tener 4 manos por número, la del 5 estrellas de 5 puntas, la del 3 triángulos. Al final, todos los murales juntos forman una galería matemática del aula. (Producción)',
     '80 min', v_cont3) RETURNING id INTO v_pr;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria', 'Matemática', 'Valoración',
     'Reflexionamos frente al mural: ¿Qué tabla me gustó más representar y por qué? ¿Qué patrón descubrí en mi tabla? ¿Cómo me sentí mezclando arte y matemáticas? ¿Qué tabla recuerdo mejor ahora gracias al mural? ¿Qué consejo le daría a un compañero que tiene miedo a las multiplicaciones? Cantamos juntos una rima de tabla que hayamos aprendido. (Valoración)',
     '30 min', v_cont3) RETURNING id INTO v_v;
  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id, recursos_sugeridos, criterios_sugeridos)
  VALUES (v_cont3, 'El gran mural de las tablas',
          'Combina arte y matemática: cada grupo representa una tabla creativamente. Identificación de patrones y canciones para memorizar.',
          'creativa', 4, 'mixto', 'bs_10_30', 4, v_p, v_t, v_pr, v_v, v_recs, v_cris);

END;
$seed$;

-- Verificación
SELECT enfoque, count(*) AS n
  FROM public.cat_secuencias_didacticas s
  JOIN public.cat_contenidos c ON c.id = s.contenido_id
 WHERE c.area = 'Matemática' AND c.nivel = 'Primaria' AND c.grado = '3°' AND c.trimestre = 1
 GROUP BY enfoque
 ORDER BY enfoque;
