-- ════════════════════════════════════════════════════════════════════
-- AMPLIACIÓN — Secundaria · Física · 6° · T1/T2/T3 (+24 temas oficiales)
-- ════════════════════════════════════════════════════════════════════
-- FUENTE OFICIAL: Texto de aprendizaje 2025 (Física, 6° Secundaria).
-- Patrón idempotente: cada bloque crea el contenido solo si no existe y su
-- secuencia solo si el contenido no tiene una. Re-ejecutar es seguro.
-- ⚠️ semana_sugerida = posición 1-4 dentro del PDC (CHECK), NO semana del trimestre.
-- ════════════════════════════════════════════════════════════════════

-- ──────────────────────────────────────────────────────────
-- T1 · La carga eléctrica y la electrización de los cuerpos
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Física' AND grado='6°' AND trimestre=1
      AND titulo='La carga eléctrica y la electrización de los cuerpos';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Física','6°',1,
      'La carga eléctrica y la electrización de los cuerpos',
      'Aborda la carga eléctrica como propiedad del electrón y el protón, su unidad el coulomb y la ley de conservación de la carga. Explica cómo los cuerpos se electrizan por frotamiento, contacto e inducción.',
      1, 6, 'Educación intracultural, intercultural y plurilingüe', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Física','Práctica','Partimos de chispas y atracciones que vivimos a diario (la chompa de lana que chispea en las noches secas del altiplano, el globo frotado que atrae papelitos, los rayos de las tormentas de febrero) y nos preguntamos qué se transfiere entre los cuerpos. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Física','Teoría','Sistematizamos la CARGA ELÉCTRICA: el electrón y el protón, el coulomb y sus submúltiplos, la ley de conservación de la carga y las formas de electrización por frotamiento, contacto e inducción, para explicar la electricidad estática. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Física','Producción','Construimos en grupos un electroscopio casero con un frasco, alambre y láminas de papel de aluminio, probamos distintos cuerpos frotados y presentamos nuestras observaciones al curso. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Física','Valoración','Nos preguntamos: ¿Qué aprendí sobre la carga eléctrica? ¿Cómo lo aprendí? ¿Para qué me sirve al explicar los rayos? ¿Qué dificultades tuve al distinguir las formas de electrización? Comprendemos que la carga no se crea ni se destruye, solo se transfiere. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Física','SER','Valora los saberes de las comunidades andinas sobre las tormentas eléctricas y su prevención.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Física','SABER','Comprende la carga eléctrica, su conservación y las formas de electrización.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Física','HACER','Electriza cuerpos por frotamiento e inducción y verifica la carga con un electroscopio.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'La electricidad empieza en el átomo.',
      'La carga eléctrica se conserva y pasa de un cuerpo a otro.',
      'ludica',6,'basicos','bs_0_10',2,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T1 · La ley de Coulomb y la fuerza entre cargas
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Física' AND grado='6°' AND trimestre=1
      AND titulo='La ley de Coulomb y la fuerza entre cargas';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Física','6°',1,
      'La ley de Coulomb y la fuerza entre cargas',
      'Estudia la ley de Coulomb, que relaciona la fuerza eléctrica con el producto de las cargas y el inverso del cuadrado de la distancia. Junto con la ley de signos permite predecir atracciones y repulsiones.',
      2, 6, 'Educación para la convivencia con valores sociocomunitarios', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Física','Práctica','Partimos de atracciones y repulsiones que observamos (dos globos frotados que se apartan colgados de hilos, el cabello que se eriza al peinarse en el clima seco de Oruro, los papelitos que saltan hacia la regla frotada) y medimos cómo cambian con la distancia. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Física','Teoría','Sistematizamos la LEY DE COULOMB: la fuerza eléctrica, la constante de Coulomb, la proporcionalidad con el producto de las cargas, el inverso del cuadrado de la distancia y la ley de signos, para calcular la interacción entre cargas puntuales. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Física','Producción','Armamos en grupos un péndulo electrostático con bolitas de plastoformo forradas en aluminio, observamos atracción y repulsión a distintas distancias y contrastamos con el cálculo ante el curso. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Física','Valoración','Nos preguntamos: ¿Qué aprendí sobre la ley de Coulomb? ¿Cómo lo aprendí? ¿Para qué me sirve al predecir fuerzas eléctricas? ¿Qué dificultades tuve con el inverso del cuadrado? Comprendemos que cargas iguales se repelen y contrarias se atraen con una ley precisa. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Física','SER','Actúa con honestidad y respeto al registrar y compartir los datos de su experimento.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Física','SABER','Comprende la ley de Coulomb y la ley de signos entre cargas eléctricas.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Física','HACER','Calcula la fuerza eléctrica entre dos cargas puntuales aplicando la ley de Coulomb.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Las cargas se atraen o se rechazan con ley.',
      'La fuerza eléctrica crece con las cargas y cae con la distancia.',
      'investigativa',6,'basicos','bs_0_10',2,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T1 · El principio de superposición de fuerzas eléctricas
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Física' AND grado='6°' AND trimestre=1
      AND titulo='El principio de superposición de fuerzas eléctricas';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Física','6°',1,
      'El principio de superposición de fuerzas eléctricas',
      'Analiza cómo se calcula la fuerza total sobre una carga cuando varias cargas actúan a la vez, sumando vectorialmente cada aporte. Es la base para resolver configuraciones de cargas en triángulos y cuadrados.',
      3, 6, 'Educación para la producción', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Física','Práctica','Partimos de situaciones donde varios efectos se combinan (varias personas que jalan un aguayo cargado en la feria, varios parlantes que suenan a la vez, varios imanes de la pizarra actuando juntos) y nos preguntamos cómo sumar aportes que apuntan en distintas direcciones. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Física','Teoría','Sistematizamos el PRINCIPIO DE SUPERPOSICIÓN: la fuerza de cada carga calculada con la ley de Coulomb, la descomposición en componentes, la suma vectorial y la fuerza resultante, para resolver sistemas de tres o más cargas. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Física','Producción','Resolvemos en grupos la fuerza sobre una carga ubicada en la esquina de un cuadrado y en un triángulo rectángulo, representamos los vectores a escala en papel milimetrado y exponemos el procedimiento al curso. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Física','Valoración','Nos preguntamos: ¿Qué aprendí sobre la superposición de fuerzas? ¿Cómo lo aprendí? ¿Para qué me sirve al analizar varias cargas? ¿Qué dificultades tuve al sumar componentes? Comprendemos que el efecto total es la suma ordenada de todos los aportes. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Física','SER','Valora el aporte de cada integrante del equipo en la resolución de problemas comunes.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Física','SABER','Comprende el principio de superposición aplicado a fuerzas eléctricas.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Física','HACER','Calcula la fuerza resultante sobre una carga en configuraciones de varias cargas.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Cada carga aporta y todo se suma.',
      'La fuerza total sobre una carga es la suma vectorial de cada aporte.',
      'integrada',6,'tecnologicos','bs_0_10',3,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T1 · El campo eléctrico y sus líneas de fuerza
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Física' AND grado='6°' AND trimestre=1
      AND titulo='El campo eléctrico y sus líneas de fuerza';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Física','6°',1,
      'El campo eléctrico y sus líneas de fuerza',
      'Introduce el campo eléctrico como la región donde una carga ejerce su influencia, medido con una carga de prueba. Las líneas de fuerza y el campo uniforme permiten visualizar y calcular esa influencia en el espacio.',
      4, 6, 'Educación en convivencia con la Madre Tierra y salud comunitaria', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Física','Práctica','Partimos de influencias eléctricas a distancia (la pantalla del televisor que atrae el polvo, el pararrayos que protege la escuela, el aire cargado antes de una tormenta en el altiplano) y nos preguntamos cómo actúa una carga donde no la tocamos. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Física','Teoría','Sistematizamos el CAMPO ELÉCTRICO: la carga de prueba, la intensidad de campo y sus unidades, las líneas de fuerza que salen de las cargas positivas y entran a las negativas, y el campo constante entre placas, para describir la influencia eléctrica en el espacio. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Física','Producción','Elaboramos en grupos maquetas y dibujos a escala de las líneas de campo de una carga, de dos cargas iguales y de un dipolo, y explicamos con ellas la protección del pararrayos ante el curso. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Física','Valoración','Nos preguntamos: ¿Qué aprendí sobre el campo eléctrico? ¿Cómo lo aprendí? ¿Para qué me sirve al entender los pararrayos? ¿Qué dificultades tuve al dibujar las líneas? Comprendemos que toda carga modifica el espacio a su alrededor. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Física','SER','Toma conciencia de la prevención de riesgos eléctricos por tormentas en su comunidad.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Física','SABER','Comprende el campo eléctrico, su intensidad y sus líneas de fuerza.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Física','HACER','Calcula la intensidad de campo eléctrico y representa sus líneas de fuerza.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'La carga transforma el espacio que la rodea.',
      'El campo eléctrico describe la influencia de una carga en el espacio.',
      'creativa',6,'mixto','bs_0_10',3,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T1 · El potencial eléctrico y la diferencia de potencial
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Física' AND grado='6°' AND trimestre=1
      AND titulo='El potencial eléctrico y la diferencia de potencial';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Física','6°',1,
      'El potencial eléctrico y la diferencia de potencial',
      'Estudia el potencial eléctrico y la diferencia de potencial o voltaje como el trabajo por unidad de carga. Explica qué significan los voltios de pilas, baterías y enchufes, y su relación con el campo uniforme.',
      1, 6, 'Educación para la producción', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Física','Práctica','Partimos de los voltios que nos rodean (la pila de 1,5 V del control, la batería de 12 V del minibús, el enchufe domiciliario de 220 V) y nos preguntamos qué mide realmente ese número en cada fuente. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Física','Teoría','Sistematizamos el POTENCIAL ELÉCTRICO: el voltio, la diferencia de potencial, el trabajo para mover una carga, el principio de superposición de potenciales y la relación con el campo eléctrico uniforme, para entender el voltaje de las fuentes. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Física','Producción','Medimos en grupos con un multímetro el voltaje de pilas nuevas y usadas, solas y conectadas en serie, organizamos los datos en una tabla y presentamos las conclusiones al curso. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Física','Valoración','Nos preguntamos: ¿Qué aprendí sobre la diferencia de potencial? ¿Cómo lo aprendí? ¿Para qué me sirve al usar pilas y enchufes? ¿Qué dificultades tuve al relacionarla con el trabajo? Comprendemos que el voltaje expresa la energía disponible por cada unidad de carga. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Física','SER','Muestra responsabilidad en el manejo seguro de fuentes de voltaje del hogar.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Física','SABER','Comprende el potencial eléctrico y la diferencia de potencial como trabajo por unidad de carga.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Física','HACER','Calcula diferencias de potencial y las mide con el multímetro en fuentes reales.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'El voltaje es energía lista para trabajar.',
      'La diferencia de potencial mide el trabajo por unidad de carga.',
      'investigativa',6,'tecnologicos','bs_0_10',4,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T1 · Los generadores electrostáticos: Van de Graaff y botella de Leyden
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Física' AND grado='6°' AND trimestre=1
      AND titulo='Los generadores electrostáticos: Van de Graaff y botella de Leyden';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Física','6°',1,
      'Los generadores electrostáticos: Van de Graaff y botella de Leyden',
      'Presenta los dispositivos que acumulan carga eléctrica: el generador de Van de Graaff y la botella de Leyden. Permite experimentar la acumulación y descarga de la electricidad estática de forma segura.',
      2, 6, 'Educación para la despatriarcalización', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Física','Práctica','Partimos de experiencias con electricidad acumulada (el cabello erizado al tocar la esfera en un museo interactivo, el chispazo al bajar del auto, la manija metálica que nos sacude en días secos) y nos preguntamos dónde se guarda esa carga. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Física','Teoría','Sistematizamos los GENERADORES ELECTROSTÁTICOS: el generador de Van de Graaff con su banda, peine y esfera, la botella de Leyden como primer acumulador, la carga por frotamiento continuo y la descarga, para comprender la acumulación de electricidad estática. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Física','Producción','Construimos en equipos mixtos una botella de Leyden con una botella forrada en aluminio, agua y un clavo, la cargamos frotando un globo y demostramos su descarga controlada ante el curso. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Física','Valoración','Nos preguntamos: ¿Qué aprendí sobre los generadores electrostáticos? ¿Cómo lo aprendí? ¿Para qué me sirve al entender la acumulación de carga? ¿Qué dificultades tuve al construir el dispositivo? Comprendemos que la carga puede almacenarse y liberarse cuando queremos. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Física','SER','Promueve la participación igualitaria de mujeres y hombres en la experimentación científica.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Física','SABER','Comprende el funcionamiento del generador de Van de Graaff y de la botella de Leyden.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Física','HACER','Construye una botella de Leyden y demuestra la acumulación y descarga de carga.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Máquinas que juntan y guardan carga.',
      'El Van de Graaff y la botella de Leyden acumulan carga eléctrica.',
      'creativa',6,'mixto','bs_0_10',4,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T1 · Los capacitores y la capacitancia
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Física' AND grado='6°' AND trimestre=1
      AND titulo='Los capacitores y la capacitancia';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Física','6°',1,
      'Los capacitores y la capacitancia',
      'Estudia el capacitor como dispositivo que almacena carga y energía eléctrica, y la capacitancia medida en faradios. Aborda el capacitor de placas paralelas, el papel del dieléctrico y la clasificación por materiales.',
      3, 6, 'Educación para la producción', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Física','Práctica','Partimos de aparatos que guardan energía por un instante (el flash del celular que se recarga antes de disparar, el ventilador que arranca con un empujón eléctrico, la radio que sigue sonando un momento al desenchufarla) y buscamos el componente responsable. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Física','Teoría','Sistematizamos la CAPACITANCIA: el capacitor de placas paralelas, el faradio y sus submúltiplos, la relación entre carga, voltaje y capacitancia, el dieléctrico y la clasificación de capacitores por su material, para entender el almacenamiento de energía eléctrica. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Física','Producción','Elaboramos en grupos un capacitor casero con láminas de papel de aluminio y plástico como dieléctrico, e identificamos capacitores reales en una placa de aparato en desuso, exponiendo sus valores al curso. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Física','Valoración','Nos preguntamos: ¿Qué aprendí sobre los capacitores? ¿Cómo lo aprendí? ¿Para qué me sirve al entender los aparatos electrónicos? ¿Qué dificultades tuve con las unidades? Comprendemos que la energía eléctrica puede almacenarse entre dos placas para usarse a tiempo. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Física','SER','Valora el aprovechamiento responsable de los aparatos electrónicos y sus componentes.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Física','SABER','Comprende la capacitancia y el funcionamiento del capacitor de placas paralelas.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Física','HACER','Calcula la carga y la capacitancia de un capacitor a partir de sus datos.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Placas que guardan energía eléctrica.',
      'El capacitor almacena carga según su capacitancia en faradios.',
      'productiva',6,'tecnologicos','bs_0_10',4,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T1 · La asociación de capacitores en serie y en paralelo
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Física' AND grado='6°' AND trimestre=1
      AND titulo='La asociación de capacitores en serie y en paralelo';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Física','6°',1,
      'La asociación de capacitores en serie y en paralelo',
      'Analiza cómo se combinan los capacitores en serie, en paralelo y en forma mixta, y cómo calcular la capacitancia equivalente. Permite dimensionar el almacenamiento de carga en circuitos reales.',
      4, 6, 'Educación para la convivencia con valores sociocomunitarios', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Física','Práctica','Partimos de la idea de juntar recipientes para almacenar más (los turriles de agua conectados en una comunidad, las pilas agrupadas de una linterna, los estantes combinados de un depósito) y nos preguntamos cómo se combinan los capacitores para guardar carga. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Física','Teoría','Sistematizamos la ASOCIACIÓN DE CAPACITORES: la conexión en serie con la inversa de la capacitancia, la conexión en paralelo con la suma directa, la asociación mixta y la carga almacenada en cada caso, para calcular la capacitancia equivalente de un circuito. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Física','Producción','Resolvemos en grupos circuitos de capacitores en serie, paralelo y mixtos, armamos los esquemas en el cuaderno con simbología correcta y verificamos un caso con capacitores reales ante el curso. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Física','Valoración','Nos preguntamos: ¿Qué aprendí sobre la asociación de capacitores? ¿Cómo lo aprendí? ¿Para qué me sirve al analizar circuitos? ¿Qué dificultades tuve con la conexión en serie? Comprendemos que la forma de conectarse define cuánto puede almacenar el conjunto. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Física','SER','Reconoce que organizarse de distintas maneras multiplica la capacidad del grupo.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Física','SABER','Comprende la asociación de capacitores en serie, paralelo y mixta.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Física','HACER','Calcula la capacitancia equivalente y la carga de una asociación de capacitores.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Capacitores que trabajan en equipo.',
      'En serie y en paralelo los capacitores suman capacidades distintas.',
      'integrada',6,'tecnologicos','bs_0_10',4,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T2 · La corriente eléctrica continua y alterna
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Física' AND grado='6°' AND trimestre=2
      AND titulo='La corriente eléctrica continua y alterna';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Física','6°',2,
      'La corriente eléctrica continua y alterna',
      'Estudia la corriente eléctrica como movimiento de cargas en los conductores, sus clases continua y alterna, y la intensidad medida en amperios. Explica las etiquetas CC y CA de los aparatos del hogar.',
      1, 6, 'Educación para la producción', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Física','Práctica','Partimos de las fuentes que usamos a diario (la pila de la linterna que da corriente continua, el enchufe de 220 V y 50 Hz de la red de ENDE, las etiquetas CC y CA de los cargadores) y comparamos qué tipo de corriente entrega cada una. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Física','Teoría','Sistematizamos la CORRIENTE ELÉCTRICA: el movimiento de cargas en los conductores, la corriente continua de pilas y baterías, la corriente alterna del consumo domiciliario, la intensidad en amperios y la densidad de corriente, para caracterizar el flujo eléctrico. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Física','Producción','Armamos en grupos un circuito simple con pila, foco y cables, calculamos la carga que circula en un tiempo dado y elaboramos un cuadro comparativo entre corriente continua y alterna con etiquetas reales de aparatos. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Física','Valoración','Nos preguntamos: ¿Qué aprendí sobre la corriente eléctrica? ¿Cómo lo aprendí? ¿Para qué me sirve al leer las etiquetas de los aparatos? ¿Qué dificultades tuve al calcular la intensidad? Comprendemos que la electricidad útil es el movimiento ordenado de las cargas. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Física','SER','Valora la energía eléctrica como recurso productivo de su comunidad.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Física','SABER','Comprende la corriente eléctrica, sus clases y la intensidad en amperios.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Física','HACER','Calcula la intensidad de corriente a partir de la carga y el tiempo en casos reales.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Las cargas se ponen en movimiento.',
      'La corriente es el flujo de cargas, continua en pilas y alterna en la red.',
      'investigativa',6,'tecnologicos','bs_0_10',5,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T2 · La resistencia eléctrica y la ley de Pouillet
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Física' AND grado='6°' AND trimestre=2
      AND titulo='La resistencia eléctrica y la ley de Pouillet';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Física','6°',2,
      'La resistencia eléctrica y la ley de Pouillet',
      'Analiza la resistencia eléctrica como la oposición de los materiales al paso de la corriente y la resistividad como propiedad de cada material. La ley de Pouillet relaciona la resistencia con la longitud y la sección del conductor.',
      2, 6, 'Educación intracultural, intercultural y plurilingüe', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Física','Práctica','Partimos de conductores que se comportan distinto (el alambre de la estufa que se pone al rojo, los cables gruesos de la acometida y los delgados del timbre, el cable largo que llega debilitado al fondo del lote) y nos preguntamos de qué depende la oposición al paso de la corriente. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Física','Teoría','Sistematizamos la RESISTENCIA ELÉCTRICA: el ohmio, la resistividad propia de cada material, la ley de Pouillet con la longitud y la sección transversal del conductor, y su variación con la temperatura, para dimensionar los conductores de una instalación. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Física','Producción','Medimos en grupos con el multímetro la resistencia de minas de grafito de distinta longitud y grosor, graficamos los resultados y verificamos la ley de Pouillet presentando el informe al curso. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Física','Valoración','Nos preguntamos: ¿Qué aprendí sobre la resistencia eléctrica? ¿Cómo lo aprendí? ¿Para qué me sirve al elegir un cable? ¿Qué dificultades tuve con la resistividad? Comprendemos que el material, el largo y el grosor definen cuánto resiste un conductor. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Física','SER','Valora los conocimientos de los electricistas de su comunidad sobre los materiales conductores.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Física','SABER','Comprende la resistencia, la resistividad y la ley de Pouillet.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Física','HACER','Calcula la resistencia de un conductor a partir de su material, longitud y sección.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Cada material resiste a su manera.',
      'La resistencia depende del material, su longitud y su grosor.',
      'productiva',6,'mixto','bs_0_10',5,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T2 · La ley de Ohm y la fuerza electromotriz
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Física' AND grado='6°' AND trimestre=2
      AND titulo='La ley de Ohm y la fuerza electromotriz';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Física','6°',2,
      'La ley de Ohm y la fuerza electromotriz',
      'Estudia la ley de Ohm, que relaciona voltaje, corriente y resistencia, y la fuerza electromotriz de los generadores. Es la herramienta central para calcular cualquier circuito eléctrico básico.',
      3, 6, 'Educación para la convivencia con valores sociocomunitarios', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Física','Práctica','Partimos de observaciones sobre el flujo eléctrico (el foco que brilla menos con una pila gastada, el cargador que entrega más corriente a menor resistencia, la ducha eléctrica que exige más amperios) y buscamos la relación entre las tres magnitudes. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Física','Teoría','Sistematizamos la LEY DE OHM: la relación entre voltaje, intensidad y resistencia, los generadores y su fuerza electromotriz, la resistencia interna y el circuito eléctrico básico, para calcular corrientes y caídas de voltaje. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Física','Producción','Verificamos en grupos la ley de Ohm midiendo corriente y voltaje sobre una resistencia con distintas pilas, graficamos voltaje contra corriente y obtenemos la resistencia de la pendiente ante el curso. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Física','Valoración','Nos preguntamos: ¿Qué aprendí sobre la ley de Ohm? ¿Cómo lo aprendí? ¿Para qué me sirve al revisar un circuito? ¿Qué dificultades tuve al despejar las variables? Comprendemos que conocer dos magnitudes eléctricas nos permite hallar la tercera. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Física','SER','Actúa con rigurosidad y cooperación en la verificación experimental de una ley física.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Física','SABER','Comprende la ley de Ohm y la fuerza electromotriz de un generador.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Física','HACER','Calcula voltaje, corriente o resistencia aplicando la ley de Ohm en circuitos simples.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Voltaje, corriente y resistencia se relacionan.',
      'La ley de Ohm une el voltaje, la corriente y la resistencia.',
      'investigativa',6,'tecnologicos','bs_0_10',6,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T2 · La asociación de resistencias en serie, paralelo y mixta
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Física' AND grado='6°' AND trimestre=2
      AND titulo='La asociación de resistencias en serie, paralelo y mixta';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Física','6°',2,
      'La asociación de resistencias en serie, paralelo y mixta',
      'Analiza las conexiones de resistencias en serie, en paralelo y mixtas, y el cálculo de la resistencia equivalente. Explica por qué la instalación domiciliaria se hace en paralelo y qué pasa cuando un elemento falla.',
      4, 6, 'Educación en convivencia con la Madre Tierra y salud comunitaria', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Física','Práctica','Partimos de circuitos que conocemos (las luces navideñas en serie que se apagan todas por un foco quemado, los enchufes de la casa en paralelo que funcionan independientes, la extensión con varios aparatos conectados) y comparamos ambas formas de conexión. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Física','Teoría','Sistematizamos la ASOCIACIÓN DE RESISTENCIAS: la conexión en serie con suma directa, la conexión en paralelo con la inversa, la asociación mixta y la resistencia equivalente, para analizar la distribución de corriente y voltaje en un circuito. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Física','Producción','Armamos en grupos circuitos con foquitos en serie y en paralelo, comprobamos qué ocurre al retirar un foco en cada caso y calculamos la resistencia equivalente presentando el contraste al curso. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Física','Valoración','Nos preguntamos: ¿Qué aprendí sobre la asociación de resistencias? ¿Cómo lo aprendí? ¿Para qué me sirve al entender la instalación de mi casa? ¿Qué dificultades tuve con el cálculo en paralelo? Comprendemos que la forma de conexión decide cómo se reparte la energía. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Física','SER','Toma conciencia del uso eficiente de la energía eléctrica para cuidar la Madre Tierra.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Física','SABER','Comprende las asociaciones de resistencias y la resistencia equivalente.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Física','HACER','Calcula la resistencia equivalente de circuitos en serie, paralelo y mixtos.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Un mismo circuito, muchas maneras de conectar.',
      'En serie la corriente es una; en paralelo el voltaje se comparte.',
      'productiva',6,'tecnologicos','bs_0_10',6,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T2 · El voltímetro y el amperímetro en el circuito
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Física' AND grado='6°' AND trimestre=2
      AND titulo='El voltímetro y el amperímetro en el circuito';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Física','6°',2,
      'El voltímetro y el amperímetro en el circuito',
      'Estudia los instrumentos de medición eléctrica: el voltímetro que se conecta en paralelo y el amperímetro que se conecta en serie. Explica el papel de la resistencia interna para lograr mediciones precisas y seguras.',
      1, 6, 'Educación para la despatriarcalización', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Física','Práctica','Partimos del trabajo de quienes miden la electricidad (la electricista que revisa el voltaje de un enchufe con su multímetro, el técnico que verifica la corriente de una bomba de agua, la lectura del medidor domiciliario) y nos preguntamos cómo se conecta cada instrumento. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Física','Teoría','Sistematizamos los INSTRUMENTOS DE MEDICIÓN ELÉCTRICA: el voltímetro en paralelo con alta resistencia interna, el amperímetro en serie con baja resistencia interna, y el multímetro moderno, para medir voltaje y corriente sin alterar el circuito. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Física','Producción','Medimos en grupos el voltaje y la corriente en un circuito de foquitos, conectando correctamente el multímetro en paralelo y en serie, y registramos las lecturas en una tabla comparada con el cálculo. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Física','Valoración','Nos preguntamos: ¿Qué aprendí sobre el voltímetro y el amperímetro? ¿Cómo lo aprendí? ¿Para qué me sirve al diagnosticar un circuito? ¿Qué dificultades tuve con las conexiones? Comprendemos que medir bien exige conectar cada instrumento en el lugar correcto. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Física','SER','Reconoce que mujeres y hombres ejercen por igual los oficios técnicos de la electricidad.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Física','SABER','Comprende la conexión del voltímetro en paralelo y del amperímetro en serie.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Física','HACER','Mide voltajes y corrientes de un circuito conectando correctamente el multímetro.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Medir la electricidad sin alterarla.',
      'El voltímetro va en paralelo y el amperímetro en serie.',
      'integrada',6,'tecnologicos','bs_0_10',7,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T2 · La potencia eléctrica y el consumo domiciliario
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Física' AND grado='6°' AND trimestre=2
      AND titulo='La potencia eléctrica y el consumo domiciliario';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Física','6°',2,
      'La potencia eléctrica y el consumo domiciliario',
      'Aborda la potencia eléctrica en vatios, el kilovatio hora como unidad de consumo y el rendimiento de los aparatos. Permite leer la factura de electricidad y calcular el gasto de cada equipo del hogar.',
      2, 6, 'Educación para la despatriarcalización', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Física','Práctica','Partimos de la factura de electricidad del hogar (los kilovatios hora que cobra la distribuidora, la etiqueta de 100 W del foco, la ducha eléctrica que dispara el medidor) y nos preguntamos qué aparatos consumen más y por qué. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Física','Teoría','Sistematizamos la POTENCIA ELÉCTRICA: el vatio como energía por segundo, las fórmulas con voltaje, corriente y resistencia, el kilovatio hora, y el rendimiento de los aparatos, para calcular el consumo y el costo de la energía domiciliaria. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Física','Producción','Elaboramos en grupos una auditoría energética del hogar con las potencias y horas de uso de cada aparato, calculamos el consumo mensual en kilovatios hora y lo comparamos con la factura real ante el curso. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Física','Valoración','Nos preguntamos: ¿Qué aprendí sobre la potencia eléctrica? ¿Cómo lo aprendí? ¿Para qué me sirve al leer la factura de luz? ¿Qué dificultades tuve con el kilovatio hora? Comprendemos que conocer la potencia nos permite decidir un consumo justo y eficiente. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Física','SER','Promueve la corresponsabilidad de toda la familia en el uso y ahorro de la energía del hogar.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Física','SABER','Comprende la potencia eléctrica, el kilovatio hora y el rendimiento.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Física','HACER','Calcula el consumo y el costo mensual de los aparatos eléctricos del hogar.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Cuánta energía gastamos cada segundo.',
      'La potencia en vatios define el consumo y la factura de luz.',
      'productiva',6,'mixto','bs_0_10',7,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T2 · La ley de Joule y los efectos de la corriente eléctrica
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Física' AND grado='6°' AND trimestre=2
      AND titulo='La ley de Joule y los efectos de la corriente eléctrica';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Física','6°',2,
      'La ley de Joule y los efectos de la corriente eléctrica',
      'Estudia la ley de Joule, que cuantifica el calor generado por la corriente, y los efectos calorífico, luminoso, magnético, químico y fisiológico de la electricidad. Fundamenta la seguridad eléctrica en el hogar.',
      3, 6, 'Educación para la convivencia con valores sociocomunitarios', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Física','Práctica','Partimos de los efectos de la corriente en casa (la plancha y la ducha eléctrica que calientan, el foco que ilumina, el cable recalentado que huele a quemado, el riesgo de tocar un enchufe con manos mojadas) y clasificamos lo que la electricidad produce. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Física','Teoría','Sistematizamos la LEY DE JOULE: el calor generado por la corriente y la resistencia en el tiempo, y los efectos de la corriente: calorífico, luminoso, magnético, químico y sobre el cuerpo humano, para usar la electricidad con provecho y seguridad. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Física','Producción','Calculamos en grupos el calor que genera una ducha eléctrica en un baño de diez minutos y elaboramos una campaña de seguridad eléctrica para la unidad educativa con afiches y recomendaciones. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Física','Valoración','Nos preguntamos: ¿Qué aprendí sobre la ley de Joule? ¿Cómo lo aprendí? ¿Para qué me sirve al prevenir accidentes eléctricos? ¿Qué dificultades tuve con las unidades de energía? Comprendemos que el mismo efecto que nos calienta puede dañarnos si somos descuidados. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Física','SER','Asume la prevención de riesgos eléctricos como cuidado de la vida en comunidad.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Física','SABER','Comprende la ley de Joule y los efectos de la corriente eléctrica.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Física','HACER','Calcula el calor generado por un aparato eléctrico aplicando la ley de Joule.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'La corriente calienta, ilumina y también daña.',
      'La ley de Joule mide el calor que genera la corriente eléctrica.',
      'integrada',6,'tecnologicos','bs_0_10',8,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T2 · Las leyes de Kirchhoff y el análisis de circuitos
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Física' AND grado='6°' AND trimestre=2
      AND titulo='Las leyes de Kirchhoff y el análisis de circuitos';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Física','6°',2,
      'Las leyes de Kirchhoff y el análisis de circuitos',
      'Presenta las leyes de Kirchhoff: la ley de corrientes en los nodos y la ley de voltajes en las mallas. Permite analizar circuitos complejos que la ley de Ohm sola no puede resolver.',
      4, 6, 'Educación para la producción', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Física','Práctica','Partimos de redes donde el flujo se reparte (las cañerías de agua que se bifurcan en una urbanización, el tráfico que se divide en una rotonda de El Alto, los cables que se ramifican en el tablero de la casa) y nos preguntamos cómo se distribuye la corriente en cada rama. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Física','Teoría','Sistematizamos las LEYES DE KIRCHHOFF: el nodo y la malla, la primera ley donde la suma de corrientes que entran es igual a las que salen, y la segunda ley donde la suma de voltajes en una malla es nula, para resolver circuitos con varias ramas. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Física','Producción','Resolvemos en grupos un circuito de dos mallas planteando las ecuaciones de nodos y mallas, verificamos el balance de corrientes y voltajes y exponemos el procedimiento completo en un papelógrafo. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Física','Valoración','Nos preguntamos: ¿Qué aprendí sobre las leyes de Kirchhoff? ¿Cómo lo aprendí? ¿Para qué me sirve al analizar circuitos con ramas? ¿Qué dificultades tuve al plantear las ecuaciones? Comprendemos que la carga y la energía se conservan en cada punto del circuito. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Física','SER','Muestra perseverancia y orden en la resolución de problemas de varias etapas.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Física','SABER','Comprende las leyes de Kirchhoff de corrientes y de voltajes.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Física','HACER','Resuelve circuitos de varias mallas aplicando las leyes de Kirchhoff.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Todo lo que entra a un nodo, sale.',
      'Kirchhoff balancea corrientes en nodos y voltajes en mallas.',
      'investigativa',6,'basicos','bs_0_10',8,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T3 · El magnetismo y los imanes naturales y artificiales
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Física' AND grado='6°' AND trimestre=3
      AND titulo='El magnetismo y los imanes naturales y artificiales';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Física','6°',3,
      'El magnetismo y los imanes naturales y artificiales',
      'Estudia el magnetismo, los imanes naturales como la magnetita y los artificiales, sus polos y la fuerza entre ellos. Explica por qué los polos iguales se repelen y los distintos se atraen.',
      1, 6, 'Educación intracultural, intercultural y plurilingüe', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Física','Práctica','Partimos de los imanes que conocemos (la magnetita que aparece entre los minerales de las minas de Potosí, los imanes del refrigerador, el cierre magnético de una cartera) y exploramos qué materiales atraen y cuáles no. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Física','Teoría','Sistematizamos el MAGNETISMO: los imanes naturales como la magnetita y los artificiales, los polos norte y sur inseparables, la fuerza de atracción y repulsión entre polos y los materiales magnéticos, para caracterizar la interacción magnética. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Física','Producción','Clasificamos en grupos materiales del aula según su respuesta al imán, magnetizamos una aguja frotándola y presentamos un muestrario de materiales magnéticos y no magnéticos al curso. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Física','Valoración','Nos preguntamos: ¿Qué aprendí sobre los imanes? ¿Cómo lo aprendí? ¿Para qué me sirve al reconocer materiales magnéticos? ¿Qué dificultades tuve al explicar los polos? Comprendemos que el magnetismo es una propiedad de la materia con polos inseparables. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Física','SER','Valora los minerales del territorio boliviano y los saberes mineros sobre ellos.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Física','SABER','Comprende los imanes naturales y artificiales y la fuerza entre polos.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Física','HACER','Clasifica materiales según su comportamiento magnético y magnetiza una aguja.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'La piedra que atrae al hierro.',
      'Los imanes tienen polos que se atraen o se repelen con fuerza.',
      'cultural',6,'naturales','bs_0_10',9,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T3 · El campo magnético de los imanes y de la Tierra
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Física' AND grado='6°' AND trimestre=3
      AND titulo='El campo magnético de los imanes y de la Tierra';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Física','6°',3,
      'El campo magnético de los imanes y de la Tierra',
      'Analiza el campo magnético que produce un imán, su representación con líneas y vectores, y el campo magnético terrestre que orienta la brújula. Une la física con las formas de orientación de los pueblos.',
      2, 6, 'Educación intracultural, intercultural y plurilingüe', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Física','Práctica','Partimos de la orientación en el territorio (la brújula que siempre apunta al norte en una caminata por el salar de Uyuni, las limaduras que se ordenan alrededor de un imán, los saberes andinos de orientarse con el sol y las estrellas) y nos preguntamos qué guía a la aguja. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Física','Teoría','Sistematizamos el CAMPO MAGNÉTICO: las líneas de campo que van de norte a sur, la convención para representar el vector del campo, el campo producido por un imán y el campo magnético terrestre, para explicar la orientación de la brújula. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Física','Producción','Visualizamos en grupos el campo de distintos imanes con limaduras de hierro sobre una hoja, construimos una brújula casera con aguja magnetizada flotando en agua y trazamos el mapa de líneas observado. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Física','Valoración','Nos preguntamos: ¿Qué aprendí sobre el campo magnético? ¿Cómo lo aprendí? ¿Para qué me sirve al orientarme? ¿Qué dificultades tuve al dibujar las líneas? Comprendemos que vivimos dentro del campo magnético de la Tierra que nos orienta y protege. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Física','SER','Valora por igual la brújula y los saberes ancestrales de orientación de los pueblos.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Física','SABER','Comprende el campo magnético de un imán y el campo magnético terrestre.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Física','HACER','Representa las líneas de campo magnético y construye una brújula casera.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'La Tierra es un gran imán que nos orienta.',
      'El campo magnético de imanes y de la Tierra se dibuja con líneas.',
      'ludica',6,'mixto','bs_0_10',9,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T3 · La fuerza magnética sobre cargas en movimiento
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Física' AND grado='6°' AND trimestre=3
      AND titulo='La fuerza magnética sobre cargas en movimiento';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Física','6°',3,
      'La fuerza magnética sobre cargas en movimiento',
      'Estudia la fuerza que un campo magnético ejerce sobre una carga en movimiento y la regla de la mano derecha. Explica cómo el campo terrestre desvía la radiación cósmica que llega con más intensidad a las alturas.',
      3, 6, 'Educación en convivencia con la Madre Tierra y salud comunitaria', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Física','Práctica','Partimos de la radiación que nos llega del espacio (los rayos cósmicos que se estudian en el laboratorio de Chacaltaya, la mayor radiación que reciben las ciudades de altura como El Alto, las auroras cerca de los polos) y nos preguntamos qué desvía a esas partículas. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Física','Teoría','Sistematizamos la FUERZA MAGNÉTICA SOBRE CARGAS: la fuerza proporcional a la carga, la velocidad y el campo, la regla de la mano derecha, la trayectoria circular de la carga y el papel protector del campo terrestre, para explicar la desviación de partículas. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Física','Producción','Resolvemos en grupos problemas de fuerza magnética sobre cargas con la regla de la mano derecha y elaboramos una infografía sobre el campo terrestre como escudo de la vida frente a la radiación cósmica. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Física','Valoración','Nos preguntamos: ¿Qué aprendí sobre la fuerza magnética? ¿Cómo lo aprendí? ¿Para qué me sirve al entender la radiación en la altura? ¿Qué dificultades tuve con la regla de la mano derecha? Comprendemos que el campo magnético terrestre protege la vida en la Madre Tierra. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Física','SER','Toma conciencia del cuidado de la salud frente a la radiación propia de la altura.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Física','SABER','Comprende la fuerza magnética sobre una carga en movimiento.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Física','HACER','Calcula la fuerza magnética sobre una carga aplicando la regla de la mano derecha.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'El campo desvía a las cargas que se mueven.',
      'Una carga en movimiento siente una fuerza dentro del campo magnético.',
      'investigativa',6,'tecnologicos','bs_0_10',10,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T3 · Los campos magnéticos producidos por corrientes eléctricas
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Física' AND grado='6°' AND trimestre=3
      AND titulo='Los campos magnéticos producidos por corrientes eléctricas';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Física','6°',3,
      'Los campos magnéticos producidos por corrientes eléctricas',
      'Analiza cómo toda corriente eléctrica crea un campo magnético a su alrededor, desde el experimento de Oersted hasta el electroimán. Une la electricidad y el magnetismo en un solo fenómeno.',
      4, 6, 'Educación para la producción', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Física','Práctica','Partimos de imanes que se encienden y apagan (el electroimán que levanta chatarra en un taller, el timbre de la escuela, el parlante de la radio comunitaria) y nos preguntamos cómo la corriente puede producir magnetismo. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Física','Teoría','Sistematizamos el ELECTROMAGNETISMO: el experimento de Oersted, el campo magnético de un conductor recto y de una bobina, las fuerzas magnéticas entre corrientes y el electroimán, para comprender que la corriente produce campos magnéticos. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Física','Producción','Construimos en grupos un electroimán con un clavo, alambre de cobre y una pila, medimos cuántos clips levanta según el número de vueltas y presentamos la relación encontrada al curso. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Física','Valoración','Nos preguntamos: ¿Qué aprendí sobre el campo de las corrientes? ¿Cómo lo aprendí? ¿Para qué me sirve al entender los electroimanes? ¿Qué dificultades tuve al montar el dispositivo? Comprendemos que la electricidad y el magnetismo son caras de un mismo fenómeno. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Física','SER','Valora el ingenio técnico aplicado a las herramientas productivas de la comunidad.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Física','SABER','Comprende el campo magnético producido por corrientes y el electroimán.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Física','HACER','Construye un electroimán y verifica los factores que aumentan su fuerza.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'La corriente crea su propio imán.',
      'Toda corriente eléctrica genera un campo magnético a su alrededor.',
      'productiva',6,'mixto','bs_0_10',10,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T3 · El flujo magnético y la ley de Faraday
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Física' AND grado='6°' AND trimestre=3
      AND titulo='El flujo magnético y la ley de Faraday';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Física','6°',3,
      'El flujo magnético y la ley de Faraday',
      'Estudia el flujo magnético y la ley de Faraday de la inducción electromagnética, por la cual un campo magnético variable induce una corriente. Es el principio de los generadores que producen la electricidad del país.',
      1, 6, 'Educación para la producción', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Física','Práctica','Partimos de la generación de electricidad que conocemos (las turbinas de la hidroeléctrica de Zongo que giran con el agua, el dínamo que enciende el foco de la bicicleta, la cocina de inducción que calienta la olla) y nos preguntamos cómo el movimiento se vuelve corriente. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Física','Teoría','Sistematizamos la INDUCCIÓN ELECTROMAGNÉTICA: el flujo magnético a través de una espira, la ley de Faraday con la variación del flujo en el tiempo, la fem inducida y el número de vueltas de la bobina, para explicar la generación de electricidad. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Física','Producción','Generamos en grupos corriente moviendo un imán dentro de una bobina conectada a un LED o miliamperímetro, variamos la rapidez y las vueltas, y explicamos con Faraday la electricidad de las hidroeléctricas. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Física','Valoración','Nos preguntamos: ¿Qué aprendí sobre la ley de Faraday? ¿Cómo lo aprendí? ¿Para qué me sirve al entender de dónde viene la luz de mi casa? ¿Qué dificultades tuve con el flujo magnético? Comprendemos que casi toda nuestra electricidad nace de un imán en movimiento. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Física','SER','Valora las fuentes de energía del país y su aprovechamiento en armonía con la naturaleza.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Física','SABER','Comprende el flujo magnético y la ley de Faraday de la inducción.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Física','HACER','Genera corriente inducida con imán y bobina y calcula la fem inducida.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Mover un imán enciende una corriente.',
      'El flujo magnético variable induce corriente: ley de Faraday.',
      'creativa',6,'tecnologicos','bs_0_10',10,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T3 · Los motores eléctricos y los transformadores
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Física' AND grado='6°' AND trimestre=3
      AND titulo='Los motores eléctricos y los transformadores';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Física','6°',3,
      'Los motores eléctricos y los transformadores',
      'Analiza el motor eléctrico, que convierte energía eléctrica en movimiento, y el transformador, que sube o baja el voltaje según la relación de vueltas. Explica cómo la electricidad viaja desde las centrales hasta el hogar.',
      2, 6, 'Educación para la convivencia con valores sociocomunitarios', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Física','Práctica','Partimos de las máquinas eléctricas que nos rodean (los motores del teleférico de La Paz que mueven las cabinas, la licuadora del desayuno, los transformadores de los postes que bajan el voltaje al barrio) y seguimos el camino de la energía eléctrica. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Física','Teoría','Sistematizamos los MOTORES Y TRANSFORMADORES: la fuerza sobre una bobina con corriente dentro del campo magnético, la fem del motor según Faraday, el primario y el secundario del transformador y la relación entre vueltas y voltajes, para entender la transmisión eléctrica. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Física','Producción','Construimos en grupos un motor casero con una pila, un imán y una espira de alambre de cobre, lo hacemos girar y explicamos con un esquema cómo el transformador lleva la energía desde la central hasta la casa. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Física','Valoración','Nos preguntamos: ¿Qué aprendí sobre motores y transformadores? ¿Cómo lo aprendí? ¿Para qué me sirve al entender el transporte de la energía? ¿Qué dificultades tuve al armar el motor? Comprendemos que la energía eléctrica se transforma para servir a toda la comunidad. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Física','SER','Valora el transporte público eléctrico como servicio que integra a la comunidad.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Física','SABER','Comprende el funcionamiento del motor eléctrico y del transformador.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Física','HACER','Construye un motor eléctrico simple y calcula la relación de voltajes de un transformador.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Máquinas que mueven y transforman la energía.',
      'El motor convierte electricidad en movimiento y el transformador ajusta el voltaje.',
      'productiva',6,'mixto','bs_0_10',11,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T3 · La relatividad de Galileo y los sistemas de referencia
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Física' AND grado='6°' AND trimestre=3
      AND titulo='La relatividad de Galileo y los sistemas de referencia';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Física','6°',3,
      'La relatividad de Galileo y los sistemas de referencia',
      'Estudia la relatividad clásica de Galileo: los sistemas de referencia, la transformación de coordenadas y de velocidades y el tiempo absoluto. Prepara el terreno para comprender la relatividad de Einstein.',
      3, 6, 'Educación para la convivencia con valores sociocomunitarios', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Física','Práctica','Partimos de movimientos que se ven distintos según el observador (el pasajero quieto dentro del minibús que avanza, la persona que camina dentro de la cabina del teleférico, el vendedor que sube por el pasillo del bus en marcha) y discutimos quién se mueve de verdad. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Física','Teoría','Sistematizamos la RELATIVIDAD DE GALILEO: el sistema de referencia, la transformación de coordenadas entre observadores, la suma y resta de velocidades y el tiempo absoluto de la física clásica, para describir el movimiento desde distintos puntos de vista. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Física','Producción','Medimos en grupos en el patio la velocidad de un compañero que camina sobre una plataforma en movimiento respecto al suelo y respecto a la plataforma, comparamos los resultados con la transformación de velocidades y exponemos el informe. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Física','Valoración','Nos preguntamos: ¿Qué aprendí sobre los sistemas de referencia? ¿Cómo lo aprendí? ¿Para qué me sirve al describir el movimiento? ¿Qué dificultades tuve al cambiar de observador? Comprendemos que describir bien exige decir siempre desde dónde miramos. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Física','SER','Respeta los distintos puntos de vista como caminos válidos para comprender la realidad.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Física','SABER','Comprende los sistemas de referencia y la transformación de velocidades de Galileo.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Física','HACER','Calcula velocidades relativas entre observadores aplicando la relatividad de Galileo.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'El movimiento depende de quién lo mira.',
      'Las velocidades se suman o restan según el sistema de referencia.',
      'ludica',6,'basicos','bs_0_10',11,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T3 · El efecto fotoeléctrico y la energía del fotón
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Física' AND grado='6°' AND trimestre=3
      AND titulo='El efecto fotoeléctrico y la energía del fotón';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Física','6°',3,
      'El efecto fotoeléctrico y la energía del fotón',
      'Profundiza el efecto fotoeléctrico, donde la luz arranca electrones de un metal, y la energía del fotón según Planck. Explica el funcionamiento de las celdas solares que aprovechan la radiación intensa del altiplano.',
      4, 6, 'Educación en convivencia con la Madre Tierra y salud comunitaria', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Física','Práctica','Partimos del aprovechamiento del sol en la altura (la planta solar de Oruro que alimenta la red, los paneles de las casas rurales del altiplano, la calculadora solar que funciona con la luz del aula) y nos preguntamos cómo la luz se convierte en electricidad. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Física','Teoría','Sistematizamos el EFECTO FOTOELÉCTRICO: el fotón y la energía de Planck según la frecuencia, la frecuencia umbral, la función trabajo del metal y la explicación de Einstein, para comprender la conversión de la luz en corriente eléctrica. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Física','Producción','Examinamos en grupos una celda solar o calculadora solar midiendo su voltaje bajo distintas iluminaciones, calculamos la energía de fotones de varias frecuencias y presentamos la relación entre luz y corriente. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Física','Valoración','Nos preguntamos: ¿Qué aprendí sobre el efecto fotoeléctrico? ¿Cómo lo aprendí? ¿Para qué me sirve al valorar la energía solar? ¿Qué dificultades tuve con la frecuencia umbral? Comprendemos que la radiación intensa del altiplano es una fuente limpia de energía para el país. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Física','SER','Valora la energía solar del altiplano como alternativa limpia que cuida la Madre Tierra.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Física','SABER','Comprende el efecto fotoeléctrico y la energía del fotón.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Física','HACER','Calcula la energía de fotones y explica el funcionamiento de una celda solar.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'La luz que arranca electrones y da energía.',
      'El fotón entrega su energía y libera electrones: base de la celda solar.',
      'investigativa',6,'tecnologicos','bs_0_10',11,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;
