-- Adaptaciones: Educación Física y más necesidades (pedido del usuario, 02-10-2026:
-- «mejora las adaptaciones según las necesidades que viste dentro de la lista y
-- amplíalas a más según tu criterio»).
--
-- POR QUÉ.
--   · Las 78 filas del banco eran de AULA. En Educación Física «respuesta oral en
--     lugar de escrita» o «aula y materiales alcanzables» no dicen nada: la
--     barrera está en la cancha (el silbato, la fila, el balón reglamentario, el
--     contacto). Las filas con `area = 'Educación Física'` sólo se ofrecen en los
--     PDC de esa área, y se marcan antes que las de aula.
--   · La lista real de la dirección traía, sobre todo, dificultad de aprendizaje
--     sin especificar (19 de 31), y esa necesidad tenía sólo 2 filas.
--   · La Ley 223 (Ley General para Personas con Discapacidad) distingue también la
--     discapacidad MENTAL O PSÍQUICA y la MÚLTIPLE; «psicológica y motora» quedaba
--     como sólo motora.
--
-- Las filas siguen la forma de la Guía de adaptaciones 2026 (barrera observable →
-- adaptación → criterio → indicador) y la regla de mínima alteración: ninguna de
-- éstas cambia el alcance (no hay 'priorizacion' ni 'contenido'). `notas` dice de
-- dónde salen: no son texto de la guía, son ampliación de PDCFast.
--
-- Idempotente: no inserta una fila que ya exista con la misma necesidad, subtipo,
-- área y etiqueta.

INSERT INTO public.cat_adaptaciones
  (tipo_nee, subtipo, ambito, categoria, area, etiqueta, adaptacion, criterio, barrera, indicador, orden, notas)
