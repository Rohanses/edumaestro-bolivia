-- EDUCACIÓN ESPECIAL · DI — materiales educativos y criterios (nivel Especial)
-- Idempotente por (nivel,area,titulo/texto). 99 materiales + 104 criterios.

INSERT INTO public.cat_recursos_didacticos (nivel, area, titulo, tipo)
SELECT 'Especial','Comunicación y Lenguaje','Tablero de comunicación aumentativa con pictogramas','material'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_recursos_didacticos WHERE nivel='Especial' AND area='Comunicación y Lenguaje' AND titulo='Tablero de comunicación aumentativa con pictogramas');
INSERT INTO public.cat_recursos_didacticos (nivel, area, titulo, tipo)
SELECT 'Especial','Comunicación y Lenguaje','Tarjetas de correspondencia imagen-sonido (onomatopeyas)','material'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_recursos_didacticos WHERE nivel='Especial' AND area='Comunicación y Lenguaje' AND titulo='Tarjetas de correspondencia imagen-sonido (onomatopeyas)');
INSERT INTO public.cat_recursos_didacticos (nivel, area, titulo, tipo)
SELECT 'Especial','Comunicación y Lenguaje','Espejo de pared para praxias y expresiones faciales','material'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_recursos_didacticos WHERE nivel='Especial' AND area='Comunicación y Lenguaje' AND titulo='Espejo de pared para praxias y expresiones faciales');
INSERT INTO public.cat_recursos_didacticos (nivel, area, titulo, tipo)
SELECT 'Especial','Comunicación y Lenguaje','Títeres de mano para diálogos cortos','juego'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_recursos_didacticos WHERE nivel='Especial' AND area='Comunicación y Lenguaje' AND titulo='Títeres de mano para diálogos cortos');
INSERT INTO public.cat_recursos_didacticos (nivel, area, titulo, tipo)
SELECT 'Especial','Comunicación y Lenguaje','Láminas de gestos, señas y expresiones del rostro','material'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_recursos_didacticos WHERE nivel='Especial' AND area='Comunicación y Lenguaje' AND titulo='Láminas de gestos, señas y expresiones del rostro');
INSERT INTO public.cat_recursos_didacticos (nivel, area, titulo, tipo)
SELECT 'Especial','Comunicación y Lenguaje','Agenda visual de rutinas con pictogramas','material'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_recursos_didacticos WHERE nivel='Especial' AND area='Comunicación y Lenguaje' AND titulo='Agenda visual de rutinas con pictogramas');
INSERT INTO public.cat_recursos_didacticos (nivel, area, titulo, tipo)
SELECT 'Especial','Comunicación y Lenguaje','Aplicación sencilla de sonidos y vocabulario con imágenes','digital'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_recursos_didacticos WHERE nivel='Especial' AND area='Comunicación y Lenguaje' AND titulo='Aplicación sencilla de sonidos y vocabulario con imágenes');
INSERT INTO public.cat_recursos_didacticos (nivel, area, titulo, tipo)
SELECT 'Especial','Comunicación y Lenguaje','Alimentos de distintas texturas para ejercitar la deglución','recurso_natural'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_recursos_didacticos WHERE nivel='Especial' AND area='Comunicación y Lenguaje' AND titulo='Alimentos de distintas texturas para ejercitar la deglución');
INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido)
SELECT 'Especial','Comunicación y Lenguaje','SER','Muestra intención comunicativa e interés por expresar sus necesidades y preferencias','actitudinal'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE nivel='Especial' AND area='Comunicación y Lenguaje' AND texto='Muestra intención comunicativa e interés por expresar sus necesidades y preferencias');
INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido)
SELECT 'Especial','Comunicación y Lenguaje','SER','Participa con confianza en conversaciones cortas respetando su turno con apoyo del maestro','actitudinal'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE nivel='Especial' AND area='Comunicación y Lenguaje' AND texto='Participa con confianza en conversaciones cortas respetando su turno con apoyo del maestro');
INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido)
SELECT 'Especial','Comunicación y Lenguaje','SABER','Reconoce la correspondencia entre imagen y sonido en tarjetas y pictogramas trabajados','conceptual'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE nivel='Especial' AND area='Comunicación y Lenguaje' AND texto='Reconoce la correspondencia entre imagen y sonido en tarjetas y pictogramas trabajados');
INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido)
SELECT 'Especial','Comunicación y Lenguaje','SABER','Comprende consignas verbales sencillas presentadas con apoyo gestual o visual','conceptual'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE nivel='Especial' AND area='Comunicación y Lenguaje' AND texto='Comprende consignas verbales sencillas presentadas con apoyo gestual o visual');
INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido)
SELECT 'Especial','Comunicación y Lenguaje','SABER','Identifica gestos, señas y expresiones faciales como mensajes no verbales','conceptual'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE nivel='Especial' AND area='Comunicación y Lenguaje' AND texto='Identifica gestos, señas y expresiones faciales como mensajes no verbales');
INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido)
SELECT 'Especial','Comunicación y Lenguaje','HACER','Expresa necesidades e intereses mediante gestos, señas, pictogramas o palabras según sus posibilidades','procedimental'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE nivel='Especial' AND area='Comunicación y Lenguaje' AND texto='Expresa necesidades e intereses mediante gestos, señas, pictogramas o palabras según sus posibilidades');
INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido)
SELECT 'Especial','Comunicación y Lenguaje','HACER','Inicia y sostiene conversaciones cortas de forma verbal o con su tablero de comunicación','procedimental'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE nivel='Especial' AND area='Comunicación y Lenguaje' AND texto='Inicia y sostiene conversaciones cortas de forma verbal o con su tablero de comunicación');
INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido)
SELECT 'Especial','Comunicación y Lenguaje','HACER','Mastica y traga alimentos sólidos y líquidos de forma segura, con apoyo parcial si lo requiere','procedimental'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE nivel='Especial' AND area='Comunicación y Lenguaje' AND texto='Mastica y traga alimentos sólidos y líquidos de forma segura, con apoyo parcial si lo requiere');
INSERT INTO public.cat_recursos_didacticos (nivel, area, titulo, tipo)
SELECT 'Especial','Actividades Básicas de la Vida Diaria','Kit real de aseo: jabón, toalla, cepillo y pasta dental','material'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_recursos_didacticos WHERE nivel='Especial' AND area='Actividades Básicas de la Vida Diaria' AND titulo='Kit real de aseo: jabón, toalla, cepillo y pasta dental');
INSERT INTO public.cat_recursos_didacticos (nivel, area, titulo, tipo)
SELECT 'Especial','Actividades Básicas de la Vida Diaria','Secuencias visuales del lavado de manos y dientes','material'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_recursos_didacticos WHERE nivel='Especial' AND area='Actividades Básicas de la Vida Diaria' AND titulo='Secuencias visuales del lavado de manos y dientes');
INSERT INTO public.cat_recursos_didacticos (nivel, area, titulo, tipo)
SELECT 'Especial','Actividades Básicas de la Vida Diaria','Marcos de vestir con botones, cierres y cordones','material'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_recursos_didacticos WHERE nivel='Especial' AND area='Actividades Básicas de la Vida Diaria' AND titulo='Marcos de vestir con botones, cierres y cordones');
INSERT INTO public.cat_recursos_didacticos (nivel, area, titulo, tipo)
SELECT 'Especial','Actividades Básicas de la Vida Diaria','Prendas reales para practicar el vestido y desvestido','material'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_recursos_didacticos WHERE nivel='Especial' AND area='Actividades Básicas de la Vida Diaria' AND titulo='Prendas reales para practicar el vestido y desvestido');
INSERT INTO public.cat_recursos_didacticos (nivel, area, titulo, tipo)
SELECT 'Especial','Actividades Básicas de la Vida Diaria','Utensilios de alimentación adaptados (cuchara, vaso, plato)','material'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_recursos_didacticos WHERE nivel='Especial' AND area='Actividades Básicas de la Vida Diaria' AND titulo='Utensilios de alimentación adaptados (cuchara, vaso, plato)');
INSERT INTO public.cat_recursos_didacticos (nivel, area, titulo, tipo)
SELECT 'Especial','Actividades Básicas de la Vida Diaria','Juego de muñeco articulado para vestir y asear','juego'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_recursos_didacticos WHERE nivel='Especial' AND area='Actividades Básicas de la Vida Diaria' AND titulo='Juego de muñeco articulado para vestir y asear');
INSERT INTO public.cat_recursos_didacticos (nivel, area, titulo, tipo)
SELECT 'Especial','Actividades Básicas de la Vida Diaria','Agua, frutas y alimentos del contexto para la práctica real','recurso_natural'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_recursos_didacticos WHERE nivel='Especial' AND area='Actividades Básicas de la Vida Diaria' AND titulo='Agua, frutas y alimentos del contexto para la práctica real');
INSERT INTO public.cat_recursos_didacticos (nivel, area, titulo, tipo)
SELECT 'Especial','Actividades Básicas de la Vida Diaria','Video-modelado corto de rutinas de higiene en tableta','digital'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_recursos_didacticos WHERE nivel='Especial' AND area='Actividades Básicas de la Vida Diaria' AND titulo='Video-modelado corto de rutinas de higiene en tableta');
INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido)
SELECT 'Especial','Actividades Básicas de la Vida Diaria','SER','Participa con agrado y disposición en las rutinas de higiene, vestido y alimentación','actitudinal'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE nivel='Especial' AND area='Actividades Básicas de la Vida Diaria' AND texto='Participa con agrado y disposición en las rutinas de higiene, vestido y alimentación');
INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido)
SELECT 'Especial','Actividades Básicas de la Vida Diaria','SER','Muestra progresiva seguridad e iniciativa para realizar su cuidado personal con menor apoyo','actitudinal'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE nivel='Especial' AND area='Actividades Básicas de la Vida Diaria' AND texto='Muestra progresiva seguridad e iniciativa para realizar su cuidado personal con menor apoyo');
INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido)
SELECT 'Especial','Actividades Básicas de la Vida Diaria','SABER','Reconoce los pasos de las rutinas de higiene personal con apoyo de secuencias visuales','conceptual'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE nivel='Especial' AND area='Actividades Básicas de la Vida Diaria' AND texto='Reconoce los pasos de las rutinas de higiene personal con apoyo de secuencias visuales');
INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido)
SELECT 'Especial','Actividades Básicas de la Vida Diaria','SABER','Identifica las prendas de vestir y el orden para ponérselas y quitárselas','conceptual'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE nivel='Especial' AND area='Actividades Básicas de la Vida Diaria' AND texto='Identifica las prendas de vestir y el orden para ponérselas y quitárselas');
INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido)
SELECT 'Especial','Actividades Básicas de la Vida Diaria','SABER','Distingue los utensilios de alimentación y su uso en la mesa','conceptual'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE nivel='Especial' AND area='Actividades Básicas de la Vida Diaria' AND texto='Distingue los utensilios de alimentación y su uso en la mesa');
INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido)
SELECT 'Especial','Actividades Básicas de la Vida Diaria','HACER','Realiza el lavado de manos y el cepillado de dientes de forma independiente o con apoyo parcial','procedimental'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE nivel='Especial' AND area='Actividades Básicas de la Vida Diaria' AND texto='Realiza el lavado de manos y el cepillado de dientes de forma independiente o con apoyo parcial');
INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido)
SELECT 'Especial','Actividades Básicas de la Vida Diaria','HACER','Se viste y desviste manejando botones, cierres o cordones según su nivel de apoyo','procedimental'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE nivel='Especial' AND area='Actividades Básicas de la Vida Diaria' AND texto='Se viste y desviste manejando botones, cierres o cordones según su nivel de apoyo');
INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido)
SELECT 'Especial','Actividades Básicas de la Vida Diaria','HACER','Se alimenta usando los utensilios sin dejar caer el alimento, con adaptaciones si las necesita','procedimental'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE nivel='Especial' AND area='Actividades Básicas de la Vida Diaria' AND texto='Se alimenta usando los utensilios sin dejar caer el alimento, con adaptaciones si las necesita');
INSERT INTO public.cat_recursos_didacticos (nivel, area, titulo, tipo)
SELECT 'Especial','Actividades Instrumentales de la Vida Diaria','Monedas y billetes didácticos bolivianos','material'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_recursos_didacticos WHERE nivel='Especial' AND area='Actividades Instrumentales de la Vida Diaria' AND titulo='Monedas y billetes didácticos bolivianos');
INSERT INTO public.cat_recursos_didacticos (nivel, area, titulo, tipo)
SELECT 'Especial','Actividades Instrumentales de la Vida Diaria','Reloj didáctico de agujas con números grandes','material'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_recursos_didacticos WHERE nivel='Especial' AND area='Actividades Instrumentales de la Vida Diaria' AND titulo='Reloj didáctico de agujas con números grandes');
INSERT INTO public.cat_recursos_didacticos (nivel, area, titulo, tipo)
SELECT 'Especial','Actividades Instrumentales de la Vida Diaria','Calendario ilustrado de días, semanas y actividades','material'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_recursos_didacticos WHERE nivel='Especial' AND area='Actividades Instrumentales de la Vida Diaria' AND titulo='Calendario ilustrado de días, semanas y actividades');
INSERT INTO public.cat_recursos_didacticos (nivel, area, titulo, tipo)
SELECT 'Especial','Actividades Instrumentales de la Vida Diaria','Juego de la tienda: productos, precios y caja','juego'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_recursos_didacticos WHERE nivel='Especial' AND area='Actividades Instrumentales de la Vida Diaria' AND titulo='Juego de la tienda: productos, precios y caja');
INSERT INTO public.cat_recursos_didacticos (nivel, area, titulo, tipo)
SELECT 'Especial','Actividades Instrumentales de la Vida Diaria','Tarjetas de secuencias temporales de la vida diaria','material'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_recursos_didacticos WHERE nivel='Especial' AND area='Actividades Instrumentales de la Vida Diaria' AND titulo='Tarjetas de secuencias temporales de la vida diaria');
INSERT INTO public.cat_recursos_didacticos (nivel, area, titulo, tipo)
SELECT 'Especial','Actividades Instrumentales de la Vida Diaria','Láminas de señalética de transporte y servicios públicos','material'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_recursos_didacticos WHERE nivel='Especial' AND area='Actividades Instrumentales de la Vida Diaria' AND titulo='Láminas de señalética de transporte y servicios públicos');
INSERT INTO public.cat_recursos_didacticos (nivel, area, titulo, tipo)
SELECT 'Especial','Actividades Instrumentales de la Vida Diaria','Radio y grabaciones de mensajes para escucha dirigida','digital'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_recursos_didacticos WHERE nivel='Especial' AND area='Actividades Instrumentales de la Vida Diaria' AND titulo='Radio y grabaciones de mensajes para escucha dirigida');
INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido)
SELECT 'Especial','Actividades Instrumentales de la Vida Diaria','SER','Muestra interés y disposición por participar en compras, transacciones y actividades del entorno','actitudinal'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE nivel='Especial' AND area='Actividades Instrumentales de la Vida Diaria' AND texto='Muestra interés y disposición por participar en compras, transacciones y actividades del entorno');
INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido)
SELECT 'Especial','Actividades Instrumentales de la Vida Diaria','SER','Valora el uso responsable del dinero y de los servicios públicos de su comunidad','actitudinal'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE nivel='Especial' AND area='Actividades Instrumentales de la Vida Diaria' AND texto='Valora el uso responsable del dinero y de los servicios públicos de su comunidad');
INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido)
SELECT 'Especial','Actividades Instrumentales de la Vida Diaria','SABER','Reconoce monedas y billetes de uso corriente con apoyo de material didáctico','conceptual'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE nivel='Especial' AND area='Actividades Instrumentales de la Vida Diaria' AND texto='Reconoce monedas y billetes de uso corriente con apoyo de material didáctico');
INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido)
SELECT 'Especial','Actividades Instrumentales de la Vida Diaria','SABER','Identifica momentos del día y secuencias temporales de sus actividades con apoyo del calendario ilustrado','conceptual'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE nivel='Especial' AND area='Actividades Instrumentales de la Vida Diaria' AND texto='Identifica momentos del día y secuencias temporales de sus actividades con apoyo del calendario ilustrado');
INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido)
SELECT 'Especial','Actividades Instrumentales de la Vida Diaria','SABER','Reconoce los medios de comunicación y transporte de su contexto y su utilidad','conceptual'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE nivel='Especial' AND area='Actividades Instrumentales de la Vida Diaria' AND texto='Reconoce los medios de comunicación y transporte de su contexto y su utilidad');
INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido)
SELECT 'Especial','Actividades Instrumentales de la Vida Diaria','HACER','Ordena secuencias de la vida diaria y ubica actividades en el tiempo con apoyo visual','procedimental'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE nivel='Especial' AND area='Actividades Instrumentales de la Vida Diaria' AND texto='Ordena secuencias de la vida diaria y ubica actividades en el tiempo con apoyo visual');
INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido)
SELECT 'Especial','Actividades Instrumentales de la Vida Diaria','HACER','Realiza compras y ventas simuladas o reales usando el dinero con apoyo graduado','procedimental'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE nivel='Especial' AND area='Actividades Instrumentales de la Vida Diaria' AND texto='Realiza compras y ventas simuladas o reales usando el dinero con apoyo graduado');
INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido)
SELECT 'Especial','Actividades Instrumentales de la Vida Diaria','HACER','Usa servicios higiénicos y espacios públicos siguiendo las normas, de forma independiente o acompañada','procedimental'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE nivel='Especial' AND area='Actividades Instrumentales de la Vida Diaria' AND texto='Usa servicios higiénicos y espacios públicos siguiendo las normas, de forma independiente o acompañada');
INSERT INTO public.cat_recursos_didacticos (nivel, area, titulo, tipo)
SELECT 'Especial','Funciones Básicas para el Aprendizaje','Cuentas, bloques y ensartables para clasificar y seriar','material'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_recursos_didacticos WHERE nivel='Especial' AND area='Funciones Básicas para el Aprendizaje' AND titulo='Cuentas, bloques y ensartables para clasificar y seriar');
INSERT INTO public.cat_recursos_didacticos (nivel, area, titulo, tipo)
SELECT 'Especial','Funciones Básicas para el Aprendizaje','Cajas y bandejas sensoriales de texturas, olores y sonidos','material'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_recursos_didacticos WHERE nivel='Especial' AND area='Funciones Básicas para el Aprendizaje' AND titulo='Cajas y bandejas sensoriales de texturas, olores y sonidos');
INSERT INTO public.cat_recursos_didacticos (nivel, area, titulo, tipo)
SELECT 'Especial','Funciones Básicas para el Aprendizaje','Memoria de pares y lotería de imágenes','juego'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_recursos_didacticos WHERE nivel='Especial' AND area='Funciones Básicas para el Aprendizaje' AND titulo='Memoria de pares y lotería de imágenes');
INSERT INTO public.cat_recursos_didacticos (nivel, area, titulo, tipo)
SELECT 'Especial','Funciones Básicas para el Aprendizaje','Rompecabezas de piezas grandes con encaje','material'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_recursos_didacticos WHERE nivel='Especial' AND area='Funciones Básicas para el Aprendizaje' AND titulo='Rompecabezas de piezas grandes con encaje');
INSERT INTO public.cat_recursos_didacticos (nivel, area, titulo, tipo)
SELECT 'Especial','Funciones Básicas para el Aprendizaje','Plastilina, punzones y tijeras adaptadas para coordinación visomotora','material'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_recursos_didacticos WHERE nivel='Especial' AND area='Funciones Básicas para el Aprendizaje' AND titulo='Plastilina, punzones y tijeras adaptadas para coordinación visomotora');
INSERT INTO public.cat_recursos_didacticos (nivel, area, titulo, tipo)
SELECT 'Especial','Funciones Básicas para el Aprendizaje','Tarjetas de secuencias lógicas para ordenar','material'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_recursos_didacticos WHERE nivel='Especial' AND area='Funciones Básicas para el Aprendizaje' AND titulo='Tarjetas de secuencias lógicas para ordenar');
INSERT INTO public.cat_recursos_didacticos (nivel, area, titulo, tipo)
SELECT 'Especial','Funciones Básicas para el Aprendizaje','Aplicación sencilla de atención y memoria con apoyo visual','digital'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_recursos_didacticos WHERE nivel='Especial' AND area='Funciones Básicas para el Aprendizaje' AND titulo='Aplicación sencilla de atención y memoria con apoyo visual');
INSERT INTO public.cat_recursos_didacticos (nivel, area, titulo, tipo)
SELECT 'Especial','Funciones Básicas para el Aprendizaje','Semillas, hojas y piedras del entorno para agrupar y contar','recurso_natural'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_recursos_didacticos WHERE nivel='Especial' AND area='Funciones Básicas para el Aprendizaje' AND titulo='Semillas, hojas y piedras del entorno para agrupar y contar');
INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido)
SELECT 'Especial','Funciones Básicas para el Aprendizaje','SER','Mantiene la atención en las actividades propuestas por periodos progresivamente mayores','actitudinal'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE nivel='Especial' AND area='Funciones Básicas para el Aprendizaje' AND texto='Mantiene la atención en las actividades propuestas por periodos progresivamente mayores');
INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido)
SELECT 'Especial','Funciones Básicas para el Aprendizaje','SER','Muestra perseverancia al intentar resolver problemas sencillos aceptando el apoyo ofrecido','actitudinal'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE nivel='Especial' AND area='Funciones Básicas para el Aprendizaje' AND texto='Muestra perseverancia al intentar resolver problemas sencillos aceptando el apoyo ofrecido');
INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido)
SELECT 'Especial','Funciones Básicas para el Aprendizaje','SABER','Reconoce nociones espaciales y temporales básicas: cerca-lejos, arriba-abajo, antes-después','conceptual'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE nivel='Especial' AND area='Funciones Básicas para el Aprendizaje' AND texto='Reconoce nociones espaciales y temporales básicas: cerca-lejos, arriba-abajo, antes-después');
INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido)
SELECT 'Especial','Funciones Básicas para el Aprendizaje','SABER','Identifica objetos por sus características visuales, auditivas y táctiles en experiencias sensoriales','conceptual'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE nivel='Especial' AND area='Funciones Básicas para el Aprendizaje' AND texto='Identifica objetos por sus características visuales, auditivas y táctiles en experiencias sensoriales');
INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido)
SELECT 'Especial','Funciones Básicas para el Aprendizaje','SABER','Comprende relaciones de aumento y disminución con material concreto','conceptual'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE nivel='Especial' AND area='Funciones Básicas para el Aprendizaje' AND texto='Comprende relaciones de aumento y disminución con material concreto');
INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido)
SELECT 'Especial','Funciones Básicas para el Aprendizaje','HACER','Ordena secuencias lógicas y clasifica objetos con material concreto y apoyo del maestro','procedimental'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE nivel='Especial' AND area='Funciones Básicas para el Aprendizaje' AND texto='Ordena secuencias lógicas y clasifica objetos con material concreto y apoyo del maestro');
INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido)
SELECT 'Especial','Funciones Básicas para el Aprendizaje','HACER','Evoca experiencias y palabras trabajadas mediante juegos de memoria con apoyo gráfico','procedimental'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE nivel='Especial' AND area='Funciones Básicas para el Aprendizaje' AND texto='Evoca experiencias y palabras trabajadas mediante juegos de memoria con apoyo gráfico');
INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido)
SELECT 'Especial','Funciones Básicas para el Aprendizaje','HACER','Realiza actividades de dibujo, modelado, recortado y pegado con coordinación visomotora creciente','procedimental'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE nivel='Especial' AND area='Funciones Básicas para el Aprendizaje' AND texto='Realiza actividades de dibujo, modelado, recortado y pegado con coordinación visomotora creciente');
INSERT INTO public.cat_recursos_didacticos (nivel, area, titulo, tipo)
SELECT 'Especial','Trabajo Comunitario y Conocimiento Social','Tablero de roles y responsabilidades con pictogramas','material'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_recursos_didacticos WHERE nivel='Especial' AND area='Trabajo Comunitario y Conocimiento Social' AND titulo='Tablero de roles y responsabilidades con pictogramas');
INSERT INTO public.cat_recursos_didacticos (nivel, area, titulo, tipo)
SELECT 'Especial','Trabajo Comunitario y Conocimiento Social','Cartel ilustrado de normas y turnos del aula','material'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_recursos_didacticos WHERE nivel='Especial' AND area='Trabajo Comunitario y Conocimiento Social' AND titulo='Cartel ilustrado de normas y turnos del aula');
INSERT INTO public.cat_recursos_didacticos (nivel, area, titulo, tipo)
SELECT 'Especial','Trabajo Comunitario y Conocimiento Social','Juegos cooperativos de mesa con turnos rotativos','juego'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_recursos_didacticos WHERE nivel='Especial' AND area='Trabajo Comunitario y Conocimiento Social' AND titulo='Juegos cooperativos de mesa con turnos rotativos');
INSERT INTO public.cat_recursos_didacticos (nivel, area, titulo, tipo)
SELECT 'Especial','Trabajo Comunitario y Conocimiento Social','Títeres para dramatizar situaciones de ayuda y acuerdo','juego'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_recursos_didacticos WHERE nivel='Especial' AND area='Trabajo Comunitario y Conocimiento Social' AND titulo='Títeres para dramatizar situaciones de ayuda y acuerdo');
INSERT INTO public.cat_recursos_didacticos (nivel, area, titulo, tipo)
SELECT 'Especial','Trabajo Comunitario y Conocimiento Social','Panel de emociones y autoevaluación con caritas','material'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_recursos_didacticos WHERE nivel='Especial' AND area='Trabajo Comunitario y Conocimiento Social' AND titulo='Panel de emociones y autoevaluación con caritas');
INSERT INTO public.cat_recursos_didacticos (nivel, area, titulo, tipo)
SELECT 'Especial','Trabajo Comunitario y Conocimiento Social','Fotografías de la comunidad y sus actividades','material'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_recursos_didacticos WHERE nivel='Especial' AND area='Trabajo Comunitario y Conocimiento Social' AND titulo='Fotografías de la comunidad y sus actividades');
INSERT INTO public.cat_recursos_didacticos (nivel, area, titulo, tipo)
SELECT 'Especial','Trabajo Comunitario y Conocimiento Social','Huerto o jardinera del centro con herramientas básicas','recurso_natural'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_recursos_didacticos WHERE nivel='Especial' AND area='Trabajo Comunitario y Conocimiento Social' AND titulo='Huerto o jardinera del centro con herramientas básicas');
INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido)
SELECT 'Especial','Trabajo Comunitario y Conocimiento Social','SER','Practica el respeto mutuo, la reciprocidad y la espera de turnos en las actividades grupales','actitudinal'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE nivel='Especial' AND area='Trabajo Comunitario y Conocimiento Social' AND texto='Practica el respeto mutuo, la reciprocidad y la espera de turnos en las actividades grupales');
INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido)
SELECT 'Especial','Trabajo Comunitario y Conocimiento Social','SER','Se identifica como parte de su grupo y su comunidad mostrando sentido de pertenencia','actitudinal'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE nivel='Especial' AND area='Trabajo Comunitario y Conocimiento Social' AND texto='Se identifica como parte de su grupo y su comunidad mostrando sentido de pertenencia');
INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido)
SELECT 'Especial','Trabajo Comunitario y Conocimiento Social','SABER','Reconoce los roles y tareas que le corresponden en el trabajo del grupo con apoyo del tablero de responsabilidades','conceptual'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE nivel='Especial' AND area='Trabajo Comunitario y Conocimiento Social' AND texto='Reconoce los roles y tareas que le corresponden en el trabajo del grupo con apoyo del tablero de responsabilidades');
INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido)
SELECT 'Especial','Trabajo Comunitario y Conocimiento Social','SABER','Identifica normas de convivencia y modos de funcionamiento del grupo con apoyo visual','conceptual'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE nivel='Especial' AND area='Trabajo Comunitario y Conocimiento Social' AND texto='Identifica normas de convivencia y modos de funcionamiento del grupo con apoyo visual');
INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido)
SELECT 'Especial','Trabajo Comunitario y Conocimiento Social','SABER','Comprende que sus acciones tienen consecuencias para sí mismo y para los demás','conceptual'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE nivel='Especial' AND area='Trabajo Comunitario y Conocimiento Social' AND texto='Comprende que sus acciones tienen consecuencias para sí mismo y para los demás');
INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido)
SELECT 'Especial','Trabajo Comunitario y Conocimiento Social','HACER','Cumple roles y tareas asignadas respetando tiempos y normas con apoyo graduado','procedimental'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE nivel='Especial' AND area='Trabajo Comunitario y Conocimiento Social' AND texto='Cumple roles y tareas asignadas respetando tiempos y normas con apoyo graduado');
INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido)
SELECT 'Especial','Trabajo Comunitario y Conocimiento Social','HACER','Brinda ayuda y aliento a sus compañeros durante el trabajo comunitario','procedimental'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE nivel='Especial' AND area='Trabajo Comunitario y Conocimiento Social' AND texto='Brinda ayuda y aliento a sus compañeros durante el trabajo comunitario');
INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido)
SELECT 'Especial','Trabajo Comunitario y Conocimiento Social','HACER','Participa en acuerdos y autoevalúa su actuación en el grupo con apoyo del panel de caritas','procedimental'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE nivel='Especial' AND area='Trabajo Comunitario y Conocimiento Social' AND texto='Participa en acuerdos y autoevalúa su actuación en el grupo con apoyo del panel de caritas');
INSERT INTO public.cat_recursos_didacticos (nivel, area, titulo, tipo)
SELECT 'Especial','Comunicación y Lenguajes','Letras móviles y tarjetas silábicas de tamaño grande','material'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_recursos_didacticos WHERE nivel='Especial' AND area='Comunicación y Lenguajes' AND titulo='Letras móviles y tarjetas silábicas de tamaño grande');
INSERT INTO public.cat_recursos_didacticos (nivel, area, titulo, tipo)
SELECT 'Especial','Comunicación y Lenguajes','Tarjetas del nombre propio y de personas cercanas','material'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_recursos_didacticos WHERE nivel='Especial' AND area='Comunicación y Lenguajes' AND titulo='Tarjetas del nombre propio y de personas cercanas');
INSERT INTO public.cat_recursos_didacticos (nivel, area, titulo, tipo)
SELECT 'Especial','Comunicación y Lenguajes','Cuentos cortos con pictogramas y apoyo gráfico','material'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_recursos_didacticos WHERE nivel='Especial' AND area='Comunicación y Lenguajes' AND titulo='Cuentos cortos con pictogramas y apoyo gráfico');
INSERT INTO public.cat_recursos_didacticos (nivel, area, titulo, tipo)
SELECT 'Especial','Comunicación y Lenguajes','Bits de lectura de palabras con imagen (método global)','material'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_recursos_didacticos WHERE nivel='Especial' AND area='Comunicación y Lenguajes' AND titulo='Bits de lectura de palabras con imagen (método global)');
INSERT INTO public.cat_recursos_didacticos (nivel, area, titulo, tipo)
SELECT 'Especial','Comunicación y Lenguajes','Láminas de señalética social y señales de tránsito','material'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_recursos_didacticos WHERE nivel='Especial' AND area='Comunicación y Lenguajes' AND titulo='Láminas de señalética social y señales de tránsito');
INSERT INTO public.cat_recursos_didacticos (nivel, area, titulo, tipo)
SELECT 'Especial','Comunicación y Lenguajes','Juego de armado de oraciones con tarjetas ilustradas','juego'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_recursos_didacticos WHERE nivel='Especial' AND area='Comunicación y Lenguajes' AND titulo='Juego de armado de oraciones con tarjetas ilustradas');
INSERT INTO public.cat_recursos_didacticos (nivel, area, titulo, tipo)
SELECT 'Especial','Comunicación y Lenguajes','Audiocuentos y mensajes grabados para escucha comprensiva','digital'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_recursos_didacticos WHERE nivel='Especial' AND area='Comunicación y Lenguajes' AND titulo='Audiocuentos y mensajes grabados para escucha comprensiva');
INSERT INTO public.cat_recursos_didacticos (nivel, area, titulo, tipo)
SELECT 'Especial','Comunicación y Lenguajes','Tarjetas de fórmulas de cortesía: por favor, gracias, permiso','material'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_recursos_didacticos WHERE nivel='Especial' AND area='Comunicación y Lenguajes' AND titulo='Tarjetas de fórmulas de cortesía: por favor, gracias, permiso');
INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido)
SELECT 'Especial','Comunicación y Lenguajes','SER','Muestra interés por la lectura, la escritura y la escucha de textos compartidos en grupo','actitudinal'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE nivel='Especial' AND area='Comunicación y Lenguajes' AND texto='Muestra interés por la lectura, la escritura y la escucha de textos compartidos en grupo');
INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido)
SELECT 'Especial','Comunicación y Lenguajes','SER','Emplea fórmulas de relación social como saludos, por favor y gracias en sus interacciones','actitudinal'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE nivel='Especial' AND area='Comunicación y Lenguajes' AND texto='Emplea fórmulas de relación social como saludos, por favor y gracias en sus interacciones');
INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido)
SELECT 'Especial','Comunicación y Lenguajes','SABER','Reconoce su nombre escrito y las letras que lo componen con apoyo de tarjetas','conceptual'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE nivel='Especial' AND area='Comunicación y Lenguajes' AND texto='Reconoce su nombre escrito y las letras que lo componen con apoyo de tarjetas');
INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido)
SELECT 'Especial','Comunicación y Lenguajes','SABER','Comprende mensajes de imágenes, señalética y pictogramas de su entorno','conceptual'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE nivel='Especial' AND area='Comunicación y Lenguajes' AND texto='Comprende mensajes de imágenes, señalética y pictogramas de su entorno');
INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido)
SELECT 'Especial','Comunicación y Lenguajes','SABER','Identifica personajes y acciones principales de textos escuchados o leídos con apoyo gráfico','conceptual'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE nivel='Especial' AND area='Comunicación y Lenguajes' AND texto='Identifica personajes y acciones principales de textos escuchados o leídos con apoyo gráfico');
INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido)
SELECT 'Especial','Comunicación y Lenguajes','HACER','Produce mensajes orales o con apoyo aumentativo, claros y comprensibles en situaciones cotidianas','procedimental'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE nivel='Especial' AND area='Comunicación y Lenguajes' AND texto='Produce mensajes orales o con apoyo aumentativo, claros y comprensibles en situaciones cotidianas');
INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido)
SELECT 'Especial','Comunicación y Lenguajes','HACER','Lee y escribe palabras u oraciones según su nivel, con soporte de imágenes y pictogramas','procedimental'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE nivel='Especial' AND area='Comunicación y Lenguajes' AND texto='Lee y escribe palabras u oraciones según su nivel, con soporte de imágenes y pictogramas');
INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido)
SELECT 'Especial','Comunicación y Lenguajes','HACER','Renarra cuentos cortos escuchados usando apoyo gráfico o gestual','procedimental'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE nivel='Especial' AND area='Comunicación y Lenguajes' AND texto='Renarra cuentos cortos escuchados usando apoyo gráfico o gestual');
INSERT INTO public.cat_recursos_didacticos (nivel, area, titulo, tipo)
SELECT 'Especial','Matemática','Material concreto de conteo: cuentas, tapas y chapas','material'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_recursos_didacticos WHERE nivel='Especial' AND area='Matemática' AND titulo='Material concreto de conteo: cuentas, tapas y chapas');
INSERT INTO public.cat_recursos_didacticos (nivel, area, titulo, tipo)
SELECT 'Especial','Matemática','Bloques lógicos de figuras geométricas básicas','material'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_recursos_didacticos WHERE nivel='Especial' AND area='Matemática' AND titulo='Bloques lógicos de figuras geométricas básicas');
INSERT INTO public.cat_recursos_didacticos (nivel, area, titulo, tipo)
SELECT 'Especial','Matemática','Números móviles texturados para reconocer y ordenar','material'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_recursos_didacticos WHERE nivel='Especial' AND area='Matemática' AND titulo='Números móviles texturados para reconocer y ordenar');
INSERT INTO public.cat_recursos_didacticos (nivel, area, titulo, tipo)
SELECT 'Especial','Matemática','Monedas y billetes didácticos para compra y venta','material'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_recursos_didacticos WHERE nivel='Especial' AND area='Matemática' AND titulo='Monedas y billetes didácticos para compra y venta');
INSERT INTO public.cat_recursos_didacticos (nivel, area, titulo, tipo)
SELECT 'Especial','Matemática','Juego del mercado con productos y precios simples','juego'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_recursos_didacticos WHERE nivel='Especial' AND area='Matemática' AND titulo='Juego del mercado con productos y precios simples');
INSERT INTO public.cat_recursos_didacticos (nivel, area, titulo, tipo)
SELECT 'Especial','Matemática','Ábaco o yupana para conteo y operaciones','material'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_recursos_didacticos WHERE nivel='Especial' AND area='Matemática' AND titulo='Ábaco o yupana para conteo y operaciones');
INSERT INTO public.cat_recursos_didacticos (nivel, area, titulo, tipo)
SELECT 'Especial','Matemática','Balanza sencilla y envases para medir peso y capacidad','material'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_recursos_didacticos WHERE nivel='Especial' AND area='Matemática' AND titulo='Balanza sencilla y envases para medir peso y capacidad');
INSERT INTO public.cat_recursos_didacticos (nivel, area, titulo, tipo)
SELECT 'Especial','Matemática','Semillas y piedras del entorno para agrupar y repartir','recurso_natural'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_recursos_didacticos WHERE nivel='Especial' AND area='Matemática' AND titulo='Semillas y piedras del entorno para agrupar y repartir');
INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido)
SELECT 'Especial','Matemática','SER','Muestra disposición para resolver situaciones cotidianas usando nociones matemáticas','actitudinal'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE nivel='Especial' AND area='Matemática' AND texto='Muestra disposición para resolver situaciones cotidianas usando nociones matemáticas');
INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido)
SELECT 'Especial','Matemática','SER','Participa con confianza en juegos de compra y venta valorando el trabajo compartido','actitudinal'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE nivel='Especial' AND area='Matemática' AND texto='Participa con confianza en juegos de compra y venta valorando el trabajo compartido');
INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido)
SELECT 'Especial','Matemática','SABER','Reconoce números naturales en su valor cardinal y ordinal con apoyo de material concreto','conceptual'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE nivel='Especial' AND area='Matemática' AND texto='Reconoce números naturales en su valor cardinal y ordinal con apoyo de material concreto');
INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido)
SELECT 'Especial','Matemática','SABER','Identifica figuras geométricas básicas: círculo, cuadrado y triángulo en objetos del entorno','conceptual'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE nivel='Especial' AND area='Matemática' AND texto='Identifica figuras geométricas básicas: círculo, cuadrado y triángulo en objetos del entorno');
INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido)
SELECT 'Especial','Matemática','SABER','Reconoce monedas y billetes de uso corriente y nociones de tiempo en el reloj y el calendario','conceptual'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE nivel='Especial' AND area='Matemática' AND texto='Reconoce monedas y billetes de uso corriente y nociones de tiempo en el reloj y el calendario');
INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido)
SELECT 'Especial','Matemática','HACER','Clasifica, seria y establece correspondencias uno a uno con material concreto y apoyo graduado','procedimental'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE nivel='Especial' AND area='Matemática' AND texto='Clasifica, seria y establece correspondencias uno a uno con material concreto y apoyo graduado');
INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido)
SELECT 'Especial','Matemática','HACER','Resuelve sumas y restas simples aplicadas a situaciones de la vida cotidiana con recursos concretos','procedimental'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE nivel='Especial' AND area='Matemática' AND texto='Resuelve sumas y restas simples aplicadas a situaciones de la vida cotidiana con recursos concretos');
INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido)
SELECT 'Especial','Matemática','HACER','Realiza transacciones de compra y venta con dinero didáctico o real según su nivel de apoyo','procedimental'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE nivel='Especial' AND area='Matemática' AND texto='Realiza transacciones de compra y venta con dinero didáctico o real según su nivel de apoyo');
INSERT INTO public.cat_recursos_didacticos (nivel, area, titulo, tipo)
SELECT 'Especial','Ciencias Naturales','Láminas del cuerpo humano y sus partes','material'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_recursos_didacticos WHERE nivel='Especial' AND area='Ciencias Naturales' AND titulo='Láminas del cuerpo humano y sus partes');
INSERT INTO public.cat_recursos_didacticos (nivel, area, titulo, tipo)
SELECT 'Especial','Ciencias Naturales','Tarjetas de animales y plantas del entorno sociocultural','material'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_recursos_didacticos WHERE nivel='Especial' AND area='Ciencias Naturales' AND titulo='Tarjetas de animales y plantas del entorno sociocultural');
INSERT INTO public.cat_recursos_didacticos (nivel, area, titulo, tipo)
SELECT 'Especial','Ciencias Naturales','Kit real de higiene para práctica de hábitos saludables','material'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_recursos_didacticos WHERE nivel='Especial' AND area='Ciencias Naturales' AND titulo='Kit real de higiene para práctica de hábitos saludables');
INSERT INTO public.cat_recursos_didacticos (nivel, area, titulo, tipo)
SELECT 'Especial','Ciencias Naturales','Muestras de materiales: madera, plástico, tela, metal','material'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_recursos_didacticos WHERE nivel='Especial' AND area='Ciencias Naturales' AND titulo='Muestras de materiales: madera, plástico, tela, metal');
INSERT INTO public.cat_recursos_didacticos (nivel, area, titulo, tipo)
SELECT 'Especial','Ciencias Naturales','Lupa y bandejas de observación de seres vivos','material'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_recursos_didacticos WHERE nivel='Especial' AND area='Ciencias Naturales' AND titulo='Lupa y bandejas de observación de seres vivos');
INSERT INTO public.cat_recursos_didacticos (nivel, area, titulo, tipo)
SELECT 'Especial','Ciencias Naturales','Plantas, semillas y agua del entorno para experimentar','recurso_natural'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_recursos_didacticos WHERE nivel='Especial' AND area='Ciencias Naturales' AND titulo='Plantas, semillas y agua del entorno para experimentar');
INSERT INTO public.cat_recursos_didacticos (nivel, area, titulo, tipo)
SELECT 'Especial','Ciencias Naturales','Contenedores rotulados para clasificar residuos','material'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_recursos_didacticos WHERE nivel='Especial' AND area='Ciencias Naturales' AND titulo='Contenedores rotulados para clasificar residuos');
INSERT INTO public.cat_recursos_didacticos (nivel, area, titulo, tipo)
SELECT 'Especial','Ciencias Naturales','Lotería de alimentos saludables y no saludables','juego'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_recursos_didacticos WHERE nivel='Especial' AND area='Ciencias Naturales' AND titulo='Lotería de alimentos saludables y no saludables');
INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido)
SELECT 'Especial','Ciencias Naturales','SER','Muestra curiosidad y respeto por los seres vivos y los cambios del mundo natural','actitudinal'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE nivel='Especial' AND area='Ciencias Naturales' AND texto='Muestra curiosidad y respeto por los seres vivos y los cambios del mundo natural');
INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido)
SELECT 'Especial','Ciencias Naturales','SER','Practica actitudes de cuidado de la Madre Tierra separando residuos y cuidando las plantas','actitudinal'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE nivel='Especial' AND area='Ciencias Naturales' AND texto='Practica actitudes de cuidado de la Madre Tierra separando residuos y cuidando las plantas');
INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido)
SELECT 'Especial','Ciencias Naturales','SABER','Reconoce las partes de su cuerpo y sus funciones con apoyo de láminas','conceptual'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE nivel='Especial' AND area='Ciencias Naturales' AND texto='Reconoce las partes de su cuerpo y sus funciones con apoyo de láminas');
INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido)
SELECT 'Especial','Ciencias Naturales','SABER','Identifica animales y plantas de su entorno y el ambiente en el que viven','conceptual'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE nivel='Especial' AND area='Ciencias Naturales' AND texto='Identifica animales y plantas de su entorno y el ambiente en el que viven');
INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido)
SELECT 'Especial','Ciencias Naturales','SABER','Distingue hábitos saludables de higiene y alimentación y situaciones de riesgo','conceptual'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE nivel='Especial' AND area='Ciencias Naturales' AND texto='Distingue hábitos saludables de higiene y alimentación y situaciones de riesgo');
INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido)
SELECT 'Especial','Ciencias Naturales','HACER','Practica hábitos de higiene y cuidado de la salud en situaciones reales con apoyo graduado','procedimental'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE nivel='Especial' AND area='Ciencias Naturales' AND texto='Practica hábitos de higiene y cuidado de la salud en situaciones reales con apoyo graduado');
INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido)
SELECT 'Especial','Ciencias Naturales','HACER','Observa, describe y clasifica seres vivos y materiales usando dibujos, tarjetas o palabras','procedimental'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE nivel='Especial' AND area='Ciencias Naturales' AND texto='Observa, describe y clasifica seres vivos y materiales usando dibujos, tarjetas o palabras');
INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido)
SELECT 'Especial','Ciencias Naturales','HACER','Selecciona y recicla residuos en los contenedores correspondientes con apoyo visual','procedimental'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE nivel='Especial' AND area='Ciencias Naturales' AND texto='Selecciona y recicla residuos en los contenedores correspondientes con apoyo visual');
INSERT INTO public.cat_recursos_didacticos (nivel, area, titulo, tipo)
SELECT 'Especial','Ciencias Sociales','Mapas simples del aula, el centro y el barrio','material'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_recursos_didacticos WHERE nivel='Especial' AND area='Ciencias Sociales' AND titulo='Mapas simples del aula, el centro y el barrio');
INSERT INTO public.cat_recursos_didacticos (nivel, area, titulo, tipo)
SELECT 'Especial','Ciencias Sociales','Fotografías de instituciones y servidores públicos','material'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_recursos_didacticos WHERE nivel='Especial' AND area='Ciencias Sociales' AND titulo='Fotografías de instituciones y servidores públicos');
INSERT INTO public.cat_recursos_didacticos (nivel, area, titulo, tipo)
SELECT 'Especial','Ciencias Sociales','Árbol genealógico ilustrado para armar','material'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_recursos_didacticos WHERE nivel='Especial' AND area='Ciencias Sociales' AND titulo='Árbol genealógico ilustrado para armar');
INSERT INTO public.cat_recursos_didacticos (nivel, area, titulo, tipo)
SELECT 'Especial','Ciencias Sociales','Tarjetas de oficios, trabajos y ocupaciones','material'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_recursos_didacticos WHERE nivel='Especial' AND area='Ciencias Sociales' AND titulo='Tarjetas de oficios, trabajos y ocupaciones');
INSERT INTO public.cat_recursos_didacticos (nivel, area, titulo, tipo)
SELECT 'Especial','Ciencias Sociales','Línea de tiempo con imágenes del pasado y el presente','material'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_recursos_didacticos WHERE nivel='Especial' AND area='Ciencias Sociales' AND titulo='Línea de tiempo con imágenes del pasado y el presente');
INSERT INTO public.cat_recursos_didacticos (nivel, area, titulo, tipo)
SELECT 'Especial','Ciencias Sociales','Juego del pasanaku y juegos de turnos','juego'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_recursos_didacticos WHERE nivel='Especial' AND area='Ciencias Sociales' AND titulo='Juego del pasanaku y juegos de turnos');
INSERT INTO public.cat_recursos_didacticos (nivel, area, titulo, tipo)
SELECT 'Especial','Ciencias Sociales','Documentales cortos sobre actividades productivas','digital'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_recursos_didacticos WHERE nivel='Especial' AND area='Ciencias Sociales' AND titulo='Documentales cortos sobre actividades productivas');
INSERT INTO public.cat_recursos_didacticos (nivel, area, titulo, tipo)
SELECT 'Especial','Ciencias Sociales','Elementos culturales del contexto: tejidos, vestimenta, utensilios','recurso_natural'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_recursos_didacticos WHERE nivel='Especial' AND area='Ciencias Sociales' AND titulo='Elementos culturales del contexto: tejidos, vestimenta, utensilios');
INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido)
SELECT 'Especial','Ciencias Sociales','SER','Respeta las normas de convivencia del aula, la familia y la comunidad con apoyo de recordatorios visuales','actitudinal'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE nivel='Especial' AND area='Ciencias Sociales' AND texto='Respeta las normas de convivencia del aula, la familia y la comunidad con apoyo de recordatorios visuales');
INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido)
SELECT 'Especial','Ciencias Sociales','SER','Valora su historia personal y familiar y las costumbres de su comunidad','actitudinal'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE nivel='Especial' AND area='Ciencias Sociales' AND texto='Valora su historia personal y familiar y las costumbres de su comunidad');
INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido)
SELECT 'Especial','Ciencias Sociales','SABER','Reconoce instituciones y servicios de su comunidad y su utilidad para la vida común','conceptual'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE nivel='Especial' AND area='Ciencias Sociales' AND texto='Reconoce instituciones y servicios de su comunidad y su utilidad para la vida común');
INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido)
SELECT 'Especial','Ciencias Sociales','SABER','Identifica a los miembros de su familia y momentos de su historia personal con apoyo del árbol genealógico','conceptual'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE nivel='Especial' AND area='Ciencias Sociales' AND texto='Identifica a los miembros de su familia y momentos de su historia personal con apoyo del árbol genealógico');
INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido)
SELECT 'Especial','Ciencias Sociales','SABER','Distingue costumbres del pasado y del presente y diferentes tipos de trabajo de su contexto','conceptual'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE nivel='Especial' AND area='Ciencias Sociales' AND texto='Distingue costumbres del pasado y del presente y diferentes tipos de trabajo de su contexto');
INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido)
SELECT 'Especial','Ciencias Sociales','HACER','Se ubica en espacios conocidos y participa en salidas y visitas siguiendo las normas con acompañamiento','procedimental'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE nivel='Especial' AND area='Ciencias Sociales' AND texto='Se ubica en espacios conocidos y participa en salidas y visitas siguiendo las normas con acompañamiento');
INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido)
SELECT 'Especial','Ciencias Sociales','HACER','Practica turnos, pedir la palabra y acuerdos en juegos y actividades comunitarias','procedimental'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE nivel='Especial' AND area='Ciencias Sociales' AND texto='Practica turnos, pedir la palabra y acuerdos en juegos y actividades comunitarias');
INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido)
SELECT 'Especial','Ciencias Sociales','HACER','Elabora su línea de tiempo o árbol genealógico con imágenes y apoyo del maestro','procedimental'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE nivel='Especial' AND area='Ciencias Sociales' AND texto='Elabora su línea de tiempo o árbol genealógico con imágenes y apoyo del maestro');
INSERT INTO public.cat_recursos_didacticos (nivel, area, titulo, tipo)
SELECT 'Especial','Educación Física y Deportiva','Pelotas de distintos tamaños, pesos y texturas','material'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_recursos_didacticos WHERE nivel='Especial' AND area='Educación Física y Deportiva' AND titulo='Pelotas de distintos tamaños, pesos y texturas');
INSERT INTO public.cat_recursos_didacticos (nivel, area, titulo, tipo)
SELECT 'Especial','Educación Física y Deportiva','Aros, conos y cuerdas para circuitos motores','material'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_recursos_didacticos WHERE nivel='Especial' AND area='Educación Física y Deportiva' AND titulo='Aros, conos y cuerdas para circuitos motores');
INSERT INTO public.cat_recursos_didacticos (nivel, area, titulo, tipo)
SELECT 'Especial','Educación Física y Deportiva','Colchonetas para arrastre, giros y control postural','material'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_recursos_didacticos WHERE nivel='Especial' AND area='Educación Física y Deportiva' AND titulo='Colchonetas para arrastre, giros y control postural');
INSERT INTO public.cat_recursos_didacticos (nivel, area, titulo, tipo)
SELECT 'Especial','Educación Física y Deportiva','Cintas y pañuelos para expresión corporal con música','material'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_recursos_didacticos WHERE nivel='Especial' AND area='Educación Física y Deportiva' AND titulo='Cintas y pañuelos para expresión corporal con música');
INSERT INTO public.cat_recursos_didacticos (nivel, area, titulo, tipo)
SELECT 'Especial','Educación Física y Deportiva','Juegos tradicionales reglados: tumbalatas, salta soga','juego'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_recursos_didacticos WHERE nivel='Especial' AND area='Educación Física y Deportiva' AND titulo='Juegos tradicionales reglados: tumbalatas, salta soga');
INSERT INTO public.cat_recursos_didacticos (nivel, area, titulo, tipo)
SELECT 'Especial','Educación Física y Deportiva','Tarjetas visuales de rutinas y posturas corporales','material'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_recursos_didacticos WHERE nivel='Especial' AND area='Educación Física y Deportiva' AND titulo='Tarjetas visuales de rutinas y posturas corporales');
INSERT INTO public.cat_recursos_didacticos (nivel, area, titulo, tipo)
SELECT 'Especial','Educación Física y Deportiva','Espacios naturales del entorno para caminatas y exploración','recurso_natural'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_recursos_didacticos WHERE nivel='Especial' AND area='Educación Física y Deportiva' AND titulo='Espacios naturales del entorno para caminatas y exploración');
INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido)
SELECT 'Especial','Educación Física y Deportiva','SER','Participa con entusiasmo en juegos motores y deportivos respetando reglas y turnos','actitudinal'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE nivel='Especial' AND area='Educación Física y Deportiva' AND texto='Participa con entusiasmo en juegos motores y deportivos respetando reglas y turnos');
INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido)
SELECT 'Especial','Educación Física y Deportiva','SER','Muestra actitudes de cooperación e integración con sus compañeros en el juego grupal','actitudinal'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE nivel='Especial' AND area='Educación Física y Deportiva' AND texto='Muestra actitudes de cooperación e integración con sus compañeros en el juego grupal');
INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido)
SELECT 'Especial','Educación Física y Deportiva','SABER','Reconoce las partes de su cuerpo y posturas básicas en las rutinas de movimiento','conceptual'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE nivel='Especial' AND area='Educación Física y Deportiva' AND texto='Reconoce las partes de su cuerpo y posturas básicas en las rutinas de movimiento');
INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido)
SELECT 'Especial','Educación Física y Deportiva','SABER','Identifica nociones espaciales y temporales en los desplazamientos: dentro-fuera, rápido-lento','conceptual'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE nivel='Especial' AND area='Educación Física y Deportiva' AND texto='Identifica nociones espaciales y temporales en los desplazamientos: dentro-fuera, rápido-lento');
INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido)
SELECT 'Especial','Educación Física y Deportiva','SABER','Comprende reglas simples de juegos sociomotores y deportivos con apoyo visual o modelado','conceptual'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE nivel='Especial' AND area='Educación Física y Deportiva' AND texto='Comprende reglas simples de juegos sociomotores y deportivos con apoyo visual o modelado');
INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido)
SELECT 'Especial','Educación Física y Deportiva','HACER','Realiza rutinas de coordinación motora gruesa y fina con apoyos y adaptaciones según sus posibilidades','procedimental'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE nivel='Especial' AND area='Educación Física y Deportiva' AND texto='Realiza rutinas de coordinación motora gruesa y fina con apoyos y adaptaciones según sus posibilidades');
INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido)
SELECT 'Especial','Educación Física y Deportiva','HACER','Coordina sus movimientos con los de otros en juegos y rondas grupales','procedimental'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE nivel='Especial' AND area='Educación Física y Deportiva' AND texto='Coordina sus movimientos con los de otros en juegos y rondas grupales');
INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido)
SELECT 'Especial','Educación Física y Deportiva','HACER','Se desplaza en espacios naturales y urbanos sorteando obstáculos con seguridad y acompañamiento graduado','procedimental'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE nivel='Especial' AND area='Educación Física y Deportiva' AND texto='Se desplaza en espacios naturales y urbanos sorteando obstáculos con seguridad y acompañamiento graduado');
INSERT INTO public.cat_recursos_didacticos (nivel, area, titulo, tipo)
SELECT 'Especial','Educación Plástica y Orientación Vocacional','Témperas, pinturas de dedos y pinceles gruesos','material'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_recursos_didacticos WHERE nivel='Especial' AND area='Educación Plástica y Orientación Vocacional' AND titulo='Témperas, pinturas de dedos y pinceles gruesos');
INSERT INTO public.cat_recursos_didacticos (nivel, area, titulo, tipo)
SELECT 'Especial','Educación Plástica y Orientación Vocacional','Plastilina y masas para modelado','material'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_recursos_didacticos WHERE nivel='Especial' AND area='Educación Plástica y Orientación Vocacional' AND titulo='Plastilina y masas para modelado');
INSERT INTO public.cat_recursos_didacticos (nivel, area, titulo, tipo)
SELECT 'Especial','Educación Plástica y Orientación Vocacional','Papeles de colores, revistas y goma para collage','material'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_recursos_didacticos WHERE nivel='Especial' AND area='Educación Plástica y Orientación Vocacional' AND titulo='Papeles de colores, revistas y goma para collage');
INSERT INTO public.cat_recursos_didacticos (nivel, area, titulo, tipo)
SELECT 'Especial','Educación Plástica y Orientación Vocacional','Tijeras adaptadas y punzones con base de apoyo','material'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_recursos_didacticos WHERE nivel='Especial' AND area='Educación Plástica y Orientación Vocacional' AND titulo='Tijeras adaptadas y punzones con base de apoyo');
INSERT INTO public.cat_recursos_didacticos (nivel, area, titulo, tipo)
SELECT 'Especial','Educación Plástica y Orientación Vocacional','Arcilla, hojas, semillas y tierra del entorno para crear','recurso_natural'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_recursos_didacticos WHERE nivel='Especial' AND area='Educación Plástica y Orientación Vocacional' AND titulo='Arcilla, hojas, semillas y tierra del entorno para crear');
INSERT INTO public.cat_recursos_didacticos (nivel, area, titulo, tipo)
SELECT 'Especial','Educación Plástica y Orientación Vocacional','Láminas de oficios y actividades productivas del contexto','material'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_recursos_didacticos WHERE nivel='Especial' AND area='Educación Plástica y Orientación Vocacional' AND titulo='Láminas de oficios y actividades productivas del contexto');
INSERT INTO public.cat_recursos_didacticos (nivel, area, titulo, tipo)
SELECT 'Especial','Educación Plástica y Orientación Vocacional','Juego de taller: herramientas seguras de rol productivo','juego'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_recursos_didacticos WHERE nivel='Especial' AND area='Educación Plástica y Orientación Vocacional' AND titulo='Juego de taller: herramientas seguras de rol productivo');
INSERT INTO public.cat_recursos_didacticos (nivel, area, titulo, tipo)
SELECT 'Especial','Educación Plástica y Orientación Vocacional','Cámara o tableta sencilla para memoria fotográfica de salidas','digital'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_recursos_didacticos WHERE nivel='Especial' AND area='Educación Plástica y Orientación Vocacional' AND titulo='Cámara o tableta sencilla para memoria fotográfica de salidas');
INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido)
SELECT 'Especial','Educación Plástica y Orientación Vocacional','SER','Disfruta y valora sus producciones plásticas y las de sus compañeros','actitudinal'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE nivel='Especial' AND area='Educación Plástica y Orientación Vocacional' AND texto='Disfruta y valora sus producciones plásticas y las de sus compañeros');
INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido)
SELECT 'Especial','Educación Plástica y Orientación Vocacional','SER','Muestra interés por los oficios y actividades productivas de su comunidad','actitudinal'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE nivel='Especial' AND area='Educación Plástica y Orientación Vocacional' AND texto='Muestra interés por los oficios y actividades productivas de su comunidad');
INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido)
SELECT 'Especial','Educación Plástica y Orientación Vocacional','SABER','Reconoce nociones espaciales en la imagen: grande-pequeño, cerca-lejos, lleno-vacío','conceptual'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE nivel='Especial' AND area='Educación Plástica y Orientación Vocacional' AND texto='Reconoce nociones espaciales en la imagen: grande-pequeño, cerca-lejos, lleno-vacío');
INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido)
SELECT 'Especial','Educación Plástica y Orientación Vocacional','SABER','Identifica figuras, formas y colores en imágenes de su cultura y su entorno','conceptual'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE nivel='Especial' AND area='Educación Plástica y Orientación Vocacional' AND texto='Identifica figuras, formas y colores en imágenes de su cultura y su entorno');
INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido)
SELECT 'Especial','Educación Plástica y Orientación Vocacional','SABER','Reconoce distintos trabajos y ocupaciones vinculados a sus intereses con apoyo de láminas','conceptual'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE nivel='Especial' AND area='Educación Plástica y Orientación Vocacional' AND texto='Reconoce distintos trabajos y ocupaciones vinculados a sus intereses con apoyo de láminas');
INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido)
SELECT 'Especial','Educación Plástica y Orientación Vocacional','HACER','Produce dibujos, pinturas, modelados y collages usando diversos recursos con apoyo graduado','procedimental'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE nivel='Especial' AND area='Educación Plástica y Orientación Vocacional' AND texto='Produce dibujos, pinturas, modelados y collages usando diversos recursos con apoyo graduado');
INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido)
SELECT 'Especial','Educación Plástica y Orientación Vocacional','HACER','Representa gráficamente su ambiente, su gente y sus salidas comunitarias','procedimental'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE nivel='Especial' AND area='Educación Plástica y Orientación Vocacional' AND texto='Representa gráficamente su ambiente, su gente y sus salidas comunitarias');
INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido)
SELECT 'Especial','Educación Plástica y Orientación Vocacional','HACER','Participa en tareas sencillas de rol productivo manejando herramientas seguras con acompañamiento','procedimental'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE nivel='Especial' AND area='Educación Plástica y Orientación Vocacional' AND texto='Participa en tareas sencillas de rol productivo manejando herramientas seguras con acompañamiento');
INSERT INTO public.cat_recursos_didacticos (nivel, area, titulo, tipo)
SELECT 'Especial','Educación Musical','Instrumentos de percusión accesibles: tambor, maracas, toc-toc','material'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_recursos_didacticos WHERE nivel='Especial' AND area='Educación Musical' AND titulo='Instrumentos de percusión accesibles: tambor, maracas, toc-toc');
INSERT INTO public.cat_recursos_didacticos (nivel, area, titulo, tipo)
SELECT 'Especial','Educación Musical','Material de desecho para crear instrumentos: botellas, cajas, hilos','material'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_recursos_didacticos WHERE nivel='Especial' AND area='Educación Musical' AND titulo='Material de desecho para crear instrumentos: botellas, cajas, hilos');
INSERT INTO public.cat_recursos_didacticos (nivel, area, titulo, tipo)
SELECT 'Especial','Educación Musical','Cascabeles y pulseras sonoras para marcar el ritmo','material'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_recursos_didacticos WHERE nivel='Especial' AND area='Educación Musical' AND titulo='Cascabeles y pulseras sonoras para marcar el ritmo');
INSERT INTO public.cat_recursos_didacticos (nivel, area, titulo, tipo)
SELECT 'Especial','Educación Musical','Láminas de instrumentos de viento, cuerda y percusión','material'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_recursos_didacticos WHERE nivel='Especial' AND area='Educación Musical' AND titulo='Láminas de instrumentos de viento, cuerda y percusión');
INSERT INTO public.cat_recursos_didacticos (nivel, area, titulo, tipo)
SELECT 'Especial','Educación Musical','Grabaciones de música del contexto intra e intercultural','digital'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_recursos_didacticos WHERE nivel='Especial' AND area='Educación Musical' AND titulo='Grabaciones de música del contexto intra e intercultural');
INSERT INTO public.cat_recursos_didacticos (nivel, area, titulo, tipo)
SELECT 'Especial','Educación Musical','Juego de adivinar sonidos con fuentes sonoras ocultas','juego'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_recursos_didacticos WHERE nivel='Especial' AND area='Educación Musical' AND titulo='Juego de adivinar sonidos con fuentes sonoras ocultas');
INSERT INTO public.cat_recursos_didacticos (nivel, area, titulo, tipo)
SELECT 'Especial','Educación Musical','Fuentes sonoras naturales del entorno: agua, viento, aves','recurso_natural'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_recursos_didacticos WHERE nivel='Especial' AND area='Educación Musical' AND titulo='Fuentes sonoras naturales del entorno: agua, viento, aves');
INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido)
SELECT 'Especial','Educación Musical','SER','Disfruta de la música de su cultura y de otras culturas mostrando respeto por las realizaciones propias y ajenas','actitudinal'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE nivel='Especial' AND area='Educación Musical' AND texto='Disfruta de la música de su cultura y de otras culturas mostrando respeto por las realizaciones propias y ajenas');
INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido)
SELECT 'Especial','Educación Musical','SER','Participa con agrado en prácticas musicales grupales esperando su turno','actitudinal'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE nivel='Especial' AND area='Educación Musical' AND texto='Participa con agrado en prácticas musicales grupales esperando su turno');
INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido)
SELECT 'Especial','Educación Musical','SABER','Reconoce instrumentos de viento, cuerda y percusión de su cultura con apoyo de láminas y audios','conceptual'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE nivel='Especial' AND area='Educación Musical' AND texto='Reconoce instrumentos de viento, cuerda y percusión de su cultura con apoyo de láminas y audios');
INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido)
SELECT 'Especial','Educación Musical','SABER','Identifica fuentes sonoras del entorno natural y social','conceptual'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE nivel='Especial' AND area='Educación Musical' AND texto='Identifica fuentes sonoras del entorno natural y social');
INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido)
SELECT 'Especial','Educación Musical','SABER','Distingue sonidos por su intensidad, duración y procedencia en juegos de escucha','conceptual'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE nivel='Especial' AND area='Educación Musical' AND texto='Distingue sonidos por su intensidad, duración y procedencia en juegos de escucha');
INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido)
SELECT 'Especial','Educación Musical','HACER','Produce sonidos y ritmos con la voz, el cuerpo e instrumentos accesibles según sus posibilidades','procedimental'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE nivel='Especial' AND area='Educación Musical' AND texto='Produce sonidos y ritmos con la voz, el cuerpo e instrumentos accesibles según sus posibilidades');
INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido)
SELECT 'Especial','Educación Musical','HACER','Construye instrumentos sencillos con material de desecho con apoyo del maestro','procedimental'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE nivel='Especial' AND area='Educación Musical' AND texto='Construye instrumentos sencillos con material de desecho con apoyo del maestro');
INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido)
SELECT 'Especial','Educación Musical','HACER','Ejecuta el instrumento de su predilección en prácticas individuales y grupales con apoyo graduado','procedimental'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE nivel='Especial' AND area='Educación Musical' AND texto='Ejecuta el instrumento de su predilección en prácticas individuales y grupales con apoyo graduado');
INSERT INTO public.cat_recursos_didacticos (nivel, area, titulo, tipo)
SELECT 'Especial','Valores, Espiritualidad y Religiones','Tarjetas ilustradas de valores sociocomunitarios','material'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_recursos_didacticos WHERE nivel='Especial' AND area='Valores, Espiritualidad y Religiones' AND titulo='Tarjetas ilustradas de valores sociocomunitarios');
INSERT INTO public.cat_recursos_didacticos (nivel, area, titulo, tipo)
SELECT 'Especial','Valores, Espiritualidad y Religiones','Cuentos con imágenes sobre respeto, reciprocidad y ayuda','material'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_recursos_didacticos WHERE nivel='Especial' AND area='Valores, Espiritualidad y Religiones' AND titulo='Cuentos con imágenes sobre respeto, reciprocidad y ayuda');
INSERT INTO public.cat_recursos_didacticos (nivel, area, titulo, tipo)
SELECT 'Especial','Valores, Espiritualidad y Religiones','Calendario ilustrado de festividades y celebraciones del contexto','material'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_recursos_didacticos WHERE nivel='Especial' AND area='Valores, Espiritualidad y Religiones' AND titulo='Calendario ilustrado de festividades y celebraciones del contexto');
INSERT INTO public.cat_recursos_didacticos (nivel, area, titulo, tipo)
SELECT 'Especial','Valores, Espiritualidad y Religiones','Títeres para dramatizar situaciones de convivencia','juego'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_recursos_didacticos WHERE nivel='Especial' AND area='Valores, Espiritualidad y Religiones' AND titulo='Títeres para dramatizar situaciones de convivencia');
INSERT INTO public.cat_recursos_didacticos (nivel, area, titulo, tipo)
SELECT 'Especial','Valores, Espiritualidad y Religiones','Panel de emociones y caja de la gratitud','material'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_recursos_didacticos WHERE nivel='Especial' AND area='Valores, Espiritualidad y Religiones' AND titulo='Panel de emociones y caja de la gratitud');
INSERT INTO public.cat_recursos_didacticos (nivel, area, titulo, tipo)
SELECT 'Especial','Valores, Espiritualidad y Religiones','Juego cooperativo de turnos y jerarquía rotativa','juego'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_recursos_didacticos WHERE nivel='Especial' AND area='Valores, Espiritualidad y Religiones' AND titulo='Juego cooperativo de turnos y jerarquía rotativa');
INSERT INTO public.cat_recursos_didacticos (nivel, area, titulo, tipo)
SELECT 'Especial','Valores, Espiritualidad y Religiones','Alimentos y elementos naturales para el apthapi comunitario','recurso_natural'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_recursos_didacticos WHERE nivel='Especial' AND area='Valores, Espiritualidad y Religiones' AND titulo='Alimentos y elementos naturales para el apthapi comunitario');
INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido)
SELECT 'Especial','Valores, Espiritualidad y Religiones','SER','Practica valores de respeto mutuo, reciprocidad y complementariedad en la convivencia diaria','actitudinal'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE nivel='Especial' AND area='Valores, Espiritualidad y Religiones' AND texto='Practica valores de respeto mutuo, reciprocidad y complementariedad en la convivencia diaria');
INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido)
SELECT 'Especial','Valores, Espiritualidad y Religiones','SER','Muestra actitudes de gratitud, ayuda y confianza hacia sus compañeros y su familia','actitudinal'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE nivel='Especial' AND area='Valores, Espiritualidad y Religiones' AND texto='Muestra actitudes de gratitud, ayuda y confianza hacia sus compañeros y su familia');
INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido)
SELECT 'Especial','Valores, Espiritualidad y Religiones','SABER','Reconoce valores sociocomunitarios en cuentos e imágenes con apoyo del maestro','conceptual'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE nivel='Especial' AND area='Valores, Espiritualidad y Religiones' AND texto='Reconoce valores sociocomunitarios en cuentos e imágenes con apoyo del maestro');
INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido)
SELECT 'Especial','Valores, Espiritualidad y Religiones','SABER','Identifica festividades y celebraciones espirituales de su comunidad y su significado','conceptual'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE nivel='Especial' AND area='Valores, Espiritualidad y Religiones' AND texto='Identifica festividades y celebraciones espirituales de su comunidad y su significado');
INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido)
SELECT 'Especial','Valores, Espiritualidad y Religiones','SABER','Comprende la importancia de compartir y de cumplir acuerdos en la vida comunitaria','conceptual'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE nivel='Especial' AND area='Valores, Espiritualidad y Religiones' AND texto='Comprende la importancia de compartir y de cumplir acuerdos en la vida comunitaria');
INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido)
SELECT 'Especial','Valores, Espiritualidad y Religiones','HACER','Participa en actividades de compartimiento comunitario como el apthapi aportando según sus posibilidades','procedimental'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE nivel='Especial' AND area='Valores, Espiritualidad y Religiones' AND texto='Participa en actividades de compartimiento comunitario como el apthapi aportando según sus posibilidades');
INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido)
SELECT 'Especial','Valores, Espiritualidad y Religiones','HACER','Dramatiza situaciones de convivencia aplicando valores con apoyo de títeres e imágenes','procedimental'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE nivel='Especial' AND area='Valores, Espiritualidad y Religiones' AND texto='Dramatiza situaciones de convivencia aplicando valores con apoyo de títeres e imágenes');
INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido)
SELECT 'Especial','Valores, Espiritualidad y Religiones','HACER','Expresa emociones y gestos de gratitud en el panel de emociones y la caja de la gratitud','procedimental'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE nivel='Especial' AND area='Valores, Espiritualidad y Religiones' AND texto='Expresa emociones y gestos de gratitud en el panel de emociones y la caja de la gratitud');
