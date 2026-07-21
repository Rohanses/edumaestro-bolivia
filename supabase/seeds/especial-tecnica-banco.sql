-- EDUCACIÓN ESPECIAL · Educación Técnica Tecnológica Productiva — banco de la
-- planificación MODULAR (Plan Semestral Modular + Plan Modular).
-- Fuente: Lineamientos Curriculares y Metodológicos de Formación Técnica
-- Tecnológica Productiva para Personas con Discapacidad en Centros de Educación
-- Especial (2023) + Guía Metodológica 2026 (secc. 1.6.3.5).
-- cat_contenidos: area = MÓDULO, eje_articulador = PROGRAMA (Orientación
-- Vocacional · Aprestamiento a la Formación Técnica · Especialidad Técnica
-- Tecnológica Productiva), grado='Único'. El módulo ya define su semestre
-- (módulos 1-2 = 1er semestre, 3-4 = 2°), por eso NO se filtra por semana.
-- descripcion = orientaciones metodológicas. Materiales (recursos) y criterios
-- Ser/Saber/Hacer por MÓDULO, nivel='Especial'. Idempotente.

INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador)
SELECT 'Especial','Autoconocimiento, intereses y habilidades personales','Único',1,'Reconocimiento de las propias habilidades y capacidades','Actividades vivenciales y de autoexploración en las que cada estudiante descubre lo que sabe hacer y lo que le agrada. Se registra con apoyos visuales accesibles y se comparte en grupo.',1,4,'Orientación Vocacional'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_contenidos WHERE nivel='Especial' AND area='Autoconocimiento, intereses y habilidades personales' AND grado='Único' AND eje_articulador='Orientación Vocacional' AND titulo='Reconocimiento de las propias habilidades y capacidades');
INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador)
SELECT 'Especial','Autoconocimiento, intereses y habilidades personales','Único',1,'Identificación de intereses y preferencias personales','Exploración de gustos y preferencias mediante muestras de materiales, imágenes y experiencias directas de distintos oficios. Se respeta el ritmo y la forma de expresión de cada estudiante.',2,4,'Orientación Vocacional'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_contenidos WHERE nivel='Especial' AND area='Autoconocimiento, intereses y habilidades personales' AND grado='Único' AND eje_articulador='Orientación Vocacional' AND titulo='Identificación de intereses y preferencias personales');
INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador)
SELECT 'Especial','Autoconocimiento, intereses y habilidades personales','Único',1,'Autoestima y valoración del trabajo propio','Dinámicas de reconocimiento de logros personales y de valoración del esfuerzo propio y de los compañeros. Se refuerza la seguridad para elegir y decidir.',3,4,'Orientación Vocacional'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_contenidos WHERE nivel='Especial' AND area='Autoconocimiento, intereses y habilidades personales' AND grado='Único' AND eje_articulador='Orientación Vocacional' AND titulo='Autoestima y valoración del trabajo propio');
INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador)
SELECT 'Especial','Autoconocimiento, intereses y habilidades personales','Único',1,'La familia y la comunidad en la elección vocacional','Conversatorios con la familia sobre las expectativas y posibilidades laborales del contexto. Se articula la mirada de la familia con los intereses del estudiante.',4,4,'Orientación Vocacional'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_contenidos WHERE nivel='Especial' AND area='Autoconocimiento, intereses y habilidades personales' AND grado='Único' AND eje_articulador='Orientación Vocacional' AND titulo='La familia y la comunidad en la elección vocacional');
INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador)
SELECT 'Especial','Autoconocimiento, intereses y habilidades personales','Único',1,'Perfil personal de habilidades','Elaboración guiada del perfil personal con apoyos gráficos, registrando habilidades, intereses y necesidades de apoyo. Es el insumo del proceso de orientación.',1,4,'Orientación Vocacional'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_contenidos WHERE nivel='Especial' AND area='Autoconocimiento, intereses y habilidades personales' AND grado='Único' AND eje_articulador='Orientación Vocacional' AND titulo='Perfil personal de habilidades');
INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador)
SELECT 'Especial','Autoconocimiento, intereses y habilidades personales','Único',1,'Toma de decisiones y proyecto de vida','Actividades de elección entre alternativas y de anticipación de consecuencias, aplicadas a situaciones de la vida diaria y laboral. Se acompaña la construcción del proyecto de vida.',2,4,'Orientación Vocacional'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_contenidos WHERE nivel='Especial' AND area='Autoconocimiento, intereses y habilidades personales' AND grado='Único' AND eje_articulador='Orientación Vocacional' AND titulo='Toma de decisiones y proyecto de vida');
INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador)
SELECT 'Especial','Exploración de oficios y áreas ocupacionales','Único',1,'Los oficios y las ocupaciones de la comunidad','Reconocimiento de los oficios presentes en el entorno mediante imágenes, videos accesibles y conversación. Se relacionan con las necesidades de la comunidad.',1,4,'Orientación Vocacional'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_contenidos WHERE nivel='Especial' AND area='Exploración de oficios y áreas ocupacionales' AND grado='Único' AND eje_articulador='Orientación Vocacional' AND titulo='Los oficios y las ocupaciones de la comunidad');
INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador)
SELECT 'Especial','Exploración de oficios y áreas ocupacionales','Único',1,'Visitas y observación de talleres y espacios productivos','Salidas pedagógicas a talleres del Centro y espacios productivos de la comunidad para observar procesos reales. Se prepara la visita con anticipación visual.',2,4,'Orientación Vocacional'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_contenidos WHERE nivel='Especial' AND area='Exploración de oficios y áreas ocupacionales' AND grado='Único' AND eje_articulador='Orientación Vocacional' AND titulo='Visitas y observación de talleres y espacios productivos');
INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador)
SELECT 'Especial','Exploración de oficios y áreas ocupacionales','Único',1,'Herramientas, materiales e insumos de cada oficio','Exploración táctil y manipulativa de las herramientas y materiales propios de cada oficio con las adaptaciones necesarias. Se cuida siempre la seguridad.',3,4,'Orientación Vocacional'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_contenidos WHERE nivel='Especial' AND area='Exploración de oficios y áreas ocupacionales' AND grado='Único' AND eje_articulador='Orientación Vocacional' AND titulo='Herramientas, materiales e insumos de cada oficio');
INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador)
SELECT 'Especial','Exploración de oficios y áreas ocupacionales','Único',1,'Prácticas exploratorias en las especialidades del Centro','Rotación por las especialidades que oferta el Centro con prácticas breves y guiadas. Se registra la respuesta y el interés de cada estudiante.',4,4,'Orientación Vocacional'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_contenidos WHERE nivel='Especial' AND area='Exploración de oficios y áreas ocupacionales' AND grado='Único' AND eje_articulador='Orientación Vocacional' AND titulo='Prácticas exploratorias en las especialidades del Centro');
INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador)
SELECT 'Especial','Exploración de oficios y áreas ocupacionales','Único',1,'El trabajo como valor y aporte a la comunidad','Reflexión sobre la dignidad del trabajo y su aporte a la familia y a la comunidad, desde el enfoque sociocomunitario productivo. Se comparten experiencias de personas con discapacidad trabajadoras.',1,4,'Orientación Vocacional'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_contenidos WHERE nivel='Especial' AND area='Exploración de oficios y áreas ocupacionales' AND grado='Único' AND eje_articulador='Orientación Vocacional' AND titulo='El trabajo como valor y aporte a la comunidad');
INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador)
SELECT 'Especial','Exploración de oficios y áreas ocupacionales','Único',1,'Registro de preferencias ocupacionales','Sistematización de las preferencias observadas durante las prácticas exploratorias con instrumentos accesibles. Sirve de base para la elección posterior.',2,4,'Orientación Vocacional'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_contenidos WHERE nivel='Especial' AND area='Exploración de oficios y áreas ocupacionales' AND grado='Único' AND eje_articulador='Orientación Vocacional' AND titulo='Registro de preferencias ocupacionales');
INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador)
SELECT 'Especial','Habilidades sociales y hábitos de trabajo','Único',1,'Normas de convivencia en el taller','Construcción participativa de las normas del taller y de su cumplimiento cotidiano con apoyos visuales. Se refuerza positivamente el cumplimiento.',1,4,'Orientación Vocacional'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_contenidos WHERE nivel='Especial' AND area='Habilidades sociales y hábitos de trabajo' AND grado='Único' AND eje_articulador='Orientación Vocacional' AND titulo='Normas de convivencia en el taller');
INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador)
SELECT 'Especial','Habilidades sociales y hábitos de trabajo','Único',1,'Puntualidad, asistencia y responsabilidad','Rutinas y registros visuales de asistencia y puntualidad que fortalecen los hábitos laborales. Se involucra a la familia en el seguimiento.',2,4,'Orientación Vocacional'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_contenidos WHERE nivel='Especial' AND area='Habilidades sociales y hábitos de trabajo' AND grado='Único' AND eje_articulador='Orientación Vocacional' AND titulo='Puntualidad, asistencia y responsabilidad');
INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador)
SELECT 'Especial','Habilidades sociales y hábitos de trabajo','Único',1,'Comunicación y trato en el trabajo','Práctica de saludar, pedir, preguntar y agradecer en situaciones simuladas y reales de trabajo, con el sistema de comunicación de cada estudiante.',3,4,'Orientación Vocacional'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_contenidos WHERE nivel='Especial' AND area='Habilidades sociales y hábitos de trabajo' AND grado='Único' AND eje_articulador='Orientación Vocacional' AND titulo='Comunicación y trato en el trabajo');
INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador)
SELECT 'Especial','Habilidades sociales y hábitos de trabajo','Único',1,'Trabajo en equipo y cooperación','Actividades productivas grupales en las que cada estudiante asume un rol dentro del proceso. Se valora el aporte de cada integrante.',4,4,'Orientación Vocacional'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_contenidos WHERE nivel='Especial' AND area='Habilidades sociales y hábitos de trabajo' AND grado='Único' AND eje_articulador='Orientación Vocacional' AND titulo='Trabajo en equipo y cooperación');
INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador)
SELECT 'Especial','Habilidades sociales y hábitos de trabajo','Único',1,'Cuidado de las herramientas y del espacio de trabajo','Rutinas de limpieza, orden y guardado de herramientas al concluir la actividad. Se enseña como parte del hábito laboral.',1,4,'Orientación Vocacional'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_contenidos WHERE nivel='Especial' AND area='Habilidades sociales y hábitos de trabajo' AND grado='Único' AND eje_articulador='Orientación Vocacional' AND titulo='Cuidado de las herramientas y del espacio de trabajo');
INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador)
SELECT 'Especial','Habilidades sociales y hábitos de trabajo','Único',1,'Resolución de conflictos y pedido de ayuda','Estrategias sencillas para resolver desacuerdos y para solicitar apoyo cuando se necesita. Se trabaja con juego de roles e historias sociales.',2,4,'Orientación Vocacional'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_contenidos WHERE nivel='Especial' AND area='Habilidades sociales y hábitos de trabajo' AND grado='Único' AND eje_articulador='Orientación Vocacional' AND titulo='Resolución de conflictos y pedido de ayuda');
INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador)
SELECT 'Especial','Aptitudes técnicas y elección vocacional','Único',1,'Destrezas manuales y precisión en tareas técnicas','Prácticas graduadas que permiten observar la destreza manual y la precisión de cada estudiante con las adaptaciones necesarias. Se registra el desempeño.',1,4,'Orientación Vocacional'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_contenidos WHERE nivel='Especial' AND area='Aptitudes técnicas y elección vocacional' AND grado='Único' AND eje_articulador='Orientación Vocacional' AND titulo='Destrezas manuales y precisión en tareas técnicas');
INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador)
SELECT 'Especial','Aptitudes técnicas y elección vocacional','Único',1,'Seguimiento de instrucciones y secuencias de trabajo','Ejecución de tareas de dos a cuatro pasos con apoyos visuales, valorando la autonomía alcanzada. Se aumenta gradualmente la complejidad.',2,4,'Orientación Vocacional'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_contenidos WHERE nivel='Especial' AND area='Aptitudes técnicas y elección vocacional' AND grado='Único' AND eje_articulador='Orientación Vocacional' AND titulo='Seguimiento de instrucciones y secuencias de trabajo');
INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador)
SELECT 'Especial','Aptitudes técnicas y elección vocacional','Único',1,'Atención, constancia y ritmo de trabajo','Actividades productivas de duración creciente que permiten valorar la atención y la constancia. Se ajustan los tiempos y descansos según cada estudiante.',3,4,'Orientación Vocacional'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_contenidos WHERE nivel='Especial' AND area='Aptitudes técnicas y elección vocacional' AND grado='Único' AND eje_articulador='Orientación Vocacional' AND titulo='Atención, constancia y ritmo de trabajo');
INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador)
SELECT 'Especial','Aptitudes técnicas y elección vocacional','Único',1,'Prácticas rotativas en dos o más especialidades','Rotación estructurada por las especialidades preseleccionadas con tareas reales y acompañamiento. Se compara el desempeño y la motivación.',4,4,'Orientación Vocacional'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_contenidos WHERE nivel='Especial' AND area='Aptitudes técnicas y elección vocacional' AND grado='Único' AND eje_articulador='Orientación Vocacional' AND titulo='Prácticas rotativas en dos o más especialidades');
INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador)
SELECT 'Especial','Aptitudes técnicas y elección vocacional','Único',1,'Valoración conjunta con la familia y el equipo','Reunión de valoración con la familia y el equipo multidisciplinario para contrastar la información recogida. Se decide de forma participativa.',1,4,'Orientación Vocacional'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_contenidos WHERE nivel='Especial' AND area='Aptitudes técnicas y elección vocacional' AND grado='Único' AND eje_articulador='Orientación Vocacional' AND titulo='Valoración conjunta con la familia y el equipo');
INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador)
SELECT 'Especial','Aptitudes técnicas y elección vocacional','Único',1,'Elección de la especialidad e informe de orientación','Acompañamiento en la elección de la especialidad y elaboración del informe de orientación vocacional. El informe orienta el aprestamiento posterior.',2,4,'Orientación Vocacional'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_contenidos WHERE nivel='Especial' AND area='Aptitudes técnicas y elección vocacional' AND grado='Único' AND eje_articulador='Orientación Vocacional' AND titulo='Elección de la especialidad e informe de orientación');
INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador)
SELECT 'Especial','Seguridad, higiene y organización del espacio de trabajo','Único',1,'Normas de seguridad en el taller','Reconocimiento y práctica de las normas de seguridad del taller con señalización visual accesible. Se practican simulacros y rutinas de prevención.',1,4,'Aprestamiento a la Formación Técnica'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_contenidos WHERE nivel='Especial' AND area='Seguridad, higiene y organización del espacio de trabajo' AND grado='Único' AND eje_articulador='Aprestamiento a la Formación Técnica' AND titulo='Normas de seguridad en el taller');
INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador)
SELECT 'Especial','Seguridad, higiene y organización del espacio de trabajo','Único',1,'Uso de implementos de protección personal','Uso correcto de mandil, guantes, gorro, barbijo u otros implementos según la especialidad. Se verifica su uso al inicio de cada práctica.',2,4,'Aprestamiento a la Formación Técnica'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_contenidos WHERE nivel='Especial' AND area='Seguridad, higiene y organización del espacio de trabajo' AND grado='Único' AND eje_articulador='Aprestamiento a la Formación Técnica' AND titulo='Uso de implementos de protección personal');
INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador)
SELECT 'Especial','Seguridad, higiene y organización del espacio de trabajo','Único',1,'Higiene personal y del espacio productivo','Rutinas de higiene personal y limpieza del espacio antes y después de la actividad productiva. Es requisito en las especialidades de alimentos y servicios.',3,4,'Aprestamiento a la Formación Técnica'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_contenidos WHERE nivel='Especial' AND area='Seguridad, higiene y organización del espacio de trabajo' AND grado='Único' AND eje_articulador='Aprestamiento a la Formación Técnica' AND titulo='Higiene personal y del espacio productivo');
INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador)
SELECT 'Especial','Seguridad, higiene y organización del espacio de trabajo','Único',1,'Organización y distribución del espacio de trabajo','Distribución accesible y ergonómica del mobiliario, las herramientas y los materiales del taller. Se considera la condición de cada estudiante.',4,4,'Aprestamiento a la Formación Técnica'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_contenidos WHERE nivel='Especial' AND area='Seguridad, higiene y organización del espacio de trabajo' AND grado='Único' AND eje_articulador='Aprestamiento a la Formación Técnica' AND titulo='Organización y distribución del espacio de trabajo');
INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador)
SELECT 'Especial','Seguridad, higiene y organización del espacio de trabajo','Único',1,'Manejo y almacenamiento seguro de materiales','Clasificación, etiquetado y guardado seguro de materiales e insumos con apoyos visuales. Se previenen accidentes y pérdidas.',1,4,'Aprestamiento a la Formación Técnica'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_contenidos WHERE nivel='Especial' AND area='Seguridad, higiene y organización del espacio de trabajo' AND grado='Único' AND eje_articulador='Aprestamiento a la Formación Técnica' AND titulo='Manejo y almacenamiento seguro de materiales');
INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador)
SELECT 'Especial','Seguridad, higiene y organización del espacio de trabajo','Único',1,'Prevención de riesgos y actuación ante emergencias','Identificación de los riesgos propios de la especialidad y práctica de las acciones básicas ante una emergencia. Se coordina con el Centro.',2,4,'Aprestamiento a la Formación Técnica'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_contenidos WHERE nivel='Especial' AND area='Seguridad, higiene y organización del espacio de trabajo' AND grado='Único' AND eje_articulador='Aprestamiento a la Formación Técnica' AND titulo='Prevención de riesgos y actuación ante emergencias');
INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador)
SELECT 'Especial','Manejo de herramientas y materiales básicos','Único',1,'Reconocimiento de las herramientas de la especialidad','Identificación de cada herramienta por su nombre, forma y función mediante manipulación directa y fichas visuales. Se asocia herramienta con tarea.',1,4,'Aprestamiento a la Formación Técnica'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_contenidos WHERE nivel='Especial' AND area='Manejo de herramientas y materiales básicos' AND grado='Único' AND eje_articulador='Aprestamiento a la Formación Técnica' AND titulo='Reconocimiento de las herramientas de la especialidad');
INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador)
SELECT 'Especial','Manejo de herramientas y materiales básicos','Único',1,'Técnicas básicas de uso de herramientas manuales','Prácticas guiadas del uso correcto de las herramientas manuales, con adaptadores y plantillas cuando se requiere. Se corrige la postura y el agarre.',2,4,'Aprestamiento a la Formación Técnica'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_contenidos WHERE nivel='Especial' AND area='Manejo de herramientas y materiales básicos' AND grado='Único' AND eje_articulador='Aprestamiento a la Formación Técnica' AND titulo='Técnicas básicas de uso de herramientas manuales');
INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador)
SELECT 'Especial','Manejo de herramientas y materiales básicos','Único',1,'Materiales e insumos: características y usos','Exploración de los materiales de la especialidad, sus características, calidad y usos. Se aprende a seleccionarlos según la tarea.',3,4,'Aprestamiento a la Formación Técnica'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_contenidos WHERE nivel='Especial' AND area='Manejo de herramientas y materiales básicos' AND grado='Único' AND eje_articulador='Aprestamiento a la Formación Técnica' AND titulo='Materiales e insumos: características y usos');
INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador)
SELECT 'Especial','Manejo de herramientas y materiales básicos','Único',1,'Medición y cálculo aplicado a la especialidad','Actividades de medir, pesar y contar aplicadas a las tareas reales de la especialidad con instrumentos adaptados. Se vincula con la matemática aplicada.',4,4,'Aprestamiento a la Formación Técnica'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_contenidos WHERE nivel='Especial' AND area='Manejo de herramientas y materiales básicos' AND grado='Único' AND eje_articulador='Aprestamiento a la Formación Técnica' AND titulo='Medición y cálculo aplicado a la especialidad');
INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador)
SELECT 'Especial','Manejo de herramientas y materiales básicos','Único',1,'Mantenimiento y cuidado de las herramientas','Limpieza, revisión y guardado de las herramientas como parte de la rutina de trabajo. Se enseña a reportar desperfectos.',1,4,'Aprestamiento a la Formación Técnica'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_contenidos WHERE nivel='Especial' AND area='Manejo de herramientas y materiales básicos' AND grado='Único' AND eje_articulador='Aprestamiento a la Formación Técnica' AND titulo='Mantenimiento y cuidado de las herramientas');
INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador)
SELECT 'Especial','Manejo de herramientas y materiales básicos','Único',1,'Aprovechamiento de materiales y cuidado del entorno','Uso responsable de los materiales, reaprovechamiento de residuos y cuidado del medio ambiente en los procesos productivos.',2,4,'Aprestamiento a la Formación Técnica'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_contenidos WHERE nivel='Especial' AND area='Manejo de herramientas y materiales básicos' AND grado='Único' AND eje_articulador='Aprestamiento a la Formación Técnica' AND titulo='Aprovechamiento de materiales y cuidado del entorno');
INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador)
SELECT 'Especial','Destrezas prácticas y procesos productivos sencillos','Único',1,'Secuencias de trabajo paso a paso','Ejecución de procesos productivos organizados en pasos con apoyo de secuencias visuales. Se avanza hacia la ejecución autónoma.',1,4,'Aprestamiento a la Formación Técnica'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_contenidos WHERE nivel='Especial' AND area='Destrezas prácticas y procesos productivos sencillos' AND grado='Único' AND eje_articulador='Aprestamiento a la Formación Técnica' AND titulo='Secuencias de trabajo paso a paso');
INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador)
SELECT 'Especial','Destrezas prácticas y procesos productivos sencillos','Único',1,'Elaboración de piezas y productos sencillos','Producción guiada de piezas o productos sencillos completos, desde la preparación hasta el acabado. Cada estudiante concluye su producto.',2,4,'Aprestamiento a la Formación Técnica'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_contenidos WHERE nivel='Especial' AND area='Destrezas prácticas y procesos productivos sencillos' AND grado='Único' AND eje_articulador='Aprestamiento a la Formación Técnica' AND titulo='Elaboración de piezas y productos sencillos');
INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador)
SELECT 'Especial','Destrezas prácticas y procesos productivos sencillos','Único',1,'Precisión, acabado y presentación del producto','Trabajo del detalle, el acabado y la presentación del producto elaborado. Se compara con un modelo de referencia.',3,4,'Aprestamiento a la Formación Técnica'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_contenidos WHERE nivel='Especial' AND area='Destrezas prácticas y procesos productivos sencillos' AND grado='Único' AND eje_articulador='Aprestamiento a la Formación Técnica' AND titulo='Precisión, acabado y presentación del producto');
INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador)
SELECT 'Especial','Destrezas prácticas y procesos productivos sencillos','Único',1,'Ritmo de trabajo y manejo del tiempo','Organización del tiempo de la jornada productiva con apoyos visuales de inicio, desarrollo y cierre. Se incrementa progresivamente la exigencia.',4,4,'Aprestamiento a la Formación Técnica'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_contenidos WHERE nivel='Especial' AND area='Destrezas prácticas y procesos productivos sencillos' AND grado='Único' AND eje_articulador='Aprestamiento a la Formación Técnica' AND titulo='Ritmo de trabajo y manejo del tiempo');
INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador)
SELECT 'Especial','Destrezas prácticas y procesos productivos sencillos','Único',1,'Trabajo en cadena y distribución de roles','Organización de procesos productivos en cadena donde cada estudiante asume una tarea según sus destrezas. Se favorece la complementariedad.',1,4,'Aprestamiento a la Formación Técnica'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_contenidos WHERE nivel='Especial' AND area='Destrezas prácticas y procesos productivos sencillos' AND grado='Único' AND eje_articulador='Aprestamiento a la Formación Técnica' AND titulo='Trabajo en cadena y distribución de roles');
INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador)
SELECT 'Especial','Destrezas prácticas y procesos productivos sencillos','Único',1,'Registro de la producción realizada','Registro accesible de lo producido en cada jornada, con apoyos gráficos. Sirve para valorar el avance y planificar.',2,4,'Aprestamiento a la Formación Técnica'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_contenidos WHERE nivel='Especial' AND area='Destrezas prácticas y procesos productivos sencillos' AND grado='Único' AND eje_articulador='Aprestamiento a la Formación Técnica' AND titulo='Registro de la producción realizada');
INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador)
SELECT 'Especial','Hábitos laborales y calidad del producto','Único',1,'Autonomía y responsabilidad en la tarea asignada','Asunción progresiva de la tarea sin supervisión constante, con listas de verificación accesibles. Se refuerza el logro autónomo.',1,4,'Aprestamiento a la Formación Técnica'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_contenidos WHERE nivel='Especial' AND area='Hábitos laborales y calidad del producto' AND grado='Único' AND eje_articulador='Aprestamiento a la Formación Técnica' AND titulo='Autonomía y responsabilidad en la tarea asignada');
INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador)
SELECT 'Especial','Hábitos laborales y calidad del producto','Único',1,'Control de calidad del producto elaborado','Revisión del producto según criterios sencillos y visuales de calidad acordados con el grupo. Se corrige lo observado.',2,4,'Aprestamiento a la Formación Técnica'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_contenidos WHERE nivel='Especial' AND area='Hábitos laborales y calidad del producto' AND grado='Único' AND eje_articulador='Aprestamiento a la Formación Técnica' AND titulo='Control de calidad del producto elaborado');
INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador)
SELECT 'Especial','Hábitos laborales y calidad del producto','Único',1,'Corrección de errores y mejora continua','Identificación de los errores más frecuentes y práctica de su corrección sin frustración. Se valora el esfuerzo de mejorar.',3,4,'Aprestamiento a la Formación Técnica'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_contenidos WHERE nivel='Especial' AND area='Hábitos laborales y calidad del producto' AND grado='Único' AND eje_articulador='Aprestamiento a la Formación Técnica' AND titulo='Corrección de errores y mejora continua');
INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador)
SELECT 'Especial','Hábitos laborales y calidad del producto','Único',1,'Presentación y embalaje del producto','Preparación del producto para su entrega o exhibición, cuidando limpieza, presentación y embalaje. Se vincula con la comercialización.',4,4,'Aprestamiento a la Formación Técnica'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_contenidos WHERE nivel='Especial' AND area='Hábitos laborales y calidad del producto' AND grado='Único' AND eje_articulador='Aprestamiento a la Formación Técnica' AND titulo='Presentación y embalaje del producto');
INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador)
SELECT 'Especial','Hábitos laborales y calidad del producto','Único',1,'Cumplimiento de pedidos y compromisos','Ejecución de pequeños encargos reales con plazos definidos, fortaleciendo el compromiso laboral. Se acompaña el cumplimiento.',1,4,'Aprestamiento a la Formación Técnica'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_contenidos WHERE nivel='Especial' AND area='Hábitos laborales y calidad del producto' AND grado='Único' AND eje_articulador='Aprestamiento a la Formación Técnica' AND titulo='Cumplimiento de pedidos y compromisos');
INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador)
SELECT 'Especial','Hábitos laborales y calidad del producto','Único',1,'Autoevaluación del desempeño laboral','Valoración del propio desempeño con instrumentos accesibles y acompañamiento del maestro. Se identifican fortalezas y aspectos a mejorar.',2,4,'Aprestamiento a la Formación Técnica'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_contenidos WHERE nivel='Especial' AND area='Hábitos laborales y calidad del producto' AND grado='Único' AND eje_articulador='Aprestamiento a la Formación Técnica' AND titulo='Autoevaluación del desempeño laboral');
INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador)
SELECT 'Especial','Fundamentos de la especialidad y normas de seguridad','Único',1,'Historia, importancia y campo laboral de la especialidad','Reconocimiento del origen, la importancia y las salidas laborales de la especialidad en el contexto. Se motiva el sentido productivo de la formación.',1,4,'Especialidad Técnica Tecnológica Productiva'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_contenidos WHERE nivel='Especial' AND area='Fundamentos de la especialidad y normas de seguridad' AND grado='Único' AND eje_articulador='Especialidad Técnica Tecnológica Productiva' AND titulo='Historia, importancia y campo laboral de la especialidad');
INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador)
SELECT 'Especial','Fundamentos de la especialidad y normas de seguridad','Único',1,'Normas de seguridad e higiene específicas','Aplicación de las normas de seguridad e higiene propias de la especialidad acreditada. Se verifican en cada práctica.',2,4,'Especialidad Técnica Tecnológica Productiva'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_contenidos WHERE nivel='Especial' AND area='Fundamentos de la especialidad y normas de seguridad' AND grado='Único' AND eje_articulador='Especialidad Técnica Tecnológica Productiva' AND titulo='Normas de seguridad e higiene específicas');
INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador)
SELECT 'Especial','Fundamentos de la especialidad y normas de seguridad','Único',1,'Equipos, herramientas y maquinaria de la especialidad','Reconocimiento y manejo inicial de los equipos y la maquinaria, con las adaptaciones y los apoyos necesarios. Se prioriza la seguridad.',3,4,'Especialidad Técnica Tecnológica Productiva'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_contenidos WHERE nivel='Especial' AND area='Fundamentos de la especialidad y normas de seguridad' AND grado='Único' AND eje_articulador='Especialidad Técnica Tecnológica Productiva' AND titulo='Equipos, herramientas y maquinaria de la especialidad');
INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador)
SELECT 'Especial','Fundamentos de la especialidad y normas de seguridad','Único',1,'Materias primas e insumos: calidad y conservación','Selección, manejo y conservación de las materias primas e insumos de la especialidad. Se aprende a reconocer la calidad.',4,4,'Especialidad Técnica Tecnológica Productiva'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_contenidos WHERE nivel='Especial' AND area='Fundamentos de la especialidad y normas de seguridad' AND grado='Único' AND eje_articulador='Especialidad Técnica Tecnológica Productiva' AND titulo='Materias primas e insumos: calidad y conservación');
INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador)
SELECT 'Especial','Fundamentos de la especialidad y normas de seguridad','Único',1,'Vocabulario técnico de la especialidad','Incorporación del vocabulario técnico con apoyos visuales, señas o pictogramas según el estudiante. Se usa de forma permanente en el taller.',1,4,'Especialidad Técnica Tecnológica Productiva'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_contenidos WHERE nivel='Especial' AND area='Fundamentos de la especialidad y normas de seguridad' AND grado='Único' AND eje_articulador='Especialidad Técnica Tecnológica Productiva' AND titulo='Vocabulario técnico de la especialidad');
INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador)
SELECT 'Especial','Fundamentos de la especialidad y normas de seguridad','Único',1,'Organización del proceso productivo','Comprensión general del proceso de la especialidad, desde la materia prima hasta el producto terminado. Se representa con secuencias visuales.',2,4,'Especialidad Técnica Tecnológica Productiva'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_contenidos WHERE nivel='Especial' AND area='Fundamentos de la especialidad y normas de seguridad' AND grado='Único' AND eje_articulador='Especialidad Técnica Tecnológica Productiva' AND titulo='Organización del proceso productivo');
INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador)
SELECT 'Especial','Técnicas y procesos básicos de la especialidad','Único',1,'Técnicas básicas de la especialidad','Práctica sistemática de las técnicas fundamentales de la especialidad con demostración, guía y repetición. Se adaptan los procedimientos a cada estudiante.',1,4,'Especialidad Técnica Tecnológica Productiva'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_contenidos WHERE nivel='Especial' AND area='Técnicas y procesos básicos de la especialidad' AND grado='Único' AND eje_articulador='Especialidad Técnica Tecnológica Productiva' AND titulo='Técnicas básicas de la especialidad');
INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador)
SELECT 'Especial','Técnicas y procesos básicos de la especialidad','Único',1,'Preparación de materiales y del puesto de trabajo','Alistamiento previo del puesto de trabajo, las herramientas y los materiales antes de iniciar la producción. Se convierte en rutina.',2,4,'Especialidad Técnica Tecnológica Productiva'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_contenidos WHERE nivel='Especial' AND area='Técnicas y procesos básicos de la especialidad' AND grado='Único' AND eje_articulador='Especialidad Técnica Tecnológica Productiva' AND titulo='Preparación de materiales y del puesto de trabajo');
INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador)
SELECT 'Especial','Técnicas y procesos básicos de la especialidad','Único',1,'Ejecución de procesos con secuencia técnica','Ejecución completa de procesos técnicos siguiendo la secuencia correcta con apoyos visuales. Se avanza hacia la autonomía.',3,4,'Especialidad Técnica Tecnológica Productiva'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_contenidos WHERE nivel='Especial' AND area='Técnicas y procesos básicos de la especialidad' AND grado='Único' AND eje_articulador='Especialidad Técnica Tecnológica Productiva' AND titulo='Ejecución de procesos con secuencia técnica');
INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador)
SELECT 'Especial','Técnicas y procesos básicos de la especialidad','Único',1,'Medidas, proporciones y cálculo en la producción','Aplicación de medidas, proporciones y cálculos propios de la especialidad con instrumentos adaptados. Se vincula con la matemática aplicada.',4,4,'Especialidad Técnica Tecnológica Productiva'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_contenidos WHERE nivel='Especial' AND area='Técnicas y procesos básicos de la especialidad' AND grado='Único' AND eje_articulador='Especialidad Técnica Tecnológica Productiva' AND titulo='Medidas, proporciones y cálculo en la producción');
INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador)
SELECT 'Especial','Técnicas y procesos básicos de la especialidad','Único',1,'Acabados y control del producto','Trabajo de los acabados y verificación del cumplimiento de las especificaciones técnicas. Se compara con muestras de referencia.',1,4,'Especialidad Técnica Tecnológica Productiva'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_contenidos WHERE nivel='Especial' AND area='Técnicas y procesos básicos de la especialidad' AND grado='Único' AND eje_articulador='Especialidad Técnica Tecnológica Productiva' AND titulo='Acabados y control del producto');
INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador)
SELECT 'Especial','Técnicas y procesos básicos de la especialidad','Único',1,'Higiene y mantenimiento durante el proceso','Prácticas de limpieza y mantenimiento durante y al finalizar el proceso productivo. Es parte de la calidad del trabajo.',2,4,'Especialidad Técnica Tecnológica Productiva'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_contenidos WHERE nivel='Especial' AND area='Técnicas y procesos básicos de la especialidad' AND grado='Único' AND eje_articulador='Especialidad Técnica Tecnológica Productiva' AND titulo='Higiene y mantenimiento durante el proceso');
INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador)
SELECT 'Especial','Producción y control de calidad','Único',1,'Planificación de la producción','Organización de la producción de una serie: cantidad, materiales, tiempos y responsables. Se elabora con apoyos visuales accesibles.',1,4,'Especialidad Técnica Tecnológica Productiva'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_contenidos WHERE nivel='Especial' AND area='Producción y control de calidad' AND grado='Único' AND eje_articulador='Especialidad Técnica Tecnológica Productiva' AND titulo='Planificación de la producción');
INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador)
SELECT 'Especial','Producción y control de calidad','Único',1,'Producción en serie y organización del trabajo','Ejecución de series de productos con distribución de tareas según las destrezas de cada estudiante. Se fortalece el trabajo cooperativo.',2,4,'Especialidad Técnica Tecnológica Productiva'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_contenidos WHERE nivel='Especial' AND area='Producción y control de calidad' AND grado='Único' AND eje_articulador='Especialidad Técnica Tecnológica Productiva' AND titulo='Producción en serie y organización del trabajo');
INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador)
SELECT 'Especial','Producción y control de calidad','Único',1,'Criterios e instrumentos de control de calidad','Aplicación de criterios sencillos de calidad mediante fichas e instrumentos visuales de verificación. Se registra cada revisión.',3,4,'Especialidad Técnica Tecnológica Productiva'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_contenidos WHERE nivel='Especial' AND area='Producción y control de calidad' AND grado='Único' AND eje_articulador='Especialidad Técnica Tecnológica Productiva' AND titulo='Criterios e instrumentos de control de calidad');
INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador)
SELECT 'Especial','Producción y control de calidad','Único',1,'Optimización de materiales y tiempos','Estrategias para aprovechar mejor los materiales y organizar los tiempos de trabajo. Se calcula el desperdicio y se busca reducirlo.',4,4,'Especialidad Técnica Tecnológica Productiva'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_contenidos WHERE nivel='Especial' AND area='Producción y control de calidad' AND grado='Único' AND eje_articulador='Especialidad Técnica Tecnológica Productiva' AND titulo='Optimización de materiales y tiempos');
INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador)
SELECT 'Especial','Producción y control de calidad','Único',1,'Registro de producción y almacenamiento','Registro de la producción realizada y almacenamiento adecuado de los productos terminados. Se cuidan las condiciones de conservación.',1,4,'Especialidad Técnica Tecnológica Productiva'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_contenidos WHERE nivel='Especial' AND area='Producción y control de calidad' AND grado='Único' AND eje_articulador='Especialidad Técnica Tecnológica Productiva' AND titulo='Registro de producción y almacenamiento');
INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador)
SELECT 'Especial','Producción y control de calidad','Único',1,'Trabajo por encargos y pedidos reales','Atención de pedidos reales de la comunidad o del Centro, cumpliendo cantidad, calidad y plazo. Vincula la formación con el entorno productivo.',2,4,'Especialidad Técnica Tecnológica Productiva'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_contenidos WHERE nivel='Especial' AND area='Producción y control de calidad' AND grado='Único' AND eje_articulador='Especialidad Técnica Tecnológica Productiva' AND titulo='Trabajo por encargos y pedidos reales');
INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador)
SELECT 'Especial','Emprendimiento, costos y comercialización','Único',1,'Nociones básicas de emprendimiento','Comprensión de qué es emprender y de las capacidades necesarias, con ejemplos cercanos y accesibles. Se motiva la iniciativa personal.',1,4,'Especialidad Técnica Tecnológica Productiva'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_contenidos WHERE nivel='Especial' AND area='Emprendimiento, costos y comercialización' AND grado='Único' AND eje_articulador='Especialidad Técnica Tecnológica Productiva' AND titulo='Nociones básicas de emprendimiento');
INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador)
SELECT 'Especial','Emprendimiento, costos y comercialización','Único',1,'Cálculo de costos y precio del producto','Cálculo del costo de materiales y del precio de venta con apoyos visuales y calculadora adaptada. Se practica con productos reales.',2,4,'Especialidad Técnica Tecnológica Productiva'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_contenidos WHERE nivel='Especial' AND area='Emprendimiento, costos y comercialización' AND grado='Único' AND eje_articulador='Especialidad Técnica Tecnológica Productiva' AND titulo='Cálculo de costos y precio del producto');
INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador)
SELECT 'Especial','Emprendimiento, costos y comercialización','Único',1,'Manejo básico de dinero y registro de ventas','Reconocimiento y manejo del dinero, entrega de cambio y registro sencillo de las ventas. Se practica en situaciones reales de venta.',3,4,'Especialidad Técnica Tecnológica Productiva'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_contenidos WHERE nivel='Especial' AND area='Emprendimiento, costos y comercialización' AND grado='Único' AND eje_articulador='Especialidad Técnica Tecnológica Productiva' AND titulo='Manejo básico de dinero y registro de ventas');
INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador)
SELECT 'Especial','Emprendimiento, costos y comercialización','Único',1,'Promoción y presentación del producto','Elaboración de etiquetas, afiches y presentación del producto para su promoción. Se aprovechan recursos digitales accesibles.',4,4,'Especialidad Técnica Tecnológica Productiva'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_contenidos WHERE nivel='Especial' AND area='Emprendimiento, costos y comercialización' AND grado='Único' AND eje_articulador='Especialidad Técnica Tecnológica Productiva' AND titulo='Promoción y presentación del producto');
INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador)
SELECT 'Especial','Emprendimiento, costos y comercialización','Único',1,'Atención al cliente y venta','Práctica de la atención al cliente con el sistema de comunicación de cada estudiante, en ferias y ventas del Centro. Se refuerza el buen trato.',1,4,'Especialidad Técnica Tecnológica Productiva'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_contenidos WHERE nivel='Especial' AND area='Emprendimiento, costos y comercialización' AND grado='Único' AND eje_articulador='Especialidad Técnica Tecnológica Productiva' AND titulo='Atención al cliente y venta');
INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador)
SELECT 'Especial','Emprendimiento, costos y comercialización','Único',1,'Ferias productivas e inclusión laboral','Participación en ferias productivas y acercamiento a las alternativas de inclusión laboral con apoyo. Se articula con instituciones del entorno.',2,4,'Especialidad Técnica Tecnológica Productiva'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_contenidos WHERE nivel='Especial' AND area='Emprendimiento, costos y comercialización' AND grado='Único' AND eje_articulador='Especialidad Técnica Tecnológica Productiva' AND titulo='Ferias productivas e inclusión laboral');

