-- Textiles y Confecciones · Paso 1 · numerar el desglose
-- Receta: docs/RUTA-CARRERA-BTH.md
--
-- POR QUÉ ESTA CARRERA: es la segunda más usada de BTH (3 PDC) y ya tiene sus
-- 9 objetivos y 3 perfiles. Ninguno de sus 23 módulos estaba numerado, así que
-- `temasDeModulo` no abría ninguno y el maestro veía 2 o 4 opciones —los
-- módulos— para llenar 4 semanas.
--
-- CRITERIO (el de la receta, sin inventar nada):
--  · Los enunciados son los oficiales, uno por uno. No se añade ni se quita.
--  · Se SEPARA lo que el PDF pegó en una sola viñeta: «Chalinas Guantes
--    Ponchos» son tres enunciados, no uno; «Los primeros auxilios Principios
--    básicos… Reconocimiento de signos vitales… Material y locales…» son cuatro.
--  · Segundo nivel SÓLO donde el documento subordina —los guiones del original,
--    y las viñetas que sólo tienen sentido colgando de la anterior—. En PRE
--    TRATAMIENTO TEXTIL, «Productos químicos y auxiliares empleados» y
--    «Variables a controlar…» aparecen DOS VECES idénticas: no es un duplicado,
--    son las subordinadas del descrudado y las del lavado de fibras proteicas.
--  · Se corrigen erratas ortográficas evidentes del original —«Maquina recta»,
--    «de la máquinas», «Diferente tipos fundas», «sabanas», «Diseño grafico»,
--    «Ilustrator»—, porque esto se imprime en un documento que la maestra firma.
--    Los enunciados en sí no se tocan: «Descruce y blanqueo químico» se queda
--    como está aunque el término del oficio sea «descrude», porque el PDF lo
--    escribe así en sus dos apariciones (págs. 68 y 147). Comprobado.
--
-- Comprobado: ninguna celda (grado × trimestre) queda por debajo de 4 temas.

-- ── 4° año ──────────────────────────────────────────────────────────────────
update cat_contenidos set descripcion = '• 1. Normas de seguridad industrial; ISO 45001
• 2. Normas técnicas para ambientes de trabajo
• 3. Indumentaria e implementos de seguridad y bioseguridad
• 3.1. Equipos de protección personal
• 3.2. Protectores corporales y de extremidades
• 4. Señalización de seguridad industrial
• 5. Código de colores de seguridad industrial'
 where nivel='BTH' and area='Textiles y Confecciones' and titulo='SEGURIDAD Y SALUD OCUPACIONAL';

update cat_contenidos set descripcion = '• 1. Los primeros auxilios
• 2. Principios básicos y normas de actuación en primeros auxilios
• 3. Reconocimiento de signos vitales y reanimación
• 4. Material y locales de primeros auxilios
• 5. Tipos de riesgos'
 where nivel='BTH' and area='Textiles y Confecciones' and titulo='PRIMEROS AUXILIOS';

update cat_contenidos set descripcion = '• 1. Derecho al trabajo y al empleo
• 2. Ley General del Trabajo
• 3. Responsabilidades y derechos del trabajador y empleador'
 where nivel='BTH' and area='Textiles y Confecciones' and titulo='DERECHO LABORAL';

update cat_contenidos set descripcion = '• 1. Sistemas de gestión ambiental ISO 14001
• 2. Consumo y uso responsable de los recursos naturales
• 3. Manejo eficiente del agua
• 4. Ahorro de energía
• 5. Manejo de residuos sólidos y líquidos
• 6. Aplicación de políticas ambientales acústicas, visuales y respiratorias
• 7. Análisis de la contaminación del medioambiente
• 8. Empresas que cumplen con la ISO 14001 en Bolivia'
 where nivel='BTH' and area='Textiles y Confecciones' and titulo='SISTEMAS DE GESTIÓN AMBIENTAL ISO 14001';

update cat_contenidos set descripcion = '• 1. Tipos de máquinas
• 2. Herramientas, materiales y accesorios'
 where nivel='BTH' and area='Textiles y Confecciones'
   and titulo='HERRAMIENTAS, EQUIPOS Y MÁQUINAS EN INDUSTRIA TEXTIL Y CONFECCIÓN';

