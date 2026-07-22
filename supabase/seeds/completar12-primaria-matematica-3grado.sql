-- ════════════════════════════════════════════════════════════════════
-- AMPLIACIÓN — Primaria · Matemática · 3° · T1/T2/T3 (+21 temas oficiales)
-- ════════════════════════════════════════════════════════════════════
-- FUENTE OFICIAL: Texto de Aprendizaje 3er año de escolaridad, Educación Primaria Comunitaria Vocacional (Ministerio de Educación, 2025).
-- Patrón idempotente: cada bloque crea el contenido solo si no existe y su
-- secuencia solo si el contenido no tiene una. Re-ejecutar es seguro.
-- ⚠️ semana_sugerida = posición 1-4 dentro del PDC (CHECK), NO semana del trimestre.
-- ════════════════════════════════════════════════════════════════════

-- ──────────────────────────────────────────────────────────
-- T1 · Números naturales de cinco dígitos
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Primaria' AND area='Matemática' AND grado='3°' AND trimestre=1
      AND titulo='Números naturales de cinco dígitos';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Primaria','Matemática','3°',1,
      'Números naturales de cinco dígitos',
      'Lectura, escritura y descomposición de números de cinco dígitos hasta la decena de millar, con apoyo del tablero posicional.',
      1, 5, 'Educación para la producción', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Matemática','Práctica','Formamos números de cinco dígitos con tarjetas posicionales y los leemos en voz alta, comprobando el valor de cada cifra. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Matemática','Teoría','Explicamos el VALOR POSICIONAL hasta la decena de millar: cada posición vale diez veces la anterior, por eso en 24.375 el dos vale veinte mil. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Matemática','Producción','Escribimos y descomponemos en el cuaderno quince números de cinco dígitos dictados, indicando el valor de cada cifra. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Matemática','Valoración','¿Qué aprendí de estos números? ¿Cómo los descompuse? ¿Para qué sirven? ¿Cuál me costó leer? Vemos que el sistema decimal se extiende igual. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Matemática','SER','Trabaja con orden y verifica sus resultados antes de darlos por buenos.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Matemática','SABER','Comprende el valor posicional en números de hasta cinco dígitos.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Matemática','HACER','Lee, escribe y descompone números naturales de cinco dígitos.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Hasta la decena de millar',
      'Lectura, escritura y valor posicional hasta 5 dígitos.',
      'investigativa',5,'naturales','bs_0_10',2,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T1 · Comparación y orden de números de cinco dígitos
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Primaria' AND area='Matemática' AND grado='3°' AND trimestre=1
      AND titulo='Comparación y orden de números de cinco dígitos';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Primaria','Matemática','3°',1,
      'Comparación y orden de números de cinco dígitos',
      'Comparación de números de cinco dígitos por su valor posicional y ordenamiento de series de mayor a menor y viceversa.',
      2, 5, 'Educación para la producción', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Matemática','Práctica','Jugamos por equipos formando el número más grande posible con cinco cifras sorteadas y comparamos los resultados justificando quién ganó. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Matemática','Teoría','Explicamos la COMPARACIÓN: se observa primero la cifra de mayor valor posicional y, si son iguales, se avanza hacia la derecha hasta hallar la diferencia. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Matemática','Producción','Ordenamos en el cuaderno tres series de seis números de cinco dígitos y escribimos entre ellos el signo correspondiente. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Matemática','Valoración','¿Qué aprendí al comparar? ¿Cómo decidí cuál era mayor? ¿Para qué sirve ordenar? ¿Qué me confundió? El valor posicional guía la comparación. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Matemática','SER','Acepta con deportividad los resultados y explica su razonamiento.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Matemática','SABER','Comprende el criterio de comparación por valor posicional.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Matemática','HACER','Compara y ordena números de cinco dígitos usando los signos correctos.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Cuál es mayor',
      'Comparación y ordenamiento de números grandes.',
      'ludica',5,'basicos','bs_0_10',2,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T1 · Secuencias numéricas ascendentes y descendentes
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Primaria' AND area='Matemática' AND grado='3°' AND trimestre=1
      AND titulo='Secuencias numéricas ascendentes y descendentes';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Primaria','Matemática','3°',1,
      'Secuencias numéricas ascendentes y descendentes',
      'Identificación de la regla de formación de secuencias numéricas y continuación de series ascendentes y descendentes.',
      3, 5, 'Educación para la producción', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Matemática','Práctica','Analizamos series numéricas del texto y descubrimos entre todos qué operación las genera antes de continuarlas. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Matemática','Teoría','Explicamos la REGLA DE FORMACIÓN como la operación que se repite para pasar de un término al siguiente: sumar, restar o multiplicar una cantidad fija. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Matemática','Producción','Completamos ocho secuencias en el cuaderno indicando su regla y creamos dos propias para que las resuelva un compañero. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Matemática','Valoración','¿Qué aprendí de las secuencias? ¿Cómo hallé la regla? ¿Para qué sirve anticipar? ¿Cuál me costó? Descubrimos el orden oculto de los números. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Matemática','SER','Persevera ante los desafíos numéricos sin desanimarse.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Matemática','SABER','Comprende la regla de formación de una secuencia numérica.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Matemática','HACER','Continúa y crea secuencias ascendentes y descendentes con su regla.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Descubro la regla',
      'Secuencias numéricas y su regla de formación.',
      'investigativa',5,'basicos','bs_0_10',3,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T1 · Problemas de adición y sustracción con números grandes
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Primaria' AND area='Matemática' AND grado='3°' AND trimestre=1
      AND titulo='Problemas de adición y sustracción con números grandes';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Primaria','Matemática','3°',1,
      'Problemas de adición y sustracción con números grandes',
      'Resolución de problemas de dos operaciones con números de hasta cinco dígitos, tomados de situaciones productivas de la comunidad.',
      4, 5, 'Educación para la producción', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Matemática','Práctica','Planteamos problemas con datos reales de nuestra comunidad (producción anual, habitantes, distancias) y los representamos antes de operar. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Matemática','Teoría','Explicamos los PASOS: leer, identificar datos y pregunta, elegir las operaciones en orden, calcular y verificar si la respuesta es razonable. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Matemática','Producción','Resolvemos cinco problemas de dos operaciones en el cuaderno y creamos uno propio con datos de nuestra región. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Matemática','Valoración','¿Qué aprendí al resolver? ¿Cómo ordené las operaciones? ¿Para qué sirve verificar? ¿Cuál me costó? La matemática explica nuestra realidad. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Matemática','SER','Formula problemas con datos de su contexto y los resuelve con rigor.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Matemática','SABER','Comprende el procedimiento para resolver problemas de varias operaciones.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Matemática','HACER','Resuelve y formula problemas con números de hasta cinco dígitos.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Resolvemos con números grandes',
      'Problemas de adición y sustracción con cinco dígitos.',
      'productiva',5,'basicos','bs_0_10',3,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T1 · El perímetro de las figuras planas
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Primaria' AND area='Matemática' AND grado='3°' AND trimestre=1
      AND titulo='El perímetro de las figuras planas';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Primaria','Matemática','3°',1,
      'El perímetro de las figuras planas',
      'Cálculo del perímetro de figuras planas mediante la medición y suma de sus lados, aplicado a espacios reales de la escuela.',
      1, 5, 'Educación para la producción', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Matemática','Práctica','Medimos con cinta métrica el contorno del aula, de la cancha y de una mesa, y sumamos las medidas de todos sus lados. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Matemática','Teoría','Explicamos el PERÍMETRO como la medida del contorno de una figura: se obtiene sumando la longitud de todos sus lados y se expresa en unidades de longitud. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Matemática','Producción','Elaboramos un cuadro con el perímetro de cinco espacios u objetos medidos, con su croquis y su cálculo. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Matemática','Valoración','¿Qué aprendí del perímetro? ¿Cómo lo medí? ¿Para qué sirve en la construcción? ¿Qué me costó? Vemos la geometría en nuestro entorno. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Matemática','SER','Mide con precisión y registra sus datos con honestidad.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Matemática','SABER','Comprende el perímetro como la suma de los lados de una figura.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Matemática','HACER','Calcula el perímetro de figuras y espacios reales de su entorno.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'La medida del contorno',
      'Cálculo del perímetro por suma de lados.',
      'investigativa',5,'basicos','bs_0_10',4,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T1 · El área de las figuras planas
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Primaria' AND area='Matemática' AND grado='3°' AND trimestre=1
      AND titulo='El área de las figuras planas';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Primaria','Matemática','3°',1,
      'El área de las figuras planas',
      'Aproximación al área como medida de la superficie, mediante el conteo de cuadrículas y el cálculo en rectángulos.',
      2, 5, 'Educación para la producción', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Matemática','Práctica','Cubrimos con cuadrados de papel la superficie de una mesa y del cuaderno, contando cuántos se necesitan para cubrirla por completo. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Matemática','Teoría','Explicamos el ÁREA como la medida de la superficie que ocupa una figura: en el rectángulo se obtiene multiplicando su base por su altura. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Matemática','Producción','Calculamos el área de cuatro superficies rectangulares de la escuela y comparamos cuál es mayor, presentando los cálculos. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Matemática','Valoración','¿Qué aprendí del área? ¿Cómo la calculé? ¿En qué se diferencia del perímetro? ¿Qué me costó? Distinguimos contorno de superficie. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Matemática','SER','Trabaja en equipo para realizar las mediciones con cuidado.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Matemática','SABER','Distingue el área del perímetro y comprende su cálculo en rectángulos.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Matemática','HACER','Calcula el área de superficies rectangulares de su entorno.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'La medida de la superficie',
      'Noción de área y su cálculo en rectángulos.',
      'investigativa',5,'mixto','bs_0_10',4,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T1 · La circunferencia y sus elementos
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Primaria' AND area='Matemática' AND grado='3°' AND trimestre=1
      AND titulo='La circunferencia y sus elementos';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Primaria','Matemática','3°',1,
      'La circunferencia y sus elementos',
      'Identificación del centro, el radio, el diámetro y la cuerda en la circunferencia, con trazado usando compás o instrumentos alternativos.',
      3, 5, 'Educación intracultural, intercultural y plurilingüe', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Matemática','Práctica','Trazamos circunferencias con compás o con hilo y lápiz, y marcamos en ellas el centro, un radio y un diámetro. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Matemática','Teoría','Explicamos los ELEMENTOS: el centro equidista de todos los puntos, el radio va del centro al borde y el diámetro cruza por el centro midiendo dos radios. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Matemática','Producción','Elaboramos un diseño geométrico con circunferencias inspirado en los tejidos de nuestra región, rotulando sus elementos. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Matemática','Valoración','¿Qué aprendí de la circunferencia? ¿Cómo la tracé? ¿Para qué sirven sus elementos? ¿Qué diseño creé? Vemos círculos en nuestra cultura. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Matemática','SER','Aprecia las formas geométricas presentes en el arte de su cultura.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Matemática','SABER','Identifica los elementos de la circunferencia y sus relaciones.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Matemática','HACER','Traza circunferencias y reconoce sus elementos en producciones propias.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'El círculo y sus partes',
      'Elementos de la circunferencia: centro, radio y diámetro.',
      'creativa',5,'mixto','bs_0_10',5,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T2 · Multiplicación por dos cifras
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Primaria' AND area='Matemática' AND grado='3°' AND trimestre=2
      AND titulo='Multiplicación por dos cifras';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Primaria','Matemática','3°',2,
      'Multiplicación por dos cifras',
      'Resolución de multiplicaciones por dos cifras con el algoritmo de productos parciales, aplicadas a situaciones productivas.',
      1, 5, 'Educación para la producción', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Matemática','Práctica','Resolvemos con material y en el pizarrón situaciones que requieren multiplicar por decenas, observando cómo se forman los productos parciales. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Matemática','Teoría','Explicamos el ALGORITMO: multiplicamos primero por las unidades, luego por las decenas desplazando un lugar, y finalmente sumamos ambos productos. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Matemática','Producción','Resolvemos ocho multiplicaciones por dos cifras en el cuaderno y comprobamos dos de ellas con la calculadora o la suma reiterada. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Matemática','Valoración','¿Qué aprendí al multiplicar? ¿Por qué se desplaza el segundo producto? ¿Para qué sirve? ¿Qué error corregí? Entendemos el porqué del procedimiento. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Matemática','SER','Revisa sus operaciones con paciencia y comparte sus estrategias.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Matemática','SABER','Comprende el algoritmo de la multiplicación por dos cifras.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Matemática','HACER','Resuelve multiplicaciones por dos cifras y verifica sus resultados.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Multiplicamos por decenas',
      'Algoritmo de la multiplicación por dos cifras.',
      'productiva',5,'basicos','bs_0_10',5,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T2 · Las propiedades de la multiplicación
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Primaria' AND area='Matemática' AND grado='3°' AND trimestre=2
      AND titulo='Las propiedades de la multiplicación';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Primaria','Matemática','3°',2,
      'Las propiedades de la multiplicación',
      'Reconocimiento de las propiedades conmutativa, asociativa y distributiva y de su uso para simplificar cálculos.',
      2, 5, 'Educación para la producción', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Matemática','Práctica','Comprobamos con arreglos de semillas que cambiar el orden de los factores no cambia el producto, y que podemos descomponer un factor para calcular más fácil. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Matemática','Teoría','Explicamos las PROPIEDADES: la conmutativa permite cambiar el orden, la asociativa agrupar factores y la distributiva descomponer uno de ellos en sumandos. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Matemática','Producción','Resolvemos ocho cálculos aplicando la propiedad más conveniente y explicamos por escrito cuál usamos en cada caso. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Matemática','Valoración','¿Qué aprendí de las propiedades? ¿Cómo agilizaron mi cálculo? ¿Para qué sirven? ¿Cuál usé más? Descubrimos que hay caminos más cortos. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Matemática','SER','Explica sus procedimientos y valora las estrategias de sus compañeros.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Matemática','SABER','Comprende las propiedades conmutativa, asociativa y distributiva.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Matemática','HACER','Aplica las propiedades de la multiplicación para simplificar cálculos.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Atajos para multiplicar',
      'Propiedades de la multiplicación y cálculo mental.',
      'investigativa',5,'basicos','bs_0_10',6,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T2 · División de números de dos dígitos
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Primaria' AND area='Matemática' AND grado='3°' AND trimestre=2
      AND titulo='División de números de dos dígitos';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Primaria','Matemática','3°',2,
      'División de números de dos dígitos',
      'Resolución de divisiones con divisor de dos dígitos, identificando los términos y comprobando el resultado con la multiplicación.',
      3, 5, 'Educación para la producción', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Matemática','Práctica','Repartimos colecciones grandes de material en grupos iguales de diez o más, registrando cuánto toca a cada grupo y cuánto sobra. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Matemática','Teoría','Explicamos los TÉRMINOS: dividendo es lo que se reparte, divisor entre cuántos, cociente lo que toca a cada uno y residuo lo que sobra, siempre menor que el divisor. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Matemática','Producción','Resolvemos seis divisiones con divisor de dos cifras y comprobamos cada una multiplicando el cociente por el divisor y sumando el residuo. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Matemática','Valoración','¿Qué aprendí de la división? ¿Cómo comprobé? ¿Para qué sirve el residuo? ¿Qué me costó? Vemos que dividir y multiplicar se relacionan. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Matemática','SER','Persevera ante procedimientos largos y verifica cada paso.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Matemática','SABER','Comprende los términos de la división y la relación con la multiplicación.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Matemática','HACER','Resuelve divisiones con divisor de dos cifras y comprueba sus resultados.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Repartimos en grupos grandes',
      'División con divisor de dos dígitos y su comprobación.',
      'investigativa',5,'naturales','bs_0_10',6,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T2 · División de números de tres dígitos
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Primaria' AND area='Matemática' AND grado='3°' AND trimestre=2
      AND titulo='División de números de tres dígitos';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Primaria','Matemática','3°',2,
      'División de números de tres dígitos',
      'Resolución de divisiones con dividendo de tres dígitos aplicadas a situaciones de reparto y distribución de la comunidad.',
      4, 5, 'Educación para la producción', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Matemática','Práctica','Resolvemos situaciones reales de reparto (distribuir la cosecha, organizar estudiantes en grupos, repartir materiales) con cantidades de tres cifras. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Matemática','Teoría','Explicamos el PROCEDIMIENTO paso a paso: se toman las primeras cifras del dividendo, se divide, se multiplica, se resta y se baja la siguiente cifra. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Matemática','Producción','Resolvemos seis divisiones de tres dígitos y creamos un problema de reparto propio con datos de nuestra comunidad. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Matemática','Valoración','¿Qué aprendí al dividir? ¿Cómo seguí los pasos? ¿Para qué sirve en la comunidad? ¿Dónde me equivoqué? Aplicamos la matemática a la vida real. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Matemática','SER','Reparte con equidad y resuelve con orden los procedimientos largos.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Matemática','SABER','Comprende el algoritmo de la división con dividendo de tres cifras.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Matemática','HACER','Resuelve y formula problemas de reparto con cantidades de tres dígitos.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Dividimos cantidades mayores',
      'División con dividendo de tres dígitos en contextos reales.',
      'productiva',5,'basicos','bs_0_10',7,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T2 · Problemas con las cuatro operaciones
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Primaria' AND area='Matemática' AND grado='3°' AND trimestre=2
      AND titulo='Problemas con las cuatro operaciones';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Primaria','Matemática','3°',2,
      'Problemas con las cuatro operaciones',
      'Resolución de problemas que combinan varias operaciones, identificando el orden correcto y verificando la coherencia de la respuesta.',
      1, 5, 'Educación para la producción', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Matemática','Práctica','Clasificamos problemas según la operación que requieren antes de resolverlos, discutiendo en grupo por qué elegimos cada una. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Matemática','Teoría','Explicamos las PISTAS DE CADA OPERACIÓN: juntar suma, quitar resta, repetir grupos multiplica y repartir divide; algunos problemas necesitan más de una. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Matemática','Producción','Resolvemos seis problemas combinados registrando cada operación y escribimos la respuesta en una oración completa. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Matemática','Valoración','¿Qué aprendí al elegir operaciones? ¿Cómo supe cuál usar? ¿Para qué sirve leer bien? ¿Cuál me costó? Entender el problema es más importante que calcular. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Matemática','SER','Analiza con calma antes de operar y justifica sus decisiones.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Matemática','SABER','Reconoce qué operación requiere cada tipo de situación problemática.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Matemática','HACER','Resuelve problemas que combinan las cuatro operaciones.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Elijo la operación correcta',
      'Problemas combinados con las cuatro operaciones.',
      'investigativa',5,'basicos','bs_0_10',7,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T2 · Medidas no convencionales del contexto y de los pueblos originarios
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Primaria' AND area='Matemática' AND grado='3°' AND trimestre=2
      AND titulo='Medidas no convencionales del contexto y de los pueblos originarios';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Primaria','Matemática','3°',2,
      'Medidas no convencionales del contexto y de los pueblos originarios',
      'Reconocimiento de las unidades de medida tradicionales usadas en la comunidad y de los pueblos originarios, y su comparación con las convencionales.',
      2, 5, 'Educación intracultural, intercultural y plurilingüe', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Matemática','Práctica','Preguntamos en casa qué medidas tradicionales se usan (arroba, brazada, jeme, cuarta, carga) y medimos objetos usando esas unidades. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Matemática','Teoría','Explicamos las MEDIDAS NO CONVENCIONALES: nuestros pueblos midieron con el cuerpo y con recipientes propios; siguen vigentes en la feria junto a las unidades del sistema internacional. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Matemática','Producción','Elaboramos la tabla de equivalencias aproximadas entre las medidas tradicionales de nuestra región y las convencionales. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Matemática','Valoración','¿Qué aprendí de estas medidas? ¿Cómo las comparé? ¿Para qué siguen sirviendo? ¿Cuál usa mi familia? Valoramos los saberes de nuestros pueblos. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Matemática','SER','Valora los sistemas de medida de su cultura junto a los convencionales.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Matemática','SABER','Reconoce las medidas tradicionales de su contexto y sus equivalencias.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Matemática','HACER','Mide con unidades tradicionales y las relaciona con las convencionales.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Como medían nuestros abuelos',
      'Medidas tradicionales del contexto y de los NyPIOs.',
      'cultural',5,'naturales','bs_0_10',8,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T2 · Equivalencias entre unidades de medida
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Primaria' AND area='Matemática' AND grado='3°' AND trimestre=2
      AND titulo='Equivalencias entre unidades de medida';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Primaria','Matemática','3°',2,
      'Equivalencias entre unidades de medida',
      'Conversión entre múltiplos y submúltiplos de las unidades de longitud, masa y capacidad en situaciones prácticas.',
      3, 5, 'Educación para la producción', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Matemática','Práctica','Medimos un mismo objeto en distintas unidades y comprobamos que la cantidad cambia aunque la longitud sea la misma. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Matemática','Teoría','Explicamos las EQUIVALENCIAS: un metro tiene cien centímetros, un kilogramo mil gramos y un litro mil mililitros; convertir es multiplicar o dividir por diez, cien o mil. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Matemática','Producción','Completamos una tabla de conversiones con doce equivalencias y resolvemos cuatro problemas que exigen convertir antes de operar. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Matemática','Valoración','¿Qué aprendí de las equivalencias? ¿Cómo convertí? ¿Para qué sirve en la feria? ¿Cuál me costó? Vemos que medir exige unidades comunes. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Matemática','SER','Verifica sus conversiones y corrige con autonomía.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Matemática','SABER','Comprende las equivalencias entre múltiplos y submúltiplos.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Matemática','HACER','Convierte unidades de longitud, masa y capacidad en situaciones prácticas.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'De metros a centímetros',
      'Conversión entre múltiplos y submúltiplos.',
      'investigativa',5,'basicos','bs_0_10',8,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T3 · Las fracciones: comparación y equivalencia
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Primaria' AND area='Matemática' AND grado='3°' AND trimestre=3
      AND titulo='Las fracciones: comparación y equivalencia';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Primaria','Matemática','3°',3,
      'Las fracciones: comparación y equivalencia',
      'Comparación de fracciones con igual denominador y reconocimiento de fracciones equivalentes mediante representaciones gráficas.',
      1, 5, 'Educación para la producción', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Matemática','Práctica','Repartimos tiras de papel en distintas cantidades de partes iguales y comparamos qué fracción representa más cantidad del entero. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Matemática','Teoría','Explicamos la COMPARACIÓN: con el mismo denominador es mayor la que tiene más numerador; y hay FRACCIONES EQUIVALENTES que representan la misma parte del entero. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Matemática','Producción','Elaboramos el mural de fracciones con tiras comparadas y tres pares de fracciones equivalentes demostradas gráficamente. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Matemática','Valoración','¿Qué aprendí de las fracciones? ¿Cómo las comparé? ¿Para qué sirven las equivalentes? ¿Qué me sorprendió? Entendemos las partes del entero. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Matemática','SER','Reparte con precisión y verifica que las partes sean iguales.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Matemática','SABER','Comprende la comparación de fracciones y la noción de equivalencia.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Matemática','HACER','Compara fracciones y representa equivalencias gráficamente.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Cuál fracción es mayor',
      'Comparación de fracciones y equivalencias.',
      'investigativa',5,'mixto','bs_0_10',9,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T3 · La fracción como parte de un conjunto
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Primaria' AND area='Matemática' AND grado='3°' AND trimestre=3
      AND titulo='La fracción como parte de un conjunto';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Primaria','Matemática','3°',3,
      'La fracción como parte de un conjunto',
      'Aplicación de la fracción para expresar partes de una colección, resolviendo situaciones de reparto de la vida cotidiana.',
      2, 5, 'Educación para la producción', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Matemática','Práctica','Repartimos colecciones de semillas o tapas y expresamos con fracciones qué parte del total corresponde a cada grupo. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Matemática','Teoría','Explicamos la FRACCIÓN DE UN CONJUNTO: el denominador indica en cuántos grupos iguales se divide la colección y el numerador cuántos de esos grupos tomamos. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Matemática','Producción','Resolvemos seis situaciones de reparto de colecciones expresando el resultado como fracción y verificándolo con el material. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Matemática','Valoración','¿Qué aprendí de las fracciones de conjuntos? ¿Cómo repartí? ¿Para qué sirve en la vida diaria? ¿Cuál me costó? Vemos fracciones en todo reparto. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Matemática','SER','Reparte con equidad y explica su razonamiento al grupo.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Matemática','SABER','Comprende la fracción como parte de una colección de objetos.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Matemática','HACER','Resuelve repartos expresando el resultado en forma de fracción.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Fracciones de un grupo',
      'La fracción aplicada a colecciones de objetos.',
      'ludica',5,'naturales','bs_0_10',9,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T3 · Los cuerpos geométricos y sus elementos
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Primaria' AND area='Matemática' AND grado='3°' AND trimestre=3
      AND titulo='Los cuerpos geométricos y sus elementos';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Primaria','Matemática','3°',3,
      'Los cuerpos geométricos y sus elementos',
      'Identificación de los cuerpos geométricos, sus caras, aristas y vértices, y su presencia en objetos y construcciones del entorno.',
      3, 5, 'Educación para la producción', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Matemática','Práctica','Armamos cuerpos geométricos con palitos y plastilina y contamos cuántas caras, aristas y vértices tiene cada uno. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Matemática','Teoría','Explicamos los ELEMENTOS: las caras son las superficies planas, las aristas los bordes donde se unen dos caras y los vértices los puntos donde concurren las aristas. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Matemática','Producción','Completamos un cuadro con cinco cuerpos geométricos, sus elementos contados y un objeto del entorno con esa forma. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Matemática','Valoración','¿Qué aprendí de los cuerpos? ¿Cómo conté sus elementos? ¿Para qué sirve conocerlos? ¿Cuál me costó armar? Vemos geometría en las construcciones. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Matemática','SER','Construye con cuidado y colabora en el trabajo de su grupo.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Matemática','SABER','Identifica los cuerpos geométricos y sus elementos característicos.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Matemática','HACER','Construye cuerpos geométricos y relaciona sus formas con objetos reales.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Los cuerpos que me rodean',
      'Cuerpos geométricos: caras, aristas y vértices.',
      'creativa',5,'mixto','bs_0_10',10,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T3 · Perímetro y área en la vida cotidiana
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Primaria' AND area='Matemática' AND grado='3°' AND trimestre=3
      AND titulo='Perímetro y área en la vida cotidiana';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Primaria','Matemática','3°',3,
      'Perímetro y área en la vida cotidiana',
      'Aplicación del perímetro y el área a problemas reales de la comunidad: cercar un terreno, embaldosar un piso o pintar una pared.',
      4, 5, 'Educación comunitaria para la vida', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Matemática','Práctica','Resolvemos el problema real de cuánto alambre se necesita para cercar el huerto escolar y cuántas baldosas para cubrir un espacio. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Matemática','Teoría','Explicamos CUÁNDO USAR CADA UNO: el perímetro sirve para cercar o bordear, y el área para cubrir superficies como pisos, paredes o terrenos. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Matemática','Producción','Elaboramos el presupuesto del curso para una mejora real de la escuela, calculando materiales según perímetro o área. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Matemática','Valoración','¿Qué aprendí al aplicarlo? ¿Cómo supe cuál usar? ¿Para qué sirve en la construcción? ¿Qué presupuesté? La matemática resuelve necesidades reales. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Matemática','SER','Aplica sus conocimientos al servicio de mejoras para su escuela.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Matemática','SABER','Distingue cuándo aplicar el perímetro y cuándo el área.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Matemática','HACER','Resuelve problemas reales de construcción calculando materiales.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Matemática para construir',
      'Aplicación de perímetro y área a problemas reales.',
      'productiva',5,'mixto','bs_0_10',10,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T3 · Estadística: encuestas y tablas de frecuencia
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Primaria' AND area='Matemática' AND grado='3°' AND trimestre=3
      AND titulo='Estadística: encuestas y tablas de frecuencia';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Primaria','Matemática','3°',3,
      'Estadística: encuestas y tablas de frecuencia',
      'Recolección de datos mediante encuestas del curso, organización en tablas de frecuencia y obtención de conclusiones.',
      1, 5, 'Educación para la producción', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Matemática','Práctica','Diseñamos y aplicamos una encuesta breve al curso sobre un tema de interés, registrando las respuestas con marcas de conteo. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Matemática','Teoría','Explicamos las ETAPAS DE UNA INVESTIGACIÓN ESTADÍSTICA: definir la pregunta, recoger los datos, organizarlos en una tabla y sacar conclusiones. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Matemática','Producción','Construimos la tabla de frecuencia de nuestra encuesta y escribimos tres conclusiones fundamentadas en los datos. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Matemática','Valoración','¿Qué aprendí de la estadística? ¿Cómo organicé los datos? ¿Para qué sirve? ¿Qué conclusión saqué? Los datos nos ayudan a decidir. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Matemática','SER','Registra los datos con honestidad y respeta las respuestas de todos.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Matemática','SABER','Comprende las etapas de una investigación estadística sencilla.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Matemática','HACER','Aplica encuestas, construye tablas de frecuencia y formula conclusiones.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Preguntamos y organizamos',
      'Encuestas, tablas de frecuencia y conclusiones.',
      'investigativa',5,'basicos','bs_0_10',11,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T3 · Gráficos de barras y su interpretación
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Primaria' AND area='Matemática' AND grado='3°' AND trimestre=3
      AND titulo='Gráficos de barras y su interpretación';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Primaria','Matemática','3°',3,
      'Gráficos de barras y su interpretación',
      'Construcción e interpretación de gráficos de barras a partir de datos recogidos, comparando cantidades y extrayendo información.',
      2, 5, 'Educación para la producción', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Matemática','Práctica','Representamos con barras de papel de colores los datos de nuestra encuesta sobre el pizarrón, comparando cuál es la más alta. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Matemática','Teoría','Explicamos las PARTES DEL GRÁFICO: el título dice de qué trata, el eje horizontal muestra las categorías y el vertical las cantidades con su escala. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Matemática','Producción','Construimos en el cuaderno el gráfico de barras de nuestros datos con todas sus partes rotuladas y lo interpretamos por escrito. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Matemática','Valoración','¿Qué aprendí de los gráficos? ¿Cómo elegí la escala? ¿Para qué sirven? ¿Qué muestra el mío? Una imagen resume muchos datos. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Matemática','SER','Presenta la información con claridad y honestidad.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Matemática','SABER','Comprende las partes de un gráfico de barras y su función.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Matemática','HACER','Construye e interpreta gráficos de barras con datos propios.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Los datos se ven mejor',
      'Construcción e interpretación de gráficos de barras.',
      'investigativa',5,'basicos','bs_0_10',11,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T3 · Problemas con dinero y presupuesto familiar
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Primaria' AND area='Matemática' AND grado='3°' AND trimestre=3
      AND titulo='Problemas con dinero y presupuesto familiar';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Primaria','Matemática','3°',3,
      'Problemas con dinero y presupuesto familiar',
      'Resolución de situaciones de compra, venta y ahorro con el sistema monetario boliviano, y elaboración de un presupuesto sencillo.',
      3, 5, 'Educación para la producción', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Matemática','Práctica','Simulamos las compras de la semana con precios reales de nuestra feria, calculando totales, cambios y cuánto se puede ahorrar. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Matemática','Teoría','Explicamos el PRESUPUESTO como la planificación del dinero: se anotan los ingresos y los gastos para saber cuánto queda y poder ahorrar. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Matemática','Producción','Elaboramos el presupuesto de una actividad del curso con los gastos detallados y la propuesta de cómo financiarla. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Matemática','Valoración','¿Qué aprendí del presupuesto? ¿Cómo calculé el ahorro? ¿Para qué sirve planificar? ¿Qué ajusté? La matemática cuida la economía familiar. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Matemática','SER','Maneja el dinero con honestidad y valora el esfuerzo que cuesta obtenerlo.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Matemática','SABER','Comprende la noción de presupuesto y las operaciones con dinero.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Matemática','HACER','Elabora un presupuesto sencillo y resuelve situaciones de compra y ahorro.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Cuidamos nuestro dinero',
      'Operaciones con dinero y noción de presupuesto.',
      'productiva',5,'mixto','bs_0_10',12,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;
