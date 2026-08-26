-- Permite la dimensión DECIDIR en los criterios de evaluación.
--
-- POR QUÉ: la tabla sólo admitía SER, SABER y HACER, y eso era correcto para
-- Educación Regular: el Art. 31.4 de la RM 0001/2026 deja DECIDIR fuera de los
-- criterios del PDC y lo lleva a la autoevaluación.
--
-- Pero EPJA tiene su propio reglamento. El de Evaluación de los Procesos
-- Formativos del Área de Personas Jóvenes y Adultas (RM 0183/2024, art. 13) le
-- da a DECIDIR **10 puntos propios** en la formación técnica, y la planificación
-- modular que usan los CEA trae las cuatro dimensiones en su columna de
-- evaluación. Sin esta ampliación no se puede cargar el criterio de DECIDIR de
-- las carreras técnicas.
--
-- No cambia nada en Educación Regular: `criteriosDeArea` sigue leyendo sólo
-- SER/SABER/HACER, así que un DECIDIR cargado por error en Secundaria no
-- llegaría al PDC.

ALTER TABLE public.cat_criterios_evaluacion
  DROP CONSTRAINT IF EXISTS cat_criterios_evaluacion_dimension_check;
ALTER TABLE public.cat_criterios_evaluacion
  ADD CONSTRAINT cat_criterios_evaluacion_dimension_check
  CHECK (dimension = ANY (ARRAY['SER', 'SABER', 'HACER', 'DECIDIR']));