update cat_contenidos set descripcion = '• 1. Definición de hilatura
• 2. Clasificación de fibras por su origen
• 3. Proceso de hilatura
• 4. Tipos de teñido
• 5. Clasificación de tejidos (tejido punto, tejido plano y no tejido)'
 where nivel='BTH' and area='Textiles y Confecciones' and titulo='INTRODUCCIÓN A LA INDUSTRIA TEXTIL';

update cat_contenidos set descripcion = '• 1. Máquina recta
• 2. Overlock, elastiquera, collareta, ojaladora
• 3. Nomenclatura de máquinas industriales
• 4. Enhebrado de las máquinas industriales
• 5. Regulación y tensión de hilos'
 where nivel='BTH' and area='Textiles y Confecciones' and titulo='OPERATIVIDAD DE MÁQUINAS INDUSTRIALES';

update cat_contenidos set descripcion = '• 1. Types of machines and equipments
• 2. Specific information (equipments and machines)
• 3. Maintenance and procedures
• 4. Special vocabulary
• 5. Exercises and activities
• 6. Technical worksheets
• 7. Technical processes'
 where nivel='BTH' and area='Textiles y Confecciones' and titulo='INGLÉS TÉCNICO MACHINES AND EQUIPMENTS';

update cat_contenidos set descripcion = '• 1. Técnicas de costura
• 2. Almohadas
• 3. Cortinas
• 4. Diferentes tipos de fundas
• 5. Juego de sábanas'
 where nivel='BTH' and area='Textiles y Confecciones' and titulo='CONFECCIÓN BÁSICA DE PRENDAS';

update cat_contenidos set descripcion = '• 1. Chalinas
• 2. Guantes
• 3. Ponchos'
 where nivel='BTH' and area='Textiles y Confecciones' and titulo='ELABORACIÓN DE PRENDAS TEJIDAS';

-- ── 5° año ──────────────────────────────────────────────────────────────────
update cat_contenidos set descripcion = '• 1. Terminología textil
• 2. Proceso de la hilatura
• 3. Apertura, cardado, manuales, peinadora, mecheras y continuas de anillos
• 4. Clasificación de los telares artesanales: cuadrado, circular, vertical y triangular
• 5. Clasificación industriales: tejido plano, tejido punto y no tejidos
• 6. Introducción al acabado
• 7. Acabados mecánicos y químicos
• 8. Elaboración de prendas tejidas
• 9. Instrucción al acabado y embellecimiento de prendas'
 where nivel='BTH' and area='Textiles y Confecciones' and titulo='INTRODUCCIÓN TEXTIL';

update cat_contenidos set descripcion = '• 1. Proporcionalidad y porcentaje
• 1.1. Razones y proporciones
• 1.2. Magnitudes proporcionales
• 1.3. Regla de tres
• 1.4. Porcentaje
• 2. Determinación de costos unitarios y costos de producción
• 3. Determinación del punto de equilibrio
• 4. Manejo de costos con hojas de cálculo
• 5. Aplicaciones'
 where nivel='BTH' and area='Textiles y Confecciones' and titulo='MATEMÁTICA PARA LA INDUSTRIA DEL TEJIDO';

update cat_contenidos set descripcion = '• 1. Nomenclatura de las máquinas de confección
• 2. Calibración de las diferentes máquinas
• 3. Operatividad de las diferentes máquinas industriales y elaboración de prendas
• 4. Causas de posibles fallas
• 5. Mantenimiento preventivo y correctivo'
 where nivel='BTH' and area='Textiles y Confecciones'
   and titulo='OPERATIVIDAD DE MANTENIMIENTO DE MÁQUINAS INDUSTRIALES DE CONFECCIÓN';

update cat_contenidos set descripcion = '• 1. Procesadores de texto
• 2. Hojas de cálculo
• 3. Presentaciones multimedia
• 4. Aplicaciones de la ofimática'
 where nivel='BTH' and area='Textiles y Confecciones' and titulo='OFIMÁTICA APLICADA';