-- Recursos (materiales, herramientas e insumos) por módulo
INSERT INTO public.cat_recursos_didacticos (nivel, area, titulo, descripcion, tipo)
SELECT 'Especial','Autoconocimiento, intereses y habilidades personales','Fichas visuales de habilidades e intereses','Registro accesible del perfil personal de cada estudiante.','material'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_recursos_didacticos WHERE nivel='Especial' AND area='Autoconocimiento, intereses y habilidades personales' AND titulo='Fichas visuales de habilidades e intereses');
INSERT INTO public.cat_recursos_didacticos (nivel, area, titulo, descripcion, tipo)
SELECT 'Especial','Autoconocimiento, intereses y habilidades personales','Imágenes y videos de oficios','Material de apoyo para la exploración vocacional.','material'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_recursos_didacticos WHERE nivel='Especial' AND area='Autoconocimiento, intereses y habilidades personales' AND titulo='Imágenes y videos de oficios');
INSERT INTO public.cat_recursos_didacticos (nivel, area, titulo, descripcion, tipo)
SELECT 'Especial','Autoconocimiento, intereses y habilidades personales','Espejo y material de autorreconocimiento','Actividades de identidad y autoestima.','material'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_recursos_didacticos WHERE nivel='Especial' AND area='Autoconocimiento, intereses y habilidades personales' AND titulo='Espejo y material de autorreconocimiento');
INSERT INTO public.cat_recursos_didacticos (nivel, area, titulo, descripcion, tipo)
SELECT 'Especial','Autoconocimiento, intereses y habilidades personales','Pictogramas de emociones y preferencias','Expresión de gustos y estados de ánimo.','material'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_recursos_didacticos WHERE nivel='Especial' AND area='Autoconocimiento, intereses y habilidades personales' AND titulo='Pictogramas de emociones y preferencias');
INSERT INTO public.cat_recursos_didacticos (nivel, area, titulo, descripcion, tipo)
SELECT 'Especial','Exploración de oficios y áreas ocupacionales','Muestrario de herramientas por oficio','Exploración táctil de los instrumentos de cada especialidad.','material'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_recursos_didacticos WHERE nivel='Especial' AND area='Exploración de oficios y áreas ocupacionales' AND titulo='Muestrario de herramientas por oficio');
INSERT INTO public.cat_recursos_didacticos (nivel, area, titulo, descripcion, tipo)
SELECT 'Especial','Exploración de oficios y áreas ocupacionales','Fichas ilustradas de oficios de la comunidad','Reconocimiento de las ocupaciones del entorno.','material'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_recursos_didacticos WHERE nivel='Especial' AND area='Exploración de oficios y áreas ocupacionales' AND titulo='Fichas ilustradas de oficios de la comunidad');
INSERT INTO public.cat_recursos_didacticos (nivel, area, titulo, descripcion, tipo)
SELECT 'Especial','Exploración de oficios y áreas ocupacionales','Materiales de práctica de cada especialidad','Insumos para las prácticas exploratorias breves.','material'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_recursos_didacticos WHERE nivel='Especial' AND area='Exploración de oficios y áreas ocupacionales' AND titulo='Materiales de práctica de cada especialidad');
INSERT INTO public.cat_recursos_didacticos (nivel, area, titulo, descripcion, tipo)
SELECT 'Especial','Exploración de oficios y áreas ocupacionales','Registro visual de preferencias','Sistematización accesible de la respuesta del estudiante.','material'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_recursos_didacticos WHERE nivel='Especial' AND area='Exploración de oficios y áreas ocupacionales' AND titulo='Registro visual de preferencias');
INSERT INTO public.cat_recursos_didacticos (nivel, area, titulo, descripcion, tipo)
SELECT 'Especial','Habilidades sociales y hábitos de trabajo','Tablero de asistencia y puntualidad','Registro visual de los hábitos laborales.','material'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_recursos_didacticos WHERE nivel='Especial' AND area='Habilidades sociales y hábitos de trabajo' AND titulo='Tablero de asistencia y puntualidad');
INSERT INTO public.cat_recursos_didacticos (nivel, area, titulo, descripcion, tipo)
SELECT 'Especial','Habilidades sociales y hábitos de trabajo','Historias sociales del ámbito laboral','Aprendizaje de conductas y trato en el trabajo.','material'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_recursos_didacticos WHERE nivel='Especial' AND area='Habilidades sociales y hábitos de trabajo' AND titulo='Historias sociales del ámbito laboral');
INSERT INTO public.cat_recursos_didacticos (nivel, area, titulo, descripcion, tipo)
SELECT 'Especial','Habilidades sociales y hábitos de trabajo','Normas del taller en pictogramas','Convivencia y cumplimiento de acuerdos.','material'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_recursos_didacticos WHERE nivel='Especial' AND area='Habilidades sociales y hábitos de trabajo' AND titulo='Normas del taller en pictogramas');
INSERT INTO public.cat_recursos_didacticos (nivel, area, titulo, descripcion, tipo)
SELECT 'Especial','Habilidades sociales y hábitos de trabajo','Juegos cooperativos y material de trabajo en equipo','Práctica de la cooperación y los roles.','material'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_recursos_didacticos WHERE nivel='Especial' AND area='Habilidades sociales y hábitos de trabajo' AND titulo='Juegos cooperativos y material de trabajo en equipo');
INSERT INTO public.cat_recursos_didacticos (nivel, area, titulo, descripcion, tipo)
SELECT 'Especial','Aptitudes técnicas y elección vocacional','Material de práctica graduada por especialidad','Valoración de destrezas manuales y precisión.','material'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_recursos_didacticos WHERE nivel='Especial' AND area='Aptitudes técnicas y elección vocacional' AND titulo='Material de práctica graduada por especialidad');
INSERT INTO public.cat_recursos_didacticos (nivel, area, titulo, descripcion, tipo)
SELECT 'Especial','Aptitudes técnicas y elección vocacional','Secuencias visuales de tareas técnicas','Apoyo para el seguimiento de instrucciones.','material'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_recursos_didacticos WHERE nivel='Especial' AND area='Aptitudes técnicas y elección vocacional' AND titulo='Secuencias visuales de tareas técnicas');
INSERT INTO public.cat_recursos_didacticos (nivel, area, titulo, descripcion, tipo)
SELECT 'Especial','Aptitudes técnicas y elección vocacional','Instrumentos de registro de desempeño','Sistematización del proceso de valoración.','material'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_recursos_didacticos WHERE nivel='Especial' AND area='Aptitudes técnicas y elección vocacional' AND titulo='Instrumentos de registro de desempeño');
INSERT INTO public.cat_recursos_didacticos (nivel, area, titulo, descripcion, tipo)
SELECT 'Especial','Aptitudes técnicas y elección vocacional','Formato de informe de orientación vocacional','Documento final del proceso de orientación.','material'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_recursos_didacticos WHERE nivel='Especial' AND area='Aptitudes técnicas y elección vocacional' AND titulo='Formato de informe de orientación vocacional');
INSERT INTO public.cat_recursos_didacticos (nivel, area, titulo, descripcion, tipo)
SELECT 'Especial','Seguridad, higiene y organización del espacio de trabajo','Implementos de protección personal','Mandil, guantes, gorro y barbijo según la especialidad.','material'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_recursos_didacticos WHERE nivel='Especial' AND area='Seguridad, higiene y organización del espacio de trabajo' AND titulo='Implementos de protección personal');
INSERT INTO public.cat_recursos_didacticos (nivel, area, titulo, descripcion, tipo)
SELECT 'Especial','Seguridad, higiene y organización del espacio de trabajo','Señalización de seguridad del taller','Identificación visual de riesgos y rutas seguras.','material'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_recursos_didacticos WHERE nivel='Especial' AND area='Seguridad, higiene y organización del espacio de trabajo' AND titulo='Señalización de seguridad del taller');
INSERT INTO public.cat_recursos_didacticos (nivel, area, titulo, descripcion, tipo)
SELECT 'Especial','Seguridad, higiene y organización del espacio de trabajo','Botiquín de primeros auxilios','Atención inmediata ante incidentes en el taller.','material'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_recursos_didacticos WHERE nivel='Especial' AND area='Seguridad, higiene y organización del espacio de trabajo' AND titulo='Botiquín de primeros auxilios');
INSERT INTO public.cat_recursos_didacticos (nivel, area, titulo, descripcion, tipo)
SELECT 'Especial','Seguridad, higiene y organización del espacio de trabajo','Material de limpieza y orden','Rutinas de higiene del espacio productivo.','material'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_recursos_didacticos WHERE nivel='Especial' AND area='Seguridad, higiene y organización del espacio de trabajo' AND titulo='Material de limpieza y orden');
INSERT INTO public.cat_recursos_didacticos (nivel, area, titulo, descripcion, tipo)
SELECT 'Especial','Manejo de herramientas y materiales básicos','Herramientas manuales de la especialidad','Práctica del uso correcto y seguro.','material'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_recursos_didacticos WHERE nivel='Especial' AND area='Manejo de herramientas y materiales básicos' AND titulo='Herramientas manuales de la especialidad');
INSERT INTO public.cat_recursos_didacticos (nivel, area, titulo, descripcion, tipo)
SELECT 'Especial','Manejo de herramientas y materiales básicos','Adaptadores y plantillas de apoyo','Facilitan el agarre y la precisión según la condición del estudiante.','material'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_recursos_didacticos WHERE nivel='Especial' AND area='Manejo de herramientas y materiales básicos' AND titulo='Adaptadores y plantillas de apoyo');
INSERT INTO public.cat_recursos_didacticos (nivel, area, titulo, descripcion, tipo)
SELECT 'Especial','Manejo de herramientas y materiales básicos','Instrumentos de medición adaptados','Medir, pesar y contar en las tareas productivas.','material'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_recursos_didacticos WHERE nivel='Especial' AND area='Manejo de herramientas y materiales básicos' AND titulo='Instrumentos de medición adaptados');
INSERT INTO public.cat_recursos_didacticos (nivel, area, titulo, descripcion, tipo)
SELECT 'Especial','Manejo de herramientas y materiales básicos','Fichas visuales de herramientas','Asociación entre herramienta, nombre y función.','material'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_recursos_didacticos WHERE nivel='Especial' AND area='Manejo de herramientas y materiales básicos' AND titulo='Fichas visuales de herramientas');
INSERT INTO public.cat_recursos_didacticos (nivel, area, titulo, descripcion, tipo)
SELECT 'Especial','Destrezas prácticas y procesos productivos sencillos','Secuencias visuales de procesos','Guía paso a paso de la producción.','material'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_recursos_didacticos WHERE nivel='Especial' AND area='Destrezas prácticas y procesos productivos sencillos' AND titulo='Secuencias visuales de procesos');
INSERT INTO public.cat_recursos_didacticos (nivel, area, titulo, descripcion, tipo)
SELECT 'Especial','Destrezas prácticas y procesos productivos sencillos','Materiales e insumos de práctica','Elaboración de piezas y productos sencillos.','material'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_recursos_didacticos WHERE nivel='Especial' AND area='Destrezas prácticas y procesos productivos sencillos' AND titulo='Materiales e insumos de práctica');
INSERT INTO public.cat_recursos_didacticos (nivel, area, titulo, descripcion, tipo)
SELECT 'Especial','Destrezas prácticas y procesos productivos sencillos','Modelos y muestras de referencia','Comparación para el acabado y la calidad.','material'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_recursos_didacticos WHERE nivel='Especial' AND area='Destrezas prácticas y procesos productivos sencillos' AND titulo='Modelos y muestras de referencia');
INSERT INTO public.cat_recursos_didacticos (nivel, area, titulo, descripcion, tipo)
SELECT 'Especial','Destrezas prácticas y procesos productivos sencillos','Planilla de registro de producción','Registro accesible de lo elaborado en la jornada.','material'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_recursos_didacticos WHERE nivel='Especial' AND area='Destrezas prácticas y procesos productivos sencillos' AND titulo='Planilla de registro de producción');
INSERT INTO public.cat_recursos_didacticos (nivel, area, titulo, descripcion, tipo)
SELECT 'Especial','Hábitos laborales y calidad del producto','Listas de verificación accesibles','Autonomía y control del propio trabajo.','material'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_recursos_didacticos WHERE nivel='Especial' AND area='Hábitos laborales y calidad del producto' AND titulo='Listas de verificación accesibles');
INSERT INTO public.cat_recursos_didacticos (nivel, area, titulo, descripcion, tipo)
SELECT 'Especial','Hábitos laborales y calidad del producto','Fichas visuales de control de calidad','Revisión del producto según criterios acordados.','material'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_recursos_didacticos WHERE nivel='Especial' AND area='Hábitos laborales y calidad del producto' AND titulo='Fichas visuales de control de calidad');
INSERT INTO public.cat_recursos_didacticos (nivel, area, titulo, descripcion, tipo)
SELECT 'Especial','Hábitos laborales y calidad del producto','Material de embalaje y presentación','Preparación del producto para su entrega.','material'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_recursos_didacticos WHERE nivel='Especial' AND area='Hábitos laborales y calidad del producto' AND titulo='Material de embalaje y presentación');
INSERT INTO public.cat_recursos_didacticos (nivel, area, titulo, descripcion, tipo)
SELECT 'Especial','Hábitos laborales y calidad del producto','Instrumento de autoevaluación','Valoración del desempeño laboral propio.','material'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_recursos_didacticos WHERE nivel='Especial' AND area='Hábitos laborales y calidad del producto' AND titulo='Instrumento de autoevaluación');
INSERT INTO public.cat_recursos_didacticos (nivel, area, titulo, descripcion, tipo)
SELECT 'Especial','Fundamentos de la especialidad y normas de seguridad','Equipos y maquinaria de la especialidad','Reconocimiento y manejo inicial con apoyos.','material'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_recursos_didacticos WHERE nivel='Especial' AND area='Fundamentos de la especialidad y normas de seguridad' AND titulo='Equipos y maquinaria de la especialidad');
INSERT INTO public.cat_recursos_didacticos (nivel, area, titulo, descripcion, tipo)
SELECT 'Especial','Fundamentos de la especialidad y normas de seguridad','Manual visual de la especialidad','Vocabulario técnico y procesos con apoyo gráfico.','material'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_recursos_didacticos WHERE nivel='Especial' AND area='Fundamentos de la especialidad y normas de seguridad' AND titulo='Manual visual de la especialidad');
INSERT INTO public.cat_recursos_didacticos (nivel, area, titulo, descripcion, tipo)
SELECT 'Especial','Fundamentos de la especialidad y normas de seguridad','Implementos de seguridad específicos','Protección según los riesgos de la especialidad.','material'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_recursos_didacticos WHERE nivel='Especial' AND area='Fundamentos de la especialidad y normas de seguridad' AND titulo='Implementos de seguridad específicos');
INSERT INTO public.cat_recursos_didacticos (nivel, area, titulo, descripcion, tipo)
SELECT 'Especial','Fundamentos de la especialidad y normas de seguridad','Muestrario de materias primas','Reconocimiento de la calidad de los insumos.','material'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_recursos_didacticos WHERE nivel='Especial' AND area='Fundamentos de la especialidad y normas de seguridad' AND titulo='Muestrario de materias primas');
INSERT INTO public.cat_recursos_didacticos (nivel, area, titulo, descripcion, tipo)
SELECT 'Especial','Técnicas y procesos básicos de la especialidad','Herramientas e insumos de la especialidad','Práctica de las técnicas fundamentales.','material'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_recursos_didacticos WHERE nivel='Especial' AND area='Técnicas y procesos básicos de la especialidad' AND titulo='Herramientas e insumos de la especialidad');
INSERT INTO public.cat_recursos_didacticos (nivel, area, titulo, descripcion, tipo)
SELECT 'Especial','Técnicas y procesos básicos de la especialidad','Secuencias técnicas ilustradas','Ejecución del proceso en el orden correcto.','material'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_recursos_didacticos WHERE nivel='Especial' AND area='Técnicas y procesos básicos de la especialidad' AND titulo='Secuencias técnicas ilustradas');
INSERT INTO public.cat_recursos_didacticos (nivel, area, titulo, descripcion, tipo)
SELECT 'Especial','Técnicas y procesos básicos de la especialidad','Instrumentos de medición y proporción','Cálculo aplicado a la producción.','material'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_recursos_didacticos WHERE nivel='Especial' AND area='Técnicas y procesos básicos de la especialidad' AND titulo='Instrumentos de medición y proporción');
INSERT INTO public.cat_recursos_didacticos (nivel, area, titulo, descripcion, tipo)
SELECT 'Especial','Técnicas y procesos básicos de la especialidad','Muestras de productos terminados','Referencia de acabado y calidad esperada.','material'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_recursos_didacticos WHERE nivel='Especial' AND area='Técnicas y procesos básicos de la especialidad' AND titulo='Muestras de productos terminados');
INSERT INTO public.cat_recursos_didacticos (nivel, area, titulo, descripcion, tipo)
SELECT 'Especial','Producción y control de calidad','Planilla de planificación de la producción','Organización de cantidades, tiempos y responsables.','material'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_recursos_didacticos WHERE nivel='Especial' AND area='Producción y control de calidad' AND titulo='Planilla de planificación de la producción');
INSERT INTO public.cat_recursos_didacticos (nivel, area, titulo, descripcion, tipo)
SELECT 'Especial','Producción y control de calidad','Fichas de control de calidad','Verificación del producto con criterios visuales.','material'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_recursos_didacticos WHERE nivel='Especial' AND area='Producción y control de calidad' AND titulo='Fichas de control de calidad');
INSERT INTO public.cat_recursos_didacticos (nivel, area, titulo, descripcion, tipo)
SELECT 'Especial','Producción y control de calidad','Material de almacenamiento y conservación','Cuidado de los productos terminados.','material'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_recursos_didacticos WHERE nivel='Especial' AND area='Producción y control de calidad' AND titulo='Material de almacenamiento y conservación');
INSERT INTO public.cat_recursos_didacticos (nivel, area, titulo, descripcion, tipo)
SELECT 'Especial','Producción y control de calidad','Insumos para producción en serie','Elaboración de series y atención de pedidos.','material'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_recursos_didacticos WHERE nivel='Especial' AND area='Producción y control de calidad' AND titulo='Insumos para producción en serie');
INSERT INTO public.cat_recursos_didacticos (nivel, area, titulo, descripcion, tipo)
SELECT 'Especial','Emprendimiento, costos y comercialización','Calculadora adaptada y planilla de costos','Cálculo del costo y del precio de venta.','material'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_recursos_didacticos WHERE nivel='Especial' AND area='Emprendimiento, costos y comercialización' AND titulo='Calculadora adaptada y planilla de costos');
INSERT INTO public.cat_recursos_didacticos (nivel, area, titulo, descripcion, tipo)
SELECT 'Especial','Emprendimiento, costos y comercialización','Dinero didáctico y caja de ventas','Práctica del manejo de dinero y del cambio.','material'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_recursos_didacticos WHERE nivel='Especial' AND area='Emprendimiento, costos y comercialización' AND titulo='Dinero didáctico y caja de ventas');
INSERT INTO public.cat_recursos_didacticos (nivel, area, titulo, descripcion, tipo)
SELECT 'Especial','Emprendimiento, costos y comercialización','Material de promoción: etiquetas y afiches','Presentación y promoción del producto.','material'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_recursos_didacticos WHERE nivel='Especial' AND area='Emprendimiento, costos y comercialización' AND titulo='Material de promoción: etiquetas y afiches');
INSERT INTO public.cat_recursos_didacticos (nivel, area, titulo, descripcion, tipo)
SELECT 'Especial','Emprendimiento, costos y comercialización','Stand y material de feria productiva','Participación en ferias y ventas del Centro.','material'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_recursos_didacticos WHERE nivel='Especial' AND area='Emprendimiento, costos y comercialización' AND titulo='Stand y material de feria productiva');

