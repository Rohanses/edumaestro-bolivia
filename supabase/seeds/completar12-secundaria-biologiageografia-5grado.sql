-- ════════════════════════════════════════════════════════════════════
-- AMPLIACIÓN — Secundaria · Biología-Geografía · 5° · T1/T2/T3 (+24 temas oficiales)
-- ════════════════════════════════════════════════════════════════════
-- FUENTE OFICIAL: Texto de aprendizaje 2025 (Biología-Geografía, 5° Secundaria).
-- Patrón idempotente: cada bloque crea el contenido solo si no existe y su
-- secuencia solo si el contenido no tiene una. Re-ejecutar es seguro.
-- ⚠️ semana_sugerida = posición 1-4 dentro del PDC (CHECK), NO semana del trimestre.
-- ════════════════════════════════════════════════════════════════════

-- ──────────────────────────────────────────────────────────
-- T1 · La célula, unidad de la vida, y sus tipos
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Biología-Geografía' AND grado='5°' AND trimestre=1
      AND titulo='La célula, unidad de la vida, y sus tipos';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Biología-Geografía','5°',1,
      'La célula, unidad de la vida, y sus tipos',
      'Estudia la célula como unidad básica, anatómica, fisiológica y genética de la vida, y su clasificación en procariota y eucariota, animal y vegetal. Sirve para comprender de qué está formado todo ser vivo del entorno.',
      1, 6, 'Educación en convivencia con la Madre Tierra y salud comunitaria', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Biología-Geografía','Práctica','Partimos de la vida que nos rodea (el moho del pan guardado, las bacterias del yogur casero, las células de la cebolla y de nuestra mejilla) y nos preguntamos de qué unidad mínima están hechos todos los seres vivos. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Biología-Geografía','Teoría','Sistematizamos la CÉLULA: la unidad básica, anatómica, fisiológica y genética de la vida, sus tipos procariota y eucariota y las células animal y vegetal, para comprender cómo se organiza lo vivo. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Biología-Geografía','Producción','Elaboramos en grupos un cuadro comparativo y láminas con observaciones al microscopio que distinguen la célula procariota de la eucariota, y las exponemos al curso. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Biología-Geografía','Valoración','Respondemos: ¿Qué aprendí sobre la célula? ¿Cómo lo aprendí observando al microscopio? ¿Para qué me sirve en mi comunidad para comprender la vida? ¿Qué dificultades tuve al clasificar las células? Concluimos que toda forma de vida se organiza a partir de la célula. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Biología-Geografía','SER','Valora la célula como unidad que sostiene toda forma de vida.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Biología-Geografía','SABER','Explica la célula y su clasificación en procariota y eucariota.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Biología-Geografía','HACER','Elabora un cuadro comparativo entre la célula procariota y la eucariota.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'La pequeña unidad que forma toda la vida.',
      'Investigamos la célula y sus tipos con el microscopio.',
      'investigativa',6,'tecnologicos','bs_0_10',2,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T1 · La membrana, el núcleo y los organelos celulares
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Biología-Geografía' AND grado='5°' AND trimestre=1
      AND titulo='La membrana, el núcleo y los organelos celulares';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Biología-Geografía','5°',1,
      'La membrana, el núcleo y los organelos celulares',
      'Analiza la membrana celular, el núcleo y los organelos, con la estructura y función de cada uno. Sirve para comprender cómo la célula regula sus funciones y protege la información genética.',
      2, 6, 'Educación para la producción', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Biología-Geografía','Práctica','Partimos de comparaciones cercanas (la célula como una pequeña fábrica o comunidad, la membrana como una puerta que controla el paso, el núcleo como el centro de decisiones) y exploramos su interior. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Biología-Geografía','Teoría','Sistematizamos la ESTRUCTURA CELULAR: la membrana que regula el paso de sustancias, el núcleo con la cromatina que guarda el ADN, y organelos como mitocondrias, ribosomas y aparato de Golgi, cada uno con su función. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Biología-Geografía','Producción','Construimos en grupos un modelo tridimensional de la célula con materiales reutilizables, rotulando la membrana, el núcleo y los organelos, y lo exponemos al curso. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Biología-Geografía','Valoración','Respondemos: ¿Qué aprendí sobre la membrana y los organelos? ¿Cómo lo aprendí con el modelo celular? ¿Para qué me sirve en mi comunidad para entender el funcionamiento del cuerpo? ¿Qué dificultades tuve al ubicar los organelos? Concluimos que cada estructura celular cumple una función vital. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Biología-Geografía','SER','Valora la organización interna de la célula como base de la vida.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Biología-Geografía','SABER','Explica la estructura y función de la membrana, el núcleo y los organelos.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Biología-Geografía','HACER','Construye un modelo tridimensional rotulado de la célula.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Cada organelo, una función para la vida.',
      'Comprendemos la estructura interna y las funciones de la célula.',
      'integrada',6,'mixto','bs_0_10',2,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T1 · La reproducción asexual y la continuidad de la vida
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Biología-Geografía' AND grado='5°' AND trimestre=1
      AND titulo='La reproducción asexual y la continuidad de la vida';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Biología-Geografía','5°',1,
      'La reproducción asexual y la continuidad de la vida',
      'Aborda la reproducción asexual y sus formas de bipartición, esporulación, gemación y fragmentación. Sirve para comprender cómo muchos seres vivos perpetúan su especie a partir de un solo progenitor.',
      3, 6, 'Educación en convivencia con la Madre Tierra y salud comunitaria', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Biología-Geografía','Práctica','Partimos de seres de nuestro entorno que se multiplican sin pareja (el moho de la humita guardada, las levaduras de la chicha, las lombrices de tierra que se regeneran) y observamos cómo dan origen a nuevos individuos. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Biología-Geografía','Teoría','Sistematizamos la REPRODUCCIÓN ASEXUAL: sus formas de bipartición, esporulación, gemación y fragmentación, que a partir de un solo progenitor originan individuos idénticos, para comprender la continuidad de la vida. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Biología-Geografía','Producción','Elaboramos en grupos un juego de tarjetas o un mural que asocia cada tipo de reproducción asexual con organismos reales, y lo compartimos jugando con el curso. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Biología-Geografía','Valoración','Respondemos: ¿Qué aprendí sobre la reproducción asexual? ¿Cómo lo aprendí con el juego de tarjetas? ¿Para qué me sirve en mi comunidad para entender la multiplicación de la vida? ¿Qué dificultades tuve al distinguir sus tipos? Concluimos que la vida se perpetúa por diversos caminos, incluso a partir de un solo progenitor. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Biología-Geografía','SER','Valora la reproducción asexual como una estrategia de continuidad de la vida.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Biología-Geografía','SABER','Distingue los tipos de reproducción asexual y sus ejemplos.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Biología-Geografía','HACER','Elabora un juego de tarjetas sobre las formas de reproducción asexual.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'La vida se multiplica de muchas maneras.',
      'Exploramos las formas de reproducción asexual jugando.',
      'ludica',6,'basicos','bs_0_10',3,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T1 · El ciclo celular y la mitosis
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Biología-Geografía' AND grado='5°' AND trimestre=1
      AND titulo='El ciclo celular y la mitosis';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Biología-Geografía','5°',1,
      'El ciclo celular y la mitosis',
      'Estudia el ciclo celular y la mitosis, con sus fases y el reparto de los cromosomas. Sirve para comprender cómo el cuerpo renueva sus tejidos y repara las células dañadas.',
      4, 6, 'Educación para la convivencia con valores sociocomunitarios', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Biología-Geografía','Práctica','Partimos de hechos cotidianos (la cicatrización de una herida al jugar, el crecimiento de las uñas y el cabello, la renovación de la piel) y nos preguntamos cómo el cuerpo fabrica células nuevas iguales. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Biología-Geografía','Teoría','Sistematizamos el CICLO CELULAR: sus fases de interfase (G1, S y G2), mitosis y citocinesis, por las cuales una célula madre diploide origina dos células hijas idénticas, para renovar los tejidos. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Biología-Geografía','Producción','Construimos en grupos una secuencia ilustrada o un modelo con plastilina de las fases de la mitosis, y la presentamos explicando el reparto de los cromosomas. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Biología-Geografía','Valoración','Respondemos: ¿Qué aprendí sobre el ciclo celular y la mitosis? ¿Cómo lo aprendí construyendo el modelo? ¿Para qué me sirve en mi comunidad para comprender la renovación del cuerpo? ¿Qué dificultades tuve al ordenar las fases? Concluimos que la mitosis renueva nuestros tejidos con células idénticas. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Biología-Geografía','SER','Valora la renovación celular como parte del cuidado de la salud.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Biología-Geografía','SABER','Explica las fases del ciclo celular y de la mitosis.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Biología-Geografía','HACER','Construye una secuencia ilustrada de las fases de la mitosis.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Células nuevas que renuevan el cuerpo.',
      'Comprendemos el ciclo celular y las fases de la mitosis.',
      'creativa',6,'basicos','bs_0_10',3,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T1 · La meiosis y la gametogénesis
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Biología-Geografía' AND grado='5°' AND trimestre=1
      AND titulo='La meiosis y la gametogénesis';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Biología-Geografía','5°',1,
      'La meiosis y la gametogénesis',
      'Analiza la meiosis y la gametogénesis, con la espermatogénesis y la ovogénesis. Sirve para comprender el origen de los gametos y el aporte equitativo de ambos progenitores en la herencia.',
      1, 6, 'Educación para la despatriarcalización', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Biología-Geografía','Práctica','Partimos de la herencia que observamos en las familias (los rasgos que una hija o un hijo recibe por igual del padre y de la madre) y nos preguntamos cómo se forman los óvulos y los espermatozoides que los transmiten. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Biología-Geografía','Teoría','Sistematizamos la MEIOSIS y la GAMETOGÉNESIS: la división que reduce a 23 los cromosomas y forma gametos por espermatogénesis y ovogénesis, donde ambos sexos aportan la mitad del material genético. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Biología-Geografía','Producción','Elaboramos en grupos un esquema comparativo de la espermatogénesis y la ovogénesis, y lo exponemos reconociendo el aporte equitativo de ambos progenitores. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Biología-Geografía','Valoración','Respondemos: ¿Qué aprendí sobre la meiosis y la gametogénesis? ¿Cómo lo aprendí con el esquema comparativo? ¿Para qué me sirve en mi comunidad para comprender la herencia? ¿Qué dificultades tuve al comparar ambos procesos? Concluimos que la madre y el padre aportan por igual el material genético de una nueva vida. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Biología-Geografía','SER','Valora el aporte equitativo de la madre y el padre en la herencia.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Biología-Geografía','SABER','Explica la meiosis y la gametogénesis en ambos sexos.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Biología-Geografía','HACER','Elabora un esquema comparativo de la espermatogénesis y la ovogénesis.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'El origen equitativo de una nueva vida.',
      'Investigamos la meiosis y la formación de los gametos.',
      'investigativa',6,'tecnologicos','bs_0_10',3,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T1 · La expresión génica: del ADN a las proteínas
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Biología-Geografía' AND grado='5°' AND trimestre=1
      AND titulo='La expresión génica: del ADN a las proteínas';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Biología-Geografía','5°',1,
      'La expresión génica: del ADN a las proteínas',
      'Presenta la expresión génica en sus fases de transcripción y traducción. Sirve para comprender cómo la información del ADN se convierte en las proteínas y los rasgos del organismo.',
      2, 6, 'Educación para la producción', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Biología-Geografía','Práctica','Partimos de rasgos heredados que reconocemos en nosotros (el color de los ojos, la forma del cabello, el tono de la piel) y nos preguntamos cómo la información del ADN se convierte en características del cuerpo. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Biología-Geografía','Teoría','Sistematizamos la EXPRESIÓN GÉNICA: la lectura del código genético en dos fases, la transcripción del ADN a ARN y la traducción del ARN a proteínas, para comprender cómo se fabrica lo que la célula necesita. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Biología-Geografía','Producción','Elaboramos en grupos un friso o una infografía que representa el paso del ADN al ARN y a las proteínas, y lo compartimos explicando la síntesis de proteínas. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Biología-Geografía','Valoración','Respondemos: ¿Qué aprendí sobre la expresión génica? ¿Cómo lo aprendí con la infografía? ¿Para qué me sirve en mi comunidad para entender los rasgos heredados? ¿Qué dificultades tuve al explicar la transcripción y la traducción? Concluimos que el ADN se expresa en proteínas que dan forma a la vida. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Biología-Geografía','SER','Valora la información genética como base de la vida y su diversidad.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Biología-Geografía','SABER','Explica la expresión génica en sus fases de transcripción y traducción.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Biología-Geografía','HACER','Elabora una infografía del paso del ADN al ARN y a las proteínas.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Del ADN a las proteínas de la vida.',
      'Comprendemos cómo se expresa la información genética.',
      'integrada',6,'tecnologicos','bs_0_10',4,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T1 · El metabolismo celular: anabolismo y catabolismo
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Biología-Geografía' AND grado='5°' AND trimestre=1
      AND titulo='El metabolismo celular: anabolismo y catabolismo';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Biología-Geografía','5°',1,
      'El metabolismo celular: anabolismo y catabolismo',
      'Estudia el metabolismo celular en sus rutas de anabolismo y catabolismo, con el papel de las enzimas y el ATP. Sirve para comprender cómo la célula obtiene y utiliza la energía de los alimentos.',
      3, 6, 'Educación para la producción', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Biología-Geografía','Práctica','Partimos de la energía que gastamos a diario (el trote en la cancha, cargar la cosecha, el caramelo que nos reanima tras el esfuerzo) y observamos cómo la célula obtiene y transforma la energía de los alimentos. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Biología-Geografía','Teoría','Sistematizamos el METABOLISMO CELULAR: sus rutas de anabolismo, que construye moléculas y almacena energía, y catabolismo, que las degrada para liberarla, con las enzimas y el ATP como protagonistas. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Biología-Geografía','Producción','Elaboramos en grupos un organizador gráfico que contrasta el anabolismo y el catabolismo con ejemplos, y lo presentamos explicando el papel del ATP. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Biología-Geografía','Valoración','Respondemos: ¿Qué aprendí sobre el metabolismo celular? ¿Cómo lo aprendí con el organizador gráfico? ¿Para qué me sirve en mi comunidad para cuidar mi energía y alimentación? ¿Qué dificultades tuve al distinguir anabolismo y catabolismo? Concluimos que la célula construye y degrada moléculas para sostener la vida. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Biología-Geografía','SER','Valora la alimentación como fuente de energía para la vida celular.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Biología-Geografía','SABER','Explica el anabolismo, el catabolismo y el papel del ATP.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Biología-Geografía','HACER','Elabora un organizador gráfico que contrasta anabolismo y catabolismo.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'La energía que sostiene a la célula.',
      'Producimos ideas sobre el anabolismo y el catabolismo.',
      'productiva',6,'mixto','bs_0_10',4,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T1 · La fotosíntesis y la respiración celular
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Biología-Geografía' AND grado='5°' AND trimestre=1
      AND titulo='La fotosíntesis y la respiración celular';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Biología-Geografía','5°',1,
      'La fotosíntesis y la respiración celular',
      'Analiza la fotosíntesis y la respiración celular como procesos que transforman la energía. Sirve para valorar el papel de las plantas en la producción de alimento y oxígeno para la vida.',
      4, 6, 'Educación en convivencia con la Madre Tierra y salud comunitaria', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Biología-Geografía','Práctica','Partimos de la vida vegetal que nos alimenta y nos da aire (el maizal, la totora del lago, los árboles de los Yungas) y nos preguntamos cómo las plantas fabrican su alimento y renuevan el oxígeno que respiramos. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Biología-Geografía','Teoría','Sistematizamos la FOTOSÍNTESIS y la RESPIRACIÓN CELULAR: la primera capta la energía solar con la clorofila para producir glucosa y oxígeno, y la segunda degrada la glucosa para liberar energía, agua y dióxido de carbono. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Biología-Geografía','Producción','Elaboramos en grupos un esquema o una experiencia con plantas que representa el intercambio entre la fotosíntesis y la respiración, y lo compartimos valorando su papel en la Madre Tierra. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Biología-Geografía','Valoración','Respondemos: ¿Qué aprendí sobre la fotosíntesis y la respiración celular? ¿Cómo lo aprendí con la experiencia con plantas? ¿Para qué me sirve en mi comunidad para valorar los vegetales? ¿Qué dificultades tuve al relacionar ambos procesos? Concluimos que las plantas sostienen la vida y el aire que compartimos con la Madre Tierra. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Biología-Geografía','SER','Valora a las plantas como fuente de alimento y oxígeno para la vida.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Biología-Geografía','SABER','Explica la fotosíntesis y la respiración celular y su relación.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Biología-Geografía','HACER','Elabora un esquema del intercambio entre fotosíntesis y respiración.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Las plantas fabrican vida y aire.',
      'Valoramos la fotosíntesis y la respiración celular.',
      'cultural',6,'naturales','bs_0_10',4,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T2 · El aparato reproductor humano: anatomía y fisiología
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Biología-Geografía' AND grado='5°' AND trimestre=2
      AND titulo='El aparato reproductor humano: anatomía y fisiología';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Biología-Geografía','5°',2,
      'El aparato reproductor humano: anatomía y fisiología',
      'Estudia la anatomía y fisiología del aparato reproductor femenino y masculino. Sirve para conocer el cuerpo con respeto y asumir una sexualidad responsable en la adolescencia.',
      1, 6, 'Educación para la despatriarcalización', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Biología-Geografía','Práctica','Partimos de los cambios que vivimos en la adolescencia y de las preguntas que surgen con respeto en nuestras familias y comunidades, y buscamos conocer con seriedad el aparato reproductor femenino y masculino. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Biología-Geografía','Teoría','Sistematizamos el APARATO REPRODUCTOR HUMANO: los órganos femeninos (ovarios, trompas, útero, vagina) y masculinos (testículos, epidídimo, conductos, pene) y sus funciones, para comprender la reproducción con responsabilidad. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Biología-Geografía','Producción','Elaboramos en grupos esquemas rotulados del aparato reproductor femenino y masculino, y los exponemos con lenguaje científico y respeto mutuo. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Biología-Geografía','Valoración','Respondemos: ¿Qué aprendí sobre el aparato reproductor humano? ¿Cómo lo aprendí con los esquemas? ¿Para qué me sirve en mi comunidad para cuidar mi cuerpo con responsabilidad? ¿Qué dificultades tuve al nombrar los órganos? Concluimos que conocer nuestro cuerpo con respeto es la base de una sexualidad responsable. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Biología-Geografía','SER','Asume con respeto y equidad el conocimiento del propio cuerpo.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Biología-Geografía','SABER','Explica la anatomía y fisiología del aparato reproductor humano.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Biología-Geografía','HACER','Elabora esquemas rotulados del aparato reproductor femenino y masculino.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Conocer el cuerpo con respeto.',
      'Investigamos el aparato reproductor humano.',
      'investigativa',6,'mixto','bs_0_10',5,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T2 · La fecundación y el desarrollo embrionario y fetal
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Biología-Geografía' AND grado='5°' AND trimestre=2
      AND titulo='La fecundación y el desarrollo embrionario y fetal';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Biología-Geografía','5°',2,
      'La fecundación y el desarrollo embrionario y fetal',
      'Aborda la fecundación y el desarrollo embrionario y fetal hasta el nacimiento. Sirve para comprender y valorar el proceso por el cual se forma una nueva vida.',
      2, 6, 'Educación para la convivencia con valores sociocomunitarios', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Biología-Geografía','Práctica','Partimos del asombro ante el inicio de una vida (el embarazo de una madre de la comunidad, las ecografías de control, el nacimiento de un hermano) y nos preguntamos cómo se forma un nuevo ser a partir de una célula. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Biología-Geografía','Teoría','Sistematizamos la FECUNDACIÓN y el DESARROLLO EMBRIONARIO Y FETAL: la unión del óvulo y el espermatozoide, la formación del cigoto y las etapas del embrión y el feto hasta el nacimiento. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Biología-Geografía','Producción','Elaboramos en grupos una línea de tiempo ilustrada del desarrollo embrionario y fetal, y la presentamos valorando el cuidado de la vida desde su inicio. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Biología-Geografía','Valoración','Respondemos: ¿Qué aprendí sobre la fecundación y el desarrollo? ¿Cómo lo aprendí con la línea de tiempo? ¿Para qué me sirve en mi comunidad para valorar el inicio de la vida? ¿Qué dificultades tuve al ordenar las etapas? Concluimos que una nueva vida se forma paso a paso desde una sola célula. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Biología-Geografía','SER','Valora el proceso de formación de una nueva vida.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Biología-Geografía','SABER','Explica la fecundación y las etapas del desarrollo embrionario y fetal.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Biología-Geografía','HACER','Elabora una línea de tiempo del desarrollo embrionario y fetal.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'De una célula a una nueva vida.',
      'Comprendemos la fecundación y el desarrollo humano.',
      'integrada',6,'tecnologicos','bs_0_10',5,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T2 · El embarazo, el parto y los cuidados prenatales
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Biología-Geografía' AND grado='5°' AND trimestre=2
      AND titulo='El embarazo, el parto y los cuidados prenatales';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Biología-Geografía','5°',2,
      'El embarazo, el parto y los cuidados prenatales',
      'Estudia el embarazo, el parto y los cuidados prenatales, junto a la detección de riesgos. Sirve para proteger la salud de la madre gestante y del recién nacido en la comunidad.',
      3, 6, 'Educación para la despatriarcalización', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Biología-Geografía','Práctica','Partimos de saberes de nuestra comunidad sobre la gestación (los controles en la posta, la alimentación de la embarazada, el acompañamiento de la partera y de la familia) y reflexionamos sobre el cuidado de la madre y del bebé. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Biología-Geografía','Teoría','Sistematizamos el EMBARAZO y el PARTO: las etapas de la gestación, el proceso del parto, la nutrición y los controles prenatales, y la detección oportuna de riesgos, para proteger la salud materna y del recién nacido. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Biología-Geografía','Producción','Elaboramos en grupos una cartilla de cuidados prenatales que combina la ciencia y los saberes locales, y la difundimos en la comunidad educativa. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Biología-Geografía','Valoración','Respondemos: ¿Qué aprendí sobre el embarazo y el parto? ¿Cómo lo aprendí elaborando la cartilla? ¿Para qué me sirve en mi comunidad para acompañar a las gestantes? ¿Qué dificultades tuve al integrar la ciencia y los saberes locales? Concluimos que el cuidado prenatal protege la vida de la madre y del bebé. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Biología-Geografía','SER','Valora el cuidado compartido de la madre gestante y del recién nacido.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Biología-Geografía','SABER','Explica las etapas del embarazo, el parto y los cuidados prenatales.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Biología-Geografía','HACER','Elabora una cartilla de cuidados prenatales para la comunidad.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Cuidar la vida desde la gestación.',
      'Reflexionamos sobre el embarazo, el parto y sus cuidados.',
      'cultural',6,'mixto','bs_0_10',6,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T2 · Prevención del cáncer de los órganos sexuales
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Biología-Geografía' AND grado='5°' AND trimestre=2
      AND titulo='Prevención del cáncer de los órganos sexuales';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Biología-Geografía','5°',2,
      'Prevención del cáncer de los órganos sexuales',
      'Analiza el cáncer de mama, de cuello uterino y de próstata, sus factores de riesgo y su prevención. Sirve para promover la detección temprana y el autocuidado en la comunidad.',
      4, 6, 'Educación para la convivencia con valores sociocomunitarios', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Biología-Geografía','Práctica','Partimos de casos cercanos que preocupan a nuestras familias (el cáncer de cuello uterino, de mama y de próstata en la región) y nos preguntamos cómo detectarlos a tiempo y prevenirlos. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Biología-Geografía','Teoría','Sistematizamos las ENFERMEDADES DE LOS ÓRGANOS SEXUALES: el cáncer de mama, de cuello uterino y de próstata, sus factores de riesgo, los signos de alerta y la importancia del autocuidado y los controles médicos. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Biología-Geografía','Producción','Elaboramos en grupos una campaña de prevención con recomendaciones de detección temprana (Papanicolaou, autoexamen, controles médicos), y la difundimos en la escuela y las familias. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Biología-Geografía','Valoración','Respondemos: ¿Qué aprendí sobre el cáncer de los órganos sexuales? ¿Cómo lo aprendí investigando casos? ¿Para qué me sirve en mi comunidad para prevenirlo? ¿Qué dificultades tuve al reconocer los signos de alerta? Concluimos que la detección temprana y el autocuidado salvan vidas. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Biología-Geografía','SER','Se compromete con la prevención y el autocuidado de la salud.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Biología-Geografía','SABER','Identifica los factores de riesgo y la prevención del cáncer de órganos sexuales.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Biología-Geografía','HACER','Elabora una campaña de prevención y detección temprana del cáncer.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Prevenir a tiempo salva vidas.',
      'Investigamos la prevención del cáncer de órganos sexuales.',
      'investigativa',6,'tecnologicos','bs_0_10',6,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T2 · Las infecciones de transmisión sexual y el VIH
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Biología-Geografía' AND grado='5°' AND trimestre=2
      AND titulo='Las infecciones de transmisión sexual y el VIH';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Biología-Geografía','5°',2,
      'Las infecciones de transmisión sexual y el VIH',
      'Aborda las infecciones de transmisión sexual y el VIH, sus formas de transmisión y prevención. Sirve para promover decisiones informadas y responsables en la adolescencia.',
      1, 6, 'Educación para la convivencia con valores sociocomunitarios', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Biología-Geografía','Práctica','Partimos de la información y los mitos que circulan entre adolescentes sobre las infecciones de transmisión sexual y el VIH, y buscamos conocer con datos serios cómo se transmiten y cómo se previenen. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Biología-Geografía','Teoría','Sistematizamos las INFECCIONES DE TRANSMISIÓN SEXUAL: sus tipos, formas de transmisión, síntomas y prevención, con énfasis en el VIH y el sida, para promover decisiones informadas y responsables. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Biología-Geografía','Producción','Elaboramos en grupos material informativo que desmiente mitos y explica la prevención de las ITS y el VIH, y lo compartimos en una feria de salud. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Biología-Geografía','Valoración','Respondemos: ¿Qué aprendí sobre las ITS y el VIH? ¿Cómo lo aprendí elaborando el material informativo? ¿Para qué me sirve en mi comunidad para prevenirlas? ¿Qué dificultades tuve al separar los mitos de los hechos? Concluimos que la información seria y las decisiones responsables previenen las infecciones. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Biología-Geografía','SER','Asume actitudes responsables para prevenir las infecciones de transmisión sexual.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Biología-Geografía','SABER','Explica las formas de transmisión y prevención de las ITS y el VIH.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Biología-Geografía','HACER','Elabora material informativo de prevención de las ITS y el VIH.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Información seria para decidir bien.',
      'Investigamos las ITS y el VIH y su prevención.',
      'integrada',6,'tecnologicos','bs_0_10',7,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T2 · Sexualidad integral, prevención y decisiones responsables
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Biología-Geografía' AND grado='5°' AND trimestre=2
      AND titulo='Sexualidad integral, prevención y decisiones responsables';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Biología-Geografía','5°',2,
      'Sexualidad integral, prevención y decisiones responsables',
      'Reflexiona sobre la sexualidad integral, la gestión de emociones, las medidas de prevención y la despatriarcalización de los roles. Sirve para tomar decisiones libres y responsables que cuiden el proyecto de vida.',
      2, 6, 'Educación para la despatriarcalización', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Biología-Geografía','Práctica','Partimos de las presiones y decisiones que enfrentamos en la adolescencia (la presión de grupo, los roles impuestos a varones y mujeres, el proyecto de vida) y dialogamos sobre una sexualidad responsable y libre de violencia. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Biología-Geografía','Teoría','Sistematizamos la SEXUALIDAD INTEGRAL: la gestión de las emociones, la toma de decisiones libres e informadas, las medidas de prevención y planificación familiar, y la despatriarcalización de los roles, para cuidar el proyecto de vida. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Biología-Geografía','Producción','Elaboramos en grupos un mural o un compromiso comunitario sobre decisiones responsables y equidad de género, y lo socializamos con respeto en el curso. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Biología-Geografía','Valoración','Respondemos: ¿Qué aprendí sobre la sexualidad integral? ¿Cómo lo aprendí dialogando en grupo? ¿Para qué me sirve en mi comunidad para decidir con libertad y respeto? ¿Qué dificultades tuve al hablar de emociones y roles? Concluimos que una sexualidad responsable y equitativa cuida nuestro proyecto de vida. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Biología-Geografía','SER','Asume decisiones responsables y relaciones equitativas en su sexualidad.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Biología-Geografía','SABER','Comprende las medidas de prevención y la toma de decisiones informadas.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Biología-Geografía','HACER','Elabora un mural sobre decisiones responsables y equidad de género.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Decidir con libertad y respeto.',
      'Dialogamos sobre la sexualidad integral y responsable.',
      'cultural',6,'basicos','bs_0_10',7,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T2 · Los tejidos vegetales y la organización de la planta
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Biología-Geografía' AND grado='5°' AND trimestre=2
      AND titulo='Los tejidos vegetales y la organización de la planta';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Biología-Geografía','5°',2,
      'Los tejidos vegetales y la organización de la planta',
      'Estudia los tejidos vegetales y la organización del cuerpo de la planta en sistemas aéreo y subterráneo. Sirve para comprender cómo las plantas se estructuran para vivir y producir.',
      3, 6, 'Educación en convivencia con la Madre Tierra y salud comunitaria', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Biología-Geografía','Práctica','Partimos de plantas de nuestro entorno (el tallo del apio, la cáscara de la naranja, la hoja del geranio) y las observamos por dentro para descubrir de qué tejidos están hechas. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Biología-Geografía','Teoría','Sistematizamos los TEJIDOS VEGETALES: los meristemáticos de crecimiento, los tegumentarios de protección, los vasculares (xilema y floema), los fundamentales, de sostén y de secreción, organizados en el sistema aéreo y el subterráneo. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Biología-Geografía','Producción','Elaboramos en grupos preparaciones y dibujos de cortes vegetales observados con lupa o microscopio, y los presentamos identificando los tejidos. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Biología-Geografía','Valoración','Respondemos: ¿Qué aprendí sobre los tejidos vegetales? ¿Cómo lo aprendí observando cortes de plantas? ¿Para qué me sirve en mi comunidad para comprender los cultivos? ¿Qué dificultades tuve al identificar los tejidos? Concluimos que la planta organiza sus células en tejidos con funciones específicas. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Biología-Geografía','SER','Valora la organización de la planta como base de su vida y productividad.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Biología-Geografía','SABER','Explica los tipos de tejidos vegetales y su función.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Biología-Geografía','HACER','Elabora dibujos de cortes vegetales identificando los tejidos.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Los tejidos que forman a la planta.',
      'Investigamos los tejidos vegetales al microscopio.',
      'investigativa',6,'naturales','bs_0_10',8,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T2 · Las angiospermas y su importancia para la vida
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Biología-Geografía' AND grado='5°' AND trimestre=2
      AND titulo='Las angiospermas y su importancia para la vida';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Biología-Geografía','5°',2,
      'Las angiospermas y su importancia para la vida',
      'Presenta las angiospermas, plantas con flores, frutos y semillas, y su clasificación e importancia. Sirve para valorar su papel fundamental en la alimentación de la comunidad.',
      4, 6, 'Educación en convivencia con la Madre Tierra y salud comunitaria', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Biología-Geografía','Práctica','Partimos de las plantas con flor y fruto que cultivamos y consumimos (la papa, el maíz, la quinua, los cítricos de los valles) y observamos por qué son las plantas más abundantes y útiles. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Biología-Geografía','Teoría','Sistematizamos las ANGIOSPERMAS: las plantas con flores, frutos y semillas protegidas, su clasificación en monocotiledóneas y dicotiledóneas y su importancia alimentaria, para valorar su papel en la vida. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Biología-Geografía','Producción','Elaboramos en grupos un herbario o catálogo de angiospermas locales con su clasificación y utilidad, y lo compartimos con la comunidad educativa. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Biología-Geografía','Valoración','Respondemos: ¿Qué aprendí sobre las angiospermas? ¿Cómo lo aprendí elaborando el herbario? ¿Para qué me sirve en mi comunidad para valorar nuestros cultivos? ¿Qué dificultades tuve al clasificarlas? Concluimos que las angiospermas sostienen buena parte de nuestra alimentación. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Biología-Geografía','SER','Valora las angiospermas como sustento alimentario de la comunidad.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Biología-Geografía','SABER','Explica las características y la clasificación de las angiospermas.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Biología-Geografía','HACER','Elabora un herbario de angiospermas locales con su clasificación.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Plantas con flor que alimentan al mundo.',
      'Producimos un herbario de angiospermas locales.',
      'productiva',6,'naturales','bs_0_10',8,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T3 · La organografía vegetal: raíz, tallo, hoja, flor, fruto y semilla
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Biología-Geografía' AND grado='5°' AND trimestre=3
      AND titulo='La organografía vegetal: raíz, tallo, hoja, flor, fruto y semilla';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Biología-Geografía','5°',3,
      'La organografía vegetal: raíz, tallo, hoja, flor, fruto y semilla',
      'Estudia la organografía vegetal, con la estructura y función de la raíz, el tallo, la hoja, la flor, el fruto y la semilla. Sirve para comprender cómo cada parte colabora en la vida de la planta.',
      1, 6, 'Educación en convivencia con la Madre Tierra y salud comunitaria', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Biología-Geografía','Práctica','Partimos de una planta completa de nuestro huerto (la raíz de la zanahoria, el tallo de la caña, la hoja, la flor y el fruto del tomate) y examinamos cada parte y su función. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Biología-Geografía','Teoría','Sistematizamos la ORGANOGRAFÍA VEGETAL: la estructura y función de la raíz, el tallo, la hoja, la flor, el fruto y la semilla, y cómo colaboran en el crecimiento, la nutrición y la reproducción de la planta. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Biología-Geografía','Producción','Elaboramos en grupos una lámina o maqueta rotulada de una planta completa señalando cada órgano y su función, y la exponemos al curso. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Biología-Geografía','Valoración','Respondemos: ¿Qué aprendí sobre la organografía vegetal? ¿Cómo lo aprendí con la maqueta de la planta? ¿Para qué me sirve en mi comunidad para cultivar mejor? ¿Qué dificultades tuve al relacionar cada órgano con su función? Concluimos que cada parte de la planta cumple una tarea para su vida. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Biología-Geografía','SER','Valora cada órgano de la planta como parte de un todo vivo.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Biología-Geografía','SABER','Explica la estructura y función de raíz, tallo, hoja, flor, fruto y semilla.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Biología-Geografía','HACER','Elabora una lámina rotulada de una planta y sus órganos.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Cada parte de la planta cumple su función.',
      'Investigamos la organografía de la planta.',
      'investigativa',6,'naturales','bs_0_10',9,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T3 · La nutrición vegetal: fotosíntesis, transporte y transpiración
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Biología-Geografía' AND grado='5°' AND trimestre=3
      AND titulo='La nutrición vegetal: fotosíntesis, transporte y transpiración';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Biología-Geografía','5°',3,
      'La nutrición vegetal: fotosíntesis, transporte y transpiración',
      'Analiza la nutrición vegetal, con el transporte de savia, la fotosíntesis, la transpiración y el intercambio gaseoso. Sirve para comprender cómo las plantas se alimentan y cuidarlas mejor.',
      2, 6, 'Educación para la producción', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Biología-Geografía','Práctica','Partimos de experiencias con nuestras plantas (una germinación en botella, una planta que se marchita sin agua, las hojas que buscan el sol) y nos preguntamos cómo se alimentan y respiran los vegetales. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Biología-Geografía','Teoría','Sistematizamos la NUTRICIÓN VEGETAL: el transporte de agua y minerales por el xilema, la savia elaborada por el floema, la fotosíntesis en los cloroplastos y la transpiración e intercambio gaseoso por los estomas. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Biología-Geografía','Producción','Elaboramos en grupos un experimento sencillo o un esquema que demuestra el transporte de savia o la transpiración, y lo presentamos explicando la nutrición vegetal. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Biología-Geografía','Valoración','Respondemos: ¿Qué aprendí sobre la nutrición vegetal? ¿Cómo lo aprendí con el experimento? ¿Para qué me sirve en mi comunidad para cuidar mis plantas? ¿Qué dificultades tuve al explicar la fotosíntesis y la transpiración? Concluimos que la planta se nutre transportando savia y captando la energía del sol. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Biología-Geografía','SER','Valora la nutrición vegetal como sustento de la vida en la tierra.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Biología-Geografía','SABER','Explica el transporte de savia, la fotosíntesis y la transpiración.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Biología-Geografía','HACER','Elabora un experimento que demuestra el transporte o la transpiración.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Cómo se alimenta y respira la planta.',
      'Demostramos la nutrición vegetal con experimentos.',
      'creativa',6,'naturales','bs_0_10',9,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T3 · La reproducción y el desarrollo de las plantas
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Biología-Geografía' AND grado='5°' AND trimestre=3
      AND titulo='La reproducción y el desarrollo de las plantas';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Biología-Geografía','5°',3,
      'La reproducción y el desarrollo de las plantas',
      'Aborda la reproducción sexual y asexual de las plantas y su crecimiento y desarrollo. Sirve para aplicar distintas técnicas de propagación en la producción agrícola de la comunidad.',
      3, 6, 'Educación para la producción', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Biología-Geografía','Práctica','Partimos de prácticas agrícolas de nuestra comunidad (la siembra de semillas de quinua, el esqueje de la papa, el injerto de frutales) y observamos las distintas maneras en que las plantas se reproducen. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Biología-Geografía','Teoría','Sistematizamos la REPRODUCCIÓN VEGETAL: la reproducción sexual por flores, polinización y semillas, y la asexual por esquejes, tubérculos, bulbos y rizomas, junto al crecimiento y desarrollo de la planta. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Biología-Geografía','Producción','Elaboramos en grupos un almácigo o vivero que ensaya la reproducción sexual y asexual, y damos seguimiento a su desarrollo registrando los resultados. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Biología-Geografía','Valoración','Respondemos: ¿Qué aprendí sobre la reproducción de las plantas? ¿Cómo lo aprendí con el almácigo? ¿Para qué me sirve en mi comunidad para producir alimentos? ¿Qué dificultades tuve al comparar la reproducción sexual y asexual? Concluimos que conocer cómo se reproducen las plantas fortalece nuestra producción. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Biología-Geografía','SER','Valora la reproducción vegetal como base de la producción de alimentos.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Biología-Geografía','SABER','Distingue la reproducción sexual y asexual de las plantas.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Biología-Geografía','HACER','Elabora un almácigo que ensaya la reproducción sexual y asexual.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Sembrar, injertar y multiplicar la vida.',
      'Producimos un almácigo ensayando la reproducción vegetal.',
      'productiva',6,'naturales','bs_0_10',9,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T3 · Las plantas medicinales de Bolivia y la medicina tradicional
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Biología-Geografía' AND grado='5°' AND trimestre=3
      AND titulo='Las plantas medicinales de Bolivia y la medicina tradicional';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Biología-Geografía','5°',3,
      'Las plantas medicinales de Bolivia y la medicina tradicional',
      'Presenta las plantas medicinales de las regiones andina, amazónica y del Chaco y sus aplicaciones. Sirve para valorar la medicina tradicional y el conocimiento ancestral boliviano.',
      4, 6, 'Educación intracultural, intercultural y plurilingüe', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Biología-Geografía','Práctica','Partimos de los saberes de nuestras abuelas y abuelos sobre la medicina natural (la coca para el mal de altura, la yana muña para el dolor de barriga, la uña de gato para las defensas) y recogemos sus usos con respeto. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Biología-Geografía','Teoría','Sistematizamos las PLANTAS MEDICINALES DE BOLIVIA: las especies de la región andina, amazónica y del Chaco, sus principios y aplicaciones curativas, valorando el conocimiento ancestral de las comunidades indígenas. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Biología-Geografía','Producción','Elaboramos en grupos un herbario medicinal o un recetario comunitario con las plantas de nuestra región y sus usos, y lo compartimos con las familias. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Biología-Geografía','Valoración','Respondemos: ¿Qué aprendí sobre las plantas medicinales? ¿Cómo lo aprendí recogiendo saberes ancestrales? ¿Para qué me sirve en mi comunidad para cuidar la salud? ¿Qué dificultades tuve al registrar sus usos? Concluimos que la medicina tradicional es un saber vivo que debemos valorar y preservar. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Biología-Geografía','SER','Valora el conocimiento ancestral sobre las plantas medicinales bolivianas.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Biología-Geografía','SABER','Reconoce plantas medicinales de las regiones de Bolivia y sus aplicaciones.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Biología-Geografía','HACER','Elabora un herbario medicinal comunitario con plantas de la región.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'El saber ancestral que cura.',
      'Recogemos las plantas medicinales de nuestra región.',
      'cultural',6,'naturales','bs_0_10',10,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T3 · La gestión sostenible del suelo y la seguridad alimentaria
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Biología-Geografía' AND grado='5°' AND trimestre=3
      AND titulo='La gestión sostenible del suelo y la seguridad alimentaria';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Biología-Geografía','5°',3,
      'La gestión sostenible del suelo y la seguridad alimentaria',
      'Estudia la gestión sostenible del suelo, la conservación, la fertilidad y la seguridad alimentaria. Sirve para producir alimentos sin degradar la tierra en la comunidad.',
      1, 6, 'Educación para la producción', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Biología-Geografía','Práctica','Partimos de problemas de nuestras chacras (la erosión de las laderas, el suelo cansado por la siembra continua, la sequía en el altiplano) y buscamos cómo conservar el suelo para producir alimentos. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Biología-Geografía','Teoría','Sistematizamos la GESTIÓN SOSTENIBLE DEL SUELO: la conservación con siembra directa, terrazas y reforestación, la fertilidad con abonos orgánicos y rotación de cultivos, y la seguridad alimentaria de la comunidad. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Biología-Geografía','Producción','Elaboramos en grupos un plan de manejo sostenible para un huerto escolar o comunitario con abono orgánico y rotación de cultivos, y lo ponemos en práctica. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Biología-Geografía','Valoración','Respondemos: ¿Qué aprendí sobre la gestión sostenible del suelo? ¿Cómo lo aprendí con el huerto? ¿Para qué me sirve en mi comunidad para producir sin agotar la tierra? ¿Qué dificultades tuve al aplicar las prácticas? Concluimos que cuidar el suelo asegura alimentos para hoy y para el futuro. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Biología-Geografía','SER','Asume el cuidado del suelo como responsabilidad con la comunidad.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Biología-Geografía','SABER','Explica las prácticas de conservación y fertilidad del suelo.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Biología-Geografía','HACER','Elabora un plan de manejo sostenible para un huerto comunitario.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Cuidar el suelo para alimentar la vida.',
      'Producimos un huerto con manejo sostenible del suelo.',
      'productiva',6,'naturales','bs_0_10',10,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T3 · El manejo integral de plagas y el control biológico
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Biología-Geografía' AND grado='5°' AND trimestre=3
      AND titulo='El manejo integral de plagas y el control biológico';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Biología-Geografía','5°',3,
      'El manejo integral de plagas y el control biológico',
      'Aborda el manejo integral de plagas con el control biológico y la diversificación de cultivos. Sirve para proteger los cultivos reduciendo el uso de agroquímicos y cuidando el ecosistema.',
      2, 6, 'Educación en convivencia con la Madre Tierra y salud comunitaria', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Biología-Geografía','Práctica','Partimos de las plagas que atacan nuestros cultivos (los pulgones del haba, los insectos del maíz, el uso excesivo de pesticidas) y nos preguntamos cómo controlarlos sin dañar la Madre Tierra. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Biología-Geografía','Teoría','Sistematizamos el MANEJO INTEGRAL DE PLAGAS: el control biológico con depredadores naturales y parasitoides, la diversificación de cultivos y el uso responsable de agroquímicos, para proteger los cultivos y el ecosistema. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Biología-Geografía','Producción','Elaboramos en grupos una propuesta de control biológico o un preparado natural para el huerto escolar, y evaluamos sus resultados con la comunidad. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Biología-Geografía','Valoración','Respondemos: ¿Qué aprendí sobre el manejo integral de plagas? ¿Cómo lo aprendí con la propuesta de control biológico? ¿Para qué me sirve en mi comunidad para proteger los cultivos? ¿Qué dificultades tuve al reemplazar los pesticidas? Concluimos que se puede controlar las plagas cuidando la Madre Tierra. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Biología-Geografía','SER','Valora el control biológico como alternativa que cuida el ecosistema.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Biología-Geografía','SABER','Explica el manejo integral de plagas y el control biológico.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Biología-Geografía','HACER','Elabora una propuesta de control biológico para el huerto escolar.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Controlar plagas cuidando la Madre Tierra.',
      'Aplicamos el control biológico en el huerto escolar.',
      'integrada',6,'naturales','bs_0_10',10,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T3 · El agua como recurso fundamental: gestión y tratamiento
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Biología-Geografía' AND grado='5°' AND trimestre=3
      AND titulo='El agua como recurso fundamental: gestión y tratamiento';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Biología-Geografía','5°',3,
      'El agua como recurso fundamental: gestión y tratamiento',
      'Estudia la gestión integral de los recursos hídricos y las etapas del tratamiento del agua potable. Sirve para valorar y cuidar el agua como recurso vital y bien común.',
      3, 6, 'Educación para la convivencia con valores sociocomunitarios', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Biología-Geografía','Práctica','Partimos de la realidad del agua en nuestra región (la escasez en el altiplano, la contaminación de los ríos, el trabajo de la cooperativa que potabiliza el agua) y valoramos su cuidado como recurso vital. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Biología-Geografía','Teoría','Sistematizamos la GESTIÓN INTEGRAL DE LOS RECURSOS HÍDRICOS: la protección de fuentes, el uso eficiente y la participación comunitaria, y las etapas del tratamiento del agua potable, desde la captación hasta la desinfección. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Biología-Geografía','Producción','Elaboramos en grupos una maqueta o guía de las etapas de potabilización del agua y su cuidado, y la presentamos a la comunidad educativa. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Biología-Geografía','Valoración','Respondemos: ¿Qué aprendí sobre el agua y su tratamiento? ¿Cómo lo aprendí con la maqueta de potabilización? ¿Para qué me sirve en mi comunidad para cuidar el agua? ¿Qué dificultades tuve al ordenar las etapas? Concluimos que el agua es un bien común que debemos gestionar y proteger entre todos. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Biología-Geografía','SER','Valora el agua como recurso vital y bien común de la comunidad.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Biología-Geografía','SABER','Explica la gestión integral del agua y las etapas de su potabilización.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Biología-Geografía','HACER','Elabora una guía de las etapas de potabilización y cuidado del agua.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'El agua, bien común que da vida.',
      'Investigamos la gestión y el tratamiento del agua.',
      'investigativa',6,'mixto','bs_0_10',11,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T3 · Ecorregiones de Bolivia y gestión de riesgos ante el cambio climático
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Biología-Geografía' AND grado='5°' AND trimestre=3
      AND titulo='Ecorregiones de Bolivia y gestión de riesgos ante el cambio climático';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Biología-Geografía','5°',3,
      'Ecorregiones de Bolivia y gestión de riesgos ante el cambio climático',
      'Analiza las ecorregiones de Bolivia, su conservación y la gestión de riesgos ante el cambio climático. Sirve para conocer el territorio, proteger la biodiversidad y prevenir desastres.',
      4, 6, 'Educación en convivencia con la Madre Tierra y salud comunitaria', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Biología-Geografía','Práctica','Partimos de la diversidad natural que nos rodea (los Yungas, el Gran Chaco, la Amazonía, la puna andina) y de los desastres que vivimos (inundaciones, sequías, incendios) para comprender nuestro territorio y sus riesgos. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Biología-Geografía','Teoría','Sistematizamos las ECORREGIONES DE BOLIVIA: sus características, biodiversidad y estado de conservación, junto al mapa de riesgos y la gestión ante amenazas como inundaciones, sequías e incendios agravados por el cambio climático. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Biología-Geografía','Producción','Elaboramos en grupos un mapa de las ecorregiones y los riesgos de nuestra región con propuestas de conservación y prevención, y lo exponemos a la comunidad. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Biología-Geografía','Valoración','Respondemos: ¿Qué aprendí sobre las ecorregiones y los riesgos? ¿Cómo lo aprendí elaborando el mapa? ¿Para qué me sirve en mi comunidad para prevenir desastres? ¿Qué dificultades tuve al proponer medidas de conservación? Concluimos que conocer nuestro territorio nos ayuda a cuidarlo y a enfrentar el cambio climático. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Biología-Geografía','SER','Asume el cuidado de las ecorregiones y la prevención de riesgos.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Biología-Geografía','SABER','Explica las ecorregiones de Bolivia y la gestión de riesgos climáticos.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Biología-Geografía','HACER','Elabora un mapa de ecorregiones y riesgos con propuestas de prevención.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Conocer el territorio para cuidarlo.',
      'Elaboramos un mapa de ecorregiones y riesgos de Bolivia.',
      'integrada',6,'tecnologicos','bs_0_10',11,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;
