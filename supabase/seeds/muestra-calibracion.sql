-- ════════════════════════════════════════════════════════════════════
-- MUESTRA DE CALIBRACIÓN — 10 piezas
-- Área: Matemática · Nivel: Primaria · Grado: 3° · Trimestre: 1 · PDC N° 1
-- Producida tras lectura profunda de RM 0001/2026, Reglamento de Evaluación
-- y 6 PDCs llenos reales (gestión 2026).
-- ────────────────────────────────────────────────────────────────────
-- INSTRUCCIONES:
-- 1. Revisa el .csv adjunto en Excel para ver las piezas en formato tabla.
-- 2. Si apruebas el TONO, ejecuto este SQL para insertarlas en Supabase.
-- 3. Si necesitas ajustes (más formal, menos formal, más concreto, etc.),
--    me lo dices y vuelvo a iterar antes de producir las ~600 piezas.
-- ════════════════════════════════════════════════════════════════════

-- ── OBJETIVOS DE APRENDIZAJE (2 variantes) ──────────────────────────
INSERT INTO public.cat_objetivos_aprendizaje (nivel, area, grado, trimestre, num_pdc, texto, variante, ejes, notas) VALUES
('Primaria', 'Matemática', '3°', 1, 1,
 'Comprende la lectura, escritura y comparación de números naturales hasta cuatro cifras, aplicando el sistema de numeración decimal en situaciones cotidianas de la comunidad, para fortalecer el pensamiento lógico-matemático y la resolución de problemas en el aula.',
 1, ARRAY['Educación productiva territorial'],
 'Variante A: enfoque en sistema numérico. Verbo central: Comprende.'),

('Primaria', 'Matemática', '3°', 1, 1,
 'Resuelve adiciones y sustracciones con números naturales hasta cuatro cifras, aplicando procedimientos ordenados en situaciones de compra-venta de la familia y la comunidad, con el propósito de desarrollar el cálculo mental y la autonomía matemática.',
 2, ARRAY['Educación productiva territorial', 'Educación intracultural e intercultural'],
 'Variante B: enfoque en operaciones aplicadas. Verbo central: Resuelve.');

-- ── CONTENIDOS (2 piezas) ───────────────────────────────────────────
INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas) VALUES
('Primaria', 'Matemática', '3°', 1,
 'Números naturales hasta cuatro cifras',
 'Lectura y escritura de números naturales. Valor posicional en la unidad, decena, centena y unidad de mil. Comparación y orden de números: mayor que, menor que, igual a. Composición y descomposición numérica.',
 1, 4, 'Educación productiva territorial', ''),

('Primaria', 'Matemática', '3°', 1,
 'Adición y sustracción con números de hasta cuatro cifras',
 'Adición sin y con reagrupación. Sustracción sin y con desagrupación. Resolución de problemas con una y dos operaciones del contexto familiar y comunitario. Estimación y verificación de resultados.',
 2, 4, 'Educación productiva territorial', '');

-- ── MOMENTOS DEL PROCESO FORMATIVO (4 piezas, uno por momento) ──────
INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, notas) VALUES
('Primaria', 'Matemática', 'Práctica',
'Recuperamos saberes previos preguntando a los estudiantes: ¿Cuántos años tiene tu hermana o hermano mayor? ¿Cuántos panes compra tu familia en un día? ¿Cuántos estudiantes hay en la unidad educativa? Observamos billetes y monedas reales (o réplicas) y los agrupamos en unidades, decenas, centenas y miles. Organizados en grupos, ordenamos tarjetas con números de cuatro cifras de menor a mayor en una recta numérica en el piso del aula. (Práctica)',
'40 min', 'Pre-requisito: contar hasta 100 con seguridad.'),

('Primaria', 'Matemática', 'Teoría',
'Construimos colectivamente, en la pizarra, una tabla de valor posicional: UM | C | D | U. Explicamos que cada posición vale diez veces más que la siguiente a su derecha. Conceptualizamos las palabras "unidad de mil", "centena", "decena" y "unidad" con ejemplos del entorno: la cantidad de habitantes del distrito (millares), los días del año (centenas), las semanas del mes (decenas), los miembros de una familia (unidades). Diferenciamos los signos >, < y = con ejemplos contextualizados. (Teoría)',
'40 min', ''),

('Primaria', 'Matemática', 'Producción',
'Elaboramos en grupos un "ábaco de papel" con vasos descartables y semillas (o piedritas, fideos secos, tapas de gaseosa) representando unidades, decenas, centenas y unidades de mil. Resolvemos en el cuaderno tres situaciones problemáticas: el costo de los útiles escolares de un grupo, la cantidad de litros de leche que produce la comunidad en una semana, y la suma de habitantes de dos comunidades vecinas. Compartimos nuestros procedimientos y resultados con la clase. (Producción)',
'80 min (2 períodos)', ''),

('Primaria', 'Matemática', 'Valoración',
'Reflexionamos en círculo sobre el trabajo realizado y respondemos en nuestro cuaderno: ¿Qué aprendí sobre los números hasta cuatro cifras? ¿Cómo lo aprendí: trabajando solo, con mis compañeros o con material concreto? ¿En qué situaciones de mi vida diaria me servirá saber comparar y operar con números grandes? ¿Qué dificultades tuve al resolver los problemas? ¿Cómo puedo superar esas dificultades en la próxima clase? (Valoración)',
'30 min', 'OBLIGATORIO en Semana 4. Cumple Art. 4 del PDC.');

-- ── CRITERIOS DE EVALUACIÓN (4 piezas: 1 SER, 1 SABER, 1 HACER + extra SER) ──
INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, notas) VALUES
('Primaria', 'Matemática', 'SER',
'Demuestra responsabilidad y compromiso al trabajar en grupos comunitarios durante las actividades matemáticas, respetando los aportes y ritmos de aprendizaje de sus compañeros.',
 'actitudinal', 'Valor central: responsabilidad y respeto.'),

('Primaria', 'Matemática', 'SABER',
'Identifica el valor posicional de cada cifra en números naturales hasta cuatro cifras (unidad, decena, centena, unidad de mil) y compara correctamente cantidades usando los signos >, < e =.',
 'conceptual', ''),

('Primaria', 'Matemática', 'HACER',
'Resuelve adiciones y sustracciones con números naturales hasta cuatro cifras, con y sin reagrupación, aplicando procedimientos ordenados en situaciones problemáticas del contexto familiar y comunitario.',
 'procedimental', '');

-- ── RECURSOS DIDÁCTICOS (3 piezas) ──────────────────────────────────
INSERT INTO public.cat_recursos_didacticos (area, nivel, tipo, titulo, descripcion, autor, anio, url, notas) VALUES
('Matemática', 'Primaria', 'texto',
 'Texto de aprendizaje de Matemática - 3° Primaria',
 'Texto oficial del Ministerio de Educación con contenidos alineados al currículo SEP.',
 'Ministerio de Educación', 2025, '',
 'PRECARGAR POR DEFECTO en todos los PDCs.'),

('Matemática', 'Primaria', 'texto',
 'Prontuario de mis aprendizajes - 3° Primaria',
 'Cuadernillo de actividades complementarias con ejercicios prácticos.',
 'Ministerio de Educación', 2024, '',
 'PRECARGAR POR DEFECTO en todos los PDCs.'),

('Matemática', 'Primaria', 'material',
 'Material concreto del entorno',
 'Semillas (maíz, frejol, habas), piedritas, tapas plásticas, vasos descartables, billetes y monedas didácticas, fideos secos. Usados como base 10 para representar valor posicional.',
 '', NULL, '',
 'Material accesible y culturalmente pertinente.');