-- Criterios de evaluación (Ser/Saber/Hacer) por módulo
INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto)
SELECT 'Especial','Autoconocimiento, intereses y habilidades personales','SER','Valora sus propias habilidades y capacidades con seguridad y confianza.'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE nivel='Especial' AND area='Autoconocimiento, intereses y habilidades personales' AND dimension='SER' AND texto='Valora sus propias habilidades y capacidades con seguridad y confianza.');
INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto)
SELECT 'Especial','Autoconocimiento, intereses y habilidades personales','SER','Respeta los intereses y las decisiones de sus compañeros.'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE nivel='Especial' AND area='Autoconocimiento, intereses y habilidades personales' AND dimension='SER' AND texto='Respeta los intereses y las decisiones de sus compañeros.');
INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto)
SELECT 'Especial','Autoconocimiento, intereses y habilidades personales','SABER','Reconoce sus habilidades, intereses y necesidades de apoyo.'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE nivel='Especial' AND area='Autoconocimiento, intereses y habilidades personales' AND dimension='SABER' AND texto='Reconoce sus habilidades, intereses y necesidades de apoyo.');
INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto)
SELECT 'Especial','Autoconocimiento, intereses y habilidades personales','SABER','Comprende la relación entre sus intereses y las opciones vocacionales.'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE nivel='Especial' AND area='Autoconocimiento, intereses y habilidades personales' AND dimension='SABER' AND texto='Comprende la relación entre sus intereses y las opciones vocacionales.');
INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto)
SELECT 'Especial','Autoconocimiento, intereses y habilidades personales','HACER','Elabora su perfil personal de habilidades con los apoyos necesarios.'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE nivel='Especial' AND area='Autoconocimiento, intereses y habilidades personales' AND dimension='HACER' AND texto='Elabora su perfil personal de habilidades con los apoyos necesarios.');
INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto)
SELECT 'Especial','Autoconocimiento, intereses y habilidades personales','HACER','Toma decisiones sencillas entre alternativas en situaciones cotidianas.'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE nivel='Especial' AND area='Autoconocimiento, intereses y habilidades personales' AND dimension='HACER' AND texto='Toma decisiones sencillas entre alternativas en situaciones cotidianas.');
INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto)
SELECT 'Especial','Exploración de oficios y áreas ocupacionales','SER','Demuestra interés y respeto por los distintos oficios y por quienes los ejercen.'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE nivel='Especial' AND area='Exploración de oficios y áreas ocupacionales' AND dimension='SER' AND texto='Demuestra interés y respeto por los distintos oficios y por quienes los ejercen.');
INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto)
SELECT 'Especial','Exploración de oficios y áreas ocupacionales','SER','Participa con entusiasmo en las prácticas exploratorias.'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE nivel='Especial' AND area='Exploración de oficios y áreas ocupacionales' AND dimension='SER' AND texto='Participa con entusiasmo en las prácticas exploratorias.');
INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto)
SELECT 'Especial','Exploración de oficios y áreas ocupacionales','SABER','Reconoce los oficios de su comunidad y las herramientas de cada uno.'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE nivel='Especial' AND area='Exploración de oficios y áreas ocupacionales' AND dimension='SABER' AND texto='Reconoce los oficios de su comunidad y las herramientas de cada uno.');
INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto)
SELECT 'Especial','Exploración de oficios y áreas ocupacionales','SABER','Identifica los materiales e insumos propios de cada especialidad.'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE nivel='Especial' AND area='Exploración de oficios y áreas ocupacionales' AND dimension='SABER' AND texto='Identifica los materiales e insumos propios de cada especialidad.');
INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto)
SELECT 'Especial','Exploración de oficios y áreas ocupacionales','HACER','Realiza prácticas exploratorias en las especialidades del Centro.'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE nivel='Especial' AND area='Exploración de oficios y áreas ocupacionales' AND dimension='HACER' AND texto='Realiza prácticas exploratorias en las especialidades del Centro.');
INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto)
SELECT 'Especial','Exploración de oficios y áreas ocupacionales','HACER','Expresa sus preferencias ocupacionales mediante su sistema de comunicación.'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE nivel='Especial' AND area='Exploración de oficios y áreas ocupacionales' AND dimension='HACER' AND texto='Expresa sus preferencias ocupacionales mediante su sistema de comunicación.');
INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto)
SELECT 'Especial','Habilidades sociales y hábitos de trabajo','SER','Asume con responsabilidad la puntualidad y la asistencia al taller.'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE nivel='Especial' AND area='Habilidades sociales y hábitos de trabajo' AND dimension='SER' AND texto='Asume con responsabilidad la puntualidad y la asistencia al taller.');
INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto)
SELECT 'Especial','Habilidades sociales y hábitos de trabajo','SER','Practica el respeto y la cooperación en el trabajo con sus pares.'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE nivel='Especial' AND area='Habilidades sociales y hábitos de trabajo' AND dimension='SER' AND texto='Practica el respeto y la cooperación en el trabajo con sus pares.');
INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto)
SELECT 'Especial','Habilidades sociales y hábitos de trabajo','SABER','Comprende las normas de convivencia y de trabajo del taller.'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE nivel='Especial' AND area='Habilidades sociales y hábitos de trabajo' AND dimension='SABER' AND texto='Comprende las normas de convivencia y de trabajo del taller.');
INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto)
SELECT 'Especial','Habilidades sociales y hábitos de trabajo','SABER','Identifica las formas adecuadas de comunicación en el ámbito laboral.'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE nivel='Especial' AND area='Habilidades sociales y hábitos de trabajo' AND dimension='SABER' AND texto='Identifica las formas adecuadas de comunicación en el ámbito laboral.');
INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto)
SELECT 'Especial','Habilidades sociales y hábitos de trabajo','HACER','Cumple las rutinas de orden, limpieza y cuidado de las herramientas.'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE nivel='Especial' AND area='Habilidades sociales y hábitos de trabajo' AND dimension='HACER' AND texto='Cumple las rutinas de orden, limpieza y cuidado de las herramientas.');
INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto)
SELECT 'Especial','Habilidades sociales y hábitos de trabajo','HACER','Trabaja en equipo asumiendo el rol que le corresponde.'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE nivel='Especial' AND area='Habilidades sociales y hábitos de trabajo' AND dimension='HACER' AND texto='Trabaja en equipo asumiendo el rol que le corresponde.');
INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto)
SELECT 'Especial','Aptitudes técnicas y elección vocacional','SER','Muestra constancia y disposición ante las tareas técnicas.'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE nivel='Especial' AND area='Aptitudes técnicas y elección vocacional' AND dimension='SER' AND texto='Muestra constancia y disposición ante las tareas técnicas.');
INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto)
SELECT 'Especial','Aptitudes técnicas y elección vocacional','SER','Participa con autonomía creciente en la decisión sobre su especialidad.'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE nivel='Especial' AND area='Aptitudes técnicas y elección vocacional' AND dimension='SER' AND texto='Participa con autonomía creciente en la decisión sobre su especialidad.');
INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto)
SELECT 'Especial','Aptitudes técnicas y elección vocacional','SABER','Comprende las secuencias de trabajo de las tareas técnicas practicadas.'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE nivel='Especial' AND area='Aptitudes técnicas y elección vocacional' AND dimension='SABER' AND texto='Comprende las secuencias de trabajo de las tareas técnicas practicadas.');
INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto)
SELECT 'Especial','Aptitudes técnicas y elección vocacional','SABER','Reconoce las características de las especialidades exploradas.'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE nivel='Especial' AND area='Aptitudes técnicas y elección vocacional' AND dimension='SABER' AND texto='Reconoce las características de las especialidades exploradas.');
INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto)
SELECT 'Especial','Aptitudes técnicas y elección vocacional','HACER','Ejecuta tareas técnicas con precisión y con los apoyos necesarios.'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE nivel='Especial' AND area='Aptitudes técnicas y elección vocacional' AND dimension='HACER' AND texto='Ejecuta tareas técnicas con precisión y con los apoyos necesarios.');
INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto)
SELECT 'Especial','Aptitudes técnicas y elección vocacional','HACER','Participa en la elección de su especialidad junto a la familia y el equipo.'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE nivel='Especial' AND area='Aptitudes técnicas y elección vocacional' AND dimension='HACER' AND texto='Participa en la elección de su especialidad junto a la familia y el equipo.');
INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto)
SELECT 'Especial','Seguridad, higiene y organización del espacio de trabajo','SER','Asume el cuidado de su seguridad y la de sus compañeros en el taller.'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE nivel='Especial' AND area='Seguridad, higiene y organización del espacio de trabajo' AND dimension='SER' AND texto='Asume el cuidado de su seguridad y la de sus compañeros en el taller.');
INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto)
SELECT 'Especial','Seguridad, higiene y organización del espacio de trabajo','SER','Valora el orden y la limpieza como condición del trabajo bien hecho.'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE nivel='Especial' AND area='Seguridad, higiene y organización del espacio de trabajo' AND dimension='SER' AND texto='Valora el orden y la limpieza como condición del trabajo bien hecho.');
INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto)
SELECT 'Especial','Seguridad, higiene y organización del espacio de trabajo','SABER','Reconoce las normas de seguridad e higiene del taller.'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE nivel='Especial' AND area='Seguridad, higiene y organización del espacio de trabajo' AND dimension='SABER' AND texto='Reconoce las normas de seguridad e higiene del taller.');
INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto)
SELECT 'Especial','Seguridad, higiene y organización del espacio de trabajo','SABER','Identifica los riesgos propios de la especialidad y cómo prevenirlos.'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE nivel='Especial' AND area='Seguridad, higiene y organización del espacio de trabajo' AND dimension='SABER' AND texto='Identifica los riesgos propios de la especialidad y cómo prevenirlos.');
INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto)
SELECT 'Especial','Seguridad, higiene y organización del espacio de trabajo','HACER','Usa correctamente los implementos de protección personal.'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE nivel='Especial' AND area='Seguridad, higiene y organización del espacio de trabajo' AND dimension='HACER' AND texto='Usa correctamente los implementos de protección personal.');
INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto)
SELECT 'Especial','Seguridad, higiene y organización del espacio de trabajo','HACER','Organiza y mantiene limpio su espacio de trabajo.'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE nivel='Especial' AND area='Seguridad, higiene y organización del espacio de trabajo' AND dimension='HACER' AND texto='Organiza y mantiene limpio su espacio de trabajo.');
INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto)
SELECT 'Especial','Manejo de herramientas y materiales básicos','SER','Cuida las herramientas y los materiales del taller.'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE nivel='Especial' AND area='Manejo de herramientas y materiales básicos' AND dimension='SER' AND texto='Cuida las herramientas y los materiales del taller.');
INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto)
SELECT 'Especial','Manejo de herramientas y materiales básicos','SER','Muestra perseverancia en el aprendizaje de las técnicas manuales.'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE nivel='Especial' AND area='Manejo de herramientas y materiales básicos' AND dimension='SER' AND texto='Muestra perseverancia en el aprendizaje de las técnicas manuales.');
INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto)
SELECT 'Especial','Manejo de herramientas y materiales básicos','SABER','Reconoce las herramientas de la especialidad y su función.'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE nivel='Especial' AND area='Manejo de herramientas y materiales básicos' AND dimension='SABER' AND texto='Reconoce las herramientas de la especialidad y su función.');
INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto)
SELECT 'Especial','Manejo de herramientas y materiales básicos','SABER','Identifica las características y los usos de los materiales e insumos.'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE nivel='Especial' AND area='Manejo de herramientas y materiales básicos' AND dimension='SABER' AND texto='Identifica las características y los usos de los materiales e insumos.');
INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto)
SELECT 'Especial','Manejo de herramientas y materiales básicos','HACER','Utiliza las herramientas manuales con la técnica y la seguridad adecuadas.'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE nivel='Especial' AND area='Manejo de herramientas y materiales básicos' AND dimension='HACER' AND texto='Utiliza las herramientas manuales con la técnica y la seguridad adecuadas.');
INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto)
SELECT 'Especial','Manejo de herramientas y materiales básicos','HACER','Realiza mediciones y cálculos sencillos aplicados a la tarea.'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE nivel='Especial' AND area='Manejo de herramientas y materiales básicos' AND dimension='HACER' AND texto='Realiza mediciones y cálculos sencillos aplicados a la tarea.');
INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto)
SELECT 'Especial','Destrezas prácticas y procesos productivos sencillos','SER','Demuestra constancia y cuidado en la elaboración de sus productos.'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE nivel='Especial' AND area='Destrezas prácticas y procesos productivos sencillos' AND dimension='SER' AND texto='Demuestra constancia y cuidado en la elaboración de sus productos.');
INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto)
SELECT 'Especial','Destrezas prácticas y procesos productivos sencillos','SER','Colabora en el trabajo en cadena aportando desde su rol.'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE nivel='Especial' AND area='Destrezas prácticas y procesos productivos sencillos' AND dimension='SER' AND texto='Colabora en el trabajo en cadena aportando desde su rol.');
INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto)
SELECT 'Especial','Destrezas prácticas y procesos productivos sencillos','SABER','Comprende la secuencia de los procesos productivos que ejecuta.'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE nivel='Especial' AND area='Destrezas prácticas y procesos productivos sencillos' AND dimension='SABER' AND texto='Comprende la secuencia de los procesos productivos que ejecuta.');
INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto)
SELECT 'Especial','Destrezas prácticas y procesos productivos sencillos','SABER','Reconoce las características de un producto bien elaborado.'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE nivel='Especial' AND area='Destrezas prácticas y procesos productivos sencillos' AND dimension='SABER' AND texto='Reconoce las características de un producto bien elaborado.');
INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto)
SELECT 'Especial','Destrezas prácticas y procesos productivos sencillos','HACER','Elabora piezas y productos sencillos siguiendo la secuencia técnica.'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE nivel='Especial' AND area='Destrezas prácticas y procesos productivos sencillos' AND dimension='HACER' AND texto='Elabora piezas y productos sencillos siguiendo la secuencia técnica.');
INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto)
SELECT 'Especial','Destrezas prácticas y procesos productivos sencillos','HACER','Registra la producción realizada con los apoyos correspondientes.'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE nivel='Especial' AND area='Destrezas prácticas y procesos productivos sencillos' AND dimension='HACER' AND texto='Registra la producción realizada con los apoyos correspondientes.');
INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto)
SELECT 'Especial','Hábitos laborales y calidad del producto','SER','Asume con responsabilidad los encargos y compromisos adquiridos.'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE nivel='Especial' AND area='Hábitos laborales y calidad del producto' AND dimension='SER' AND texto='Asume con responsabilidad los encargos y compromisos adquiridos.');
INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto)
SELECT 'Especial','Hábitos laborales y calidad del producto','SER','Acepta las observaciones y se esfuerza por mejorar su trabajo.'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE nivel='Especial' AND area='Hábitos laborales y calidad del producto' AND dimension='SER' AND texto='Acepta las observaciones y se esfuerza por mejorar su trabajo.');
INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto)
SELECT 'Especial','Hábitos laborales y calidad del producto','SABER','Comprende los criterios de calidad acordados para el producto.'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE nivel='Especial' AND area='Hábitos laborales y calidad del producto' AND dimension='SABER' AND texto='Comprende los criterios de calidad acordados para el producto.');
INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto)
SELECT 'Especial','Hábitos laborales y calidad del producto','SABER','Identifica los errores más frecuentes y la forma de corregirlos.'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE nivel='Especial' AND area='Hábitos laborales y calidad del producto' AND dimension='SABER' AND texto='Identifica los errores más frecuentes y la forma de corregirlos.');
INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto)
SELECT 'Especial','Hábitos laborales y calidad del producto','HACER','Revisa y corrige la calidad de los productos que elabora.'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE nivel='Especial' AND area='Hábitos laborales y calidad del producto' AND dimension='HACER' AND texto='Revisa y corrige la calidad de los productos que elabora.');
INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto)
SELECT 'Especial','Hábitos laborales y calidad del producto','HACER','Prepara y presenta el producto terminado para su entrega.'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE nivel='Especial' AND area='Hábitos laborales y calidad del producto' AND dimension='HACER' AND texto='Prepara y presenta el producto terminado para su entrega.');
INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto)
SELECT 'Especial','Fundamentos de la especialidad y normas de seguridad','SER','Valora la especialidad como medio de realización personal y productiva.'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE nivel='Especial' AND area='Fundamentos de la especialidad y normas de seguridad' AND dimension='SER' AND texto='Valora la especialidad como medio de realización personal y productiva.');
INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto)
SELECT 'Especial','Fundamentos de la especialidad y normas de seguridad','SER','Asume las normas de seguridad e higiene con responsabilidad.'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE nivel='Especial' AND area='Fundamentos de la especialidad y normas de seguridad' AND dimension='SER' AND texto='Asume las normas de seguridad e higiene con responsabilidad.');
INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto)
SELECT 'Especial','Fundamentos de la especialidad y normas de seguridad','SABER','Reconoce los equipos, herramientas y materias primas de la especialidad.'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE nivel='Especial' AND area='Fundamentos de la especialidad y normas de seguridad' AND dimension='SABER' AND texto='Reconoce los equipos, herramientas y materias primas de la especialidad.');
INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto)
SELECT 'Especial','Fundamentos de la especialidad y normas de seguridad','SABER','Comprende el proceso productivo general de la especialidad.'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE nivel='Especial' AND area='Fundamentos de la especialidad y normas de seguridad' AND dimension='SABER' AND texto='Comprende el proceso productivo general de la especialidad.');
INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto)
SELECT 'Especial','Fundamentos de la especialidad y normas de seguridad','HACER','Aplica las normas de seguridad e higiene en cada práctica.'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE nivel='Especial' AND area='Fundamentos de la especialidad y normas de seguridad' AND dimension='HACER' AND texto='Aplica las normas de seguridad e higiene en cada práctica.');
INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto)
SELECT 'Especial','Fundamentos de la especialidad y normas de seguridad','HACER','Emplea el vocabulario técnico de la especialidad al comunicarse.'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE nivel='Especial' AND area='Fundamentos de la especialidad y normas de seguridad' AND dimension='HACER' AND texto='Emplea el vocabulario técnico de la especialidad al comunicarse.');
INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto)
SELECT 'Especial','Técnicas y procesos básicos de la especialidad','SER','Demuestra precisión, orden y cuidado en la ejecución técnica.'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE nivel='Especial' AND area='Técnicas y procesos básicos de la especialidad' AND dimension='SER' AND texto='Demuestra precisión, orden y cuidado en la ejecución técnica.');
INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto)
SELECT 'Especial','Técnicas y procesos básicos de la especialidad','SER','Persevera ante las dificultades del proceso productivo.'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE nivel='Especial' AND area='Técnicas y procesos básicos de la especialidad' AND dimension='SER' AND texto='Persevera ante las dificultades del proceso productivo.');
INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto)
SELECT 'Especial','Técnicas y procesos básicos de la especialidad','SABER','Comprende las técnicas y la secuencia de los procesos de la especialidad.'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE nivel='Especial' AND area='Técnicas y procesos básicos de la especialidad' AND dimension='SABER' AND texto='Comprende las técnicas y la secuencia de los procesos de la especialidad.');
INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto)
SELECT 'Especial','Técnicas y procesos básicos de la especialidad','SABER','Identifica las medidas y proporciones que exige cada producto.'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE nivel='Especial' AND area='Técnicas y procesos básicos de la especialidad' AND dimension='SABER' AND texto='Identifica las medidas y proporciones que exige cada producto.');
INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto)
SELECT 'Especial','Técnicas y procesos básicos de la especialidad','HACER','Ejecuta las técnicas básicas de la especialidad con los apoyos necesarios.'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE nivel='Especial' AND area='Técnicas y procesos básicos de la especialidad' AND dimension='HACER' AND texto='Ejecuta las técnicas básicas de la especialidad con los apoyos necesarios.');
INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto)
SELECT 'Especial','Técnicas y procesos básicos de la especialidad','HACER','Prepara su puesto de trabajo y realiza los acabados del producto.'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE nivel='Especial' AND area='Técnicas y procesos básicos de la especialidad' AND dimension='HACER' AND texto='Prepara su puesto de trabajo y realiza los acabados del producto.');
INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto)
SELECT 'Especial','Producción y control de calidad','SER','Asume con compromiso su rol dentro del proceso de producción.'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE nivel='Especial' AND area='Producción y control de calidad' AND dimension='SER' AND texto='Asume con compromiso su rol dentro del proceso de producción.');
INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto)
SELECT 'Especial','Producción y control de calidad','SER','Valora la calidad y el aprovechamiento responsable de los materiales.'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE nivel='Especial' AND area='Producción y control de calidad' AND dimension='SER' AND texto='Valora la calidad y el aprovechamiento responsable de los materiales.');
INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto)
SELECT 'Especial','Producción y control de calidad','SABER','Comprende la planificación de una serie de producción.'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE nivel='Especial' AND area='Producción y control de calidad' AND dimension='SABER' AND texto='Comprende la planificación de una serie de producción.');
INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto)
SELECT 'Especial','Producción y control de calidad','SABER','Reconoce los criterios e instrumentos de control de calidad.'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE nivel='Especial' AND area='Producción y control de calidad' AND dimension='SABER' AND texto='Reconoce los criterios e instrumentos de control de calidad.');
INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto)
SELECT 'Especial','Producción y control de calidad','HACER','Produce series de productos cumpliendo cantidad, calidad y tiempo.'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE nivel='Especial' AND area='Producción y control de calidad' AND dimension='HACER' AND texto='Produce series de productos cumpliendo cantidad, calidad y tiempo.');
INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto)
SELECT 'Especial','Producción y control de calidad','HACER','Aplica el control de calidad y registra la producción.'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE nivel='Especial' AND area='Producción y control de calidad' AND dimension='HACER' AND texto='Aplica el control de calidad y registra la producción.');
INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto)
SELECT 'Especial','Emprendimiento, costos y comercialización','SER','Muestra iniciativa y confianza en sus capacidades emprendedoras.'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE nivel='Especial' AND area='Emprendimiento, costos y comercialización' AND dimension='SER' AND texto='Muestra iniciativa y confianza en sus capacidades emprendedoras.');
INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto)
SELECT 'Especial','Emprendimiento, costos y comercialización','SER','Practica el buen trato en la atención a las y los clientes.'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE nivel='Especial' AND area='Emprendimiento, costos y comercialización' AND dimension='SER' AND texto='Practica el buen trato en la atención a las y los clientes.');
INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto)
SELECT 'Especial','Emprendimiento, costos y comercialización','SABER','Comprende las nociones básicas de costo, precio y ganancia.'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE nivel='Especial' AND area='Emprendimiento, costos y comercialización' AND dimension='SABER' AND texto='Comprende las nociones básicas de costo, precio y ganancia.');
INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto)
SELECT 'Especial','Emprendimiento, costos y comercialización','SABER','Identifica las formas de promocionar y comercializar sus productos.'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE nivel='Especial' AND area='Emprendimiento, costos y comercialización' AND dimension='SABER' AND texto='Identifica las formas de promocionar y comercializar sus productos.');
INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto)
SELECT 'Especial','Emprendimiento, costos y comercialización','HACER','Calcula el costo y el precio de venta de sus productos con apoyos.'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE nivel='Especial' AND area='Emprendimiento, costos y comercialización' AND dimension='HACER' AND texto='Calcula el costo y el precio de venta de sus productos con apoyos.');
INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto)
SELECT 'Especial','Emprendimiento, costos y comercialización','HACER','Participa en ferias productivas atendiendo la venta y el registro.'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE nivel='Especial' AND area='Emprendimiento, costos y comercialización' AND dimension='HACER' AND texto='Participa en ferias productivas atendiendo la venta y el registro.');
