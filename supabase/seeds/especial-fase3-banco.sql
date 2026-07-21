-- EDUCACIÓN ESPECIAL · FASE 3 (Discapacidad Intelectual) — banco de los
-- instrumentos adicionales: PLAN SEMESTRAL DE ATENCIÓN TEMPRANA (Guía 2026
-- secc. 1.1.2.1, componentes: atención temprana · detección temprana ·
-- orientación a la familia) y TRANSICIÓN A LA VIDA ADULTA (secc. 1.1.2.7,
-- ejes: autonomía · habilidades sociales · aprestamiento sociolaboral ·
-- incorporación productiva sociofamiliar).
-- Fuente: Guía Metodológica 2026 + Guía Curricular DI 2023 (RM 1040/2022).
-- area = COMPONENTE o EJE, grado='Único', eje_articulador='' (banco anual: el
-- autocompletador no filtra por periodo cuando grado='Único').
-- Los demás instrumentos de la Fase 3 (Plan Anual, IEP) reutilizan el banco de
-- Independencia Personal/Social ya cargado. Idempotente.

INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos)
SELECT 'Especial','Atención temprana','Único',1,'Estimulación sensorial y perceptiva','Actividades multisensoriales con objetos de distintas texturas, sonidos, colores y temperaturas que despiertan la exploración de la niña o el niño. Se observa y registra su respuesta a cada estímulo.',1,4
WHERE NOT EXISTS (SELECT 1 FROM public.cat_contenidos WHERE nivel='Especial' AND area='Atención temprana' AND grado='Único' AND titulo='Estimulación sensorial y perceptiva');
INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos)
SELECT 'Especial','Atención temprana','Único',1,'Desarrollo psicomotor: control postural y desplazamiento','Facilitación de los patrones motores propios de la edad (sostén cefálico, sedestación, gateo, marcha) mediante juego y manipulación adecuada. Se coordina con fisioterapia cuando corresponde.',2,4
WHERE NOT EXISTS (SELECT 1 FROM public.cat_contenidos WHERE nivel='Especial' AND area='Atención temprana' AND grado='Único' AND titulo='Desarrollo psicomotor: control postural y desplazamiento');
INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos)
SELECT 'Especial','Atención temprana','Único',1,'Motricidad fina y coordinación óculo-manual','Ejercicios de alcance, agarre, suelta y manipulación de objetos de tamaño y peso graduados. Se acompañan con canciones y refuerzo positivo.',3,4
WHERE NOT EXISTS (SELECT 1 FROM public.cat_contenidos WHERE nivel='Especial' AND area='Atención temprana' AND grado='Único' AND titulo='Motricidad fina y coordinación óculo-manual');
INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos)
SELECT 'Especial','Atención temprana','Único',1,'Comunicación preverbal e intención comunicativa','Estimulación del contacto visual, la sonrisa social, el balbuceo y los gestos mediante rutinas comunicativas predecibles. El adulto responde de forma contingente a toda señal comunicativa.',4,4
WHERE NOT EXISTS (SELECT 1 FROM public.cat_contenidos WHERE nivel='Especial' AND area='Atención temprana' AND grado='Único' AND titulo='Comunicación preverbal e intención comunicativa');
INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos)
SELECT 'Especial','Atención temprana','Único',1,'Comprensión y expresión del lenguaje inicial','Actividades de comprensión de nombres, órdenes sencillas y canciones, y de estimulación de las primeras palabras o signos. Se apoya con imágenes y objetos reales.',1,4
WHERE NOT EXISTS (SELECT 1 FROM public.cat_contenidos WHERE nivel='Especial' AND area='Atención temprana' AND grado='Único' AND titulo='Comprensión y expresión del lenguaje inicial');
INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos)
SELECT 'Especial','Atención temprana','Único',1,'Vínculo afectivo y regulación emocional','Acompañamiento del apego seguro con la familia mediante el contacto, la voz y las rutinas de cuidado. Se enseñan pautas de consuelo y regulación.',2,4
WHERE NOT EXISTS (SELECT 1 FROM public.cat_contenidos WHERE nivel='Especial' AND area='Atención temprana' AND grado='Único' AND titulo='Vínculo afectivo y regulación emocional');
INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos)
SELECT 'Especial','Atención temprana','Único',1,'Hábitos y rutinas de alimentación, sueño e higiene','Establecimiento de rutinas estables de alimentación, sueño e higiene con participación creciente de la niña o el niño. Se orienta a la familia en cada rutina.',3,4
WHERE NOT EXISTS (SELECT 1 FROM public.cat_contenidos WHERE nivel='Especial' AND area='Atención temprana' AND grado='Único' AND titulo='Hábitos y rutinas de alimentación, sueño e higiene');
INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos)
SELECT 'Especial','Atención temprana','Único',1,'Juego y exploración del entorno','Situaciones de juego funcional y simbólico inicial que promueven la exploración segura del entorno. El juego es el medio central del aprendizaje en esta etapa.',4,4
WHERE NOT EXISTS (SELECT 1 FROM public.cat_contenidos WHERE nivel='Especial' AND area='Atención temprana' AND grado='Único' AND titulo='Juego y exploración del entorno');
INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos)
SELECT 'Especial','Detección temprana','Único',1,'Valoración inicial del desarrollo','Aplicación de la valoración pedagógica inicial para conocer el nivel de desarrollo en las áreas motora, comunicativa, cognitiva y social. Se registra en la trayectoria educativa.',1,4
WHERE NOT EXISTS (SELECT 1 FROM public.cat_contenidos WHERE nivel='Especial' AND area='Detección temprana' AND grado='Único' AND titulo='Valoración inicial del desarrollo');
INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos)
SELECT 'Especial','Detección temprana','Único',1,'Identificación de señales de alerta del desarrollo','Observación sistemática de los indicadores de alerta por edad en cada área del desarrollo. Se documenta lo observado con evidencias.',2,4
WHERE NOT EXISTS (SELECT 1 FROM public.cat_contenidos WHERE nivel='Especial' AND area='Detección temprana' AND grado='Único' AND titulo='Identificación de señales de alerta del desarrollo');
INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos)
SELECT 'Especial','Detección temprana','Único',1,'Coordinación con el equipo multidisciplinario','Derivación y trabajo conjunto con psicología, fonoaudiología, fisioterapia y salud para completar el diagnóstico. Se integran los informes recibidos.',3,4
WHERE NOT EXISTS (SELECT 1 FROM public.cat_contenidos WHERE nivel='Especial' AND area='Detección temprana' AND grado='Único' AND titulo='Coordinación con el equipo multidisciplinario');
INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos)
SELECT 'Especial','Detección temprana','Único',1,'Registro y seguimiento de la trayectoria educativa','Sistematización del avance en la trayectoria educativa del estudiante con evidencias periódicas. Permite ajustar la planificación.',4,4
WHERE NOT EXISTS (SELECT 1 FROM public.cat_contenidos WHERE nivel='Especial' AND area='Detección temprana' AND grado='Único' AND titulo='Registro y seguimiento de la trayectoria educativa');
INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos)
SELECT 'Especial','Detección temprana','Único',1,'Detección en la comunidad y coordinación intersectorial','Acciones de difusión y detección en centros de salud, familias y comunidad para captar oportunamente a niñas y niños. Se articula con instituciones del contexto.',1,4
WHERE NOT EXISTS (SELECT 1 FROM public.cat_contenidos WHERE nivel='Especial' AND area='Detección temprana' AND grado='Único' AND titulo='Detección en la comunidad y coordinación intersectorial');
INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos)
SELECT 'Especial','Detección temprana','Único',1,'Informe pedagógico y recomendaciones','Elaboración del informe pedagógico con las recomendaciones educativas para la familia y el equipo. Orienta el programa de atención.',2,4
WHERE NOT EXISTS (SELECT 1 FROM public.cat_contenidos WHERE nivel='Especial' AND area='Detección temprana' AND grado='Único' AND titulo='Informe pedagógico y recomendaciones');
INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos)
SELECT 'Especial','Detección temprana','Único',1,'Valoración de apoyos y necesidades educativas','Determinación del tipo e intensidad de los apoyos que requiere cada niña o niño. Se revisa periódicamente.',3,4
WHERE NOT EXISTS (SELECT 1 FROM public.cat_contenidos WHERE nivel='Especial' AND area='Detección temprana' AND grado='Único' AND titulo='Valoración de apoyos y necesidades educativas');
INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos)
SELECT 'Especial','Detección temprana','Único',1,'Evaluación de avances y ajuste del plan','Valoración periódica de los logros alcanzados para reajustar los objetivos y contenidos del plan semestral.',4,4
WHERE NOT EXISTS (SELECT 1 FROM public.cat_contenidos WHERE nivel='Especial' AND area='Detección temprana' AND grado='Único' AND titulo='Evaluación de avances y ajuste del plan');
INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos)
SELECT 'Especial','Orientación a la familia','Único',1,'Acogida y aceptación de la discapacidad','Sesiones de acompañamiento a la familia en el proceso de aceptación, con escucha activa y respeto de sus tiempos. Se abordan las etapas del duelo cuando corresponde.',1,4
WHERE NOT EXISTS (SELECT 1 FROM public.cat_contenidos WHERE nivel='Especial' AND area='Orientación a la familia' AND grado='Único' AND titulo='Acogida y aceptación de la discapacidad');
INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos)
SELECT 'Especial','Orientación a la familia','Único',1,'La familia como primera educadora','Orientaciones para que la familia asuma su rol educativo en las rutinas del hogar. Se entregan pautas sencillas y aplicables.',2,4
WHERE NOT EXISTS (SELECT 1 FROM public.cat_contenidos WHERE nivel='Especial' AND area='Orientación a la familia' AND grado='Único' AND titulo='La familia como primera educadora');
INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos)
SELECT 'Especial','Orientación a la familia','Único',1,'Pautas de estimulación en el hogar','Enseñanza de actividades de estimulación que la familia puede realizar en la vida cotidiana con materiales del hogar. Se demuestra y se practica en la sesión.',3,4
WHERE NOT EXISTS (SELECT 1 FROM public.cat_contenidos WHERE nivel='Especial' AND area='Orientación a la familia' AND grado='Único' AND titulo='Pautas de estimulación en el hogar');
INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos)
SELECT 'Especial','Orientación a la familia','Único',1,'Manejo de rutinas y conducta en casa','Estrategias para establecer rutinas, anticipar cambios y manejar conductas desafiantes en el hogar. Se acuerdan compromisos concretos.',4,4
WHERE NOT EXISTS (SELECT 1 FROM public.cat_contenidos WHERE nivel='Especial' AND area='Orientación a la familia' AND grado='Único' AND titulo='Manejo de rutinas y conducta en casa');
INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos)
SELECT 'Especial','Orientación a la familia','Único',1,'Elaboración de material educativo casero','Taller práctico para que la familia elabore material de estimulación con recursos accesibles del contexto. Se valora la creatividad y el bajo costo.',1,4
WHERE NOT EXISTS (SELECT 1 FROM public.cat_contenidos WHERE nivel='Especial' AND area='Orientación a la familia' AND grado='Único' AND titulo='Elaboración de material educativo casero');
INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos)
SELECT 'Especial','Orientación a la familia','Único',1,'Derechos de las personas con discapacidad','Información sobre los derechos, la normativa vigente y los servicios disponibles para las personas con discapacidad y sus familias.',2,4
WHERE NOT EXISTS (SELECT 1 FROM public.cat_contenidos WHERE nivel='Especial' AND area='Orientación a la familia' AND grado='Único' AND titulo='Derechos de las personas con discapacidad');
INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos)
SELECT 'Especial','Orientación a la familia','Único',1,'Redes de apoyo y corresponsabilidad','Vinculación de la familia con redes de apoyo, organizaciones e instituciones del contexto. Se promueve la corresponsabilidad comunitaria.',3,4
WHERE NOT EXISTS (SELECT 1 FROM public.cat_contenidos WHERE nivel='Especial' AND area='Orientación a la familia' AND grado='Único' AND titulo='Redes de apoyo y corresponsabilidad');
INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos)
SELECT 'Especial','Orientación a la familia','Único',1,'Seguimiento del compromiso familiar','Acompañamiento y registro del cumplimiento de los compromisos asumidos por la familia en el proceso educativo.',4,4
WHERE NOT EXISTS (SELECT 1 FROM public.cat_contenidos WHERE nivel='Especial' AND area='Orientación a la familia' AND grado='Único' AND titulo='Seguimiento del compromiso familiar');
INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos)
SELECT 'Especial','Autonomía y autodeterminación','Único',1,'Toma de decisiones en la vida cotidiana','Situaciones reales en las que la o el estudiante elige entre alternativas y asume las consecuencias de su decisión. Se acompaña sin sustituir su voluntad.',1,4
WHERE NOT EXISTS (SELECT 1 FROM public.cat_contenidos WHERE nivel='Especial' AND area='Autonomía y autodeterminación' AND grado='Único' AND titulo='Toma de decisiones en la vida cotidiana');
INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos)
SELECT 'Especial','Autonomía y autodeterminación','Único',1,'Autocuidado y salud personal','Prácticas de higiene, alimentación saludable, actividad física y cuidado de la salud con autonomía creciente. Se coordina con la familia.',2,4
WHERE NOT EXISTS (SELECT 1 FROM public.cat_contenidos WHERE nivel='Especial' AND area='Autonomía y autodeterminación' AND grado='Único' AND titulo='Autocuidado y salud personal');
INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos)
SELECT 'Especial','Autonomía y autodeterminación','Único',1,'Manejo del tiempo y organización personal','Uso de agendas visuales y rutinas para organizar el día, los compromisos y el tiempo libre. Se avanza hacia la autogestión.',3,4
WHERE NOT EXISTS (SELECT 1 FROM public.cat_contenidos WHERE nivel='Especial' AND area='Autonomía y autodeterminación' AND grado='Único' AND titulo='Manejo del tiempo y organización personal');
INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos)
SELECT 'Especial','Autonomía y autodeterminación','Único',1,'Autodeterminación y proyecto de vida','Reflexión sobre los propios deseos, metas y proyecto de vida adulta, con apoyos de comunicación accesibles. Se respeta la voz del estudiante.',4,4
WHERE NOT EXISTS (SELECT 1 FROM public.cat_contenidos WHERE nivel='Especial' AND area='Autonomía y autodeterminación' AND grado='Único' AND titulo='Autodeterminación y proyecto de vida');
INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos)
SELECT 'Especial','Autonomía y autodeterminación','Único',1,'Autonomía en el hogar','Participación en las tareas del hogar según sus capacidades: orden, limpieza, preparación de alimentos sencillos. Se gradúan los apoyos.',1,4
WHERE NOT EXISTS (SELECT 1 FROM public.cat_contenidos WHERE nivel='Especial' AND area='Autonomía y autodeterminación' AND grado='Único' AND titulo='Autonomía en el hogar');
INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos)
SELECT 'Especial','Autonomía y autodeterminación','Único',1,'Seguridad personal y prevención de riesgos','Reconocimiento de situaciones de riesgo y abuso, y aprendizaje de cómo pedir ayuda. Se trabaja con historias sociales y juego de roles.',2,4
WHERE NOT EXISTS (SELECT 1 FROM public.cat_contenidos WHERE nivel='Especial' AND area='Autonomía y autodeterminación' AND grado='Único' AND titulo='Seguridad personal y prevención de riesgos');
INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos)
SELECT 'Especial','Autonomía y autodeterminación','Único',1,'Manejo de dinero y consumo responsable','Reconocimiento del dinero, compras sencillas y nociones de ahorro y consumo responsable en situaciones reales.',3,4
WHERE NOT EXISTS (SELECT 1 FROM public.cat_contenidos WHERE nivel='Especial' AND area='Autonomía y autodeterminación' AND grado='Único' AND titulo='Manejo de dinero y consumo responsable');
INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos)
SELECT 'Especial','Autonomía y autodeterminación','Único',1,'Uso autónomo de servicios de la comunidad','Práctica del uso de transporte, comercios y servicios públicos con apoyos progresivamente menores.',4,4
WHERE NOT EXISTS (SELECT 1 FROM public.cat_contenidos WHERE nivel='Especial' AND area='Autonomía y autodeterminación' AND grado='Único' AND titulo='Uso autónomo de servicios de la comunidad');
INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos)
SELECT 'Especial','Habilidades sociales y vida en comunidad','Único',1,'Comunicación e interacción con otras personas','Práctica de saludar, conversar, pedir y agradecer en distintos contextos, con el sistema de comunicación de cada estudiante.',1,4
WHERE NOT EXISTS (SELECT 1 FROM public.cat_contenidos WHERE nivel='Especial' AND area='Habilidades sociales y vida en comunidad' AND grado='Único' AND titulo='Comunicación e interacción con otras personas');
INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos)
SELECT 'Especial','Habilidades sociales y vida en comunidad','Único',1,'Relaciones interpersonales y amistad','Actividades que fortalecen los vínculos de amistad, el respeto mutuo y el cuidado de las relaciones.',2,4
WHERE NOT EXISTS (SELECT 1 FROM public.cat_contenidos WHERE nivel='Especial' AND area='Habilidades sociales y vida en comunidad' AND grado='Único' AND titulo='Relaciones interpersonales y amistad');
INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos)
SELECT 'Especial','Habilidades sociales y vida en comunidad','Único',1,'Convivencia y resolución pacífica de conflictos','Estrategias para resolver desacuerdos, expresar desacuerdo con respeto y llegar a acuerdos. Se practica con juego de roles.',3,4
WHERE NOT EXISTS (SELECT 1 FROM public.cat_contenidos WHERE nivel='Especial' AND area='Habilidades sociales y vida en comunidad' AND grado='Único' AND titulo='Convivencia y resolución pacífica de conflictos');
INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos)
SELECT 'Especial','Habilidades sociales y vida en comunidad','Único',1,'Participación en actividades comunitarias','Participación efectiva en actividades sociales, culturales y deportivas de la comunidad. Se promueven entornos inclusivos.',4,4
WHERE NOT EXISTS (SELECT 1 FROM public.cat_contenidos WHERE nivel='Especial' AND area='Habilidades sociales y vida en comunidad' AND grado='Único' AND titulo='Participación en actividades comunitarias');
INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos)
SELECT 'Especial','Habilidades sociales y vida en comunidad','Único',1,'Educación afectiva y sexualidad responsable','Orientación sobre el cuerpo, la afectividad y la sexualidad desde el respeto, el consentimiento y el autocuidado.',1,4
WHERE NOT EXISTS (SELECT 1 FROM public.cat_contenidos WHERE nivel='Especial' AND area='Habilidades sociales y vida en comunidad' AND grado='Único' AND titulo='Educación afectiva y sexualidad responsable');
INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos)
SELECT 'Especial','Habilidades sociales y vida en comunidad','Único',1,'Derechos, deberes y ciudadanía','Conocimiento y ejercicio de los derechos y deberes ciudadanos, incluida la documentación personal y la participación.',2,4
WHERE NOT EXISTS (SELECT 1 FROM public.cat_contenidos WHERE nivel='Especial' AND area='Habilidades sociales y vida en comunidad' AND grado='Único' AND titulo='Derechos, deberes y ciudadanía');
INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos)
SELECT 'Especial','Habilidades sociales y vida en comunidad','Único',1,'Recreación, deporte y uso del tiempo libre','Organización de actividades recreativas y deportivas elegidas por las y los estudiantes.',3,4
WHERE NOT EXISTS (SELECT 1 FROM public.cat_contenidos WHERE nivel='Especial' AND area='Habilidades sociales y vida en comunidad' AND grado='Único' AND titulo='Recreación, deporte y uso del tiempo libre');
INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos)
SELECT 'Especial','Habilidades sociales y vida en comunidad','Único',1,'Manejo de emociones en la vida adulta','Reconocimiento y regulación de las emociones propias en las situaciones de la vida adulta, con estrategias personales.',4,4
WHERE NOT EXISTS (SELECT 1 FROM public.cat_contenidos WHERE nivel='Especial' AND area='Habilidades sociales y vida en comunidad' AND grado='Único' AND titulo='Manejo de emociones en la vida adulta');
INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos)
SELECT 'Especial','Aprestamiento sociolaboral','Único',1,'Hábitos y actitudes laborales','Consolidación de la puntualidad, la asistencia, la responsabilidad y la constancia como base del desempeño laboral.',1,4
WHERE NOT EXISTS (SELECT 1 FROM public.cat_contenidos WHERE nivel='Especial' AND area='Aprestamiento sociolaboral' AND grado='Único' AND titulo='Hábitos y actitudes laborales');
INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos)
SELECT 'Especial','Aprestamiento sociolaboral','Único',1,'Normas de seguridad e higiene en el trabajo','Aplicación de las normas de seguridad e higiene propias del espacio laboral o del taller.',2,4
WHERE NOT EXISTS (SELECT 1 FROM public.cat_contenidos WHERE nivel='Especial' AND area='Aprestamiento sociolaboral' AND grado='Único' AND titulo='Normas de seguridad e higiene en el trabajo');
INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos)
SELECT 'Especial','Aprestamiento sociolaboral','Único',1,'Tareas ocupacionales con apoyo','Ejecución de tareas ocupacionales reales con el nivel de apoyo que cada estudiante requiere, en el Centro o en la comunidad.',3,4
WHERE NOT EXISTS (SELECT 1 FROM public.cat_contenidos WHERE nivel='Especial' AND area='Aprestamiento sociolaboral' AND grado='Único' AND titulo='Tareas ocupacionales con apoyo');
INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos)
SELECT 'Especial','Aprestamiento sociolaboral','Único',1,'Trabajo en equipo y cumplimiento de instrucciones','Desempeño en tareas grupales siguiendo instrucciones y coordinando con los compañeros.',4,4
WHERE NOT EXISTS (SELECT 1 FROM public.cat_contenidos WHERE nivel='Especial' AND area='Aprestamiento sociolaboral' AND grado='Único' AND titulo='Trabajo en equipo y cumplimiento de instrucciones');
INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos)
SELECT 'Especial','Aprestamiento sociolaboral','Único',1,'Prácticas y pasantías en entornos reales','Participación en prácticas o pasantías en instituciones, empresas o servicios, con acompañamiento del Centro.',1,4
WHERE NOT EXISTS (SELECT 1 FROM public.cat_contenidos WHERE nivel='Especial' AND area='Aprestamiento sociolaboral' AND grado='Único' AND titulo='Prácticas y pasantías en entornos reales');
INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos)
SELECT 'Especial','Aprestamiento sociolaboral','Único',1,'Elaboración de documentos y trámites laborales','Apoyo en la obtención de documentación y en los trámites necesarios para la inclusión laboral.',2,4
WHERE NOT EXISTS (SELECT 1 FROM public.cat_contenidos WHERE nivel='Especial' AND area='Aprestamiento sociolaboral' AND grado='Único' AND titulo='Elaboración de documentos y trámites laborales');
INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos)
SELECT 'Especial','Aprestamiento sociolaboral','Único',1,'Inclusión laboral protegida y con apoyo','Conocimiento de las alternativas de empleo protegido o con apoyo y de las instituciones que las promueven.',3,4
WHERE NOT EXISTS (SELECT 1 FROM public.cat_contenidos WHERE nivel='Especial' AND area='Aprestamiento sociolaboral' AND grado='Único' AND titulo='Inclusión laboral protegida y con apoyo');
INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos)
SELECT 'Especial','Aprestamiento sociolaboral','Único',1,'Autoevaluación del desempeño ocupacional','Valoración del propio desempeño con instrumentos accesibles y definición de metas de mejora.',4,4
WHERE NOT EXISTS (SELECT 1 FROM public.cat_contenidos WHERE nivel='Especial' AND area='Aprestamiento sociolaboral' AND grado='Único' AND titulo='Autoevaluación del desempeño ocupacional');
INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos)
SELECT 'Especial','Incorporación productiva sociofamiliar','Único',1,'Identificación del quehacer productivo familiar','Reconocimiento de las actividades productivas de la familia y del contexto en las que el estudiante puede participar.',1,4
WHERE NOT EXISTS (SELECT 1 FROM public.cat_contenidos WHERE nivel='Especial' AND area='Incorporación productiva sociofamiliar' AND grado='Único' AND titulo='Identificación del quehacer productivo familiar');
INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos)
SELECT 'Especial','Incorporación productiva sociofamiliar','Único',1,'Participación en la producción familiar','Incorporación gradual del estudiante a las tareas productivas de la familia según sus capacidades e intereses.',2,4
WHERE NOT EXISTS (SELECT 1 FROM public.cat_contenidos WHERE nivel='Especial' AND area='Incorporación productiva sociofamiliar' AND grado='Único' AND titulo='Participación en la producción familiar');
INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos)
SELECT 'Especial','Incorporación productiva sociofamiliar','Único',1,'Elaboración de productos para la venta','Producción de bienes sencillos aprovechando los recursos del contexto familiar y comunitario.',3,4
WHERE NOT EXISTS (SELECT 1 FROM public.cat_contenidos WHERE nivel='Especial' AND area='Incorporación productiva sociofamiliar' AND grado='Único' AND titulo='Elaboración de productos para la venta');
INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos)
SELECT 'Especial','Incorporación productiva sociofamiliar','Único',1,'Cálculo de costos y manejo básico de ingresos','Nociones de costo, precio e ingreso aplicadas a la actividad productiva familiar, con apoyos accesibles.',4,4
WHERE NOT EXISTS (SELECT 1 FROM public.cat_contenidos WHERE nivel='Especial' AND area='Incorporación productiva sociofamiliar' AND grado='Único' AND titulo='Cálculo de costos y manejo básico de ingresos');
INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos)
SELECT 'Especial','Incorporación productiva sociofamiliar','Único',1,'Comercialización en ferias y espacios locales','Participación en ferias y espacios de venta de la comunidad, atendiendo al público con apoyo.',1,4
WHERE NOT EXISTS (SELECT 1 FROM public.cat_contenidos WHERE nivel='Especial' AND area='Incorporación productiva sociofamiliar' AND grado='Único' AND titulo='Comercialización en ferias y espacios locales');
INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos)
SELECT 'Especial','Incorporación productiva sociofamiliar','Único',1,'Emprendimiento sociofamiliar','Diseño de un pequeño emprendimiento junto a la familia, definiendo roles, aportes y responsabilidades.',2,4
WHERE NOT EXISTS (SELECT 1 FROM public.cat_contenidos WHERE nivel='Especial' AND area='Incorporación productiva sociofamiliar' AND grado='Único' AND titulo='Emprendimiento sociofamiliar');
INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos)
SELECT 'Especial','Incorporación productiva sociofamiliar','Único',1,'Redes de apoyo para la actividad productiva','Vinculación con instituciones y organizaciones que apoyan los emprendimientos de personas con discapacidad.',3,4
WHERE NOT EXISTS (SELECT 1 FROM public.cat_contenidos WHERE nivel='Especial' AND area='Incorporación productiva sociofamiliar' AND grado='Único' AND titulo='Redes de apoyo para la actividad productiva');
INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos)
SELECT 'Especial','Incorporación productiva sociofamiliar','Único',1,'Sostenibilidad y proyección del emprendimiento','Evaluación de los resultados de la actividad productiva y proyección de su continuidad en el tiempo.',4,4
WHERE NOT EXISTS (SELECT 1 FROM public.cat_contenidos WHERE nivel='Especial' AND area='Incorporación productiva sociofamiliar' AND grado='Único' AND titulo='Sostenibilidad y proyección del emprendimiento');

