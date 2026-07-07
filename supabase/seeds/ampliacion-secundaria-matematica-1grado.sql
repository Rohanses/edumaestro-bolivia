-- ════════════════════════════════════════════════════════════════════
-- AMPLIACIÓN — Secundaria · Matemática · 1° · T1/T2/T3 (+2 temas por trimestre)
-- ════════════════════════════════════════════════════════════════════
-- FUENTE OFICIAL: Planes y Programas Secundaria 2023 (texto extraído del PDF,
-- sección 2.4 MATEMÁTICA, "Contenidos del primer año"). Estos 6 temas están en
-- el programa oficial y NO estaban en el catálogo (sube de 4 a 6 por trimestre):
-- geometría plana básica, plano cartesiano, regla de tres, operaciones
-- combinadas/notación científica, congruencia-semejanza y laboratorio matemático.
-- ⚠️ semana_sugerida = posición 1-4 dentro del PDC (CHECK), NO semana del trimestre.
--
-- PATRÓN AMPLIACIÓN (idempotente, distinto de los iteracion-*):
--   cada DO $$ crea el contenido SOLO si no existe (por nivel·área·grado·trim·título)
--   y su secuencia SOLO si el contenido aún no tiene una. Re-ejecutar es seguro.
-- Los objetivos de aprendizaje y holísticos del contexto ya existen (no se tocan);
-- el holístico incorpora el tema elegido vía componerHolisticoConTema.
-- ════════════════════════════════════════════════════════════════════

-- ──────────────────────────────────────────────────────────
-- T1 · Tema 5: Geometría plana: rectas, segmentos y ángulos
-- ──────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Matemática' AND grado='1°' AND trimestre=1
      AND titulo='Geometría plana: rectas, segmentos y ángulos';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Matemática','1°',1,
      'Geometría plana: rectas, segmentos y ángulos',
      'Definiciones básicas de geometría plana. La recta, semirrecta y segmento. Operaciones con segmentos. Definición de ángulo y su clasificación (agudo, recto, obtuso, llano). Medición con el transportador. Problemas con ángulos aplicados al contexto.',
      3, 6, 'Educación científica y tecnológica', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Matemática','Práctica',
     'Recorremos el patio y el aula identificando rectas, segmentos y ángulos en techos, esquinas, canchas y puertas. Medimos algunos con el transportador y anotamos: ¿qué ángulos abundan en las construcciones de la comunidad y por qué? (Práctica)','2 períodos')
    RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Matemática','Teoría',
     'Sistematizamos las definiciones básicas de la geometría plana: RECTA, SEMIRRECTA y SEGMENTO, y las operaciones con segmentos (suma y resta). Definimos el ÁNGULO, sus elementos y su CLASIFICACIÓN (agudo, recto, obtuso, llano), y aprendemos a medirlo y construirlo con el transportador. (Teoría)','2 períodos')
    RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Matemática','Producción',
     'Cada estudiante elabora una lámina o plano sencillo de un espacio de la escuela o su casa, trazando segmentos con regla y marcando al menos ocho ángulos medidos y clasificados. (Producción)','1 período')
    RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Matemática','Valoración',
     'Reflexionamos sobre nuestro aprendizaje: ¿Qué aprendí sobre rectas y ángulos? ¿Cómo lo aprendí: midiendo, trazando o resolviendo? ¿Para qué me sirve en la vida y el trabajo de mi comunidad? ¿Qué dificultades tuve al medir con el transportador? (Valoración)','1 período')
    RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Matemática','SER','Valora la precisión y el orden en el trazado y la medición geométrica.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Matemática','SABER','Identifica recta, semirrecta y segmento, y clasifica ángulos según su medida.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Matemática','HACER','Mide, construye y clasifica ángulos del entorno usando regla y transportador.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Rectas y ángulos en nuestra comunidad.',
      'Geometría plana básica: recta, semirrecta, segmento y ángulos, medidos y construidos desde las formas del entorno.',
      'investigativa',6,'basicos','bs_0_10',3,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $$;

