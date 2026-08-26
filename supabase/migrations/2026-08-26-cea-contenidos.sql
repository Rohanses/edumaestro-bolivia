-- CEA · modulos de las tres carreras tecnicas: Gastronomia, Contaduria General
-- y Mecanica Automotriz (Planes y Programas de Educacion Tecnica Tecnologica y
-- Productiva de Personas Jovenes y Adultas 2023, RM 1040/2022).
--
-- La unidad de CEA tecnico es el MODULO de 100 horas, no el tema semanal: son
-- cuatro semestres correlativos —Tecnico Basico, Auxiliar, Medio I y Medio II—
-- con cinco modulos cada uno.
--
-- Como en BTH, dos columnas no se cargan como venian: `periodos_sugeridos`
-- traia las 100 horas del modulo y aqui es por semana (CEA tecnico son 25,
-- RM 0001/2026 Alternativa art. 31.I), y los nombres se normalizan porque
-- viajan al documento que firma el facilitador.
--
-- Solo las tres carreras tecnicas: las areas humanisticas de CEA quedan fuera de
-- esta carga.
--
-- Idempotente: WHERE NOT EXISTS.
INSERT INTO public.cat_contenidos
  (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
SELECT v.nivel, v.area, v.grado, v.trimestre, v.titulo, v.descripcion,
       v.semana_sugerida, v.periodos_sugeridos, v.eje_articulador, v.notas
FROM (VALUES
  ('CEA', 'Contaduría General', 'Técnico Básico', 1, 'MATEMÁTICA FINANCIERA I', NULL, 1, 25, NULL, 'Planes y Programas Educación de Personas Jóvenes y Adultas 2023 (RM 1040/2022)'),
  ('CEA', 'Contaduría General', 'Técnico Básico', 1, 'CONTABILIDAD I', NULL, 3, 25, NULL, 'Planes y Programas Educación de Personas Jóvenes y Adultas 2023 (RM 1040/2022)'),
  ('CEA', 'Contaduría General', 'Técnico Básico', 2, 'LEGISLACIÓN LABORAL Y SEGURIDAD SOCIAL APLICADA', NULL, 2, 25, NULL, 'Planes y Programas Educación de Personas Jóvenes y Adultas 2023 (RM 1040/2022)'),
  ('CEA', 'Contaduría General', 'Técnico Básico', 3, 'DOCUMENTOS COMERCIALES Y MERCANTILES', NULL, 1, 25, NULL, 'Planes y Programas Educación de Personas Jóvenes y Adultas 2023 (RM 1040/2022)'),
  ('CEA', 'Contaduría General', 'Técnico Básico', 3, 'INFORMÁTICA CONTABLE', NULL, 3, 25, NULL, 'Planes y Programas Educación de Personas Jóvenes y Adultas 2023 (RM 1040/2022)'),
  ('CEA', 'Contaduría General', 'Técnico Auxiliar', 1, 'MATEMÁTICA FINANCIERA II', NULL, 1, 25, NULL, 'Planes y Programas Educación de Personas Jóvenes y Adultas 2023 (RM 1040/2022)'),
  ('CEA', 'Contaduría General', 'Técnico Auxiliar', 1, 'CONTABILIDAD II', NULL, 3, 25, NULL, 'Planes y Programas Educación de Personas Jóvenes y Adultas 2023 (RM 1040/2022)'),
  ('CEA', 'Contaduría General', 'Técnico Auxiliar', 2, 'ADMINISTRACIÓN GENERAL I Y MIRADA EMPRESARIAL AL DESARROLLO PRODUCTIVO', NULL, 2, 25, NULL, 'Planes y Programas Educación de Personas Jóvenes y Adultas 2023 (RM 1040/2022)'),
  ('CEA', 'Contaduría General', 'Técnico Auxiliar', 3, 'SISTEMA TRIBUTARIO', NULL, 2, 25, NULL, 'Planes y Programas Educación de Personas Jóvenes y Adultas 2023 (RM 1040/2022)'),
  ('CEA', 'Contaduría General', 'Técnico Medio I', 1, 'CONTABILIDAD DE SEGUROS', NULL, 1, 25, NULL, 'Planes y Programas Educación de Personas Jóvenes y Adultas 2023 (RM 1040/2022)'),
  ('CEA', 'Contaduría General', 'Técnico Medio I', 1, 'CONTABILIDAD III', NULL, 3, 25, NULL, 'Planes y Programas Educación de Personas Jóvenes y Adultas 2023 (RM 1040/2022)'),
  ('CEA', 'Contaduría General', 'Técnico Medio I', 2, 'CONTABILIDAD DE COSTOS I', NULL, 2, 25, NULL, 'Planes y Programas Educación de Personas Jóvenes y Adultas 2023 (RM 1040/2022)'),
  ('CEA', 'Contaduría General', 'Técnico Medio I', 3, 'INGLÉS TÉCNICO', NULL, 1, 25, NULL, 'Planes y Programas Educación de Personas Jóvenes y Adultas 2023 (RM 1040/2022)'),
  ('CEA', 'Contaduría General', 'Técnico Medio I', 3, 'EMPRENDIMIENTO PRODUCTIVO', NULL, 3, 25, NULL, 'Planes y Programas Educación de Personas Jóvenes y Adultas 2023 (RM 1040/2022)'),
  ('CEA', 'Contaduría General', 'Técnico Medio II', 1, 'ESTADÍSTICA APLICADA', NULL, 1, 25, NULL, 'Planes y Programas Educación de Personas Jóvenes y Adultas 2023 (RM 1040/2022)'),
  ('CEA', 'Contaduría General', 'Técnico Medio II', 1, 'CONTABILIDAD BANCARIA Y COOPERATIVA', NULL, 3, 25, NULL, 'Planes y Programas Educación de Personas Jóvenes y Adultas 2023 (RM 1040/2022)'),
  ('CEA', 'Contaduría General', 'Técnico Medio II', 2, 'CONTABILIDAD DE COSTOS II', NULL, 2, 25, NULL, 'Planes y Programas Educación de Personas Jóvenes y Adultas 2023 (RM 1040/2022)'),
  ('CEA', 'Contaduría General', 'Técnico Medio II', 3, 'CONTABILIDAD DE SOCIEDADES', NULL, 1, 25, NULL, 'Planes y Programas Educación de Personas Jóvenes y Adultas 2023 (RM 1040/2022)'),
  ('CEA', 'Contaduría General', 'Técnico Medio II', 3, 'MODALIDADES DE GRADUACIÓN', NULL, 3, 25, NULL, 'Planes y Programas Educación de Personas Jóvenes y Adultas 2023 (RM 1040/2022)'),
  ('CEA', 'Gastronomía', 'Técnico Básico', 1, 'TÉCNICAS CULINARIAS E HISTORIA DE LA GASTRONOMÍA I', NULL, 1, 25, NULL, 'Planes y Programas Educación de Personas Jóvenes y Adultas 2023 (RM 1040/2022)'),
  ('CEA', 'Gastronomía', 'Técnico Básico', 1, 'INOCUIDAD, SEGURIDAD OCUPACIONAL Y MEDIO AMBIENTE', NULL, 3, 25, NULL, 'Planes y Programas Educación de Personas Jóvenes y Adultas 2023 (RM 1040/2022)'),
  ('CEA', 'Gastronomía', 'Técnico Básico', 2, 'TÉCNICAS CULINARIAS E HISTORIA DE LA GASTRONOMÍA II', NULL, 2, 25, NULL, 'Planes y Programas Educación de Personas Jóvenes y Adultas 2023 (RM 1040/2022)'),
  ('CEA', 'Gastronomía', 'Técnico Básico', 3, 'PROCEDIMIENTOS BÁSICOS DE REPOSTERÍA, PASTELERÍA Y PANADERIA I', NULL, 1, 25, NULL, 'Planes y Programas Educación de Personas Jóvenes y Adultas 2023 (RM 1040/2022)'),
  ('CEA', 'Gastronomía', 'Técnico Básico', 3, 'PROCEDIMIENTOS BÁSICOS DE REPOSTERÍA, PASTELERÍA Y PANADERIA II', NULL, 3, 25, NULL, 'Planes y Programas Educación de Personas Jóvenes y Adultas 2023 (RM 1040/2022)'),
  ('CEA', 'Gastronomía', 'Técnico Auxiliar', 1, 'NUTRICIÓN Y DIETÉTICA I', NULL, 1, 25, NULL, 'Planes y Programas Educación de Personas Jóvenes y Adultas 2023 (RM 1040/2022)'),
  ('CEA', 'Gastronomía', 'Técnico Auxiliar', 1, 'NUTRICIÓN Y DIETÉTICA II (COCINA VEGETARIANA)', NULL, 3, 25, NULL, 'Planes y Programas Educación de Personas Jóvenes y Adultas 2023 (RM 1040/2022)'),
  ('CEA', 'Gastronomía', 'Técnico Auxiliar', 2, 'SERVICIO DE COMEDOR ETIQUETA Y PROTOCOLO', NULL, 2, 25, NULL, 'Planes y Programas Educación de Personas Jóvenes y Adultas 2023 (RM 1040/2022)'),
  ('CEA', 'Gastronomía', 'Técnico Auxiliar', 3, 'COCINA INTERNACIONAL BÁSICA', NULL, 1, 25, NULL, 'Planes y Programas Educación de Personas Jóvenes y Adultas 2023 (RM 1040/2022)'),
  ('CEA', 'Gastronomía', 'Técnico Auxiliar', 3, 'ORGANIZACIÓN Y GESTIÓN DE ALIMENTOS Y BEBIDAS', NULL, 3, 25, NULL, 'Planes y Programas Educación de Personas Jóvenes y Adultas 2023 (RM 1040/2022)'),
  ('CEA', 'Gastronomía', 'Técnico Medio I', 1, 'REPOSTERÍA PASTELERÍA Y PANADERÍA II', NULL, 1, 25, NULL, 'Planes y Programas Educación de Personas Jóvenes y Adultas 2023 (RM 1040/2022)'),
  ('CEA', 'Gastronomía', 'Técnico Medio I', 1, 'GASTRONOMÍA NACIONAL II (OCCIDENTAL Y ORIENTAL)I', NULL, 3, 25, NULL, 'Planes y Programas Educación de Personas Jóvenes y Adultas 2023 (RM 1040/2022)'),
  ('CEA', 'Gastronomía', 'Técnico Medio I', 2, 'INGLÉS', NULL, 2, 25, NULL, 'Planes y Programas Educación de Personas Jóvenes y Adultas 2023 (RM 1040/2022)'),
  ('CEA', 'Gastronomía', 'Técnico Medio I', 3, 'BAR Y COCTELERÍA', NULL, 1, 25, NULL, 'Planes y Programas Educación de Personas Jóvenes y Adultas 2023 (RM 1040/2022)'),
  ('CEA', 'Gastronomía', 'Técnico Medio I', 3, 'EMPRENDIMIENTO PRODUCTIVO', NULL, 3, 25, NULL, 'Planes y Programas Educación de Personas Jóvenes y Adultas 2023 (RM 1040/2022)'),
  ('CEA', 'Gastronomía', 'Técnico Medio II', 1, 'COCINA INTERNACIONAL II', NULL, 1, 25, NULL, 'Planes y Programas Educación de Personas Jóvenes y Adultas 2023 (RM 1040/2022)'),
  ('CEA', 'Gastronomía', 'Técnico Medio II', 1, 'CHOCOLATERÍA Y DECORADO DE TORTAS - POSTRES', NULL, 3, 25, NULL, 'Planes y Programas Educación de Personas Jóvenes y Adultas 2023 (RM 1040/2022)'),
  ('CEA', 'Gastronomía', 'Técnico Medio II', 2, 'GARNISH', NULL, 2, 25, NULL, 'Planes y Programas Educación de Personas Jóvenes y Adultas 2023 (RM 1040/2022)'),
  ('CEA', 'Gastronomía', 'Técnico Medio II', 3, 'INFORMÁTICA APLICADA A LA GASTRONOMÍA', NULL, 1, 25, NULL, 'Planes y Programas Educación de Personas Jóvenes y Adultas 2023 (RM 1040/2022)'),
  ('CEA', 'Gastronomía', 'Técnico Medio II', 3, 'MODALIDADES DE GRADUACIÓN', NULL, 3, 25, NULL, 'Planes y Programas Educación de Personas Jóvenes y Adultas 2023 (RM 1040/2022)'),
  ('CEA', 'Mecánica Automotriz', 'Técnico Básico', 1, 'SEGURIDAD OCUPACIONAL Y MEDIO AMBIENTE', NULL, 1, 25, NULL, 'Planes y Programas Educación de Personas Jóvenes y Adultas 2023 (RM 1040/2022)'),
  ('CEA', 'Mecánica Automotriz', 'Técnico Básico', 1, 'METROLOGÍA AUTOMOTRIZ', NULL, 3, 25, NULL, 'Planes y Programas Educación de Personas Jóvenes y Adultas 2023 (RM 1040/2022)'),
  ('CEA', 'Mecánica Automotriz', 'Técnico Básico', 2, 'MOTORES A GASOLINA I', NULL, 2, 25, NULL, 'Planes y Programas Educación de Personas Jóvenes y Adultas 2023 (RM 1040/2022)'),
  ('CEA', 'Mecánica Automotriz', 'Técnico Básico', 3, 'MOTORES A GASOLINA II', NULL, 2, 25, NULL, 'Planes y Programas Educación de Personas Jóvenes y Adultas 2023 (RM 1040/2022)'),
  ('CEA', 'Mecánica Automotriz', 'Técnico Auxiliar', 1, 'MATEMÁTICA AUTOMOTRIZ', NULL, 1, 25, NULL, 'Planes y Programas Educación de Personas Jóvenes y Adultas 2023 (RM 1040/2022)'),
  ('CEA', 'Mecánica Automotriz', 'Técnico Auxiliar', 1, 'ELECTRICIDAD AUTOMOTRIZ I', NULL, 3, 25, NULL, 'Planes y Programas Educación de Personas Jóvenes y Adultas 2023 (RM 1040/2022)'),
  ('CEA', 'Mecánica Automotriz', 'Técnico Auxiliar', 2, 'INYECCIÓN A GASOLINA Y GNV', NULL, 2, 25, NULL, 'Planes y Programas Educación de Personas Jóvenes y Adultas 2023 (RM 1040/2022)'),
  ('CEA', 'Mecánica Automotriz', 'Técnico Auxiliar', 3, 'REPARACIÓN DE MOTORES', NULL, 1, 25, NULL, 'Planes y Programas Educación de Personas Jóvenes y Adultas 2023 (RM 1040/2022)'),
  ('CEA', 'Mecánica Automotriz', 'Técnico Auxiliar', 3, 'DESARROLLO DE LA CREATIVIDAD Y MIRADA EMPRESARIAL', NULL, 3, 25, NULL, 'Planes y Programas Educación de Personas Jóvenes y Adultas 2023 (RM 1040/2022)'),
  ('CEA', 'Mecánica Automotriz', 'Técnico Medio I', 1, 'FÍSICA QUÍMICA AUTOMOTRIZ', NULL, 1, 25, NULL, 'Planes y Programas Educación de Personas Jóvenes y Adultas 2023 (RM 1040/2022)'),
  ('CEA', 'Mecánica Automotriz', 'Técnico Medio I', 1, 'ELECTRICIDAD AUTOMOTRIZ II', NULL, 3, 25, NULL, 'Planes y Programas Educación de Personas Jóvenes y Adultas 2023 (RM 1040/2022)'),
  ('CEA', 'Mecánica Automotriz', 'Técnico Medio I', 2, 'ELECTRÓNICA AUTOMOTRIZ', NULL, 2, 25, NULL, 'Planes y Programas Educación de Personas Jóvenes y Adultas 2023 (RM 1040/2022)'),
  ('CEA', 'Mecánica Automotriz', 'Técnico Medio I', 3, 'SISTEMA DE DIRECCIÓN Y DE FRENOS', NULL, 2, 25, NULL, 'Planes y Programas Educación de Personas Jóvenes y Adultas 2023 (RM 1040/2022)'),
  ('CEA', 'Mecánica Automotriz', 'Técnico Medio II', 1, 'DIBUJO TÉCNICO AUTOMOTRIZ', NULL, 1, 25, NULL, 'Planes y Programas Educación de Personas Jóvenes y Adultas 2023 (RM 1040/2022)'),
  ('CEA', 'Mecánica Automotriz', 'Técnico Medio II', 1, 'CHAPERIA Y SOLDADURA', NULL, 3, 25, NULL, 'Planes y Programas Educación de Personas Jóvenes y Adultas 2023 (RM 1040/2022)'),
  ('CEA', 'Mecánica Automotriz', 'Técnico Medio II', 2, 'MOTOR A DIESEL', NULL, 2, 25, NULL, 'Planes y Programas Educación de Personas Jóvenes y Adultas 2023 (RM 1040/2022)'),
  ('CEA', 'Mecánica Automotriz', 'Técnico Medio II', 3, 'DIAGNÓSTICO ELECTRÓNICO AUTOMOTRIZ', NULL, 1, 25, NULL, 'Planes y Programas Educación de Personas Jóvenes y Adultas 2023 (RM 1040/2022)'),
  ('CEA', 'Mecánica Automotriz', 'Técnico Medio II', 3, 'MODALIDADES DE GRADUACIÓN', NULL, 3, 25, NULL, 'Planes y Programas Educación de Personas Jóvenes y Adultas 2023 (RM 1040/2022)')
) AS v(nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
WHERE NOT EXISTS (
  SELECT 1 FROM public.cat_contenidos c
   WHERE c.nivel = v.nivel AND c.area = v.area AND c.grado = v.grado AND c.titulo = v.titulo
);
