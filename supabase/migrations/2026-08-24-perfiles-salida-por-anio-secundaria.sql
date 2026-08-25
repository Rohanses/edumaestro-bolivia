-- Perfiles de salida POR ANO de Secundaria (Planes y Programas 2023, RM 1040/2022).
-- Extraidos con scripts/contenidos-oficiales/perfiles.py
--
-- POR QUE: cat_perfiles_salida solo tenia el perfil por AREA (grado nulo), que
-- es el del egresado del nivel. En el PDC de un curso concreto dice cosas
-- falsas: el de Matematica menciona trigonometria y matematica financiera, y
-- una maestra de 1o lo imprimia en el documento que entrega a su direccion
-- aunque en primero se vean numeros enteros, areas y proporciones.
--
-- El perfil por area NO se borra: queda de respaldo para los (area, ano) que el
-- PDF no define -- Fisica y Quimica no existen en 1o y 2o, Tecnica Tecnologica
-- General no pasa de 3o, Lengua Originaria no pasa de 3o -- y fetchPerfilSalida
-- cae a el. Por eso son 74 y no 84.
--
-- Idempotente: WHERE NOT EXISTS. Para REEMPLAZAR un texto ya cargado hay que
-- borrar antes esa fila; se eligio no pisar para que una reejecucion no revierta
-- una correccion hecha a mano en el panel.

INSERT INTO public.cat_perfiles_salida
  (nivel, area, grado, texto)