-- ──────────────────────────────────────────────────────────
-- T1 · Tema 6: El plano cartesiano y los pares ordenados
-- ──────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Matemática' AND grado='1°' AND trimestre=1
      AND titulo='El plano cartesiano y los pares ordenados';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Matemática','1°',1,
      'El plano cartesiano y los pares ordenados',
      'El plano cartesiano y el par ordenado. Ubicación de puntos, segmentos, rectas y polígonos en el plano. Distancias entre dos puntos en rectas horizontales y verticales. Rectas paralelas y perpendiculares. Problemas aplicados al contexto y la tecnología.',
      4, 6, 'Educación científica y tecnológica', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Matemática','Práctica',
     'Jugamos a la batalla naval y ubicamos lugares de la comunidad (plaza, escuela, posta) sobre una cuadrícula dibujada del barrio: descubrimos que un par de datos basta para ubicar cualquier punto. (Práctica)','2 períodos')
    RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Matemática','Teoría',
     'Sistematizamos el PLANO CARTESIANO: ejes, origen y cuadrantes. Definimos el PAR ORDENADO (x, y) y ubicamos puntos, segmentos, rectas y polígonos. Calculamos DISTANCIAS entre dos puntos en rectas horizontales y verticales, y reconocemos rectas PARALELAS y PERPENDICULARES. (Teoría)','2 períodos')
    RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Matemática','Producción',
     'Cada estudiante elabora el mapa de su zona en un plano cartesiano: ubica su casa y cinco lugares importantes con pares ordenados, une puntos con segmentos y calcula dos distancias horizontales o verticales. (Producción)','1 período')
    RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Matemática','Valoración',
     'Reflexionamos sobre nuestro aprendizaje: ¿Qué aprendí del plano cartesiano? ¿Cómo lo aprendí: jugando, graficando o calculando? ¿Para qué me sirve ubicar puntos en mapas y aplicaciones? ¿Qué dificultades tuve con los cuadrantes y los signos? (Valoración)','1 período')
    RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Matemática','SER','Valora la utilidad de la ubicación espacial para orientarse en su comunidad.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Matemática','SABER','Comprende el par ordenado y la estructura del plano cartesiano con sus cuadrantes.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Matemática','HACER','Ubica puntos y figuras en el plano y calcula distancias horizontales y verticales.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'El mapa de mi comunidad en coordenadas.',
      'El plano cartesiano desde el juego y el mapa del barrio: pares ordenados, figuras y distancias.',
      'ludica',6,'basicos','bs_0_10',4,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $$;

-- ──────────────────────────────────────────────────────────
-- T2 · Tema 5: Regla de tres simple y compuesta
-- ──────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Matemática' AND grado='1°' AND trimestre=2
      AND titulo='Regla de tres simple y compuesta';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Matemática','1°',2,
      'Regla de tres simple y compuesta',
      'Razones y proporciones aplicadas. Regla de tres simple directa e inversa. Regla de tres compuesta. El porcentaje resuelto con regla de tres. Problemas del comercio, la producción y la tecnología en la comunidad.',
      3, 6, 'Educación productiva territorial', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Matemática','Práctica',
     'Simulamos un puesto de mercado: si 3 kilos de papa cuestan 15 bolivianos, ¿cuánto cuestan 8 kilos? ¿Y si 4 albañiles levantan un muro en 6 días, cuántos días tardan 8? Resolvemos con nuestras propias estrategias y comparamos resultados. (Práctica)','2 períodos')
    RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Matemática','Teoría',
     'Sistematizamos la REGLA DE TRES SIMPLE, distinguiendo la proporcionalidad DIRECTA (a más, más) de la INVERSA (a más, menos), y la REGLA DE TRES COMPUESTA con varias magnitudes. Aplicamos el método al cálculo de PORCENTAJES. (Teoría)','2 períodos')
    RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Matemática','Producción',
     'En equipos elaboramos un recetario de problemas del contexto (compras, jornales, rendimiento de cultivos, datos e internet) resueltos con regla de tres simple y compuesta, y lo compartimos con el curso. (Producción)','1 período')
    RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Matemática','Valoración',
     'Reflexionamos sobre nuestro aprendizaje: ¿Qué aprendí de la regla de tres? ¿Cómo lo aprendí: desde el mercado o desde la fórmula? ¿Para qué me sirve en las compras y el trabajo? ¿Qué dificultades tuve para distinguir directa de inversa? (Valoración)','1 período')
    RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Matemática','SER','Asume honestidad y equidad en los cálculos del comercio cotidiano.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Matemática','SABER','Distingue la proporcionalidad directa de la inversa y la estructura de la regla de tres compuesta.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Matemática','HACER','Resuelve problemas del contexto con regla de tres simple, inversa y compuesta.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Calculamos como en el mercado.',
      'La regla de tres simple y compuesta desde los precios, jornales y rendimientos de la comunidad.',
      'productiva',6,'basicos','bs_0_10',6,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $$;

