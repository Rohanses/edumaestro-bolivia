-- EDUCACIÓN ESPECIAL · Discapacidad Física Motora — banco del PDC
-- Semestralizado (parrilla de 5 columnas: contenidos · orientaciones
-- metodológicas · recursos · criterios · resultados).
-- Fuente: Programa de Atención Integral a Estudiantes con Discapacidad Física
-- Motora 2023 (RM 1040/2022) + Guía Metodológica 2026 (secc. 1.5).
-- cat_contenidos: grado='Único', eje_articulador = PROGRAMA (Atención Educativa
-- Temprana · Aprestamiento a Procesos Educativos); semana_sugerida 1-2 = 1er
-- semestre y 3-4 = 2° (el autocompletador filtra por eje + semestre).
-- descripcion = orientaciones metodológicas → columna «Estrategias».
-- cat_recursos_didacticos (materiales) y cat_criterios_evaluacion (Ser/Saber/
-- Hacer) por ÁREA, nivel='Especial'. Idempotente.

INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador)
SELECT 'Especial','Motricidad y Psicomotricidad','Único',1,'Control postural y manejo del tono muscular','Se trabaja el posicionamiento adecuado del cuerpo mediante técnicas de manejo y posturas inhibitorias del tono anormal, con el uso de cuñas, rodillos y sillas adaptadas. El maestro y la familia aplican pautas de manejo postural en las rutinas diarias.',1,4,'Atención Educativa Temprana'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_contenidos WHERE nivel='Especial' AND area='Motricidad y Psicomotricidad' AND grado='Único' AND eje_articulador='Atención Educativa Temprana' AND titulo='Control postural y manejo del tono muscular');
INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador)
SELECT 'Especial','Motricidad y Psicomotricidad','Único',1,'Control cefálico y sedestación con apoyos','Actividades de estimulación del sostén de cabeza y del tronco en distintas posiciones, con apoyos graduales que se retiran progresivamente. Se busca la mayor alineación y estabilidad posible según la remanencia funcional del estudiante.',1,4,'Atención Educativa Temprana'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_contenidos WHERE nivel='Especial' AND area='Motricidad y Psicomotricidad' AND grado='Único' AND eje_articulador='Atención Educativa Temprana' AND titulo='Control cefálico y sedestación con apoyos');
INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador)
SELECT 'Especial','Motricidad y Psicomotricidad','Único',1,'Estimulación del esquema corporal','Reconocimiento y vivencia de las partes del cuerpo a través del tacto, el movimiento asistido y el juego frente al espejo. Se integran las sensaciones propioceptivas para construir la imagen corporal.',2,4,'Atención Educativa Temprana'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_contenidos WHERE nivel='Especial' AND area='Motricidad y Psicomotricidad' AND grado='Único' AND eje_articulador='Atención Educativa Temprana' AND titulo='Estimulación del esquema corporal');
INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador)
SELECT 'Especial','Motricidad y Psicomotricidad','Único',1,'Motricidad gruesa: volteo, arrastre y desplazamiento asistido','Facilitación de patrones de movimiento como el volteo, el arrastre y el gateo con ayuda del maestro y de material como colchonetas y planos inclinados. Se estimula el desplazamiento autónomo dentro de las posibilidades del estudiante.',2,4,'Atención Educativa Temprana'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_contenidos WHERE nivel='Especial' AND area='Motricidad y Psicomotricidad' AND grado='Único' AND eje_articulador='Atención Educativa Temprana' AND titulo='Motricidad gruesa: volteo, arrastre y desplazamiento asistido');
INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador)
SELECT 'Especial','Motricidad y Psicomotricidad','Único',1,'Motricidad fina: prensión y manipulación con adaptaciones','Ejercicios de alcance, agarre y suelta de objetos con adaptadores de prensión y engrosadores. Se gradúa la dificultad desde objetos grandes y livianos hacia otros más pequeños según el avance.',3,4,'Atención Educativa Temprana'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_contenidos WHERE nivel='Especial' AND area='Motricidad y Psicomotricidad' AND grado='Único' AND eje_articulador='Atención Educativa Temprana' AND titulo='Motricidad fina: prensión y manipulación con adaptaciones');
INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador)
SELECT 'Especial','Motricidad y Psicomotricidad','Único',1,'Coordinación óculo-manual','Actividades de seguimiento visual y de dirección de la mano hacia el objeto, con encajes, ensartes y juegos de puntería adaptados. Se fortalece la integración entre la visión y el movimiento manual.',3,4,'Atención Educativa Temprana'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_contenidos WHERE nivel='Especial' AND area='Motricidad y Psicomotricidad' AND grado='Único' AND eje_articulador='Atención Educativa Temprana' AND titulo='Coordinación óculo-manual');
INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador)
SELECT 'Especial','Motricidad y Psicomotricidad','Único',1,'Reacciones de enderezamiento y equilibrio','Estimulación de las respuestas automáticas de enderezamiento y equilibrio en sedestación y bipedestación con apoyos, sobre superficies estables e inestables. Se realiza siempre con seguridad y acompañamiento.',4,4,'Atención Educativa Temprana'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_contenidos WHERE nivel='Especial' AND area='Motricidad y Psicomotricidad' AND grado='Único' AND eje_articulador='Atención Educativa Temprana' AND titulo='Reacciones de enderezamiento y equilibrio');
INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador)
SELECT 'Especial','Motricidad y Psicomotricidad','Único',1,'Integración sensoriomotriz y estimulación vestibular','Experiencias de balanceo, giro y cambios de posición controlados que estimulan el sistema vestibular y la integración de las sensaciones. Se observa la tolerancia del estudiante y se regula la intensidad.',4,4,'Atención Educativa Temprana'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_contenidos WHERE nivel='Especial' AND area='Motricidad y Psicomotricidad' AND grado='Único' AND eje_articulador='Atención Educativa Temprana' AND titulo='Integración sensoriomotriz y estimulación vestibular');
INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador)
SELECT 'Especial','Comunicación, Lenguaje y SAACs','Único',1,'Intención comunicativa y contacto visual','Se favorece la mirada dirigida y la intención de comunicar mediante la respuesta contingente del adulto a los gestos, sonidos y expresiones del niño. Se crean rutinas comunicativas predecibles.',1,4,'Atención Educativa Temprana'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_contenidos WHERE nivel='Especial' AND area='Comunicación, Lenguaje y SAACs' AND grado='Único' AND eje_articulador='Atención Educativa Temprana' AND titulo='Intención comunicativa y contacto visual');
INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador)
SELECT 'Especial','Comunicación, Lenguaje y SAACs','Único',1,'Causa-efecto comunicativa con estímulos','Actividades con juguetes de causa-efecto y pulsadores para que el estudiante descubra que su acción produce una respuesta. Es la base para el uso posterior de comunicadores y SAACs.',1,4,'Atención Educativa Temprana'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_contenidos WHERE nivel='Especial' AND area='Comunicación, Lenguaje y SAACs' AND grado='Único' AND eje_articulador='Atención Educativa Temprana' AND titulo='Causa-efecto comunicativa con estímulos');
INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador)
SELECT 'Especial','Comunicación, Lenguaje y SAACs','Único',1,'Comprensión de órdenes sencillas y rutinas','Trabajo de la comprensión de consignas simples apoyadas en gestos, objetos y anticipación de las rutinas diarias. Se refuerza con la constancia y la repetición significativa.',2,4,'Atención Educativa Temprana'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_contenidos WHERE nivel='Especial' AND area='Comunicación, Lenguaje y SAACs' AND grado='Único' AND eje_articulador='Atención Educativa Temprana' AND titulo='Comprensión de órdenes sencillas y rutinas');
INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador)
SELECT 'Especial','Comunicación, Lenguaje y SAACs','Único',1,'Estimulación de las funciones orofaciales','Ejercicios de estimulación de labios, lengua y mejillas y de las praxias prealimentarias, coordinados con el equipo de fonoaudiología y fisioterapia. Se cuida la postura durante la alimentación.',2,4,'Atención Educativa Temprana'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_contenidos WHERE nivel='Especial' AND area='Comunicación, Lenguaje y SAACs' AND grado='Único' AND eje_articulador='Atención Educativa Temprana' AND titulo='Estimulación de las funciones orofaciales');
INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador)
SELECT 'Especial','Comunicación, Lenguaje y SAACs','Único',1,'Introducción a los SAACs con objetos reales e imágenes','Presentación de sistemas aumentativos y alternativos de comunicación partiendo de objetos reales, fotografías y pictogramas asociados a necesidades cotidianas. El sistema se elige según las capacidades del estudiante.',3,4,'Atención Educativa Temprana'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_contenidos WHERE nivel='Especial' AND area='Comunicación, Lenguaje y SAACs' AND grado='Único' AND eje_articulador='Atención Educativa Temprana' AND titulo='Introducción a los SAACs con objetos reales e imágenes');
INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador)
SELECT 'Especial','Comunicación, Lenguaje y SAACs','Único',1,'Comunicación por señalización y gestos','Desarrollo de gestos naturales, señalización y signos sencillos para expresar peticiones y afectos. Se acompaña siempre de la palabra hablada y del apoyo visual.',3,4,'Atención Educativa Temprana'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_contenidos WHERE nivel='Especial' AND area='Comunicación, Lenguaje y SAACs' AND grado='Único' AND eje_articulador='Atención Educativa Temprana' AND titulo='Comunicación por señalización y gestos');
INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador)
SELECT 'Especial','Comunicación, Lenguaje y SAACs','Único',1,'Vocabulario básico funcional con pictogramas','Incorporación de un vocabulario nuclear de pictogramas ligados a personas, alimentos, juegos y necesidades básicas. Se usa de forma consistente en el hogar y en el aula.',4,4,'Atención Educativa Temprana'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_contenidos WHERE nivel='Especial' AND area='Comunicación, Lenguaje y SAACs' AND grado='Único' AND eje_articulador='Atención Educativa Temprana' AND titulo='Vocabulario básico funcional con pictogramas');
INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador)
SELECT 'Especial','Comunicación, Lenguaje y SAACs','Único',1,'Toma de turnos e interacción comunicativa','Juegos de dar y recibir, esperar el turno e imitar, que estructuran la reciprocidad comunicativa. Se aprovechan las rutinas de juego y de cuidado.',4,4,'Atención Educativa Temprana'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_contenidos WHERE nivel='Especial' AND area='Comunicación, Lenguaje y SAACs' AND grado='Único' AND eje_articulador='Atención Educativa Temprana' AND titulo='Toma de turnos e interacción comunicativa');
INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador)
SELECT 'Especial','Desarrollo Cognitivo','Único',1,'Atención y fijación de la mirada en estímulos','Actividades para captar y sostener la atención mediante estímulos visuales, auditivos y táctiles contrastantes. Se aumenta gradualmente el tiempo de atención en la tarea.',1,4,'Atención Educativa Temprana'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_contenidos WHERE nivel='Especial' AND area='Desarrollo Cognitivo' AND grado='Único' AND eje_articulador='Atención Educativa Temprana' AND titulo='Atención y fijación de la mirada en estímulos');
INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador)
SELECT 'Especial','Desarrollo Cognitivo','Único',1,'Permanencia del objeto','Juegos de aparecer y desaparecer objetos para consolidar la noción de que las cosas siguen existiendo aunque no se vean. Se apoya con material llamativo y accesible.',1,4,'Atención Educativa Temprana'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_contenidos WHERE nivel='Especial' AND area='Desarrollo Cognitivo' AND grado='Único' AND eje_articulador='Atención Educativa Temprana' AND titulo='Permanencia del objeto');
INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador)
SELECT 'Especial','Desarrollo Cognitivo','Único',1,'Exploración sensorial y reconocimiento de objetos','Exploración multisensorial de objetos por su textura, sonido, forma y temperatura para conocer el entorno. Se adaptan los objetos para que el estudiante pueda manipularlos.',2,4,'Atención Educativa Temprana'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_contenidos WHERE nivel='Especial' AND area='Desarrollo Cognitivo' AND grado='Único' AND eje_articulador='Atención Educativa Temprana' AND titulo='Exploración sensorial y reconocimiento de objetos');
INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador)
SELECT 'Especial','Desarrollo Cognitivo','Único',1,'Anticipación de rutinas y secuencias','Uso de señales y objetos de referencia para anticipar lo que sucederá, favoreciendo la organización mental del tiempo. Se mantienen rutinas estables y predecibles.',2,4,'Atención Educativa Temprana'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_contenidos WHERE nivel='Especial' AND area='Desarrollo Cognitivo' AND grado='Único' AND eje_articulador='Atención Educativa Temprana' AND titulo='Anticipación de rutinas y secuencias');
INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador)
SELECT 'Especial','Desarrollo Cognitivo','Único',1,'Memoria de reconocimiento','Actividades de reconocer personas, objetos y lugares familiares, y de encontrar el objeto escondido entre pocos elementos. Se parte de lo concreto y cercano.',3,4,'Atención Educativa Temprana'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_contenidos WHERE nivel='Especial' AND area='Desarrollo Cognitivo' AND grado='Único' AND eje_articulador='Atención Educativa Temprana' AND titulo='Memoria de reconocimiento');
INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador)
SELECT 'Especial','Desarrollo Cognitivo','Único',1,'Relación de objetos por uso y función','Emparejamiento de objetos con su función (cuchara-comer, vaso-beber) mediante juego y situaciones reales. Se favorece la comprensión del entorno cotidiano.',3,4,'Atención Educativa Temprana'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_contenidos WHERE nivel='Especial' AND area='Desarrollo Cognitivo' AND grado='Único' AND eje_articulador='Atención Educativa Temprana' AND titulo='Relación de objetos por uso y función');
INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador)
SELECT 'Especial','Desarrollo Cognitivo','Único',1,'Nociones básicas de forma, color y tamaño','Exploración y emparejamiento de objetos según forma, color y tamaño con material adaptado y contrastado. Se trabaja de lo concreto a lo representacional.',4,4,'Atención Educativa Temprana'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_contenidos WHERE nivel='Especial' AND area='Desarrollo Cognitivo' AND grado='Único' AND eje_articulador='Atención Educativa Temprana' AND titulo='Nociones básicas de forma, color y tamaño');
INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador)
SELECT 'Especial','Desarrollo Cognitivo','Único',1,'Resolución de problemas sencillos con apoyo','Situaciones en las que el estudiante debe alcanzar un objeto, activar un mecanismo o pedir ayuda para lograr un fin. Se ofrece el apoyo justo para que resuelva con éxito.',4,4,'Atención Educativa Temprana'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_contenidos WHERE nivel='Especial' AND area='Desarrollo Cognitivo' AND grado='Único' AND eje_articulador='Atención Educativa Temprana' AND titulo='Resolución de problemas sencillos con apoyo');
INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador)
SELECT 'Especial','Socioafectiva y Autonomía Personal','Único',1,'Vínculo afectivo y apego seguro','Se fortalece el vínculo con la familia y el maestro mediante el contacto, la voz cálida y la respuesta sensible a las necesidades del niño. El apego seguro es la base del desarrollo integral.',1,4,'Atención Educativa Temprana'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_contenidos WHERE nivel='Especial' AND area='Socioafectiva y Autonomía Personal' AND grado='Único' AND eje_articulador='Atención Educativa Temprana' AND titulo='Vínculo afectivo y apego seguro');
INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador)
SELECT 'Especial','Socioafectiva y Autonomía Personal','Único',1,'Regulación emocional con acompañamiento','Acompañamiento en la calma ante el malestar mediante el contacto físico, la voz y ambientes tranquilos. Se enseñan poco a poco estrategias sencillas de autorregulación.',1,4,'Atención Educativa Temprana'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_contenidos WHERE nivel='Especial' AND area='Socioafectiva y Autonomía Personal' AND grado='Único' AND eje_articulador='Atención Educativa Temprana' AND titulo='Regulación emocional con acompañamiento');
INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador)
SELECT 'Especial','Socioafectiva y Autonomía Personal','Único',1,'Reconocimiento de sí mismo y del cuidador','Actividades frente al espejo y de reconocimiento de las personas significativas que rodean al niño. Se refuerza la identidad y la seguridad afectiva.',2,4,'Atención Educativa Temprana'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_contenidos WHERE nivel='Especial' AND area='Socioafectiva y Autonomía Personal' AND grado='Único' AND eje_articulador='Atención Educativa Temprana' AND titulo='Reconocimiento de sí mismo y del cuidador');
INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador)
SELECT 'Especial','Socioafectiva y Autonomía Personal','Único',1,'Interacción social temprana y juego compartido','Juegos sociales de imitación, cosquillas y canciones que promueven el disfrute y la reciprocidad. Se aprovechan los momentos de cuidado para interactuar.',2,4,'Atención Educativa Temprana'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_contenidos WHERE nivel='Especial' AND area='Socioafectiva y Autonomía Personal' AND grado='Único' AND eje_articulador='Atención Educativa Temprana' AND titulo='Interacción social temprana y juego compartido');
INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador)
SELECT 'Especial','Socioafectiva y Autonomía Personal','Único',1,'Autonomía en la alimentación con ayudas técnicas','Participación activa del estudiante en la alimentación usando cubiertos ergonómicos, vasos adaptados y una postura adecuada y segura. Se avanza según su tolerancia y control motor.',3,4,'Atención Educativa Temprana'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_contenidos WHERE nivel='Especial' AND area='Socioafectiva y Autonomía Personal' AND grado='Único' AND eje_articulador='Atención Educativa Temprana' AND titulo='Autonomía en la alimentación con ayudas técnicas');
INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador)
SELECT 'Especial','Socioafectiva y Autonomía Personal','Único',1,'Participación en el vestido y la higiene','Colaboración progresiva en el vestido y la higiene, ofreciendo las ayudas técnicas y el tiempo necesarios. Se valora cada pequeño logro de autonomía.',3,4,'Atención Educativa Temprana'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_contenidos WHERE nivel='Especial' AND area='Socioafectiva y Autonomía Personal' AND grado='Único' AND eje_articulador='Atención Educativa Temprana' AND titulo='Participación en el vestido y la higiene');
INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador)
SELECT 'Especial','Socioafectiva y Autonomía Personal','Único',1,'Expresión de necesidades básicas','Uso de gestos, señalización o SAAC para expresar hambre, sed, dolor o deseo de un objeto. Se responde de forma consistente para reforzar la comunicación.',4,4,'Atención Educativa Temprana'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_contenidos WHERE nivel='Especial' AND area='Socioafectiva y Autonomía Personal' AND grado='Único' AND eje_articulador='Atención Educativa Temprana' AND titulo='Expresión de necesidades básicas');
INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador)
SELECT 'Especial','Socioafectiva y Autonomía Personal','Único',1,'Juego funcional y disfrute','Actividades de juego adaptado que generan disfrute, exploración y relación con otros. El juego es un medio central de aprendizaje y bienestar.',4,4,'Atención Educativa Temprana'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_contenidos WHERE nivel='Especial' AND area='Socioafectiva y Autonomía Personal' AND grado='Único' AND eje_articulador='Atención Educativa Temprana' AND titulo='Juego funcional y disfrute');
INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador)
SELECT 'Especial','Motricidad y Psicomotricidad','Único',1,'Postura funcional para la actividad escolar','Establecimiento de una postura estable y funcional en la silla adaptada que libere las manos para la tarea escolar. Se ajustan mobiliario y apoyos según la ergonomía del estudiante.',1,4,'Aprestamiento a Procesos Educativos'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_contenidos WHERE nivel='Especial' AND area='Motricidad y Psicomotricidad' AND grado='Único' AND eje_articulador='Aprestamiento a Procesos Educativos' AND titulo='Postura funcional para la actividad escolar');
INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador)
SELECT 'Especial','Motricidad y Psicomotricidad','Único',1,'Prensión del útil con adaptadores','Trabajo de la prensión y el control del lápiz, la tijera y otros útiles con engrosadores, férulas y adaptadores. Se busca el trazo más funcional posible.',1,4,'Aprestamiento a Procesos Educativos'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_contenidos WHERE nivel='Especial' AND area='Motricidad y Psicomotricidad' AND grado='Único' AND eje_articulador='Aprestamiento a Procesos Educativos' AND titulo='Prensión del útil con adaptadores');
INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador)
SELECT 'Especial','Motricidad y Psicomotricidad','Único',1,'Coordinación dinámica manual para el aprestamiento gráfico','Ejercicios de trazos, garabateo dirigido y recorridos gráficos con material adaptado, previos a la escritura. Se gradúa la exigencia según el avance motor.',2,4,'Aprestamiento a Procesos Educativos'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_contenidos WHERE nivel='Especial' AND area='Motricidad y Psicomotricidad' AND grado='Único' AND eje_articulador='Aprestamiento a Procesos Educativos' AND titulo='Coordinación dinámica manual para el aprestamiento gráfico');
INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador)
SELECT 'Especial','Motricidad y Psicomotricidad','Único',1,'Lateralidad y direccionalidad','Actividades para afianzar el dominio lateral y la direccionalidad de los trazos y desplazamientos, adaptadas a la condición motora. Se apoya con referencias visuales.',2,4,'Aprestamiento a Procesos Educativos'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_contenidos WHERE nivel='Especial' AND area='Motricidad y Psicomotricidad' AND grado='Único' AND eje_articulador='Aprestamiento a Procesos Educativos' AND titulo='Lateralidad y direccionalidad');
INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador)
SELECT 'Especial','Motricidad y Psicomotricidad','Único',1,'Nociones espaciales y temporales aplicadas','Aplicación de las nociones de arriba-abajo, dentro-fuera, antes-después en tareas escolares y de la vida diaria. Se trabaja de forma vivencial y con material concreto.',3,4,'Aprestamiento a Procesos Educativos'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_contenidos WHERE nivel='Especial' AND area='Motricidad y Psicomotricidad' AND grado='Único' AND eje_articulador='Aprestamiento a Procesos Educativos' AND titulo='Nociones espaciales y temporales aplicadas');
INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador)
SELECT 'Especial','Motricidad y Psicomotricidad','Único',1,'Precisión motora con material didáctico adaptado','Actividades de encaje, ensarte, pegado y armado con material didáctico adaptado que exigen precisión y control. Se ofrecen los apoyos necesarios para el éxito.',3,4,'Aprestamiento a Procesos Educativos'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_contenidos WHERE nivel='Especial' AND area='Motricidad y Psicomotricidad' AND grado='Único' AND eje_articulador='Aprestamiento a Procesos Educativos' AND titulo='Precisión motora con material didáctico adaptado');
INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador)
SELECT 'Especial','Motricidad y Psicomotricidad','Único',1,'Movilidad funcional y desplazamiento en el aula','Entrenamiento del desplazamiento seguro y funcional en el aula con andador, silla de ruedas u otras ayudas técnicas. Se favorece la accesibilidad y la participación.',4,4,'Aprestamiento a Procesos Educativos'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_contenidos WHERE nivel='Especial' AND area='Motricidad y Psicomotricidad' AND grado='Único' AND eje_articulador='Aprestamiento a Procesos Educativos' AND titulo='Movilidad funcional y desplazamiento en el aula');
INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador)
SELECT 'Especial','Motricidad y Psicomotricidad','Único',1,'Grafomotricidad con ayudas técnicas','Desarrollo del control del trazo y de la escritura funcional o alternativa (teclado adaptado, señalización) según las posibilidades del estudiante. Se valoran los recursos tecnológicos de apoyo.',4,4,'Aprestamiento a Procesos Educativos'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_contenidos WHERE nivel='Especial' AND area='Motricidad y Psicomotricidad' AND grado='Único' AND eje_articulador='Aprestamiento a Procesos Educativos' AND titulo='Grafomotricidad con ayudas técnicas');
INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador)
SELECT 'Especial','Comunicación, Lenguaje y SAACs','Único',1,'Tablero de comunicación con pictogramas','Uso funcional del tablero de comunicación de baja tecnología con pictogramas para expresar peticiones, respuestas y necesidades en el aula. El tablero se personaliza según el vocabulario del estudiante.',1,4,'Aprestamiento a Procesos Educativos'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_contenidos WHERE nivel='Especial' AND area='Comunicación, Lenguaje y SAACs' AND grado='Único' AND eje_articulador='Aprestamiento a Procesos Educativos' AND titulo='Tablero de comunicación con pictogramas');
INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador)
SELECT 'Especial','Comunicación, Lenguaje y SAACs','Único',1,'Sistema pictográfico para peticiones y necesidades','Enseñanza del intercambio de pictogramas para pedir objetos y actividades, avanzando hacia la iniciativa comunicativa. Se generaliza a distintos contextos.',1,4,'Aprestamiento a Procesos Educativos'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_contenidos WHERE nivel='Especial' AND area='Comunicación, Lenguaje y SAACs' AND grado='Único' AND eje_articulador='Aprestamiento a Procesos Educativos' AND titulo='Sistema pictográfico para peticiones y necesidades');
INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador)
SELECT 'Especial','Comunicación, Lenguaje y SAACs','Único',1,'Comprensión y expresión de mensajes de dos elementos','Construcción y comprensión de mensajes de dos elementos (acción + objeto) con el SAAC. Se modela permanentemente el uso del sistema.',2,4,'Aprestamiento a Procesos Educativos'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_contenidos WHERE nivel='Especial' AND area='Comunicación, Lenguaje y SAACs' AND grado='Único' AND eje_articulador='Aprestamiento a Procesos Educativos' AND titulo='Comprensión y expresión de mensajes de dos elementos');
INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador)
SELECT 'Especial','Comunicación, Lenguaje y SAACs','Único',1,'Vocabulario del entorno escolar en el SAAC','Incorporación al SAAC del vocabulario propio del aula, las áreas de conocimiento y las rutinas escolares. Se coordina con las demás áreas del plan.',2,4,'Aprestamiento a Procesos Educativos'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_contenidos WHERE nivel='Especial' AND area='Comunicación, Lenguaje y SAACs' AND grado='Único' AND eje_articulador='Aprestamiento a Procesos Educativos' AND titulo='Vocabulario del entorno escolar en el SAAC');
INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador)
SELECT 'Especial','Comunicación, Lenguaje y SAACs','Único',1,'Comunicadores de alta tecnología y pulsadores','Introducción de comunicadores dinámicos, pulsadores y aplicaciones de comunicación aumentativa según el acceso motor del estudiante. Se configura el barrido o el acceso directo que corresponda.',3,4,'Aprestamiento a Procesos Educativos'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_contenidos WHERE nivel='Especial' AND area='Comunicación, Lenguaje y SAACs' AND grado='Único' AND eje_articulador='Aprestamiento a Procesos Educativos' AND titulo='Comunicadores de alta tecnología y pulsadores');
INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador)
SELECT 'Especial','Comunicación, Lenguaje y SAACs','Único',1,'Construcción de frases con pictogramas','Combinación de pictogramas para construir frases de tres o más elementos y ampliar las funciones comunicativas. Se promueve la autonomía comunicativa.',3,4,'Aprestamiento a Procesos Educativos'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_contenidos WHERE nivel='Especial' AND area='Comunicación, Lenguaje y SAACs' AND grado='Único' AND eje_articulador='Aprestamiento a Procesos Educativos' AND titulo='Construcción de frases con pictogramas');
INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador)
SELECT 'Especial','Comunicación, Lenguaje y SAACs','Único',1,'Conciencia fonológica adaptada','Actividades de rima, sílaba y sonido inicial adaptadas al canal de acceso del estudiante, como base de la lectoescritura. Se apoya con material visual y manipulativo.',4,4,'Aprestamiento a Procesos Educativos'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_contenidos WHERE nivel='Especial' AND area='Comunicación, Lenguaje y SAACs' AND grado='Único' AND eje_articulador='Aprestamiento a Procesos Educativos' AND titulo='Conciencia fonológica adaptada');
INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador)
SELECT 'Especial','Comunicación, Lenguaje y SAACs','Único',1,'Lectura funcional de imágenes y palabras','Reconocimiento global de palabras e imágenes de uso frecuente para la lectura funcional en el entorno. Se vincula con las necesidades reales de comunicación.',4,4,'Aprestamiento a Procesos Educativos'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_contenidos WHERE nivel='Especial' AND area='Comunicación, Lenguaje y SAACs' AND grado='Único' AND eje_articulador='Aprestamiento a Procesos Educativos' AND titulo='Lectura funcional de imágenes y palabras');
INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador)
SELECT 'Especial','Desarrollo Cognitivo','Único',1,'Atención sostenida en la tarea escolar','Actividades graduadas para mantener la atención en la tarea el tiempo necesario, con apoyos visuales y refuerzo positivo. Se reducen los distractores del entorno.',1,4,'Aprestamiento a Procesos Educativos'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_contenidos WHERE nivel='Especial' AND area='Desarrollo Cognitivo' AND grado='Único' AND eje_articulador='Aprestamiento a Procesos Educativos' AND titulo='Atención sostenida en la tarea escolar');
INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador)
SELECT 'Especial','Desarrollo Cognitivo','Único',1,'Secuencias temporales y lógicas','Ordenamiento de secuencias de dos a cuatro imágenes de rutinas y de historias sencillas. Se trabaja la anticipación y la causalidad.',1,4,'Aprestamiento a Procesos Educativos'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_contenidos WHERE nivel='Especial' AND area='Desarrollo Cognitivo' AND grado='Único' AND eje_articulador='Aprestamiento a Procesos Educativos' AND titulo='Secuencias temporales y lógicas');
INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador)
SELECT 'Especial','Desarrollo Cognitivo','Único',1,'Clasificación y seriación con material adaptado','Agrupación y ordenamiento de objetos por uno o varios atributos con material manipulable y accesible. Se acompaña con lenguaje que nombra los criterios.',2,4,'Aprestamiento a Procesos Educativos'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_contenidos WHERE nivel='Especial' AND area='Desarrollo Cognitivo' AND grado='Único' AND eje_articulador='Aprestamiento a Procesos Educativos' AND titulo='Clasificación y seriación con material adaptado');
INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador)
SELECT 'Especial','Desarrollo Cognitivo','Único',1,'Conceptos básicos: color, forma, tamaño y cantidad','Adquisición y aplicación de conceptos básicos en tareas de emparejamiento, señalización y juego. Se usan materiales contrastados y adaptados.',2,4,'Aprestamiento a Procesos Educativos'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_contenidos WHERE nivel='Especial' AND area='Desarrollo Cognitivo' AND grado='Único' AND eje_articulador='Aprestamiento a Procesos Educativos' AND titulo='Conceptos básicos: color, forma, tamaño y cantidad');
INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador)
SELECT 'Especial','Desarrollo Cognitivo','Único',1,'Memoria de trabajo aplicada a consignas','Ejercicios de retener y ejecutar consignas de dos o tres pasos con apoyos visuales. Se aumenta gradualmente la cantidad de elementos.',3,4,'Aprestamiento a Procesos Educativos'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_contenidos WHERE nivel='Especial' AND area='Desarrollo Cognitivo' AND grado='Único' AND eje_articulador='Aprestamiento a Procesos Educativos' AND titulo='Memoria de trabajo aplicada a consignas');
INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador)
SELECT 'Especial','Desarrollo Cognitivo','Único',1,'Nociones prenuméricas y correspondencia','Actividades de correspondencia uno a uno, más-menos y conteo con material concreto adaptado. Se construye la base del pensamiento matemático.',3,4,'Aprestamiento a Procesos Educativos'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_contenidos WHERE nivel='Especial' AND area='Desarrollo Cognitivo' AND grado='Único' AND eje_articulador='Aprestamiento a Procesos Educativos' AND titulo='Nociones prenuméricas y correspondencia');
INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador)
SELECT 'Especial','Desarrollo Cognitivo','Único',1,'Razonamiento y asociación','Resolución de asociaciones, analogías simples y problemas cotidianos con apoyo gráfico. Se estimula el razonamiento a partir de situaciones reales.',4,4,'Aprestamiento a Procesos Educativos'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_contenidos WHERE nivel='Especial' AND area='Desarrollo Cognitivo' AND grado='Único' AND eje_articulador='Aprestamiento a Procesos Educativos' AND titulo='Razonamiento y asociación');
INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador)
SELECT 'Especial','Desarrollo Cognitivo','Único',1,'Funciones ejecutivas: planificación de tareas simples','Anticipación y organización de los pasos de una tarea escolar con agendas visuales. Se enseña a iniciar, sostener y finalizar la actividad.',4,4,'Aprestamiento a Procesos Educativos'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_contenidos WHERE nivel='Especial' AND area='Desarrollo Cognitivo' AND grado='Único' AND eje_articulador='Aprestamiento a Procesos Educativos' AND titulo='Funciones ejecutivas: planificación de tareas simples');
INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador)
SELECT 'Especial','Socioafectiva y Autonomía Personal','Único',1,'Autorregulación de la conducta en el aula','Estrategias visuales y de anticipación para regular la conducta y las emociones en el aula. Se refuerzan positivamente los comportamientos adecuados.',1,4,'Aprestamiento a Procesos Educativos'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_contenidos WHERE nivel='Especial' AND area='Socioafectiva y Autonomía Personal' AND grado='Único' AND eje_articulador='Aprestamiento a Procesos Educativos' AND titulo='Autorregulación de la conducta en el aula');
INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador)
SELECT 'Especial','Socioafectiva y Autonomía Personal','Único',1,'Hábitos de autonomía en actividades de la vida diaria','Desarrollo de hábitos de alimentación, higiene y orden con las ayudas técnicas necesarias. Se avanza hacia la mayor independencia posible.',1,4,'Aprestamiento a Procesos Educativos'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_contenidos WHERE nivel='Especial' AND area='Socioafectiva y Autonomía Personal' AND grado='Único' AND eje_articulador='Aprestamiento a Procesos Educativos' AND titulo='Hábitos de autonomía en actividades de la vida diaria');
INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador)
SELECT 'Especial','Socioafectiva y Autonomía Personal','Único',1,'Convivencia y trabajo con pares','Participación en actividades cooperativas que promueven la convivencia, el respeto y el trabajo con otros. Se favorece la inclusión en el grupo.',2,4,'Aprestamiento a Procesos Educativos'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_contenidos WHERE nivel='Especial' AND area='Socioafectiva y Autonomía Personal' AND grado='Único' AND eje_articulador='Aprestamiento a Procesos Educativos' AND titulo='Convivencia y trabajo con pares');
INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador)
SELECT 'Especial','Socioafectiva y Autonomía Personal','Único',1,'Autoestima y reconocimiento de logros','Actividades que refuerzan la autoimagen positiva y el reconocimiento de los propios logros. Se valora el esfuerzo y el avance individual.',2,4,'Aprestamiento a Procesos Educativos'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_contenidos WHERE nivel='Especial' AND area='Socioafectiva y Autonomía Personal' AND grado='Único' AND eje_articulador='Aprestamiento a Procesos Educativos' AND titulo='Autoestima y reconocimiento de logros');
INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador)
SELECT 'Especial','Socioafectiva y Autonomía Personal','Único',1,'Autonomía en el uso del baño con adaptaciones','Entrenamiento del control de esfínteres y del uso del baño con las adaptaciones y apoyos necesarios. Se coordina con la familia y el equipo de salud.',3,4,'Aprestamiento a Procesos Educativos'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_contenidos WHERE nivel='Especial' AND area='Socioafectiva y Autonomía Personal' AND grado='Único' AND eje_articulador='Aprestamiento a Procesos Educativos' AND titulo='Autonomía en el uso del baño con adaptaciones');
INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador)
SELECT 'Especial','Socioafectiva y Autonomía Personal','Único',1,'Responsabilidad en el cuidado de sus materiales','Desarrollo de la responsabilidad en el cuidado y la organización de los materiales personales y escolares. Se establecen rutinas claras y accesibles.',3,4,'Aprestamiento a Procesos Educativos'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_contenidos WHERE nivel='Especial' AND area='Socioafectiva y Autonomía Personal' AND grado='Único' AND eje_articulador='Aprestamiento a Procesos Educativos' AND titulo='Responsabilidad en el cuidado de sus materiales');
INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador)
SELECT 'Especial','Socioafectiva y Autonomía Personal','Único',1,'Habilidades sociales y resolución de conflictos','Aprendizaje de habilidades sociales como saludar, pedir, esperar y resolver conflictos de forma pacífica. Se trabaja con historias sociales y juego de roles.',4,4,'Aprestamiento a Procesos Educativos'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_contenidos WHERE nivel='Especial' AND area='Socioafectiva y Autonomía Personal' AND grado='Único' AND eje_articulador='Aprestamiento a Procesos Educativos' AND titulo='Habilidades sociales y resolución de conflictos');
INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador)
SELECT 'Especial','Socioafectiva y Autonomía Personal','Único',1,'Participación en actividades comunitarias','Participación del estudiante en actividades de la escuela y la comunidad que fortalecen su inclusión y ciudadanía. Se promueven entornos accesibles y acogedores.',4,4,'Aprestamiento a Procesos Educativos'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_contenidos WHERE nivel='Especial' AND area='Socioafectiva y Autonomía Personal' AND grado='Único' AND eje_articulador='Aprestamiento a Procesos Educativos' AND titulo='Participación en actividades comunitarias');