SELECT v.nivel, v.area, v.grado, v.texto
FROM (VALUES
  ('Secundaria', 'Artes Plásticas y Visuales', '1°', '• Aplica nociones fundamentales de la clasificación de las artes plásticas y visuales describiendo sus características y su importancia de las subáreas de desarrollo en la vida plena y comunitaria
• Identifica y reconoce los instrumentos, recursos y materiales necesarios e indispensables para el desarrollo del dibujo técnico, dibujo artístico, modelado y pintura artística
• Conceptualiza y dibuja elementos, líneas y ángulos desde el área del dibujo técnico para la producción, creatividad y emprendimiento en la vida comunitaria
• Describe y reconoce hitos de acontecimientos importantes de la historia del arte complementando entre las generalidades de artes originarias y el arte universal
• Relaciona el área de diseño gráfico como su aplicación en la vida cotidiana y comunitaria'),
  ('Secundaria', 'Artes Plásticas y Visuales', '2°', '• Reconoce las diferentes formas geométricas con definiciones precisas para el uso de terminología empleada en el dibujo técnico, a la vez identifica y clasifica los elementos notables de las figuras bidimensionales
• Identifica las variedades de estilos tipográficos como una rama del diseño gráfico para la inserción de textos en los tipos de producción escrita existentes en la vida comunitaria
• Aplica nociones fundamentales del dibujo artístico, para representar la realidad o la imaginación a través de técnicas variadas de dibujo y composiciones cromáticas, aplicadas en los diversos géneros de representación pictórica'),
  ('Secundaria', 'Artes Plásticas y Visuales', '3°', '• Clasifica y describe las diferentes figuras planas denominadas curvas policéntricas, curvas cónicas y curvas cíclicas
• Reconoce los principios y aspectos de calidad de imagen y las composiciones cromáticas computarizadas
• Identifica los materiales apropiados para las expresiones artísticas en técnicas de dibujo y puntura aplicando ideas, pensamientos y sentimientos para la producción que beneficie a la comunidad
• Realiza técnicas y composiciones con elementos que componen la naturaleza y las vivencias sociales para las formas de expresión artística con el uso de la pintura y sus medios o recursos necesarios
• Identifica las producciones artísticas originarias de los pueblos indígenas para la vida comunitaria, a través de los datos históricos en complementariedad a la historia'),
  ('Secundaria', 'Artes Plásticas y Visuales', '4°', '• Aplica la terminología apropiada para la descripción y representación de los cuerpos volumétricos y sólidos de revolución
• Dibuja y clasifica las formas de representación gráfica tridimensional en las diferentes formas de perspectiva
• Diseña y representa logotipos para las formas comunicativas con identidad propia en la comunidad
• Construye tipos de dibujo para representar la realidad humana en sus proporciones ideales de la cabeza
• Realiza las expresiones culturales a través de la aplicación de técnicas de pintura solubles al agua para las representaciones decorativas
• Investiga y reproduce las artes originarias para la producción comunitaria y emancipadora'),
  ('Secundaria', 'Artes Plásticas y Visuales', '5°', '• Representa objetos tridimensionales en procesos de proyección gráfica para comprender el entorno con sus características geométricas
• Compone y crea diseños de producciones publicitarias en recursos tecnológicos y de impresión para la implementar formas comunicativas de la comunidad
• Reconoce las proporciones ideales de la figura humana en el contexto para las representaciones gráficas en complementariedad a las manifestaciones culturales que se demuestran cotidianamente
• Aplica las diversas técnicas de pintura artística en la característica de pigmentos pastosos para la representación de composiciones artísticas representando el contexto, la vida en prevención de la violencia, sensibilización social y las culturas vivas
• Identifica a las y los artistas más destacados del país en las diferentes áreas de las artes plásticas valorando su incidencia social y cultural
• Produce de manera creativa e innovadora esculturas en materiales de reciclaje para contribuir en la sociedad con iniciativas motivadoras al emprendimiento'),
  ('Secundaria', 'Artes Plásticas y Visuales', '6°', '• Analiza el entorno y delimita propuestas creativas de proyecto arquitectónico para la vida y la comunidad, considerando las estructura y normas establecidas de diseño y tecnología arquitectónica
• Realiza composiciones de diseño computarizado en base a texto, imagen y color para las producciones comunicativas y publicitarias en diversos temas
• Compone historietas para la reflexión social reivindicando los valores, principios y la despatriarcalización desde el contexto
• Diseña y compone murales sociales para la comunidad transmitiendo ideas de pensamiento crítico y reflexivo para la práctica de cultura de paz
• Describe las características más sobresalientes de las corrientes pictóricas en la historia universal para complementar en descripciones de expresión artística encontrados en el país
• Expresa ideas creativas en base a las variedades de expresiones artísticas contemporáneas del país y el mundo fortaleciendo la identidad cultural
• Identifica el perfil profesional como estudiante egresado de secundaria para optar una carrera según su identidad personal'),
  ('Secundaria', 'Biología-Geografía', '1°', '• Identifica los elementos de transformación sustentable, autonomía, autogestión, democracia, participación como forma de expresión del biocentrismo en el estudio de las ciencias naturales y los sistemas de clasificación de los seres vivos en convivencia armónica con la Madre Tierra
• Define la relación de cuidado socioambiental con los fenómenos físicos químicos del mundo natural y tecnológico, exponiendo sus ideas con fluidez oral, orientado a la erradicación de la violencia
• Describe las relaciones de interdependencia en la Madre Tierra y su cuidado considerando el estudio del universo y la corteza terrestre en las relaciones de los seres vivos y el cosmos en convivencia armónica con la Madre Tierra
• Explora hechos y fenómenos desde sus experiencias prácticas productivas de su cotidianidad, analizando los problemas identificados, con curiosidad y honestidad en avticudorP la recolección de datos y su validación en el estudio de las ciencias naturales, preservando los recursos de la Madre Tierra'),
  ('Secundaria', 'Biología-Geografía', '2°', '• Describe características biológicas de los seres vivos relacionadas con la función de reproducción y relación cuidando la Salud Integral y Comunitaria
• Comprende el cuidado socioambiental en el estudio de los fenómenos presentes en la naturaleza y el Cosmos que son percibidos por los sentidos de manera experimental cuidando la salud integral comunitaria
• Identifica con propiedad las características de la interacción de los seres vivos con los fenómenos fisicoquímicos que muestra la naturaleza con respeto de interdependencia y sustentado en las leyes que rigen estos procesos en convivencia armónica con la Madre Tierra
• Indaga sobre sucesos científicos a partir de la experiencia y experimentación asociados al estudio de los sistemas sensoriales y su relación con el medio, preservando y la salud comunitaria integral'),
  ('Secundaria', 'Biología-Geografía', '3°', '• Analiza la variedad de materiales en el estudio de las estructuras anatómicas del cuerpo humano y su funcionamiento considerando su organización en armonía y equilibrio con la Madre Tierra orientados al cuidado y prevención de enfermedades en beneficio de la salud comunitaria
• Utiliza diferentes métodos de análisis mediante la observación, recolección de datos y organización de la información con flexibilidad y persistencia en el estudio de las patologías y cuidado de las estructuras anatómicas en beneficio de la salud integral
• Comprende y describe los efectos del cambio climático recabando datos de los problemas de contaminación ambiental actual y sus repercusiones en su comunidad o medio considerando su postura en la contribución de soluciones a favor de la preservación y cuidado de la Madre Tierra
• Genera propuestas y acciones de solución frente a la alteración de los ciclos biogeoquímicos y su influencia en las relaciones de interdependencia promoviendo la sustentabilidad y respeto ambiental como forma de cuidado de la salud ambiental. PRIMER TRIMESTRE SEGUNDO TRIMESTRE TERCER TRIMESTRE ARMONÍA EN LA ORGANIZACIÓN DE LOS SISTEMAS FUNCIÓN DE NUTRICIÓN: TRANSFORMACIÓN DE LOS LOS FENÓMENOS CÍCLICOS DE LA MADRE TIERRA Y EL USO ORGÁNICOS DE LOS ANIMALES ALIMENTOS PARA LA SALUD COMUNITARIA SUSTENTABLE DE LOS RECURSOS NATURALES
• La geografía física y la biogeografía
• Estructura de la Madre Tierra: litósfera, atmósfera e ͳ Tejido conectivo ͳ Tubo digestivo hidrósfera ͳ Tejido muscular ͳ Glándulas anexas ͳ Tejido nervioso'),
  ('Secundaria', 'Biología-Geografía', '4°', '• Compara la anatomía y fisiología de la locomoción de los seres vivos, reconociendo su funcionamiento armónico y equilibrado en la interacción con el medio natural y considerando la prevención y cuidado de la salud comunitaria en convivencia armónica con la Madre Tierra
• Explica las características de la Biodiversidad en Bolivia, reconociendo las afecciones endémicas que alteran el normal desarrollo de los organismos y su interdependencia en convivencia armónica con la Madre Tierra, orientados al cuidado socioambiental
• Determina diversos métodos de estudio de microorganismos, reconociendo los mecanismos patogénicos que los caracterizan y como se relacionan con sus estructuras y ciclo vital, considerando los mecanismos de defensa inmunitario fortalecidos con estrategias de prevención en el cuidado de la salud comunitaria
• Identifica la unidad funcional y coordinada del sistema glandular, contextualizando las enfermedades derivadas de las alteraciones hormonales que provocan desequilibrio en el normal funcionamiento de los seres vivos aplicando medidas de prevención y tratamiento, orientados al cuidado de la salud socioambiental'),
  ('Secundaria', 'Biología-Geografía', '5°', '• Prioriza sus acciones en torno a la toma de decisiones responsables relacionadas con la educación sexual integral, contribuyendo al bienestar propio y de la comunidad
• Maneja tecnologías propias que se emplean en la comprensión de las Ciencias Naturales contribuyendo a la transformación sustentable de los recursos naturales con sustentabilidad
• Expresa con claridad su postura sobre características de la salud sexual reproductiva integral comunitaria practicando la responsabilidad y la despatriarcalización en igualdad de oportunidades
• Explica con propiedad sobre la estructura y fisiología de la célula como unidad biológica de vida y de los procesos vitales de las plantas, considerando su importancia para la preservación y continuidad de la vida'),
  ('Secundaria', 'Biología-Geografía', '6°', '• Propone acciones preventivas relacionadas con la variabilidad y expresión génica, su importancia para la prevención de enfermedades ligadas a la herencia, considerando su impacto en la salud comunitaria integral
• Diseña propuestas de socialización de las leyes en el marco del cuidado del medio ambiente, promoviendo el cuidado socioambiental en convivencia armónica con la Madre Tierra
• Evalúa las conductas sociales y saludables en el cumplimiento de la normativa relacionado con el cuidado socioambiental y su aplicación en el contexto en estrecha relación del respeto a la interdependencia de cada organismo o ser que habita el planeta tierra orientado al equilibrio armónico de la Madre Tierra
• Contrasta en textos escritos las características científicas y tecnológicas relacionadas con la ingeniería genética y biotecnología considerando el impacto en la salud y medio ambiente'),
  ('Secundaria', 'Ciencias Sociales', '1°', '• Inserta el estudio de la evolución del ser humano y de las culturas clásicas que se desarrollaron en el Extremo Oriente, Medio Oriente, Europa y América, en los parámetros teóricos de las ciencias sociales en general y geografía e historia en particular, con un enfoque integrador reflexionando sobre las condiciones materiales y culturales que permitieron su desarrollo'),
  ('Secundaria', 'Ciencias Sociales', '2°', '• Comprende la génesis y desarrollo del fenómeno colonizador a partir del estudio de las culturas originarias del territorio que hoy ocupa Bolivia y la violenta destrucción de sus instituciones y sociedad por la invasión colonizadora española que impuso mecanismos de explotación, opresión y aculturación a la población originaria; tal estudio permite al estudiante formarse una perspectiva descolonizadora'),
  ('Secundaria', 'Ciencias Sociales', '3°', '• Asimila el desarrollo del proceso independentista de América enmarcado en el contexto de las grandes rebeliones indígenas de fines del siglo XVIII y de las problemáticas del contexto internacional desde el renacimiento, la ilustración, la primera revolución industrial, la Independencia norteamericana y la Revolución francesa, articulando las relaciones entre los diversos procesos históricos, para obtener una visión global de la época, desde un enfoque crítico
• Interpreta el rol de la mujer en los procesos históricos y a partir de ellos se concientiza sobre el carácter patriarcal de la sociedad y asume determinación para coadyuvar en la transformación social, respetando y aplicando las leyes referidas a la mujer en su entorno familiar, escolar y social'),
  ('Secundaria', 'Ciencias Sociales', '4°', '• Aplica un abordaje integral y secuencial en el estudio de la historia de Bolivia del Siglo XIX, para comprender la lógica de cada proceso histórico y, derivando de ello, distintas temáticas emergentes, como la del medio ambiente, así como la de los derechos de la mujer, adquiriendo conciencia sobre estas problemáticas'),
  ('Secundaria', 'Ciencias Sociales', '5°', '• Adquiere las nociones básicas para el planteamiento de una historia crítica y, a partir de ellas emprende su estudio de la historia contemporánea de los grandes procesos históricos del contexto internacional y americano, para enmarcar el estudio de la historia de Bolivia en el siglo XX, adquiriendo valoraciones de los deberes y derechos de la ciudadanía boliviana'),
  ('Secundaria', 'Ciencias Sociales', '6°', '• Aprehende conceptos integradores de las ciencias sociales para comprender el mundo contemporáneo a partir de la segunda guerra mundial, que enmarcan la historia de Bolivia desde la Revolución Nacional hasta nuestros días, concientizándose de temáticas emergentes como la integración latinoamericana, las identidades bolivianas, la despatriarcalización, la protección del medio ambiente y otros
• Interpreta las tendencias geopolíticas que se expresan en los diferentes proyectos de integración económica en Latinoamérica y determina su opción de integración a partir de su noción de identidad nacional'),
  ('Secundaria', 'Comunicación y Lenguajes', '1°', '• Practica la lectura de comprensión oral y silenciosa empleando correctamente los signos de puntuación
• Localiza las ideas principales y secundarias de textos de la literatura nacional
• Promueve la cultura de la paz en sus producciones textuales haciendo uso correcto de las letras
• Utiliza de manera responsable las redes sociales promoviendo la despatriarcalización'),
  ('Secundaria', 'Comunicación y Lenguajes', '2°', '• Reconoce la secuencia de acciones y hechos, así como el lugar, tiempo y personajes dentro de un texto narrativo
• Realiza esquemas de diferentes tipos de texto, físicos o digitales de la literatura de diferentes culturas
• Interpreta diversos contextos lingüísticos en textos orales, escritos y de correspondencia'),
  ('Secundaria', 'Comunicación y Lenguajes', '3°', '• Compara sus conocimientos previos con la información explícita del texto procurando soluciones a temáticas de discriminación y violencia
• Elabora mapas mentales y cuadros sinópticos de textos argumentativos, informativos y de opinión
• Demuestra actitud despatriarcalizadora en sus construcciones gramaticales orales y escritas'),
  ('Secundaria', 'Comunicación y Lenguajes', '4°', '• Interpreta, desde su propia realidad, la intención o propósito del autor en diversas obras. avticudorP
• Grafica fichas audiovisuales de textos literarios orales y escritos
• Manifiesta su postura contra la desigualdad social en ensayos y textos de interacción social'),
  ('Secundaria', 'Comunicación y Lenguajes', '5°', '• Analiza realidades literarias de la diversidad cultural y lingüística a partir de la comparación de diferentes textos que tratan el mismo tema
• Estructura paráfrasis textuales y contextuales en un perfil de investigación, aplicando reglas ortográficas
• Valora las artes escénicas y narrativa literaria desde la plurinacionalidad y el rol de la mujer en la sociedad'),
  ('Secundaria', 'Comunicación y Lenguajes', '6°', '• Evalúa los elementos estilísticos y estructura literaria de diferentes tipos de texto considerando la diversidad geográfica, cultural y social de nuestro territorio
• Diseña redes conceptuales con herramientas digitales en exposiciones académicas
• Redacta un texto científico conforme a las normas APA y reglas de redacción con postura crítica frente a problemáticas sociales
• Hace uso responsable y productivo de las redes sociales'),
  ('Secundaria', 'Cosmovisiones, Filosofía y Psicología', '1°', '• Aplica la sicología en su vida cotidiana a partir del estudio de las diferentes corrientes y escuelas sicológicas
• Analiza críticamente los diferentes factores de la cultura que influyen en la construcción de la personalidad
• Muestra habilidades de afrontamiento y solución de conflictos, impartiendo una comunicación asertiva con sus pares'),
  ('Secundaria', 'Cosmovisiones, Filosofía y Psicología', '2°', '• Identifica elementos de su comportamiento, comprendiendo las funciones y cuidados del sistema nervioso central
• Asume de manera responsable los procesos de enamoramiento, practicando principios éticos
• Respeta las diversidades sexuales a partir de una postura crítica
• Compara los diferentes enfoques y teorías de la sicología del desarrollo humano como base y principio para el autoconocimiento'),
  ('Secundaria', 'Cosmovisiones, Filosofía y Psicología', '3°', '• Analiza críticamente la relación entre las cosmovisiones de las NyPIOCs y conocimiento filosófico universal
• Identifica elementos culturales como los mitos, leyendas, simbologías y ritualidades para comprender la cosmovisión de los pueblos y naciones originarias
• Comprende la importancia de la filosofía en la interpretación del mundo y sus realidades'),
  ('Secundaria', 'Cosmovisiones, Filosofía y Psicología', '4°', '• Asume una postura crítica respecto a los periodos en la historia de la filosofía
• Establece criterios comparativos entre el porte de autores de la filosofía contemporánea con la realidad actual
• Distingue los periodos históricos de la filosofía y las problemáticas filosóficas en cada una de ellas
• Identifica los sentidos emancipatorios del pensamiento latinoamericano y bolivianos de sus exponentes'),
  ('Secundaria', 'Cosmovisiones, Filosofía y Psicología', '5°', '• Aplica críticamente elementos de la lógica en la resolución de problemáticas complejas, así como la conciliación de pensamientos en su contexto
• Desarrolla capacidades deductivas y argumentativas mediante la construcción de silogismos
• Comprende la filosofía como sabiduría de la vida social comunitaria, asumiendo la lógica como elementos para el desenvolvimiento del ser humano
• Asocia la lógica trivalente como forma de razonamiento desde la cosmovisión de las NyPIOCs'),
  ('Secundaria', 'Cosmovisiones, Filosofía y Psicología', '6°', '• Expone críticamente las problemáticas antropológicas, relacionándolas a los problemas sociales del contexto
• Investiga desde el pensamiento filosófico sobre la problemática social y posibles soluciones para el “Vivir Bien”
• Asume una actitud propositiva elaborando proyectos de impacto social en la transformación de la realidad
• Aplica posturas filosóficas en la comprensión de la realidad
• Propone respuestas para cambiar situaciones problemáticas'),
  ('Secundaria', 'Educación Física y Deportes', '1°', '• Identifica elementos esenciales permitiéndole adoptar un estilo de vida activo para mantener y mejorar la salud
• Reproduce actividades físico coordinativas y condicionales, mostrando naturalidad y libertad en sus expresiones motrices, conductuales y sociales
• Propone series de actividades físicas para la manipulación de material didáctico deportivo, manteniendo la creatividad y originalidad en la interacción entre compañeros
• Conoce y ejecuta acciones teórico práctico de juegos de conjunto desarrollando fundamentos básicos deportivos'),
  ('Secundaria', 'Educación Física y Deportes', '2°', '• Valora su condición física y dominio corporal para fortalecer su eficiencia motora en su relación armónica, saludable
• Expresa sus manifestaciones motrices mediante acciones y prácticas de ejercicios físicos fortaleciendo sus hábitos del lenguaje corporal
• Crea secuencia de diferentes propuestas de habilidad y destreza técnica en el manejo y control del material didáctico deportivo
• Aplica acciones teórico prácticas de juegos y actividades deportivas promoviendo la participación individual y colectiva'),
  ('Secundaria', 'Educación Física y Deportes', '3°', '• Alcanza eficacia motora progresiva en situaciones de la vida cotidiana, facilitándole buen desempeño en la práctica de actividades físicas
• Experimenta sus manifestaciones de expresiones motrices, incorporando habilidades y destrezas, desenvolviéndose adecuadamente en diferentes ámbitos
• Emplea su creatividad mostrando su habilidad y destreza técnica en el control de acciones físico deportivas
• Demuestra su conocimiento teórico práctico en acciones de actividades físico – recreativo – deportivas obteniendo resultados óptimos'),
  ('Secundaria', 'Educación Física y Deportes', '4°', '• Establece sus posibilidades de movimientos corporales y los utiliza para expresar estados de ánimo, emociones e ideas, desarrollando hábitos de una vida saludable
• Identifica y realiza expresiones motrices, mediante ejercicios físicos de prevención y cuidado del bienestar físico mental y social
• Contrasta y crea acciones técnico deportivos efectivizando sus habilidades y destrezas
• Categoriza la ejecución práctica desarrollando acciones tácticas individuales y de conjunto, en actividades físico deportivas'),
  ('Secundaria', 'Educación Física y Deportes', '5°', '• Interactúa adecuadamente con sus compañeros favoreciendo el trabajo en equipo y el disfrute de las actividades físicas
• Establece actividades prácticas, mediante ejercicios físicos, potenciando sus habilidades y destrezas, físico coordinativas y condicionales
• Selecciona series de acciones y ejercicios físicos fortaleciendo habilidades y destrezas técnico deportivos
• Aplica conocimientos teórico práctico de los elementos técnicos tácticos, en situaciones de juegos y actividades deportivas individual y de conjunto'),
  ('Secundaria', 'Educación Física y Deportes', '6°', '• Reconoce los beneficios de la actividad física mejorando en forma genérica su condición física orientado a la salud integral
• Manifiesta su conducta motriz en la selección de ejercicios técnico deportivos, fortaleciendo el control y manipulación del material didáctico
• Elabora acciones físico técnico deportivo orientadas a mejorar la motivación e interacción entre compañeros
• Planifica y organiza actividades deportivas y recreativas individuales, colectivas, aplicando fundamentos reglamentarios técnicos y tácticos en situaciones de juego'),
  ('Secundaria', 'Educación Musical', '1°', '• Combina la expresión: vocal, instrumental y corporal a partir del conocimiento y aplicación de la teoría de la música elemental, aplicando, técnicas de relajamiento, respiración y emisión vocal
• Identifica patrones rítmicos musicales, en base a los ejercicios propuestos e interpreta melodías al unísono de su contexto
• Interpreta un repertorio musical diverso adecuado a los instrumentos idiofónicos, según las características del contexto y potenciales de los estudiantes
• Demuestra una postura crítica del saber ser; relativo al saber hacer con identidad cultural y dialógica con la madre tierra, a través del conocimiento de la riqueza musical de los instrumentos de las diferentes regiones del país'),
  ('Secundaria', 'Educación Musical', '2°', '• Combina y aplica habilidades de expresión psicomotora y fonética, con técnicas básicas de expresión vocal, a través de la entonación de canciones con técnicas de relajamiento, respiración y emisión vocal
• Comprende la teoría musical: compás simple, líneas divisorias, en armonía y signos de prolongación, a través del solfeo en las notas de la escala diatónica mayor
• Emplea formas de vivencias y convivencias biocéntrica comunitaria y artística, revalorizando el respeto de nuestra historia con identidad, civismo y patriotismo
• Adapta las características de la música en la época colonial, republicana y su desarrollo con la música originaria de acuerdo a su contexto'),
  ('Secundaria', 'Educación Musical', '3°', '• Expresa habilidades corporales e interpreta instrumentos del acervo nacional pertenecientes a su contexto
• Interpreta música con mensajes y acordes a la realidad nacional, de acuerdo a su región
• Practica técnicas de aprestamiento vocal para entonar himnos, marchas y canciones patrióticas, a través del fortalecimiento del saber ser y el saber hacer con identidad cultural
• Interpreta ejercicios rítmicos en compases compuestos, emplea el solfeo entonado y rezado. avticudorP'),
  ('Secundaria', 'Educación Musical', '4°', '• Conoce los signos de prolongación del sonido, aplicado al compás compuesto
• Demuestra expresión psicomotora y cognitiva, a través de la conceptualización de la estructura de la escala mayor y su relativa menor, diferenciando géneros y formas musicales del Abya Yala
• Combina técnica de expresión vocal e instrumental en las prácticas musicales identificando auditivamente y visualmente la escala mayor
• Desarrolla vivencias y convivencias biométrica comunitaria artística, comprendiendo los daños y consecuencias de la contaminación acústica
• Valora el conocimiento de la escala diatónica y cromática, a través de la entonación del repertorio de himnos, fortaleciendo la lectura rítmica de instrumentos. PRIMER TRIMESTRE SEGUNDO TRIMESTRE TERCER TRIMESTRE REVALORIZACIÓN DE LAS EXPRESIONES MUSICALES DEL SOLFEO, RÍTMICA Y AUDICIÓN PARA LA LECTURA MUSICAL LA CONTAMINACIÓN SONORA Y SU INCIDENCIA EN EL
• Los signos de prolongación del sonido: ligadura, puntillo MEDIO AMBIENTE Y COMUNIDAD
• Contaminación acústica y cuidados del aparato auditivo y corchea (síncopa)'),
  ('Secundaria', 'Educación Musical', '5°', '• Combina la expresión: vocal, instrumental y corporal a partir del conocimiento de la teoría de la música elemental, entonando canciones con técnicas básica elementales de la educación de la voz y aplicando técnicas de relajamiento, respiración y emisión vocal
• Compila e interpreta el repertorio musical con instrumentos de cuerda, viento y percusión, a través de la implementación y uso de las herramientas tecnológicas en la ejecución vocal e instrumental
• Demuestra actitudes de convivencia armoniosa comunitaria y artística, a través de la clasificación de las voces e instrumentos universales
• Interpreta y demuestra un repertorio variado musical con instrumentos musicales armónicos, melódicos y rítmicos según el contexto'),
  ('Secundaria', 'Educación Musical', '6°', '• Demuestra habilidades interpretativas, con autonomía vocal en la practica coral acapella y/o con acompañamiento instrumental
• Transforma el aprendizaje artístico musical empleando experiencias de gamificación aplicadas a la composición musical con temáticas que fomenten al cuidado de la madre tierra
• Emplea técnicas de expresión vocal e instrumental, orientando a las inclinaciones vocacionales relativas al área según su nivel de profundidad y asumiendo una postura crítica de pertenencia a la realidad social y cultural a la que pertenece
• Compila e interpreta el repertorio musical con instrumentos de cuerda, viento y percusión, a través de la implementación y uso de las herramientas tecnológicas en la ejecución vocal e instrumental'),
  ('Secundaria', 'Física', '3°', '• Comprende la diferencia entre Física, Química y Matemática, además de las características de cada una en un trabajo científico
• Adquiere destrezas para realizar prácticas de laboratorio productivo de acuerdo a su entorno
• Realiza operaciones básicas en cuanto a medidas, cantidades escalares y vectoriales además de conceptos básicos de las características fundamentales de las Ondas, Óptica Geométrica y nociones de Calor y Temperatura
• Comprende la importancia de la aplicación de conocimientos científicos para mejorar su comunidad con respeto a la Madre Tierra'),
  ('Secundaria', 'Física', '4°', '• Comprende los principios básicos de la Mecánica Newtoniana, es decir Cinemática de la partícula en 1 y 2 dimensiones
• Aplica estrategias personales, coherentes con los procedimientos de la ciencia, en las prácticas de Laboratorio
• Resuelve problemas básicos de cinemática de forma cuantitativa y cualitativa
• Participa en la planificación y realización en equipo de actividades científicas, valorando las aportaciones propias y ajenas'),
  ('Secundaria', 'Física', '5°', '• Comprende y entiende las Leyes de Newton, trabajo energía y potencia, Impulso, cantidad de Movimiento y principios de la mecánica de fluidos
• Realiza prácticas de laboratorio donde verifica los modelos Físicos empleados en su descripción
• Resuelve problemas comprendiendo “la Física del problema” aplicando el Razonamiento lógico y sentido común basado en las Leyes del movimiento
• Reconoce y valora las aportaciones de la ciencia para la mejora de las condiciones de existencia de los seres humanos, aprecia la importancia de la formación en este ámbito y la utiliza en las actividades cotidianas'),
  ('Secundaria', 'Física', '6°', '• Comprende y entiende fenómenos eléctricos y magnéticos; puede describirlos y cuantificarlos de forma básica mediante la comprensión de la Física del fenómeno a través del método científico
• Utiliza herramientas matemáticas como álgebra básica en la resolución de problemas
• Asimila los principios fundamentales del método científico gracias a su participación en las prácticas de laboratorio
• Reconoce y valora las aportaciones de la ciencia para la mejora de las condiciones de existencia de los seres humanos, apreciar la importancia de la formación en este ámbito y la utiliza en las actividades cotidianas'),
  ('Secundaria', 'Lengua Extranjera', '1°', '• Interactúa en su comunidad a través de diálogos breves
• Enseña su entorno a través de la descripción oral y escrita
• Prioriza los saberes y conocimientos de su comunidad
• Demuestra comprensión auditiva y oral básica en lengua extranjera dentro y fuera del aula
• Obtiene información de textos orales y escritos de su entorno social'),
  ('Secundaria', 'Lengua Extranjera', '2°', '• Usa el idioma inglés para comunicarse en forma oral y escrita en situaciones cotidianas de su entorno
• Reconoce las reglas gramaticales y vocabulario en la traducción y producción de frases u oraciones cortas
• Compara mensajes orales en lengua extranjera en situaciones habituales del ámbito escolar, reconociendo y aplicando la pronunciación correcta
• Reflexiona y evalúa la forma, el contenido y el contexto del texto oral y escrito
• Construye frases, oraciones y expresiones en relación a su contexto'),
  ('Secundaria', 'Lengua Extranjera', '3°', '• Compara historias pasadas en base al pasado simple y el pasado continúo desarrollando la escritura y oralidad
• Construye y relata actividades familiares en tiempo pasado, socializándolo en el aula
• Explica las acciones del ayer, fin de semana, vacaciones y otras
• Comprende y elabora descripciones cortas y sencillas de objetos y lugares conocidos
• Identifica palabras relacionadas entre sí sobre las habilidades y posibilidades que practica'),
  ('Secundaria', 'Lengua Extranjera', '4°', '• Expresa de manera oral y escrita sus opiniones sobre actividades futuras en su comunidad, ciudad y escuela
• Planea un itinerario de viaje a un lugar turístico de Bolivia
• Demuestra oralmente y por escrito diferentes grados de habilidad, posibilidad, permiso, necesidad, obligación, prohibición, utilizando oraciones positivas, negativas e interrogativas
• Valora la medicina tradicional de su región, para curar o prevenir enfermedades
• Selecciona vocabulario, términos específicos, oraciones, párrafos, textos, documentos al BTH'),
  ('Secundaria', 'Lengua Extranjera', '5°', '• Expresa sus experiencias pasadas, las cuales tiene repercusión en el presente
• Identifica, analiza, comprende, produce y expresa oraciones en presente y pasado perfecto en todas sus formas
• Destaca las habilidades lingüísticas en lengua extranjera para comunicarse con el mundo a través de la tecnología que permita su formación integral
• Comprende descripciones sobre personas, lugares y acciones conocidas
• Valora el pensamiento crítico reflexivo y la producción oral y escrita a través del uso de términos del lenguaje especializado en las carreras del BTH'),
  ('Secundaria', 'Lengua Extranjera', '6°', '• Resume lo que otras personas dicen a través de la lectura y escritura de ensayos en el idioma extranjero en base a temas medioambientales
• Organiza sus experiencias personales expresando sus emociones sobre situaciones de su realidad y posibilidad
• Argumenta su opinión sobre diferentes situaciones de manera formal sobre un tema determinado
• Valora la apropiación de conocimientos del inglés y la investigación para traducir diversos textos'),
  ('Secundaria', 'Lengua Originaria', '1°', '• Conoce el tiempo en función a horas, días meses del año generando dialogo a partir de preguntas y respuestas
• Entabla conversaciones básicas en la presentación personal, en el marco de la comunicación dialógica
• Elabora textos cortos con base en la literatura indígena originaria fortaleciendo su identidad cultural'),
  ('Secundaria', 'Lengua Originaria', '2°', '• Se comunica de manera dialógica en situaciones reales de uso de la lengua originaria desarrollando los saberes y conocimientos del contexto en la intercomunicación con actores educativos
• Desarrolla la comprensión oral y producción escrita desde la interacción dialógica comunitaria en lengua originaria promoviendo la lealtad lingüística a través de textos escritos
• Narra las experiencias pasadas de la familia y la comunidad, produciendo textos escritos, mediante la recopilación de sucesos para fortalecer la conciencia lingüística'),
  ('Secundaria', 'Lengua Originaria', '3°', '• Conoce las costumbres, tradiciones y festividades del contexto, investigando, dialogando e interpretando textos orales y escritos
• Comprende la relación del hombre con la naturaleza y el cosmos, sistematizando procesos del ciclo agrícola de la siembra de variedad de productos de la región. y
• Produce textos a partir de la historia oral de las comunidades; dialogando y sistematizando los saberes y conocimientos de la región. PRIMER TRIMESTRE SEGUNDO TRIMESTRE TERCER TRIMESTRE
• Gastronomía típica de las Naciones y Pueblos Indígena originaria según contexto) culturales) Originario y Afroboliviano
• Soberanía alimentaria en las diversas vivencias
• Educación generacional (Testimonio en tiempo pasado)
• Herencia Lingüística intergeneracional según contexto
• Producción de textos narrativos con el uso de la y Afroboliviano cultural
• Herramientas de trabajo productivo
• Tierra y territorio para la producción cultural y tecnológica (construcción de objetos con el uso de materia prima)'),
  ('Secundaria', 'Matemática', '1°', '• Resuelve problemas del contexto con números enteros y racionales, demostrando responsabilidad y compromiso social
• Comprende la importancia de la investigación, para fortalecer saberes y conocimientos de la aplicación del cálculo de áreas, perímetros, razones y proporciones en procesos productivos y el desarrollo de valores sociocomunitarios'),
  ('Secundaria', 'Matemática', '2°', '• Soluciona problemas del contexto y la tecnología, aplicando operaciones con expresiones algebraicas, ecuaciones de primer grado y el cálculo de distancias demostrando armonía y equilibrio
• Valora la importancia de la investigación como una capacidad sustancial en su formación integral y lo aplica en la consolidación de saberes y conocimientos de números racionales, irracionales y reales'),
  ('Secundaria', 'Matemática', '3°', '• Resuelve problemas del contexto y la tecnología, aplicando ecuaciones algebraicas, productos, cocientes notables y factorización promoviendo la práctica de valores sociocomunitarios de convivencia armónica en la comunidad educativa
• Investiga la aplicación de la potenciación y radicación algebraica en el desarrollo de la ciencia y la tecnología con conciencia crítica y reflexiva en beneficio de la comunidad
• Analiza los procesos productivos en situaciones concretas del contexto con responsabilidad social y fortalece su pensamiento lógico matemático a través del laboratorio matemático como una capacidad importante en la transformación de su realidad'),
  ('Secundaria', 'Matemática', '4°', '• Utiliza métodos apropiados para la resolución de sistemas de ecuaciones, ecuaciones de segundo grado, desigualdades, función exponencial y logarítmica aplicados al contexto y la tecnología demostrando responsabilidad y compromiso social en la toma de decisiones
• Emplea técnicas de investigación de matemática financiera, sucesiones, progresiones aritméticas y geométricas en procesos productivos para la transformación de su realidad'),
  ('Secundaria', 'Matemática', '5°', '• Resuelve problemas del contexto y la tecnología aplicando conceptos básicos de trigonometría y geometría analítica generando el bienestar común y la justicia social en la comunidad
• Aplica métodos de investigación en estadística y análisis combinatorio en beneficio de la comunidad educativa y la promoción de la ciencia y la tecnología
• Valora la importancia y aplicación de la trigonometría e identidades trigonométricas en la ciencia y la tecnología, fortificando su pensamiento lógico a través del laboratorio matemático para la transformación de su realidad'),
  ('Secundaria', 'Matemática', '6°', '• Aplica métodos correctos de resolución de problemas del contexto, con geometría analítica, calculo, teoría de conjuntos, propiedades y fundamentos básicos de la matemática, desarrollando valores de reciprocidad y complementariedad
• Investiga saberes y conocimientos de la línea recta, la circunferencia la parábola y la hipérbola aplicados a la ciencia y la tecnología fortaleciendo su formación integral
• Propone transformaciones sociales a través de la aplicación de las derivadas e integrales en procesos productivos con responsabilidad y justicia social fortaleciendo su pensamiento lógico a través del laboratorio matemático'),
  ('Secundaria', 'Química', '3°', '• Analiza los compuestos binarios, ternarios, de uso tecnológico e industrial de manera responsable
• Determina de manera experimental los conocimientos adquiridos en la práctica de laboratorio de los compuestos inorgánicos
• Plantea de forma creativa la notación y nomenclatura de los compuestos Químicos en su aplicación
• Valora el medio ambiente en la aplicación de las sustancias Químicas usadas en la vida cotidiana'),
  ('Secundaria', 'Química', '4°', '• Precisa mediante la investigación los elementos existentes de la tabla periódica
• Establece los métodos de igualación en la práctica de laboratorio fortaleciendo el balance de ecuaciones Químicas. avticudorP
• Categoriza de manera creativa la configuración electrónica y reacciones Químicas de la naturaleza
• Valora la preservación del medio ambiente en el proceso de reacciones Químicas'),
  ('Secundaria', 'Química', '5°', '• Valora mediante un análisis investigativo los cálculos estequiométricos y las leyes gravitacionales que respondan a las necesidades y problemáticas
• Relaciona los problemas cuantitativos para la práctica de laboratorio mediante el uso de ecuaciones de menara responsable
• Desarrolla las leyes volumétricas y soluciones del uso cotidiano en el proceso socioprocutivo
• Interpreta la importancia del medio ambiente en la aplicación de la estequiometria y las leyes ponderales en el uso cotidiano'),
  ('Secundaria', 'Química', '6°', '• Establece mediante la investigación de la Química del carbono, la composición, clasificación y propiedades existentes en la naturaleza
• Aplica los cálculos en la destilación con el uso de laboratorio y la obtención de derivados de funciones Orgánicos
• Relaciona creativamente las funciones Orgánicas oxigenadas y sales de la industria alimentaria en la obtención de los hidrocarburos
• Argumenta la importancia de la Química Orgánica en la industria en la preservación del medio ambiente'),
  ('Secundaria', 'Técnica Tecnológica General', '1°', '• Aplica la ofimática como herramienta productiva en entidades socioproductivas del contexto, con responsabilidad en el uso adecuado de la tecnología
• Analiza los procesos de transformación de la materia prima en productos elaborados, asumiendo una actitud crítica frente a la implementación de la tecnología y su impacto medio ambiental
• Manipula adecuadamente herramientas e instrumentos de electricidad, aplicando normas de seguridad en instalaciones eléctricas básicas con honestidad y trabajo en equipo basado en valores humanos y equidad de género
• Asume posicionamiento crítico frente al desarrollo de la ciencia, la tecnología y los sistemas automáticos, valorando su impacto en la humanidad, la Madre Tierra y el medio ambiente'),
  ('Secundaria', 'Técnica Tecnológica General', '2°', '• Practica el uso seguro de las tecnologías de la información y la comunicación, asumiendo prácticas de ciudadanía digital y acciones de prevención de violencia digital y delitos cibernéticos
• Comprende el sistema económico boliviano, valorando la importancia de la gestión y cultura tributaria en el desarrollo económico del país
• Asume decisiones personales, familiares y comunitarios con responsabilidad, honestidad y transparencia, aplicando conocimientos y prácticas de educación financiera
• Produce objetos tecnológicos automatizados, aplicando conocimientos universales y rescatando saberes, prácticas y conocimientos ancestrales orientados a la preservación de la Madre Tierra'),
  ('Secundaria', 'Técnica Tecnológica General', '3°', '• Analiza la matriz productiva y asume posicionamiento critico frente al desarrollo económico, productivo y social de Bolivia
• Construye su proyecto de vida a partir de las vocaciones y potencialidades productivas locales y regionales, considerando el cuidado y preservación de la Madre Tierra
• Aplica herramientas y recursos digitales para el marketing en los emprendimientos productivos y las entidades socioproductivas
• Plantea proyectos productivos comunitarios dando respuesta a las problemáticas, demandas, necesidades de su contexto a partir de las potencialidades y vocaciones productivas locales y regionales, contribuyendo al desarrollo productivo y económico de Bolivia'),
  ('Secundaria', 'Valores, Espiritualidades y Religiones', '1°', '• Identifica las causas y consecuencias de la ausencia de valores ético moral en la familia, escuela y comunidad, proponiendo actividades concretas que garanticen el respeto y la reciprocidad entre los seres humanos, la naturaleza y el Cosmos, en la construcción de una vida armoniosa
• Asume una actitud crítica respecto al uso ético de la tecnología y las redes sociales, propiciando el cuidado de su integridad física y emocional
• Conoce las manifestaciones espirituales de los pueblos y prácticas religiosas monoteístas, reconociendo la importancia de la Trascendencia en la vida del ser humano
• Identifica su vocación conociendo las profesiones y ocupaciones de su entorno, que le permitan desarrollar sus habilidades y potencialidades'),
  ('Secundaria', 'Valores, Espiritualidades y Religiones', '2°', '• Analiza críticamente las consecuencias nocivas del consumismo, individualismo, hedonismo, egoísmo competencia desleal que rompen el equilibrio, proponiendo y acciones responsables en el cuidado y protección de la Madre Tierra
• Identifica su identidad espiritual, fortaleciendo hábitos de contemplación, meditación y oración en su vida diaria
• Describe sus intereses vocacionales, conociendo testimonios de vidas ejemplares, para el servicio a la comunidad'),
  ('Secundaria', 'Valores, Espiritualidades y Religiones', '3°', '• Asume la equidad de género e igualdad de oportunidades en la construcción de una sociedad despatriarcalizadora y descolonizadora, estableciendo una comunicación asertiva
• Fortalece su identidad espiritual, comprendiendo el significado de los signos y símbolos de las manifestaciones espirituales, religiosas y culturales de su región
• Descubre su vocación desarrollando sus dones y talentos (habilidades y potencialidades), en el servicio a la comunidad'),
  ('Secundaria', 'Valores, Espiritualidades y Religiones', '4°', '• Previene toda forma de discriminación, racismo, violencia y exclusión, a partir de los Derechos Universales en el marco de la Interculturalidad e interreligiosidad, generando espacios de debates propositivas
• Refuerza su identidad espiritual, explicando la presencia de las religiones en la historia de la humanidad como vías de comunicación del ser humano con lo trascendente
• Fortalece su vocación, proyectando una imagen profesional al servicio del bien común'),
  ('Secundaria', 'Valores, Espiritualidades y Religiones', '5°', '• Asume principio y valores en su vida diaria a partir de una postura crítica y reflexiva frente a las diferentes doctrinas religiosas del mundo
• Consolida su identidad espiritual y religiosa, conociendo las prácticas religiosas del mundo sin imposición de dogmas
• Diseña un horizonte vocacional a partir de la consolidación de sus capacidades y habilidades'),
  ('Secundaria', 'Valores, Espiritualidades y Religiones', '6°', '• Propone códigos ética laboral, a partir de una posición crítica frente a la realidad social, contribuyendo en la transformación del país
• Expresa su espiritualidad a partir de conocimiento de las espiritualidades y religiosidades de las grandes civilizaciones del Abya Yala (incas, mayas, azteca y otros)
• Construye su proyecto de vida en función a su autoconocimiento personal y los objetivos que tiene a corto, mediano y largo plazo')
) AS v(nivel, area, grado, texto)
WHERE NOT EXISTS (
  SELECT 1 FROM public.cat_perfiles_salida p
   WHERE p.nivel = v.nivel AND p.area = v.area AND COALESCE(p.grado, '') = v.grado
);