-- Recursos por componente/eje
INSERT INTO public.cat_recursos_didacticos (nivel, area, titulo, descripcion, tipo)
SELECT 'Especial','Atención temprana','Material de estimulación multisensorial','Texturas, sonajeros, luces y objetos de distintas texturas para la exploración sensorial.','material'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_recursos_didacticos WHERE nivel='Especial' AND area='Atención temprana' AND titulo='Material de estimulación multisensorial');
INSERT INTO public.cat_recursos_didacticos (nivel, area, titulo, descripcion, tipo)
SELECT 'Especial','Atención temprana','Colchonetas, cuñas y rodillos','Apoyo del desarrollo psicomotor y del control postural.','material'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_recursos_didacticos WHERE nivel='Especial' AND area='Atención temprana' AND titulo='Colchonetas, cuñas y rodillos');
INSERT INTO public.cat_recursos_didacticos (nivel, area, titulo, descripcion, tipo)
SELECT 'Especial','Atención temprana','Juguetes de causa-efecto','Estimulación de la intención comunicativa y la comprensión causal.','material'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_recursos_didacticos WHERE nivel='Especial' AND area='Atención temprana' AND titulo='Juguetes de causa-efecto');
INSERT INTO public.cat_recursos_didacticos (nivel, area, titulo, descripcion, tipo)
SELECT 'Especial','Atención temprana','Material de motricidad fina','Encajes, ensartes y objetos graduados para la coordinación óculo-manual.','material'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_recursos_didacticos WHERE nivel='Especial' AND area='Atención temprana' AND titulo='Material de motricidad fina');
INSERT INTO public.cat_recursos_didacticos (nivel, area, titulo, descripcion, tipo)
SELECT 'Especial','Atención temprana','Imágenes, cuentos y canciones infantiles','Estimulación del lenguaje comprensivo y expresivo.','material'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_recursos_didacticos WHERE nivel='Especial' AND area='Atención temprana' AND titulo='Imágenes, cuentos y canciones infantiles');
INSERT INTO public.cat_recursos_didacticos (nivel, area, titulo, descripcion, tipo)
SELECT 'Especial','Atención temprana','Espejo y material de reconocimiento personal','Construcción de la identidad y del esquema corporal.','material'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_recursos_didacticos WHERE nivel='Especial' AND area='Atención temprana' AND titulo='Espejo y material de reconocimiento personal');
INSERT INTO public.cat_recursos_didacticos (nivel, area, titulo, descripcion, tipo)
SELECT 'Especial','Detección temprana','Instrumento de valoración pedagógica inicial','Registro del nivel de desarrollo por áreas al inicio del proceso.','material'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_recursos_didacticos WHERE nivel='Especial' AND area='Detección temprana' AND titulo='Instrumento de valoración pedagógica inicial');
INSERT INTO public.cat_recursos_didacticos (nivel, area, titulo, descripcion, tipo)
SELECT 'Especial','Detección temprana','Ficha de señales de alerta por edad','Guía de observación de los indicadores del desarrollo.','material'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_recursos_didacticos WHERE nivel='Especial' AND area='Detección temprana' AND titulo='Ficha de señales de alerta por edad');
INSERT INTO public.cat_recursos_didacticos (nivel, area, titulo, descripcion, tipo)
SELECT 'Especial','Detección temprana','Formato de trayectoria educativa','Sistematización del recorrido y los avances del estudiante.','material'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_recursos_didacticos WHERE nivel='Especial' AND area='Detección temprana' AND titulo='Formato de trayectoria educativa');
INSERT INTO public.cat_recursos_didacticos (nivel, area, titulo, descripcion, tipo)
SELECT 'Especial','Detección temprana','Formato de informe pedagógico','Comunicación de resultados y recomendaciones a la familia y al equipo.','material'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_recursos_didacticos WHERE nivel='Especial' AND area='Detección temprana' AND titulo='Formato de informe pedagógico');
INSERT INTO public.cat_recursos_didacticos (nivel, area, titulo, descripcion, tipo)
SELECT 'Especial','Detección temprana','Material de difusión para la comunidad','Afiches y trípticos para la detección temprana en el contexto.','material'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_recursos_didacticos WHERE nivel='Especial' AND area='Detección temprana' AND titulo='Material de difusión para la comunidad');
INSERT INTO public.cat_recursos_didacticos (nivel, area, titulo, descripcion, tipo)
SELECT 'Especial','Detección temprana','Registro de seguimiento periódico','Evidencias del avance para el reajuste del plan.','material'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_recursos_didacticos WHERE nivel='Especial' AND area='Detección temprana' AND titulo='Registro de seguimiento periódico');
INSERT INTO public.cat_recursos_didacticos (nivel, area, titulo, descripcion, tipo)
SELECT 'Especial','Orientación a la familia','Guía de pautas de estimulación en el hogar','Actividades sencillas para que la familia aplique en la vida cotidiana.','material'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_recursos_didacticos WHERE nivel='Especial' AND area='Orientación a la familia' AND titulo='Guía de pautas de estimulación en el hogar');
INSERT INTO public.cat_recursos_didacticos (nivel, area, titulo, descripcion, tipo)
SELECT 'Especial','Orientación a la familia','Material audiovisual de sensibilización','Videos y presentaciones para las sesiones con madres y padres.','material'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_recursos_didacticos WHERE nivel='Especial' AND area='Orientación a la familia' AND titulo='Material audiovisual de sensibilización');
INSERT INTO public.cat_recursos_didacticos (nivel, area, titulo, descripcion, tipo)
SELECT 'Especial','Orientación a la familia','Material reciclado para elaborar recursos','Insumos accesibles para que la familia elabore material educativo casero.','material'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_recursos_didacticos WHERE nivel='Especial' AND area='Orientación a la familia' AND titulo='Material reciclado para elaborar recursos');
INSERT INTO public.cat_recursos_didacticos (nivel, area, titulo, descripcion, tipo)
SELECT 'Especial','Orientación a la familia','Cartilla de derechos de las personas con discapacidad','Información sobre normativa y servicios disponibles.','material'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_recursos_didacticos WHERE nivel='Especial' AND area='Orientación a la familia' AND titulo='Cartilla de derechos de las personas con discapacidad');
INSERT INTO public.cat_recursos_didacticos (nivel, area, titulo, descripcion, tipo)
SELECT 'Especial','Orientación a la familia','Ficha de compromiso de acompañamiento familiar','Registro de los acuerdos asumidos por la familia.','material'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_recursos_didacticos WHERE nivel='Especial' AND area='Orientación a la familia' AND titulo='Ficha de compromiso de acompañamiento familiar');
INSERT INTO public.cat_recursos_didacticos (nivel, area, titulo, descripcion, tipo)
SELECT 'Especial','Orientación a la familia','Agenda visual de rutinas del hogar','Apoyo para la organización y la anticipación en casa.','material'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_recursos_didacticos WHERE nivel='Especial' AND area='Orientación a la familia' AND titulo='Agenda visual de rutinas del hogar');
INSERT INTO public.cat_recursos_didacticos (nivel, area, titulo, descripcion, tipo)
SELECT 'Especial','Autonomía y autodeterminación','Agenda visual y organizadores personales','Manejo del tiempo y organización de la vida cotidiana.','material'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_recursos_didacticos WHERE nivel='Especial' AND area='Autonomía y autodeterminación' AND titulo='Agenda visual y organizadores personales');
INSERT INTO public.cat_recursos_didacticos (nivel, area, titulo, descripcion, tipo)
SELECT 'Especial','Autonomía y autodeterminación','Dinero didáctico y material de compras','Práctica del manejo de dinero y del consumo responsable.','material'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_recursos_didacticos WHERE nivel='Especial' AND area='Autonomía y autodeterminación' AND titulo='Dinero didáctico y material de compras');
INSERT INTO public.cat_recursos_didacticos (nivel, area, titulo, descripcion, tipo)
SELECT 'Especial','Autonomía y autodeterminación','Material de higiene y autocuidado','Rutinas de cuidado personal con autonomía.','material'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_recursos_didacticos WHERE nivel='Especial' AND area='Autonomía y autodeterminación' AND titulo='Material de higiene y autocuidado');
INSERT INTO public.cat_recursos_didacticos (nivel, area, titulo, descripcion, tipo)
SELECT 'Especial','Autonomía y autodeterminación','Historias sociales de seguridad personal','Reconocimiento de riesgos y formas de pedir ayuda.','material'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_recursos_didacticos WHERE nivel='Especial' AND area='Autonomía y autodeterminación' AND titulo='Historias sociales de seguridad personal');
INSERT INTO public.cat_recursos_didacticos (nivel, area, titulo, descripcion, tipo)
SELECT 'Especial','Autonomía y autodeterminación','Utensilios de cocina y del hogar adaptados','Participación autónoma en las tareas del hogar.','material'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_recursos_didacticos WHERE nivel='Especial' AND area='Autonomía y autodeterminación' AND titulo='Utensilios de cocina y del hogar adaptados');
INSERT INTO public.cat_recursos_didacticos (nivel, area, titulo, descripcion, tipo)
SELECT 'Especial','Autonomía y autodeterminación','Material de apoyo para la toma de decisiones','Tableros de elección y apoyos de comunicación accesibles.','material'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_recursos_didacticos WHERE nivel='Especial' AND area='Autonomía y autodeterminación' AND titulo='Material de apoyo para la toma de decisiones');
INSERT INTO public.cat_recursos_didacticos (nivel, area, titulo, descripcion, tipo)
SELECT 'Especial','Habilidades sociales y vida en comunidad','Historias sociales y guiones de interacción','Aprendizaje de habilidades sociales en contextos reales.','material'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_recursos_didacticos WHERE nivel='Especial' AND area='Habilidades sociales y vida en comunidad' AND titulo='Historias sociales y guiones de interacción');
INSERT INTO public.cat_recursos_didacticos (nivel, area, titulo, descripcion, tipo)
SELECT 'Especial','Habilidades sociales y vida en comunidad','Pictogramas de emociones','Reconocimiento y regulación emocional.','material'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_recursos_didacticos WHERE nivel='Especial' AND area='Habilidades sociales y vida en comunidad' AND titulo='Pictogramas de emociones');
INSERT INTO public.cat_recursos_didacticos (nivel, area, titulo, descripcion, tipo)
SELECT 'Especial','Habilidades sociales y vida en comunidad','Material de educación afectiva y sexualidad','Orientación desde el respeto y el autocuidado.','material'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_recursos_didacticos WHERE nivel='Especial' AND area='Habilidades sociales y vida en comunidad' AND titulo='Material de educación afectiva y sexualidad');
INSERT INTO public.cat_recursos_didacticos (nivel, area, titulo, descripcion, tipo)
SELECT 'Especial','Habilidades sociales y vida en comunidad','Cartilla de derechos y deberes ciudadanos','Ejercicio de la ciudadanía y la participación.','material'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_recursos_didacticos WHERE nivel='Especial' AND area='Habilidades sociales y vida en comunidad' AND titulo='Cartilla de derechos y deberes ciudadanos');
INSERT INTO public.cat_recursos_didacticos (nivel, area, titulo, descripcion, tipo)
SELECT 'Especial','Habilidades sociales y vida en comunidad','Material deportivo y recreativo','Uso del tiempo libre y participación comunitaria.','material'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_recursos_didacticos WHERE nivel='Especial' AND area='Habilidades sociales y vida en comunidad' AND titulo='Material deportivo y recreativo');
INSERT INTO public.cat_recursos_didacticos (nivel, area, titulo, descripcion, tipo)
SELECT 'Especial','Habilidades sociales y vida en comunidad','Juegos cooperativos','Convivencia y resolución pacífica de conflictos.','material'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_recursos_didacticos WHERE nivel='Especial' AND area='Habilidades sociales y vida en comunidad' AND titulo='Juegos cooperativos');
INSERT INTO public.cat_recursos_didacticos (nivel, area, titulo, descripcion, tipo)
SELECT 'Especial','Aprestamiento sociolaboral','Implementos de protección personal','Seguridad e higiene en el espacio laboral.','material'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_recursos_didacticos WHERE nivel='Especial' AND area='Aprestamiento sociolaboral' AND titulo='Implementos de protección personal');
INSERT INTO public.cat_recursos_didacticos (nivel, area, titulo, descripcion, tipo)
SELECT 'Especial','Aprestamiento sociolaboral','Herramientas y materiales ocupacionales','Ejecución de tareas ocupacionales reales.','material'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_recursos_didacticos WHERE nivel='Especial' AND area='Aprestamiento sociolaboral' AND titulo='Herramientas y materiales ocupacionales');
INSERT INTO public.cat_recursos_didacticos (nivel, area, titulo, descripcion, tipo)
SELECT 'Especial','Aprestamiento sociolaboral','Tablero de tareas y secuencias visuales','Apoyo para el cumplimiento de instrucciones.','material'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_recursos_didacticos WHERE nivel='Especial' AND area='Aprestamiento sociolaboral' AND titulo='Tablero de tareas y secuencias visuales');
INSERT INTO public.cat_recursos_didacticos (nivel, area, titulo, descripcion, tipo)
SELECT 'Especial','Aprestamiento sociolaboral','Registro de asistencia y desempeño','Seguimiento de los hábitos laborales.','material'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_recursos_didacticos WHERE nivel='Especial' AND area='Aprestamiento sociolaboral' AND titulo='Registro de asistencia y desempeño');
INSERT INTO public.cat_recursos_didacticos (nivel, area, titulo, descripcion, tipo)
SELECT 'Especial','Aprestamiento sociolaboral','Formatos de trámites y documentación','Apoyo en los trámites para la inclusión laboral.','material'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_recursos_didacticos WHERE nivel='Especial' AND area='Aprestamiento sociolaboral' AND titulo='Formatos de trámites y documentación');
INSERT INTO public.cat_recursos_didacticos (nivel, area, titulo, descripcion, tipo)
SELECT 'Especial','Aprestamiento sociolaboral','Convenios y fichas de pasantía','Organización de las prácticas en entornos reales.','material'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_recursos_didacticos WHERE nivel='Especial' AND area='Aprestamiento sociolaboral' AND titulo='Convenios y fichas de pasantía');
INSERT INTO public.cat_recursos_didacticos (nivel, area, titulo, descripcion, tipo)
SELECT 'Especial','Incorporación productiva sociofamiliar','Insumos de la actividad productiva familiar','Materiales para la producción en el contexto familiar.','material'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_recursos_didacticos WHERE nivel='Especial' AND area='Incorporación productiva sociofamiliar' AND titulo='Insumos de la actividad productiva familiar');
INSERT INTO public.cat_recursos_didacticos (nivel, area, titulo, descripcion, tipo)
SELECT 'Especial','Incorporación productiva sociofamiliar','Planilla de costos e ingresos','Cálculo básico de costos, precios e ingresos.','material'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_recursos_didacticos WHERE nivel='Especial' AND area='Incorporación productiva sociofamiliar' AND titulo='Planilla de costos e ingresos');
INSERT INTO public.cat_recursos_didacticos (nivel, area, titulo, descripcion, tipo)
SELECT 'Especial','Incorporación productiva sociofamiliar','Material de promoción y etiquetado','Presentación de los productos para su venta.','material'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_recursos_didacticos WHERE nivel='Especial' AND area='Incorporación productiva sociofamiliar' AND titulo='Material de promoción y etiquetado');
INSERT INTO public.cat_recursos_didacticos (nivel, area, titulo, descripcion, tipo)
SELECT 'Especial','Incorporación productiva sociofamiliar','Stand y material de feria','Participación en ferias y espacios de comercialización.','material'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_recursos_didacticos WHERE nivel='Especial' AND area='Incorporación productiva sociofamiliar' AND titulo='Stand y material de feria');
INSERT INTO public.cat_recursos_didacticos (nivel, area, titulo, descripcion, tipo)
SELECT 'Especial','Incorporación productiva sociofamiliar','Guía de emprendimiento sociofamiliar','Diseño y organización del emprendimiento con la familia.','material'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_recursos_didacticos WHERE nivel='Especial' AND area='Incorporación productiva sociofamiliar' AND titulo='Guía de emprendimiento sociofamiliar');
INSERT INTO public.cat_recursos_didacticos (nivel, area, titulo, descripcion, tipo)
SELECT 'Especial','Incorporación productiva sociofamiliar','Directorio de redes de apoyo','Vinculación con instituciones que apoyan emprendimientos.','material'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_recursos_didacticos WHERE nivel='Especial' AND area='Incorporación productiva sociofamiliar' AND titulo='Directorio de redes de apoyo');

