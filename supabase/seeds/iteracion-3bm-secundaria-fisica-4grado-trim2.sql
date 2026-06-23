-- ════════════════════════════════════════════════════════════════════
-- ITERACIÓN 3bm — Secundaria · Física · 4° · Trimestre 2
-- MONO-ÁREA. Patrón seeds/ (bloques DO $$, origen='oficial').
-- 4 contenidos × 1 secuencia = 4 secuencias · 16 momentos · 12 criterios
-- Progresión desde 4° Sec T1 (ondas) → la ÓPTICA: la reflexión y los espejos,
--   la refracción y las lentes, los instrumentos ópticos y el ojo, y la
--   naturaleza de la luz (óptica física, color, láser).
-- ════════════════════════════════════════════════════════════════════
-- PRERREQUISITO: schema-v2.sql ejecutado.
-- ════════════════════════════════════════════════════════════════════

-- ──────────────────────────────────────────────────────────────────
-- 1. OBJETIVOS DE APRENDIZAJE (2 variantes)
-- ──────────────────────────────────────────────────────────────────

INSERT INTO public.cat_objetivos_aprendizaje
  (nivel, area, grado, trimestre, num_pdc, texto, variante, ejes, notas)
VALUES
('Secundaria','Física','4°',2,1,
 'Desarrollamos el pensamiento científico mediante el estudio de la reflexión y los espejos, la refracción y las lentes, los instrumentos ópticos y la naturaleza de la luz, a través de la experimentación y la construcción de imágenes, para comprender los fenómenos luminosos y su aplicación en la tecnología y la salud visual.',
 1, ARRAY['Educación científica y tecnológica','Educación productiva territorial'],
 'Variante A: énfasis en óptica geométrica, instrumentos y naturaleza de la luz. Verbo: Desarrollamos.'),
('Secundaria','Física','4°',2,1,
 'Investigamos la reflexión, la refracción y la formación de imágenes en espejos y lentes, el funcionamiento de los instrumentos ópticos y la naturaleza de la luz, mediante experimentos, para relacionar la física con la tecnología, la visión y la salud.',
 2, ARRAY['Educación científica y tecnológica','Educación productiva territorial'],
 'Variante B: énfasis experimental y aplicación a la visión y la tecnología. Verbo: Investigamos.');

-- ──────────────────────────────────────────────────────────────────
-- 2. CONTENIDOS (4)
-- ──────────────────────────────────────────────────────────────────

