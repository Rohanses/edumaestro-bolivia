-- ════════════════════════════════════════════════════════════════════
-- AMPLIACIÓN — Secundaria · Química · 3° · T1/T2/T3 (+24 temas oficiales)
-- ════════════════════════════════════════════════════════════════════
-- FUENTE OFICIAL: Texto de aprendizaje 2025 (Química, 3° Secundaria).
-- Patrón idempotente: cada bloque crea el contenido solo si no existe y su
-- secuencia solo si el contenido no tiene una. Re-ejecutar es seguro.
-- ⚠️ semana_sugerida = posición 1-4 dentro del PDC (CHECK), NO semana del trimestre.
-- ════════════════════════════════════════════════════════════════════

-- ──────────────────────────────────────────────────────────
-- T1 · La notación química y la valencia de los elementos
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Química' AND grado='3°' AND trimestre=1
      AND titulo='La notación química y la valencia de los elementos';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Química','3°',1,
      'La notación química y la valencia de los elementos',
      'Aborda los símbolos, las fórmulas, subíndices, coeficientes y la valencia como capacidad de combinación de los elementos. Sirve para escribir y leer el lenguaje con que se representan las sustancias inorgánicas.',
      1, 6, 'Educación científica y tecnológica', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Química','Práctica','Partimos de minerales y productos del país (la casiterita del estaño, la sal del salar, el gas del Chaco) y leemos sus fórmulas para descubrir qué indican los símbolos y los subíndices. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Química','Teoría','Sistematizamos la NOTACION QUIMICA: símbolos de una o dos letras, subíndices, paréntesis, coeficientes y la valencia como capacidad de combinación, para representar cualquier sustancia inorgánica. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Química','Producción','Elaboramos en parejas un tablero de valencias de veinte elementos bolivianos frecuentes y lo usamos como material de consulta permanente del curso. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Química','Valoración','¿Qué aprendí del lenguaje químico? ¿Cómo lo aprendí leyendo fórmulas? ¿Para qué me sirve interpretar los minerales de mi país? ¿Qué dificultades tuve? Comprendimos que símbolos y valencias forman el lenguaje universal de la química. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Química','SER','Valora el lenguaje químico como construcción universal de la humanidad.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Química','SABER','Explica los símbolos, subíndices, coeficientes y la valencia de los elementos.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Química','HACER','Escribe e interpreta fórmulas químicas usando símbolos y valencias.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'El alfabeto con que la química nombra el mundo.',
      'Escribimos sustancias usando símbolos, subíndices y valencias.',
      'integrada',6,'tecnologicos','bs_0_10',2,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T1 · Los óxidos básicos: metales unidos al oxígeno
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Química' AND grado='3°' AND trimestre=1
      AND titulo='Los óxidos básicos: metales unidos al oxígeno';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Química','3°',1,
      'Los óxidos básicos: metales unidos al oxígeno',
      'Estudia la formación de óxidos básicos (metal más oxígeno), su fórmula general y las tres nomenclaturas. Sirve para nombrar la herrumbre, la cal y los óxidos metálicos de la minería boliviana.',
      2, 6, 'Educación productiva territorial', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Química','Práctica','Partimos de óxidos del entorno (la herrumbre del hierro, el óxido verde del cobre, la cal de la construcción) y observamos cómo un metal se combina con el oxígeno del aire. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Química','Teoría','Sistematizamos los OXIDOS BASICOS: metal más oxígeno, con su fórmula general y las tres nomenclaturas: tradicional (oso e ico), de Stock (números romanos) y sistemática (prefijos griegos). (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Química','Producción','Construimos en grupos un fichero ilustrado de diez óxidos metálicos de uso regional con sus tres nombres, y lo exhibimos en el rincón de química. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Química','Valoración','¿Qué aprendí sobre los óxidos básicos? ¿Cómo lo aprendí observando la herrumbre? ¿Para qué me sirve en la minería de mi región? ¿Qué dificultades tuve? Comprendimos que los metales forman óxidos básicos al unirse con el oxígeno. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Química','SER','Valora los procesos de oxidación presentes en la minería nacional.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Química','SABER','Explica la formación y las tres nomenclaturas de los óxidos básicos.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Química','HACER','Formula y nombra óxidos básicos de distintos metales.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Cuando el metal se abraza con el oxígeno.',
      'Formamos y nombramos los óxidos de los metales.',
      'productiva',6,'mixto','bs_0_10',2,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T1 · La obtención de óxidos y el balanceo de ecuaciones
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Química' AND grado='3°' AND trimestre=1
      AND titulo='La obtención de óxidos y el balanceo de ecuaciones';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Química','3°',1,
      'La obtención de óxidos y el balanceo de ecuaciones',
      'Presenta las ecuaciones de formación de óxidos (metal más oxígeno molecular) y el balanceo por el método de tanteo. Sirve para representar reacciones respetando la conservación de la masa.',
      3, 6, 'Educación científica y tecnológica', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Química','Práctica','Partimos de la oxidación real de metales bolivianos (el estaño, el hierro del Mutún, el zinc) y escribimos la ecuación de su combinación con el oxígeno para luego igualarla. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Química','Teoría','Sistematizamos el BALANCEO POR TANTEO: reactivos igual a productos, ajuste de coeficientes átomo por átomo y verificación final, para representar correctamente la obtención de óxidos. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Química','Producción','Resolvemos en parejas una serie de ecuaciones de formación balanceadas y elaboramos una guía práctica del método de tanteo para compartir entre los cursos. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Química','Valoración','¿Qué aprendí a balancear? ¿Cómo lo aprendí con el método de tanteo? ¿Para qué me sirve respetar la conservación de la masa? ¿Qué dificultades tuve? Comprendimos que una ecuación balanceada refleja la conservación de la materia. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Química','SER','Actúa con rigor y honestidad al igualar las ecuaciones.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Química','SABER','Explica el balanceo por tanteo y la conservación de la masa.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Química','HACER','Balancea ecuaciones de formación de óxidos por el método de tanteo.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Igualar los dos lados de una transformación.',
      'Escribimos y balanceamos ecuaciones de formación de óxidos.',
      'investigativa',6,'basicos','bs_0_10',3,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T1 · Los peróxidos y el grupo peróxido
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Química' AND grado='3°' AND trimestre=1
      AND titulo='Los peróxidos y el grupo peróxido';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Química','3°',1,
      'Los peróxidos y el grupo peróxido',
      'Estudia los peróxidos como combinación del radical peróxido con metales monovalentes y divalentes, su formulación y su diferencia con los óxidos. Sirve para reconocer el agua oxigenada y sus usos en salud e higiene.',
      4, 6, 'Educación en convivencia con la naturaleza y salud comunitaria', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Química','Práctica','Partimos del peróxido de hidrógeno del botiquín (agua oxigenada) y observamos su efervescencia sobre una herida o una papa para preguntarnos por qué lleva oxígeno de más. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Química','Teoría','Sistematizamos los PEROXIDOS: unión del radical peróxido, que no se simplifica, con metales monovalentes y divalentes, y su diferencia con los óxidos, para formular estos compuestos especiales. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Química','Producción','Elaboramos en parejas un cartel comparativo entre óxido y peróxido con sus usos en salud e higiene, y lo exponemos como galería del aula. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Química','Valoración','¿Qué aprendí sobre los peróxidos? ¿Cómo lo aprendí con el agua oxigenada? ¿Para qué me sirve en la higiene de mi hogar? ¿Qué dificultades tuve? Entendimos que el peróxido lleva oxígeno de más y no se simplifica. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Química','SER','Emplea con prudencia las sustancias desinfectantes del hogar.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Química','SABER','Explica la formación de los peróxidos y su diferencia con los óxidos.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Química','HACER','Formula y nombra peróxidos de metales monovalentes y divalentes.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'El oxígeno de más que desinfecta las heridas.',
      'Formamos peróxidos y los distinguimos de los óxidos.',
      'investigativa',6,'mixto','bs_0_10',3,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T1 · Los superóxidos y sus aplicaciones
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Química' AND grado='3°' AND trimestre=1
      AND titulo='Los superóxidos y sus aplicaciones';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Química','3°',1,
      'Los superóxidos y sus aplicaciones',
      'Aborda los superóxidos como compuestos del radical superóxido con metales de valencia positiva uno y dos, y su papel en la generación de oxígeno. Sirve para reconocer compuestos oxigenados especiales de uso tecnológico.',
      1, 6, 'Educación científica y tecnológica', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Química','Práctica','Partimos de un caso tecnológico (los sistemas que generan oxígeno en submarinos y en minas profundas) e investigamos qué compuesto libera oxígeno para mantener la respiración. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Química','Teoría','Sistematizamos los SUPEROXIDOS: unión del radical superóxido con metales de valencia positiva uno y dos, y su capacidad de liberar oxígeno, para distinguir estos compuestos especiales. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Química','Producción','Elaboramos en grupos un esquema que explica cómo un superóxido genera oxígeno en ambientes cerrados, y lo presentamos al curso con ejemplos de la minería. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Química','Valoración','¿Qué aprendí sobre los superóxidos? ¿Cómo lo aprendí con casos tecnológicos? ¿Para qué me sirve en la seguridad minera? ¿Qué dificultades tuve? Comprendimos que los superóxidos liberan oxígeno y tienen un radical propio. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Química','SER','Aprecia el aporte de la química a la seguridad de los trabajadores.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Química','SABER','Explica la composición de los superóxidos y su radical característico.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Química','HACER','Formula y nombra superóxidos de metales de valencia uno y dos.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'El compuesto que fabrica aire para respirar.',
      'Reconocemos los superóxidos y su radical característico.',
      'investigativa',6,'tecnologicos','bs_0_10',4,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T1 · Los óxidos dobles o mixtos
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Química' AND grado='3°' AND trimestre=1
      AND titulo='Los óxidos dobles o mixtos';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Química','3°',1,
      'Los óxidos dobles o mixtos',
      'Estudia los óxidos dobles o mixtos, formados por un metal con sus dos valencias distintas combinado con oxígeno, como la magnetita. Sirve para comprender óxidos complejos presentes en los minerales de hierro.',
      2, 6, 'Educación productiva territorial', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Química','Práctica','Partimos de un mineral de hierro boliviano (la magnetita presente en yacimientos como el Mutún) y observamos que su óxido combina dos valencias distintas del mismo metal. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Química','Teoría','Sistematizamos los OXIDOS DOBLES O MIXTOS: unión de un metal con sus dos valencias, la menor y la mayor, sumadas al oxígeno, para explicar óxidos complejos como la magnetita. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Química','Producción','Construimos en grupos un modelo de la magnetita con material reciclado y una ficha de su fórmula, y lo exponemos en la feria de minerales de la escuela. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Química','Valoración','¿Qué aprendí sobre los óxidos mixtos? ¿Cómo lo aprendí con la magnetita? ¿Para qué me sirve en la minería del hierro? ¿Qué dificultades tuve? Comprendimos que un óxido mixto reúne las dos valencias de un mismo metal. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Química','SER','Valora los yacimientos de hierro como patrimonio del país.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Química','SABER','Explica la formación de los óxidos dobles o mixtos.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Química','HACER','Formula óxidos mixtos combinando las dos valencias de un metal.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Dos valencias de un metal en un mismo óxido.',
      'Formamos óxidos mixtos combinando las dos valencias de un metal.',
      'productiva',6,'naturales','bs_0_10',4,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T1 · Los anhídridos u óxidos ácidos
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Química' AND grado='3°' AND trimestre=1
      AND titulo='Los anhídridos u óxidos ácidos';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Química','3°',1,
      'Los anhídridos u óxidos ácidos',
      'Presenta los anhídridos (no metal más oxígeno), su fórmula general y su nomenclatura. Sirve para comprender los óxidos que, al reaccionar con agua, originan los ácidos y participan en la lluvia ácida.',
      3, 6, 'Educación en convivencia con la naturaleza y salud comunitaria', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Química','Práctica','Partimos de un problema ambiental cercano (el dióxido de azufre de las fundiciones y los gases de los vehículos) e indagamos cómo el no metal se combina con el oxígeno. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Química','Teoría','Sistematizamos los ANHIDRIDOS U OXIDOS ACIDOS: no metal más oxígeno, con su fórmula general y su nomenclatura por prefijos y sufijos según la valencia, para nombrar estos óxidos. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Química','Producción','Elaboramos en parejas un fichero de ocho anhídridos con su fórmula y nombre, y lo integramos al mural de las funciones químicas del aula. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Química','Valoración','¿Qué aprendí sobre los anhídridos? ¿Cómo lo aprendí con los gases contaminantes? ¿Para qué me sirve entender la lluvia ácida de mi región? ¿Qué dificultades tuve? Comprendimos que los no metales forman anhídridos al unirse con el oxígeno. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Química','SER','Toma conciencia del impacto de los gases sobre el ambiente.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Química','SABER','Explica la formación y nomenclatura de los anhídridos u óxidos ácidos.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Química','HACER','Formula y nombra anhídridos a partir de no metales y oxígeno.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Los óxidos que engendran a los ácidos.',
      'Formamos y nombramos los óxidos de los no metales.',
      'investigativa',6,'mixto','bs_0_10',5,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T1 · Los óxidos anfóteros
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Química' AND grado='3°' AND trimestre=1
      AND titulo='Los óxidos anfóteros';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Química','3°',1,
      'Los óxidos anfóteros',
      'Aborda los óxidos anfóteros, formados por elementos que actúan como metal y como no metal según la reacción. Sirve para comprender el comportamiento dual de elementos como el aluminio, el zinc y el estaño.',
      4, 6, 'Educación científica y tecnológica', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Química','Práctica','Partimos de materiales de uso común (el aluminio de las ollas y ventanas, el zinc de las calaminas) e indagamos por qué sus óxidos pueden comportarse como básicos o como ácidos. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Química','Teoría','Sistematizamos los OXIDOS ANFOTEROS: elementos como aluminio, zinc y estaño que actúan como metal o como no metal según reaccionen con un ácido o con una base, para explicar su doble comportamiento. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Química','Producción','Elaboramos en grupos un cuadro de cinco elementos anfóteros con sus óxidos y su doble comportamiento, y lo socializamos en una exposición del aula. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Química','Valoración','¿Qué aprendí sobre los óxidos anfóteros? ¿Cómo lo aprendí con el aluminio y el zinc? ¿Para qué me sirve entender estos materiales cotidianos? ¿Qué dificultades tuve? Comprendimos que un óxido anfótero actúa como básico o como ácido. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Química','SER','Valora la versatilidad de los materiales de uso cotidiano.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Química','SABER','Explica el comportamiento dual de los óxidos anfóteros.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Química','HACER','Identifica óxidos anfóteros y su reacción frente a ácidos y bases.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Elementos que se comportan de dos maneras.',
      'Reconocemos los óxidos que actúan como básicos o ácidos.',
      'integrada',6,'basicos','bs_0_10',5,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T2 · Los hidruros metálicos
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Química' AND grado='3°' AND trimestre=2
      AND titulo='Los hidruros metálicos';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Química','3°',2,
      'Los hidruros metálicos',
      'Estudia los hidruros metálicos (metal más hidrógeno con valencia negativa), su fórmula general y su nomenclatura. Sirve para comprender una función química binaria y el almacenamiento de hidrógeno como energía.',
      1, 6, 'Educación científica y tecnológica', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Química','Práctica','Partimos de un uso tecnológico emergente (el almacenamiento de hidrógeno como energía limpia) e investigamos cómo el hidrógeno se combina con los metales para formar hidruros. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Química','Teoría','Sistematizamos los HIDRUROS METALICOS: metal más hidrógeno con valencia negativa, su fórmula general y su nomenclatura como hidruro de, para comprender esta función química binaria. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Química','Producción','Elaboramos en parejas un fichero de ocho hidruros metálicos con su fórmula y nombre, y lo integramos al mural de las funciones químicas del curso. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Química','Valoración','¿Qué aprendí sobre los hidruros metálicos? ¿Cómo lo aprendí con la energía del hidrógeno? ¿Para qué me sirve conocer las energías limpias? ¿Qué dificultades tuve? Comprendimos que el hidrógeno forma hidruros al unirse con los metales. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Química','SER','Muestra interés por las fuentes de energía limpia para el país.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Química','SABER','Explica la formación y nomenclatura de los hidruros metálicos.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Química','HACER','Formula y nombra hidruros metálicos a partir de sus elementos.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'El hidrógeno que se une a los metales.',
      'Formamos y nombramos los hidruros de los metales.',
      'investigativa',6,'basicos','bs_0_10',5,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T2 · Los hidruros no metálicos y los ácidos hidrácidos
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Química' AND grado='3°' AND trimestre=2
      AND titulo='Los hidruros no metálicos y los ácidos hidrácidos';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Química','3°',2,
      'Los hidruros no metálicos y los ácidos hidrácidos',
      'Aborda las combinaciones del hidrógeno con no metales y los ácidos hidrácidos que forman en solución acuosa, con su nomenclatura. Sirve para reconocer ácidos del cuerpo y la industria como el clorhídrico.',
      2, 6, 'Educación en convivencia con la naturaleza y salud comunitaria', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Química','Práctica','Partimos de ácidos cercanos (el ácido clorhídrico del estómago, el amoniaco de la limpieza, el olor a huevo podrido del sulfhídrico) e indagamos cómo el hidrógeno se une a los no metales. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Química','Teoría','Sistematizamos los HIDRUROS NO METALICOS: unión del hidrógeno con no metales, que en solución acuosa forman ácidos hidrácidos con terminación hídrico, para reconocer estos ácidos sin oxígeno. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Química','Producción','Investigamos con la comunidad tres usos y cuidados de los hidrácidos en el hogar y la salud, y elaboramos un tríptico informativo de prevención. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Química','Valoración','¿Qué aprendí sobre los hidrácidos? ¿Cómo lo aprendí con ejemplos del cuerpo? ¿Para qué me sirve cuidar mi salud y mi hogar? ¿Qué dificultades tuve? Comprendimos que ciertos hidruros no metálicos forman ácidos hidrácidos en agua. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Química','SER','Cuida su salud y la de la comunidad al manejar sustancias.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Química','SABER','Explica la formación de hidruros no metálicos y ácidos hidrácidos.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Química','HACER','Formula y nombra hidruros no metálicos y ácidos hidrácidos.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Del amoniaco al ácido del estómago.',
      'Formamos hidruros no metálicos y ácidos hidrácidos.',
      'cultural',6,'mixto','bs_0_10',5,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T2 · Los hidróxidos o bases: formación y notación
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Química' AND grado='3°' AND trimestre=2
      AND titulo='Los hidróxidos o bases: formación y notación';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Química','3°',2,
      'Los hidróxidos o bases: formación y notación',
      'Estudia los hidróxidos (óxido básico más agua), el grupo oxhidrilo y su formulación. Sirve para reconocer bases de uso cotidiano como la cal apagada, la soda cáustica y la leche de magnesia.',
      3, 6, 'Educación productiva territorial', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Química','Práctica','Partimos de bases del entorno (la cal apagada del encalado, la soda cáustica del jabón artesanal, la leche de magnesia) y observamos su tacto jabonoso característico. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Química','Teoría','Sistematizamos los HIDROXIDOS O BASES: metal más el grupo oxhidrilo, cuya cantidad iguala a la valencia del metal, con su fórmula general, para formular estas bases inorgánicas. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Química','Producción','Construimos en grupos un fichero de ocho hidróxidos de uso comunitario con su fórmula, y lo exhibimos junto a los productos que los contienen. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Química','Valoración','¿Qué aprendí sobre los hidróxidos? ¿Cómo lo aprendí con la cal y el jabón? ¿Para qué me sirve en la producción de mi comunidad? ¿Qué dificultades tuve? Comprendimos que las bases se forman uniendo un metal al grupo oxhidrilo. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Química','SER','Valora los saberes productivos que usan bases en la comunidad.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Química','SABER','Explica la formación y notación de los hidróxidos.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Química','HACER','Formula hidróxidos combinando el metal con el grupo oxhidrilo.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'El grupo oxhidrilo que define a las bases.',
      'Formamos hidróxidos uniendo el metal al grupo oxhidrilo.',
      'productiva',6,'mixto','bs_0_10',6,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T2 · Nomenclatura y obtención de los hidróxidos
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Química' AND grado='3°' AND trimestre=2
      AND titulo='Nomenclatura y obtención de los hidróxidos';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Química','3°',2,
      'Nomenclatura y obtención de los hidróxidos',
      'Presenta las tres nomenclaturas de los hidróxidos y su obtención por reacción de un óxido básico con agua. Sirve para nombrar las bases y representar su formación mediante ecuaciones balanceadas.',
      4, 6, 'Educación científica y tecnológica', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Química','Práctica','Partimos de un proceso real (la cal viva que se apaga con agua para el encalado de suelos ácidos y muros) y seguimos cómo el óxido básico se transforma en hidróxido. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Química','Teoría','Sistematizamos la OBTENCION DE HIDROXIDOS: óxido básico más agua, con balanceo por tanteo, y sus tres nomenclaturas: tradicional, de Stock y sistemática, para nombrar y formar las bases. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Química','Producción','Resolvemos en parejas ecuaciones de obtención de hidróxidos balanceadas y elaboramos un cuadro con sus tres nombres, que compartimos con el curso. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Química','Valoración','¿Qué aprendí a nombrar y obtener? ¿Cómo lo aprendí con la cal apagada? ¿Para qué me sirve en el encalado de suelos? ¿Qué dificultades tuve? Comprendimos que un óxido básico con agua origina un hidróxido. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Química','SER','Coopera con orden y precisión en la resolución de ejercicios.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Química','SABER','Explica la obtención y las tres nomenclaturas de los hidróxidos.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Química','HACER','Nombra y balancea la obtención de hidróxidos a partir de óxidos.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Del óxido básico al hidróxido con agua.',
      'Nombramos y obtenemos hidróxidos a partir de óxidos y agua.',
      'integrada',6,'basicos','bs_0_10',6,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T2 · Los ácidos oxácidos: formación y notación
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Química' AND grado='3°' AND trimestre=2
      AND titulo='Los ácidos oxácidos: formación y notación';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Química','3°',2,
      'Los ácidos oxácidos: formación y notación',
      'Estudia los ácidos oxácidos como combinación de un anhídrido con agua, con hidrógeno, no metal y oxígeno en su fórmula. Sirve para comprender el origen de ácidos como el sulfúrico y el carbónico.',
      1, 6, 'Educación científica y tecnológica', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Química','Práctica','Partimos de ácidos industriales bolivianos (el ácido sulfúrico usado en la minería, el ácido nítrico) e indagamos cómo un anhídrido se combina con agua para originarlos. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Química','Teoría','Sistematizamos los ACIDOS OXACIDOS: anhídrido más agua, con hidrógeno, no metal y oxígeno en su fórmula, y el ajuste de sus subíndices, para formular estos ácidos oxigenados. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Química','Producción','Elaboramos en parejas un fichero de ocho oxácidos con su fórmula deducida del anhídrido, y lo integramos al mural de las funciones químicas. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Química','Valoración','¿Qué aprendí sobre los oxácidos? ¿Cómo lo aprendí con los ácidos mineros? ¿Para qué me sirve entender la industria de mi país? ¿Qué dificultades tuve? Comprendimos que los oxácidos se forman al unir un anhídrido con agua. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Química','SER','Maneja con responsabilidad la información sobre sustancias peligrosas.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Química','SABER','Explica la formación y notación de los ácidos oxácidos.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Química','HACER','Formula oxácidos combinando un anhídrido con agua.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Los ácidos que nacen del agua y un anhídrido.',
      'Formamos los ácidos con oxígeno a partir de anhídridos.',
      'investigativa',6,'mixto','bs_0_10',6,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T2 · Nomenclatura y obtención de los oxácidos
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Química' AND grado='3°' AND trimestre=2
      AND titulo='Nomenclatura y obtención de los oxácidos';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Química','3°',2,
      'Nomenclatura y obtención de los oxácidos',
      'Presenta las nomenclaturas de los oxácidos según la valencia del no metal (hipo, oso, ico, per) y su obtención por ecuaciones balanceadas. Sirve para nombrar y representar la formación de estos ácidos.',
      2, 6, 'Educación productiva territorial', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Química','Práctica','Partimos de ácidos de distinta valencia de un mismo no metal (los ácidos del azufre y del cloro) y comparamos cómo cambia su nombre según cuánto oxígeno contienen. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Química','Teoría','Sistematizamos la NOMENCLATURA DE OXACIDOS: los prefijos y sufijos hipo, oso, ico y per según la valencia del no metal, y su obtención por anhídrido más agua balanceada, para nombrarlos. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Química','Producción','Resolvemos en grupos una serie de oxácidos nombrados y balanceados, y elaboramos una tabla de prefijos y sufijos que usamos como consulta del curso. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Química','Valoración','¿Qué aprendí a nombrar? ¿Cómo lo aprendí comparando valencias? ¿Para qué me sirve comunicarme en química? ¿Qué dificultades tuve? Comprendimos que el nombre del oxácido depende de la valencia del no metal. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Química','SER','Demuestra orden y rigor en el uso del lenguaje químico.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Química','SABER','Explica la nomenclatura y obtención de los ácidos oxácidos.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Química','HACER','Nombra y balancea la obtención de oxácidos según la valencia.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Poner nombre y ecuación a cada oxácido.',
      'Nombramos y obtenemos oxácidos con sus prefijos y sufijos.',
      'integrada',6,'basicos','bs_0_10',7,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T2 · Los ácidos meta, piro y orto
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Química' AND grado='3°' AND trimestre=2
      AND titulo='Los ácidos meta, piro y orto';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Química','3°',2,
      'Los ácidos meta, piro y orto',
      'Aborda los oxácidos que se diferencian por su grado de hidratación: meta con una agua, piro con dos aguas y orto con tres aguas. Sirve para distinguir ácidos de un mismo no metal según el agua que incorporan.',
      3, 6, 'Educación científica y tecnológica', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Química','Práctica','Partimos del fósforo y sus ácidos (presentes en fertilizantes y bebidas) y observamos cómo un mismo anhídrido, con una, dos o tres moléculas de agua, forma ácidos distintos. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Química','Teoría','Sistematizamos el GRADO DE HIDRATACION: ácido meta con una agua, piro con dos aguas y orto con tres aguas sobre el anhídrido, para distinguir estos oxácidos de un mismo no metal. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Química','Producción','Elaboramos en parejas un esquema comparativo de los ácidos meta, piro y orto del fósforo con sus fórmulas, y lo exponemos ante el curso. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Química','Valoración','¿Qué aprendí sobre la hidratación de los ácidos? ¿Cómo lo aprendí con el fósforo? ¿Para qué me sirve entender los fertilizantes? ¿Qué dificultades tuve? Comprendimos que el agua incorporada define los ácidos meta, piro y orto. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Química','SER','Manifiesta constancia y atención ante los detalles de la formulación.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Química','SABER','Explica los ácidos meta, piro y orto según su grado de hidratación.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Química','HACER','Formula ácidos meta, piro y orto a partir de un anhídrido.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Un anhídrido, tres ácidos según el agua.',
      'Distinguimos los ácidos meta, piro y orto por su hidratación.',
      'investigativa',6,'basicos','bs_0_10',7,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T2 · Los poliácidos y los tioácidos
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Química' AND grado='3°' AND trimestre=2
      AND titulo='Los poliácidos y los tioácidos';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Química','3°',2,
      'Los poliácidos y los tioácidos',
      'Estudia los poliácidos (diácidos y triácidos, con dos o tres átomos del no metal) y los tioácidos (azufre en lugar de oxígeno). Sirve para comprender oxácidos complejos derivados del núcleo ácido.',
      4, 6, 'Educación científica y tecnológica', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Química','Práctica','Partimos de un oxácido conocido y lo modificamos como un juego (duplicando su no metal o cambiando el oxígeno por azufre) para descubrir nuevas familias de ácidos. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Química','Teoría','Sistematizamos los POLIACIDOS Y TIOACIDOS: diácidos y triácidos con dos o tres átomos del no metal, y tioácidos con azufre en lugar de oxígeno, para formular estos oxácidos derivados. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Química','Producción','Creamos en grupos un juego de tarjetas para transformar oxácidos en poliácidos y tioácidos, y lo jugamos con el curso para practicar la formulación. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Química','Valoración','¿Qué aprendí sobre los poliácidos y tioácidos? ¿Cómo lo aprendí transformando ácidos? ¿Para qué me sirve dominar la formulación? ¿Qué dificultades tuve? Comprendimos que los oxácidos originan poliácidos y tioácidos. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Química','SER','Participa con creatividad y respeto en el trabajo en equipo.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Química','SABER','Explica la formación de poliácidos y tioácidos.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Química','HACER','Formula diácidos, triácidos y tioácidos a partir de los oxácidos.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Ácidos que se duplican o cambian oxígeno por azufre.',
      'Formamos poliácidos y tioácidos a partir de los oxácidos.',
      'creativa',6,'basicos','bs_0_10',8,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T3 · Los iones: cationes, aniones y radicales
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Química' AND grado='3°' AND trimestre=3
      AND titulo='Los iones: cationes, aniones y radicales';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Química','3°',3,
      'Los iones: cationes, aniones y radicales',
      'Presenta los iones como átomos con carga, sus clases (cationes y aniones) y los radicales derivados de los ácidos. Sirve para construir las sales y comprender iones esenciales para la salud como el calcio y el sodio.',
      1, 6, 'Educación en convivencia con la naturaleza y salud comunitaria', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Química','Práctica','Partimos de etiquetas de alimentos y suplementos (el calcio de la leche, el sodio de la sal, el amonio de los fertilizantes) y localizamos los átomos y grupos con carga. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Química','Teoría','Sistematizamos los IONES: cationes con carga positiva, aniones con carga negativa y radicales derivados de quitar hidrógenos a los ácidos, para construir la formulación de las sales. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Química','Producción','Elaboramos en grupos un tablero de cationes y aniones frecuentes con su carga, y lo usamos como material de consulta para formular sales. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Química','Valoración','¿Qué aprendí sobre los iones? ¿Cómo lo aprendí con las etiquetas? ¿Para qué me sirve conocer los iones de mi alimentación? ¿Qué dificultades tuve? Comprendimos que los iones con carga son la base de las sales. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Química','SER','Valora la importancia de los iones para la salud de la comunidad.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Química','SABER','Explica las clases de iones y los radicales de los ácidos.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Química','HACER','Identifica cationes, aniones y radicales con su carga.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Los átomos con carga que arman las sales.',
      'Identificamos cationes, aniones y radicales de los ácidos.',
      'cultural',6,'mixto','bs_0_10',9,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T3 · Las sales haloideas neutras
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Química' AND grado='3°' AND trimestre=3
      AND titulo='Las sales haloideas neutras';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Química','3°',3,
      'Las sales haloideas neutras',
      'Estudia las sales haloideas neutras, formadas por un metal y un no metal (hidrácido más hidróxido), y su nomenclatura terminada en uro. Sirve para reconocer sales como la sal común del salar de Uyuni.',
      2, 6, 'Educación productiva territorial', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Química','Práctica','Partimos de la sal común del Salar de Uyuni (cloruro de sodio) y de otras sales de la cocina, e indagamos cómo un no metal se combina con un metal para formarlas. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Química','Teoría','Sistematizamos las SALES HALOIDEAS NEUTRAS: metal más no metal, obtenidas de un hidrácido con un hidróxido, con nomenclatura terminada en uro, para formular estas sales binarias. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Química','Producción','Construimos en grupos una colección rotulada de cinco sales haloideas de uso local con su fórmula y nombre, y la exhibimos como museo de aula. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Química','Valoración','¿Qué aprendí sobre las sales haloideas? ¿Cómo lo aprendí con la sal de Uyuni? ¿Para qué me sirve valorar los recursos del salar? ¿Qué dificultades tuve? Comprendimos que estas sales unen un metal con un no metal. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Química','SER','Valora los recursos evaporíticos del salar como riqueza nacional.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Química','SABER','Explica la formación y nomenclatura de las sales haloideas neutras.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Química','HACER','Formula y nombra sales haloideas neutras de metal y no metal.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'La sal del salar nace de un ácido y una base.',
      'Formamos y nombramos las sales de metal y no metal.',
      'productiva',6,'naturales','bs_0_10',9,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T3 · Las sales haloideas ácidas
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Química' AND grado='3°' AND trimestre=3
      AND titulo='Las sales haloideas ácidas';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Química','3°',3,
      'Las sales haloideas ácidas',
      'Aborda las sales haloideas ácidas, que conservan hidrógeno del ácido en su estructura, y su nomenclatura. Sirve para formular sales derivadas de hidrácidos con más de un hidrógeno.',
      3, 6, 'Educación científica y tecnológica', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Química','Práctica','Partimos de un hidrácido con dos hidrógenos (el ácido sulfhídrico) y observamos qué sucede cuando solo uno de ellos es sustituido por un metal al reaccionar con una base. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Química','Teoría','Sistematizamos las SALES HALOIDEAS ACIDAS: sustitución parcial de los hidrógenos de un hidrácido por un metal, con el prefijo ácido en su nombre, para formular estas sales. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Química','Producción','Resolvemos en parejas una serie de sales haloideas ácidas con su fórmula y nombre, y elaboramos una guía práctica que compartimos con el curso. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Química','Valoración','¿Qué aprendí sobre las sales ácidas? ¿Cómo lo aprendí con el ácido sulfhídrico? ¿Para qué me sirve dominar la formulación? ¿Qué dificultades tuve? Comprendimos que estas sales conservan hidrógeno del ácido de origen. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Química','SER','Persevera con paciencia ante los ejercicios de formulación.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Química','SABER','Explica la formación y nomenclatura de las sales haloideas ácidas.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Química','HACER','Formula sales haloideas ácidas por sustitución parcial de hidrógenos.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Sales que guardan un hidrógeno del ácido.',
      'Formamos sales haloideas que conservan hidrógeno.',
      'investigativa',6,'basicos','bs_0_10',9,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T3 · Las sales haloideas básicas y dobles
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Química' AND grado='3°' AND trimestre=3
      AND titulo='Las sales haloideas básicas y dobles';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Química','3°',3,
      'Las sales haloideas básicas y dobles',
      'Estudia las sales haloideas básicas (que conservan grupos oxhidrilo) y las dobles (con dos metales distintos), y su nomenclatura. Sirve para formular sales complejas derivadas de los hidrácidos.',
      4, 6, 'Educación científica y tecnológica', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Química','Práctica','Partimos de la comparación de sales (unas que conservan el grupo oxhidrilo de la base y otras que reúnen dos metales distintos) y buscamos qué las diferencia de una sal neutra. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Química','Teoría','Sistematizamos las SALES HALOIDEAS BASICAS Y DOBLES: básicas que conservan grupos oxhidrilo y dobles que reúnen dos metales distintos con un no metal, para formular estas sales. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Química','Producción','Elaboramos en grupos un cuadro comparativo entre sal neutra, básica y doble con ejemplos formulados, y lo presentamos como material de consulta del curso. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Química','Valoración','¿Qué aprendí sobre estas sales? ¿Cómo lo aprendí comparándolas? ¿Para qué me sirve reconocer sales complejas? ¿Qué dificultades tuve? Comprendimos que las sales básicas guardan oxhidrilo y las dobles reúnen dos metales. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Química','SER','Trabaja con orden y precisión en el análisis comparativo.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Química','SABER','Explica la formación de las sales haloideas básicas y dobles.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Química','HACER','Formula y nombra sales haloideas básicas y dobles.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Sales con oxhidrilo o con dos metales.',
      'Formamos sales haloideas básicas y dobles.',
      'integrada',6,'basicos','bs_0_10',10,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T3 · Las oxisales neutras
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Química' AND grado='3°' AND trimestre=3
      AND titulo='Las oxisales neutras';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Química','3°',3,
      'Las oxisales neutras',
      'Presenta las oxisales neutras, formadas por un metal y un radical de oxácido (ácido más base), y su nomenclatura en ato o ito. Sirve para reconocer nitratos, sulfatos y carbonatos usados en fertilizantes y minería.',
      1, 6, 'Educación productiva territorial', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Química','Práctica','Partimos de productos del agro y la minería (el nitrato de los fertilizantes, el sulfato de cobre, el carbonato de calcio) y localizamos el radical de oxácido que contienen. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Química','Teoría','Sistematizamos las OXISALES NEUTRAS: metal más radical de un oxácido, obtenidas de un ácido con una base, con nomenclatura terminada en ato o ito, para formular estas sales oxigenadas. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Química','Producción','Construimos en grupos un fichero de ocho oxisales de uso productivo con su fórmula y nombre, y lo exhibimos junto a los productos que las contienen. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Química','Valoración','¿Qué aprendí sobre las oxisales? ¿Cómo lo aprendí con fertilizantes y minerales? ¿Para qué me sirve en la producción de mi región? ¿Qué dificultades tuve? Comprendimos que las oxisales unen un metal con un radical de oxácido. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Química','SER','Valora el aporte de las sales a la agricultura y la minería.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Química','SABER','Explica la formación y nomenclatura de las oxisales neutras.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Química','HACER','Formula y nombra oxisales neutras a partir de ácido y base.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Sales con oxígeno para el campo y la mina.',
      'Formamos y nombramos las sales derivadas de los oxácidos.',
      'productiva',6,'mixto','bs_0_10',10,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T3 · Las oxisales ácidas
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Química' AND grado='3°' AND trimestre=3
      AND titulo='Las oxisales ácidas';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Química','3°',3,
      'Las oxisales ácidas',
      'Aborda las oxisales ácidas, que conservan hidrógeno del oxácido, y su nomenclatura, como el bicarbonato de sodio. Sirve para reconocer sales de uso cotidiano en la cocina y la salud.',
      2, 6, 'Educación en convivencia con la naturaleza y salud comunitaria', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Química','Práctica','Partimos de una sal muy usada en el hogar (el bicarbonato de sodio de la cocina y de los remedios caseros) e indagamos por qué conserva un hidrógeno del ácido de origen. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Química','Teoría','Sistematizamos las OXISALES ACIDAS: sustitución parcial de los hidrógenos de un oxácido por un metal, con el prefijo bi o la palabra ácido, para formular sales como el bicarbonato. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Química','Producción','Investigamos con la comunidad tres usos del bicarbonato en la cocina y la salud, y elaboramos una ficha ilustrada con su fórmula y sus aplicaciones. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Química','Valoración','¿Qué aprendí sobre las oxisales ácidas? ¿Cómo lo aprendí con el bicarbonato? ¿Para qué me sirve en mi hogar? ¿Qué dificultades tuve? Comprendimos que estas sales conservan hidrógeno del oxácido. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Química','SER','Aprecia los saberes del hogar que emplean sales cotidianas.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Química','SABER','Explica la formación y nomenclatura de las oxisales ácidas.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Química','HACER','Formula oxisales ácidas por sustitución parcial de hidrógenos.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'El bicarbonato: una sal que guarda hidrógeno.',
      'Formamos oxisales que conservan hidrógeno del ácido.',
      'cultural',6,'mixto','bs_0_10',10,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T3 · Las oxisales básicas y dobles
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Química' AND grado='3°' AND trimestre=3
      AND titulo='Las oxisales básicas y dobles';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Química','3°',3,
      'Las oxisales básicas y dobles',
      'Estudia las oxisales básicas (que conservan grupos oxhidrilo) y las dobles (con dos metales o dos radicales), y su nomenclatura. Sirve para formular sales oxigenadas complejas del entorno.',
      3, 6, 'Educación científica y tecnológica', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Química','Práctica','Partimos de la comparación de oxisales (unas que conservan el grupo oxhidrilo y otras que reúnen dos metales distintos) y buscamos qué las diferencia de una oxisal neutra. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Química','Teoría','Sistematizamos las OXISALES BASICAS Y DOBLES: básicas que conservan grupos oxhidrilo y dobles que reúnen dos metales o dos radicales, para formular estas sales oxigenadas complejas. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Química','Producción','Elaboramos en grupos un cuadro comparativo entre oxisal neutra, básica y doble con ejemplos formulados, y lo socializamos con el curso. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Química','Valoración','¿Qué aprendí sobre estas oxisales? ¿Cómo lo aprendí comparándolas? ¿Para qué me sirve reconocer sales complejas? ¿Qué dificultades tuve? Comprendimos que las básicas guardan oxhidrilo y las dobles reúnen dos metales. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Química','SER','Muestra rigor y atención en el análisis de las fórmulas.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Química','SABER','Explica la formación de las oxisales básicas y dobles.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Química','HACER','Formula y nombra oxisales básicas y dobles.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Oxisales con oxhidrilo o con dos metales.',
      'Formamos oxisales básicas y dobles.',
      'investigativa',6,'basicos','bs_0_10',11,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T3 · Los compuestos de coordinación y los iones complejos
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Química' AND grado='3°' AND trimestre=3
      AND titulo='Los compuestos de coordinación y los iones complejos';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Química','3°',3,
      'Los compuestos de coordinación y los iones complejos',
      'Presenta los compuestos de coordinación, con un átomo central metálico y ligandos, y los iones complejos positivos y negativos. Sirve para introducir la química de los metales de transición y sus aplicaciones.',
      4, 6, 'Educación científica y tecnológica', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Química','Práctica','Partimos de aplicaciones reales (los pigmentos y los procesos que fijan metales en la industria) e investigamos cómo un metal central se rodea de ligandos para formar un complejo. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Química','Teoría','Sistematizamos los COMPUESTOS DE COORDINACION: átomo central metálico, ligandos que donan pares de electrones y el índice de coordinación, con iones complejos positivos y negativos, para introducir esta química. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Química','Producción','Construimos en grupos un modelo de un ion complejo con su átomo central y sus ligandos, y explicamos su estructura y usos ante el curso. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Química','Valoración','¿Qué aprendí sobre los complejos? ¿Cómo lo aprendí con el modelo? ¿Para qué me sirve conocer los metales de transición? ¿Qué dificultades tuve? Comprendimos que un complejo reúne un átomo central y sus ligandos. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Química','SER','Aprecia la complejidad y la utilidad de la química moderna.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Química','SABER','Explica los compuestos de coordinación y los iones complejos.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Química','HACER','Identifica el átomo central, los ligandos y la carga de un ion complejo.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Un metal rodeado de ligandos que lo abrazan.',
      'Reconocemos los iones complejos y sus ligandos.',
      'integrada',6,'tecnologicos','bs_0_10',11,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;
