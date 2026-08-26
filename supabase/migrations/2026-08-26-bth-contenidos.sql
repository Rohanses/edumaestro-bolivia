-- BTH · Tecnica Tecnologica Especializada de 4to a 6to: Gastronomia, Mecanica
-- Automotriz y Contaduria General (Planes y Programas BTH 2023, RM 1040/2022).
--
-- BTH NO es un nivel del sistema educativo: es Educacion Secundaria Comunitaria
-- Productiva con el area Tecnica Especializada (Reglamento BTH, arts. 12.b y 13).
-- En la app se registra como nivel propio para que el maestro de una unidad
-- tecnica encuentre su carrera sin buscarla entre las 14 areas humanisticas,
-- pero el documento que genera es el PDC de Secundaria.
--
-- Dos columnas NO se cargan como venian del CSV:
--   * periodos_sugeridos traia las horas del MODULO COMPLETO (64, 80, 96) y en
--     el PDC esa columna es por SEMANA: habria dicho «64 periodos» cada semana.
--     Se usa la carga semanal del Reglamento BTH art. 14 (8 en 4to, 12 en 5to-6to).
--   * semana_sugerida venia como semana del TRIMESTRE (1-11) y la tabla admite
--     1-4, que es la semana del PDC. Se convierte por bloques de tres.
--
-- Idempotente: WHERE NOT EXISTS.
INSERT INTO public.cat_contenidos
  (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
SELECT v.nivel, v.area, v.grado, v.trimestre, v.titulo, v.descripcion,
       v.semana_sugerida, v.periodos_sugeridos, v.eje_articulador, v.notas
FROM (VALUES
  ('BTH', 'MECÁNICA AUTOMOTRIZ', 'CUARTO AÑO DE ESCOLARIDAD', 1, 'SEGURIDAD OCUPACIONAL Y MEDIOAMBIENTE', NULL, 1, 8, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'MECÁNICA AUTOMOTRIZ', 'CUARTO AÑO DE ESCOLARIDAD', 1, 'MOTORES A GASOLINA I', NULL, 3, 8, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'MECÁNICA AUTOMOTRIZ', 'CUARTO AÑO DE ESCOLARIDAD', 2, 'CHAPERÍA Y SOLDADURA I', NULL, 1, 8, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'MECÁNICA AUTOMOTRIZ', 'CUARTO AÑO DE ESCOLARIDAD', 2, 'DIBUJO TÉCNICO AUTOMOTRIZ', NULL, 3, 8, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'MECÁNICA AUTOMOTRIZ', 'CUARTO AÑO DE ESCOLARIDAD', 3, 'METROLOGÍA AUTOMOTRIZ I', NULL, 2, 8, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'MECÁNICA AUTOMOTRIZ', 'QUINTO AÑO DE ESCOLARIDAD', 1, 'METROLOGÍA AUTOMOTRIZ II', NULL, 1, 12, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'MECÁNICA AUTOMOTRIZ', 'QUINTO AÑO DE ESCOLARIDAD', 1, 'MOTORES A GASOLINA II', NULL, 3, 12, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'MECÁNICA AUTOMOTRIZ', 'QUINTO AÑO DE ESCOLARIDAD', 2, 'ELECTRICIDAD AUTOMOTRIZ I', NULL, 1, 12, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'MECÁNICA AUTOMOTRIZ', 'QUINTO AÑO DE ESCOLARIDAD', 2, 'MATEMÁTICA AUTOMOTRIZ', NULL, 3, 12, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'MECÁNICA AUTOMOTRIZ', 'QUINTO AÑO DE ESCOLARIDAD', 3, 'FISICOQUÍMICA AUTOMOTRIZ', NULL, 1, 12, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'MECÁNICA AUTOMOTRIZ', 'QUINTO AÑO DE ESCOLARIDAD', 3, 'DESARROLLO DE LA CREATIVIDAD Y MIRADA EMPRESARIAL', NULL, 3, 12, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'MECÁNICA AUTOMOTRIZ', 'SEXTO AÑO DE ESCOLARIDAD', 1, 'MOTORES A GASOLINA III', NULL, 1, 12, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'MECÁNICA AUTOMOTRIZ', 'SEXTO AÑO DE ESCOLARIDAD', 1, 'TRANSMISIONES I', NULL, 3, 12, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'MECÁNICA AUTOMOTRIZ', 'SEXTO AÑO DE ESCOLARIDAD', 2, 'CHAPERÍA Y SOLDADURA II', NULL, 1, 12, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'MECÁNICA AUTOMOTRIZ', 'SEXTO AÑO DE ESCOLARIDAD', 2, 'ELECTRICIDAD AUTOMOTRIZ II', NULL, 3, 12, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'MECÁNICA AUTOMOTRIZ', 'SEXTO AÑO DE ESCOLARIDAD', 3, 'INTRODUCCIÓN A INYECCIONES A GASOLINA I Y GAS NATURAL VEHICULAR', NULL, 1, 12, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'MECÁNICA AUTOMOTRIZ', 'SEXTO AÑO DE ESCOLARIDAD', 3, 'INTRODUCCIÓN A MOTORES A DIESEL I', NULL, 2, 12, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'MECÁNICA AUTOMOTRIZ', 'SEXTO AÑO DE ESCOLARIDAD', 3, 'TALLER DE MODALIDAD DE GRADUACIÓN', NULL, 4, 12, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'GASTRONOMÍA', 'CUARTO AÑO DE ESCOLARIDAD', 1, 'INOCUIDAD ALIMENTARIA, SEGURIDAD OCUPACIONAL Y MEDIO AMBIENTE', NULL, 2, 8, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'GASTRONOMÍA', 'CUARTO AÑO DE ESCOLARIDAD', 2, 'INFORMÁTICA APLICADA A LA GASTRONOMÍA', NULL, 1, 8, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'GASTRONOMÍA', 'CUARTO AÑO DE ESCOLARIDAD', 2, 'NUTRICIÓN Y DIETÉTICA I', NULL, 3, 8, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'GASTRONOMÍA', 'CUARTO AÑO DE ESCOLARIDAD', 3, 'TÉCNICAS CULINARIAS E HISTORIA DE LA GASTRONOMÍA I', NULL, 2, 8, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'GASTRONOMÍA', 'QUINTO AÑO DE ESCOLARIDAD', 1, 'TÉCNICAS CULINARIAS E HISTORIA DE LA GASTRONOMÍA II', NULL, 1, 12, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'GASTRONOMÍA', 'QUINTO AÑO DE ESCOLARIDAD', 1, 'PROCEDIMIENTOS BÁSICOS DE REPOSTERÍA, PASTELERÍA Y PANADERÍA I', NULL, 3, 12, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'GASTRONOMÍA', 'QUINTO AÑO DE ESCOLARIDAD', 2, 'PROCEDIMIENTOS BÁSICOS DE REPOSTERÍA, PASTELERÍA Y PANADERÍA II', NULL, 2, 12, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'GASTRONOMÍA', 'QUINTO AÑO DE ESCOLARIDAD', 3, 'NUTRICIÓN Y DIETÉTICA II', NULL, 1, 12, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'GASTRONOMÍA', 'QUINTO AÑO DE ESCOLARIDAD', 3, 'TALLER DE MODALIDAD DE GRADUACIÓN Y DESARROLLO DE LA CREATIVIDAD', NULL, 3, 12, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'GASTRONOMÍA', 'SEXTO AÑO DE ESCOLARIDAD', 1, 'SERVICIO DE COMEDOR ETIQUETA Y PROTOCOLO', NULL, 1, 12, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'GASTRONOMÍA', 'SEXTO AÑO DE ESCOLARIDAD', 1, 'INTRODUCCIÓN A GASTRONOMÍA NACIONAL', NULL, 3, 12, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'GASTRONOMÍA', 'SEXTO AÑO DE ESCOLARIDAD', 2, 'INGLÉS TÉCNICO', NULL, 1, 12, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'GASTRONOMÍA', 'SEXTO AÑO DE ESCOLARIDAD', 2, 'INTRODUCCIÓN A GASTRONOMÍA INTERNACIONAL', NULL, 3, 12, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'GASTRONOMÍA', 'SEXTO AÑO DE ESCOLARIDAD', 3, 'ORGANIZACIÓN Y GESTIÓN DE ALIMENTOS Y BEBIDAS', NULL, 1, 12, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'GASTRONOMÍA', 'SEXTO AÑO DE ESCOLARIDAD', 3, 'TALLER DE MODALIDAD DE GRADUACIÓN', NULL, 3, 12, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'CONTADURÍA GENERAL', 'CUARTO AÑO DE ESCOLARIDAD', 1, 'SEGURIDAD Y SALUD OCUPACIONAL', NULL, 1, 8, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'CONTADURÍA GENERAL', 'CUARTO AÑO DE ESCOLARIDAD', 1, 'PRIMEROS AUXILIOS', NULL, 2, 8, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'CONTADURÍA GENERAL', 'CUARTO AÑO DE ESCOLARIDAD', 1, 'DERECHO LABORAL', NULL, 3, 8, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'CONTADURÍA GENERAL', 'CUARTO AÑO DE ESCOLARIDAD', 1, 'SISTEMAS DE GESTIÓN AMBIENTAL ISO 14001', NULL, 4, 8, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'CONTADURÍA GENERAL', 'CUARTO AÑO DE ESCOLARIDAD', 2, 'REALIDAD ECONÓMICA EN LAS SOCIEDADES', NULL, 1, 8, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'CONTADURÍA GENERAL', 'CUARTO AÑO DE ESCOLARIDAD', 2, 'ADMINISTRACIÓN COMERCIAL', NULL, 3, 8, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'CONTADURÍA GENERAL', 'CUARTO AÑO DE ESCOLARIDAD', 3, 'DOCUMENTOS MERCANTILES', NULL, 1, 8, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'CONTADURÍA GENERAL', 'CUARTO AÑO DE ESCOLARIDAD', 3, 'DERECHO DE COMERCIO', NULL, 3, 8, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'CONTADURÍA GENERAL', 'QUINTO AÑO DE ESCOLARIDAD', 1, 'NÚMEROS REALES', NULL, 1, 12, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'CONTADURÍA GENERAL', 'QUINTO AÑO DE ESCOLARIDAD', 1, 'PROPORCIONALIDAD', NULL, 1, 12, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'CONTADURÍA GENERAL', 'QUINTO AÑO DE ESCOLARIDAD', 1, 'OPERACIONES ALGEBRAICAS', NULL, 2, 12, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'CONTADURÍA GENERAL', 'QUINTO AÑO DE ESCOLARIDAD', 1, 'ECUACIONES LINEALES Y CUADRÁTICAS', NULL, 2, 12, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'CONTADURÍA GENERAL', 'QUINTO AÑO DE ESCOLARIDAD', 1, 'PROGRESIONES', NULL, 3, 12, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'CONTADURÍA GENERAL', 'QUINTO AÑO DE ESCOLARIDAD', 1, 'LÓGICA MATEMÁTICA', NULL, 3, 12, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'CONTADURÍA GENERAL', 'QUINTO AÑO DE ESCOLARIDAD', 1, 'INTRODUCCIÓN A LA CONTABILIDAD', NULL, 4, 12, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'CONTADURÍA GENERAL', 'QUINTO AÑO DE ESCOLARIDAD', 1, 'ECUACIÓN DE BALANCE', NULL, 4, 12, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'CONTADURÍA GENERAL', 'QUINTO AÑO DE ESCOLARIDAD', 2, 'MANUAL Y PLAN DE CUENTAS', NULL, 1, 12, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'CONTADURÍA GENERAL', 'QUINTO AÑO DE ESCOLARIDAD', 2, 'TRATAMIENTO CONTABLE DE LOS IMPUESTOS VIGENTES', NULL, 2, 12, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'CONTADURÍA GENERAL', 'QUINTO AÑO DE ESCOLARIDAD', 2, 'REGISTRO CONTABLES', NULL, 3, 12, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'CONTADURÍA GENERAL', 'QUINTO AÑO DE ESCOLARIDAD', 2, 'AJUSTE Y REGULARIZACIÓN DE CUENTAS', NULL, 4, 12, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'CONTADURÍA GENERAL', 'QUINTO AÑO DE ESCOLARIDAD', 3, 'ESTADOS FINANCIEROS', NULL, 1, 12, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'CONTADURÍA GENERAL', 'QUINTO AÑO DE ESCOLARIDAD', 3, 'SISTEMAS Y MÉTODOS DE INVENTARIOS', NULL, 1, 12, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'CONTADURÍA GENERAL', 'QUINTO AÑO DE ESCOLARIDAD', 3, 'PLANILLA DE SUELDOS', NULL, 2, 12, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'CONTADURÍA GENERAL', 'QUINTO AÑO DE ESCOLARIDAD', 3, 'BURÓ DE CONTABILIDAD', NULL, 3, 12, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'CONTADURÍA GENERAL', 'QUINTO AÑO DE ESCOLARIDAD', 3, 'CREATIVIDAD, INNOVACIÓN Y EMPRENDIMIENTO', NULL, 3, 12, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'CONTADURÍA GENERAL', 'QUINTO AÑO DE ESCOLARIDAD', 3, 'MODALIDADES DE GRADUACIÓN EN EL BACHILLERATO TÉCNICO HUMANÍSTICO', NULL, 4, 12, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'CONTADURÍA GENERAL', 'SEXTO AÑO DE ESCOLARIDAD', 1, 'INFORMÁTICA CONTABLE', NULL, 1, 12, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'CONTADURÍA GENERAL', 'SEXTO AÑO DE ESCOLARIDAD', 1, 'INTRODUCCIÓN A LA ESTADÍSTICA', NULL, 2, 12, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'CONTADURÍA GENERAL', 'SEXTO AÑO DE ESCOLARIDAD', 1, 'ORGANIZACIÓN DE DATOS', NULL, 2, 12, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'CONTADURÍA GENERAL', 'SEXTO AÑO DE ESCOLARIDAD', 1, 'ESTADÍSTICA APLICADA: ESTADÍGRAFOS DE TENDENCIA CENTRAL Y DE POSICIÓN', NULL, 3, 12, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'CONTADURÍA GENERAL', 'SEXTO AÑO DE ESCOLARIDAD', 1, 'INGLÉS COMERCIAL', NULL, 4, 12, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'CONTADURÍA GENERAL', 'SEXTO AÑO DE ESCOLARIDAD', 2, 'ECONOMÍA APLICADA', NULL, 1, 12, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'CONTADURÍA GENERAL', 'SEXTO AÑO DE ESCOLARIDAD', 2, 'CONTABILIDAD INTERMEDIA MARCO NORMATIVO Y GENERALIDADES DE LA CONTABILIDAD', NULL, 3, 12, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'CONTADURÍA GENERAL', 'SEXTO AÑO DE ESCOLARIDAD', 3, 'SISTEMA FINANCIERO NACIONAL', NULL, 1, 12, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'CONTADURÍA GENERAL', 'SEXTO AÑO DE ESCOLARIDAD', 3, 'CONSTITUCIÓN Y ORGANIZACIÓN DE UNA ENTIDAD FINANCIERA', NULL, 2, 12, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)'),
  ('BTH', 'CONTADURÍA GENERAL', 'SEXTO AÑO DE ESCOLARIDAD', 3, 'DEFENSA DE GRADO', NULL, 4, 12, NULL, 'Planes y Programas Subsistema de Educación Regular 2023 (RM 1040/2022)')
) AS v(nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
WHERE NOT EXISTS (
  SELECT 1 FROM public.cat_contenidos c
   WHERE c.nivel = v.nivel AND c.area = v.area AND c.grado = v.grado AND c.titulo = v.titulo
);