-- Materiales (recursos didácticos) por área
INSERT INTO public.cat_recursos_didacticos (nivel, area, titulo, descripcion, tipo)
SELECT 'Especial','Motricidad y Psicomotricidad','Cuñas y rodillos posturales','Apoyos para el posicionamiento y la inhibición del tono muscular anormal.','material'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_recursos_didacticos WHERE nivel='Especial' AND area='Motricidad y Psicomotricidad' AND titulo='Cuñas y rodillos posturales');
INSERT INTO public.cat_recursos_didacticos (nivel, area, titulo, descripcion, tipo)
SELECT 'Especial','Motricidad y Psicomotricidad','Balones y rollos terapéuticos','Estimulación del equilibrio, el enderezamiento y el control postural.','material'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_recursos_didacticos WHERE nivel='Especial' AND area='Motricidad y Psicomotricidad' AND titulo='Balones y rollos terapéuticos');
INSERT INTO public.cat_recursos_didacticos (nivel, area, titulo, descripcion, tipo)
SELECT 'Especial','Motricidad y Psicomotricidad','Bipedestador y andador adaptado','Facilitan la bipedestación y el desplazamiento funcional del estudiante.','material'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_recursos_didacticos WHERE nivel='Especial' AND area='Motricidad y Psicomotricidad' AND titulo='Bipedestador y andador adaptado');
INSERT INTO public.cat_recursos_didacticos (nivel, area, titulo, descripcion, tipo)
SELECT 'Especial','Motricidad y Psicomotricidad','Adaptadores de prensión y engrosadores','Mejoran el agarre del útil y de los objetos en la motricidad fina.','material'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_recursos_didacticos WHERE nivel='Especial' AND area='Motricidad y Psicomotricidad' AND titulo='Adaptadores de prensión y engrosadores');
INSERT INTO public.cat_recursos_didacticos (nivel, area, titulo, descripcion, tipo)
SELECT 'Especial','Motricidad y Psicomotricidad','Tableros de encaje y ensarte','Trabajo de la coordinación óculo-manual y la precisión.','material'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_recursos_didacticos WHERE nivel='Especial' AND area='Motricidad y Psicomotricidad' AND titulo='Tableros de encaje y ensarte');
INSERT INTO public.cat_recursos_didacticos (nivel, area, titulo, descripcion, tipo)
SELECT 'Especial','Motricidad y Psicomotricidad','Masas, plastilina y material sensoriomotor','Estimulación táctil y fortalecimiento de la mano y los dedos.','material'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_recursos_didacticos WHERE nivel='Especial' AND area='Motricidad y Psicomotricidad' AND titulo='Masas, plastilina y material sensoriomotor');
INSERT INTO public.cat_recursos_didacticos (nivel, area, titulo, descripcion, tipo)
SELECT 'Especial','Motricidad y Psicomotricidad','Silla y mobiliario escolar adaptado','Postura funcional y ergonómica para la actividad escolar.','material'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_recursos_didacticos WHERE nivel='Especial' AND area='Motricidad y Psicomotricidad' AND titulo='Silla y mobiliario escolar adaptado');
INSERT INTO public.cat_recursos_didacticos (nivel, area, titulo, descripcion, tipo)
SELECT 'Especial','Comunicación, Lenguaje y SAACs','Tableros de comunicación con pictogramas','SAAC de baja tecnología para la comunicación funcional en el aula.','material'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_recursos_didacticos WHERE nivel='Especial' AND area='Comunicación, Lenguaje y SAACs' AND titulo='Tableros de comunicación con pictogramas');
INSERT INTO public.cat_recursos_didacticos (nivel, area, titulo, descripcion, tipo)
SELECT 'Especial','Comunicación, Lenguaje y SAACs','Pictogramas ARASAAC','Sistema pictográfico para la representación de vocabulario y frases.','material'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_recursos_didacticos WHERE nivel='Especial' AND area='Comunicación, Lenguaje y SAACs' AND titulo='Pictogramas ARASAAC');
INSERT INTO public.cat_recursos_didacticos (nivel, area, titulo, descripcion, tipo)
SELECT 'Especial','Comunicación, Lenguaje y SAACs','Comunicador con pulsadores','Acceso a la comunicación por causa-efecto y mensajes grabados.','material'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_recursos_didacticos WHERE nivel='Especial' AND area='Comunicación, Lenguaje y SAACs' AND titulo='Comunicador con pulsadores');
INSERT INTO public.cat_recursos_didacticos (nivel, area, titulo, descripcion, tipo)
SELECT 'Especial','Comunicación, Lenguaje y SAACs','Objetos reales de anticipación','Referentes concretos para anticipar actividades y comunicar.','material'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_recursos_didacticos WHERE nivel='Especial' AND area='Comunicación, Lenguaje y SAACs' AND titulo='Objetos reales de anticipación');
INSERT INTO public.cat_recursos_didacticos (nivel, area, titulo, descripcion, tipo)
SELECT 'Especial','Comunicación, Lenguaje y SAACs','Cartillas de imagen y palabra','Apoyo para la lectura funcional y la asociación imagen-palabra.','material'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_recursos_didacticos WHERE nivel='Especial' AND area='Comunicación, Lenguaje y SAACs' AND titulo='Cartillas de imagen y palabra');
INSERT INTO public.cat_recursos_didacticos (nivel, area, titulo, descripcion, tipo)
SELECT 'Especial','Comunicación, Lenguaje y SAACs','Aplicaciones de comunicación aumentativa','Comunicadores dinámicos en tablet con acceso directo o por barrido.','material'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_recursos_didacticos WHERE nivel='Especial' AND area='Comunicación, Lenguaje y SAACs' AND titulo='Aplicaciones de comunicación aumentativa');
INSERT INTO public.cat_recursos_didacticos (nivel, area, titulo, descripcion, tipo)
SELECT 'Especial','Comunicación, Lenguaje y SAACs','Espejo para praxias orofaciales','Estimulación de las funciones orofaciales y prealimentarias.','material'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_recursos_didacticos WHERE nivel='Especial' AND area='Comunicación, Lenguaje y SAACs' AND titulo='Espejo para praxias orofaciales');
INSERT INTO public.cat_recursos_didacticos (nivel, area, titulo, descripcion, tipo)
SELECT 'Especial','Desarrollo Cognitivo','Material de estimulación multisensorial','Estímulos visuales, auditivos y táctiles para la atención y la exploración.','material'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_recursos_didacticos WHERE nivel='Especial' AND area='Desarrollo Cognitivo' AND titulo='Material de estimulación multisensorial');
INSERT INTO public.cat_recursos_didacticos (nivel, area, titulo, descripcion, tipo)
SELECT 'Especial','Desarrollo Cognitivo','Tarjetas de secuencias temporales','Ordenamiento de rutinas e historias para el razonamiento lógico.','material'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_recursos_didacticos WHERE nivel='Especial' AND area='Desarrollo Cognitivo' AND titulo='Tarjetas de secuencias temporales');
INSERT INTO public.cat_recursos_didacticos (nivel, area, titulo, descripcion, tipo)
SELECT 'Especial','Desarrollo Cognitivo','Bloques lógicos y material de clasificación','Agrupación y seriación por atributos con material manipulable.','material'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_recursos_didacticos WHERE nivel='Especial' AND area='Desarrollo Cognitivo' AND titulo='Bloques lógicos y material de clasificación');
INSERT INTO public.cat_recursos_didacticos (nivel, area, titulo, descripcion, tipo)
SELECT 'Especial','Desarrollo Cognitivo','Memoramas y juegos de memoria adaptados','Trabajo de la memoria de reconocimiento y de trabajo.','material'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_recursos_didacticos WHERE nivel='Especial' AND area='Desarrollo Cognitivo' AND titulo='Memoramas y juegos de memoria adaptados');
INSERT INTO public.cat_recursos_didacticos (nivel, area, titulo, descripcion, tipo)
SELECT 'Especial','Desarrollo Cognitivo','Material de conteo y ábaco adaptado','Nociones prenuméricas y correspondencia uno a uno.','material'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_recursos_didacticos WHERE nivel='Especial' AND area='Desarrollo Cognitivo' AND titulo='Material de conteo y ábaco adaptado');
INSERT INTO public.cat_recursos_didacticos (nivel, area, titulo, descripcion, tipo)
SELECT 'Especial','Desarrollo Cognitivo','Rompecabezas de piezas grandes','Análisis, síntesis y coordinación con material accesible.','material'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_recursos_didacticos WHERE nivel='Especial' AND area='Desarrollo Cognitivo' AND titulo='Rompecabezas de piezas grandes');
INSERT INTO public.cat_recursos_didacticos (nivel, area, titulo, descripcion, tipo)
SELECT 'Especial','Desarrollo Cognitivo','Láminas de conceptos básicos','Adquisición de color, forma, tamaño y cantidad.','material'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_recursos_didacticos WHERE nivel='Especial' AND area='Desarrollo Cognitivo' AND titulo='Láminas de conceptos básicos');
INSERT INTO public.cat_recursos_didacticos (nivel, area, titulo, descripcion, tipo)
SELECT 'Especial','Socioafectiva y Autonomía Personal','Pictogramas de emociones','Apoyo para la identificación y la regulación emocional.','material'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_recursos_didacticos WHERE nivel='Especial' AND area='Socioafectiva y Autonomía Personal' AND titulo='Pictogramas de emociones');
INSERT INTO public.cat_recursos_didacticos (nivel, area, titulo, descripcion, tipo)
SELECT 'Especial','Socioafectiva y Autonomía Personal','Cubiertos ergonómicos y vasos adaptados','Autonomía en la alimentación con ayudas técnicas.','material'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_recursos_didacticos WHERE nivel='Especial' AND area='Socioafectiva y Autonomía Personal' AND titulo='Cubiertos ergonómicos y vasos adaptados');
INSERT INTO public.cat_recursos_didacticos (nivel, area, titulo, descripcion, tipo)
SELECT 'Especial','Socioafectiva y Autonomía Personal','Paneles de abotonado y vestido','Práctica de las habilidades de vestido y de la motricidad fina.','material'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_recursos_didacticos WHERE nivel='Especial' AND area='Socioafectiva y Autonomía Personal' AND titulo='Paneles de abotonado y vestido');
INSERT INTO public.cat_recursos_didacticos (nivel, area, titulo, descripcion, tipo)
SELECT 'Especial','Socioafectiva y Autonomía Personal','Historias sociales','Aprendizaje de habilidades sociales y de convivencia.','material'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_recursos_didacticos WHERE nivel='Especial' AND area='Socioafectiva y Autonomía Personal' AND titulo='Historias sociales');
INSERT INTO public.cat_recursos_didacticos (nivel, area, titulo, descripcion, tipo)
SELECT 'Especial','Socioafectiva y Autonomía Personal','Agenda visual de rutinas','Anticipación, organización y autorregulación de la jornada.','material'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_recursos_didacticos WHERE nivel='Especial' AND area='Socioafectiva y Autonomía Personal' AND titulo='Agenda visual de rutinas');
INSERT INTO public.cat_recursos_didacticos (nivel, area, titulo, descripcion, tipo)
SELECT 'Especial','Socioafectiva y Autonomía Personal','Juegos cooperativos adaptados','Convivencia, trabajo con pares e inclusión.','material'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_recursos_didacticos WHERE nivel='Especial' AND area='Socioafectiva y Autonomía Personal' AND titulo='Juegos cooperativos adaptados');