update cat_contenidos set descripcion = '• 1. Diseño de moda
• 2. Anatomía del cuerpo humano
• 3. Teoría de la moda
• 4. Teoría de luz y sombra
• 5. Técnicas para el diseño de colores
• 6. Nociones básicas
• 7. Diseño gráfico
• 8. Programa para bordado computarizado
• 9. Programa de patronaje
• 10. Programa para procesos textiles'
 where nivel='BTH' and area='Textiles y Confecciones' and titulo='DISEÑO DE MODAS Y SOFTWARE TEXTIL';

update cat_contenidos set descripcion = '• 1. Técnicas de laboratorio
• 2. Material de laboratorio
• 3. Medición correcta de los volúmenes
• 4. Técnicas de pipeteo
• 5. Análisis de fibra
• 6. Clasificación de las fibras
• 6.1. Fibras naturales
• 6.2. Fibras manufacturadas
• 7. Análisis de combustión
• 8. Análisis cualitativo'
 where nivel='BTH' and area='Textiles y Confecciones' and titulo='TÉCNICAS DE LABORATORIO Y ANÁLISIS DE FIBRAS';

update cat_contenidos set descripcion = '• 1. Creatividad e innovación
• 2. Emprendimiento
• 3. Cualidades de un emprendedor
• 4. Estudio de mercado
• 5. Modelo de negocio
• 6. Plan de negocio'
 where nivel='BTH' and area='Textiles y Confecciones' and titulo='CREATIVIDAD, INNOVACIÓN Y EMPRENDIMIENTO';

update cat_contenidos set descripcion = '• 1. Modalidades de graduación
• 1.1. Proyecto de Emprendimiento Productivo
• 1.2. Proyecto de Innovación
• 1.3. Práctica Laboral Comunitaria
• 2. Perfil de grado'
 where nivel='BTH' and area='Textiles y Confecciones'
   and titulo='MODALIDADES DE GRADUACIÓN EN EL BACHILLERATO TÉCNICO HUMANÍSTICO';

-- ── 6° año ──────────────────────────────────────────────────────────────────
update cat_contenidos set descripcion = '• 1. Introducción al pre tratamiento
• 2. Pre tratamiento para algodón
• 3. Pre tratamiento de la lana
• 4. Cálculos generales para el proceso de pre tratamiento
• 5. Descruce y blanqueo químico
• 5.1. Productos químicos y auxiliares empleados
• 5.2. Variables a controlar durante el proceso (temperatura, tiempo y pH)
• 6. Lavado de fibras proteicas
• 6.1. Productos químicos y auxiliares empleados
• 6.2. Variables a controlar durante el proceso (temperatura, tiempo y pH)'
 where nivel='BTH' and area='Textiles y Confecciones' and titulo='PRE TRATAMIENTO TEXTIL';

update cat_contenidos set descripcion = '• 1. Patronaje escalonado de prendas
• 2. Transformación de patrones de acuerdo al diseño, basado en las tendencias, temporadas y estilos
• 3. Software textil
• 3.1. Corel Draw
• 3.2. Wilcom
• 3.3. Virtual Fashion
• 3.4. Illustrator'
 where nivel='BTH' and area='Textiles y Confecciones' and titulo='PATRONAJE ESCALONADO Y SOFTWARE TEXTIL';

update cat_contenidos set descripcion = '• 1. Toma de medidas y revisión de tallas
• 2. Aplicación de patrones
• 3. Cortado y unión de las piezas
• 4. Proceso de acabado de la prenda
• 5. Control de calidad'
 where nivel='BTH' and area='Textiles y Confecciones' and titulo='CONFECCIÓN DE PRENDAS DE ACUERDO AL CONTEXTO';

update cat_contenidos set descripcion = '• 1. Tipos de punto
• 2. Puntos calados
• 3. Puntos tusch
• 4. Puntos con diseños
• 5. Tipos de guardas
• 5.1. Guardas simples
• 6. Tipos de cuellos y sisas
• 6.1. Cuello V, redondo, cuadrado y de fantasía
• 6.2. Sisa recta, ranglan, curva y fantasía
• 7. Elaboración de diferentes prendas tejidas de acuerdo al contexto'
 where nivel='BTH' and area='Textiles y Confecciones' and titulo='TEJIDO DE PUNTO';

update cat_contenidos set descripcion = '• 1. Ejecución de las modalidades de graduación
• 2. Defensa de grado'
 where nivel='BTH' and area='Textiles y Confecciones' and titulo='DEFENSA DE GRADO';
