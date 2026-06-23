-- ════════════════════════════════════════════════════════════════════
-- ITERACIÓN 3ab — Secundaria · Física · 2° · Trimestre 1
-- MONO-ÁREA. Patrón seeds/ (bloques DO $$, origen='oficial').
-- 4 contenidos × 1 secuencia = 4 secuencias · 16 momentos · 12 criterios
-- Progresión desde 1° Sec (panorama cualitativo) → CINEMÁTICA cuantitativa:
--   magnitudes y vectores, MRU, MRUV y caída libre. Aprovecha el álgebra
--   y las ecuaciones de Matemática 2°.
-- ════════════════════════════════════════════════════════════════════
-- PRERREQUISITO: schema-v2.sql ejecutado.
-- ════════════════════════════════════════════════════════════════════

-- ──────────────────────────────────────────────────────────────────
-- 1. OBJETIVOS DE APRENDIZAJE (2 variantes)
-- ──────────────────────────────────────────────────────────────────

INSERT INTO public.cat_objetivos_aprendizaje
  (nivel, area, grado, trimestre, num_pdc, texto, variante, ejes, notas)
VALUES
('Secundaria','Física','2°',1,1,
 'Desarrollamos el pensamiento científico mediante el estudio de las magnitudes vectoriales y la cinemática del movimiento rectilíneo uniforme, uniformemente variado y la caída libre, a través de la experimentación y la resolución de problemas, para comprender y describir cuantitativamente los fenómenos del entorno.',
 1, ARRAY['Educación científica y tecnológica','Educación productiva territorial'],
 'Variante A: énfasis en vectores y cinemática cuantitativa. Verbo: Desarrollamos.'),
('Secundaria','Física','2°',1,1,
 'Investigamos el movimiento de los cuerpos aplicando los vectores y las ecuaciones del MRU, el MRUV y la caída libre, mediante experimentos y la interpretación de gráficas, para fortalecer el método científico y relacionar la física con la tecnología y la vida productiva.',
 2, ARRAY['Educación científica y tecnológica','Educación productiva territorial'],
 'Variante B: énfasis experimental y resolución de problemas. Verbo: Investigamos.');

-- ──────────────────────────────────────────────────────────────────
-- 2. CONTENIDOS (4)
-- ──────────────────────────────────────────────────────────────────