-- Criterios de evaluación (Ser/Saber/Hacer) por área
INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto)
SELECT 'Especial','Motricidad y Psicomotricidad','SER','Participa con interés y confianza en las actividades de movimiento y psicomotricidad.'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE nivel='Especial' AND area='Motricidad y Psicomotricidad' AND dimension='SER' AND texto='Participa con interés y confianza en las actividades de movimiento y psicomotricidad.');
INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto)
SELECT 'Especial','Motricidad y Psicomotricidad','SER','Muestra tolerancia y perseverancia ante el esfuerzo motor que exigen las tareas.'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE nivel='Especial' AND area='Motricidad y Psicomotricidad' AND dimension='SER' AND texto='Muestra tolerancia y perseverancia ante el esfuerzo motor que exigen las tareas.');
INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto)
SELECT 'Especial','Motricidad y Psicomotricidad','SABER','Reconoce las partes de su cuerpo y las nociones espaciales y temporales básicas.'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE nivel='Especial' AND area='Motricidad y Psicomotricidad' AND dimension='SABER' AND texto='Reconoce las partes de su cuerpo y las nociones espaciales y temporales básicas.');
INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto)
SELECT 'Especial','Motricidad y Psicomotricidad','SABER','Identifica la postura y las ayudas técnicas adecuadas para cada actividad.'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE nivel='Especial' AND area='Motricidad y Psicomotricidad' AND dimension='SABER' AND texto='Identifica la postura y las ayudas técnicas adecuadas para cada actividad.');
INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto)
SELECT 'Especial','Motricidad y Psicomotricidad','SABER','Comprende la secuencia de los movimientos que realiza en cada tarea.'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE nivel='Especial' AND area='Motricidad y Psicomotricidad' AND dimension='SABER' AND texto='Comprende la secuencia de los movimientos que realiza en cada tarea.');
INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto)
SELECT 'Especial','Motricidad y Psicomotricidad','HACER','Mantiene el control postural y el tono adecuado durante la actividad con los apoyos necesarios.'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE nivel='Especial' AND area='Motricidad y Psicomotricidad' AND dimension='HACER' AND texto='Mantiene el control postural y el tono adecuado durante la actividad con los apoyos necesarios.');
INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto)
SELECT 'Especial','Motricidad y Psicomotricidad','HACER','Realiza actividades de motricidad fina y coordinación óculo-manual con adaptaciones.'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE nivel='Especial' AND area='Motricidad y Psicomotricidad' AND dimension='HACER' AND texto='Realiza actividades de motricidad fina y coordinación óculo-manual con adaptaciones.');
INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto)
SELECT 'Especial','Motricidad y Psicomotricidad','HACER','Se desplaza de forma funcional en el aula usando sus ayudas técnicas.'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE nivel='Especial' AND area='Motricidad y Psicomotricidad' AND dimension='HACER' AND texto='Se desplaza de forma funcional en el aula usando sus ayudas técnicas.');
INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto)
SELECT 'Especial','Comunicación, Lenguaje y SAACs','SER','Manifiesta intención comunicativa e interés por relacionarse con los demás.'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE nivel='Especial' AND area='Comunicación, Lenguaje y SAACs' AND dimension='SER' AND texto='Manifiesta intención comunicativa e interés por relacionarse con los demás.');
INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto)
SELECT 'Especial','Comunicación, Lenguaje y SAACs','SER','Valora el SAAC como un medio propio para comunicarse y participar.'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE nivel='Especial' AND area='Comunicación, Lenguaje y SAACs' AND dimension='SER' AND texto='Valora el SAAC como un medio propio para comunicarse y participar.');
INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto)
SELECT 'Especial','Comunicación, Lenguaje y SAACs','SABER','Reconoce los pictogramas y símbolos de su sistema de comunicación.'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE nivel='Especial' AND area='Comunicación, Lenguaje y SAACs' AND dimension='SABER' AND texto='Reconoce los pictogramas y símbolos de su sistema de comunicación.');
INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto)
SELECT 'Especial','Comunicación, Lenguaje y SAACs','SABER','Comprende mensajes sencillos apoyados en gestos, objetos e imágenes.'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE nivel='Especial' AND area='Comunicación, Lenguaje y SAACs' AND dimension='SABER' AND texto='Comprende mensajes sencillos apoyados en gestos, objetos e imágenes.');
INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto)
SELECT 'Especial','Comunicación, Lenguaje y SAACs','SABER','Identifica el vocabulario funcional de su entorno en el SAAC.'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE nivel='Especial' AND area='Comunicación, Lenguaje y SAACs' AND dimension='SABER' AND texto='Identifica el vocabulario funcional de su entorno en el SAAC.');
INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto)
SELECT 'Especial','Comunicación, Lenguaje y SAACs','HACER','Expresa peticiones, necesidades y afectos mediante su sistema de comunicación.'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE nivel='Especial' AND area='Comunicación, Lenguaje y SAACs' AND dimension='HACER' AND texto='Expresa peticiones, necesidades y afectos mediante su sistema de comunicación.');
INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto)
SELECT 'Especial','Comunicación, Lenguaje y SAACs','HACER','Construye mensajes de dos o más elementos con pictogramas o su comunicador.'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE nivel='Especial' AND area='Comunicación, Lenguaje y SAACs' AND dimension='HACER' AND texto='Construye mensajes de dos o más elementos con pictogramas o su comunicador.');
INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto)
SELECT 'Especial','Comunicación, Lenguaje y SAACs','HACER','Toma turnos e interactúa comunicativamente en distintas situaciones.'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE nivel='Especial' AND area='Comunicación, Lenguaje y SAACs' AND dimension='HACER' AND texto='Toma turnos e interactúa comunicativamente en distintas situaciones.');
INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto)
SELECT 'Especial','Desarrollo Cognitivo','SER','Muestra curiosidad y disposición para explorar y resolver situaciones.'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE nivel='Especial' AND area='Desarrollo Cognitivo' AND dimension='SER' AND texto='Muestra curiosidad y disposición para explorar y resolver situaciones.');
INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto)
SELECT 'Especial','Desarrollo Cognitivo','SER','Persiste en la tarea con la atención y el apoyo necesarios.'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE nivel='Especial' AND area='Desarrollo Cognitivo' AND dimension='SER' AND texto='Persiste en la tarea con la atención y el apoyo necesarios.');
INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto)
SELECT 'Especial','Desarrollo Cognitivo','SABER','Reconoce objetos, personas y conceptos básicos de su entorno.'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE nivel='Especial' AND area='Desarrollo Cognitivo' AND dimension='SABER' AND texto='Reconoce objetos, personas y conceptos básicos de su entorno.');
INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto)
SELECT 'Especial','Desarrollo Cognitivo','SABER','Comprende secuencias temporales y relaciones de causa y efecto.'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE nivel='Especial' AND area='Desarrollo Cognitivo' AND dimension='SABER' AND texto='Comprende secuencias temporales y relaciones de causa y efecto.');
INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto)
SELECT 'Especial','Desarrollo Cognitivo','SABER','Identifica nociones prenuméricas de cantidad y correspondencia.'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE nivel='Especial' AND area='Desarrollo Cognitivo' AND dimension='SABER' AND texto='Identifica nociones prenuméricas de cantidad y correspondencia.');
INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto)
SELECT 'Especial','Desarrollo Cognitivo','HACER','Clasifica y ordena objetos según uno o varios atributos con material adaptado.'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE nivel='Especial' AND area='Desarrollo Cognitivo' AND dimension='HACER' AND texto='Clasifica y ordena objetos según uno o varios atributos con material adaptado.');
INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto)
SELECT 'Especial','Desarrollo Cognitivo','HACER','Ejecuta consignas de varios pasos apoyándose en referencias visuales.'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE nivel='Especial' AND area='Desarrollo Cognitivo' AND dimension='HACER' AND texto='Ejecuta consignas de varios pasos apoyándose en referencias visuales.');
INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto)
SELECT 'Especial','Desarrollo Cognitivo','HACER','Resuelve problemas sencillos de la vida cotidiana con los apoyos justos.'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE nivel='Especial' AND area='Desarrollo Cognitivo' AND dimension='HACER' AND texto='Resuelve problemas sencillos de la vida cotidiana con los apoyos justos.');
INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto)
SELECT 'Especial','Socioafectiva y Autonomía Personal','SER','Establece vínculos afectivos seguros con las personas de su entorno.'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE nivel='Especial' AND area='Socioafectiva y Autonomía Personal' AND dimension='SER' AND texto='Establece vínculos afectivos seguros con las personas de su entorno.');
INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto)
SELECT 'Especial','Socioafectiva y Autonomía Personal','SER','Demuestra respeto, colaboración y disfrute en la convivencia con sus pares.'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE nivel='Especial' AND area='Socioafectiva y Autonomía Personal' AND dimension='SER' AND texto='Demuestra respeto, colaboración y disfrute en la convivencia con sus pares.');
INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto)
SELECT 'Especial','Socioafectiva y Autonomía Personal','SABER','Reconoce y nombra sus emociones y necesidades básicas.'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE nivel='Especial' AND area='Socioafectiva y Autonomía Personal' AND dimension='SABER' AND texto='Reconoce y nombra sus emociones y necesidades básicas.');
INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto)
SELECT 'Especial','Socioafectiva y Autonomía Personal','SABER','Comprende las rutinas y las normas de convivencia del aula.'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE nivel='Especial' AND area='Socioafectiva y Autonomía Personal' AND dimension='SABER' AND texto='Comprende las rutinas y las normas de convivencia del aula.');
INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto)
SELECT 'Especial','Socioafectiva y Autonomía Personal','SABER','Identifica las ayudas técnicas que favorecen su autonomía personal.'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE nivel='Especial' AND area='Socioafectiva y Autonomía Personal' AND dimension='SABER' AND texto='Identifica las ayudas técnicas que favorecen su autonomía personal.');
INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto)
SELECT 'Especial','Socioafectiva y Autonomía Personal','HACER','Participa de forma cada vez más autónoma en la alimentación, la higiene y el vestido.'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE nivel='Especial' AND area='Socioafectiva y Autonomía Personal' AND dimension='HACER' AND texto='Participa de forma cada vez más autónoma en la alimentación, la higiene y el vestido.');
INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto)
SELECT 'Especial','Socioafectiva y Autonomía Personal','HACER','Regula su conducta y sus emociones con las estrategias y apoyos aprendidos.'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE nivel='Especial' AND area='Socioafectiva y Autonomía Personal' AND dimension='HACER' AND texto='Regula su conducta y sus emociones con las estrategias y apoyos aprendidos.');
INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto)
SELECT 'Especial','Socioafectiva y Autonomía Personal','HACER','Colabora y participa en actividades grupales y comunitarias.'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE nivel='Especial' AND area='Socioafectiva y Autonomía Personal' AND dimension='HACER' AND texto='Colabora y participa en actividades grupales y comunitarias.');