INSERT INTO public.cat_contenidos
  (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
VALUES
('Secundaria','Física','4°',2,
 'La óptica geométrica: la reflexión y los espejos',
 'La luz y la óptica geométrica. La propagación rectilínea de la luz y los rayos. Las leyes de la reflexión. Los espejos planos y la formación de imágenes (virtuales). Los espejos esféricos (cóncavos y convexos): el centro de curvatura, el foco y la distancia focal. La formación de imágenes en espejos esféricos (rayos principales). Las aplicaciones de los espejos (retrovisores, telescopios, espejos de seguridad). Resolución de problemas.',
 1, 6, 'Educación científica y tecnológica', ''),
('Secundaria','Física','4°',2,
 'La refracción y las lentes',
 'La refracción de la luz y el índice de refracción. La ley de Snell (noción). La reflexión total interna y la fibra óptica. Las lentes convergentes y divergentes: elementos y distancia focal. La formación de imágenes en lentes (rayos principales). El aumento. Las aplicaciones de las lentes (lupas, anteojos, cámaras). La descomposición de la luz por un prisma. Resolución de problemas de formación de imágenes.',
 2, 6, 'Educación científica y tecnológica', ''),
('Secundaria','Física','4°',2,
 'Los instrumentos ópticos y el ojo humano',
 'Los instrumentos ópticos: la lupa, el microscopio, el telescopio, la cámara fotográfica y el proyector. El ojo humano como sistema óptico: sus partes y la formación de la imagen en la retina. Los defectos de la visión (miopía, hipermetropía, astigmatismo, presbicia) y su corrección con lentes. El cuidado de la salud visual. La importancia de los instrumentos ópticos en la ciencia y la vida cotidiana.',
 4, 6, 'Educación productiva territorial', ''),
('Secundaria','Física','4°',2,
 'La naturaleza de la luz',
 'La naturaleza de la luz: el debate histórico (onda o partícula) y la dualidad onda-corpúsculo (noción). La luz como onda electromagnética y su velocidad. El espectro visible y la descomposición de la luz blanca. El color: la mezcla aditiva y sustractiva; por qué vemos los colores. Los fenómenos luminosos en la naturaleza (el arcoíris, el cielo azul). El láser y sus aplicaciones. La luz al servicio de la ciencia y la tecnología.',
 6, 6, 'Educación científica y tecnológica', '');

-- ══════════════════════════════════════════════════════════════════
-- 3. SECUENCIAS DIDÁCTICAS (4 — una por contenido)
-- ══════════════════════════════════════════════════════════════════

-- ────────────────────────────────────────────────────────
-- SEQ 1: C1 · "Reflejos: espejos e imágenes"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Física' AND grado='4°'
      AND trimestre=2 AND titulo='La óptica geométrica: la reflexión y los espejos';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Física','Práctica',
   'Observamos nuestra imagen en un espejo plano, en una cuchara por sus dos lados y en un espejo de retrovisor. Los estudiantes notan que la imagen cambia (derecha, invertida, agrandada). Recuperan la reflexión de la luz de 1°-2° y profundizan en la óptica geométrica y la formación de imágenes en los espejos. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Física','Teoría',
   'Sistematizamos la ÓPTICA GEOMÉTRICA, la propagación rectilínea de la luz y los RAYOS, y las LEYES DE LA REFLEXIÓN. Estudiamos los ESPEJOS PLANOS y la formación de imágenes virtuales, y los ESPEJOS ESFÉRICOS (cóncavos y convexos): el centro de curvatura, el FOCO y la distancia focal, y la formación de imágenes con los RAYOS PRINCIPALES. Vemos las aplicaciones (retrovisores, telescopios, espejos de seguridad). (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Física','Producción',
   'Los estudiantes construyen mediante trazado de rayos las imágenes formadas por espejos planos y esféricos para distintas posiciones del objeto, y las caracterizan (real/virtual, derecha/invertida, mayor/menor). Verifican con un espejo real (cóncavo o convexo) y resuelven problemas, presentando sus diagramas de rayos. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Física','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre la reflexión y los espejos? ¿Cómo lo aprendí? ¿Por qué un espejo cóncavo agranda y uno convexo achica? ¿Cómo predigo una imagen con rayos? ¿Dónde uso los espejos (retrovisores, telescopios)? Valoramos la óptica para comprender y aprovechar la luz en la tecnología cotidiana. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Física','SER',
   'Demuestra rigor y precisión en el trazado de rayos y valora la óptica para comprender y aprovechar la luz en la tecnología.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Física','SABER',
   'Comprende las leyes de la reflexión y la formación de imágenes en espejos planos y esféricos.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Física','HACER',
   'Construye imágenes por trazado de rayos en espejos, las caracteriza y verifica con espejos reales.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Reflejos: espejos e imágenes',
    'Estudio de la reflexión y los espejos con el trazado de rayos para construir imágenes y su verificación con espejos reales.',
    'investigativa', 6, 'basicos', 'bs_0_10', 6,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 2: C2 · "A través del cristal: refracción y lentes"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Física' AND grado='4°'
      AND trimestre=2 AND titulo='La refracción y las lentes';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Física','Práctica',
   'Sumergimos un lápiz en un vaso con agua y lo vemos "quebrado"; miramos a través de una lupa y de unos anteojos. Los estudiantes notan que la luz se desvía al pasar de un medio a otro y que las lentes forman imágenes. Recuperan la refracción de 1°-2° y profundizan en la formación de imágenes con lentes. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Física','Teoría',
   'Sistematizamos la REFRACCIÓN de la luz y el ÍNDICE DE REFRACCIÓN, la LEY DE SNELL y la REFLEXIÓN TOTAL INTERNA y la FIBRA ÓPTICA. Estudiamos las LENTES CONVERGENTES y DIVERGENTES (elementos, distancia focal), la formación de imágenes con los RAYOS PRINCIPALES y el AUMENTO, las aplicaciones (lupas, anteojos, cámaras) y la descomposición de la luz por un PRISMA. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Física','Producción',
   'Los estudiantes construyen por trazado de rayos las imágenes formadas por lentes convergentes y divergentes para distintas posiciones del objeto y las caracterizan. Verifican con una lupa real (proyectar una imagen en una pared) y resuelven problemas de formación de imágenes, presentando sus diagramas y conclusiones. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Física','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre la refracción y las lentes? ¿Cómo lo aprendí? ¿Por qué el lápiz se ve "quebrado" en el agua? ¿Cómo forma una lente una imagen? ¿Dónde uso lentes (lupas, anteojos, cámaras)? ¿Cómo funciona la fibra óptica? Valoramos la óptica de las lentes como base de instrumentos que amplían nuestra visión del mundo. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Física','SER',
   'Demuestra rigor en el trazado de rayos y valora la óptica de las lentes como base de instrumentos que amplían la visión.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Física','SABER',
   'Comprende la refracción, la ley de Snell, la reflexión total y la formación de imágenes en lentes convergentes y divergentes.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Física','HACER',
   'Construye imágenes por trazado de rayos en lentes, las caracteriza y las verifica con una lente real.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'A través del cristal: refracción y lentes',
    'Estudio de la refracción y las lentes con el trazado de rayos para construir imágenes y su verificación con una lupa real.',
    'investigativa', 6, 'basicos', 'bs_0_10', 7,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 3: C3 · "Ver mejor: instrumentos ópticos y el ojo"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Física' AND grado='4°'
      AND trimestre=2 AND titulo='Los instrumentos ópticos y el ojo humano';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Física','Práctica',
   'Conversamos sobre cómo vemos y por qué algunas personas usan anteojos. Observamos cómo una lupa o un microscopio amplía lo pequeño y un telescopio acerca lo lejano. Los estudiantes relacionan estos instrumentos con las lentes y se preguntan cómo funciona el ojo. Recuperan las lentes y descubren los instrumentos ópticos y el ojo humano. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Física','Teoría',
   'Sistematizamos los INSTRUMENTOS ÓPTICOS (la LUPA, el MICROSCOPIO, el TELESCOPIO, la CÁMARA fotográfica, el proyector) y el OJO HUMANO como sistema óptico (sus partes y la formación de la imagen en la RETINA). Estudiamos los DEFECTOS de la visión (MIOPÍA, HIPERMETROPÍA, astigmatismo, presbicia) y su CORRECCIÓN con lentes, y el cuidado de la SALUD VISUAL. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Física','Producción',
   'Los estudiantes elaboran un esquema del ojo humano como sistema óptico y explican, con lentes, cómo se corrigen la miopía y la hipermetropía. Construyen un instrumento óptico sencillo (un telescopio o microscopio con dos lentes) o un modelo del ojo, y elaboran recomendaciones de cuidado de la salud visual, que presentan. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Física','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre los instrumentos ópticos y el ojo? ¿Cómo lo aprendí? ¿Cómo funciona el ojo como una cámara? ¿Cómo corrigen los anteojos los defectos visuales? ¿Cómo cuido mi vista? Valoramos la óptica al servicio de la visión y la salud y la importancia de cuidar nuestros ojos. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Física','SER',
   'Valora la óptica al servicio de la visión y la salud y asume el cuidado de la salud visual.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Física','SABER',
   'Comprende los instrumentos ópticos, el ojo humano como sistema óptico y los defectos de la visión y su corrección.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Física','HACER',
   'Esquematiza el ojo, explica la corrección de defectos visuales y construye un instrumento óptico sencillo.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Ver mejor: instrumentos ópticos y el ojo',
    'Estudio de los instrumentos ópticos y el ojo humano con la construcción de un instrumento óptico y recomendaciones de salud visual.',
    'productiva', 6, 'basicos', 'bs_0_10', 8,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 4: C4 · "La luz y el color"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Física' AND grado='4°'
      AND trimestre=2 AND titulo='La naturaleza de la luz';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Física','Práctica',
   'Hacemos pasar luz blanca por un prisma o un CD y vemos aparecer los colores del arcoíris. Nos preguntamos qué es la luz y por qué vemos colores. Los estudiantes conversan sobre el arcoíris y el cielo azul. Recuperan la luz como onda electromagnética de 3° y profundizan en la naturaleza de la luz y el color. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Física','Teoría',
   'Sistematizamos la NATURALEZA de la luz: el debate histórico (onda o partícula) y la DUALIDAD ONDA-CORPÚSCULO, la luz como onda ELECTROMAGNÉTICA y su velocidad. Estudiamos el ESPECTRO VISIBLE y la DESCOMPOSICIÓN de la luz blanca, el COLOR (mezcla aditiva y sustractiva, por qué vemos los colores), los fenómenos luminosos naturales (ARCOÍRIS, cielo azul) y el LÁSER y sus aplicaciones. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Física','Producción',
   'Los estudiantes experimentan con la descomposición de la luz (prisma, CD) y con la mezcla de colores (aditiva con luces, sustractiva con pigmentos), y explican por qué un objeto se ve de cierto color. Investigan una aplicación de la luz (el láser, la fibra óptica, las pantallas) y elaboran una explicación o demostración, que presentan. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Física','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre la naturaleza de la luz y el color? ¿Cómo lo aprendí? ¿Por qué vemos colores? ¿Cómo se forma el arcoíris? ¿Por qué la luz es a la vez onda y partícula? ¿Qué tecnologías usan la luz (láser, fibra óptica)? Valoramos la física de la luz como una de las grandes claves de la ciencia y la tecnología modernas. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Física','SER',
   'Demuestra asombro y curiosidad científica ante la luz y el color y valora la física de la luz como clave de la tecnología moderna.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Física','SABER',
   'Comprende la naturaleza de la luz (dualidad onda-corpúsculo), el espectro visible, el color y los fenómenos luminosos.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Física','HACER',
   'Experimenta con la descomposición y la mezcla de colores e investiga una aplicación tecnológica de la luz.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'La luz y el color',
    'Estudio de la naturaleza de la luz y el color con experimentos de descomposición y mezcla y una aplicación tecnológica de la luz.',
    'investigativa', 6, 'basicos', 'bs_0_10', 9,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ── VERIFICACIÓN ─────────────────────────────────────────────────────
SELECT 'Secundaria Física 4° T2' AS lote, count(*) AS secuencias
  FROM public.cat_secuencias_didacticas s
  JOIN public.cat_contenidos c ON c.id = s.contenido_id
 WHERE c.nivel = 'Secundaria' AND c.area = 'Física' AND c.grado = '4°' AND c.trimestre = 2;
