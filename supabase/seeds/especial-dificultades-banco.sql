-- EDUCACIÓN ESPECIAL · Dificultades en el Aprendizaje — banco del Plan Semestral
-- Fuente: Programa de Atención 2023 (secc. 5.2.3-5.2.4) + Guía Metodológica 2026 (secc. 2).
-- grado=Único (programa individual sin grados); trimestre=1 (banco anual, el
-- autocompletador no filtra por periodo cuando grado=Único). Idempotente.

INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos)
SELECT 'Especial','Funciones Motoras','Único',1,'Esquema corporal y conocimiento del propio cuerpo','Exploración, valoración y consolidación del esquema corporal mediante actividades de psicomotricidad frente al espejo, señalando y nombrando partes del cuerpo en sí mismo y en otros. Se parte del principio de que el movimiento es aprendizaje.',1,4
WHERE NOT EXISTS (SELECT 1 FROM public.cat_contenidos WHERE nivel='Especial' AND area='Funciones Motoras' AND grado='Único' AND titulo='Esquema corporal y conocimiento del propio cuerpo');
INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos)
SELECT 'Especial','Funciones Motoras','Único',1,'Motricidad gruesa mediante circuitos de psicomotricidad','Actividades de gatear, rodar, saltar, trepar y desplazarse en circuitos psicomotores que generen experiencias nuevas y sorprendentes al estudiante. Se desarrolla de manera práctica, sensorial y kinestésica.',2,4
WHERE NOT EXISTS (SELECT 1 FROM public.cat_contenidos WHERE nivel='Especial' AND area='Funciones Motoras' AND grado='Único' AND titulo='Motricidad gruesa mediante circuitos de psicomotricidad');
INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos)
SELECT 'Especial','Funciones Motoras','Único',1,'Motricidad fina: prensión, precisión y coordinación ojo-mano','Ejercicios de ensartado, rasgado, punzado, modelado y traslado de objetos pequeños para consolidar la precisión e integración del movimiento manual, base de los patrones motores de la escritura.',3,4
WHERE NOT EXISTS (SELECT 1 FROM public.cat_contenidos WHERE nivel='Especial' AND area='Funciones Motoras' AND grado='Único' AND titulo='Motricidad fina: prensión, precisión y coordinación ojo-mano');
INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos)
SELECT 'Especial','Funciones Motoras','Único',1,'Lateralidad y direccionalidad','Juegos y dinámicas para afianzar el dominio lateral (derecha-izquierda) en mano, pie, ojo y oído, y la direccionalidad en desplazamientos y trazos. Se trabaja de forma háptica y kinestésica.',4,4
WHERE NOT EXISTS (SELECT 1 FROM public.cat_contenidos WHERE nivel='Especial' AND area='Funciones Motoras' AND grado='Único' AND titulo='Lateralidad y direccionalidad');
INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos)
SELECT 'Especial','Funciones Motoras','Único',1,'Espacialidad y orientación espacial','Actividades de ubicación del cuerpo y de objetos en el espacio (arriba-abajo, dentro-fuera, cerca-lejos), recorridos con consignas y elaboración de croquis de ubicación del entorno inmediato.',1,4
WHERE NOT EXISTS (SELECT 1 FROM public.cat_contenidos WHERE nivel='Especial' AND area='Funciones Motoras' AND grado='Único' AND titulo='Espacialidad y orientación espacial');
INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos)
SELECT 'Especial','Funciones Motoras','Único',1,'Temporalidad y orientación temporal','Consolidación de nociones de antes-durante-después y de la duración de las acciones mediante rutinas, secuencias de movimiento y manejo del tiempo en actividades de la vida diaria.',2,4
WHERE NOT EXISTS (SELECT 1 FROM public.cat_contenidos WHERE nivel='Especial' AND area='Funciones Motoras' AND grado='Único' AND titulo='Temporalidad y orientación temporal');
INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos)
SELECT 'Especial','Funciones Motoras','Único',1,'Ritmo y coordinación dinámica general','Actividades con música, palmas e instrumentos para seguir y reproducir ritmos con el cuerpo, integrando movimiento, emoción y juego como constructores de la sinapsis neuronal.',3,4
WHERE NOT EXISTS (SELECT 1 FROM public.cat_contenidos WHERE nivel='Especial' AND area='Funciones Motoras' AND grado='Único' AND titulo='Ritmo y coordinación dinámica general');
INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos)
SELECT 'Especial','Funciones Cognitivas','Único',1,'Atención sostenida y concentración en la tarea','Exploración, valoración y consolidación de la atención y concentración mediante juegos y dinámicas con tiempos crecientes, generando emoción y expectativas positivas que sostengan el interés del estudiante.',1,4
WHERE NOT EXISTS (SELECT 1 FROM public.cat_contenidos WHERE nivel='Especial' AND area='Funciones Cognitivas' AND grado='Único' AND titulo='Atención sostenida y concentración en la tarea');
INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos)
SELECT 'Especial','Funciones Cognitivas','Único',1,'Memoria de trabajo y retención de la información','Actividades de recepción, almacenamiento y evocación de estímulos: repetición de series, memoramas y consignas de varios pasos, trabajadas de lo concreto a lo abstracto.',2,4
WHERE NOT EXISTS (SELECT 1 FROM public.cat_contenidos WHERE nivel='Especial' AND area='Funciones Cognitivas' AND grado='Único' AND titulo='Memoria de trabajo y retención de la información');
INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos)
SELECT 'Especial','Funciones Cognitivas','Único',1,'Percepción visual: discernimiento de figuras y constancia de forma','Ejercicios de figura-fondo, discernimiento de figuras y constancia de forma con láminas y objetos concretos, para consolidar el procesamiento visual que sustenta la lectura y la escritura.',3,4
WHERE NOT EXISTS (SELECT 1 FROM public.cat_contenidos WHERE nivel='Especial' AND area='Funciones Cognitivas' AND grado='Único' AND titulo='Percepción visual: discernimiento de figuras y constancia de forma');
INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos)
SELECT 'Especial','Funciones Cognitivas','Único',1,'Posición en el espacio y relaciones espaciales','Actividades de ubicación de objetos y símbolos según su posición y relación espacial, previniendo confusiones de grafemas semejantes por orientación (b-d, p-q).',4,4
WHERE NOT EXISTS (SELECT 1 FROM public.cat_contenidos WHERE nivel='Especial' AND area='Funciones Cognitivas' AND grado='Único' AND titulo='Posición en el espacio y relaciones espaciales');
INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos)
SELECT 'Especial','Funciones Cognitivas','Único',1,'Discriminación auditiva y sensopercepciones','Juegos de reconocimiento de sonidos del entorno, instrumentos y fonemas, integrando las sensaciones y sensopercepciones de manera práctica, sensorial y háptica.',1,4
WHERE NOT EXISTS (SELECT 1 FROM public.cat_contenidos WHERE nivel='Especial' AND area='Funciones Cognitivas' AND grado='Único' AND titulo='Discriminación auditiva y sensopercepciones');
INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos)
SELECT 'Especial','Funciones Cognitivas','Único',1,'Análisis, síntesis y comprensión','Actividades de descomponer y recomponer objetos, imágenes y palabras (rompecabezas, armado de figuras), desarrollando el lenguaje, el razonamiento y el pensamiento del estudiante.',2,4
WHERE NOT EXISTS (SELECT 1 FROM public.cat_contenidos WHERE nivel='Especial' AND area='Funciones Cognitivas' AND grado='Único' AND titulo='Análisis, síntesis y comprensión');
INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos)
SELECT 'Especial','Funciones Ejecutivas','Único',1,'Rutinas y hábitos de trabajo','Consolidación de rutinas y hábitos mediante horarios visuales y secuencias fijas de inicio, desarrollo y cierre de la tarea, superando el desorden en rutinas y la carencia de hábitos.',1,4
WHERE NOT EXISTS (SELECT 1 FROM public.cat_contenidos WHERE nivel='Especial' AND area='Funciones Ejecutivas' AND grado='Único' AND titulo='Rutinas y hábitos de trabajo');
INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos)
SELECT 'Especial','Funciones Ejecutivas','Único',1,'Organización de cosas y tiempos','Actividades de ordenar los útiles escolares, el espacio de trabajo y los tiempos de cada actividad, con autocontrol de atrasos e inasistencias y uso adecuado del material escolar.',2,4
WHERE NOT EXISTS (SELECT 1 FROM public.cat_contenidos WHERE nivel='Especial' AND area='Funciones Ejecutivas' AND grado='Único' AND titulo='Organización de cosas y tiempos');
INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos)
SELECT 'Especial','Funciones Ejecutivas','Único',1,'Memoria de trabajo aplicada a consignas','Ejercicios de retener y ejecutar consignas de dos y tres pasos durante juegos y tareas, aumentando gradualmente la cantidad de elementos a sostener en la mente.',3,4
WHERE NOT EXISTS (SELECT 1 FROM public.cat_contenidos WHERE nivel='Especial' AND area='Funciones Ejecutivas' AND grado='Único' AND titulo='Memoria de trabajo aplicada a consignas');
INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos)
SELECT 'Especial','Funciones Ejecutivas','Único',1,'Planificación de procedimientos','El estudiante anticipa y ordena los pasos de una actividad antes de ejecutarla (qué necesito, qué hago primero, qué hago después), usando modelos y construcciones guiadas.',4,4
WHERE NOT EXISTS (SELECT 1 FROM public.cat_contenidos WHERE nivel='Especial' AND area='Funciones Ejecutivas' AND grado='Único' AND titulo='Planificación de procedimientos');
INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos)
SELECT 'Especial','Funciones Ejecutivas','Único',1,'Inhibición de respuesta y autorregulación','Juegos de esperar el turno, detenerse ante una señal y pensar antes de responder, que consolidan la inhibición de respuesta y la autorregulación de la conducta.',1,4
WHERE NOT EXISTS (SELECT 1 FROM public.cat_contenidos WHERE nivel='Especial' AND area='Funciones Ejecutivas' AND grado='Único' AND titulo='Inhibición de respuesta y autorregulación');
INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos)
SELECT 'Especial','Funciones Ejecutivas','Único',1,'Flexibilidad ante cambios y alternativas','Dinámicas con cambio de reglas o de criterio a mitad del juego para ejercitar la flexibilidad, aceptando nuevas formas de resolver una misma tarea.',2,4
WHERE NOT EXISTS (SELECT 1 FROM public.cat_contenidos WHERE nivel='Especial' AND area='Funciones Ejecutivas' AND grado='Único' AND titulo='Flexibilidad ante cambios y alternativas');
INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos)
SELECT 'Especial','Funciones Ejecutivas','Único',1,'Persistencia, ejecución dual y anticipación','Actividades que exigen sostener el esfuerzo hasta terminar, realizar dos acciones coordinadas (ejecución dual, multitarea) y anticipar el resultado de las propias acciones.',3,4
WHERE NOT EXISTS (SELECT 1 FROM public.cat_contenidos WHERE nivel='Especial' AND area='Funciones Ejecutivas' AND grado='Único' AND titulo='Persistencia, ejecución dual y anticipación');
INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos)
SELECT 'Especial','Funciones Socioemocionales','Único',1,'Autoestima y autoconfianza','Actividades de reconocimiento de logros, cualidades y potencialidades propias, con experiencias de éxito graduadas que previenen la baja autoestima asociada al rezago escolar.',1,4
WHERE NOT EXISTS (SELECT 1 FROM public.cat_contenidos WHERE nivel='Especial' AND area='Funciones Socioemocionales' AND grado='Único' AND titulo='Autoestima y autoconfianza');
INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos)
SELECT 'Especial','Funciones Socioemocionales','Único',1,'Canalización y control de emociones','Identificación y expresión de emociones mediante diálogos, catarsis emocional, dramatizaciones y técnicas de calma, para canalizar y controlar las emociones en el aula y el hogar.',2,4
WHERE NOT EXISTS (SELECT 1 FROM public.cat_contenidos WHERE nivel='Especial' AND area='Funciones Socioemocionales' AND grado='Único' AND titulo='Canalización y control de emociones');
INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos)
SELECT 'Especial','Funciones Socioemocionales','Único',1,'Adaptabilidad y resiliencia','Dinámicas y juegos que exponen al estudiante a experiencias nuevas, desconocidas o sorprendentes, fortaleciendo su adaptabilidad a la escuela y su resiliencia ante el error.',3,4
WHERE NOT EXISTS (SELECT 1 FROM public.cat_contenidos WHERE nivel='Especial' AND area='Funciones Socioemocionales' AND grado='Único' AND titulo='Adaptabilidad y resiliencia');
INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos)
SELECT 'Especial','Funciones Socioemocionales','Único',1,'Desarrollo personal y social','Juegos cooperativos y trabajo con pares que promueven el desarrollo personal y social, la relación con compañeros y la participación en la comunidad educativa.',4,4
WHERE NOT EXISTS (SELECT 1 FROM public.cat_contenidos WHERE nivel='Especial' AND area='Funciones Socioemocionales' AND grado='Único' AND titulo='Desarrollo personal y social');
INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos)
SELECT 'Especial','Funciones Socioemocionales','Único',1,'Autonomía en actividades instrumentadas de la vida diaria','Consolidación del autocuidado de útiles escolares, aseo personal, alimentación, uso adecuado de prendas de vestir y autocuidado del peligro, como base de la autonomía funcional.',1,4
WHERE NOT EXISTS (SELECT 1 FROM public.cat_contenidos WHERE nivel='Especial' AND area='Funciones Socioemocionales' AND grado='Único' AND titulo='Autonomía en actividades instrumentadas de la vida diaria');
INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos)
SELECT 'Especial','Funciones Socioemocionales','Único',1,'Manejo del tiempo y del dinero','Actividades prácticas de manejo del tiempo (horarios, calendarios) y del dinero (compras simuladas con monedas didácticas), incluyendo croquis de ubicación de su entorno.',2,4
WHERE NOT EXISTS (SELECT 1 FROM public.cat_contenidos WHERE nivel='Especial' AND area='Funciones Socioemocionales' AND grado='Único' AND titulo='Manejo del tiempo y del dinero');
INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos)
SELECT 'Especial','Lectura','Único',1,'Habilidades auditivo-fonológicas','Juegos de escuchar, reconocer y diferenciar sonidos y fonemas del habla, evitando la confusión de fonemas semejantes, como base del aprendizaje lector.',1,4
WHERE NOT EXISTS (SELECT 1 FROM public.cat_contenidos WHERE nivel='Especial' AND area='Lectura' AND grado='Único' AND titulo='Habilidades auditivo-fonológicas');
INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos)
SELECT 'Especial','Lectura','Único',1,'Conciencia fonológica: jugar con sonidos, sílabas y palabras','Actividades de oír, manipular y jugar con los sonidos y las palabras: segmentar sílabas con palmas, identificar sonido inicial y final, rimar. La conciencia fonológica es altamente predictiva del aprendizaje de la lectura.',2,4
WHERE NOT EXISTS (SELECT 1 FROM public.cat_contenidos WHERE nivel='Especial' AND area='Lectura' AND grado='Único' AND titulo='Conciencia fonológica: jugar con sonidos, sílabas y palabras');
INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos)
SELECT 'Especial','Lectura','Único',1,'Decodificación de sílabas y palabras con métodos sintéticos','Inducción a la decodificación mediante los métodos fonético, alfabético y silábico, con letras móviles y tarjetas, avanzando de la sílaba directa a palabras y frases.',3,4
WHERE NOT EXISTS (SELECT 1 FROM public.cat_contenidos WHERE nivel='Especial' AND area='Lectura' AND grado='Único' AND titulo='Decodificación de sílabas y palabras con métodos sintéticos');
INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos)
SELECT 'Especial','Lectura','Único',1,'Lectura global con palabra generadora','Aplicación de los métodos analítico global y de la palabra generadora: se parte de palabras significativas con imagen, se analizan sus sílabas y se generan palabras nuevas.',4,4
WHERE NOT EXISTS (SELECT 1 FROM public.cat_contenidos WHERE nivel='Especial' AND area='Lectura' AND grado='Único' AND titulo='Lectura global con palabra generadora');
INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos)
SELECT 'Especial','Lectura','Único',1,'Procesamiento viso-espacial aplicado a la lectura','Ejercicios de seguimiento visual de líneas, discriminación de grafemas semejantes y orientación del renglón, consolidando el procesamiento viso-espacial que exige el texto escrito.',1,4
WHERE NOT EXISTS (SELECT 1 FROM public.cat_contenidos WHERE nivel='Especial' AND area='Lectura' AND grado='Único' AND titulo='Procesamiento viso-espacial aplicado a la lectura');
INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos)
SELECT 'Especial','Lectura','Único',1,'Velocidad y fluidez lectora','Lecturas repetidas y graduadas de sílabas, palabras y textos cortos, registrando el progreso del estudiante para mejorar la velocidad lectora sin perder la precisión.',2,4
WHERE NOT EXISTS (SELECT 1 FROM public.cat_contenidos WHERE nivel='Especial' AND area='Lectura' AND grado='Único' AND titulo='Velocidad y fluidez lectora');
INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos)
SELECT 'Especial','Lectura','Único',1,'Estrategias de comprensión lectora','Aplicación de estrategias de comprensión lectora: anticipar desde la imagen, responder preguntas literales, renarrar el texto y ordenar los hechos de la historia.',3,4
WHERE NOT EXISTS (SELECT 1 FROM public.cat_contenidos WHERE nivel='Especial' AND area='Lectura' AND grado='Único' AND titulo='Estrategias de comprensión lectora');
INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos)
SELECT 'Especial','Escritura','Único',1,'Patrones motores en la escritura de letras','Consolidación de los patrones motores de la grafía mediante trazado en bandeja de arena, plantillas, punzones y pautas, cuidando la postura, la prensión y la direccionalidad del trazo.',1,4
WHERE NOT EXISTS (SELECT 1 FROM public.cat_contenidos WHERE nivel='Especial' AND area='Escritura' AND grado='Único' AND titulo='Patrones motores en la escritura de letras');
INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos)
SELECT 'Especial','Escritura','Único',1,'Corrección de rotación de letras','Habilidades de corrección de rotación de letras (b-d, p-q) mediante apoyo viso-espacial, claves de color y trazado kinestésico y háptico de los grafemas que se confunden.',2,4
WHERE NOT EXISTS (SELECT 1 FROM public.cat_contenidos WHERE nivel='Especial' AND area='Escritura' AND grado='Único' AND titulo='Corrección de rotación de letras');
INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos)
SELECT 'Especial','Escritura','Único',1,'Corrección de omisión y adición de letras y sílabas','Ejercicios de segmentar oralmente la palabra antes de escribirla, contar sus sílabas y verificar lo escrito, corrigiendo omisiones y adiciones de letras y sílabas.',3,4
WHERE NOT EXISTS (SELECT 1 FROM public.cat_contenidos WHERE nivel='Especial' AND area='Escritura' AND grado='Único' AND titulo='Corrección de omisión y adición de letras y sílabas');
INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos)
SELECT 'Especial','Escritura','Único',1,'Corrección de inversión de letras y sílabas','Habilidades de corrección de inversión de letras y sílabas mediante armado ordenado con letras móviles, lectura de lo producido y comparación con el modelo correcto.',4,4
WHERE NOT EXISTS (SELECT 1 FROM public.cat_contenidos WHERE nivel='Especial' AND area='Escritura' AND grado='Único' AND titulo='Corrección de inversión de letras y sílabas');
INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos)
SELECT 'Especial','Escritura','Único',1,'Habilidades morfosintácticas y ortografía','Actividades de concordancia, orden de la frase y uso progresivo de mayúsculas y ortografía básica, consolidando las habilidades morfosintácticas en oraciones propias.',1,4
WHERE NOT EXISTS (SELECT 1 FROM public.cat_contenidos WHERE nivel='Especial' AND area='Escritura' AND grado='Único' AND titulo='Habilidades morfosintácticas y ortografía');
INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos)
SELECT 'Especial','Escritura','Único',1,'Habilidades semánticas y estructuración de textos','Producción guiada de textos cortos con sentido: completar frases, ordenar oraciones y escribir mensajes propios, desarrollando las habilidades semánticas y la estructuración del texto.',2,4
WHERE NOT EXISTS (SELECT 1 FROM public.cat_contenidos WHERE nivel='Especial' AND area='Escritura' AND grado='Único' AND titulo='Habilidades semánticas y estructuración de textos');
INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos)
SELECT 'Especial','Razonamiento Lógico-Verbal','Único',1,'Discriminación de fonemas y grafemas semejantes','Habilidades para evitar la confusión de fonemas semejantes y corregir la confusión de grafemas semejantes, mediante pares de palabras, juegos verbales y apoyo visual.',1,4
WHERE NOT EXISTS (SELECT 1 FROM public.cat_contenidos WHERE nivel='Especial' AND area='Razonamiento Lógico-Verbal' AND grado='Único' AND titulo='Discriminación de fonemas y grafemas semejantes');
INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos)
SELECT 'Especial','Razonamiento Lógico-Verbal','Único',1,'Conceptos básicos: cantidad, orden, tamaño, forma y posición','Manejo de los conceptos básicos de cantidad, orden, tamaño, forma y posición con objetos concretos del entorno, avanzando de lo concreto a lo iconográfico y simbólico.',2,4
WHERE NOT EXISTS (SELECT 1 FROM public.cat_contenidos WHERE nivel='Especial' AND area='Razonamiento Lógico-Verbal' AND grado='Único' AND titulo='Conceptos básicos: cantidad, orden, tamaño, forma y posición');
INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos)
SELECT 'Especial','Razonamiento Lógico-Verbal','Único',1,'Secuencias y ordenamiento temporal-espacial','Ordenamiento de secuencias de imágenes y hechos (qué pasó primero, qué pasó después) y de patrones espaciales, aplicando los métodos espacial, temporal y de secuencias.',3,4
WHERE NOT EXISTS (SELECT 1 FROM public.cat_contenidos WHERE nivel='Especial' AND area='Razonamiento Lógico-Verbal' AND grado='Único' AND titulo='Secuencias y ordenamiento temporal-espacial');
INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos)
SELECT 'Especial','Razonamiento Lógico-Verbal','Único',1,'Razonamiento deductivo e inductivo','Juegos de sacar conclusiones a partir de reglas dadas (deducción) y de descubrir la regla a partir de ejemplos (inducción), con material concreto y consignas verbales.',4,4
WHERE NOT EXISTS (SELECT 1 FROM public.cat_contenidos WHERE nivel='Especial' AND area='Razonamiento Lógico-Verbal' AND grado='Único' AND titulo='Razonamiento deductivo e inductivo');
INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos)
SELECT 'Especial','Razonamiento Lógico-Verbal','Único',1,'Razonamiento analógico, comparativo y causal','Aplicación de los métodos analógico comparativo, asociativo y causal: completar analogías, encontrar semejanzas y diferencias y explicar causas y consecuencias.',1,4
WHERE NOT EXISTS (SELECT 1 FROM public.cat_contenidos WHERE nivel='Especial' AND area='Razonamiento Lógico-Verbal' AND grado='Único' AND titulo='Razonamiento analógico, comparativo y causal');
INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos)
SELECT 'Especial','Razonamiento Lógico-Verbal','Único',1,'Comprensión e inferencia verbal','Actividades del método argumentativo y verbal: adivinanzas, absurdos y preguntas inferenciales sobre relatos escuchados, en las que el estudiante fundamenta sus respuestas.',2,4
WHERE NOT EXISTS (SELECT 1 FROM public.cat_contenidos WHERE nivel='Especial' AND area='Razonamiento Lógico-Verbal' AND grado='Único' AND titulo='Comprensión e inferencia verbal');
INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos)
SELECT 'Especial','Cálculo Matemático','Único',1,'Conocimientos numéricos básicos y noción de conservación','Consolidación de los conocimientos numéricos básicos y de la noción de conservación de cantidad, peso y volumen mediante trasvases y comparaciones con material concreto.',1,4
WHERE NOT EXISTS (SELECT 1 FROM public.cat_contenidos WHERE nivel='Especial' AND area='Cálculo Matemático' AND grado='Único' AND titulo='Conocimientos numéricos básicos y noción de conservación');
INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos)
SELECT 'Especial','Cálculo Matemático','Único',1,'Seriación, clasificación y función simbólica','Manejo de las nociones de seriación y de clase ordenando y agrupando objetos por atributos, y de la función simbólica al representar cantidades con dibujos y signos.',2,4
WHERE NOT EXISTS (SELECT 1 FROM public.cat_contenidos WHERE nivel='Especial' AND area='Cálculo Matemático' AND grado='Único' AND titulo='Seriación, clasificación y función simbólica');
INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos)
SELECT 'Especial','Cálculo Matemático','Único',1,'Números cardinales y ordinales: concreto, icónico y simbólico','Trabajo del número cardinal y ordinal con representación concreta, icónica y simbólica, usando semillas, regletas Cuisenaire y tarjetas numéricas, de lo palpable a lo abstracto.',3,4
WHERE NOT EXISTS (SELECT 1 FROM public.cat_contenidos WHERE nivel='Especial' AND area='Cálculo Matemático' AND grado='Único' AND titulo='Números cardinales y ordinales: concreto, icónico y simbólico');
INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos)
SELECT 'Especial','Cálculo Matemático','Único',1,'Patrones motores en la escritura de números','Consolidación de los patrones motores de la escritura de números mediante trazado en arena, plantillas y pautas, corrigiendo rotaciones e inversiones de cifras.',4,4
WHERE NOT EXISTS (SELECT 1 FROM public.cat_contenidos WHERE nivel='Especial' AND area='Cálculo Matemático' AND grado='Único' AND titulo='Patrones motores en la escritura de números');
INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos)
SELECT 'Especial','Cálculo Matemático','Único',1,'Operaciones de conjuntos y las cuatro operaciones aritméticas','Inducción a las operaciones de conjuntos y a las cuatro operaciones aritméticas con apoyo del ábaco, el método Singapur y el método ABN, partiendo siempre de material concreto.',1,4
WHERE NOT EXISTS (SELECT 1 FROM public.cat_contenidos WHERE nivel='Especial' AND area='Cálculo Matemático' AND grado='Único' AND titulo='Operaciones de conjuntos y las cuatro operaciones aritméticas');
INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos)
SELECT 'Especial','Cálculo Matemático','Único',1,'Estimación y cálculo mental','Habilidad del manejo de estimación para el entrenamiento del cálculo mental, aplicando tips de cálculo mental, mano-matemática y juegos con dados y tarjetas.',2,4
WHERE NOT EXISTS (SELECT 1 FROM public.cat_contenidos WHERE nivel='Especial' AND area='Cálculo Matemático' AND grado='Único' AND titulo='Estimación y cálculo mental');
INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos)
SELECT 'Especial','Cálculo Matemático','Único',1,'Resolución de problemas y lenguaje matemático','Estrategias de resolución de problemas matemáticos de la vida diaria (compras, repartos), desarrollando el entendimiento y uso del lenguaje matemático paso a paso.',3,4
WHERE NOT EXISTS (SELECT 1 FROM public.cat_contenidos WHERE nivel='Especial' AND area='Cálculo Matemático' AND grado='Único' AND titulo='Resolución de problemas y lenguaje matemático');
INSERT INTO public.cat_recursos_didacticos (nivel, area, titulo, tipo)
SELECT 'Especial','Funciones Motoras','Aros, cuerdas y pelotas para circuitos psicomotores','material'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_recursos_didacticos WHERE nivel='Especial' AND area='Funciones Motoras' AND titulo='Aros, cuerdas y pelotas para circuitos psicomotores');
INSERT INTO public.cat_recursos_didacticos (nivel, area, titulo, tipo)
SELECT 'Especial','Funciones Motoras','Rayuela y juegos tradicionales de salto y equilibrio','juego'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_recursos_didacticos WHERE nivel='Especial' AND area='Funciones Motoras' AND titulo='Rayuela y juegos tradicionales de salto y equilibrio');
INSERT INTO public.cat_recursos_didacticos (nivel, area, titulo, tipo)
SELECT 'Especial','Funciones Motoras','Bloques y barras de equilibrio','material'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_recursos_didacticos WHERE nivel='Especial' AND area='Funciones Motoras' AND titulo='Bloques y barras de equilibrio');
INSERT INTO public.cat_recursos_didacticos (nivel, area, titulo, tipo)
SELECT 'Especial','Funciones Motoras','Punzones, pinzas y plantillas de trazo para motricidad fina','material'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_recursos_didacticos WHERE nivel='Especial' AND area='Funciones Motoras' AND titulo='Punzones, pinzas y plantillas de trazo para motricidad fina');
INSERT INTO public.cat_recursos_didacticos (nivel, area, titulo, tipo)
SELECT 'Especial','Funciones Motoras','Espejo de cuerpo entero para el esquema corporal','material'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_recursos_didacticos WHERE nivel='Especial' AND area='Funciones Motoras' AND titulo='Espejo de cuerpo entero para el esquema corporal');
INSERT INTO public.cat_recursos_didacticos (nivel, area, titulo, tipo)
SELECT 'Especial','Funciones Motoras','Semillas, piedritas y tapas para ensartar y trasladar','recurso_natural'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_recursos_didacticos WHERE nivel='Especial' AND area='Funciones Motoras' AND titulo='Semillas, piedritas y tapas para ensartar y trasladar');
INSERT INTO public.cat_recursos_didacticos (nivel, area, titulo, tipo)
SELECT 'Especial','Funciones Motoras','Canciones y ritmos grabados para coordinación y ritmo','digital'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_recursos_didacticos WHERE nivel='Especial' AND area='Funciones Motoras' AND titulo='Canciones y ritmos grabados para coordinación y ritmo');
INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido)
SELECT 'Especial','Funciones Motoras','SER','Participa con seguridad y agrado en las actividades de psicomotricidad','actitudinal'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE nivel='Especial' AND area='Funciones Motoras' AND texto='Participa con seguridad y agrado en las actividades de psicomotricidad');
INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido)
SELECT 'Especial','Funciones Motoras','SER','Persevera en los ejercicios motores aunque le exijan esfuerzo','actitudinal'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE nivel='Especial' AND area='Funciones Motoras' AND texto='Persevera en los ejercicios motores aunque le exijan esfuerzo');
INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido)
SELECT 'Especial','Funciones Motoras','SABER','Reconoce y nombra las partes de su cuerpo en sí mismo y en otros','conceptual'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE nivel='Especial' AND area='Funciones Motoras' AND texto='Reconoce y nombra las partes de su cuerpo en sí mismo y en otros');
INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido)
SELECT 'Especial','Funciones Motoras','SABER','Identifica su lado derecho e izquierdo y las nociones espaciales básicas','conceptual'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE nivel='Especial' AND area='Funciones Motoras' AND texto='Identifica su lado derecho e izquierdo y las nociones espaciales básicas');
INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido)
SELECT 'Especial','Funciones Motoras','SABER','Distingue nociones temporales de antes, durante y después en sus rutinas','conceptual'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE nivel='Especial' AND area='Funciones Motoras' AND texto='Distingue nociones temporales de antes, durante y después en sus rutinas');
INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido)
SELECT 'Especial','Funciones Motoras','HACER','Ejecuta circuitos de motricidad gruesa con equilibrio y coordinación crecientes','procedimental'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE nivel='Especial' AND area='Funciones Motoras' AND texto='Ejecuta circuitos de motricidad gruesa con equilibrio y coordinación crecientes');
INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido)
SELECT 'Especial','Funciones Motoras','HACER','Realiza actividades de motricidad fina (ensartar, punzar, recortar) con precisión progresiva','procedimental'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE nivel='Especial' AND area='Funciones Motoras' AND texto='Realiza actividades de motricidad fina (ensartar, punzar, recortar) con precisión progresiva');
INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido)
SELECT 'Especial','Funciones Motoras','HACER','Reproduce ritmos y trazos respetando la direccionalidad con apoyo del modelo','procedimental'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE nivel='Especial' AND area='Funciones Motoras' AND texto='Reproduce ritmos y trazos respetando la direccionalidad con apoyo del modelo');
INSERT INTO public.cat_recursos_didacticos (nivel, area, titulo, tipo)
SELECT 'Especial','Funciones Cognitivas','Memorama de tarjetas ilustradas','juego'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_recursos_didacticos WHERE nivel='Especial' AND area='Funciones Cognitivas' AND titulo='Memorama de tarjetas ilustradas');
INSERT INTO public.cat_recursos_didacticos (nivel, area, titulo, tipo)
SELECT 'Especial','Funciones Cognitivas','Láminas de figura-fondo y constancia de forma','material'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_recursos_didacticos WHERE nivel='Especial' AND area='Funciones Cognitivas' AND titulo='Láminas de figura-fondo y constancia de forma');
INSERT INTO public.cat_recursos_didacticos (nivel, area, titulo, tipo)
SELECT 'Especial','Funciones Cognitivas','Rompecabezas graduados por número de piezas','juego'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_recursos_didacticos WHERE nivel='Especial' AND area='Funciones Cognitivas' AND titulo='Rompecabezas graduados por número de piezas');
INSERT INTO public.cat_recursos_didacticos (nivel, area, titulo, tipo)
SELECT 'Especial','Funciones Cognitivas','Instrumentos y frascos sonoros para discriminación auditiva','material'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_recursos_didacticos WHERE nivel='Especial' AND area='Funciones Cognitivas' AND titulo='Instrumentos y frascos sonoros para discriminación auditiva');
INSERT INTO public.cat_recursos_didacticos (nivel, area, titulo, tipo)
SELECT 'Especial','Funciones Cognitivas','Loterías y dominós de imágenes','juego'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_recursos_didacticos WHERE nivel='Especial' AND area='Funciones Cognitivas' AND titulo='Loterías y dominós de imágenes');
INSERT INTO public.cat_recursos_didacticos (nivel, area, titulo, tipo)
SELECT 'Especial','Funciones Cognitivas','Apps sencillas de atención y memoria','digital'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_recursos_didacticos WHERE nivel='Especial' AND area='Funciones Cognitivas' AND titulo='Apps sencillas de atención y memoria');
INSERT INTO public.cat_recursos_didacticos (nivel, area, titulo, tipo)
SELECT 'Especial','Funciones Cognitivas','Hojas, semillas y texturas del entorno para clasificar','recurso_natural'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_recursos_didacticos WHERE nivel='Especial' AND area='Funciones Cognitivas' AND titulo='Hojas, semillas y texturas del entorno para clasificar');
INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido)
SELECT 'Especial','Funciones Cognitivas','SER','Muestra interés y disposición ante las actividades que exigen atención','actitudinal'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE nivel='Especial' AND area='Funciones Cognitivas' AND texto='Muestra interés y disposición ante las actividades que exigen atención');
INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido)
SELECT 'Especial','Funciones Cognitivas','SER','Acepta los retos de memoria y percepción con actitud positiva ante el error','actitudinal'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE nivel='Especial' AND area='Funciones Cognitivas' AND texto='Acepta los retos de memoria y percepción con actitud positiva ante el error');
INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido)
SELECT 'Especial','Funciones Cognitivas','SABER','Identifica semejanzas y diferencias entre figuras, sonidos y objetos','conceptual'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE nivel='Especial' AND area='Funciones Cognitivas' AND texto='Identifica semejanzas y diferencias entre figuras, sonidos y objetos');
INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido)
SELECT 'Especial','Funciones Cognitivas','SABER','Reconoce la posición de objetos y símbolos en el espacio con apoyo visual','conceptual'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE nivel='Especial' AND area='Funciones Cognitivas' AND texto='Reconoce la posición de objetos y símbolos en el espacio con apoyo visual');
INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido)
SELECT 'Especial','Funciones Cognitivas','SABER','Comprende consignas verbales de complejidad creciente','conceptual'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE nivel='Especial' AND area='Funciones Cognitivas' AND texto='Comprende consignas verbales de complejidad creciente');
INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido)
SELECT 'Especial','Funciones Cognitivas','HACER','Mantiene la atención en la tarea por periodos crecientes','procedimental'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE nivel='Especial' AND area='Funciones Cognitivas' AND texto='Mantiene la atención en la tarea por periodos crecientes');
INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido)
SELECT 'Especial','Funciones Cognitivas','HACER','Evoca series de elementos y consignas de varios pasos con apoyos decrecientes','procedimental'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE nivel='Especial' AND area='Funciones Cognitivas' AND texto='Evoca series de elementos y consignas de varios pasos con apoyos decrecientes');
INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido)
SELECT 'Especial','Funciones Cognitivas','HACER','Arma y descompone figuras y palabras aplicando análisis y síntesis','procedimental'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE nivel='Especial' AND area='Funciones Cognitivas' AND texto='Arma y descompone figuras y palabras aplicando análisis y síntesis');
INSERT INTO public.cat_recursos_didacticos (nivel, area, titulo, tipo)
SELECT 'Especial','Funciones Ejecutivas','Tablero de rutinas con pictogramas','material'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_recursos_didacticos WHERE nivel='Especial' AND area='Funciones Ejecutivas' AND titulo='Tablero de rutinas con pictogramas');
INSERT INTO public.cat_recursos_didacticos (nivel, area, titulo, tipo)
SELECT 'Especial','Funciones Ejecutivas','Relojes de arena y cronómetros','material'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_recursos_didacticos WHERE nivel='Especial' AND area='Funciones Ejecutivas' AND titulo='Relojes de arena y cronómetros');
INSERT INTO public.cat_recursos_didacticos (nivel, area, titulo, tipo)
SELECT 'Especial','Funciones Ejecutivas','Juegos de mesa con turnos y reglas','juego'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_recursos_didacticos WHERE nivel='Especial' AND area='Funciones Ejecutivas' AND titulo='Juegos de mesa con turnos y reglas');
INSERT INTO public.cat_recursos_didacticos (nivel, area, titulo, tipo)
SELECT 'Especial','Funciones Ejecutivas','Horario visual y calendario semanal','material'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_recursos_didacticos WHERE nivel='Especial' AND area='Funciones Ejecutivas' AND titulo='Horario visual y calendario semanal');
INSERT INTO public.cat_recursos_didacticos (nivel, area, titulo, tipo)
SELECT 'Especial','Funciones Ejecutivas','Juegos de construcción con modelo para copiar','juego'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_recursos_didacticos WHERE nivel='Especial' AND area='Funciones Ejecutivas' AND titulo='Juegos de construcción con modelo para copiar');
INSERT INTO public.cat_recursos_didacticos (nivel, area, titulo, tipo)
SELECT 'Especial','Funciones Ejecutivas','Semáforo de autorregulación (rojo-amarillo-verde)','material'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_recursos_didacticos WHERE nivel='Especial' AND area='Funciones Ejecutivas' AND titulo='Semáforo de autorregulación (rojo-amarillo-verde)');
INSERT INTO public.cat_recursos_didacticos (nivel, area, titulo, tipo)
SELECT 'Especial','Funciones Ejecutivas','Temporizador visual en tableta o celular','digital'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_recursos_didacticos WHERE nivel='Especial' AND area='Funciones Ejecutivas' AND titulo='Temporizador visual en tableta o celular');
INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido)
SELECT 'Especial','Funciones Ejecutivas','SER','Asume con responsabilidad sus rutinas y el cuidado de sus materiales','actitudinal'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE nivel='Especial' AND area='Funciones Ejecutivas' AND texto='Asume con responsabilidad sus rutinas y el cuidado de sus materiales');
INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido)
SELECT 'Especial','Funciones Ejecutivas','SER','Acepta los cambios de regla o de actividad con flexibilidad creciente','actitudinal'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE nivel='Especial' AND area='Funciones Ejecutivas' AND texto='Acepta los cambios de regla o de actividad con flexibilidad creciente');
INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido)
SELECT 'Especial','Funciones Ejecutivas','SABER','Identifica los pasos necesarios para realizar una tarea antes de ejecutarla','conceptual'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE nivel='Especial' AND area='Funciones Ejecutivas' AND texto='Identifica los pasos necesarios para realizar una tarea antes de ejecutarla');
INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido)
SELECT 'Especial','Funciones Ejecutivas','SABER','Reconoce la secuencia de sus rutinas diarias y los tiempos de cada actividad','conceptual'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE nivel='Especial' AND area='Funciones Ejecutivas' AND texto='Reconoce la secuencia de sus rutinas diarias y los tiempos de cada actividad');
INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido)
SELECT 'Especial','Funciones Ejecutivas','SABER','Comprende las reglas de los juegos y la importancia de esperar el turno','conceptual'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE nivel='Especial' AND area='Funciones Ejecutivas' AND texto='Comprende las reglas de los juegos y la importancia de esperar el turno');
INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido)
SELECT 'Especial','Funciones Ejecutivas','HACER','Organiza sus útiles y su espacio de trabajo con apoyo del tablero de rutinas','procedimental'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE nivel='Especial' AND area='Funciones Ejecutivas' AND texto='Organiza sus útiles y su espacio de trabajo con apoyo del tablero de rutinas');
INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido)
SELECT 'Especial','Funciones Ejecutivas','HACER','Planifica y ejecuta tareas de varios pasos siguiendo un modelo','procedimental'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE nivel='Especial' AND area='Funciones Ejecutivas' AND texto='Planifica y ejecuta tareas de varios pasos siguiendo un modelo');
INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido)
SELECT 'Especial','Funciones Ejecutivas','HACER','Inhibe respuestas impulsivas y espera su turno en juegos con reglas','procedimental'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE nivel='Especial' AND area='Funciones Ejecutivas' AND texto='Inhibe respuestas impulsivas y espera su turno en juegos con reglas');
INSERT INTO public.cat_recursos_didacticos (nivel, area, titulo, tipo)
SELECT 'Especial','Funciones Socioemocionales','Tarjetas de emociones con rostros','material'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_recursos_didacticos WHERE nivel='Especial' AND area='Funciones Socioemocionales' AND titulo='Tarjetas de emociones con rostros');
INSERT INTO public.cat_recursos_didacticos (nivel, area, titulo, tipo)
SELECT 'Especial','Funciones Socioemocionales','Títeres para dramatización de situaciones','juego'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_recursos_didacticos WHERE nivel='Especial' AND area='Funciones Socioemocionales' AND titulo='Títeres para dramatización de situaciones');
INSERT INTO public.cat_recursos_didacticos (nivel, area, titulo, tipo)
SELECT 'Especial','Funciones Socioemocionales','Álbum personal de logros y cualidades','material'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_recursos_didacticos WHERE nivel='Especial' AND area='Funciones Socioemocionales' AND titulo='Álbum personal de logros y cualidades');
INSERT INTO public.cat_recursos_didacticos (nivel, area, titulo, tipo)
SELECT 'Especial','Funciones Socioemocionales','Juegos cooperativos de mesa y de patio','juego'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_recursos_didacticos WHERE nivel='Especial' AND area='Funciones Socioemocionales' AND titulo='Juegos cooperativos de mesa y de patio');
INSERT INTO public.cat_recursos_didacticos (nivel, area, titulo, tipo)
SELECT 'Especial','Funciones Socioemocionales','Frasco de la calma y rincón de respiración','material'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_recursos_didacticos WHERE nivel='Especial' AND area='Funciones Socioemocionales' AND titulo='Frasco de la calma y rincón de respiración');
INSERT INTO public.cat_recursos_didacticos (nivel, area, titulo, tipo)
SELECT 'Especial','Funciones Socioemocionales','Monedas y billetes didácticos para compras simuladas','material'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_recursos_didacticos WHERE nivel='Especial' AND area='Funciones Socioemocionales' AND titulo='Monedas y billetes didácticos para compras simuladas');
INSERT INTO public.cat_recursos_didacticos (nivel, area, titulo, tipo)
SELECT 'Especial','Funciones Socioemocionales','Cuentos ilustrados sobre emociones y convivencia','material'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_recursos_didacticos WHERE nivel='Especial' AND area='Funciones Socioemocionales' AND titulo='Cuentos ilustrados sobre emociones y convivencia');
INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido)
SELECT 'Especial','Funciones Socioemocionales','SER','Valora sus logros y expresa una imagen positiva de sí mismo','actitudinal'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE nivel='Especial' AND area='Funciones Socioemocionales' AND texto='Valora sus logros y expresa una imagen positiva de sí mismo');
INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido)
SELECT 'Especial','Funciones Socioemocionales','SER','Se adapta a experiencias nuevas y se recupera del error con apoyo del maestro','actitudinal'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE nivel='Especial' AND area='Funciones Socioemocionales' AND texto='Se adapta a experiencias nuevas y se recupera del error con apoyo del maestro');
INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido)
SELECT 'Especial','Funciones Socioemocionales','SABER','Identifica y nombra emociones básicas en sí mismo y en los demás','conceptual'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE nivel='Especial' AND area='Funciones Socioemocionales' AND texto='Identifica y nombra emociones básicas en sí mismo y en los demás');
INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido)
SELECT 'Especial','Funciones Socioemocionales','SABER','Reconoce situaciones de peligro y las normas de autocuidado personal','conceptual'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE nivel='Especial' AND area='Funciones Socioemocionales' AND texto='Reconoce situaciones de peligro y las normas de autocuidado personal');
INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido)
SELECT 'Especial','Funciones Socioemocionales','SABER','Conoce el uso del tiempo y del dinero en situaciones de la vida diaria','conceptual'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE nivel='Especial' AND area='Funciones Socioemocionales' AND texto='Conoce el uso del tiempo y del dinero en situaciones de la vida diaria');
INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido)
SELECT 'Especial','Funciones Socioemocionales','HACER','Aplica técnicas de calma para canalizar sus emociones en situaciones de tensión','procedimental'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE nivel='Especial' AND area='Funciones Socioemocionales' AND texto='Aplica técnicas de calma para canalizar sus emociones en situaciones de tensión');
INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido)
SELECT 'Especial','Funciones Socioemocionales','HACER','Participa y coopera con sus pares en juegos y trabajos grupales','procedimental'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE nivel='Especial' AND area='Funciones Socioemocionales' AND texto='Participa y coopera con sus pares en juegos y trabajos grupales');
INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido)
SELECT 'Especial','Funciones Socioemocionales','HACER','Realiza con autonomía creciente su aseo personal y el cuidado de sus útiles','procedimental'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE nivel='Especial' AND area='Funciones Socioemocionales' AND texto='Realiza con autonomía creciente su aseo personal y el cuidado de sus útiles');
INSERT INTO public.cat_recursos_didacticos (nivel, area, titulo, tipo)
SELECT 'Especial','Lectura','Tarjetas fonológicas de sílabas y fonemas','material'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_recursos_didacticos WHERE nivel='Especial' AND area='Lectura' AND titulo='Tarjetas fonológicas de sílabas y fonemas');
INSERT INTO public.cat_recursos_didacticos (nivel, area, titulo, tipo)
SELECT 'Especial','Lectura','Letras móviles','material'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_recursos_didacticos WHERE nivel='Especial' AND area='Lectura' AND titulo='Letras móviles');
INSERT INTO public.cat_recursos_didacticos (nivel, area, titulo, tipo)
SELECT 'Especial','Lectura','Tarjetas de palabra generadora con imagen','material'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_recursos_didacticos WHERE nivel='Especial' AND area='Lectura' AND titulo='Tarjetas de palabra generadora con imagen');
INSERT INTO public.cat_recursos_didacticos (nivel, area, titulo, tipo)
SELECT 'Especial','Lectura','Lotería de sonidos iniciales y rimas','juego'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_recursos_didacticos WHERE nivel='Especial' AND area='Lectura' AND titulo='Lotería de sonidos iniciales y rimas');
INSERT INTO public.cat_recursos_didacticos (nivel, area, titulo, tipo)
SELECT 'Especial','Lectura','Cuentos y textos de lectura graduada','material'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_recursos_didacticos WHERE nivel='Especial' AND area='Lectura' AND titulo='Cuentos y textos de lectura graduada');
INSERT INTO public.cat_recursos_didacticos (nivel, area, titulo, tipo)
SELECT 'Especial','Lectura','Apps sencillas de lectura silábica','digital'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_recursos_didacticos WHERE nivel='Especial' AND area='Lectura' AND titulo='Apps sencillas de lectura silábica');
INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido)
SELECT 'Especial','Lectura','SER','Muestra interés y disfrute por los cuentos y las actividades de lectura','actitudinal'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE nivel='Especial' AND area='Lectura' AND texto='Muestra interés y disfrute por los cuentos y las actividades de lectura');
INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido)
SELECT 'Especial','Lectura','SER','Persevera en la lectura de textos graduados valorando su propio progreso','actitudinal'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE nivel='Especial' AND area='Lectura' AND texto='Persevera en la lectura de textos graduados valorando su propio progreso');
INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido)
SELECT 'Especial','Lectura','SABER','Identifica los sonidos inicial y final de las palabras y segmenta sus sílabas','conceptual'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE nivel='Especial' AND area='Lectura' AND texto='Identifica los sonidos inicial y final de las palabras y segmenta sus sílabas');
INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido)
SELECT 'Especial','Lectura','SABER','Reconoce las letras trabajadas y las asocia con su sonido','conceptual'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE nivel='Especial' AND area='Lectura' AND texto='Reconoce las letras trabajadas y las asocia con su sonido');
INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido)
SELECT 'Especial','Lectura','SABER','Comprende el contenido literal de textos cortos leídos o escuchados','conceptual'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE nivel='Especial' AND area='Lectura' AND texto='Comprende el contenido literal de textos cortos leídos o escuchados');
INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido)
SELECT 'Especial','Lectura','HACER','Decodifica sílabas directas con apoyo visual','procedimental'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE nivel='Especial' AND area='Lectura' AND texto='Decodifica sílabas directas con apoyo visual');
INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido)
SELECT 'Especial','Lectura','HACER','Lee palabras y frases cortas aumentando gradualmente su velocidad lectora','procedimental'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE nivel='Especial' AND area='Lectura' AND texto='Lee palabras y frases cortas aumentando gradualmente su velocidad lectora');
INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido)
SELECT 'Especial','Lectura','HACER','Renarra y ordena los hechos de un texto leído con apoyo de imágenes','procedimental'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE nivel='Especial' AND area='Lectura' AND texto='Renarra y ordena los hechos de un texto leído con apoyo de imágenes');
INSERT INTO public.cat_recursos_didacticos (nivel, area, titulo, tipo)
SELECT 'Especial','Escritura','Punzones y plantillas de grafía','material'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_recursos_didacticos WHERE nivel='Especial' AND area='Escritura' AND titulo='Punzones y plantillas de grafía');
INSERT INTO public.cat_recursos_didacticos (nivel, area, titulo, tipo)
SELECT 'Especial','Escritura','Bandeja de arena para trazar letras con el dedo','recurso_natural'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_recursos_didacticos WHERE nivel='Especial' AND area='Escritura' AND titulo='Bandeja de arena para trazar letras con el dedo');
INSERT INTO public.cat_recursos_didacticos (nivel, area, titulo, tipo)
SELECT 'Especial','Escritura','Pizarras individuales y marcadores','material'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_recursos_didacticos WHERE nivel='Especial' AND area='Escritura' AND titulo='Pizarras individuales y marcadores');
INSERT INTO public.cat_recursos_didacticos (nivel, area, titulo, tipo)
SELECT 'Especial','Escritura','Letras móviles y tarjetas silábicas para armar palabras','material'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_recursos_didacticos WHERE nivel='Especial' AND area='Escritura' AND titulo='Letras móviles y tarjetas silábicas para armar palabras');
INSERT INTO public.cat_recursos_didacticos (nivel, area, titulo, tipo)
SELECT 'Especial','Escritura','Cuadernos de pauta y guías de caligrafía','material'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_recursos_didacticos WHERE nivel='Especial' AND area='Escritura' AND titulo='Cuadernos de pauta y guías de caligrafía');
INSERT INTO public.cat_recursos_didacticos (nivel, area, titulo, tipo)
SELECT 'Especial','Escritura','Juego de formar palabras con fichas de letras','juego'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_recursos_didacticos WHERE nivel='Especial' AND area='Escritura' AND titulo='Juego de formar palabras con fichas de letras');
INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido)
SELECT 'Especial','Escritura','SER','Se esfuerza por mejorar su grafía valorando sus avances','actitudinal'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE nivel='Especial' AND area='Escritura' AND texto='Se esfuerza por mejorar su grafía valorando sus avances');
INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido)
SELECT 'Especial','Escritura','SER','Revisa sus escritos con disposición para corregirlos','actitudinal'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE nivel='Especial' AND area='Escritura' AND texto='Revisa sus escritos con disposición para corregirlos');
INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido)
SELECT 'Especial','Escritura','SABER','Identifica la forma y direccionalidad correcta de las letras trabajadas','conceptual'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE nivel='Especial' AND area='Escritura' AND texto='Identifica la forma y direccionalidad correcta de las letras trabajadas');
INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido)
SELECT 'Especial','Escritura','SABER','Distingue los grafemas que se confunden por rotación con apoyo de claves visuales','conceptual'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE nivel='Especial' AND area='Escritura' AND texto='Distingue los grafemas que se confunden por rotación con apoyo de claves visuales');
INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido)
SELECT 'Especial','Escritura','SABER','Reconoce la estructura de la oración y las normas ortográficas básicas trabajadas','conceptual'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE nivel='Especial' AND area='Escritura' AND texto='Reconoce la estructura de la oración y las normas ortográficas básicas trabajadas');
INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido)
SELECT 'Especial','Escritura','HACER','Traza letras y palabras con patrón motor adecuado usando plantillas y pautas','procedimental'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE nivel='Especial' AND area='Escritura' AND texto='Traza letras y palabras con patrón motor adecuado usando plantillas y pautas');
INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido)
SELECT 'Especial','Escritura','HACER','Escribe palabras segmentando oralmente sus sílabas para evitar omisiones e inversiones','procedimental'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE nivel='Especial' AND area='Escritura' AND texto='Escribe palabras segmentando oralmente sus sílabas para evitar omisiones e inversiones');
INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido)
SELECT 'Especial','Escritura','HACER','Produce oraciones y textos cortos con sentido, con apoyos decrecientes','procedimental'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE nivel='Especial' AND area='Escritura' AND texto='Produce oraciones y textos cortos con sentido, con apoyos decrecientes');
INSERT INTO public.cat_recursos_didacticos (nivel, area, titulo, tipo)
SELECT 'Especial','Razonamiento Lógico-Verbal','Láminas de secuencias temporales para ordenar','juego'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_recursos_didacticos WHERE nivel='Especial' AND area='Razonamiento Lógico-Verbal' AND titulo='Láminas de secuencias temporales para ordenar');
INSERT INTO public.cat_recursos_didacticos (nivel, area, titulo, tipo)
SELECT 'Especial','Razonamiento Lógico-Verbal','Bloques lógicos de forma, tamaño y color','material'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_recursos_didacticos WHERE nivel='Especial' AND area='Razonamiento Lógico-Verbal' AND titulo='Bloques lógicos de forma, tamaño y color');
INSERT INTO public.cat_recursos_didacticos (nivel, area, titulo, tipo)
SELECT 'Especial','Razonamiento Lógico-Verbal','Tarjetas de analogías y absurdos verbales','material'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_recursos_didacticos WHERE nivel='Especial' AND area='Razonamiento Lógico-Verbal' AND titulo='Tarjetas de analogías y absurdos verbales');
INSERT INTO public.cat_recursos_didacticos (nivel, area, titulo, tipo)
SELECT 'Especial','Razonamiento Lógico-Verbal','Figuras geométricas planas','material'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_recursos_didacticos WHERE nivel='Especial' AND area='Razonamiento Lógico-Verbal' AND titulo='Figuras geométricas planas');
INSERT INTO public.cat_recursos_didacticos (nivel, area, titulo, tipo)
SELECT 'Especial','Razonamiento Lógico-Verbal','Recipientes con agua y arena para conservación de cantidad','recurso_natural'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_recursos_didacticos WHERE nivel='Especial' AND area='Razonamiento Lógico-Verbal' AND titulo='Recipientes con agua y arena para conservación de cantidad');
INSERT INTO public.cat_recursos_didacticos (nivel, area, titulo, tipo)
SELECT 'Especial','Razonamiento Lógico-Verbal','Adivinanzas, rimas y juegos verbales','juego'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_recursos_didacticos WHERE nivel='Especial' AND area='Razonamiento Lógico-Verbal' AND titulo='Adivinanzas, rimas y juegos verbales');
INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido)
SELECT 'Especial','Razonamiento Lógico-Verbal','SER','Participa con curiosidad en los juegos de razonamiento y adivinanzas','actitudinal'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE nivel='Especial' AND area='Razonamiento Lógico-Verbal' AND texto='Participa con curiosidad en los juegos de razonamiento y adivinanzas');
INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido)
SELECT 'Especial','Razonamiento Lógico-Verbal','SER','Fundamenta sus respuestas con seguridad creciente y escucha las de sus pares','actitudinal'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE nivel='Especial' AND area='Razonamiento Lógico-Verbal' AND texto='Fundamenta sus respuestas con seguridad creciente y escucha las de sus pares');
INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido)
SELECT 'Especial','Razonamiento Lógico-Verbal','SABER','Maneja los conceptos básicos de cantidad, orden, tamaño, forma y posición','conceptual'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE nivel='Especial' AND area='Razonamiento Lógico-Verbal' AND texto='Maneja los conceptos básicos de cantidad, orden, tamaño, forma y posición');
INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido)
SELECT 'Especial','Razonamiento Lógico-Verbal','SABER','Distingue fonemas y grafemas semejantes en palabras trabajadas','conceptual'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE nivel='Especial' AND area='Razonamiento Lógico-Verbal' AND texto='Distingue fonemas y grafemas semejantes en palabras trabajadas');
INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido)
SELECT 'Especial','Razonamiento Lógico-Verbal','SABER','Comprende relaciones de causa y consecuencia en situaciones cotidianas','conceptual'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE nivel='Especial' AND area='Razonamiento Lógico-Verbal' AND texto='Comprende relaciones de causa y consecuencia en situaciones cotidianas');
INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido)
SELECT 'Especial','Razonamiento Lógico-Verbal','HACER','Ordena secuencias de imágenes y hechos según el tiempo y el espacio','procedimental'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE nivel='Especial' AND area='Razonamiento Lógico-Verbal' AND texto='Ordena secuencias de imágenes y hechos según el tiempo y el espacio');
INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido)
SELECT 'Especial','Razonamiento Lógico-Verbal','HACER','Completa analogías y clasifica objetos aplicando comparaciones con material concreto','procedimental'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE nivel='Especial' AND area='Razonamiento Lógico-Verbal' AND texto='Completa analogías y clasifica objetos aplicando comparaciones con material concreto');
INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido)
SELECT 'Especial','Razonamiento Lógico-Verbal','HACER','Responde preguntas inferenciales sobre relatos escuchados con apoyo del maestro','procedimental'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE nivel='Especial' AND area='Razonamiento Lógico-Verbal' AND texto='Responde preguntas inferenciales sobre relatos escuchados con apoyo del maestro');
INSERT INTO public.cat_recursos_didacticos (nivel, area, titulo, tipo)
SELECT 'Especial','Cálculo Matemático','Ábaco','material'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_recursos_didacticos WHERE nivel='Especial' AND area='Cálculo Matemático' AND titulo='Ábaco');
INSERT INTO public.cat_recursos_didacticos (nivel, area, titulo, tipo)
SELECT 'Especial','Cálculo Matemático','Regletas de Cuisenaire','material'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_recursos_didacticos WHERE nivel='Especial' AND area='Cálculo Matemático' AND titulo='Regletas de Cuisenaire');
INSERT INTO public.cat_recursos_didacticos (nivel, area, titulo, tipo)
SELECT 'Especial','Cálculo Matemático','Semillas y piedritas para conteo y agrupación','recurso_natural'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_recursos_didacticos WHERE nivel='Especial' AND area='Cálculo Matemático' AND titulo='Semillas y piedritas para conteo y agrupación');
INSERT INTO public.cat_recursos_didacticos (nivel, area, titulo, tipo)
SELECT 'Especial','Cálculo Matemático','Dados y juegos de mesa con conteo','juego'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_recursos_didacticos WHERE nivel='Especial' AND area='Cálculo Matemático' AND titulo='Dados y juegos de mesa con conteo');
INSERT INTO public.cat_recursos_didacticos (nivel, area, titulo, tipo)
SELECT 'Especial','Cálculo Matemático','Tarjetas numéricas y bloques multibase','material'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_recursos_didacticos WHERE nivel='Especial' AND area='Cálculo Matemático' AND titulo='Tarjetas numéricas y bloques multibase');
INSERT INTO public.cat_recursos_didacticos (nivel, area, titulo, tipo)
SELECT 'Especial','Cálculo Matemático','Apps sencillas de cálculo mental','digital'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_recursos_didacticos WHERE nivel='Especial' AND area='Cálculo Matemático' AND titulo='Apps sencillas de cálculo mental');
INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido)
SELECT 'Especial','Cálculo Matemático','SER','Muestra confianza y disposición ante las actividades matemáticas','actitudinal'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE nivel='Especial' AND area='Cálculo Matemático' AND texto='Muestra confianza y disposición ante las actividades matemáticas');
INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido)
SELECT 'Especial','Cálculo Matemático','SER','Persevera en la resolución de problemas valorando sus intentos','actitudinal'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE nivel='Especial' AND area='Cálculo Matemático' AND texto='Persevera en la resolución de problemas valorando sus intentos');
INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido)
SELECT 'Especial','Cálculo Matemático','SABER','Reconoce los números trabajados en sus formas concreta, icónica y simbólica','conceptual'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE nivel='Especial' AND area='Cálculo Matemático' AND texto='Reconoce los números trabajados en sus formas concreta, icónica y simbólica');
INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido)
SELECT 'Especial','Cálculo Matemático','SABER','Comprende las nociones de conservación, seriación y clase con material concreto','conceptual'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE nivel='Especial' AND area='Cálculo Matemático' AND texto='Comprende las nociones de conservación, seriación y clase con material concreto');
INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido)
SELECT 'Especial','Cálculo Matemático','SABER','Entiende el lenguaje matemático básico de las operaciones trabajadas','conceptual'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE nivel='Especial' AND area='Cálculo Matemático' AND texto='Entiende el lenguaje matemático básico de las operaciones trabajadas');
INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido)
SELECT 'Especial','Cálculo Matemático','HACER','Resuelve operaciones aritméticas con apoyo del ábaco y las regletas','procedimental'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE nivel='Especial' AND area='Cálculo Matemático' AND texto='Resuelve operaciones aritméticas con apoyo del ábaco y las regletas');
INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido)
SELECT 'Especial','Cálculo Matemático','HACER','Escribe los números con patrón motor adecuado y sin inversiones, con apoyo de plantillas','procedimental'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE nivel='Especial' AND area='Cálculo Matemático' AND texto='Escribe los números con patrón motor adecuado y sin inversiones, con apoyo de plantillas');
INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido)
SELECT 'Especial','Cálculo Matemático','HACER','Resuelve problemas sencillos de la vida diaria explicando sus pasos','procedimental'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE nivel='Especial' AND area='Cálculo Matemático' AND texto='Resuelve problemas sencillos de la vida diaria explicando sus pasos');