SELECT v.tipo_nee, NULLIF(v.subtipo,''), v.ambito, v.categoria, v.area, v.etiqueta, v.adaptacion, v.criterio, v.barrera, v.indicador, v.orden, v.notas
FROM (VALUES

-- ═══ Educación Física · para todo el curso ═══════════════════════════════════
('Otro','','general','materiales','Educación Física','Balones y materiales de distinto tamaño',
 'Se ofrecen balones de distinto tamaño, peso y bote, y blancos a varias distancias, para que cada estudiante elija el que le permite lograr el gesto.',
 '', '', '', 300, 'PDCFast 2026-10 · ampliación Ed. Física'),
('Otro','','general','organizacion','Educación Física','Estaciones con niveles de dificultad',
 'La práctica se organiza en estaciones con tres niveles (básico, intermedio, reto) y cada estudiante avanza cuando logra el anterior.',
 '', '', '', 301, 'PDCFast 2026-10 · ampliación Ed. Física'),
('Otro','','general','organizacion','Educación Física','Reglas para que todos participen',
 'En los juegos colectivos se agregan reglas de participación: todos tocan el balón antes de anotar, grupos pequeños y cambios frecuentes.',
 '', '', '', 302, 'PDCFast 2026-10 · ampliación Ed. Física'),
('Otro','','general','acceso','Educación Física','Señal visual además del silbato',
 'Cada señal del silbato va acompañada de un gesto o una tarjeta de color, y las consignas se dan de frente y con demostración.',
 '', '', '', 303, 'PDCFast 2026-10 · ampliación Ed. Física'),

-- ═══ Educación Física · discapacidad intelectual ═════════════════════════════
('Discapacidad','Intelectual','significativa','metodologia','Educación Física','Demostración y un paso a la vez',
 'Se demuestra el movimiento por partes con un compañero modelo y se practica un paso antes de sumar el siguiente; una sola consigna, acompañada del gesto.',
 'Ejecuta el movimiento por partes, siguiendo la demostración.',
 'La explicación de la técnica completa de una sola vez no le permite iniciar el ejercicio.',
 'Realiza el gesto básico de la clase después de verlo demostrado.', 200, 'PDCFast 2026-10 · ampliación Ed. Física'),
('Discapacidad','Intelectual','significativa','materiales','Educación Física','Balón más grande y blancos amplios',
 'Se usan balones más grandes o livianos, blancos amplios y conos de colores para marcar a dónde ir, y se acorta la distancia.',
 'Logra el gesto con el material adaptado.',
 'Con el balón reglamentario y blancos pequeños falla siempre y abandona la práctica.',
 'Acierta al menos la mitad de sus intentos con el material adaptado.', 201, 'PDCFast 2026-10 · ampliación Ed. Física'),
('Discapacidad','Intelectual','significativa','evaluacion','Educación Física','Meta propia en la práctica',
 'Se le fija una meta propia (por ejemplo, 5 de 10 en lugar de 10 de 10) y se registra su avance de clase a clase.',
 'Alcanza su meta personal y la mejora a lo largo del mes.',
 'La meta del grupo no refleja su avance: siempre queda por debajo aunque mejore.',
 'Supera su propia marca anterior al menos una vez en el mes.', 202, 'PDCFast 2026-10 · ampliación Ed. Física'),

-- ═══ Educación Física · discapacidad física o motora ═════════════════════════
('Discapacidad','Física o motora','significativa','organizacion','Educación Física','Reglas adaptadas para jugar con el grupo',
 'Se modifican las reglas para que participe con el grupo: zona protegida, el balón puede rodar o botar dos veces, rol de lanzador, arquero o árbitro que interviene en el juego.',
 'Participa en el juego colectivo con un rol que influye en el resultado.',
 'Las reglas del juego (correr, saltar, disputar) lo dejan mirando desde fuera.',
 'Interviene en el juego en cada partida, no sólo al inicio.', 210, 'PDCFast 2026-10 · ampliación Ed. Física'),
('Discapacidad','Física o motora','significativa','acceso','Educación Física','Espacio, distancias y alturas a su medida',
 'Se practica en superficie lisa y segura, con distancias y alturas reducidas, apoyo cuando lo necesita y tiempo extra en cada estación.',
 'Realiza la práctica con las condiciones adaptadas y sin riesgo.',
 'El terreno irregular y las distancias reglamentarias le impiden practicar con seguridad.',
 'Completa las estaciones de la clase con las distancias ajustadas.', 211, 'PDCFast 2026-10 · ampliación Ed. Física'),
('Discapacidad','Física o motora','significativa','evaluacion','Educación Física','Evaluar el gesto posible, no el reglamentario',
 'Se evalúa la ejecución del gesto con las partes del cuerpo que puede usar (por ejemplo, el pase sentado o con una mano) y su comprensión de la técnica.',
 'Ejecuta la versión adaptada del gesto y explica cómo se hace el reglamentario.',
 'Evaluarlo con la técnica reglamentaria mide su condición física y no su aprendizaje.',
 'Mejora la precisión de su gesto adaptado de una clase a otra.', 212, 'PDCFast 2026-10 · ampliación Ed. Física'),

-- ═══ Educación Física · TEA ══════════════════════════════════════════════════
('TEA','','significativa','organizacion','Educación Física','Misma rutina cada clase y aviso de cada cambio',
 'Cada clase sigue la misma estructura (calentamiento, práctica, juego, cierre), mostrada en una cartilla con dibujos; se avisa antes de cada cambio de actividad.',
 'Sigue la secuencia de la clase con apoyo de la cartilla.',
 'Los cambios de estación y de actividad sin aviso lo desorganizan y se retira.',
 'Pasa de una actividad a la siguiente sin retirarse de la clase.', 220, 'PDCFast 2026-10 · ampliación Ed. Física'),
('TEA','','significativa','acceso','Educación Física','Menos ruido y contacto, y un lugar de pausa',
 'Se reemplaza el silbato fuerte por una señal visual, se le ubica en juegos sin contacto y en grupos pequeños, y se acuerda un lugar de pausa a la vista.',
 'Participa en la práctica regulando su permanencia con la pausa acordada.',
 'El ruido del patio y el contacto físico lo saturan.',
 'Usa la pausa acordada y vuelve a la actividad por sí mismo.', 221, 'PDCFast 2026-10 · ampliación Ed. Física'),
('TEA','','significativa','metodologia','Educación Física','Reglas y rol explícitos en el juego',
 'Antes del juego se le dice, con palabras y con un dibujo, qué rol tiene y qué debe hacer; empieza en pareja con un compañero conocido.',
 'Cumple su rol en el juego colectivo.',
 'En el juego en equipo no sabe qué se espera de él y se queda quieto o sale del juego.',
 'Cumple su rol durante toda una partida.', 222, 'PDCFast 2026-10 · ampliación Ed. Física'),

-- ═══ Educación Física · TDAH ═════════════════════════════════════════════════
('TDAH','','significativa','organizacion','Educación Física','Esperas cortas y un rol en los tiempos muertos',
 'Se trabaja en grupos pequeños con varias estaciones para que espere poco, y en los tiempos de espera tiene un rol (repartir material, contar puntos).',
 'Participa en la práctica sin interrumpir a los demás.',
 'Las filas y esperas largas terminan en conflicto o distracción.',
 'Completa la práctica sin salir de su estación.', 230, 'PDCFast 2026-10 · ampliación Ed. Física'),
('TDAH','','significativa','metodologia','Educación Física','Consigna corta y meta inmediata',
 'La consigna es corta, con demostración, y cada ronda tiene una meta que puede ver y contar (por ejemplo, 5 pases seguidos).',
 'Cumple la meta de la ronda.',
 'Las explicaciones largas al inicio hacen que empiece sin saber qué hacer.',
 'Empieza la actividad correctamente después de una sola explicación.', 231, 'PDCFast 2026-10 · ampliación Ed. Física'),
('TDAH','','significativa','organizacion','Educación Física','Vuelta a la calma guiada',
 'El cierre incluye respiración y conteo guiados, y la tarea de ayudar a guardar el material antes de volver al aula.',
 'Pasa de la actividad intensa a la calma con la guía del maestro.',
 'Le cuesta pasar de la actividad intensa a la calma y llega agitado a la siguiente clase.',
 'Termina la vuelta a la calma junto al grupo.', 232, 'PDCFast 2026-10 · ampliación Ed. Física'),

-- ═══ Educación Física · dificultad de aprendizaje ════════════════════════════
('Dificultad de aprendizaje','General','significativa','metodologia','Educación Física','Aprender las reglas jugando',
 'Las reglas se enseñan jugando, una regla nueva por partida, y se repasan con dibujos en la cartilla.',
 'Aplica las reglas del juego durante la práctica.',
 'Las reglas explicadas de una vez o por escrito no se retienen.',
 'Juega una partida completa respetando las reglas trabajadas.', 240, 'PDCFast 2026-10 · ampliación Ed. Física'),
('Dificultad de aprendizaje','General','significativa','evaluacion','Educación Física','Mostrar en vez de escribir',
 'El Saber se evalúa de forma oral, señalando en el dibujo o demostrando; la parte escrita del cuadernillo se reduce a marcar o completar.',
 'Explica o demuestra lo aprendido sobre el tema.',
 'La parte escrita mide su lectura y escritura y no lo que sabe del tema.',
 'Explica con sus palabras o demuestra la técnica de la clase.', 241, 'PDCFast 2026-10 · ampliación Ed. Física'),

-- ═══ Educación Física · discapacidad visual y auditiva ═══════════════════════
('Discapacidad','Visual','significativa','acceso','Educación Física','Balón sonoro y referencias táctiles',
 'Se usa un balón con cascabel o envuelto en bolsa, líneas con cuerda o cinta en relieve y un compañero guía que lo orienta con la voz.',
 'Participa en la práctica orientándose con el sonido y el tacto.',
 'No puede seguir el balón ni ubicar las líneas de la cancha.',
 'Se desplaza a la zona indicada y recibe el balón con la guía sonora.', 250, 'PDCFast 2026-10 · ampliación Ed. Física'),
('Discapacidad','Auditiva','significativa','acceso','Educación Física','Señales visuales en lugar del silbato',
 'Se acuerdan señales visuales (brazo arriba, tarjeta de color, pañuelo) para empezar, parar y cambiar; las consignas se dan de frente y con demostración.',
 'Responde a las señales visuales del juego.',
 'No escucha el silbato ni las consignas dadas de espaldas o a distancia.',
 'Empieza y para a tiempo con la señal visual.', 251, 'PDCFast 2026-10 · ampliación Ed. Física'),

-- ═══ Educación Física · talento extraordinario ═══════════════════════════════
('Talento extraordinario','','significativa','enriquecimiento','Educación Física','Retos de mayor complejidad y rol de apoyo',
 'Se le proponen variantes más exigentes del gesto (más distancia, menos toques, mano no dominante) y el rol de capitán o ayudante en una estación.',
 'Ejecuta la variante de mayor exigencia y apoya a sus compañeros.',
 'La práctica igual para todos no le supone ningún desafío y pierde el interés.',
 'Logra la variante del reto y guía a un compañero en la estación.', 260, 'PDCFast 2026-10 · ampliación Ed. Física'),

-- ═══ Para todas las áreas · dificultad de aprendizaje (sin especificar) ══════
('Dificultad de aprendizaje','General','significativa','materiales','','Apoyo visual paso a paso',
 'Las instrucciones y procedimientos se dan también en un esquema con pasos numerados y dibujos, que queda a la vista mientras trabaja.',
 'Sigue el procedimiento con apoyo del esquema.',
 'Las instrucciones sólo orales se olvidan a mitad de la tarea.',
 'Termina la tarea siguiendo el esquema sin preguntar cada paso.', 27, 'PDCFast 2026-10 · ampliación'),
('Dificultad de aprendizaje','General','significativa','organizacion','','Compañero tutor',
 'Trabaja junto a un compañero que le explica con sus palabras y revisa con él cada paso, rotando el tutor cada semana.',
 'Realiza la tarea con el apoyo de un compañero.',
 'Pregunta poco al maestro y se queda sin entender sin que se note.',
 'Completa la tarea del día junto a su compañero tutor.', 28, 'PDCFast 2026-10 · ampliación'),
('Dificultad de aprendizaje','General','significativa','organizacion','','Tarea en partes con revisión',
 'La tarea se divide en partes cortas y se revisa cada una antes de pasar a la siguiente.',
 'Completa la tarea por partes.',
 'Ante una tarea larga se bloquea y no la empieza.',
 'Entrega todas las partes de la tarea.', 29, 'PDCFast 2026-10 · ampliación'),
('Dificultad de aprendizaje','General','significativa','evaluacion','','Más de una oportunidad y más de una forma',
 'Puede mostrar lo aprendido de forma oral, práctica o escrita, y tiene una segunda oportunidad después de una retroalimentación.',
 'Muestra lo aprendido en la forma que le resulta accesible.',
 'Una sola prueba escrita mide su dificultad y no lo que aprendió.',
 'Mejora su resultado en la segunda oportunidad.', 31, 'PDCFast 2026-10 · ampliación'),

-- ═══ Para todas las áreas · intelectual, TEA y TDAH ══════════════════════════
('Discapacidad','Intelectual','significativa','materiales','','Pictogramas y apoyos visuales',
 'Las consignas, rutinas y vocabulario clave del tema se acompañan con pictogramas o dibujos que quedan a la vista.',
 'Comprende y sigue la consigna con apoyo visual.',
 'Las consignas sólo verbales o escritas no le permiten saber qué hacer.',
 'Inicia la tarea mirando el apoyo visual, sin repetirle la consigna.', 45, 'PDCFast 2026-10 · ampliación'),
('TEA','','significativa','organizacion','','Pareja de trabajo estable',
 'Trabaja con la misma pareja durante el mes y se le avisa con anticipación cuando cambian los grupos.',
 'Participa en el trabajo en pareja o en grupo.',
 'Los cambios de grupo en cada clase le generan ansiedad y deja de participar.',
 'Trabaja con su pareja durante toda la actividad.', 56, 'PDCFast 2026-10 · ampliación'),
('TDAH','','significativa','materiales','','Lista de verificación de la tarea',
 'Tiene en su mesa una lista corta de lo que debe hacer y la marca a medida que avanza.',
 'Completa todos los pasos de la tarea.',
 'Olvida partes de la tarea y la entrega incompleta.',
 'Entrega la tarea con todos los puntos de la lista marcados.', 94, 'PDCFast 2026-10 · ampliación'),

-- ═══ Para todas las áreas · discapacidad mental o psíquica (Ley 223) ═════════
('Discapacidad','Mental o psíquica','significativa','organizacion','','Adulto y lugar de referencia',
 'Se acuerda con la familia y la dirección un adulto de referencia y un lugar al que puede ir cuando se siente desbordado, con una señal acordada.',
 'Permanece en la jornada usando los apoyos acordados.',
 'En los momentos de crisis o angustia no puede seguir en clase y no sabe a quién acudir.',
 'Usa la señal acordada y vuelve a la clase.', 46, 'PDCFast 2026-10 · ampliación (Ley 223)'),
('Discapacidad','Mental o psíquica','significativa','tiempo','','Plazos flexibles con fecha de revisión',
 'En los periodos difíciles se amplían los plazos y se reduce la carga, con una fecha acordada para revisar el acuerdo.',
 'Cumple con las evidencias del periodo en el plazo acordado.',
 'Los días de crisis o desánimo no puede sostener el ritmo de entregas.',
 'Entrega dentro del plazo acordado.', 47, 'PDCFast 2026-10 · ampliación (Ley 223)'),
('Discapacidad','Mental o psíquica','significativa','evaluacion','','Evaluación anticipada y sin exposición',
 'Se le anticipa qué y cuándo se evaluará, y puede presentar en privado o por escrito en lugar de exponer ante el grupo.',
 'Muestra lo aprendido en una situación que no le genere crisis.',
 'La presión de una evaluación imprevista o pública le impide mostrar lo que sabe.',
 'Presenta su evidencia en la fecha anticipada.', 48, 'PDCFast 2026-10 · ampliación (Ley 223)'),
('Discapacidad','Mental o psíquica','significativa','organizacion','','Coordinación con la familia y el especialista',
 'Se mantiene un canal con la familia y, si lo hay, con el profesional que lo acompaña, para ajustar los apoyos sin pedir diagnósticos.',
 'Participa en las actividades con los apoyos ajustados.',
 'Sin información compartida, los apoyos del aula no coinciden con lo que necesita en cada momento.',
 'Los apoyos se revisan con la familia al menos una vez en el trimestre.', 49, 'PDCFast 2026-10 · ampliación (Ley 223)'),

-- ═══ Para todas las áreas · discapacidad múltiple (Ley 223) ══════════════════
('Discapacidad','Múltiple','significativa','organizacion','','Plan de apoyos combinados',
 'Se arma con la familia, la dirección y el centro de educación especial (CEE) un plan que combina los apoyos de cada condición, y se revisa cada mes.',
 'Avanza en los aprendizajes con el plan de apoyos acordado.',
 'Los apoyos pensados para una sola condición no alcanzan cuando se combinan varias.',
 'El plan se revisa y ajusta cada mes.', 60, 'PDCFast 2026-10 · ampliación (Ley 223)'),
('Discapacidad','Múltiple','significativa','acceso','','Comunicación por el canal que le funciona',
 'Se usa el canal de comunicación que le resulta accesible (gesto, imagen, voz, tablero) en las consignas y en sus respuestas.',
 'Comprende la consigna y responde por su canal.',
 'Las consignas y respuestas sólo orales o escritas lo dejan fuera de la actividad.',
 'Responde por su canal en cada actividad.', 61, 'PDCFast 2026-10 · ampliación (Ley 223)'),
('Discapacidad','Múltiple','significativa','evaluacion','','Evaluación desde su punto de partida',
 'Se evalúa su avance respecto de sí mismo, con registro de logros por clase, y no comparado con el grupo.',
 'Muestra avances respecto de su punto de partida.',
 'Compararlo con el grupo oculta los avances que sí logra.',
 'Registra al menos un logro nuevo por mes.', 62, 'PDCFast 2026-10 · ampliación (Ley 223)')

) AS v(tipo_nee, subtipo, ambito, categoria, area, etiqueta, adaptacion, criterio, barrera, indicador, orden, notas)
WHERE NOT EXISTS (
  SELECT 1 FROM public.cat_adaptaciones a
   WHERE a.tipo_nee = v.tipo_nee
     AND COALESCE(a.subtipo,'') = v.subtipo
     AND COALESCE(a.area,'') = v.area
     AND a.etiqueta = v.etiqueta
);