-- ──────────────────────────────────────────────────────────
-- T2 · Tema 6: Operaciones combinadas y notación científica
-- ──────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Matemática' AND grado='1°' AND trimestre=2
      AND titulo='Operaciones combinadas y notación científica';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Matemática','1°',2,
      'Operaciones combinadas y notación científica',
      'La fracción generatriz. Operaciones combinadas con números enteros, racionales y decimales: jerarquía y signos de agrupación. Notación científica para cantidades muy grandes y muy pequeñas. Problemas aplicados al contexto y la tecnología.',
      4, 6, 'Educación científica y tecnológica', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Matemática','Práctica',
     'Analizamos una compra real con precios enteros, fracciones y decimales (medio kilo, 2,50 Bs, docena y media) y calculamos el total. Luego leemos datos asombrosos: la distancia al Sol y el tamaño de una bacteria. ¿Cómo escribir números tan grandes o tan pequeños? (Práctica)','2 períodos')
    RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Matemática','Teoría',
     'Sistematizamos la FRACCIÓN GENERATRIZ de un decimal, la JERARQUÍA de las OPERACIONES COMBINADAS con enteros, racionales y decimales (paréntesis, potencias, multiplicación-división, adición-sustracción) y la NOTACIÓN CIENTÍFICA con potencias de 10. (Teoría)','2 períodos')
    RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Matemática','Producción',
     'Cada estudiante elabora una ficha con cinco datos reales de la ciencia o la tecnología escritos en notación científica y tres operaciones combinadas del contexto resueltas paso a paso, verificadas con la calculadora. (Producción)','1 período')
    RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Matemática','Valoración',
     'Reflexionamos sobre nuestro aprendizaje: ¿Qué aprendí de la jerarquía de operaciones y la notación científica? ¿Cómo lo aprendí? ¿Para qué me sirve al usar la calculadora y leer datos científicos? ¿Qué dificultades tuve con los signos? (Valoración)','1 período')
    RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Matemática','SER','Demuestra perseverancia y orden en la resolución de cálculos de varios pasos.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Matemática','SABER','Comprende la jerarquía de operaciones y la estructura de la notación científica.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Matemática','HACER','Resuelve operaciones combinadas con enteros, racionales y decimales, y expresa cantidades en notación científica.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Del mercado al laboratorio: combinamos operaciones.',
      'Operaciones combinadas con los tres conjuntos numéricos y notación científica desde datos reales.',
      'investigativa',6,'basicos','bs_0_10',7,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $$;

