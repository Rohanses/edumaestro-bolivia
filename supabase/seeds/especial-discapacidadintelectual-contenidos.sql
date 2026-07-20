-- ═══════════════════════════════════════════════════════════════════
-- EDUCACIÓN ESPECIAL · Discapacidad Intelectual — Currículo Específico
-- Fuente: Guía Curricular para la Atención Educativa a Estudiantes con
-- Discapacidad Intelectual 2023 (RM 1040/2022), secciones 4.3 y 4.4.
-- Niveles: Independencia Personal (1°-2°) e Independencia Social (1°-6°).
-- nivel='Especial'; titulo=contenido, descripcion=orientación metodológica.
-- Idempotente: inserta solo si el contexto+título no existe. 204 contenidos.
-- ═══════════════════════════════════════════════════════════════════

INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos)
SELECT 'Especial','Comunicación y Lenguaje','1°',1,'Intención comunicativa','Promover la expresión gestual, simbólica o verbal de necesidades e intereses; aparece como intención gestual, simbólica y verbal, y se pueden iniciar conversaciones cortas.',1,4
WHERE NOT EXISTS (SELECT 1 FROM public.cat_contenidos WHERE nivel='Especial' AND area='Comunicación y Lenguaje' AND grado='1°' AND trimestre=1 AND titulo='Intención comunicativa');
INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos)
SELECT 'Especial','Comunicación y Lenguaje','1°',1,'Integración audiovisual','A partir de la correspondencia entre imagen y sonido, ejercitar la relación de diversas maneras; puede tener composición onomatopéyica o simbólica.',2,4
WHERE NOT EXISTS (SELECT 1 FROM public.cat_contenidos WHERE nivel='Especial' AND area='Comunicación y Lenguaje' AND grado='1°' AND trimestre=1 AND titulo='Integración audiovisual');
INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos)
SELECT 'Especial','Comunicación y Lenguaje','1°',2,'Expresión no-verbal','Expresión comunicativa a través del movimiento del cuerpo y de las manos, expresiones faciales, señales, secuencias de movimientos y gestualidad del cuerpo en general.',1,4
WHERE NOT EXISTS (SELECT 1 FROM public.cat_contenidos WHERE nivel='Especial' AND area='Comunicación y Lenguaje' AND grado='1°' AND trimestre=2 AND titulo='Expresión no-verbal');
INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos)
SELECT 'Especial','Comunicación y Lenguaje','1°',2,'Comprensión no-verbal','Entendimiento de los mensajes que llegan por vía gestual y simbólica.',2,4
WHERE NOT EXISTS (SELECT 1 FROM public.cat_contenidos WHERE nivel='Especial' AND area='Comunicación y Lenguaje' AND grado='1°' AND trimestre=2 AND titulo='Comprensión no-verbal');
INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos)
SELECT 'Especial','Comunicación y Lenguaje','1°',3,'Deglución','Habilidad para masticar y tragar los alimentos tanto sólidos como líquidos.',1,4
WHERE NOT EXISTS (SELECT 1 FROM public.cat_contenidos WHERE nivel='Especial' AND area='Comunicación y Lenguaje' AND grado='1°' AND trimestre=3 AND titulo='Deglución');
INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos)
SELECT 'Especial','Comunicación y Lenguaje','2°',1,'Expresión verbal','Expresión que utiliza el lenguaje hablado desarrollando recursos morfológicos y sintácticos.',1,4
WHERE NOT EXISTS (SELECT 1 FROM public.cat_contenidos WHERE nivel='Especial' AND area='Comunicación y Lenguaje' AND grado='2°' AND trimestre=1 AND titulo='Expresión verbal');
INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos)
SELECT 'Especial','Comunicación y Lenguaje','2°',1,'Comprensión verbal','Alcance del entendimiento de los contenidos y expresiones verbales cuando se recibe un mensaje.',2,4
WHERE NOT EXISTS (SELECT 1 FROM public.cat_contenidos WHERE nivel='Especial' AND area='Comunicación y Lenguaje' AND grado='2°' AND trimestre=1 AND titulo='Comprensión verbal');
INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos)
SELECT 'Especial','Comunicación y Lenguaje','2°',2,'Intención comunicativa en conversaciones','Consolidación: iniciar y desarrollar conversaciones cortas expresando necesidades e intereses de forma verbal y simbólica.',1,4
WHERE NOT EXISTS (SELECT 1 FROM public.cat_contenidos WHERE nivel='Especial' AND area='Comunicación y Lenguaje' AND grado='2°' AND trimestre=2 AND titulo='Intención comunicativa en conversaciones');
INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos)
SELECT 'Especial','Comunicación y Lenguaje','2°',3,'Integración audiovisual simbólica','Consolidación: relacionar imagen y sonido con composiciones onomatopéyicas y simbólicas cada vez más elaboradas.',1,4
WHERE NOT EXISTS (SELECT 1 FROM public.cat_contenidos WHERE nivel='Especial' AND area='Comunicación y Lenguaje' AND grado='2°' AND trimestre=3 AND titulo='Integración audiovisual simbólica');
INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos)
SELECT 'Especial','Actividades Básicas de la Vida Diaria','1°',1,'Higiene personal','Adquisición de habilidades para higienizar el propio cuerpo, usar los servicios higiénicos y asear las manos y la dentadura de manera independiente.',1,4
WHERE NOT EXISTS (SELECT 1 FROM public.cat_contenidos WHERE nivel='Especial' AND area='Actividades Básicas de la Vida Diaria' AND grado='1°' AND trimestre=1 AND titulo='Higiene personal');
INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos)
SELECT 'Especial','Actividades Básicas de la Vida Diaria','1°',2,'Vestido','Desvestirse y vestirse de forma independiente.',1,4
WHERE NOT EXISTS (SELECT 1 FROM public.cat_contenidos WHERE nivel='Especial' AND area='Actividades Básicas de la Vida Diaria' AND grado='1°' AND trimestre=2 AND titulo='Vestido');
INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos)
SELECT 'Especial','Actividades Básicas de la Vida Diaria','1°',3,'Alimentación','Habilidad para alimentarse de forma independiente sin dejar caer el alimento de los utensilios.',1,4
WHERE NOT EXISTS (SELECT 1 FROM public.cat_contenidos WHERE nivel='Especial' AND area='Actividades Básicas de la Vida Diaria' AND grado='1°' AND trimestre=3 AND titulo='Alimentación');
INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos)
SELECT 'Especial','Actividades Básicas de la Vida Diaria','2°',1,'Higiene personal autónoma','Consolidación: higienizar el propio cuerpo, servicios higiénicos, manos y dentadura de manera espontánea e independiente.',1,4
WHERE NOT EXISTS (SELECT 1 FROM public.cat_contenidos WHERE nivel='Especial' AND area='Actividades Básicas de la Vida Diaria' AND grado='2°' AND trimestre=1 AND titulo='Higiene personal autónoma');
INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos)
SELECT 'Especial','Actividades Básicas de la Vida Diaria','2°',2,'Vestido según la situación','Consolidación: vestirse y desvestirse con autonomía, eligiendo la ropa adecuada para distintas situaciones.',1,4
WHERE NOT EXISTS (SELECT 1 FROM public.cat_contenidos WHERE nivel='Especial' AND area='Actividades Básicas de la Vida Diaria' AND grado='2°' AND trimestre=2 AND titulo='Vestido según la situación');
INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos)
SELECT 'Especial','Actividades Básicas de la Vida Diaria','2°',3,'Alimentación ordenada','Consolidación: alimentarse de forma independiente manteniendo el orden y la limpieza del lugar antes y después.',1,4
WHERE NOT EXISTS (SELECT 1 FROM public.cat_contenidos WHERE nivel='Especial' AND area='Actividades Básicas de la Vida Diaria' AND grado='2°' AND trimestre=3 AND titulo='Alimentación ordenada');
INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos)
SELECT 'Especial','Actividades Instrumentales de la Vida Diaria','1°',1,'Organización y manejo del tiempo','Ordenar secuencias lógicas, medir duraciones e intervalos y medir el tiempo de forma cualitativa y cuantitativa.',1,4
WHERE NOT EXISTS (SELECT 1 FROM public.cat_contenidos WHERE nivel='Especial' AND area='Actividades Instrumentales de la Vida Diaria' AND grado='1°' AND trimestre=1 AND titulo='Organización y manejo del tiempo');
INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos)
SELECT 'Especial','Actividades Instrumentales de la Vida Diaria','1°',2,'Conocimiento de los medios de comunicación','Comprensión del funcionamiento de la radio, la televisión, la prensa escrita y de forma digital por redes sociales.',1,4
WHERE NOT EXISTS (SELECT 1 FROM public.cat_contenidos WHERE nivel='Especial' AND area='Actividades Instrumentales de la Vida Diaria' AND grado='1°' AND trimestre=2 AND titulo='Conocimiento de los medios de comunicación');
INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos)
SELECT 'Especial','Actividades Instrumentales de la Vida Diaria','1°',3,'Conocimiento de medios de transporte público','Uso y comprensión de los medios de transporte del contexto social y urbano.',1,4
WHERE NOT EXISTS (SELECT 1 FROM public.cat_contenidos WHERE nivel='Especial' AND area='Actividades Instrumentales de la Vida Diaria' AND grado='1°' AND trimestre=3 AND titulo='Conocimiento de medios de transporte público');
INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos)
SELECT 'Especial','Actividades Instrumentales de la Vida Diaria','2°',1,'Uso social del dinero','Desarrollar habilidades para la realización de transacciones, compra y venta a través del dinero.',1,4
WHERE NOT EXISTS (SELECT 1 FROM public.cat_contenidos WHERE nivel='Especial' AND area='Actividades Instrumentales de la Vida Diaria' AND grado='2°' AND trimestre=1 AND titulo='Uso social del dinero');
INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos)
SELECT 'Especial','Actividades Instrumentales de la Vida Diaria','2°',2,'Manejo de medios sociales y sanitarios','Uso y comprensión de los servicios públicos de higiene y salud.',1,4
WHERE NOT EXISTS (SELECT 1 FROM public.cat_contenidos WHERE nivel='Especial' AND area='Actividades Instrumentales de la Vida Diaria' AND grado='2°' AND trimestre=2 AND titulo='Manejo de medios sociales y sanitarios');
INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos)
SELECT 'Especial','Actividades Instrumentales de la Vida Diaria','2°',3,'Manejo autónomo del tiempo','Consolidación: ordenar secuencias, medir duraciones e intervalos y organizar el tiempo cotidiano con mayor independencia.',1,4
WHERE NOT EXISTS (SELECT 1 FROM public.cat_contenidos WHERE nivel='Especial' AND area='Actividades Instrumentales de la Vida Diaria' AND grado='2°' AND trimestre=3 AND titulo='Manejo autónomo del tiempo');
INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos)
SELECT 'Especial','Funciones Básicas para el Aprendizaje','1°',1,'Orientación témporo-espacial','Ubicar unos objetos con relación a otros, medir las distancias, ordenar secuencias temporales y medir duraciones.',1,4
WHERE NOT EXISTS (SELECT 1 FROM public.cat_contenidos WHERE nivel='Especial' AND area='Funciones Básicas para el Aprendizaje' AND grado='1°' AND trimestre=1 AND titulo='Orientación témporo-espacial');
INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos)
SELECT 'Especial','Funciones Básicas para el Aprendizaje','1°',1,'Atención y memoria','Focalizar y evocar experiencias mediante el pensamiento y el lenguaje, midiendo la capacidad de atención y el tiempo de concentración.',2,4
WHERE NOT EXISTS (SELECT 1 FROM public.cat_contenidos WHERE nivel='Especial' AND area='Funciones Básicas para el Aprendizaje' AND grado='1°' AND trimestre=1 AND titulo='Atención y memoria');
INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos)
SELECT 'Especial','Funciones Básicas para el Aprendizaje','1°',2,'Reconocimiento sensoperceptivo','Desarrollo y consolidación de la percepción visual, auditiva, táctil, háptica, gustativa, estereognósica, espacio-temporal y de sí mismo.',1,4
WHERE NOT EXISTS (SELECT 1 FROM public.cat_contenidos WHERE nivel='Especial' AND area='Funciones Básicas para el Aprendizaje' AND grado='1°' AND trimestre=2 AND titulo='Reconocimiento sensoperceptivo');
INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos)
SELECT 'Especial','Funciones Básicas para el Aprendizaje','1°',3,'Acción motora intencionada: coordinación visomotora','Expresión gráfica como el dibujo, modelado, pintado, recortado, rasgado, pegado, calcado, reconocimiento dactilológico y otros recursos.',1,4
WHERE NOT EXISTS (SELECT 1 FROM public.cat_contenidos WHERE nivel='Especial' AND area='Funciones Básicas para el Aprendizaje' AND grado='1°' AND trimestre=3 AND titulo='Acción motora intencionada: coordinación visomotora');
INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos)
SELECT 'Especial','Funciones Básicas para el Aprendizaje','2°',1,'Comprensión y lenguaje','Desarrollo lingüístico de repetición de palabras, oraciones y articulación; discriminación de sonidos y diferenciación de género, número, tiempo, negación, orden, pronombres, vocabulario y comprensión de textos.',1,4
WHERE NOT EXISTS (SELECT 1 FROM public.cat_contenidos WHERE nivel='Especial' AND area='Funciones Básicas para el Aprendizaje' AND grado='2°' AND trimestre=1 AND titulo='Comprensión y lenguaje');
INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos)
SELECT 'Especial','Funciones Básicas para el Aprendizaje','2°',1,'Pensamiento reversible y cálculo','Establecer relaciones entre las cosas con procesos de ida y vuelta y construir relaciones aditivas y multiplicativas.',2,4
WHERE NOT EXISTS (SELECT 1 FROM public.cat_contenidos WHERE nivel='Especial' AND area='Funciones Básicas para el Aprendizaje' AND grado='2°' AND trimestre=1 AND titulo='Pensamiento reversible y cálculo');
INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos)
SELECT 'Especial','Funciones Básicas para el Aprendizaje','2°',2,'Resolución de problemas','Planteo de hipótesis y procedimientos para la resolución de diversos problemas tangibles, planificando y detectando errores.',1,4
WHERE NOT EXISTS (SELECT 1 FROM public.cat_contenidos WHERE nivel='Especial' AND area='Funciones Básicas para el Aprendizaje' AND grado='2°' AND trimestre=2 AND titulo='Resolución de problemas');
INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos)
SELECT 'Especial','Funciones Básicas para el Aprendizaje','2°',3,'Acción motora intencionada: coordinación motora, física y musical','Expresión gestual gruesa y postural, imitación de modelos de movimiento y seguimiento de rutinas corporales, acompañando el movimiento con ritmo, melodía y música adecuada.',1,4
WHERE NOT EXISTS (SELECT 1 FROM public.cat_contenidos WHERE nivel='Especial' AND area='Funciones Básicas para el Aprendizaje' AND grado='2°' AND trimestre=3 AND titulo='Acción motora intencionada: coordinación motora, física y musical');
INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos)
SELECT 'Especial','Trabajo Comunitario y Conocimiento Social','1°',1,'Respeto mutuo','Desarrollo práctico de valores de reciprocidad, complementariedad, secuencia de turnos y jerarquía rotativa.',1,4
WHERE NOT EXISTS (SELECT 1 FROM public.cat_contenidos WHERE nivel='Especial' AND area='Trabajo Comunitario y Conocimiento Social' AND grado='1°' AND trimestre=1 AND titulo='Respeto mutuo');
INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos)
SELECT 'Especial','Trabajo Comunitario y Conocimiento Social','1°',1,'Responsabilidad','Asunción de roles y tareas cumpliendo tiempos y normas.',2,4
WHERE NOT EXISTS (SELECT 1 FROM public.cat_contenidos WHERE nivel='Especial' AND area='Trabajo Comunitario y Conocimiento Social' AND grado='1°' AND trimestre=1 AND titulo='Responsabilidad');
INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos)
SELECT 'Especial','Trabajo Comunitario y Conocimiento Social','1°',2,'Sentimiento de pertenencia grupal','Identificación de sí mismo como perteneciente a su comunidad sociocultural.',1,4
WHERE NOT EXISTS (SELECT 1 FROM public.cat_contenidos WHERE nivel='Especial' AND area='Trabajo Comunitario y Conocimiento Social' AND grado='1°' AND trimestre=2 AND titulo='Sentimiento de pertenencia grupal');
INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos)
SELECT 'Especial','Trabajo Comunitario y Conocimiento Social','1°',3,'Brindar ayuda','Aliento y respaldo para un buen rendimiento colectivo.',1,4
WHERE NOT EXISTS (SELECT 1 FROM public.cat_contenidos WHERE nivel='Especial' AND area='Trabajo Comunitario y Conocimiento Social' AND grado='1°' AND trimestre=3 AND titulo='Brindar ayuda');
INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos)
SELECT 'Especial','Trabajo Comunitario y Conocimiento Social','2°',1,'Establecer acuerdos','Habilidad para intercambiar puntos de vista y tomar decisiones sociocomunitarias.',1,4
WHERE NOT EXISTS (SELECT 1 FROM public.cat_contenidos WHERE nivel='Especial' AND area='Trabajo Comunitario y Conocimiento Social' AND grado='2°' AND trimestre=1 AND titulo='Establecer acuerdos');
INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos)
SELECT 'Especial','Trabajo Comunitario y Conocimiento Social','2°',1,'Compartir la fijación de metas','Aplicar normas y modos de funcionamiento y distribuir roles en el grupo.',2,4
WHERE NOT EXISTS (SELECT 1 FROM public.cat_contenidos WHERE nivel='Especial' AND area='Trabajo Comunitario y Conocimiento Social' AND grado='2°' AND trimestre=1 AND titulo='Compartir la fijación de metas');
INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos)
SELECT 'Especial','Trabajo Comunitario y Conocimiento Social','2°',2,'Generar confianza mutua','Establecimiento de interacciones y relaciones interpersonales basadas en la confianza mutua.',1,4
WHERE NOT EXISTS (SELECT 1 FROM public.cat_contenidos WHERE nivel='Especial' AND area='Trabajo Comunitario y Conocimiento Social' AND grado='2°' AND trimestre=2 AND titulo='Generar confianza mutua');
INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos)
SELECT 'Especial','Trabajo Comunitario y Conocimiento Social','2°',3,'Autoevaluación individual y grupal','Habilidad para autoevaluar las acciones y sus consecuencias de forma previa o posterior a la actuación.',1,4
WHERE NOT EXISTS (SELECT 1 FROM public.cat_contenidos WHERE nivel='Especial' AND area='Trabajo Comunitario y Conocimiento Social' AND grado='2°' AND trimestre=3 AND titulo='Autoevaluación individual y grupal');
INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos)
SELECT 'Especial','Comunicación y Lenguajes','1°',1,'Adquisición de nociones pre-verbales','Reproducción de todos los sonidos de su lengua con conciencia fonológica.',1,4
WHERE NOT EXISTS (SELECT 1 FROM public.cat_contenidos WHERE nivel='Especial' AND area='Comunicación y Lenguajes' AND grado='1°' AND trimestre=1 AND titulo='Adquisición de nociones pre-verbales');
INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos)
SELECT 'Especial','Comunicación y Lenguajes','1°',1,'Diferenciación entre dibujo, letra escrita y número','Diferenciación gráfica expresiva y comprensiva del dibujo respecto de las letras y los números, así como de número y letras entre sí.',2,4
WHERE NOT EXISTS (SELECT 1 FROM public.cat_contenidos WHERE nivel='Especial' AND area='Comunicación y Lenguajes' AND grado='1°' AND trimestre=1 AND titulo='Diferenciación entre dibujo, letra escrita y número');
INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos)
SELECT 'Especial','Comunicación y Lenguajes','1°',1,'Adquisición y desarrollo de formas propias de escritura','Expresión gráfica de formas de escritura de la lengua materna usando diversos recursos representacionales vinculados a la identidad personal y familiar.',3,4
WHERE NOT EXISTS (SELECT 1 FROM public.cat_contenidos WHERE nivel='Especial' AND area='Comunicación y Lenguajes' AND grado='1°' AND trimestre=1 AND titulo='Adquisición y desarrollo de formas propias de escritura');
INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos)
SELECT 'Especial','Comunicación y Lenguajes','1°',2,'Reconocimiento del nombre propio escrito','Escritura del propio nombre con diferentes recursos y reconocimiento de las letras que lo forman.',1,4
WHERE NOT EXISTS (SELECT 1 FROM public.cat_contenidos WHERE nivel='Especial' AND area='Comunicación y Lenguajes' AND grado='1°' AND trimestre=2 AND titulo='Reconocimiento del nombre propio escrito');
INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos)
SELECT 'Especial','Comunicación y Lenguajes','1°',2,'Expresar necesidades, sentimientos y preferencias','Promover eventos, encuentros y dinámicas de grupo para la expresión de sentimientos y preferencias personales.',2,4
WHERE NOT EXISTS (SELECT 1 FROM public.cat_contenidos WHERE nivel='Especial' AND area='Comunicación y Lenguajes' AND grado='1°' AND trimestre=2 AND titulo='Expresar necesidades, sentimientos y preferencias');
INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos)
SELECT 'Especial','Comunicación y Lenguajes','1°',3,'Comprensión de consignas verbales de complejidad creciente','Seguir órdenes e instrucciones en secuencias cada vez más complejas.',1,4
WHERE NOT EXISTS (SELECT 1 FROM public.cat_contenidos WHERE nivel='Especial' AND area='Comunicación y Lenguajes' AND grado='1°' AND trimestre=3 AND titulo='Comprensión de consignas verbales de complejidad creciente');
INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos)
SELECT 'Especial','Comunicación y Lenguajes','1°',3,'Comprender las ideas principales de un texto simple','Encuentros de lectura y creación de eventos de diálogo con representación de personajes y roles a partir de la interacción social.',2,4
WHERE NOT EXISTS (SELECT 1 FROM public.cat_contenidos WHERE nivel='Especial' AND area='Comunicación y Lenguajes' AND grado='1°' AND trimestre=3 AND titulo='Comprender las ideas principales de un texto simple');
INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos)
SELECT 'Especial','Comunicación y Lenguajes','2°',1,'Construcción de la lectoescritura hasta la hipótesis silábica','Estructuración de sonidos básicos silábicos de la lengua materna con correspondencia sonora en la escritura de sílabas.',1,4
WHERE NOT EXISTS (SELECT 1 FROM public.cat_contenidos WHERE nivel='Especial' AND area='Comunicación y Lenguajes' AND grado='2°' AND trimestre=1 AND titulo='Construcción de la lectoescritura hasta la hipótesis silábica');
INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos)
SELECT 'Especial','Comunicación y Lenguajes','2°',1,'Leer palabras y comprender su significado','Didáctica con métodos diversos: silábicos, globales y textualizados.',2,4
WHERE NOT EXISTS (SELECT 1 FROM public.cat_contenidos WHERE nivel='Especial' AND area='Comunicación y Lenguajes' AND grado='2°' AND trimestre=1 AND titulo='Leer palabras y comprender su significado');
INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos)
SELECT 'Especial','Comunicación y Lenguajes','2°',2,'Organizar y comunicar una información','Utilización intencional del lenguaje para informar, comunicar, intercambiar, plantear un problema o describir una situación.',1,4
WHERE NOT EXISTS (SELECT 1 FROM public.cat_contenidos WHERE nivel='Especial' AND area='Comunicación y Lenguajes' AND grado='2°' AND trimestre=2 AND titulo='Organizar y comunicar una información');
INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos)
SELECT 'Especial','Comunicación y Lenguajes','2°',2,'Escuchar, comprender y re-narrar textos','Reproducción textual mediante la verbalización, desarrollando la memoria auditiva y escénica.',2,4
WHERE NOT EXISTS (SELECT 1 FROM public.cat_contenidos WHERE nivel='Especial' AND area='Comunicación y Lenguajes' AND grado='2°' AND trimestre=2 AND titulo='Escuchar, comprender y re-narrar textos');
INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos)
SELECT 'Especial','Comunicación y Lenguajes','2°',3,'Iniciación en reglas gramaticales','Comprensión del sentido secuencial y sincrónico de la organización del lenguaje: punto, aparte, pausa e idea central.',1,4
WHERE NOT EXISTS (SELECT 1 FROM public.cat_contenidos WHERE nivel='Especial' AND area='Comunicación y Lenguajes' AND grado='2°' AND trimestre=3 AND titulo='Iniciación en reglas gramaticales');
INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos)
SELECT 'Especial','Comunicación y Lenguajes','3°',1,'Desarrollo de formas convencionales de escritura','Ejercicios de pre-escritura y escrituras convencionales.',1,4
WHERE NOT EXISTS (SELECT 1 FROM public.cat_contenidos WHERE nivel='Especial' AND area='Comunicación y Lenguajes' AND grado='3°' AND trimestre=1 AND titulo='Desarrollo de formas convencionales de escritura');
INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos)
SELECT 'Especial','Comunicación y Lenguajes','3°',1,'Reconocimiento de nombres propios y de otras personas','Ejercicios de identificación de sí mismo y de personas cercanas con recursos didácticos gráficos y narrativos.',2,4
WHERE NOT EXISTS (SELECT 1 FROM public.cat_contenidos WHERE nivel='Especial' AND area='Comunicación y Lenguajes' AND grado='3°' AND trimestre=1 AND titulo='Reconocimiento de nombres propios y de otras personas');
INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos)
SELECT 'Especial','Comunicación y Lenguajes','3°',1,'Reflexión sobre el lenguaje ortográfico','Ejercicios de lectura de textos, reproducción textual y creación de textos cortos con atención a la temporalidad, mayúsculas y signos de puntuación.',3,4
WHERE NOT EXISTS (SELECT 1 FROM public.cat_contenidos WHERE nivel='Especial' AND area='Comunicación y Lenguajes' AND grado='3°' AND trimestre=1 AND titulo='Reflexión sobre el lenguaje ortográfico');
INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos)
SELECT 'Especial','Comunicación y Lenguajes','3°',2,'Escucha comprensiva, evocación y re-narración','Escucha de textos breves para evocar y re-narrar con apoyo gráfico, en agrupaciones de estudiantes y trabajos individuales.',1,4
WHERE NOT EXISTS (SELECT 1 FROM public.cat_contenidos WHERE nivel='Especial' AND area='Comunicación y Lenguajes' AND grado='3°' AND trimestre=2 AND titulo='Escucha comprensiva, evocación y re-narración');
INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos)
SELECT 'Especial','Comunicación y Lenguajes','3°',2,'Lectura de imágenes sociales y normas de seguridad','Interpretación de señalética, señales de tránsito, circulación y transporte, y normas de vialidad de peatones y automóviles.',2,4
WHERE NOT EXISTS (SELECT 1 FROM public.cat_contenidos WHERE nivel='Especial' AND area='Comunicación y Lenguajes' AND grado='3°' AND trimestre=2 AND titulo='Lectura de imágenes sociales y normas de seguridad');
INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos)
SELECT 'Especial','Comunicación y Lenguajes','3°',3,'Interpretación de medios de comunicación','Escucha e interpretación correcta de mensajes radiales, televisivos, escritos y por vía virtual.',1,4
WHERE NOT EXISTS (SELECT 1 FROM public.cat_contenidos WHERE nivel='Especial' AND area='Comunicación y Lenguajes' AND grado='3°' AND trimestre=3 AND titulo='Interpretación de medios de comunicación');
INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos)
SELECT 'Especial','Comunicación y Lenguajes','3°',3,'Comunicación de ideas, necesidades y preferencias con claridad','Promoción de espacios de conversación, opinión, participación, decisión y planificación.',2,4
WHERE NOT EXISTS (SELECT 1 FROM public.cat_contenidos WHERE nivel='Especial' AND area='Comunicación y Lenguajes' AND grado='3°' AND trimestre=3 AND titulo='Comunicación de ideas, necesidades y preferencias con claridad');
INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos)
SELECT 'Especial','Comunicación y Lenguajes','4°',1,'Producir y transmitir mensajes orales claros y coherentes','Establecer diálogos retroalimentarios entre maestra y estudiante y elaborar consignas, mensajes y slogans para distintas finalidades.',1,4
WHERE NOT EXISTS (SELECT 1 FROM public.cat_contenidos WHERE nivel='Especial' AND area='Comunicación y Lenguajes' AND grado='4°' AND trimestre=1 AND titulo='Producir y transmitir mensajes orales claros y coherentes');
INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos)
SELECT 'Especial','Comunicación y Lenguajes','4°',1,'Acceso a una lectoescritura silábica y alfabética','Desarrollo de procesos de lectura grupal, individual, en silencio y en voz alta.',2,4
WHERE NOT EXISTS (SELECT 1 FROM public.cat_contenidos WHERE nivel='Especial' AND area='Comunicación y Lenguajes' AND grado='4°' AND trimestre=1 AND titulo='Acceso a una lectoescritura silábica y alfabética');
INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos)
SELECT 'Especial','Comunicación y Lenguajes','4°',1,'Escucha comprensiva de palabras y oraciones','Interpretación de textos, mensajes iconográficos e ideas transmitidas en forma de noticia, artículo periodístico o entrevista.',3,4
WHERE NOT EXISTS (SELECT 1 FROM public.cat_contenidos WHERE nivel='Especial' AND area='Comunicación y Lenguajes' AND grado='4°' AND trimestre=1 AND titulo='Escucha comprensiva de palabras y oraciones');
INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos)
SELECT 'Especial','Comunicación y Lenguajes','4°',2,'Reconocimiento de elementos textuales explícitos','Identificar personajes y acciones principales mediante la dramatización de dramas o comedias presentados de forma escrita.',1,4
WHERE NOT EXISTS (SELECT 1 FROM public.cat_contenidos WHERE nivel='Especial' AND area='Comunicación y Lenguajes' AND grado='4°' AND trimestre=2 AND titulo='Reconocimiento de elementos textuales explícitos');
INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos)
SELECT 'Especial','Comunicación y Lenguajes','4°',2,'Reconocimiento de títulos y temas de distintos textos','Lectura e interpretación de distintos textos o estructuras textuales de forma grupal y familiar.',2,4
WHERE NOT EXISTS (SELECT 1 FROM public.cat_contenidos WHERE nivel='Especial' AND area='Comunicación y Lenguajes' AND grado='4°' AND trimestre=2 AND titulo='Reconocimiento de títulos y temas de distintos textos');
INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos)
SELECT 'Especial','Comunicación y Lenguajes','4°',2,'Reconocimiento de normas y reglas gramaticales','Análisis de relaciones ortográficas, signos de puntuación, construcción sintáctica, diptongos, triptongos, palabras agudas, esdrújulas y uso de la tilde.',3,4
WHERE NOT EXISTS (SELECT 1 FROM public.cat_contenidos WHERE nivel='Especial' AND area='Comunicación y Lenguajes' AND grado='4°' AND trimestre=2 AND titulo='Reconocimiento de normas y reglas gramaticales');
INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos)
SELECT 'Especial','Comunicación y Lenguajes','4°',3,'Armado de oraciones significativas de forma coherente','Aplicación del algoritmo que elija el estudiante y profundización del análisis del propio algoritmo y de otras formas expresivas.',1,4
WHERE NOT EXISTS (SELECT 1 FROM public.cat_contenidos WHERE nivel='Especial' AND area='Comunicación y Lenguajes' AND grado='4°' AND trimestre=3 AND titulo='Armado de oraciones significativas de forma coherente');
INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos)
SELECT 'Especial','Comunicación y Lenguajes','4°',3,'Inicio en el uso de relaciones semánticas','Aplicar juegos adecuados a la comprensión de sinónimos por relaciones de igualdad y antónimos por relaciones de diferencia.',2,4
WHERE NOT EXISTS (SELECT 1 FROM public.cat_contenidos WHERE nivel='Especial' AND area='Comunicación y Lenguajes' AND grado='4°' AND trimestre=3 AND titulo='Inicio en el uso de relaciones semánticas');
INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos)
SELECT 'Especial','Comunicación y Lenguajes','4°',3,'Inicio en el orden alfabético','Utilización de expresiones grupales de creatividad como acrósticos y otros recursos.',3,4
WHERE NOT EXISTS (SELECT 1 FROM public.cat_contenidos WHERE nivel='Especial' AND area='Comunicación y Lenguajes' AND grado='4°' AND trimestre=3 AND titulo='Inicio en el orden alfabético');
INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos)
SELECT 'Especial','Comunicación y Lenguajes','5°',1,'Compartir la lectura y comentarios de una obra literaria','Procesos de decisión comunitaria para elegir una obra literaria, con lectura, discusión, debate y conclusión escrita, hablada y gráfica.',1,4
WHERE NOT EXISTS (SELECT 1 FROM public.cat_contenidos WHERE nivel='Especial' AND area='Comunicación y Lenguajes' AND grado='5°' AND trimestre=1 AND titulo='Compartir la lectura y comentarios de una obra literaria');
INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos)
SELECT 'Especial','Comunicación y Lenguajes','5°',1,'Elaboración de textos cortos con apoyo gráfico','Elección comunitaria de temas y desarrollo de textos cortos descriptivos, analíticos, informativos y explicativos con ilustraciones.',2,4
WHERE NOT EXISTS (SELECT 1 FROM public.cat_contenidos WHERE nivel='Especial' AND area='Comunicación y Lenguajes' AND grado='5°' AND trimestre=1 AND titulo='Elaboración de textos cortos con apoyo gráfico');
INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos)
SELECT 'Especial','Comunicación y Lenguajes','5°',2,'Ejercicio de la escucha comprensiva','Cuentos orales cortos y largos explicados en dibujos, secuencia de gráficos e ilustraciones con pintura y fotografía.',1,4
WHERE NOT EXISTS (SELECT 1 FROM public.cat_contenidos WHERE nivel='Especial' AND area='Comunicación y Lenguajes' AND grado='5°' AND trimestre=2 AND titulo='Ejercicio de la escucha comprensiva');
INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos)
SELECT 'Especial','Comunicación y Lenguajes','5°',2,'Realización de la lectura de imágenes simples','Presentación de imágenes aisladas y secuencias, con lectura de expresiones faciales, mensajes corporales y señas.',2,4
WHERE NOT EXISTS (SELECT 1 FROM public.cat_contenidos WHERE nivel='Especial' AND area='Comunicación y Lenguajes' AND grado='5°' AND trimestre=2 AND titulo='Realización de la lectura de imágenes simples');
INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos)
SELECT 'Especial','Comunicación y Lenguajes','5°',3,'Escribir y leer con soporte de imágenes y pictogramas','Desarrollo y uso de códigos de escritura iconográfica para mensajes especiales y manejo del Método Doman Avanzado.',1,4
WHERE NOT EXISTS (SELECT 1 FROM public.cat_contenidos WHERE nivel='Especial' AND area='Comunicación y Lenguajes' AND grado='5°' AND trimestre=3 AND titulo='Escribir y leer con soporte de imágenes y pictogramas');
INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos)
SELECT 'Especial','Comunicación y Lenguajes','5°',3,'Empleo de fórmulas de relación social','Establecimiento comunitario de normas de interacción social con fórmulas como por favor, gracias, permiso y saludos.',2,4
WHERE NOT EXISTS (SELECT 1 FROM public.cat_contenidos WHERE nivel='Especial' AND area='Comunicación y Lenguajes' AND grado='5°' AND trimestre=3 AND titulo='Empleo de fórmulas de relación social');
INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos)
SELECT 'Especial','Comunicación y Lenguajes','6°',1,'Comunicación con códigos lingüísticos y no lingüísticos','Utilización de la comunicación gestual y de la explicación verbal y lingüística para transmitir mensajes en situaciones cotidianas.',1,4
WHERE NOT EXISTS (SELECT 1 FROM public.cat_contenidos WHERE nivel='Especial' AND area='Comunicación y Lenguajes' AND grado='6°' AND trimestre=1 AND titulo='Comunicación con códigos lingüísticos y no lingüísticos');
INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos)
SELECT 'Especial','Comunicación y Lenguajes','6°',1,'Participación espontánea en conversaciones con objetivos','Organización de grupos de charla y debate sobre temas cotidianos, fortaleciendo la participación de los miembros.',2,4
WHERE NOT EXISTS (SELECT 1 FROM public.cat_contenidos WHERE nivel='Especial' AND area='Comunicación y Lenguajes' AND grado='6°' AND trimestre=1 AND titulo='Participación espontánea en conversaciones con objetivos');
INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos)
SELECT 'Especial','Comunicación y Lenguajes','6°',1,'Ejercicio de la escucha comprensiva','Oferta de espacios de escucha dirigida por medios audiovisuales, cine, novela, información y noticias.',3,4
WHERE NOT EXISTS (SELECT 1 FROM public.cat_contenidos WHERE nivel='Especial' AND area='Comunicación y Lenguajes' AND grado='6°' AND trimestre=1 AND titulo='Ejercicio de la escucha comprensiva');
INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos)
SELECT 'Especial','Comunicación y Lenguajes','6°',2,'Realización de lectura de imágenes simples','Lectura de imágenes pictográficas y monumentales del contexto con elaboración de textos propios.',1,4
WHERE NOT EXISTS (SELECT 1 FROM public.cat_contenidos WHERE nivel='Especial' AND area='Comunicación y Lenguajes' AND grado='6°' AND trimestre=2 AND titulo='Realización de lectura de imágenes simples');
INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos)
SELECT 'Especial','Comunicación y Lenguajes','6°',2,'Escucha de cuentos cortos y capacidad de re-narrar','Espacios grupales y abiertos para contar y narrar cuentos cortos.',2,4
WHERE NOT EXISTS (SELECT 1 FROM public.cat_contenidos WHERE nivel='Especial' AND area='Comunicación y Lenguajes' AND grado='6°' AND trimestre=2 AND titulo='Escucha de cuentos cortos y capacidad de re-narrar');
INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos)
SELECT 'Especial','Comunicación y Lenguajes','6°',3,'Acceso a la lectoescritura alfabética con apoyo','Promover el acceso al sistema de representación de palabras o ideas por medio de letras y otros signos gráficos convencionales, partiendo del lenguaje oral.',1,4
WHERE NOT EXISTS (SELECT 1 FROM public.cat_contenidos WHERE nivel='Especial' AND area='Comunicación y Lenguajes' AND grado='6°' AND trimestre=3 AND titulo='Acceso a la lectoescritura alfabética con apoyo');
INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos)
SELECT 'Especial','Comunicación y Lenguajes','6°',3,'Empleo de distintos medios de comunicación social','Uso del teléfono celular, la prensa y la televisión en sus dimensiones social, educativa, comercial, cultural, recreativa e informativa, así como las redes sociales.',2,4
WHERE NOT EXISTS (SELECT 1 FROM public.cat_contenidos WHERE nivel='Especial' AND area='Comunicación y Lenguajes' AND grado='6°' AND trimestre=3 AND titulo='Empleo de distintos medios de comunicación social');
INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos)
SELECT 'Especial','Matemática','1°',1,'Organización del espacio físico y gráfico','Comprensión de rutas y espacios del lugar donde se vive, de la unidad educativa y espacios inmediatos, con manejo de mapas simples y de la ciudad.',1,4
WHERE NOT EXISTS (SELECT 1 FROM public.cat_contenidos WHERE nivel='Especial' AND area='Matemática' AND grado='1°' AND trimestre=1 AND titulo='Organización del espacio físico y gráfico');
INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos)
SELECT 'Especial','Matemática','1°',1,'Cuantificadores de temporalidad y espacialidad','Uso de relaciones espacio-temporales: cerca-lejos, arriba-abajo, encima-debajo, dentro-fuera, adelante-atrás y antes-después.',2,4
WHERE NOT EXISTS (SELECT 1 FROM public.cat_contenidos WHERE nivel='Especial' AND area='Matemática' AND grado='1°' AND trimestre=1 AND titulo='Cuantificadores de temporalidad y espacialidad');
INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos)
SELECT 'Especial','Matemática','1°',2,'Exploración de formas geométricas básicas','Juego con figuras como círculos, triángulos y cuadrados con ayuda de espacios públicos.',1,4
WHERE NOT EXISTS (SELECT 1 FROM public.cat_contenidos WHERE nivel='Especial' AND area='Matemática' AND grado='1°' AND trimestre=2 AND titulo='Exploración de formas geométricas básicas');
INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos)
SELECT 'Especial','Matemática','1°',2,'Habilidades prenuméricas: correspondencia, clasificación y seriación','La correspondencia uno a uno como base de la equivalencia cardinal y la clasificación, y la seriación como base del valor ordinal.',2,4
WHERE NOT EXISTS (SELECT 1 FROM public.cat_contenidos WHERE nivel='Especial' AND area='Matemática' AND grado='1°' AND trimestre=2 AND titulo='Habilidades prenuméricas: correspondencia, clasificación y seriación');
INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos)
SELECT 'Especial','Matemática','1°',3,'Exploración de la función social del número','Situaciones que promuevan la comprensión de las funciones de intercambio, territorio, economía y producción.',1,4
WHERE NOT EXISTS (SELECT 1 FROM public.cat_contenidos WHERE nivel='Especial' AND area='Matemática' AND grado='1°' AND trimestre=3 AND titulo='Exploración de la función social del número');
INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos)
SELECT 'Especial','Matemática','2°',1,'Organización del espacio de representación gráfica','Ubicación en el plano gráfico de cuadrantes a través de diversas actividades.',1,4
WHERE NOT EXISTS (SELECT 1 FROM public.cat_contenidos WHERE nivel='Especial' AND area='Matemática' AND grado='2°' AND trimestre=1 AND titulo='Organización del espacio de representación gráfica');
INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos)
SELECT 'Especial','Matemática','2°',1,'Reconocimiento de números naturales, ordinalidad y cardinalidad','Reconocimiento de números escritos y establecimiento de la potencia cardinal y el lugar ordinal.',2,4
WHERE NOT EXISTS (SELECT 1 FROM public.cat_contenidos WHERE nivel='Especial' AND area='Matemática' AND grado='2°' AND trimestre=1 AND titulo='Reconocimiento de números naturales, ordinalidad y cardinalidad');
INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos)
SELECT 'Especial','Matemática','2°',2,'Comprensión de las relaciones aditivas','Inicio en la resolución de problemas aplicando sumas y restas simples con materiales diversos.',1,4
WHERE NOT EXISTS (SELECT 1 FROM public.cat_contenidos WHERE nivel='Especial' AND area='Matemática' AND grado='2°' AND trimestre=2 AND titulo='Comprensión de las relaciones aditivas');
INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos)
SELECT 'Especial','Matemática','2°',2,'Nociones de medición y peso','Resolución de contradicciones entre peso y volumen utilizando materiales diferentes.',2,4
WHERE NOT EXISTS (SELECT 1 FROM public.cat_contenidos WHERE nivel='Especial' AND area='Matemática' AND grado='2°' AND trimestre=2 AND titulo='Nociones de medición y peso');
INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos)
SELECT 'Especial','Matemática','2°',3,'Características de las figuras geométricas','Uso de círculos, cuadrados y triángulos en la estructuración de la realidad.',1,4
WHERE NOT EXISTS (SELECT 1 FROM public.cat_contenidos WHERE nivel='Especial' AND area='Matemática' AND grado='2°' AND trimestre=3 AND titulo='Características de las figuras geométricas');
INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos)
SELECT 'Especial','Matemática','2°',3,'Reconocimiento social de monedas y billetes','Visitas a mercados para practicar el intercambio y el uso de la moneda de uso corriente.',2,4
WHERE NOT EXISTS (SELECT 1 FROM public.cat_contenidos WHERE nivel='Especial' AND area='Matemática' AND grado='2°' AND trimestre=3 AND titulo='Reconocimiento social de monedas y billetes');
INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos)
SELECT 'Especial','Matemática','3°',1,'Organización del espacio en relación a sí mismo y a los otros','Orientación geográfica, desarrollo de mapas de ubicación y de tránsito en la institución y manejo de adjetivos de ubicación espacial.',1,4
WHERE NOT EXISTS (SELECT 1 FROM public.cat_contenidos WHERE nivel='Especial' AND area='Matemática' AND grado='3°' AND trimestre=1 AND titulo='Organización del espacio en relación a sí mismo y a los otros');
INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos)
SELECT 'Especial','Matemática','3°',1,'Reconocimiento de medidas de tiempo','Medidas usuales: segundo, minuto, hora, día, semana, quincena y mes.',2,4
WHERE NOT EXISTS (SELECT 1 FROM public.cat_contenidos WHERE nivel='Especial' AND area='Matemática' AND grado='3°' AND trimestre=1 AND titulo='Reconocimiento de medidas de tiempo');
INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos)
SELECT 'Especial','Matemática','3°',2,'Iniciación en la lectura y escritura del número natural','Uso de elementos del propio cuerpo, luego del entorno inmediato y luego de objetos neutrales para contar.',1,4
WHERE NOT EXISTS (SELECT 1 FROM public.cat_contenidos WHERE nivel='Especial' AND area='Matemática' AND grado='3°' AND trimestre=2 AND titulo='Iniciación en la lectura y escritura del número natural');
INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos)
SELECT 'Especial','Matemática','3°',2,'Resolución de situaciones problemáticas de la vida cotidiana','Planteamiento de problemas cotidianos y formulación previa de soluciones con recursos representacionales, simbólicos, gráficos y verbales.',2,4
WHERE NOT EXISTS (SELECT 1 FROM public.cat_contenidos WHERE nivel='Especial' AND area='Matemática' AND grado='3°' AND trimestre=2 AND titulo='Resolución de situaciones problemáticas de la vida cotidiana');
INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos)
SELECT 'Especial','Matemática','3°',3,'Propiedades geométricas de los cuerpos','Encontrar las cualidades y propiedades geométricas de los cuerpos en el manejo cotidiano de objetos, herramientas y medios.',1,4
WHERE NOT EXISTS (SELECT 1 FROM public.cat_contenidos WHERE nivel='Especial' AND area='Matemática' AND grado='3°' AND trimestre=3 AND titulo='Propiedades geométricas de los cuerpos');
INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos)
SELECT 'Especial','Matemática','4°',1,'Reconocimiento y empleo de números naturales','Designación oral y representación escrita de distintas relaciones numéricas y aritméticas ligadas a temas concretos.',1,4
WHERE NOT EXISTS (SELECT 1 FROM public.cat_contenidos WHERE nivel='Especial' AND area='Matemática' AND grado='4°' AND trimestre=1 AND titulo='Reconocimiento y empleo de números naturales');
INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos)
SELECT 'Especial','Matemática','4°',1,'Nociones temporales: calendario y duraciones','Trimestre, semestre, año y año bisiesto, y duraciones mayores: bienio, trienio, lustro, década, siglo y milenio.',2,4
WHERE NOT EXISTS (SELECT 1 FROM public.cat_contenidos WHERE nivel='Especial' AND area='Matemática' AND grado='4°' AND trimestre=1 AND titulo='Nociones temporales: calendario y duraciones');
INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos)
SELECT 'Especial','Matemática','4°',2,'Efectuación de suma y resta','Establecer relaciones aditivas dinámicas con recursos concretos y algoritmos de ida y vuelta, usando también el Origami.',1,4
WHERE NOT EXISTS (SELECT 1 FROM public.cat_contenidos WHERE nivel='Especial' AND area='Matemática' AND grado='4°' AND trimestre=2 AND titulo='Efectuación de suma y resta');
INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos)
SELECT 'Especial','Matemática','4°',2,'Resolución de problemáticas simples de la vida cotidiana','Planificación de actividades comunitarias que impliquen relaciones aritméticas, aditivas y distributivas.',2,4
WHERE NOT EXISTS (SELECT 1 FROM public.cat_contenidos WHERE nivel='Especial' AND area='Matemática' AND grado='4°' AND trimestre=2 AND titulo='Resolución de problemáticas simples de la vida cotidiana');
INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos)
SELECT 'Especial','Matemática','4°',3,'Identificación y reproducción de figuras geométricas','Trabajos grupales y comunitarios usando círculo, cuadrado y triángulo en jardinería, decorado de ambientes y producción de materiales.',1,4
WHERE NOT EXISTS (SELECT 1 FROM public.cat_contenidos WHERE nivel='Especial' AND area='Matemática' AND grado='4°' AND trimestre=3 AND titulo='Identificación y reproducción de figuras geométricas');
INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos)
SELECT 'Especial','Matemática','4°',3,'Reconocimiento de billetes y monedas de uso corriente','Empleo de acciones en la vida diaria y actividades extracurriculares de organización social.',2,4
WHERE NOT EXISTS (SELECT 1 FROM public.cat_contenidos WHERE nivel='Especial' AND area='Matemática' AND grado='4°' AND trimestre=3 AND titulo='Reconocimiento de billetes y monedas de uso corriente');
INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos)
SELECT 'Especial','Matemática','5°',1,'Manejo de números naturales dentro de una serie numérica','Utilización de la lógica de organización de la base 10 y comprensión del uno como un todo.',1,4
WHERE NOT EXISTS (SELECT 1 FROM public.cat_contenidos WHERE nivel='Especial' AND area='Matemática' AND grado='5°' AND trimestre=1 AND titulo='Manejo de números naturales dentro de una serie numérica');
INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos)
SELECT 'Especial','Matemática','5°',1,'Nociones temporales: día, semana y mes','Establecimiento comunitario de planes semanales y de metas de aprendizaje y participación con plazos mensuales.',2,4
WHERE NOT EXISTS (SELECT 1 FROM public.cat_contenidos WHERE nivel='Especial' AND area='Matemática' AND grado='5°' AND trimestre=1 AND titulo='Nociones temporales: día, semana y mes');
INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos)
SELECT 'Especial','Matemática','5°',1,'Ubicación espacial y trazo de recorridos en planos gráficos','Elaboración grupal e individual de planos y mapas de visitas, salidas y recorridos de la unidad educativa.',3,4
WHERE NOT EXISTS (SELECT 1 FROM public.cat_contenidos WHERE nivel='Especial' AND area='Matemática' AND grado='5°' AND trimestre=1 AND titulo='Ubicación espacial y trazo de recorridos en planos gráficos');
INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos)
SELECT 'Especial','Matemática','5°',2,'Unidades de medida de longitud, capacidad y peso','Uso de medidas relacionadas con el cuerpo como el pie, el codo y la cuarta según el contexto sociocultural.',1,4
WHERE NOT EXISTS (SELECT 1 FROM public.cat_contenidos WHERE nivel='Especial' AND area='Matemática' AND grado='5°' AND trimestre=2 AND titulo='Unidades de medida de longitud, capacidad y peso');
INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos)
SELECT 'Especial','Matemática','5°',2,'Comparación de características de las figuras geométricas','Descripciones verbales y gráficas del círculo, cuadrado y triángulo, y comprensión de la cruz con materiales concretos.',2,4
WHERE NOT EXISTS (SELECT 1 FROM public.cat_contenidos WHERE nivel='Especial' AND area='Matemática' AND grado='5°' AND trimestre=2 AND titulo='Comparación de características de las figuras geométricas');
INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos)
SELECT 'Especial','Matemática','5°',3,'Resolución de problemas seleccionando el tipo de cálculo','Cálculo de relaciones cognitivas, poblacionales, de financiamiento y de organización social en proyectos sociocomunitarios productivos.',1,4
WHERE NOT EXISTS (SELECT 1 FROM public.cat_contenidos WHERE nivel='Especial' AND area='Matemática' AND grado='5°' AND trimestre=3 AND titulo='Resolución de problemas seleccionando el tipo de cálculo');
INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos)
SELECT 'Especial','Matemática','5°',3,'Sistema monetario: equivalencias entre monedas y billetes','Planificación de actividades que requieran la compra de insumos para todas y todos, incluyendo el apthapi comunitario.',2,4
WHERE NOT EXISTS (SELECT 1 FROM public.cat_contenidos WHERE nivel='Especial' AND area='Matemática' AND grado='5°' AND trimestre=3 AND titulo='Sistema monetario: equivalencias entre monedas y billetes');
INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos)
SELECT 'Especial','Matemática','6°',1,'Manejo de números racionales','Combinatorias con fracciones y decimales, potencias y relaciones numéricas.',1,4
WHERE NOT EXISTS (SELECT 1 FROM public.cat_contenidos WHERE nivel='Especial' AND area='Matemática' AND grado='6°' AND trimestre=1 AND titulo='Manejo de números racionales');
INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos)
SELECT 'Especial','Matemática','6°',1,'Nociones temporales: calendario y duraciones','Cálculo de tiempos sociales, personales e históricos con uso de cronogramas.',2,4
WHERE NOT EXISTS (SELECT 1 FROM public.cat_contenidos WHERE nivel='Especial' AND area='Matemática' AND grado='6°' AND trimestre=1 AND titulo='Nociones temporales: calendario y duraciones');
INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos)
SELECT 'Especial','Matemática','6°',1,'Ubicación espacial en planos gráficos','Elaboración y uso de planos de la ciudad y visita a otras ciudades o poblaciones con mapas.',3,4
WHERE NOT EXISTS (SELECT 1 FROM public.cat_contenidos WHERE nivel='Especial' AND area='Matemática' AND grado='6°' AND trimestre=1 AND titulo='Ubicación espacial en planos gráficos');
INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos)
SELECT 'Especial','Matemática','6°',2,'Unidades de medida de longitud, capacidad y peso','Uso de medidas artificiales como milímetro, centímetro, metro y kilómetro, y estimación de longitudes, áreas, volumen, tiempo, temperatura y peso.',1,4
WHERE NOT EXISTS (SELECT 1 FROM public.cat_contenidos WHERE nivel='Especial' AND area='Matemática' AND grado='6°' AND trimestre=2 AND titulo='Unidades de medida de longitud, capacidad y peso');
INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos)
SELECT 'Especial','Matemática','6°',2,'Relaciones de cantidad y proporcionalidad','Contar y apreciar proporciones a través del cuerpo, ábacos y yupana, y usar tejidos culturalmente tradicionales para el conteo.',2,4
WHERE NOT EXISTS (SELECT 1 FROM public.cat_contenidos WHERE nivel='Especial' AND area='Matemática' AND grado='6°' AND trimestre=2 AND titulo='Relaciones de cantidad y proporcionalidad');
INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos)
SELECT 'Especial','Matemática','6°',2,'Resolución de problemáticas aritméticas','Aplicación de la suma, resta, multiplicación y división con y sin recursos concretos.',3,4
WHERE NOT EXISTS (SELECT 1 FROM public.cat_contenidos WHERE nivel='Especial' AND area='Matemática' AND grado='6°' AND trimestre=2 AND titulo='Resolución de problemáticas aritméticas');
INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos)
SELECT 'Especial','Matemática','6°',3,'Operaciones de multiplicación y división e inicio del pensamiento abstracto','Resolución mental de problemas y establecimiento de relaciones reversibles aditivas y multiplicativas con relaciones inversas.',1,4
WHERE NOT EXISTS (SELECT 1 FROM public.cat_contenidos WHERE nivel='Especial' AND area='Matemática' AND grado='6°' AND trimestre=3 AND titulo='Operaciones de multiplicación y división e inicio del pensamiento abstracto');
INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos)
SELECT 'Especial','Matemática','6°',3,'Sistema monetario: equivalencias entre monedas y billetes','Manejo de dinero en situaciones cotidianas de la vida.',2,4
WHERE NOT EXISTS (SELECT 1 FROM public.cat_contenidos WHERE nivel='Especial' AND area='Matemática' AND grado='6°' AND trimestre=3 AND titulo='Sistema monetario: equivalencias entre monedas y billetes');
INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos)
SELECT 'Especial','Ciencias Naturales','1°',1,'Características de los animales','Conocimiento y descripción de los animales domésticos del entorno y de los animales perjudiciales, y cómo controlar su reproducción.',1,4
WHERE NOT EXISTS (SELECT 1 FROM public.cat_contenidos WHERE nivel='Especial' AND area='Ciencias Naturales' AND grado='1°' AND trimestre=1 AND titulo='Características de los animales');
INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos)
SELECT 'Especial','Ciencias Naturales','1°',1,'Reconocimiento del propio cuerpo y el de otros','Nombramiento de la funcionalidad de cada parte del cuerpo, la identidad de género, la funcionalidad reproductiva, los ciclos menstruales y las medidas de bioseguridad.',2,4
WHERE NOT EXISTS (SELECT 1 FROM public.cat_contenidos WHERE nivel='Especial' AND area='Ciencias Naturales' AND grado='1°' AND trimestre=1 AND titulo='Reconocimiento del propio cuerpo y el de otros');
INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos)
SELECT 'Especial','Ciencias Naturales','1°',2,'Hábitos elementales de cuidado de la salud y situaciones de riesgo','Práctica de higienización de manos, dientes y oídos, conservación de alimentos y protocolos de bioseguridad ante emergencias y riesgos.',1,4
WHERE NOT EXISTS (SELECT 1 FROM public.cat_contenidos WHERE nivel='Especial' AND area='Ciencias Naturales' AND grado='1°' AND trimestre=2 AND titulo='Hábitos elementales de cuidado de la salud y situaciones de riesgo');
INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos)
SELECT 'Especial','Ciencias Naturales','1°',3,'Características de materiales, líquidos y sólidos','Descripción de materiales y diferenciación entre líquidos bebibles y no bebibles y sólidos que se ingieren y otros que no.',1,4
WHERE NOT EXISTS (SELECT 1 FROM public.cat_contenidos WHERE nivel='Especial' AND area='Ciencias Naturales' AND grado='1°' AND trimestre=3 AND titulo='Características de materiales, líquidos y sólidos');
INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos)
SELECT 'Especial','Ciencias Naturales','2°',1,'Características de los seres vivos y su ambiente','Visualización y descripción de animales, vegetales y minerales del territorio a través de la ilustración, el dibujo y la descripción verbal.',1,4
WHERE NOT EXISTS (SELECT 1 FROM public.cat_contenidos WHERE nivel='Especial' AND area='Ciencias Naturales' AND grado='2°' AND trimestre=1 AND titulo='Características de los seres vivos y su ambiente');
INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos)
SELECT 'Especial','Ciencias Naturales','2°',1,'Importancia de la higiene y alimentación para la salud','Prácticas de higiene alimentaria, cuidado y conservación de los alimentos, y desecho sistemático e inteligente de residuos.',2,4
WHERE NOT EXISTS (SELECT 1 FROM public.cat_contenidos WHERE nivel='Especial' AND area='Ciencias Naturales' AND grado='2°' AND trimestre=1 AND titulo='Importancia de la higiene y alimentación para la salud');
INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos)
SELECT 'Especial','Ciencias Naturales','2°',2,'Curiosidad sobre los cambios del mundo natural','Exploración de cambios físicos, climáticos y fisiológicos ejemplificados de diversas maneras concretas.',1,4
WHERE NOT EXISTS (SELECT 1 FROM public.cat_contenidos WHERE nivel='Especial' AND area='Ciencias Naturales' AND grado='2°' AND trimestre=2 AND titulo='Curiosidad sobre los cambios del mundo natural');
INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos)
SELECT 'Especial','Ciencias Naturales','2°',2,'Cambios externos e internos del propio cuerpo y el de otros','Exploración concreta y representada mediante el dibujo, estableciendo las funcionalidades masculina y femenina de los seres humanos.',2,4
WHERE NOT EXISTS (SELECT 1 FROM public.cat_contenidos WHERE nivel='Especial' AND area='Ciencias Naturales' AND grado='2°' AND trimestre=2 AND titulo='Cambios externos e internos del propio cuerpo y el de otros');
INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos)
SELECT 'Especial','Ciencias Naturales','2°',3,'Respeto a la vida y cuidado de la Madre Tierra','Actividades de selección de desechos orgánicos, plásticos, papel, metal y tóxicos, y reciclado de elementos recuperables.',1,4
WHERE NOT EXISTS (SELECT 1 FROM public.cat_contenidos WHERE nivel='Especial' AND area='Ciencias Naturales' AND grado='2°' AND trimestre=3 AND titulo='Respeto a la vida y cuidado de la Madre Tierra');
INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos)
SELECT 'Especial','Ciencias Naturales','2°',3,'Características de los materiales: la luz','Explorar el fenómeno de la luz natural, artificial, diurna y nocturna.',2,4
WHERE NOT EXISTS (SELECT 1 FROM public.cat_contenidos WHERE nivel='Especial' AND area='Ciencias Naturales' AND grado='2°' AND trimestre=3 AND titulo='Características de los materiales: la luz');
INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos)
SELECT 'Especial','Ciencias Naturales','3°',1,'Cuidado de la salud: enfermedades y funciones','Ejemplificar la enfermedad y la salud en el mundo vegetal y animal y extrapolarla a los seres humanos.',1,4
WHERE NOT EXISTS (SELECT 1 FROM public.cat_contenidos WHERE nivel='Especial' AND area='Ciencias Naturales' AND grado='3°' AND trimestre=1 AND titulo='Cuidado de la salud: enfermedades y funciones');
INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos)
SELECT 'Especial','Ciencias Naturales','3°',1,'Apropiación de hábitos de higiene y alimentación','Uso adecuado de insumos de higiene y elección de alimentos y modos de prepararlos para una alimentación saludable.',2,4
WHERE NOT EXISTS (SELECT 1 FROM public.cat_contenidos WHERE nivel='Especial' AND area='Ciencias Naturales' AND grado='3°' AND trimestre=1 AND titulo='Apropiación de hábitos de higiene y alimentación');
INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos)
SELECT 'Especial','Ciencias Naturales','3°',2,'Características del planeta Tierra','Conocimiento de los elementos básicos de la Tierra a través de materiales concretos y comprensión del fenómeno de la luz.',1,4
WHERE NOT EXISTS (SELECT 1 FROM public.cat_contenidos WHERE nivel='Especial' AND area='Ciencias Naturales' AND grado='3°' AND trimestre=2 AND titulo='Características del planeta Tierra');
INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos)
SELECT 'Especial','Ciencias Naturales','3°',2,'Reconocimiento y diferenciación de los seres vivos','Diferenciación de animales y vegetales según los pisos ecológicos.',2,4
WHERE NOT EXISTS (SELECT 1 FROM public.cat_contenidos WHERE nivel='Especial' AND area='Ciencias Naturales' AND grado='3°' AND trimestre=2 AND titulo='Reconocimiento y diferenciación de los seres vivos');
INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos)
SELECT 'Especial','Ciencias Naturales','3°',3,'Características de los materiales: el calor y los cambios climáticos','Movimientos de la Tierra, traslación y rotación, el fenómeno climático y el calor cósmico.',1,4
WHERE NOT EXISTS (SELECT 1 FROM public.cat_contenidos WHERE nivel='Especial' AND area='Ciencias Naturales' AND grado='3°' AND trimestre=3 AND titulo='Características de los materiales: el calor y los cambios climáticos');
INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos)
SELECT 'Especial','Ciencias Naturales','4°',1,'Conocimiento de los diversos materiales','Proyectos de estudio comparativo de materiales cerámicos, plásticos y otros, e inventarios de usos y aplicaciones en procesos productivos.',1,4
WHERE NOT EXISTS (SELECT 1 FROM public.cat_contenidos WHERE nivel='Especial' AND area='Ciencias Naturales' AND grado='4°' AND trimestre=1 AND titulo='Conocimiento de los diversos materiales');
INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos)
SELECT 'Especial','Ciencias Naturales','4°',2,'Características y clasificación de los seres vivos','Elaboración de cuadros descriptivos y comparativos e inventarios fotográficos y de dibujos de animales observados.',1,4
WHERE NOT EXISTS (SELECT 1 FROM public.cat_contenidos WHERE nivel='Especial' AND area='Ciencias Naturales' AND grado='4°' AND trimestre=2 AND titulo='Características y clasificación de los seres vivos');
INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos)
SELECT 'Especial','Ciencias Naturales','4°',3,'Conocimiento del mundo físico: fuerzas y movimientos','Utilización de poleas y ejercicios concretos y gráficos de física dinámica y estática en grupo.',1,4
WHERE NOT EXISTS (SELECT 1 FROM public.cat_contenidos WHERE nivel='Especial' AND area='Ciencias Naturales' AND grado='4°' AND trimestre=3 AND titulo='Conocimiento del mundo físico: fuerzas y movimientos');
INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos)
SELECT 'Especial','Ciencias Naturales','5°',1,'Propiedades de los distintos materiales naturales','Observación y descripción de materiales y su uso en grupos de estudio, con cuadros comparativos y debate.',1,4
WHERE NOT EXISTS (SELECT 1 FROM public.cat_contenidos WHERE nivel='Especial' AND area='Ciencias Naturales' AND grado='5°' AND trimestre=1 AND titulo='Propiedades de los distintos materiales naturales');
INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos)
SELECT 'Especial','Ciencias Naturales','5°',1,'Características y clasificación de los seres vivos','Elaboración grupal de mapas mentales y explicaciones figurativas con gráficas, diagramas, tablas y modelos.',2,4
WHERE NOT EXISTS (SELECT 1 FROM public.cat_contenidos WHERE nivel='Especial' AND area='Ciencias Naturales' AND grado='5°' AND trimestre=1 AND titulo='Características y clasificación de los seres vivos');
INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos)
SELECT 'Especial','Ciencias Naturales','5°',2,'Conocimiento del mundo físico: sonidos y materiales','Experimentación con aparatos de música y micrófono y utilización de percusión, viento y cuerda con materiales innovadores de sonido.',1,4
WHERE NOT EXISTS (SELECT 1 FROM public.cat_contenidos WHERE nivel='Especial' AND area='Ciencias Naturales' AND grado='5°' AND trimestre=2 AND titulo='Conocimiento del mundo físico: sonidos y materiales');
INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos)
SELECT 'Especial','Ciencias Naturales','5°',3,'Características del planeta Tierra y el sistema solar','Salidas y observación de diferentes espacios y experiencia de la luz del sistema solar para comprender el día, la noche y los cambios climáticos.',1,4
WHERE NOT EXISTS (SELECT 1 FROM public.cat_contenidos WHERE nivel='Especial' AND area='Ciencias Naturales' AND grado='5°' AND trimestre=3 AND titulo='Características del planeta Tierra y el sistema solar');
INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos)
SELECT 'Especial','Ciencias Naturales','6°',1,'Interacción de los materiales naturales','Análisis, debate y elaboración de tablas de clasificación por uso y utilidad de materiales naturales como madera, roca y agua.',1,4
WHERE NOT EXISTS (SELECT 1 FROM public.cat_contenidos WHERE nivel='Especial' AND area='Ciencias Naturales' AND grado='6°' AND trimestre=1 AND titulo='Interacción de los materiales naturales');
INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos)
SELECT 'Especial','Ciencias Naturales','6°',1,'Relaciones entre los seres vivos y su ambiente','Elaboración de mapas explicativos sobre la extracción de materiales naturales y reflexión sobre los fenómenos de contaminación.',2,4
WHERE NOT EXISTS (SELECT 1 FROM public.cat_contenidos WHERE nivel='Especial' AND area='Ciencias Naturales' AND grado='6°' AND trimestre=1 AND titulo='Relaciones entre los seres vivos y su ambiente');
INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos)
SELECT 'Especial','Ciencias Naturales','6°',2,'Conocimiento del mundo físico: luz y materiales','Análisis de la fotografía como invento humano y manejo de la luz para la fotografía.',1,4
WHERE NOT EXISTS (SELECT 1 FROM public.cat_contenidos WHERE nivel='Especial' AND area='Ciencias Naturales' AND grado='6°' AND trimestre=2 AND titulo='Conocimiento del mundo físico: luz y materiales');
INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos)
SELECT 'Especial','Ciencias Naturales','6°',3,'Movimientos y sistemas del planeta Tierra y el sistema solar','Cuadros, esquemas, diagramas y mapas conceptuales sobre los movimientos de traslación y rotación y sus efectos en la vida del planeta.',1,4
WHERE NOT EXISTS (SELECT 1 FROM public.cat_contenidos WHERE nivel='Especial' AND area='Ciencias Naturales' AND grado='6°' AND trimestre=3 AND titulo='Movimientos y sistemas del planeta Tierra y el sistema solar');
INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos)
SELECT 'Especial','Ciencias Sociales','1°',1,'Respeto de normas de convivencia y derechos de los niños','Comprensión de los derechos humanos y su relación con los derechos de niñas y niños mediante cuadros comparativos de dibujos e ilustraciones.',1,4
WHERE NOT EXISTS (SELECT 1 FROM public.cat_contenidos WHERE nivel='Especial' AND area='Ciencias Sociales' AND grado='1°' AND trimestre=1 AND titulo='Respeto de normas de convivencia y derechos de los niños');
INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos)
SELECT 'Especial','Ciencias Sociales','1°',1,'Diferenciación de espacios urbanos y rurales','Comprensión de la diferencia entre los espacios comunitarios rurales y los espacios urbanos.',2,4
WHERE NOT EXISTS (SELECT 1 FROM public.cat_contenidos WHERE nivel='Especial' AND area='Ciencias Sociales' AND grado='1°' AND trimestre=1 AND titulo='Diferenciación de espacios urbanos y rurales');
INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos)
SELECT 'Especial','Ciencias Sociales','1°',2,'Hábitos y costumbres en épocas pasadas y el presente','Practicar costumbres socioculturales del contexto, asimilar otras y reflexionar sobre sus valores intrínsecos.',1,4
WHERE NOT EXISTS (SELECT 1 FROM public.cat_contenidos WHERE nivel='Especial' AND area='Ciencias Sociales' AND grado='1°' AND trimestre=2 AND titulo='Hábitos y costumbres en épocas pasadas y el presente');
INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos)
SELECT 'Especial','Ciencias Sociales','1°',3,'Instituciones y organizaciones de la vida común','Visitas y memorias a instituciones y centros de interés y encuentros con narradoras y narradores comunitarios.',1,4
WHERE NOT EXISTS (SELECT 1 FROM public.cat_contenidos WHERE nivel='Especial' AND area='Ciencias Sociales' AND grado='1°' AND trimestre=3 AND titulo='Instituciones y organizaciones de la vida común');
INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos)
SELECT 'Especial','Ciencias Sociales','2°',1,'Ubicación en el espacio geográfico propio','Salidas de conocimiento ciudadano, visitas y excursiones documentadas con ayuda memoria, fotomemoria, textos y gráficos.',1,4
WHERE NOT EXISTS (SELECT 1 FROM public.cat_contenidos WHERE nivel='Especial' AND area='Ciencias Sociales' AND grado='2°' AND trimestre=1 AND titulo='Ubicación en el espacio geográfico propio');
INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos)
SELECT 'Especial','Ciencias Sociales','2°',1,'Conocimiento de nuestro pasado histórico','Relevamiento de hechos con representación en la memoria oficial y arquitectónica del contexto inmediato.',2,4
WHERE NOT EXISTS (SELECT 1 FROM public.cat_contenidos WHERE nivel='Especial' AND area='Ciencias Sociales' AND grado='2°' AND trimestre=1 AND titulo='Conocimiento de nuestro pasado histórico');
INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos)
SELECT 'Especial','Ciencias Sociales','2°',2,'Normas de convivencia escolar, familiar y de otros contextos','Análisis gráfico de las relaciones positivas frente a los comportamientos sociales negativos y canalización emocional mediante juegos tradicionales.',1,4
WHERE NOT EXISTS (SELECT 1 FROM public.cat_contenidos WHERE nivel='Especial' AND area='Ciencias Sociales' AND grado='2°' AND trimestre=2 AND titulo='Normas de convivencia escolar, familiar y de otros contextos');
INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos)
SELECT 'Especial','Ciencias Sociales','2°',2,'Tipos de trabajo y su importancia para la comunidad','Inventario con verificación y visita al sitio y valoración de la significación del rol productivo en diversas fuentes productivas.',2,4
WHERE NOT EXISTS (SELECT 1 FROM public.cat_contenidos WHERE nivel='Especial' AND area='Ciencias Sociales' AND grado='2°' AND trimestre=2 AND titulo='Tipos de trabajo y su importancia para la comunidad');
INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos)
SELECT 'Especial','Ciencias Sociales','2°',3,'Resolución de conflictos cotidianos','Afrontamiento de procesos problemáticos de implicancia grupal e individual que requieren toma de decisiones compartidas.',1,4
WHERE NOT EXISTS (SELECT 1 FROM public.cat_contenidos WHERE nivel='Especial' AND area='Ciencias Sociales' AND grado='2°' AND trimestre=3 AND titulo='Resolución de conflictos cotidianos');
INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos)
SELECT 'Especial','Ciencias Sociales','3°',1,'Ubicación en el espacio geográfico propio','Visitas a domicilios de compañeros e instituciones públicas y entrevistas con servidores públicos de distinto rango.',1,4
WHERE NOT EXISTS (SELECT 1 FROM public.cat_contenidos WHERE nivel='Especial' AND area='Ciencias Sociales' AND grado='3°' AND trimestre=1 AND titulo='Ubicación en el espacio geográfico propio');
INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos)
SELECT 'Especial','Ciencias Sociales','3°',1,'Respeto de normas básicas de convivencia comunitaria','Práctica de comportamientos de respeto hacia distintas situaciones sociocomunitarias: esperar turno, pedir la palabra y argumentar oposición.',2,4
WHERE NOT EXISTS (SELECT 1 FROM public.cat_contenidos WHERE nivel='Especial' AND area='Ciencias Sociales' AND grado='3°' AND trimestre=1 AND titulo='Respeto de normas básicas de convivencia comunitaria');
INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos)
SELECT 'Especial','Ciencias Sociales','3°',2,'Conocimiento de la historia personal y familiar','Elaboración del árbol genealógico y de la propia línea de tiempo y su comparación con la línea familiar.',1,4
WHERE NOT EXISTS (SELECT 1 FROM public.cat_contenidos WHERE nivel='Especial' AND area='Ciencias Sociales' AND grado='3°' AND trimestre=2 AND titulo='Conocimiento de la historia personal y familiar');
INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos)
SELECT 'Especial','Ciencias Sociales','3°',2,'Hábitos y costumbres de épocas pasadas y el presente','Mapas mentales comparativos según el acopio de información de abuelos y personas mayores.',2,4
WHERE NOT EXISTS (SELECT 1 FROM public.cat_contenidos WHERE nivel='Especial' AND area='Ciencias Sociales' AND grado='3°' AND trimestre=2 AND titulo='Hábitos y costumbres de épocas pasadas y el presente');
INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos)
SELECT 'Especial','Ciencias Sociales','3°',3,'Organizaciones e instituciones sociales, ocupaciones y profesiones','Establecimiento comparativo de las opciones de profesionalización y ocupaciones de la vida adulta.',1,4
WHERE NOT EXISTS (SELECT 1 FROM public.cat_contenidos WHERE nivel='Especial' AND area='Ciencias Sociales' AND grado='3°' AND trimestre=3 AND titulo='Organizaciones e instituciones sociales, ocupaciones y profesiones');
INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos)
SELECT 'Especial','Ciencias Sociales','4°',1,'Pueblos indígena originario campesinos en el pasado y presente','Visitas a comunidades rurales y elaboración de memorias colectivas para establecer aspectos pasados y presentes.',1,4
WHERE NOT EXISTS (SELECT 1 FROM public.cat_contenidos WHERE nivel='Especial' AND area='Ciencias Sociales' AND grado='4°' AND trimestre=1 AND titulo='Pueblos indígena originario campesinos en el pasado y presente');
INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos)
SELECT 'Especial','Ciencias Sociales','4°',1,'Construcción de las identidades plurinacionales','Reconocimiento de las identidades nacionales de los pueblos mediante ilustraciones y descripción de su vida cotidiana con mapas y representaciones.',2,4
WHERE NOT EXISTS (SELECT 1 FROM public.cat_contenidos WHERE nivel='Especial' AND area='Ciencias Sociales' AND grado='4°' AND trimestre=1 AND titulo='Construcción de las identidades plurinacionales');
INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos)
SELECT 'Especial','Ciencias Sociales','4°',2,'Normas de convivencia social: diversidad y no discriminación','Planificación y ejecución de proyectos de convivencia con participación en las decisiones y tareas.',1,4
WHERE NOT EXISTS (SELECT 1 FROM public.cat_contenidos WHERE nivel='Especial' AND area='Ciencias Sociales' AND grado='4°' AND trimestre=2 AND titulo='Normas de convivencia social: diversidad y no discriminación');
INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos)
SELECT 'Especial','Ciencias Sociales','4°',2,'Actividades productivas rurales y urbanas del territorio boliviano','Uso de documentales cortos sobre las actividades productivas y apoyo a las actividades comunitarias productivas.',2,4
WHERE NOT EXISTS (SELECT 1 FROM public.cat_contenidos WHERE nivel='Especial' AND area='Ciencias Sociales' AND grado='4°' AND trimestre=2 AND titulo='Actividades productivas rurales y urbanas del territorio boliviano');
INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos)
SELECT 'Especial','Ciencias Sociales','4°',3,'Participación en proyectos con valores sociocomunitarios','Uso de metodología participativa de cooperación entre pares con solidaridad, reciprocidad y complementariedad.',1,4
WHERE NOT EXISTS (SELECT 1 FROM public.cat_contenidos WHERE nivel='Especial' AND area='Ciencias Sociales' AND grado='4°' AND trimestre=3 AND titulo='Participación en proyectos con valores sociocomunitarios');
INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos)
SELECT 'Especial','Ciencias Sociales','5°',1,'Momentos y procesos históricos de nuestro país','Debate sobre tiempos y momentos históricos y utilización de líneas de historia oficial e historia oral de familia y comunidades.',1,4
WHERE NOT EXISTS (SELECT 1 FROM public.cat_contenidos WHERE nivel='Especial' AND area='Ciencias Sociales' AND grado='5°' AND trimestre=1 AND titulo='Momentos y procesos históricos de nuestro país');
INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos)
SELECT 'Especial','Ciencias Sociales','5°',1,'Identidades plurales del Estado boliviano','Elaboración de cuadros comparativos de características, situación y proyecciones de los pueblos y comunidades.',2,4
WHERE NOT EXISTS (SELECT 1 FROM public.cat_contenidos WHERE nivel='Especial' AND area='Ciencias Sociales' AND grado='5°' AND trimestre=1 AND titulo='Identidades plurales del Estado boliviano');
INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos)
SELECT 'Especial','Ciencias Sociales','5°',2,'Actividades rurales y urbanas de nuestros territorios','Diálogo sobre presentaciones documentales y visitas y debate en sitio con inventario de las actividades de las comunidades.',1,4
WHERE NOT EXISTS (SELECT 1 FROM public.cat_contenidos WHERE nivel='Especial' AND area='Ciencias Sociales' AND grado='5°' AND trimestre=2 AND titulo='Actividades rurales y urbanas de nuestros territorios');
INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos)
SELECT 'Especial','Ciencias Sociales','5°',2,'Participación en proyectos de convivencia y solidaridad','Proyectos de apoyo municipal de limpieza, campañas y selección de basura, y de mejoramiento del clima comunitario.',2,4
WHERE NOT EXISTS (SELECT 1 FROM public.cat_contenidos WHERE nivel='Especial' AND area='Ciencias Sociales' AND grado='5°' AND trimestre=2 AND titulo='Participación en proyectos de convivencia y solidaridad');
INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos)
SELECT 'Especial','Ciencias Sociales','5°',3,'Conocimiento de los derechos y las obligaciones','Práctica de procesos sociales que impliquen el cumplimiento de derechos y obligaciones.',1,4
WHERE NOT EXISTS (SELECT 1 FROM public.cat_contenidos WHERE nivel='Especial' AND area='Ciencias Sociales' AND grado='5°' AND trimestre=3 AND titulo='Conocimiento de los derechos y las obligaciones');
INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos)
SELECT 'Especial','Ciencias Sociales','6°',1,'Pasado y presente histórico del Estado Plurinacional','Ordenamiento de los momentos pre-coloniales, coloniales, republicanos y del nuevo Estado plurinacional con apoyo gráfico y textual.',1,4
WHERE NOT EXISTS (SELECT 1 FROM public.cat_contenidos WHERE nivel='Especial' AND area='Ciencias Sociales' AND grado='6°' AND trimestre=1 AND titulo='Pasado y presente histórico del Estado Plurinacional');
INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos)
SELECT 'Especial','Ciencias Sociales','6°',1,'Conocimiento de los gobiernos de Bolivia','Elaboración de mapas comparativos de gobiernos democráticos y gobiernos dictatoriales.',2,4
WHERE NOT EXISTS (SELECT 1 FROM public.cat_contenidos WHERE nivel='Especial' AND area='Ciencias Sociales' AND grado='6°' AND trimestre=1 AND titulo='Conocimiento de los gobiernos de Bolivia');
INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos)
SELECT 'Especial','Ciencias Sociales','6°',2,'Proyectos inclusivos de convivencia solidaria','Proyectos de organización social interna para fines comunitarios y de reciprocidad inter-grupal dirigida.',1,4
WHERE NOT EXISTS (SELECT 1 FROM public.cat_contenidos WHERE nivel='Especial' AND area='Ciencias Sociales' AND grado='6°' AND trimestre=2 AND titulo='Proyectos inclusivos de convivencia solidaria');
INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos)
SELECT 'Especial','Ciencias Sociales','6°',2,'Reflexión sobre los derechos y las obligaciones','Juego del pasanaku diario y juego de turnos con distintos motivos cotidianos dentro y fuera del aula.',2,4
WHERE NOT EXISTS (SELECT 1 FROM public.cat_contenidos WHERE nivel='Especial' AND area='Ciencias Sociales' AND grado='6°' AND trimestre=2 AND titulo='Reflexión sobre los derechos y las obligaciones');
INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos)
SELECT 'Especial','Ciencias Sociales','6°',3,'Actividades productivas y organizaciones sociocomunitarias','Proyectos productivos de corto y mediano aliento dentro del contexto educativo y en otros contextos institucionales o municipales.',1,4
WHERE NOT EXISTS (SELECT 1 FROM public.cat_contenidos WHERE nivel='Especial' AND area='Ciencias Sociales' AND grado='6°' AND trimestre=3 AND titulo='Actividades productivas y organizaciones sociocomunitarias');
INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos)
SELECT 'Especial','Educación Física y Deportiva','1°',1,'Conciencia corporal y constitución del cuerpo','Ejercicios de toma de conciencia del propio cuerpo como el auto-masaje, el control postural y los movimientos de coordinación lenta, con juegos de representación corporal.',1,4
WHERE NOT EXISTS (SELECT 1 FROM public.cat_contenidos WHERE nivel='Especial' AND area='Educación Física y Deportiva' AND grado='1°' AND trimestre=1 AND titulo='Conciencia corporal y constitución del cuerpo');
INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos)
SELECT 'Especial','Educación Física y Deportiva','1°',2,'Habilidades de destreza física a través de la corporeidad','Programación de rutinas para la coordinación motora gruesa y fina y juegos de motricidad que promuevan valores sociocomunitarios.',1,4
WHERE NOT EXISTS (SELECT 1 FROM public.cat_contenidos WHERE nivel='Especial' AND area='Educación Física y Deportiva' AND grado='1°' AND trimestre=2 AND titulo='Habilidades de destreza física a través de la corporeidad');
INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos)
SELECT 'Especial','Educación Física y Deportiva','2°',1,'Juego sociomotor y comunicación mediante el cuerpo','Ejercicios de coordinación de movimientos sincrónicos con el cuerpo de los otros y juegos de comunicación gestual.',1,4
WHERE NOT EXISTS (SELECT 1 FROM public.cat_contenidos WHERE nivel='Especial' AND area='Educación Física y Deportiva' AND grado='2°' AND trimestre=1 AND titulo='Juego sociomotor y comunicación mediante el cuerpo');
INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos)
SELECT 'Especial','Educación Física y Deportiva','3°',1,'Acciones motrices en la naturaleza y la vida cotidiana','Salidas de exploración en distintas situaciones climáticas y salidas urbanas para tomar conciencia de los obstáculos y barreras arquitectónicas, físicas y comunicacionales.',1,4
WHERE NOT EXISTS (SELECT 1 FROM public.cat_contenidos WHERE nivel='Especial' AND area='Educación Física y Deportiva' AND grado='3°' AND trimestre=1 AND titulo='Acciones motrices en la naturaleza y la vida cotidiana');
INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos)
SELECT 'Especial','Educación Física y Deportiva','4°',1,'Conciencia corporal y constitución del cuerpo','Coordinación del cuerpo en grupo a través de rutinas acompañadas de expresión, creatividad, sonido y música.',1,4
WHERE NOT EXISTS (SELECT 1 FROM public.cat_contenidos WHERE nivel='Especial' AND area='Educación Física y Deportiva' AND grado='4°' AND trimestre=1 AND titulo='Conciencia corporal y constitución del cuerpo');
INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos)
SELECT 'Especial','Educación Física y Deportiva','4°',2,'Juego social y deportivo','Práctica, debate y reflexión sobre juegos reglados de competencia grupal, desarrollo de campeonatos cortos y juegos populares de competencia inter-grupal.',1,4
WHERE NOT EXISTS (SELECT 1 FROM public.cat_contenidos WHERE nivel='Especial' AND area='Educación Física y Deportiva' AND grado='4°' AND trimestre=2 AND titulo='Juego social y deportivo');
INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos)
SELECT 'Especial','Educación Física y Deportiva','5°',1,'Cooperación e integración grupal','Concursos inter-grupales de diversos proyectos de desarrollo comunitario.',1,4
WHERE NOT EXISTS (SELECT 1 FROM public.cat_contenidos WHERE nivel='Especial' AND area='Educación Física y Deportiva' AND grado='5°' AND trimestre=1 AND titulo='Cooperación e integración grupal');
INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos)
SELECT 'Especial','Educación Física y Deportiva','5°',2,'Acciones motrices en la naturaleza y la vida cotidiana','Paseos y exploraciones de espacios urbanos y rurales.',1,4
WHERE NOT EXISTS (SELECT 1 FROM public.cat_contenidos WHERE nivel='Especial' AND area='Educación Física y Deportiva' AND grado='5°' AND trimestre=2 AND titulo='Acciones motrices en la naturaleza y la vida cotidiana');
INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos)
SELECT 'Especial','Educación Física y Deportiva','6°',1,'Resistencia, velocidad, fuerza y control del cuerpo','Carrera, desplazamiento por arrastre, tetrapedestación y bipedestación, y arrastre con cuerda de objetos de diferentes pesos y volúmenes.',1,4
WHERE NOT EXISTS (SELECT 1 FROM public.cat_contenidos WHERE nivel='Especial' AND area='Educación Física y Deportiva' AND grado='6°' AND trimestre=1 AND titulo='Resistencia, velocidad, fuerza y control del cuerpo');
INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos)
SELECT 'Especial','Educación Plástica y Orientación Vocacional','1°',1,'Noción de espacio visual bidimensional y tridimensional','Descripciones de espacios pequeños-amplios, cerrados-abiertos y distantes-cercanos, y manejo de recursos para comprender la multidimensionalidad espacial.',1,4
WHERE NOT EXISTS (SELECT 1 FROM public.cat_contenidos WHERE nivel='Especial' AND area='Educación Plástica y Orientación Vocacional' AND grado='1°' AND trimestre=1 AND titulo='Noción de espacio visual bidimensional y tridimensional');
INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos)
SELECT 'Especial','Educación Plástica y Orientación Vocacional','1°',2,'Componentes de la lógica plástica','Programación de productos elaborados con diferentes recursos plásticos, usando diversas formas, creación estética y manejo de figuras y fondos.',1,4
WHERE NOT EXISTS (SELECT 1 FROM public.cat_contenidos WHERE nivel='Especial' AND area='Educación Plástica y Orientación Vocacional' AND grado='1°' AND trimestre=2 AND titulo='Componentes de la lógica plástica');
INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos)
SELECT 'Especial','Educación Plástica y Orientación Vocacional','2°',1,'Recepción y producción de imagen ligada a la cultura','Planificación de concursos, paneles y exposiciones, y graficar, dibujar y pintar facetas de nuestro ambiente, gente, vestimenta y transporte.',1,4
WHERE NOT EXISTS (SELECT 1 FROM public.cat_contenidos WHERE nivel='Especial' AND area='Educación Plástica y Orientación Vocacional' AND grado='2°' AND trimestre=1 AND titulo='Recepción y producción de imagen ligada a la cultura');
INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos)
SELECT 'Especial','Educación Plástica y Orientación Vocacional','3°',1,'Acciones motrices en la naturaleza y la vida cotidiana','Salidas, visitas, paseos y excursiones usando memoria fotográfica, dibujo, pintura y graficación de mapas de ruta y ubicación.',1,4
WHERE NOT EXISTS (SELECT 1 FROM public.cat_contenidos WHERE nivel='Especial' AND area='Educación Plástica y Orientación Vocacional' AND grado='3°' AND trimestre=1 AND titulo='Acciones motrices en la naturaleza y la vida cotidiana');
INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos)
SELECT 'Especial','Educación Plástica y Orientación Vocacional','4°',1,'Espacio visual bidimensional y tridimensional','Utilización de medios audiovisuales como la televisión y el cine para la comprensión de los fenómenos visuales.',1,4
WHERE NOT EXISTS (SELECT 1 FROM public.cat_contenidos WHERE nivel='Especial' AND area='Educación Plástica y Orientación Vocacional' AND grado='4°' AND trimestre=1 AND titulo='Espacio visual bidimensional y tridimensional');
INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos)
SELECT 'Especial','Educación Plástica y Orientación Vocacional','4°',2,'Componentes plásticos: figuras, formas, estética e imagen','Desarrollo de talleres grupales e individuales de escultura, pintura y collage.',1,4
WHERE NOT EXISTS (SELECT 1 FROM public.cat_contenidos WHERE nivel='Especial' AND area='Educación Plástica y Orientación Vocacional' AND grado='4°' AND trimestre=2 AND titulo='Componentes plásticos: figuras, formas, estética e imagen');
INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos)
SELECT 'Especial','Educación Plástica y Orientación Vocacional','5°',1,'Producción y recepción de imagen en el entorno pluricultural','Manejo del color, los detalles, las formas y las figuras de la propia cultura y de otras, y uso de la propaganda para entender los contextos socioculturales.',1,4
WHERE NOT EXISTS (SELECT 1 FROM public.cat_contenidos WHERE nivel='Especial' AND area='Educación Plástica y Orientación Vocacional' AND grado='5°' AND trimestre=1 AND titulo='Producción y recepción de imagen en el entorno pluricultural');
INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos)
SELECT 'Especial','Educación Plástica y Orientación Vocacional','6°',1,'Acciones creativas respecto de la naturaleza y la vida cotidiana','Cuidado de parques del contexto urbano y campañas de concienciación para la eliminación de barreras arquitectónicas en espacios urbanos.',1,4
WHERE NOT EXISTS (SELECT 1 FROM public.cat_contenidos WHERE nivel='Especial' AND area='Educación Plástica y Orientación Vocacional' AND grado='6°' AND trimestre=1 AND titulo='Acciones creativas respecto de la naturaleza y la vida cotidiana');
INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos)
SELECT 'Especial','Educación Musical','1°',1,'Reconocimiento y exploración de fuentes sonoras y del lenguaje','Establecimiento de diferencias entre instrumentos de viento, cuerdas y percusión y producción de sonidos por vocalización y entonación con la propia voz.',1,4
WHERE NOT EXISTS (SELECT 1 FROM public.cat_contenidos WHERE nivel='Especial' AND area='Educación Musical' AND grado='1°' AND trimestre=1 AND titulo='Reconocimiento y exploración de fuentes sonoras y del lenguaje');
INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos)
SELECT 'Especial','Educación Musical','1°',2,'Formas sonoras por medio de diferentes instrumentos','Creación de instrumentos con material de desecho como botellas, cajas, hilos y cordones para viento, percusión y cuerdas.',1,4
WHERE NOT EXISTS (SELECT 1 FROM public.cat_contenidos WHERE nivel='Especial' AND area='Educación Musical' AND grado='1°' AND trimestre=2 AND titulo='Formas sonoras por medio de diferentes instrumentos');
INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos)
SELECT 'Especial','Educación Musical','2°',1,'Producción y recepción de sonidos ligada a la cultura','Acercamiento personal a un tipo de instrumento, ejercicio permanente y dosificado del instrumento elegido y producción sonora y musical.',1,4
WHERE NOT EXISTS (SELECT 1 FROM public.cat_contenidos WHERE nivel='Especial' AND area='Educación Musical' AND grado='2°' AND trimestre=1 AND titulo='Producción y recepción de sonidos ligada a la cultura');
INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos)
SELECT 'Especial','Educación Musical','3°',1,'Acciones motrices en la naturaleza y la vida cotidiana','Descubrimiento de fuentes sonoras naturales en el entorno para identificar las de viento, percusión y cuerdas.',1,4
WHERE NOT EXISTS (SELECT 1 FROM public.cat_contenidos WHERE nivel='Especial' AND area='Educación Musical' AND grado='3°' AND trimestre=1 AND titulo='Acciones motrices en la naturaleza y la vida cotidiana');
INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos)
SELECT 'Especial','Educación Musical','4°',1,'Reflexión sobre las diferentes fuentes sonoras','Constitución de grupos musicales, desarrollo de prácticas grupales para la ejecución musical y concursos con instrumentos tradicionales y no tradicionales.',1,4
WHERE NOT EXISTS (SELECT 1 FROM public.cat_contenidos WHERE nivel='Especial' AND area='Educación Musical' AND grado='4°' AND trimestre=1 AND titulo='Reflexión sobre las diferentes fuentes sonoras');
INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos)
SELECT 'Especial','Educación Musical','4°',2,'Conocimiento de los instrumentos convencionales de su cultura','Práctica de usos y relaciones entre los sonidos de los instrumentos.',1,4
WHERE NOT EXISTS (SELECT 1 FROM public.cat_contenidos WHERE nivel='Especial' AND area='Educación Musical' AND grado='4°' AND trimestre=2 AND titulo='Conocimiento de los instrumentos convencionales de su cultura');
INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos)
SELECT 'Especial','Educación Musical','5°',1,'Producción y recepción de sonidos de la propia y otras culturas','Creación de instrumentos de sonido musical con material de desecho y uso de audiovisuales para comparar música y sonidos de otros contextos culturales.',1,4
WHERE NOT EXISTS (SELECT 1 FROM public.cat_contenidos WHERE nivel='Especial' AND area='Educación Musical' AND grado='5°' AND trimestre=1 AND titulo='Producción y recepción de sonidos de la propia y otras culturas');
INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos)
SELECT 'Especial','Educación Musical','6°',1,'Acciones creativas respecto de la naturaleza y la vida cotidiana','Construcción de jardines colgantes que integren la experiencia sonora y musical con el cuidado del entorno.',1,4
WHERE NOT EXISTS (SELECT 1 FROM public.cat_contenidos WHERE nivel='Especial' AND area='Educación Musical' AND grado='6°' AND trimestre=1 AND titulo='Acciones creativas respecto de la naturaleza y la vida cotidiana');
INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos)
SELECT 'Especial','Valores, Espiritualidad y Religiones','1°',1,'Respeto mutuo y secuencia de turnos','Derivado del área transversal: desarrollo práctico de valores de reciprocidad, complementariedad, secuencia de turnos y jerarquía rotativa.',1,4
WHERE NOT EXISTS (SELECT 1 FROM public.cat_contenidos WHERE nivel='Especial' AND area='Valores, Espiritualidad y Religiones' AND grado='1°' AND trimestre=1 AND titulo='Respeto mutuo y secuencia de turnos');
INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos)
SELECT 'Especial','Valores, Espiritualidad y Religiones','1°',2,'Cuidado personal como valor','Derivado de las Actividades de la Vida Diaria: valorar la higiene, el vestido y la alimentación como expresiones de cuidado de sí mismo de manera espontánea e independiente.',1,4
WHERE NOT EXISTS (SELECT 1 FROM public.cat_contenidos WHERE nivel='Especial' AND area='Valores, Espiritualidad y Religiones' AND grado='1°' AND trimestre=2 AND titulo='Cuidado personal como valor');
INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos)
SELECT 'Especial','Valores, Espiritualidad y Religiones','2°',1,'Responsabilidad en roles y tareas','Derivado del área transversal: asunción de roles y tareas cumpliendo tiempos y normas.',1,4
WHERE NOT EXISTS (SELECT 1 FROM public.cat_contenidos WHERE nivel='Especial' AND area='Valores, Espiritualidad y Religiones' AND grado='2°' AND trimestre=1 AND titulo='Responsabilidad en roles y tareas');
INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos)
SELECT 'Especial','Valores, Espiritualidad y Religiones','2°',2,'Reciprocidad y complementariedad','Derivado del área transversal: practicar la reciprocidad y la complementariedad en las relaciones cotidianas del grupo.',1,4
WHERE NOT EXISTS (SELECT 1 FROM public.cat_contenidos WHERE nivel='Especial' AND area='Valores, Espiritualidad y Religiones' AND grado='2°' AND trimestre=2 AND titulo='Reciprocidad y complementariedad');
INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos)
SELECT 'Especial','Valores, Espiritualidad y Religiones','3°',1,'Sentimiento de pertenencia a la comunidad','Derivado del área transversal: identificación de sí mismo como perteneciente a su comunidad sociocultural.',1,4
WHERE NOT EXISTS (SELECT 1 FROM public.cat_contenidos WHERE nivel='Especial' AND area='Valores, Espiritualidad y Religiones' AND grado='3°' AND trimestre=1 AND titulo='Sentimiento de pertenencia a la comunidad');
INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos)
SELECT 'Especial','Valores, Espiritualidad y Religiones','4°',1,'Solidaridad y ayuda mutua','Derivado del área transversal: brindar aliento y respaldo para un buen rendimiento colectivo y apoyar a las y los compañeros.',1,4
WHERE NOT EXISTS (SELECT 1 FROM public.cat_contenidos WHERE nivel='Especial' AND area='Valores, Espiritualidad y Religiones' AND grado='4°' AND trimestre=1 AND titulo='Solidaridad y ayuda mutua');
INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos)
SELECT 'Especial','Valores, Espiritualidad y Religiones','5°',1,'Establecer acuerdos y decisiones sociocomunitarias','Derivado del área transversal: intercambiar puntos de vista, fijar metas comunes y tomar decisiones sociocomunitarias.',1,4
WHERE NOT EXISTS (SELECT 1 FROM public.cat_contenidos WHERE nivel='Especial' AND area='Valores, Espiritualidad y Religiones' AND grado='5°' AND trimestre=1 AND titulo='Establecer acuerdos y decisiones sociocomunitarias');
INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos)
SELECT 'Especial','Valores, Espiritualidad y Religiones','6°',1,'Confianza mutua en las relaciones interpersonales','Derivado del área transversal: establecer interacciones y relaciones interpersonales basadas en la confianza mutua.',1,4
WHERE NOT EXISTS (SELECT 1 FROM public.cat_contenidos WHERE nivel='Especial' AND area='Valores, Espiritualidad y Religiones' AND grado='6°' AND trimestre=1 AND titulo='Confianza mutua en las relaciones interpersonales');
INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos)
SELECT 'Especial','Valores, Espiritualidad y Religiones','6°',2,'Autoevaluación de las acciones y sus consecuencias','Derivado del área transversal: autoevaluar de forma individual y grupal las acciones y sus consecuencias antes o después de actuar.',1,4
WHERE NOT EXISTS (SELECT 1 FROM public.cat_contenidos WHERE nivel='Especial' AND area='Valores, Espiritualidad y Religiones' AND grado='6°' AND trimestre=2 AND titulo='Autoevaluación de las acciones y sus consecuencias');