INSERT INTO public.cat_contenidos
  (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
VALUES
('Secundaria','Física','2°',1,
 'Magnitudes físicas y vectores',
 'Repaso de las magnitudes físicas y el Sistema Internacional. Magnitudes escalares y vectoriales. El vector: módulo, dirección y sentido. Representación gráfica de vectores. Operaciones con vectores: suma (método del polígono y del paralelogramo) y diferencia. Componentes rectangulares de un vector (introducción con el triángulo rectángulo). Aplicación de los vectores a la descripción de desplazamientos y fuerzas.',
 1, 6, 'Educación científica y tecnológica', ''),
('Secundaria','Física','2°',1,
 'El movimiento rectilíneo uniforme (MRU)',
 'El movimiento y el sistema de referencia. Posición, desplazamiento, distancia y trayectoria. La velocidad como magnitud vectorial. El movimiento rectilíneo uniforme (MRU): velocidad constante. Las ecuaciones del MRU (x = x₀ + v·t). Las gráficas posición-tiempo y velocidad-tiempo y su interpretación. Resolución de problemas de encuentro y alcance del contexto (transporte).',
 2, 6, 'Educación científica y tecnológica', ''),
('Secundaria','Física','2°',1,
 'El movimiento rectilíneo uniformemente variado (MRUV)',
 'La aceleración como cambio de la velocidad en el tiempo. El movimiento rectilíneo uniformemente variado (MRUV): aceleración constante. Las ecuaciones del MRUV (v = v₀ + a·t; x = x₀ + v₀·t + ½a·t²). Las gráficas del MRUV. El movimiento acelerado y retardado. Resolución de problemas (frenado de vehículos, arranque). La relación de la cinemática con la seguridad vial.',
 4, 6, 'Educación científica y tecnológica', ''),
('Secundaria','Física','2°',1,
 'La caída libre y el lanzamiento vertical',
 'La caída libre como MRUV con aceleración de la gravedad (g ≈ 9,8 m/s²). La independencia de la masa en la caída (en el vacío). Las ecuaciones de la caída libre y del lanzamiento vertical hacia arriba. La altura máxima y el tiempo de vuelo. La resistencia del aire (noción). Resolución de problemas y experiencias de caída de cuerpos del entorno.',
 6, 6, 'Educación científica y tecnológica', '');

-- ══════════════════════════════════════════════════════════════════
-- 3. SECUENCIAS DIDÁCTICAS (4 — una por contenido)
-- ══════════════════════════════════════════════════════════════════

-- ────────────────────────────────────────────────────────
-- SEQ 1: C1 · "Medir y representar: magnitudes y vectores"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Física' AND grado='2°'
      AND trimestre=1 AND titulo='Magnitudes físicas y vectores';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Física','Práctica',
   'Comparamos instrucciones: "camina 5 metros" frente a "camina 5 metros hacia el norte". Los estudiantes notan que algunas cantidades necesitan una dirección para tener sentido. Empujamos un objeto desde dos direcciones distintas y observamos el resultado. Recuperan las magnitudes y la medición de 1° y descubren que hay magnitudes escalares y vectoriales. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Física','Teoría',
   'Sistematizamos las MAGNITUDES ESCALARES (solo valor) y VECTORIALES (valor, dirección y sentido). Definimos el VECTOR: módulo, dirección y sentido, y su representación gráfica. Estudiamos las OPERACIONES: SUMA de vectores (método del polígono y del paralelogramo) y diferencia, y las COMPONENTES RECTANGULARES con el triángulo rectángulo (apoyándonos en Pitágoras de Matemática). Aplicamos los vectores a desplazamientos y fuerzas. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Física','Producción',
   'Los estudiantes resuelven ejercicios de suma y resta de vectores de forma gráfica y calculan el módulo de un vector a partir de sus componentes. Representan a escala desplazamientos reales (un recorrido por el patio con cambios de dirección) y determinan el desplazamiento resultante. Presentan sus diagramas vectoriales explicando el procedimiento. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Física','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre las magnitudes y los vectores? ¿Cómo lo aprendí? ¿Por qué algunas cantidades necesitan dirección y sentido? ¿Cómo me ayuda la matemática (Pitágoras, triángulos) a trabajar con vectores? ¿Dónde veo vectores en la vida real? Valoramos la precisión y el lenguaje matemático de la física para describir el mundo. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Física','SER',
   'Demuestra precisión y rigor científico y valora el lenguaje matemático de la física para describir los fenómenos del entorno.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Física','SABER',
   'Comprende la diferencia entre magnitudes escalares y vectoriales y las operaciones y componentes de los vectores.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Física','HACER',
   'Representa y opera con vectores de forma gráfica, calcula el módulo a partir de las componentes y modela desplazamientos reales.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Medir y representar: magnitudes y vectores',
    'Estudio de las magnitudes vectoriales y las operaciones con vectores con la representación a escala de desplazamientos reales.',
    'investigativa', 6, 'basicos', 'bs_0_10', 2,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 2: C2 · "A velocidad constante: el MRU"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Física' AND grado='2°'
      AND trimestre=1 AND titulo='El movimiento rectilíneo uniforme (MRU)';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Física','Práctica',
   'Medimos con cronómetro y cinta el tiempo que tarda un compañero en caminar a paso constante por el patio en tramos iguales. Los estudiantes registran datos y observan que en tiempos iguales recorre distancias iguales. Recuperan la noción de velocidad de 1° y descubren cómo describir matemáticamente un movimiento a velocidad constante. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Física','Teoría',
   'Sistematizamos el SISTEMA DE REFERENCIA y las magnitudes del movimiento (posición, DESPLAZAMIENTO, distancia, trayectoria). Definimos la VELOCIDAD como magnitud vectorial y el MOVIMIENTO RECTILÍNEO UNIFORME (MRU) de velocidad constante, con su ECUACIÓN (x = x₀ + v·t). Estudiamos e interpretamos las GRÁFICAS posición-tiempo y velocidad-tiempo. Planteamos problemas de encuentro y alcance. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Física','Producción',
   'Los estudiantes construyen la gráfica posición-tiempo con los datos medidos y calculan la velocidad a partir de su pendiente. Resuelven problemas de MRU del contexto (dos vehículos que se encuentran o uno que alcanza a otro) usando las ecuaciones, y verifican con las gráficas. Presentan sus soluciones relacionando la fórmula con la gráfica. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Física','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre el MRU? ¿Cómo lo aprendí? ¿Qué relación hay entre la fórmula y la gráfica del movimiento? ¿Cómo me sirve esto para entender el transporte y los viajes? ¿Qué cuidé al medir para que mis datos fueran confiables? Valoramos la física como herramienta para describir y predecir el movimiento de la vida diaria. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Física','SER',
   'Demuestra rigor en la medición y el registro de datos y valora la física para describir y predecir el movimiento cotidiano.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Física','SABER',
   'Comprende las magnitudes del movimiento, el MRU, su ecuación y la interpretación de las gráficas posición-tiempo y velocidad-tiempo.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Física','HACER',
   'Mide y grafica un movimiento, calcula la velocidad desde la pendiente y resuelve problemas de encuentro y alcance con las ecuaciones del MRU.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'A velocidad constante: el MRU',
    'Estudio del movimiento rectilíneo uniforme con la medición, el graficado y la resolución de problemas de encuentro y alcance.',
    'investigativa', 6, 'basicos', 'bs_0_10', 3,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 3: C3 · "Cuando la velocidad cambia: el MRUV"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Física' AND grado='2°'
      AND trimestre=1 AND titulo='El movimiento rectilíneo uniformemente variado (MRUV)';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Física','Práctica',
   'Observamos un objeto que se desliza por una rampa o un vehículo que arranca y frena. Los estudiantes notan que la velocidad no es constante: aumenta o disminuye. Cronometran un móvil en una rampa y ven que recorre distancias cada vez mayores en tiempos iguales. Descubren la aceleración y la necesidad de describir el movimiento que cambia. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Física','Teoría',
   'Definimos la ACELERACIÓN como el cambio de la velocidad en el tiempo y el MOVIMIENTO RECTILÍNEO UNIFORMEMENTE VARIADO (MRUV) de aceleración constante. Establecemos sus ECUACIONES (v = v₀ + a·t; x = x₀ + v₀·t + ½a·t²) y la interpretación de sus GRÁFICAS. Distinguimos el movimiento acelerado del retardado y aplicamos el MRUV al frenado y al arranque, relacionándolo con la SEGURIDAD VIAL. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Física','Producción',
   'Los estudiantes resuelven problemas de MRUV (un auto que frena hasta detenerse, un móvil que acelera) calculando aceleración, velocidad, tiempo o distancia con las ecuaciones. Analizan la distancia de frenado a distintas velocidades y elaboran una conclusión sobre la seguridad vial (por qué la velocidad excesiva es peligrosa), que presentan al curso. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Física','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre el MRUV y la aceleración? ¿Cómo lo aprendí? ¿Por qué un auto rápido necesita mucha más distancia para frenar? ¿Cómo se relaciona la física con la seguridad vial y el cuidado de la vida? ¿Qué ecuación me costó más aplicar? Valoramos la física como conocimiento útil para prevenir accidentes y cuidar la vida. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Física','SER',
   'Valora la física para prevenir accidentes y cuidar la vida y asume actitudes responsables frente a la seguridad vial.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Física','SABER',
   'Comprende la aceleración, el MRUV, sus ecuaciones y sus gráficas y la diferencia entre movimiento acelerado y retardado.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Física','HACER',
   'Resuelve problemas de MRUV con las ecuaciones y analiza la distancia de frenado relacionándola con la seguridad vial.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Cuando la velocidad cambia: el MRUV',
    'Estudio del movimiento uniformemente variado y la aceleración con problemas de frenado y arranque y la seguridad vial.',
    'investigativa', 6, 'basicos', 'bs_0_10', 4,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 4: C4 · "La física de la caída"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Física' AND grado='2°'
      AND trimestre=1 AND titulo='La caída libre y el lanzamiento vertical';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Física','Práctica',
   'Dejamos caer al mismo tiempo una hoja extendida y una hoja arrugada, y luego dos objetos pesados distintos. Los estudiantes predicen y observan qué cae primero y se sorprenden con los resultados. Conversan sobre el papel del aire y se preguntan si todos los cuerpos caen igual. Descubren la caída libre como un caso especial de movimiento acelerado. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Física','Teoría',
   'Sistematizamos la CAÍDA LIBRE como un MRUV con la aceleración de la GRAVEDAD (g ≈ 9,8 m/s²) y la INDEPENDENCIA DE LA MASA en el vacío. Adaptamos las ecuaciones del MRUV a la caída libre y al LANZAMIENTO VERTICAL hacia arriba, y estudiamos la ALTURA MÁXIMA y el TIEMPO DE VUELO. Analizamos el papel de la RESISTENCIA DEL AIRE para explicar lo observado en la práctica. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Física','Producción',
   'Los estudiantes resuelven problemas de caída libre y lanzamiento vertical (tiempo de caída, velocidad de llegada, altura máxima) con las ecuaciones. Realizan una experiencia para estimar la altura de un objeto a partir del tiempo de caída y comparan el resultado teórico con el medido, discutiendo las diferencias por la resistencia del aire. Presentan su informe. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Física','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre la caída libre? ¿Cómo lo aprendí? ¿Por qué en el vacío todos los cuerpos caen igual sin importar su masa? ¿Qué papel juega el aire? ¿Cómo me ayudó comparar la teoría con el experimento? Valoramos la actitud científica de poner a prueba nuestras ideas con la observación y la medición. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Física','SER',
   'Demuestra actitud científica al contrastar sus ideas con la observación y la medición y valora la honestidad en el reporte de datos.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Física','SABER',
   'Comprende la caída libre como MRUV con aceleración de la gravedad, la independencia de la masa y el lanzamiento vertical.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Física','HACER',
   'Resuelve problemas de caída libre y lanzamiento vertical y compara los resultados teóricos con los medidos en un experimento.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'La física de la caída',
    'Estudio de la caída libre y el lanzamiento vertical con la resolución de problemas y un experimento de estimación de alturas.',
    'investigativa', 6, 'basicos', 'bs_0_10', 5,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ── VERIFICACIÓN ─────────────────────────────────────────────────────
SELECT 'Secundaria Física 2° T1' AS lote, count(*) AS secuencias
  FROM public.cat_secuencias_didacticas s
  JOIN public.cat_contenidos c ON c.id = s.contenido_id
 WHERE c.nivel = 'Secundaria' AND c.area = 'Física' AND c.grado = '2°' AND c.trimestre = 1;
