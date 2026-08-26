INSERT INTO public.cat_perfiles_salida
  (nivel, area, grado, texto, fuente)
SELECT v.nivel, v.area, v.grado, v.texto, v.fuente
FROM (VALUES
  ('BTH', 'MECÁNICA AUTOMOTRIZ', 'CUARTO AÑO DE ESCOLARIDAD', '• Conoce y aplica normas de seguridad industrial en el taller de mecánica automotriz.
• Conoce y aplica prácticas de actuación de primeros auxilios ante los incidentes y lesiones más comunes en el taller de mecánica automotriz.
• Utiliza las herramientas y equipamientos del taller de mecánica automotriz con responsabilidad y disciplina.
• Realiza prácticas de técnicas de soldadura para mecánica automotriz.
• Conoce los principales componentes del motor y sus funciones.', 'Planes y Programas del Bachillerato Técnico Humanístico 2023 (RM 1040/2022), p. impresa 10'),
  ('BTH', 'MECÁNICA AUTOMOTRIZ', 'QUINTO AÑO DE ESCOLARIDAD', '• Manipula adecuadamente las herramientas, instrumentos y equipos durante el diagnóstico a los diferentes sistemas del motor como también la parte eléctrica del automóvil utilizando normas de higiene, seguridad demostrando responsabilidad durante sus prácticas.
• Aplica la matemática, física y química a los procesos y prácticas de la carrera mecánica automotriz.', 'Planes y Programas del Bachillerato Técnico Humanístico 2023 (RM 1040/2022), p. impresa 12'),
  ('BTH', 'MECÁNICA AUTOMOTRIZ', 'SEXTO AÑO DE ESCOLARIDAD', '• Conoce los sistemas de automóvil y el mantenimiento preventivo de los mismos.
• Realiza mantenimientos preventivos, correctivos y reparaciones de motores a gasolina y los diferentes sistemas del vehículo de acuerdo a las especificaciones técnicas del fabricante y circuitos eléctricos del automóvil; demostrando responsabilidad y orden en el taller.
• Emprende proyectos productivos individuales y comunitarios en mecánica automotriz, respondiendo a las demandas, problemáticas y necesidades del contexto desde las potencialidades y vocaciones productivas locales, regionales y territoriales.', 'Planes y Programas del Bachillerato Técnico Humanístico 2023 (RM 1040/2022), p. impresa 14'),
  ('BTH', 'GASTRONOMÍA', 'CUARTO AÑO DE ESCOLARIDAD', '• Conoce y aplica normas de inocuidad alimentaria, seguridad ocupacional y medioambiente en gastronomía.
• Conoce y aplica prácticas de actuación de primeros auxilios ante los incidentes y lesiones más comunes en el ámbito de la gastronomía.
• Utiliza los utensilios, herramientas y equipos tecnológicos en los talleres de cocina, con responsabilidad y trabajo en equipo.
• Elabora productos gastronómicos básicos aplicando técnicas culinarias.', 'Planes y Programas del Bachillerato Técnico Humanístico 2023 (RM 1040/2022), p. impresa 17'),
  ('BTH', 'GASTRONOMÍA', 'QUINTO AÑO DE ESCOLARIDAD', '• Conoce y aplica procedimientos y técnicas culinarias.
• Aplica los procedimientos básicos de repostería, pastelería y panadería, en la elaboración de recetas en el taller de gastronomía con responsabilidad y trabajo en equipo.
• Elabora productos gastronómicos, aplicando criterios de nutrición y dietética.', 'Planes y Programas del Bachillerato Técnico Humanístico 2023 (RM 1040/2022), p. impresa 19'),
  ('BTH', 'GASTRONOMÍA', 'SEXTO AÑO DE ESCOLARIDAD', '• Elabora productos gastronómicos de la cocina nacional e internacional.
• Brinda servicios ante los requerimientos del mercado local, aplicando etiqueta y protocolo.
• Utiliza la terminología culinaria en lengua castellana, extranjera y originaria.
• Conoce y desarrolla sus funciones de acuerdo a la organización de empresas gastronómicas.
• Elabora proyecto de emprendimiento productivo gastronómico, respondiendo a las demandas, problemáticas y necesidades del contexto con creatividad y trabajo en equipo.', 'Planes y Programas del Bachillerato Técnico Humanístico 2023 (RM 1040/2022), p. impresa 21'),
  ('BTH', 'CONTADURÍA GENERAL', 'CUARTO AÑO DE ESCOLARIDAD', '• Analiza las normas y principios vigentes de la administración comercial, considerando su relación con las diferentes áreas productivas y asumiendo con criterio reflexivo la responsabilidad social que conlleva la aplicación de las mismas.
• Identifica las etapas de gestión y principios corporativos considerando sus características y fundamentos de la realidad económica boliviana.
• Aplica conocimientos adquiridos en el ejercicio de llenado y recepción de documentos mercantiles, respetando las normas vigentes en el país.', 'Planes y Programas del Bachillerato Técnico Humanístico 2023 (RM 1040/2022), p. impresa 109'),
  ('BTH', 'CONTADURÍA GENERAL', 'QUINTO AÑO DE ESCOLARIDAD', '• Reconoce los elementos que componen los libros contables de acuerdo a la normativa vigente, considerando el modelo y plan de negocios.
• Aplica los documentos mercantiles de acuerdo a las transacciones realizadas por la entidad comercial y en función al manual y plan de cuentas establecido.
• Realiza o elabora estados financieros del ciclo contable considerando las características de la iniciativa productiva, asumiendo una actitud responsable y crítica según la información obtenida.
• Plantea propuestas de mejora, sugerencias y/u observaciones, manifestando creatividad en sus consideraciones para consolidar el emprendimiento, considerando las potencialidades del contexto.', 'Planes y Programas del Bachillerato Técnico Humanístico 2023 (RM 1040/2022), p. impresa 110'),
  ('BTH', 'CONTADURÍA GENERAL', 'SEXTO AÑO DE ESCOLARIDAD', '• Planifica y ejecuta el manejo de estados financieros en el marco de la normativa vigente establecida en el país y considerando las características de la iniciativa productiva, asumiendo una actitud responsable, transparente y propositiva.
• Maneja Software contable que se utilizan en el ejercicio de la profesión según las características de la iniciativa productiva y el entorno donde se desarrolla, demostrando creatividad y responsabilidad en su implementación.
• Realiza arqueos de caja y los registra en el programa que utiliza la entidad comercial, optimizando los procesos administrativos y contribuyendo a la sostenibilidad de los mismos.
• Brinda soluciones de manera eficaz y eficiente, contribuyendo a disminuir errores en el manejo contable de las iniciativas corporativas.', 'Planes y Programas del Bachillerato Técnico Humanístico 2023 (RM 1040/2022), p. impresa 112')
) AS v(nivel, area, grado, texto, fuente)
WHERE NOT EXISTS (
  SELECT 1 FROM public.cat_perfiles_salida p
   WHERE p.nivel = v.nivel AND COALESCE(p.area, '') = COALESCE(v.area, '')
     AND COALESCE(p.grado, '') = COALESCE(v.grado, '')
);
