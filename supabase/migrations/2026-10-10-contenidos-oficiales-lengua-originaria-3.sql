-- ════════════════════════════════════════════════════════════════════
-- Contenidos oficiales de Lengua Originaria 3° (Secundaria) que faltaban
-- ════════════════════════════════════════════════════════════════════
-- Fuente: «Planes y Programas de Educación Secundaria Comunitaria Productiva»
-- (Ministerio de Educación, 2023 — RM 1040/2022), §2.7 Comunicación y
-- Lenguajes: Lengua Originaria, tabla de contenidos del tercer año (pág. 62).
--
-- POR QUÉ: es la única tabla de Secundaria que se quedó fuera de las
-- migraciones del 18-08. No trae su cabecera «CONTENIDOS DEL TERCER AÑO» y
-- justo debajo, en la misma página, empieza §2.8 Lengua Extranjera: el
-- extractor le asignaba el área de la última marca de la página en vez de la
-- del epígrafe que queda encima, y como Lengua Extranjera aún no tenía años
-- vistos, descartaba la tabla entera. El perfil de salida de 3° sí estaba
-- cargado (2026-08-24), así que el PDC traía perfil pero ningún contenido.
-- La norma no desarrolla Lengua Originaria más allá de 3° en Secundaria.
--
-- QUÉ HACE: agrega 13 contenidos con el enunciado oficial, con el mismo
-- formato y la misma nota que el resto de Secundaria (por eso el DELETE de
-- reversión de aquella migración también los quita).
--
-- Idempotente: re-ejecutar no duplica (compara nivel+área+grado+trimestre+título).
--
-- Para revertir sólo estos:
--   DELETE FROM public.cat_contenidos
--    WHERE nivel = 'Secundaria' AND area = 'Lengua Originaria' AND grado = '3°'
--      AND notas = 'Planes y Programas Secundaria 2023 (RM 1040/2022)';
-- ════════════════════════════════════════════════════════════════════

INSERT INTO public.cat_contenidos
  (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, notas)
SELECT v.nivel, v.area, v.grado, v.trimestre, v.titulo, v.descripcion, v.semana, v.periodos, v.notas
FROM (VALUES
  ('Secundaria', 'Lengua Originaria', '3°', 1::smallint, 'Convivencia con la madre tierra para Vivir Bien (literatura originaria según contexto)', 'Convivencia con la madre tierra para Vivir Bien (literatura originaria según contexto)', 1::smallint, 6::smallint, 'Planes y Programas Secundaria 2023 (RM 1040/2022)'),
  ('Secundaria', 'Lengua Originaria', '3°', 1::smallint, 'Principios y valores en la vivencia integral según contexto territorial', 'Principios y valores en la vivencia integral según contexto territorial', 2::smallint, 6::smallint, 'Planes y Programas Secundaria 2023 (RM 1040/2022)'),
  ('Secundaria', 'Lengua Originaria', '3°', 1::smallint, 'Enfermedades y medicina tradicional', 'Enfermedades y medicina tradicional', 3::smallint, 6::smallint, 'Planes y Programas Secundaria 2023 (RM 1040/2022)'),
  ('Secundaria', 'Lengua Originaria', '3°', 1::smallint, 'Producción de textos narrativos con el uso de la comunicación dialógica', 'Producción de textos narrativos con el uso de la comunicación dialógica', 4::smallint, 6::smallint, 'Planes y Programas Secundaria 2023 (RM 1040/2022)'),
  ('Secundaria', 'Lengua Originaria', '3°', 2::smallint, 'Saberes y conocimientos según contexto (prácticas culturales)', 'Saberes y conocimientos según contexto (prácticas culturales)', 1::smallint, 6::smallint, 'Planes y Programas Secundaria 2023 (RM 1040/2022)'),
  ('Secundaria', 'Lengua Originaria', '3°', 2::smallint, 'Investigación de saberes y conocimientos regionales (Producir historia oral y su sistematización)', 'Investigación de saberes y conocimientos regionales (Producir historia oral y su sistematización)', 1::smallint, 6::smallint, 'Planes y Programas Secundaria 2023 (RM 1040/2022)'),
  ('Secundaria', 'Lengua Originaria', '3°', 2::smallint, 'Simbología de las Naciones y Pueblos Indígena Originario y Afroboliviano', 'Simbología de las Naciones y Pueblos Indígena Originario y Afroboliviano', 2::smallint, 6::smallint, 'Planes y Programas Secundaria 2023 (RM 1040/2022)'),
  ('Secundaria', 'Lengua Originaria', '3°', 2::smallint, 'Herramientas de trabajo productivo', 'Herramientas de trabajo productivo', 3::smallint, 6::smallint, 'Planes y Programas Secundaria 2023 (RM 1040/2022)'),
  ('Secundaria', 'Lengua Originaria', '3°', 2::smallint, 'Tierra y territorio para la producción cultural y tecnológica (construcción de objetos con el uso de materia', 'Tierra y territorio para la producción cultural y tecnológica (construcción de objetos con el uso de materia prima)', 4::smallint, 6::smallint, 'Planes y Programas Secundaria 2023 (RM 1040/2022)'),
  ('Secundaria', 'Lengua Originaria', '3°', 3::smallint, 'Gastronomía típica de las Naciones y Pueblos Indígena Originario y Afroboliviano', 'Gastronomía típica de las Naciones y Pueblos Indígena Originario y Afroboliviano', 1::smallint, 6::smallint, 'Planes y Programas Secundaria 2023 (RM 1040/2022)'),
  ('Secundaria', 'Lengua Originaria', '3°', 3::smallint, 'Soberanía alimentaria en las diversas vivencias', 'Soberanía alimentaria en las diversas vivencias', 2::smallint, 6::smallint, 'Planes y Programas Secundaria 2023 (RM 1040/2022)'),
  ('Secundaria', 'Lengua Originaria', '3°', 3::smallint, 'Educación generacional (Testimonio en tiempo pasado)', 'Educación generacional (Testimonio en tiempo pasado)', 3::smallint, 6::smallint, 'Planes y Programas Secundaria 2023 (RM 1040/2022)'),
  ('Secundaria', 'Lengua Originaria', '3°', 3::smallint, 'Herencia Lingüística intergeneracional según contexto cultural', 'Herencia Lingüística intergeneracional según contexto cultural', 4::smallint, 6::smallint, 'Planes y Programas Secundaria 2023 (RM 1040/2022)')
) AS v(nivel, area, grado, trimestre, titulo, descripcion, semana, periodos, notas)
WHERE NOT EXISTS (
  SELECT 1 FROM public.cat_contenidos c
   WHERE c.nivel = v.nivel AND c.area = v.area AND c.grado = v.grado
     AND c.trimestre = v.trimestre AND c.titulo = v.titulo
);