-- ──────────────────────────────────────────────────────────
-- T3 · Tema 5: Congruencia y semejanza de triángulos
-- ──────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Matemática' AND grado='1°' AND trimestre=3
      AND titulo='Congruencia y semejanza de triángulos';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Matemática','1°',3,
      'Congruencia y semejanza de triángulos',
      'Triángulos y su clasificación. Congruencia de triángulos en el entorno: criterios LLL, LAL y ALA. Triángulos semejantes: criterios AAA, LLL y LAL. Rectas y puntos notables del triángulo. Planteamiento y resolución de problemas del contexto.',
      3, 6, 'Educación científica y tecnológica', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Matemática','Práctica',
     'Observamos triángulos en tijerales de techos, torres y puentes de la comunidad: ¿por qué la construcción usa tanto el triángulo? Recortamos triángulos de papel y comparamos cuáles calzan exactamente y cuáles solo tienen la misma forma. (Práctica)','2 períodos')
    RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Matemática','Teoría',
     'Sistematizamos la CLASIFICACIÓN de triángulos y la CONGRUENCIA con sus criterios (LLL, LAL, ALA). Distinguimos la SEMEJANZA (misma forma, distinto tamaño) con los criterios AAA, LLL y LAL, y conocemos las rectas y PUNTOS NOTABLES del triángulo. (Teoría)','2 períodos')
    RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Matemática','Producción',
     'En equipos medimos la altura de un poste o árbol de la escuela usando semejanza de triángulos con su sombra, y presentamos el procedimiento en un afiche con los cálculos y el criterio aplicado. (Producción)','1 período')
    RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Matemática','Valoración',
     'Reflexionamos sobre nuestro aprendizaje: ¿Qué aprendí de la congruencia y la semejanza? ¿Cómo lo aprendí: recortando, midiendo sombras o demostrando? ¿Para qué sirve en la construcción y la medición? ¿Qué dificultades tuve con los criterios? (Valoración)','1 período')
    RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Matemática','SER','Valora el aporte de la geometría al trabajo constructivo de su comunidad.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Matemática','SABER','Diferencia congruencia de semejanza y enuncia sus criterios.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Matemática','HACER','Aplica los criterios de congruencia y semejanza para resolver mediciones indirectas del entorno.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Triángulos gemelos en las construcciones.',
      'Congruencia y semejanza desde los tijerales y la medición de alturas por sombras.',
      'investigativa',6,'basicos','bs_0_10',10,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $$;

-- ──────────────────────────────────────────────────────────
-- T3 · Tema 6: Laboratorio matemático: GeoGebra y juegos de razonamiento
-- ──────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Matemática' AND grado='1°' AND trimestre=3
      AND titulo='Laboratorio matemático: GeoGebra y juegos de razonamiento';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Matemática','1°',3,
      'Laboratorio matemático: GeoGebra y juegos de razonamiento',
      'GeoGebra: representación de números enteros y racionales, gráfica de figuras planas. Manejo de la calculadora. Taller de pensamiento lógico: ajedrez (nociones básicas, problemas de mate en uno y en dos) y sudoku.',
      4, 6, 'Educación científica y tecnológica', 'Ampliación 2026: unidad oficial del programa 2023 (Laboratorio matemático).')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Matemática','Práctica',
     'Exploramos GeoGebra (en computadora o celular) graficando la recta numérica y figuras planas del trimestre, y jugamos una ronda de sudoku y de ajedrez por parejas: ¿qué estrategias usamos para decidir cada jugada? (Práctica)','2 períodos')
    RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Matemática','Teoría',
     'Sistematizamos las herramientas del LABORATORIO MATEMÁTICO: comandos básicos de GEOGEBRA para representar enteros, racionales y figuras planas; funciones de la CALCULADORA; y las reglas del AJEDREZ (movimiento de piezas, mate en uno y en dos) y del SUDOKU como ejercicios de razonamiento lógico. (Teoría)','2 períodos')
    RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Matemática','Producción',
     'En equipos organizamos un mini torneo de razonamiento: cada equipo presenta una construcción en GeoGebra, resuelve un problema de mate en uno y completa un sudoku, registrando las estrategias que usó. (Producción)','1 período')
    RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Matemática','Valoración',
     'Reflexionamos sobre nuestro aprendizaje: ¿Qué aprendí con GeoGebra, el ajedrez y el sudoku? ¿Cómo lo aprendí: jugando o analizando? ¿Para qué me sirve pensar antes de mover? ¿Qué dificultades tuve y cómo las superé? (Valoración)','1 período')
    RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Matemática','SER','Demuestra paciencia y juego limpio en los desafíos de razonamiento.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Matemática','SABER','Reconoce las herramientas de GeoGebra y las reglas del ajedrez y el sudoku como ejercicios lógicos.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Matemática','HACER','Grafica números y figuras en GeoGebra y resuelve problemas de mate en uno y sudokus.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Jugamos y pensamos con la matemática.',
      'Laboratorio matemático: GeoGebra, calculadora, ajedrez y sudoku para ejercitar el razonamiento.',
      'ludica',6,'tecnologicos','bs_0_10',11,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $$;

-- Verificación sugerida:
-- SELECT trimestre, count(*) FROM cat_contenidos
--  WHERE nivel='Secundaria' AND area='Matemática' AND grado='1°'
--  GROUP BY trimestre ORDER BY trimestre;  -- debe dar 6 · 6 · 6
