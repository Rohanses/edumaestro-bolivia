-- Gastronomía · Técnico Básico: las unidades temáticas de cada módulo.
--
-- POR QUÉ: los módulos estaban cargados sólo con su nombre, así que la columna
-- CONTENIDOS de la planificación salía casi vacía —«Técnicas culinarias e
-- historia de la gastronomía I» y nada más—, cuando el documento de un CEA real
-- lista ahí las nueve unidades temáticas del módulo.
--
-- Salen del ÍNDICE de la Guía de Trabajo de Gastronomía, Nivel Técnico Básico
-- (Ministerio de Educación · Viceministerio de Educación Alternativa y Especial
-- · Dirección General de Educación Alternativa). Son los enunciados oficiales,
-- no redacción de la aplicación: por eso `notas` cita la guía.
--
-- Van en `descripcion` y no como contenidos sueltos: la unidad de trabajo de CEA
-- es el MÓDULO —es lo que se aprueba con 51 puntos—, y las unidades son su
-- desglose interno.
--
-- El cruce es por título sin tildes y en mayúsculas: el catálogo los guarda
-- gritados y la guía los escribe en capital y minúscula.

UPDATE public.cat_contenidos AS c
   SET descripcion = v.unidades,
       notas = 'Guía de Trabajo de Gastronomía, Técnico Básico (Viceministerio de Educación Alternativa y Especial)'
FROM (VALUES
  ('TECNICAS CULINARIAS E HISTORIA DE LA GASTRONOMIA I', 'Unidad temática N° 1. Técnicas y cortes
Unidad temática N° 2. Clasificación de los alimentos
Unidad temática N° 3. Carnes pescados y mariscos
Unidad temática N° 4. Condimentos, especias y hierbas aromáticas
Unidad temática N° 5. Técnicas y métodos de cocción
Unidad temática N° 6. Elaboración de fondos
Unidad temática N° 7. Elaboración de salsas madres y derivados
Unidad temática N° 8. Elaboración de guarniciones simples y compuestas
Unidad temática N° 9. Elaboración de menús'),
  ('INOCUIDAD, SEGURIDAD OCUPACIONAL Y MEDIO AMBIENTE', 'Unidad temática N° 1. Infraestructura adecuada
Unidad temática N° 2. Normas técnicas de seguridad y Medio Ambiente
Unidad temática N° 3. Equipo de protección personal
Unidad temática N° 4. Soporte básico de vida y botiquín de primeros auxilio
Unidad temática N° 5. Identificación de residuos sólidos, líquidos y gaseoso
Unidad temática N° 6. Clasificación de residuos sólidos: plástico, vidrio, papel y orgánicos
Unidad temática N° 7. Reciclaje de residuos
Unidad temática N° 8. Protección del entorno
Unidad temática N° 9. Uso eficiente de gas y eficiencia energética
Unidad temática N° 10. Introducción a la contabilidad
Unidad temática N° 11. Elementos de costos
Unidad temática N° 12. Estudio y control de los materiales
Unidad temática N° 13. Estudio y control de sueldos y salarios
Unidad temática N° 14. Costos indirectos de producción'),
  ('TECNICAS CULINARIAS E HISTORIA DE LA GASTRONOMIA II', 'Unidad temática N° 1. Cocina nacional
Unidad temática N° 2. La gastronomía en Bolivia
Unidad temática N° 3. Utensilios de la cocina Boliviana
Unidad temática N° 4. Gastronomía de Cochabamba
Unidad temática N° 5. Gastronomía de Chuquisaca
Unidad temática N° 6. Gastronomía de Tarija
Unidad temática N° 7. Trabajo de campo'),
  ('PROCEDIMIENTOS BASICOS DE REPOSTERIA, PASTELERIA Y PANADERIA I', 'Unidad temática N° 1. La repostería
Unidad temática N° 2. Masa quebrada
Unidad temática N° 3. Masas batidas
Unidad temática N° 4. Masas fritas
Unidad temática N° 5. Pasteles con base de masa quebrada')
) AS v(clave, unidades)
WHERE c.nivel = 'CEA' AND c.area = 'Gastronomía' AND c.grado = 'Técnico Básico'
  AND upper(translate(c.titulo, 'ÁÉÍÓÚÑáéíóúñ', 'AEIOUNAEIOUN')) = v.clave
  AND c.descripcion IS DISTINCT FROM v.unidades;
