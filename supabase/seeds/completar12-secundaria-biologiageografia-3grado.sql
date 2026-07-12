-- ════════════════════════════════════════════════════════════════════
-- AMPLIACIÓN — Secundaria · Biología-Geografía · 3° · T1/T2/T3 (+24 temas oficiales)
-- ════════════════════════════════════════════════════════════════════
-- FUENTE OFICIAL: Texto de aprendizaje 2025 (Biología-Geografía, 3° Secundaria).
-- Patrón idempotente: cada bloque crea el contenido solo si no existe y su
-- secuencia solo si el contenido no tiene una. Re-ejecutar es seguro.
-- ⚠️ semana_sugerida = posición 1-4 dentro del PDC (CHECK), NO semana del trimestre.
-- ════════════════════════════════════════════════════════════════════

-- ──────────────────────────────────────────────────────────
-- T1 · Los niveles de organización de los seres vivos
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Biología-Geografía' AND grado='3°' AND trimestre=1
      AND titulo='Los niveles de organización de los seres vivos';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Biología-Geografía','3°',1,
      'Los niveles de organización de los seres vivos',
      'Presenta la organización de la materia viva desde la célula hasta el organismo, distinguiendo células procariotas y eucariotas. Sirve para comprender cómo se estructura la vida en el cuerpo humano y en todo ser vivo.',
      1, 6, 'Educación científica y tecnológica', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Biología-Geografía','Práctica','Partimos de seres vivos de nuestro entorno (una hoja de coca, una gota de agua de acequia, nuestra propia piel) y nos preguntamos de qué partes cada vez más pequeñas están hechos. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Biología-Geografía','Teoría','Sistematizamos los NIVELES DE ORGANIZACIÓN: célula, tejido, órgano, sistema o aparato y organismo, distinguiendo la célula procariota de la eucariota, para comprender cómo se estructura la vida. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Biología-Geografía','Producción','Elaboramos en grupos un esquema o maqueta de los niveles de organización con un ejemplo del cuerpo humano y lo exponemos al curso explicando cada nivel. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Biología-Geografía','Valoración','Respondemos: ¿Qué aprendí sobre los niveles de organización? ¿Cómo lo aprendí construyendo el esquema? ¿Para qué me sirve en mi comunidad para entender el cuerpo? ¿Qué dificultades tuve al ordenar los niveles? Concluimos que la vida se organiza en niveles que van de la célula al organismo completo. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Biología-Geografía','SER','Valoramos la organización de la vida como base para comprender nuestro cuerpo.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Biología-Geografía','SABER','Explicamos los niveles de organización desde la célula hasta el organismo.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Biología-Geografía','HACER','Construimos un esquema o maqueta de los niveles de organización de la vida.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'De la célula al organismo completo.',
      'Investigamos cómo se organiza la vida desde la célula.',
      'investigativa',6,'mixto','bs_0_10',2,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T1 · Los tejidos del cuerpo humano y sus funciones
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Biología-Geografía' AND grado='3°' AND trimestre=1
      AND titulo='Los tejidos del cuerpo humano y sus funciones';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Biología-Geografía','3°',1,
      'Los tejidos del cuerpo humano y sus funciones',
      'Estudia los cuatro tejidos básicos (epitelial, conectivo, muscular y nervioso) y las funciones que cumplen. Sirve para comprender cómo los tejidos forman los órganos que sostienen la vida.',
      2, 6, 'Educación para la salud y la vida', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Biología-Geografía','Práctica','Partimos de partes de nuestro cuerpo que podemos sentir (la piel, un músculo del brazo, un hueso, la lengua) y observamos que cada una tiene una textura y una función distintas. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Biología-Geografía','Teoría','Sistematizamos los TEJIDOS: epitelial que recubre y protege, conectivo que une y sostiene, muscular que genera movimiento y nervioso que transmite señales, para comprender cómo se forman los órganos. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Biología-Geografía','Producción','Elaboramos en grupos un álbum ilustrado o un modelado con plastilina de los cuatro tejidos, indicando dónde se ubican, y lo compartimos con el curso. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Biología-Geografía','Valoración','Respondemos: ¿Qué aprendí sobre los tejidos del cuerpo? ¿Cómo lo aprendí representándolos? ¿Para qué me sirve en mi comunidad para valorar mi salud? ¿Qué dificultades tuve al distinguirlos? Concluimos que los cuatro tejidos básicos se combinan para formar los órganos que sostienen la vida. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Biología-Geografía','SER','Valoramos el cuerpo humano como una obra organizada que merece cuidado.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Biología-Geografía','SABER','Distinguimos los tejidos epitelial, conectivo, muscular y nervioso y sus funciones.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Biología-Geografía','HACER','Representamos los cuatro tejidos básicos indicando su ubicación en el cuerpo.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Tejidos que construyen el cuerpo.',
      'Reconocemos los cuatro tejidos que forman nuestros órganos.',
      'creativa',6,'basicos','bs_0_10',2,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T1 · El sistema nervioso central y la sinapsis neuronal
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Biología-Geografía' AND grado='3°' AND trimestre=1
      AND titulo='El sistema nervioso central y la sinapsis neuronal';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Biología-Geografía','3°',1,
      'El sistema nervioso central y la sinapsis neuronal',
      'Analiza el encéfalo y la médula espinal y la transmisión del impulso nervioso a través de la sinapsis. Sirve para comprender cómo el cuerpo controla y coordina todas sus funciones.',
      3, 6, 'Educación científica y tecnológica', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Biología-Geografía','Práctica','Partimos de reacciones cotidianas (retirar la mano del fuego, mantener el equilibrio al caminar en la ladera, resolver un problema) y nos preguntamos qué órgano las controla. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Biología-Geografía','Teoría','Sistematizamos el SISTEMA NERVIOSO CENTRAL: el encéfalo y la médula espinal con su sustancia gris y blanca, y la neurona que transmite el impulso por la sinapsis mediante neurotransmisores. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Biología-Geografía','Producción','Elaboramos en grupos un modelo o una infografía de la neurona y la sinapsis y explicamos cómo viaja el impulso nervioso, socializándolo con el curso. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Biología-Geografía','Valoración','Respondemos: ¿Qué aprendí sobre el sistema nervioso central? ¿Cómo lo aprendí modelando la neurona? ¿Para qué me sirve en mi comunidad para cuidar mi salud? ¿Qué dificultades tuve al explicar la sinapsis? Concluimos que el sistema nervioso central controla y coordina todas las funciones del cuerpo. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Biología-Geografía','SER','Valoramos el sistema nervioso como centro que coordina nuestra vida.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Biología-Geografía','SABER','Explicamos el encéfalo, la médula espinal y la transmisión sináptica del impulso.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Biología-Geografía','HACER','Construimos un modelo de la neurona y la sinapsis explicando el impulso nervioso.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'La red que gobierna el cuerpo.',
      'Comprendemos cómo el sistema nervioso central coordina el cuerpo.',
      'integrada',6,'tecnologicos','bs_0_10',3,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T1 · El sistema nervioso periférico: simpático y parasimpático
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Biología-Geografía' AND grado='3°' AND trimestre=1
      AND titulo='El sistema nervioso periférico: simpático y parasimpático';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Biología-Geografía','3°',1,
      'El sistema nervioso periférico: simpático y parasimpático',
      'Estudia el sistema nervioso periférico somático y autónomo, con la respuesta simpática de alerta y la parasimpática de relajación. Sirve para entender cómo el cuerpo reacciona ante el estrés y la calma.',
      4, 6, 'Educación científica y tecnológica', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Biología-Geografía','Práctica','Partimos de situaciones que vivimos (el susto ante un perro, los nervios antes de un examen, la calma tras una siesta) y observamos cómo cambian nuestro pulso y respiración. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Biología-Geografía','Teoría','Sistematizamos el SISTEMA NERVIOSO PERIFÉRICO: la división somática voluntaria y la autónoma involuntaria, con el simpático que activa la alerta y el parasimpático que induce la relajación. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Biología-Geografía','Producción','Representamos en grupos con una dinámica de roles distintas situaciones de alerta y calma, identificando qué división nerviosa actúa, y lo compartimos con el curso. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Biología-Geografía','Valoración','Respondemos: ¿Qué aprendí sobre el sistema nervioso periférico? ¿Cómo lo aprendí con la dinámica de roles? ¿Para qué me sirve en mi comunidad para manejar el estrés? ¿Qué dificultades tuve al diferenciar las respuestas? Concluimos que el simpático y el parasimpático equilibran nuestra alerta y nuestra calma. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Biología-Geografía','SER','Asumimos el manejo del estrés como parte del cuidado de nuestra salud.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Biología-Geografía','SABER','Diferenciamos las respuestas simpática y parasimpática del sistema autónomo.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Biología-Geografía','HACER','Representamos situaciones de alerta y calma identificando la división nerviosa que actúa.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'El cuerpo entre la alerta y la calma.',
      'Jugamos a reconocer las respuestas de alerta y relajación.',
      'ludica',6,'basicos','bs_0_10',3,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T1 · El cerebro, los neurotransmisores y las emociones
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Biología-Geografía' AND grado='3°' AND trimestre=1
      AND titulo='El cerebro, los neurotransmisores y las emociones';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Biología-Geografía','3°',1,
      'El cerebro, los neurotransmisores y las emociones',
      'Analiza cómo los neurotransmisores como la dopamina, la serotonina y la oxitocina influyen en nuestras emociones. Sirve para comprender y cuidar la salud emocional en la adolescencia.',
      1, 6, 'Educación para la salud y la vida', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Biología-Geografía','Práctica','Partimos de emociones que vivimos en la comunidad (la alegría de una fiesta patronal, el enamoramiento, la tristeza de una pérdida) y conversamos sobre qué ocurre en nuestro cerebro. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Biología-Geografía','Teoría','Sistematizamos los NEUROTRANSMISORES: la dopamina del placer y la motivación, la serotonina del bienestar y la oxitocina del vínculo afectivo, que regulan nuestras emociones y conductas. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Biología-Geografía','Producción','Elaboramos en grupos un mural de las emociones y sus neurotransmisores con ejemplos de nuestra vida, y lo compartimos promoviendo el cuidado emocional. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Biología-Geografía','Valoración','Respondemos: ¿Qué aprendí sobre la química de las emociones? ¿Cómo lo aprendí dialogando en grupo? ¿Para qué me sirve en mi comunidad para cuidar la salud emocional? ¿Qué dificultades tuve al hablar de emociones? Concluimos que comprender los neurotransmisores nos ayuda a valorar y cuidar nuestro bienestar emocional. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Biología-Geografía','SER','Valoramos el cuidado de nuestra salud emocional y la de los demás.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Biología-Geografía','SABER','Relacionamos la dopamina, la serotonina y la oxitocina con las emociones humanas.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Biología-Geografía','HACER','Elaboramos un mural que vincula emociones con sus neurotransmisores.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'La química que mueve las emociones.',
      'Dialogamos sobre la base química de nuestras emociones.',
      'cultural',6,'mixto','bs_0_10',4,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T1 · El impacto de las drogas y el alcohol en el sistema nervioso
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Biología-Geografía' AND grado='3°' AND trimestre=1
      AND titulo='El impacto de las drogas y el alcohol en el sistema nervioso';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Biología-Geografía','3°',1,
      'El impacto de las drogas y el alcohol en el sistema nervioso',
      'Estudia cómo el alcohol y otras drogas alteran la transmisión nerviosa y dañan el cerebro. Sirve para tomar decisiones responsables y prevenir adicciones en la juventud.',
      2, 6, 'Educación para la salud y la vida', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Biología-Geografía','Práctica','Partimos de realidades cercanas (el consumo de alcohol en fiestas, la presión del grupo, casos de adicción en el barrio) y nos preguntamos qué le hacen estas sustancias al cerebro. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Biología-Geografía','Teoría','Sistematizamos los EFECTOS EN EL SISTEMA NERVIOSO: el alcohol y las drogas que alteran los neurotransmisores, la sinapsis y las funciones cognitivas, generando dependencia y daño cerebral. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Biología-Geografía','Producción','Investigamos en fuentes de salud y elaboramos en grupos una campaña de prevención de adicciones que difundimos en la escuela y la comunidad. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Biología-Geografía','Valoración','Respondemos: ¿Qué aprendí sobre el efecto de las drogas en el cerebro? ¿Cómo lo aprendí investigando? ¿Para qué me sirve en mi comunidad para prevenir adicciones? ¿Qué dificultades tuve al buscar información confiable? Concluimos que cuidar el sistema nervioso nos permite decidir con libertad y salud. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Biología-Geografía','SER','Asumimos decisiones responsables frente al consumo de sustancias.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Biología-Geografía','SABER','Explicamos cómo el alcohol y las drogas alteran la transmisión nerviosa.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Biología-Geografía','HACER','Elaboramos una campaña de prevención de adicciones con datos confiables.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Cuidar el cerebro, decidir con libertad.',
      'Investigamos cómo las drogas dañan el sistema nervioso.',
      'investigativa',6,'tecnologicos','bs_0_10',4,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T1 · Los sistemas sensoriales: receptores y estímulos
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Biología-Geografía' AND grado='3°' AND trimestre=1
      AND titulo='Los sistemas sensoriales: receptores y estímulos';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Biología-Geografía','3°',1,
      'Los sistemas sensoriales: receptores y estímulos',
      'Analiza los receptores sensoriales que captan estímulos del medio y los transmiten al sistema nervioso. Sirve para comprender cómo percibimos el mundo y cuidar nuestros sentidos.',
      3, 6, 'Educación científica y tecnológica', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Biología-Geografía','Práctica','Partimos de experiencias directas (reconocer frutas locales con los ojos vendados, texturas de lana y piedra, aromas de hierbas) y observamos cómo captamos cada estímulo. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Biología-Geografía','Teoría','Sistematizamos los RECEPTORES SENSORIALES: mecanorreceptores del tacto y el oído, quimiorreceptores del gusto y el olfato, fotorreceptores de la vista y termorreceptores, que envían señales al cerebro. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Biología-Geografía','Producción','Construimos en grupos una estación de experimentos sensoriales con materiales naturales y explicamos qué receptor y estímulo interviene en cada prueba. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Biología-Geografía','Valoración','Respondemos: ¿Qué aprendí sobre los receptores sensoriales? ¿Cómo lo aprendí experimentando? ¿Para qué me sirve en mi comunidad para valorar los sentidos? ¿Qué dificultades tuve al clasificar los receptores? Concluimos que los receptores nos conectan con el mundo y merecen cuidado permanente. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Biología-Geografía','SER','Valoramos el cuidado de los sentidos como forma de conectarnos con el mundo.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Biología-Geografía','SABER','Clasificamos los receptores sensoriales según el estímulo que captan.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Biología-Geografía','HACER','Montamos una estación de experimentación sensorial con materiales naturales.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Receptores que captan el mundo.',
      'Creamos pruebas para explorar nuestros receptores sensoriales.',
      'creativa',6,'naturales','bs_0_10',5,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T1 · El órgano de la visión y el cuidado de los ojos
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Biología-Geografía' AND grado='3°' AND trimestre=1
      AND titulo='El órgano de la visión y el cuidado de los ojos';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Biología-Geografía','3°',1,
      'El órgano de la visión y el cuidado de los ojos',
      'Estudia la estructura del ojo y el proceso de la visión, junto a las medidas para cuidar la vista. Sirve para valorar la salud ocular frente a los riesgos de las pantallas y el entorno.',
      4, 6, 'Educación para la salud y la vida', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Biología-Geografía','Práctica','Partimos de situaciones cotidianas (ver borroso al leer, el cansancio ocular por el celular, el reflejo del sol en el altiplano) y nos preguntamos cómo funciona el ojo y cómo cuidarlo. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Biología-Geografía','Teoría','Sistematizamos EL OJO: la córnea, el cristalino y la retina con sus fotorreceptores, los conos y los bastones, que captan la luz y la envían por el nervio óptico al cerebro para formar la imagen. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Biología-Geografía','Producción','Construimos en grupos un modelo del ojo y una guía de hábitos de cuidado visual que difundimos en la comunidad educativa. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Biología-Geografía','Valoración','Respondemos: ¿Qué aprendí sobre el órgano de la visión? ¿Cómo lo aprendí construyendo el modelo? ¿Para qué me sirve en mi comunidad para cuidar la vista? ¿Qué dificultades tuve al ubicar las partes del ojo? Concluimos que conocer el ojo nos ayuda a proteger la visión frente a los riesgos cotidianos. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Biología-Geografía','SER','Asumimos hábitos de cuidado de la salud visual.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Biología-Geografía','SABER','Explicamos la estructura del ojo y el proceso de la visión.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Biología-Geografía','HACER','Construimos un modelo del ojo con una guía de cuidado visual.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Los ojos, ventana de la vida.',
      'Investigamos cómo vemos y cómo cuidar nuestros ojos.',
      'investigativa',6,'basicos','bs_0_10',5,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T2 · El sistema digestivo y la transformación de los alimentos
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Biología-Geografía' AND grado='3°' AND trimestre=2
      AND titulo='El sistema digestivo y la transformación de los alimentos';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Biología-Geografía','3°',2,
      'El sistema digestivo y la transformación de los alimentos',
      'Analiza los órganos del sistema digestivo y la transformación mecánica y química de los alimentos. Sirve para comprender cómo el cuerpo aprovecha los nutrientes de nuestra dieta.',
      1, 6, 'Educación en convivencia con la naturaleza y salud comunitaria', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Biología-Geografía','Práctica','Partimos de un plato típico de nuestra región (un plato paceño, una sopa de maní, chuño con queso) y seguimos qué le ocurre a cada bocado desde la boca hasta el intestino. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Biología-Geografía','Teoría','Sistematizamos el SISTEMA DIGESTIVO: boca, glándulas salivales, esófago, estómago, intestinos, hígado y páncreas, con la digestión mecánica y química que mediante la hidrólisis transforma los alimentos. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Biología-Geografía','Producción','Elaboramos en grupos una maqueta o una secuencia ilustrada del recorrido digestivo de un alimento local y lo explicamos al curso. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Biología-Geografía','Valoración','Respondemos: ¿Qué aprendí sobre el sistema digestivo? ¿Cómo lo aprendí siguiendo un alimento? ¿Para qué me sirve en mi comunidad para alimentarme mejor? ¿Qué dificultades tuve al ordenar los órganos? Concluimos que el sistema digestivo transforma los alimentos para que el cuerpo aproveche sus nutrientes. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Biología-Geografía','SER','Valoramos la alimentación saludable con productos de nuestra tierra.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Biología-Geografía','SABER','Explicamos los órganos digestivos y la transformación de los alimentos.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Biología-Geografía','HACER','Elaboramos una secuencia del recorrido digestivo de un alimento local.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Del plato a la célula.',
      'Producimos el recorrido del alimento por el cuerpo.',
      'productiva',6,'naturales','bs_0_10',5,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T2 · El sistema circulatorio humano y el corazón
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Biología-Geografía' AND grado='3°' AND trimestre=2
      AND titulo='El sistema circulatorio humano y el corazón';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Biología-Geografía','3°',2,
      'El sistema circulatorio humano y el corazón',
      'Estudia el corazón, los vasos sanguíneos y la circulación sistémica y pulmonar. Sirve para comprender cómo se transportan el oxígeno y los nutrientes por todo el cuerpo.',
      2, 6, 'Educación científica y tecnológica', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Biología-Geografía','Práctica','Partimos de sensaciones que percibimos (los latidos tras correr en la cancha, el pulso en la muñeca, el cansancio en la altura) y nos preguntamos cómo el corazón mueve la sangre. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Biología-Geografía','Teoría','Sistematizamos el SISTEMA CIRCULATORIO: el corazón con sus aurículas y ventrículos, las arterias, venas y capilares, y la circulación sistémica y pulmonar que reparte oxígeno y nutrientes. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Biología-Geografía','Producción','Construimos en grupos un modelo del corazón o un esquema de la circulación sanguínea y explicamos su recorrido al curso. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Biología-Geografía','Valoración','Respondemos: ¿Qué aprendí sobre el sistema circulatorio? ¿Cómo lo aprendí con el modelo? ¿Para qué me sirve en mi comunidad para cuidar el corazón? ¿Qué dificultades tuve al seguir la circulación? Concluimos que el corazón y los vasos sanguíneos transportan la vida por todo el cuerpo. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Biología-Geografía','SER','Asumimos hábitos que protegen la salud del corazón.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Biología-Geografía','SABER','Explicamos el corazón, los vasos y la circulación sistémica y pulmonar.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Biología-Geografía','HACER','Construimos un modelo del corazón o un esquema de la circulación.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'El motor que bombea la vida.',
      'Investigamos cómo el corazón hace circular la sangre.',
      'investigativa',6,'tecnologicos','bs_0_10',5,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T2 · La sangre: composición, grupos sanguíneos y donación
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Biología-Geografía' AND grado='3°' AND trimestre=2
      AND titulo='La sangre: composición, grupos sanguíneos y donación';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Biología-Geografía','3°',2,
      'La sangre: composición, grupos sanguíneos y donación',
      'Analiza los componentes de la sangre, los grupos sanguíneos ABO y el factor Rh, y la importancia de la donación. Sirve para valorar la sangre como recurso vital y promover la solidaridad.',
      3, 6, 'Educación para la salud y la vida', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Biología-Geografía','Práctica','Partimos de situaciones reales (una campaña de donación en el hospital, una transfusión a un familiar, la pregunta por nuestro grupo sanguíneo) y dialogamos sobre el valor de la sangre. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Biología-Geografía','Teoría','Sistematizamos LA SANGRE: el plasma, los glóbulos rojos con hemoglobina, los glóbulos blancos y las plaquetas, y los grupos sanguíneos ABO y el factor Rh, base de las transfusiones seguras. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Biología-Geografía','Producción','Elaboramos en grupos una campaña de sensibilización sobre la donación voluntaria de sangre y la difundimos en la comunidad educativa. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Biología-Geografía','Valoración','Respondemos: ¿Qué aprendí sobre la sangre y sus grupos? ¿Cómo lo aprendí dialogando y creando la campaña? ¿Para qué me sirve en mi comunidad para promover la donación? ¿Qué dificultades tuve al entender los grupos? Concluimos que conocer la sangre nos motiva a donarla y salvar vidas con solidaridad. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Biología-Geografía','SER','Asumimos una actitud solidaria hacia la donación voluntaria de sangre.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Biología-Geografía','SABER','Describimos los componentes de la sangre y los grupos sanguíneos ABO y Rh.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Biología-Geografía','HACER','Elaboramos una campaña de sensibilización sobre la donación de sangre.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Una gota que salva vidas.',
      'Reconocemos la sangre y el valor de donarla.',
      'cultural',6,'mixto','bs_0_10',6,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T2 · El sistema linfático y la defensa del organismo
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Biología-Geografía' AND grado='3°' AND trimestre=2
      AND titulo='El sistema linfático y la defensa del organismo';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Biología-Geografía','3°',2,
      'El sistema linfático y la defensa del organismo',
      'Estudia el sistema linfático, sus órganos y su papel en la defensa inmunológica. Sirve para comprender cómo el cuerpo se protege de las enfermedades y fortalecer la salud.',
      4, 6, 'Educación para la salud y la vida', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Biología-Geografía','Práctica','Partimos de experiencias de salud (los ganglios inflamados con una infección, la recuperación tras una gripe, las defensas bajas) y nos preguntamos cómo se defiende nuestro cuerpo. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Biología-Geografía','Teoría','Sistematizamos el SISTEMA LINFÁTICO: la linfa, los vasos linfáticos, los ganglios, el bazo y el timo, con los linfocitos que forman la defensa inmunológica frente a los agentes dañinos. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Biología-Geografía','Producción','Elaboramos en grupos una infografía o un modelo del sistema linfático y sus defensas, y lo compartimos explicando cómo cuidar la inmunidad. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Biología-Geografía','Valoración','Respondemos: ¿Qué aprendí sobre el sistema linfático? ¿Cómo lo aprendí creando el modelo? ¿Para qué me sirve en mi comunidad para fortalecer la salud? ¿Qué dificultades tuve al relacionar sus órganos? Concluimos que el sistema linfático defiende el organismo y merece hábitos que fortalezcan la inmunidad. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Biología-Geografía','SER','Valoramos los hábitos saludables que fortalecen nuestras defensas.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Biología-Geografía','SABER','Explicamos los órganos del sistema linfático y su función inmunológica.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Biología-Geografía','HACER','Elaboramos una infografía o modelo del sistema linfático y sus defensas.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'El ejército que defiende el cuerpo.',
      'Creamos un modelo de la defensa del organismo.',
      'creativa',6,'basicos','bs_0_10',6,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T2 · El sistema respiratorio y el intercambio de gases
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Biología-Geografía' AND grado='3°' AND trimestre=2
      AND titulo='El sistema respiratorio y el intercambio de gases';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Biología-Geografía','3°',2,
      'El sistema respiratorio y el intercambio de gases',
      'Analiza los órganos respiratorios y el intercambio de oxígeno y dióxido de carbono en los alvéolos. Sirve para valorar la respiración y cuidar la salud pulmonar en la altura.',
      1, 6, 'Educación para la salud y la vida', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Biología-Geografía','Práctica','Partimos de experiencias en la altura (el soroche al subir a La Paz, la falta de aire al correr, el humo que irrita) y nos preguntamos cómo entra y sale el aire de los pulmones. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Biología-Geografía','Teoría','Sistematizamos el SISTEMA RESPIRATORIO: fosas nasales, faringe, laringe, tráquea, bronquios y pulmones con sus alvéolos, donde se intercambian el oxígeno y el dióxido de carbono con la sangre. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Biología-Geografía','Producción','Construimos en grupos un modelo de la respiración con materiales sencillos y proponemos hábitos para cuidar los pulmones, socializándolos con la comunidad. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Biología-Geografía','Valoración','Respondemos: ¿Qué aprendí sobre el sistema respiratorio? ¿Cómo lo aprendí con el modelo? ¿Para qué me sirve en mi comunidad, donde vivimos en la altura? ¿Qué dificultades tuve al explicar el intercambio de gases? Concluimos que respirar bien y cuidar los pulmones es esencial para la vida. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Biología-Geografía','SER','Asumimos hábitos que protegen la salud de nuestros pulmones.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Biología-Geografía','SABER','Explicamos los órganos respiratorios y el intercambio de gases en los alvéolos.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Biología-Geografía','HACER','Construimos un modelo de la respiración con hábitos de cuidado pulmonar.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'El aire que da vida.',
      'Integramos cómo respiramos y cuidamos los pulmones.',
      'integrada',6,'mixto','bs_0_10',7,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T2 · El sistema excretor y urinario: los riñones
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Biología-Geografía' AND grado='3°' AND trimestre=2
      AND titulo='El sistema excretor y urinario: los riñones';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Biología-Geografía','3°',2,
      'El sistema excretor y urinario: los riñones',
      'Estudia el sistema urinario, la función de los riñones y la formación de la orina. Sirve para comprender cómo el cuerpo elimina desechos y mantiene el equilibrio interno.',
      2, 6, 'Educación científica y tecnológica', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Biología-Geografía','Práctica','Partimos de hechos cotidianos (la necesidad de tomar agua, el color de la orina, casos de cálculos o infección urinaria) y nos preguntamos cómo el cuerpo elimina lo que no necesita. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Biología-Geografía','Teoría','Sistematizamos el SISTEMA URINARIO: los riñones, los uréteres, la vejiga y la uretra, con la nefrona que filtra la sangre y forma la orina, para eliminar desechos y equilibrar los líquidos del cuerpo. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Biología-Geografía','Producción','Elaboramos en grupos un esquema del riñón y una guía de hidratación e higiene urinaria que difundimos en la comunidad educativa. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Biología-Geografía','Valoración','Respondemos: ¿Qué aprendí sobre el sistema urinario? ¿Cómo lo aprendí investigando? ¿Para qué me sirve en mi comunidad para prevenir infecciones? ¿Qué dificultades tuve al entender la nefrona? Concluimos que los riñones depuran la sangre y mantienen el equilibrio interno del cuerpo. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Biología-Geografía','SER','Asumimos hábitos de hidratación e higiene para cuidar el sistema urinario.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Biología-Geografía','SABER','Explicamos los órganos urinarios y la formación de la orina en la nefrona.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Biología-Geografía','HACER','Elaboramos un esquema del riñón con una guía de hidratación e higiene.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Los filtros que limpian el cuerpo.',
      'Investigamos cómo los riñones depuran la sangre.',
      'investigativa',6,'tecnologicos','bs_0_10',7,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T2 · El sistema circulatorio y respiratorio en los animales
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Biología-Geografía' AND grado='3°' AND trimestre=2
      AND titulo='El sistema circulatorio y respiratorio en los animales';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Biología-Geografía','3°',2,
      'El sistema circulatorio y respiratorio en los animales',
      'Compara la circulación abierta y cerrada y los tipos de respiración en los animales. Sirve para valorar la diversidad de estrategias vitales de la fauna boliviana.',
      3, 6, 'Educación en convivencia con la naturaleza y salud comunitaria', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Biología-Geografía','Práctica','Partimos de animales de nuestro entorno (un pez del río, un insecto, una lombriz, una llama) y jugamos a descubrir cómo cada uno transporta la sangre y toma el oxígeno. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Biología-Geografía','Teoría','Sistematizamos la FISIOLOGÍA COMPARADA: la circulación abierta de los invertebrados y la cerrada de los vertebrados, junto a las respiraciones traqueal, branquial, cutánea y pulmonar. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Biología-Geografía','Producción','Elaboramos en grupos un cuadro comparativo o un juego de cartas de especies bolivianas según su circulación y respiración, y lo compartimos con el curso. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Biología-Geografía','Valoración','Respondemos: ¿Qué aprendí sobre la circulación y respiración animal? ¿Cómo lo aprendí con el juego? ¿Para qué me sirve en mi comunidad para conocer la fauna? ¿Qué dificultades tuve al comparar especies? Concluimos que los animales cumplen sus funciones vitales con estrategias diversas y adaptadas a su medio. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Biología-Geografía','SER','Respetamos y valoramos la diversidad de la fauna de nuestro territorio.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Biología-Geografía','SABER','Comparamos la circulación y la respiración en invertebrados y vertebrados.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Biología-Geografía','HACER','Construimos un cuadro comparativo de especies según su circulación y respiración.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Distintas formas de respirar y circular.',
      'Comparamos cómo respiran y circulan los animales.',
      'ludica',6,'naturales','bs_0_10',8,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T2 · La excreción en los animales
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Biología-Geografía' AND grado='3°' AND trimestre=2
      AND titulo='La excreción en los animales';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Biología-Geografía','3°',2,
      'La excreción en los animales',
      'Analiza los mecanismos de excreción de los animales, desde los protonefridios hasta los tubos de Malpighi y los riñones. Sirve para comprender cómo la fauna elimina sus desechos.',
      4, 6, 'Educación científica y tecnológica', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Biología-Geografía','Práctica','Partimos de animales conocidos (un gusano plano, un insecto del Chaco, un pez del Titicaca, un mamífero) y nos preguntamos cómo cada uno elimina las sustancias de desecho. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Biología-Geografía','Teoría','Sistematizamos la EXCRECIÓN ANIMAL: los protonefridios de los gusanos planos, los tubos de Malpighi de los insectos y los riñones de los vertebrados, que eliminan los desechos del organismo. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Biología-Geografía','Producción','Elaboramos en grupos un esquema comparativo de los órganos excretores de distintos animales y lo exponemos con ejemplos de fauna local. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Biología-Geografía','Valoración','Respondemos: ¿Qué aprendí sobre la excreción animal? ¿Cómo lo aprendí comparando especies? ¿Para qué me sirve en mi comunidad para comprender la fauna? ¿Qué dificultades tuve al relacionar órgano y animal? Concluimos que cada grupo animal desarrolla estructuras propias para eliminar sus desechos. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Biología-Geografía','SER','Valoramos la diversidad de las estrategias de vida en el reino animal.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Biología-Geografía','SABER','Describimos los protonefridios, los tubos de Malpighi y los riñones como órganos excretores.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Biología-Geografía','HACER','Elaboramos un esquema comparativo de la excreción en distintos animales.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Cada animal limpia su cuerpo a su modo.',
      'Investigamos cómo eliminan desechos los animales.',
      'investigativa',6,'basicos','bs_0_10',8,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T3 · La geografía como ciencia y la biogeografía
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Biología-Geografía' AND grado='3°' AND trimestre=3
      AND titulo='La geografía como ciencia y la biogeografía';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Biología-Geografía','3°',3,
      'La geografía como ciencia y la biogeografía',
      'Presenta la geografía y sus ramas, con la biogeografía que estudia la distribución de los seres vivos. Sirve para comprender cómo la ciencia analiza el espacio y la vida en el territorio.',
      1, 6, 'Vida Tierra Territorio', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Biología-Geografía','Práctica','Partimos de la diversidad de nuestro país (el altiplano frío, los valles templados, la Amazonía cálida) y nos preguntamos qué ciencia estudia estos espacios y por qué la vida se distribuye así. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Biología-Geografía','Teoría','Sistematizamos la GEOGRAFÍA: la ciencia del espacio geográfico con sus ramas física y humana, y la biogeografía, que en la fitogeografía y la zoogeografía estudia la distribución de los seres vivos. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Biología-Geografía','Producción','Elaboramos en grupos un mapa temático de Bolivia que relaciona ambientes y seres vivos, y lo presentamos explicando la mirada biogeográfica. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Biología-Geografía','Valoración','Respondemos: ¿Qué aprendí sobre la geografía y la biogeografía? ¿Cómo lo aprendí elaborando el mapa? ¿Para qué me sirve en mi comunidad para entender mi territorio? ¿Qué dificultades tuve al relacionar ambiente y vida? Concluimos que la geografía estudia el espacio y la biogeografía explica cómo se distribuye la vida en él. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Biología-Geografía','SER','Valoramos la geografía como ciencia para comprender nuestro territorio.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Biología-Geografía','SABER','Explicamos las ramas de la geografía y el objeto de la biogeografía.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Biología-Geografía','HACER','Elaboramos un mapa temático que relaciona ambientes y seres vivos de Bolivia.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'La ciencia que estudia la Tierra y la vida.',
      'Investigamos qué estudian la geografía y la biogeografía.',
      'investigativa',6,'mixto','bs_0_10',9,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T3 · Las capas de la Tierra: atmósfera, hidrósfera y litósfera
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Biología-Geografía' AND grado='3°' AND trimestre=3
      AND titulo='Las capas de la Tierra: atmósfera, hidrósfera y litósfera';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Biología-Geografía','3°',3,
      'Las capas de la Tierra: atmósfera, hidrósfera y litósfera',
      'Estudia los componentes gaseoso, líquido y sólido de la Tierra y su interacción para sostener la vida. Sirve para comprender el sistema terrestre que hace posible la biósfera.',
      2, 6, 'Vida Tierra Territorio', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Biología-Geografía','Práctica','Partimos de elementos que vivimos cada día (el aire que respiramos, el agua del lago Titicaca, el suelo que pisamos) y nos preguntamos cómo se organizan las grandes capas de la Tierra. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Biología-Geografía','Teoría','Sistematizamos las CAPAS DE LA TIERRA: la atmósfera gaseosa con sus cinco capas y la capa de ozono, la hidrósfera de aguas saladas y dulces, y la litósfera sólida donde se desarrolla la vida. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Biología-Geografía','Producción','Elaboramos en grupos una maqueta o infografía de las capas terrestres y explicamos cómo interactúan para hacer posible la vida en la biósfera. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Biología-Geografía','Valoración','Respondemos: ¿Qué aprendí sobre las capas de la Tierra? ¿Cómo lo aprendí construyendo la maqueta? ¿Para qué me sirve en mi comunidad para valorar el ambiente? ¿Qué dificultades tuve al distinguir las capas? Concluimos que la atmósfera, la hidrósfera y la litósfera interactúan para hacer posible la vida. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Biología-Geografía','SER','Valoramos las capas de la Tierra como sostén de la vida.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Biología-Geografía','SABER','Caracterizamos la atmósfera, la hidrósfera y la litósfera y su interacción.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Biología-Geografía','HACER','Elaboramos una maqueta o infografía de las capas de la Tierra.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Las capas que sostienen la vida.',
      'Integramos cómo interactúan las capas de la Tierra.',
      'integrada',6,'tecnologicos','bs_0_10',9,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T3 · Las placas tectónicas y la dinámica de la Tierra
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Biología-Geografía' AND grado='3°' AND trimestre=3
      AND titulo='Las placas tectónicas y la dinámica de la Tierra';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Biología-Geografía','3°',3,
      'Las placas tectónicas y la dinámica de la Tierra',
      'Analiza la teoría de la tectónica de placas y los movimientos que forman relieves y provocan sismos. Sirve para comprender el origen de la cordillera y los riesgos geológicos.',
      3, 6, 'Educación científica y tecnológica', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Biología-Geografía','Práctica','Partimos de fenómenos conocidos (los sismos, el origen de la cordillera de los Andes, los volcanes como el Sajama) y nos preguntamos qué mueve y transforma la corteza terrestre. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Biología-Geografía','Teoría','Sistematizamos la TECTÓNICA DE PLACAS: la corteza fragmentada en bloques que se desplazan sobre el manto, con límites convergentes, divergentes y transformantes que forman relieves y generan sismos. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Biología-Geografía','Producción','Elaboramos en grupos un modelo del movimiento de las placas y explicamos cómo se formaron los Andes y por qué ocurren los sismos en nuestro territorio. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Biología-Geografía','Valoración','Respondemos: ¿Qué aprendí sobre las placas tectónicas? ¿Cómo lo aprendí con el modelo? ¿Para qué me sirve en mi comunidad para entender los sismos? ¿Qué dificultades tuve al representar los límites? Concluimos que el movimiento de las placas moldea el relieve y explica los sismos de nuestra región. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Biología-Geografía','SER','Asumimos conciencia sobre los riesgos geológicos de nuestro territorio.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Biología-Geografía','SABER','Explicamos la tectónica de placas y sus límites convergentes, divergentes y transformantes.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Biología-Geografía','HACER','Elaboramos un modelo del movimiento de las placas y sus efectos.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'La Tierra que se mueve bajo nuestros pies.',
      'Investigamos cómo las placas moldean la Tierra.',
      'investigativa',6,'mixto','bs_0_10',10,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T3 · La biósfera y la estructura interna de la Tierra
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Biología-Geografía' AND grado='3°' AND trimestre=3
      AND titulo='La biósfera y la estructura interna de la Tierra';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Biología-Geografía','3°',3,
      'La biósfera y la estructura interna de la Tierra',
      'Estudia la biósfera como conjunto de ecosistemas y las capas internas de la Tierra: corteza, manto y núcleo. Sirve para comprender la relación entre la vida y el interior del planeta.',
      4, 6, 'Vida Tierra Territorio', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Biología-Geografía','Práctica','Partimos de preguntas cotidianas (por qué hay aguas termales en Bolivia, qué hay bajo el suelo, dónde habita la vida) y nos preguntamos cómo es el interior de la Tierra. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Biología-Geografía','Teoría','Sistematizamos la ESTRUCTURA TERRESTRE: la corteza, el manto de rocas semisólidas y el núcleo de hierro y níquel, externo líquido e interno sólido, y la biósfera donde interactúan las capas y la vida. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Biología-Geografía','Producción','Construimos en grupos un modelo en corte de la Tierra que muestra sus capas internas y la biósfera, y lo exponemos al curso. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Biología-Geografía','Valoración','Respondemos: ¿Qué aprendí sobre el interior de la Tierra y la biósfera? ¿Cómo lo aprendí construyendo el modelo? ¿Para qué me sirve en mi comunidad para valorar el planeta? ¿Qué dificultades tuve al ordenar las capas? Concluimos que la biósfera surge de la interacción entre las capas de la Tierra y los seres vivos. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Biología-Geografía','SER','Valoramos la biósfera como resultado de la interacción entre la Tierra y la vida.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Biología-Geografía','SABER','Explicamos las capas internas de la Tierra y el concepto de biósfera.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Biología-Geografía','HACER','Construimos un modelo en corte de la Tierra con sus capas internas y la biósfera.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Del núcleo ardiente a la vida en la superficie.',
      'Creamos un modelo del interior de la Tierra y la biósfera.',
      'creativa',6,'basicos','bs_0_10',10,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T3 · El ciclo del carbono y del oxígeno
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Biología-Geografía' AND grado='3°' AND trimestre=3
      AND titulo='El ciclo del carbono y del oxígeno';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Biología-Geografía','3°',3,
      'El ciclo del carbono y del oxígeno',
      'Analiza la circulación del carbono y el oxígeno entre los seres vivos, la atmósfera y los océanos. Sirve para comprender el equilibrio gaseoso del planeta y los efectos de alterarlo.',
      1, 6, 'Educación en convivencia con la naturaleza y salud comunitaria', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Biología-Geografía','Práctica','Partimos de procesos observables (una planta al sol, la quema de leña, nuestra propia respiración) y nos preguntamos cómo el carbono y el oxígeno pasan de los seres vivos al aire y de vuelta. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Biología-Geografía','Teoría','Sistematizamos el CICLO DEL CARBONO Y EL OXÍGENO: la fotosíntesis que fija el CO2 en glucosa y libera oxígeno, y la respiración y la combustión de fósiles que devuelven el carbono a la atmósfera. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Biología-Geografía','Producción','Elaboramos en grupos un esquema del ciclo del carbono y el oxígeno aplicado a nuestro entorno y proponemos acciones para no alterarlo, socializándolas. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Biología-Geografía','Valoración','Respondemos: ¿Qué aprendí sobre el ciclo del carbono? ¿Cómo lo aprendí observando procesos? ¿Para qué me sirve en mi comunidad para cuidar el aire? ¿Qué dificultades tuve al esquematizar el ciclo? Concluimos que el carbono y el oxígeno se reciclan y que alterarlos rompe el equilibrio gaseoso del planeta. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Biología-Geografía','SER','Asumimos responsabilidad por el equilibrio gaseoso del planeta.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Biología-Geografía','SABER','Explicamos el ciclo del carbono y el oxígeno a través de la fotosíntesis y la respiración.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Biología-Geografía','HACER','Elaboramos un esquema del ciclo del carbono y el oxígeno con acciones de cuidado.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'El aire que se recicla sin cesar.',
      'Investigamos cómo circulan el carbono y el oxígeno.',
      'investigativa',6,'naturales','bs_0_10',11,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T3 · El ciclo del nitrógeno y la fertilidad del suelo
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Biología-Geografía' AND grado='3°' AND trimestre=3
      AND titulo='El ciclo del nitrógeno y la fertilidad del suelo';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Biología-Geografía','3°',3,
      'El ciclo del nitrógeno y la fertilidad del suelo',
      'Estudia las etapas del ciclo del nitrógeno y su papel en la fertilidad de los suelos agrícolas. Sirve para valorar el nitrógeno en la producción de alimentos de la comunidad.',
      2, 6, 'Educación en convivencia con la naturaleza y salud comunitaria', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Biología-Geografía','Práctica','Partimos de prácticas agrícolas andinas (la siembra de leguminosas como el haba y el tarwi, la rotación de cultivos, el abonado) y nos preguntamos cómo el suelo recupera su fertilidad. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Biología-Geografía','Teoría','Sistematizamos el CICLO DEL NITRÓGENO: la fijación por bacterias en las raíces de las leguminosas, la nitrificación, la asimilación, la amonificación y la desnitrificación que reciclan el nitrógeno. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Biología-Geografía','Producción','Instalamos en grupos una pequeña parcela o experimento con leguminosas y registramos su efecto en el suelo, compartiéndolo con la comunidad. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Biología-Geografía','Valoración','Respondemos: ¿Qué aprendí sobre el ciclo del nitrógeno? ¿Cómo lo aprendí experimentando con leguminosas? ¿Para qué me sirve en mi comunidad para mejorar el cultivo? ¿Qué dificultades tuve al seguir sus etapas? Concluimos que el ciclo del nitrógeno sostiene la fertilidad del suelo y la producción de alimentos. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Biología-Geografía','SER','Valoramos los saberes agrícolas que mantienen la fertilidad del suelo.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Biología-Geografía','SABER','Explicamos las etapas del ciclo del nitrógeno y su rol en la fertilidad del suelo.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Biología-Geografía','HACER','Instalamos un experimento con leguminosas registrando su efecto en el suelo.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'El nitrógeno que alimenta la tierra.',
      'Producimos saberes sobre el nitrógeno y el suelo fértil.',
      'productiva',6,'naturales','bs_0_10',11,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T3 · El ciclo hidrológico del agua
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Biología-Geografía' AND grado='3°' AND trimestre=3
      AND titulo='El ciclo hidrológico del agua';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Biología-Geografía','3°',3,
      'El ciclo hidrológico del agua',
      'Analiza el ciclo del agua a través de la evaporación, la condensación y la precipitación. Sirve para comprender la disponibilidad del agua y cuidar las cuencas de nuestro territorio.',
      3, 6, 'Vida Tierra Territorio', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Biología-Geografía','Práctica','Partimos de fenómenos que observamos (la lluvia y el granizo, la evaporación del lago Poopó, el deshielo de los nevados, los ríos que bajan a la Amazonía) y seguimos el viaje del agua. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Biología-Geografía','Teoría','Sistematizamos el CICLO HIDROLÓGICO: la evaporación por el calor del Sol, la condensación que forma las nubes y la precipitación como lluvia, granizo o nieve que devuelve el agua a la Tierra. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Biología-Geografía','Producción','Construimos en grupos una maqueta o un experimento del ciclo del agua y explicamos su importancia para las cuencas y la vida de la comunidad. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Biología-Geografía','Valoración','Respondemos: ¿Qué aprendí sobre el ciclo del agua? ¿Cómo lo aprendí con la maqueta? ¿Para qué me sirve en mi comunidad para cuidar el agua? ¿Qué dificultades tuve al representar sus fases? Concluimos que el agua realiza un viaje sin fin y que cuidar las cuencas asegura su disponibilidad para la vida. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Biología-Geografía','SER','Nos comprometemos con el cuidado del agua y de las cuencas de nuestro territorio.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Biología-Geografía','SABER','Explicamos las fases del ciclo hidrológico del agua.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Biología-Geografía','HACER','Construimos una maqueta o experimento del ciclo del agua.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'El viaje interminable del agua.',
      'Recreamos el recorrido del agua en la naturaleza.',
      'ludica',6,'naturales','bs_0_10',12,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T3 · Los ciclos del azufre y del fósforo
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Biología-Geografía' AND grado='3°' AND trimestre=3
      AND titulo='Los ciclos del azufre y del fósforo';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Biología-Geografía','3°',3,
      'Los ciclos del azufre y del fósforo',
      'Estudia los ciclos del azufre y del fósforo, esenciales para las proteínas, los huesos y los ácidos nucleicos, y su alteración humana. Sirve para comprender la lluvia ácida y la eutrofización.',
      4, 6, 'Educación en convivencia con la naturaleza y salud comunitaria', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Biología-Geografía','Práctica','Partimos de problemas ambientales conocidos (la lluvia ácida por la actividad industrial, la eutrofización de lagos por detergentes, el uso de fertilizantes) y nos preguntamos cómo circulan estos elementos. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Biología-Geografía','Teoría','Sistematizamos los CICLOS DEL AZUFRE Y EL FÓSFORO: el azufre que forma proteínas y genera lluvia ácida como dióxido de azufre, y el fósforo de huesos y ácidos nucleicos que en exceso causa eutrofización. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Biología-Geografía','Producción','Elaboramos en grupos una infografía de estos ciclos y sus alteraciones y proponemos acciones para reducir la lluvia ácida y la eutrofización, difundiéndolas en la comunidad. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Biología-Geografía','Valoración','Respondemos: ¿Qué aprendí sobre los ciclos del azufre y el fósforo? ¿Cómo lo aprendí analizando problemas reales? ¿Para qué me sirve en mi comunidad para cuidar el agua y el aire? ¿Qué dificultades tuve al relacionar los ciclos con sus efectos? Concluimos que estos elementos son vitales y que su exceso, por la acción humana, altera el equilibrio ambiental. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Biología-Geografía','SER','Asumimos responsabilidad frente a las alteraciones de los ciclos naturales.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Biología-Geografía','SABER','Explicamos los ciclos del azufre y el fósforo y sus alteraciones humanas.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Biología-Geografía','HACER','Elaboramos una infografía de estos ciclos con acciones frente a la lluvia ácida y la eutrofización.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Elementos que la vida necesita y recicla.',
      'Analizamos los ciclos del azufre y el fósforo y sus riesgos.',
      'integrada',6,'mixto','bs_0_10',12,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;