-- Criterios de evaluación (Ser/Saber/Hacer) por componente/eje
INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto)
SELECT 'Especial','Atención temprana','SER','Participa con agrado y confianza en las actividades de estimulación.'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE nivel='Especial' AND area='Atención temprana' AND dimension='SER' AND texto='Participa con agrado y confianza en las actividades de estimulación.');
INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto)
SELECT 'Especial','Atención temprana','SER','Establece vínculos afectivos seguros con el maestro y su familia.'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE nivel='Especial' AND area='Atención temprana' AND dimension='SER' AND texto='Establece vínculos afectivos seguros con el maestro y su familia.');
INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto)
SELECT 'Especial','Atención temprana','SABER','Reconoce objetos, personas y rutinas de su entorno inmediato.'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE nivel='Especial' AND area='Atención temprana' AND dimension='SABER' AND texto='Reconoce objetos, personas y rutinas de su entorno inmediato.');
INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto)
SELECT 'Especial','Atención temprana','SABER','Comprende consignas y mensajes sencillos apoyados en gestos e imágenes.'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE nivel='Especial' AND area='Atención temprana' AND dimension='SABER' AND texto='Comprende consignas y mensajes sencillos apoyados en gestos e imágenes.');
INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto)
SELECT 'Especial','Atención temprana','HACER','Realiza los desplazamientos y movimientos propios de su nivel de desarrollo.'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE nivel='Especial' AND area='Atención temprana' AND dimension='HACER' AND texto='Realiza los desplazamientos y movimientos propios de su nivel de desarrollo.');
INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto)
SELECT 'Especial','Atención temprana','HACER','Expresa sus necesidades mediante gestos, sonidos, signos o palabras.'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE nivel='Especial' AND area='Atención temprana' AND dimension='HACER' AND texto='Expresa sus necesidades mediante gestos, sonidos, signos o palabras.');
INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto)
SELECT 'Especial','Detección temprana','SER','Se muestra receptivo durante los procesos de valoración pedagógica.'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE nivel='Especial' AND area='Detección temprana' AND dimension='SER' AND texto='Se muestra receptivo durante los procesos de valoración pedagógica.');
INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto)
SELECT 'Especial','Detección temprana','SER','La familia participa con apertura en el proceso de detección.'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE nivel='Especial' AND area='Detección temprana' AND dimension='SER' AND texto='La familia participa con apertura en el proceso de detección.');
INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto)
SELECT 'Especial','Detección temprana','SABER','El equipo identifica las señales de alerta y las necesidades de apoyo.'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE nivel='Especial' AND area='Detección temprana' AND dimension='SABER' AND texto='El equipo identifica las señales de alerta y las necesidades de apoyo.');
INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto)
SELECT 'Especial','Detección temprana','SABER','Se comprende el nivel de desarrollo alcanzado en cada área.'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE nivel='Especial' AND area='Detección temprana' AND dimension='SABER' AND texto='Se comprende el nivel de desarrollo alcanzado en cada área.');
INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto)
SELECT 'Especial','Detección temprana','HACER','Se registra y actualiza la trayectoria educativa con evidencias.'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE nivel='Especial' AND area='Detección temprana' AND dimension='HACER' AND texto='Se registra y actualiza la trayectoria educativa con evidencias.');
INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto)
SELECT 'Especial','Detección temprana','HACER','Se elabora el informe pedagógico con recomendaciones pertinentes.'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE nivel='Especial' AND area='Detección temprana' AND dimension='HACER' AND texto='Se elabora el informe pedagógico con recomendaciones pertinentes.');
INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto)
SELECT 'Especial','Orientación a la familia','SER','La familia asume con compromiso su rol educativo y de acompañamiento.'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE nivel='Especial' AND area='Orientación a la familia' AND dimension='SER' AND texto='La familia asume con compromiso su rol educativo y de acompañamiento.');
INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto)
SELECT 'Especial','Orientación a la familia','SER','La familia acepta y valora las capacidades de su hija o hijo.'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE nivel='Especial' AND area='Orientación a la familia' AND dimension='SER' AND texto='La familia acepta y valora las capacidades de su hija o hijo.');
INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto)
SELECT 'Especial','Orientación a la familia','SABER','La familia comprende las pautas de estimulación y las rutinas propuestas.'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE nivel='Especial' AND area='Orientación a la familia' AND dimension='SABER' AND texto='La familia comprende las pautas de estimulación y las rutinas propuestas.');
INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto)
SELECT 'Especial','Orientación a la familia','SABER','La familia conoce los derechos y servicios disponibles.'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE nivel='Especial' AND area='Orientación a la familia' AND dimension='SABER' AND texto='La familia conoce los derechos y servicios disponibles.');
INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto)
SELECT 'Especial','Orientación a la familia','HACER','La familia aplica en el hogar las pautas y actividades orientadas.'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE nivel='Especial' AND area='Orientación a la familia' AND dimension='HACER' AND texto='La familia aplica en el hogar las pautas y actividades orientadas.');
INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto)
SELECT 'Especial','Orientación a la familia','HACER','La familia elabora y utiliza material educativo con recursos del contexto.'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE nivel='Especial' AND area='Orientación a la familia' AND dimension='HACER' AND texto='La familia elabora y utiliza material educativo con recursos del contexto.');
INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto)
SELECT 'Especial','Autonomía y autodeterminación','SER','Demuestra confianza y seguridad al decidir sobre su vida cotidiana.'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE nivel='Especial' AND area='Autonomía y autodeterminación' AND dimension='SER' AND texto='Demuestra confianza y seguridad al decidir sobre su vida cotidiana.');
INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto)
SELECT 'Especial','Autonomía y autodeterminación','SER','Asume con responsabilidad el cuidado de sí mismo.'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE nivel='Especial' AND area='Autonomía y autodeterminación' AND dimension='SER' AND texto='Asume con responsabilidad el cuidado de sí mismo.');
INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto)
SELECT 'Especial','Autonomía y autodeterminación','SABER','Reconoce las situaciones de riesgo y las formas de pedir ayuda.'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE nivel='Especial' AND area='Autonomía y autodeterminación' AND dimension='SABER' AND texto='Reconoce las situaciones de riesgo y las formas de pedir ayuda.');
INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto)
SELECT 'Especial','Autonomía y autodeterminación','SABER','Comprende el valor del dinero y el consumo responsable.'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE nivel='Especial' AND area='Autonomía y autodeterminación' AND dimension='SABER' AND texto='Comprende el valor del dinero y el consumo responsable.');
INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto)
SELECT 'Especial','Autonomía y autodeterminación','HACER','Realiza con autonomía las actividades de cuidado personal y del hogar.'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE nivel='Especial' AND area='Autonomía y autodeterminación' AND dimension='HACER' AND texto='Realiza con autonomía las actividades de cuidado personal y del hogar.');
INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto)
SELECT 'Especial','Autonomía y autodeterminación','HACER','Utiliza los servicios de la comunidad con apoyos cada vez menores.'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE nivel='Especial' AND area='Autonomía y autodeterminación' AND dimension='HACER' AND texto='Utiliza los servicios de la comunidad con apoyos cada vez menores.');
INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto)
SELECT 'Especial','Habilidades sociales y vida en comunidad','SER','Practica el respeto y la empatía en sus relaciones interpersonales.'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE nivel='Especial' AND area='Habilidades sociales y vida en comunidad' AND dimension='SER' AND texto='Practica el respeto y la empatía en sus relaciones interpersonales.');
INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto)
SELECT 'Especial','Habilidades sociales y vida en comunidad','SER','Participa con agrado en la vida social y comunitaria.'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE nivel='Especial' AND area='Habilidades sociales y vida en comunidad' AND dimension='SER' AND texto='Participa con agrado en la vida social y comunitaria.');
INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto)
SELECT 'Especial','Habilidades sociales y vida en comunidad','SABER','Comprende sus derechos y deberes como ciudadana o ciudadano.'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE nivel='Especial' AND area='Habilidades sociales y vida en comunidad' AND dimension='SABER' AND texto='Comprende sus derechos y deberes como ciudadana o ciudadano.');
INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto)
SELECT 'Especial','Habilidades sociales y vida en comunidad','SABER','Reconoce las formas adecuadas de expresar afecto y desacuerdo.'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE nivel='Especial' AND area='Habilidades sociales y vida en comunidad' AND dimension='SABER' AND texto='Reconoce las formas adecuadas de expresar afecto y desacuerdo.');
INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto)
SELECT 'Especial','Habilidades sociales y vida en comunidad','HACER','Resuelve conflictos de manera pacífica y dialogada.'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE nivel='Especial' AND area='Habilidades sociales y vida en comunidad' AND dimension='HACER' AND texto='Resuelve conflictos de manera pacífica y dialogada.');
INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto)
SELECT 'Especial','Habilidades sociales y vida en comunidad','HACER','Participa en actividades recreativas, deportivas y culturales de su comunidad.'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE nivel='Especial' AND area='Habilidades sociales y vida en comunidad' AND dimension='HACER' AND texto='Participa en actividades recreativas, deportivas y culturales de su comunidad.');
INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto)
SELECT 'Especial','Aprestamiento sociolaboral','SER','Asume con responsabilidad y puntualidad sus compromisos laborales.'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE nivel='Especial' AND area='Aprestamiento sociolaboral' AND dimension='SER' AND texto='Asume con responsabilidad y puntualidad sus compromisos laborales.');
INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto)
SELECT 'Especial','Aprestamiento sociolaboral','SER','Muestra disposición para trabajar en equipo y aceptar indicaciones.'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE nivel='Especial' AND area='Aprestamiento sociolaboral' AND dimension='SER' AND texto='Muestra disposición para trabajar en equipo y aceptar indicaciones.');
INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto)
SELECT 'Especial','Aprestamiento sociolaboral','SABER','Comprende las normas de seguridad e higiene del espacio laboral.'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE nivel='Especial' AND area='Aprestamiento sociolaboral' AND dimension='SABER' AND texto='Comprende las normas de seguridad e higiene del espacio laboral.');
INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto)
SELECT 'Especial','Aprestamiento sociolaboral','SABER','Reconoce las tareas y los tiempos de la ocupación que desempeña.'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE nivel='Especial' AND area='Aprestamiento sociolaboral' AND dimension='SABER' AND texto='Reconoce las tareas y los tiempos de la ocupación que desempeña.');
INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto)
SELECT 'Especial','Aprestamiento sociolaboral','HACER','Ejecuta tareas ocupacionales con el nivel de apoyo requerido.'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE nivel='Especial' AND area='Aprestamiento sociolaboral' AND dimension='HACER' AND texto='Ejecuta tareas ocupacionales con el nivel de apoyo requerido.');
INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto)
SELECT 'Especial','Aprestamiento sociolaboral','HACER','Participa en prácticas o pasantías en entornos laborales reales.'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE nivel='Especial' AND area='Aprestamiento sociolaboral' AND dimension='HACER' AND texto='Participa en prácticas o pasantías en entornos laborales reales.');
INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto)
SELECT 'Especial','Incorporación productiva sociofamiliar','SER','Valora su aporte a la economía familiar y comunitaria.'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE nivel='Especial' AND area='Incorporación productiva sociofamiliar' AND dimension='SER' AND texto='Valora su aporte a la economía familiar y comunitaria.');
INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto)
SELECT 'Especial','Incorporación productiva sociofamiliar','SER','Muestra iniciativa y perseverancia en la actividad productiva.'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE nivel='Especial' AND area='Incorporación productiva sociofamiliar' AND dimension='SER' AND texto='Muestra iniciativa y perseverancia en la actividad productiva.');
INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto)
SELECT 'Especial','Incorporación productiva sociofamiliar','SABER','Comprende las nociones básicas de costo, precio e ingreso.'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE nivel='Especial' AND area='Incorporación productiva sociofamiliar' AND dimension='SABER' AND texto='Comprende las nociones básicas de costo, precio e ingreso.');
INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto)
SELECT 'Especial','Incorporación productiva sociofamiliar','SABER','Reconoce las actividades productivas de su familia y su contexto.'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE nivel='Especial' AND area='Incorporación productiva sociofamiliar' AND dimension='SABER' AND texto='Reconoce las actividades productivas de su familia y su contexto.');
INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto)
SELECT 'Especial','Incorporación productiva sociofamiliar','HACER','Elabora productos aprovechando los recursos del contexto familiar.'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE nivel='Especial' AND area='Incorporación productiva sociofamiliar' AND dimension='HACER' AND texto='Elabora productos aprovechando los recursos del contexto familiar.');
INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto)
SELECT 'Especial','Incorporación productiva sociofamiliar','HACER','Participa en la comercialización de los productos en ferias y espacios locales.'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE nivel='Especial' AND area='Incorporación productiva sociofamiliar' AND dimension='HACER' AND texto='Participa en la comercialización de los productos en ferias y espacios locales.');
