-- ════════════════════════════════════════════════════════════════════
-- AMPLIACIÓN — Secundaria · Matemática · 2° · T1/T2/T3 (+6 temas oficiales)
-- ════════════════════════════════════════════════════════════════════
-- FUENTE OFICIAL: Planes y Programas 2023 (texto extraído del PDF).
-- Patrón idempotente: cada bloque crea el contenido solo si no existe y su
-- secuencia solo si el contenido no tiene una. Re-ejecutar es seguro.
-- ⚠️ semana_sugerida = posición 1-4 dentro del PDC (CHECK), NO semana del trimestre.
-- ════════════════════════════════════════════════════════════════════

-- ──────────────────────────────────────────────────────────
-- T1 · Los números irracionales y la racionalización
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Matemática' AND grado='2°' AND trimestre=1
      AND titulo='Los números irracionales y la racionalización';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Matemática','2°',1,
      'Los números irracionales y la racionalización',
      'Los números irracionales y su clasificación. Números trascendentes (pi, e). Operaciones con irracionales. La racionalización de denominadores. Los números reales como unión de racionales e irracionales. Problemas aplicados al contexto y la tecnología.',
      3, 6, 'Educación científica y tecnológica', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Matemática','Práctica','Medimos con hilo el contorno y el diámetro de objetos circulares del aula (tapas, ruedas, platos) y dividimos: siempre aparece un número cercano a 3,14 que nunca termina. Buscamos otras raíces que tampoco son exactas y conversamos sobre estos números que no se dejan escribir como fracción. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Matemática','Teoría','Sistematizamos los NÚMEROS IRRACIONALES y su clasificación, los números TRASCENDENTES (pi, e), las operaciones con radicales sencillos y la RACIONALIZACIÓN de denominadores. Ubicamos los irracionales en la recta y completamos el conjunto de los NÚMEROS REALES. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Matemática','Producción','Cada estudiante elabora una lámina del árbol de los conjuntos numéricos (N, Z, Q, I, R) con cinco ejemplos propios de cada uno y dos ejercicios de racionalización resueltos paso a paso. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Matemática','Valoración','Reflexionamos sobre nuestro aprendizaje: ¿Qué aprendí de los números irracionales? ¿Cómo lo aprendí: midiendo o calculando? ¿Para qué sirve conocer pi en la vida real? ¿Qué dificultades tuve al racionalizar? (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Matemática','SER','Valora el rigor y la curiosidad científica frente a los números del entorno.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Matemática','SABER','Clasifica los números irracionales y comprende la estructura del conjunto de los reales.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Matemática','HACER','Opera con radicales sencillos y racionaliza denominadores.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Números que no se dejan atrapar.',
      'Los irracionales desde pi y las raíces: clasificación, operaciones y racionalización.',
      'investigativa',6,'basicos','bs_0_10',3,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T1 · Operaciones combinadas con racionales y decimales
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Matemática' AND grado='2°' AND trimestre=1
      AND titulo='Operaciones combinadas con racionales y decimales';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Matemática','2°',1,
      'Operaciones combinadas con racionales y decimales',
      'Repaso aplicado de las operaciones con números racionales. Operaciones combinadas con enteros, racionales y decimales: jerarquía y signos de agrupación. Problemas de la vida productiva y comercial aplicados al contexto y la tecnología.',
      4, 6, 'Educación productiva territorial', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Matemática','Práctica','Analizamos la libreta de ventas de una tienda del barrio: precios con decimales, medios kilos, docenas y deudas. Calculamos el total del día con nuestras propias estrategias y comparamos los procedimientos entre equipos. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Matemática','Teoría','Sistematizamos las OPERACIONES COMBINADAS con números enteros, racionales y decimales: la JERARQUÍA de operaciones, los SIGNOS DE AGRUPACIÓN y la conversión entre fracción y decimal para elegir la forma más conveniente de calcular. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Matemática','Producción','En equipos elaboramos un problema real del comercio o la producción local con al menos cuatro operaciones combinadas, lo resolvemos paso a paso y lo intercambiamos con otro equipo para verificarlo. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Matemática','Valoración','Reflexionamos sobre nuestro aprendizaje: ¿Qué aprendí de las operaciones combinadas? ¿Cómo lo aprendí: desde la libreta de ventas o desde la regla? ¿Para qué me sirve en las compras y los negocios? ¿Qué dificultades tuve con la jerarquía? (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Matemática','SER','Asume honestidad y precisión en los cálculos del comercio cotidiano.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Matemática','SABER','Comprende la jerarquía de operaciones entre enteros, racionales y decimales.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Matemática','HACER','Resuelve operaciones combinadas aplicadas a situaciones productivas reales.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Cuentas claras en la comunidad.',
      'Operaciones combinadas con los tres conjuntos numéricos desde el comercio local.',
      'productiva',6,'basicos','bs_0_10',4,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T2 · Términos semejantes, grado y valor numérico
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Matemática' AND grado='2°' AND trimestre=2
      AND titulo='Términos semejantes, grado y valor numérico';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Matemática','2°',2,
      'Términos semejantes, grado y valor numérico',
      'Nociones básicas de álgebra: variables y constantes. El término algebraico y sus partes. Términos semejantes y su reducción. Grado relativo y absoluto de monomios y polinomios. Valor numérico de una expresión algebraica. Problemas aplicados al contexto.',
      3, 6, 'Educación científica y tecnológica', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Matemática','Práctica','Traducimos frases de la vida diaria al lenguaje de letras: el doble de mis años, el triple del precio más cinco. Agrupamos tarjetas con términos y descubrimos cuáles se pueden juntar (semejantes) y cuáles no, como cuando ordenamos productos del mismo tipo. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Matemática','Teoría','Sistematizamos las VARIABLES y CONSTANTES, las partes del TÉRMINO ALGEBRAICO (signo, coeficiente, parte literal, exponente), la reducción de TÉRMINOS SEMEJANTES, el GRADO relativo y absoluto, y el VALOR NUMÉRICO al sustituir la variable. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Matemática','Producción','Cada estudiante elabora un formulario personal con diez expresiones del contexto traducidas al álgebra, reducidas y evaluadas con un valor numérico elegido, verificando el resultado con la calculadora. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Matemática','Valoración','Reflexionamos sobre nuestro aprendizaje: ¿Qué aprendí del lenguaje algebraico? ¿Cómo lo aprendí: traduciendo frases o agrupando tarjetas? ¿Para qué sirve representar con letras? ¿Qué dificultades tuve con el grado y el valor numérico? (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Matemática','SER','Valora el lenguaje algebraico como herramienta para representar su realidad.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Matemática','SABER','Identifica términos semejantes y determina el grado de monomios y polinomios.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Matemática','HACER','Reduce términos semejantes y calcula el valor numérico de expresiones del contexto.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Las letras que representan al mundo.',
      'Del lenguaje cotidiano al término algebraico: semejanza, grado y valor numérico.',
      'investigativa',6,'basicos','bs_0_10',6,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T2 · División de polinomios: Horner y Ruffini
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Matemática' AND grado='2°' AND trimestre=2
      AND titulo='División de polinomios: Horner y Ruffini';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Matemática','2°',2,
      'División de polinomios: Horner y Ruffini',
      'División de expresiones algebraicas: método clásico, método de Horner y método de divisiones sucesivas (Ruffini). El teorema del resto. Operaciones algebraicas combinadas. Problemas aplicados al contexto y la tecnología.',
      4, 6, 'Educación científica y tecnológica', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Matemática','Práctica','Recordamos cómo repartimos cantidades en la división aritmética con residuo y nos preguntamos: ¿se podrá repartir una expresión con letras? Intentamos dividir un polinomio sencillo entre un binomio con lo que ya sabemos y anotamos dónde nos trabamos. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Matemática','Teoría','Sistematizamos la DIVISIÓN de polinomios por el MÉTODO CLÁSICO, el esquema de HORNER y las divisiones sucesivas de RUFFINI, y comprobamos resultados con el TEOREMA DEL RESTO. Comparamos cuándo conviene cada método. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Matemática','Producción','En parejas resolvemos una misma división por dos métodos distintos (clásico y Ruffini o Horner), verificamos que el cociente y el resto coincidan y presentamos la comparación en un esquema. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Matemática','Valoración','Reflexionamos sobre nuestro aprendizaje: ¿Qué aprendí de la división de polinomios? ¿Cómo lo aprendí: comparando métodos? ¿Para qué sirve el teorema del resto? ¿Qué dificultades tuve con los signos y los espacios vacíos? (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Matemática','SER','Demuestra perseverancia y orden en los procedimientos de varios pasos.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Matemática','SABER','Comprende los métodos de división de polinomios y el teorema del resto.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Matemática','HACER','Divide polinomios con el método clásico, Horner y Ruffini verificando el resultado.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Dividir también es repartir con letras.',
      'La división de polinomios por el método clásico, Horner y Ruffini con el teorema del resto.',
      'investigativa',6,'basicos','bs_0_10',7,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T3 · Introducción a la trigonometría: razones en el triángulo rectángulo
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Matemática' AND grado='2°' AND trimestre=3
      AND titulo='Introducción a la trigonometría: razones en el triángulo rectángulo';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Matemática','2°',3,
      'Introducción a la trigonometría: razones en el triángulo rectángulo',
      'Triángulos y su clasificación. Suma de ángulos internos. El triángulo rectángulo: teorema de Pitágoras y las razones trigonométricas (seno, coseno y tangente). Cálculo de distancias y alturas del entorno. Problemas aplicados al contexto y la tecnología.',
      3, 6, 'Educación científica y tecnológica', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Matemática','Práctica','Nos preguntamos cómo medir la altura del mástil o de un árbol sin subirnos. Medimos su sombra, la distancia al punto de observación y el ángulo con un transportador casero (clinómetro de sorbete), y registramos los datos por equipos. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Matemática','Teoría','Sistematizamos la clasificación de TRIÁNGULOS, la suma de sus ÁNGULOS INTERNOS, el TEOREMA DE PITÁGORAS y las RAZONES TRIGONOMÉTRICAS (seno, coseno, tangente) en el triángulo rectángulo, con sus usos para calcular lados y ángulos. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Matemática','Producción','Cada equipo calcula la altura real de un objeto del entorno (poste, mástil, árbol) usando la tangente del ángulo medido, y presenta el procedimiento completo en un afiche con el dibujo del triángulo. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Matemática','Valoración','Reflexionamos sobre nuestro aprendizaje: ¿Qué aprendí de las razones trigonométricas? ¿Cómo lo aprendí: midiendo sombras y ángulos? ¿Para qué sirve en la construcción y la topografía? ¿Qué dificultades tuve al usar el clinómetro? (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Matemática','SER','Valora el aporte de la trigonometría al trabajo técnico de su comunidad.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Matemática','SABER','Comprende el teorema de Pitágoras y las razones seno, coseno y tangente.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Matemática','HACER','Calcula distancias y alturas inaccesibles del entorno con razones trigonométricas.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Medimos lo inaccesible.',
      'Primeras razones trigonométricas para calcular alturas y distancias del entorno.',
      'investigativa',6,'basicos','bs_0_10',10,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T3 · Laboratorio matemático: GeoGebra y ajedrez II
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Matemática' AND grado='2°' AND trimestre=3
      AND titulo='Laboratorio matemático: GeoGebra y ajedrez II';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Matemática','2°',3,
      'Laboratorio matemático: GeoGebra y ajedrez II',
      'GeoGebra: gráficas de ecuaciones y de problemas con triángulos. Taller de pensamiento lógico: ajedrez II (problemas de mate en dos y en tres) y sudoku. Manejo de herramientas digitales para visualizar la matemática del año.',
      4, 6, 'Educación científica y tecnológica', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Matemática','Práctica','Abrimos GeoGebra (en computadora o celular) y graficamos ecuaciones y triángulos trabajados en el año, moviendo los deslizadores para ver cómo cambian. Luego jugamos por parejas retos de ajedrez y sudoku cronometrados. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Matemática','Teoría','Sistematizamos los comandos de GEOGEBRA para graficar ECUACIONES y construir TRIÁNGULOS con medidas, y las estrategias del AJEDREZ para resolver problemas de MATE EN DOS y EN TRES, junto con las técnicas de descarte del SUDOKU. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Matemática','Producción','En equipos organizamos una feria del pensamiento: cada equipo presenta una construcción dinámica en GeoGebra y propone al curso un problema de mate en dos que preparó, con su solución explicada. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Matemática','Valoración','Reflexionamos sobre nuestro aprendizaje: ¿Qué aprendí con GeoGebra y el ajedrez? ¿Cómo lo aprendí: explorando o compitiendo? ¿Para qué sirve visualizar la matemática? ¿Qué dificultades tuve y cómo las superé? (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Matemática','SER','Demuestra paciencia y juego limpio en los desafíos de razonamiento.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Matemática','SABER','Reconoce las herramientas de GeoGebra y las estrategias de mate en dos y en tres.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Matemática','HACER','Grafica ecuaciones y triángulos en GeoGebra y resuelve problemas de ajedrez y sudoku.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'El club del pensamiento.',
      'GeoGebra para graficar lo aprendido y ajedrez II con retos de mate en dos.',
      'ludica',6,'tecnologicos','bs_0_10',11,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;
