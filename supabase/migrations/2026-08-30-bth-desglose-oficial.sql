-- Desglose oficial de los módulos de BTH que ya están en el catálogo.
--
-- Hasta ahora el maestro elegía un módulo de BTH y veía su título y nada más:
-- «SEGURIDAD Y SALUD OCUPACIONAL», sin saber qué contiene. El desglose sale de
-- los Planes y Programas del BTH 2023, extraído con
-- `scripts/contenidos-oficiales/extraer_bth.py`.
--
-- Sólo toca filas con la descripción VACÍA y con el título idéntico al oficial.
-- Las 165 que ya traían desarrollo redactado se quedan como están, y los módulos
-- cuyo título no coincide letra por letra tampoco se tocan: pueden ser otra
-- redacción del mismo contenido, y eso no se decide a ciegas.
UPDATE public.cat_contenidos AS c
   SET descripcion = v.descripcion
FROM (VALUES
  ('Mecánica Automotriz', '4°', 'SEGURIDAD OCUPACIONAL Y MEDIOAMBIENTE', '• 1. SEGURIDAD Y SALUD OCUPACIONAL
• 1.1. Normas de seguridad industrial; ISO 45001
• 1.2. Normas técnicas para ambientes de trabajo
• 1.3. Indumentaria e implementos de seguridad y bioseguridad
• 1.3.1. Equipos de protección personal
• 1.3.2. Protectores corporales y de extremidades
• 1.4. Señalización de seguridad industrial
• 1.5. Código de colores de seguridad industrial
• 2. PRIMEROS AUXILIOS
• 2.1. Los primeros auxilios
• 2.2. Principios básicos y normas de actuación en primeros auxilios
• 2.3. Reconocimiento de signos vitales y reanimación
• 2.4. Material y locales de primeros auxilios
• 2.5. Tipos de riesgos
• 3. DERECHO LABORAL
• 3.1. Derecho al trabajo y al empleo
• 3.2. Ley General del Trabajo
• 3.3. Responsabilidades y derechos del trabajador y empleador
• 4. SISTEMAS DE GESTIÓN AMBIENTAL ISO 14001
• 4.1. Sistemas de gestión ambiental ISO 14001
• 4.2. Consumo y uso responsable de los recursos naturales
• 4.3. Manejo eficiente del agua
• 4.4. Ahorro de energía
• 4.5. Manejo de residuos sólidos y líquidos
• 4.6. Aplicación de políticas ambientales acústicas, visuales y respiratorias
• 4.7. Análisis de la contaminación del medioambiente
• 4.8. Empresas que cumplen con la ISO 14001 en Bolivia'),
  ('Mecánica Automotriz', '4°', 'MOTORES A GASOLINA I', '• 1. INTRODUCCIÓN A LA MECÁNICA AUTOMOTRIZ.
• 1.1. La mecánica automotriz
• 1.2. Herramientas manuales
• 1.3. Materiales empleados en el taller y sus propiedades
• 1.4. La prensa descripción, características, clasificación y usos
• 2. HERRAMIENTAS DE USO AUTOMOTRIZ.
• 2.1. Llaves
• 2.2. Llaves según sus formas y medidas
• 2.3. Herramientas de desbaste
• 2.4. Herramientas de golpes
• 3. EQUIPOS AUXILIARES DEL TALLER
• 3.1. Taladros manuales-eléctricos, portátiles, descripción y uso.
• 3.2. Taladros de mesa o de pedestal
• 3.3. Descripción del esmeril: clasificación y usos
• 3.4. Desarrollo y evolución del automóvil
• 3.5. Clasificación de vehículos'),
  ('Mecánica Automotriz', '4°', 'CHAPERÍA Y SOLDADURA I', '• 1. SOLDADURA ELÉCTRICA
• 1.1. Tipos de máquina de soldadura eléctrica y accesorios
• 1.2. Equipos de protección personal
• 1.3. Descripción y clasificación de electrodos
• 1.4. Revestimiento y preparación de los materiales
• 1.5. Soldadura horizontal, vertical, sobre la cabeza
• 1.6. Uniones de Angulo interior y exterior, a tope en I, V y T
• 2. SOLDADURA OXIACETILÉNICA, GENERADORES DE ACETILENO
• 2.1. Historia y campo de aplicación de la soldadura oxiacetilénica
• 2.2. Concepto de fusión de los metales por la llama autógena
• 2.3. Obtención de gas y oxígeno
• 2.4. Procesos de generación de gas acetileno.
• 2.5. Clases de llamas
• 2.6. Precaución de seguridad
• 3. VÁLVULAS Y MANÓMETROS, ACCESORIOS DE OXIACETILENO
• 3.1 Manómetros para acetileno y oxígeno
• 3.2 Botellones de oxígeno y acetileno
• 3.3 Llaves de paso, lentes de protección, guantes, delantal ropa de trabajo
• 3.4 Clasificación de las boquillas y elección para diferentes trabajos'),
  ('Mecánica Automotriz', '4°', 'DIBUJO TÉCNICO AUTOMOTRIZ', '• 1. INTRODUCCIÓN
• 1.1. Planteamiento del programa, concepto de dibujo técnico
• 1.2. Características del dibujo técnico
• 1.3. Normas internacionales del dibujo técnico
• 1.4. Tamaño de hojas según normas DIN
• 1.5. Manejo de instrumentos de dibujo, construcciones geométricas
• 2. CALIGRAFÍA NORMALIZADA
• 2.1. Letras y números normalizados, estilos vertical e inclinado
• 2.2. Líneas de rotulación
• 2.3. Composición de rótulos
• 3. ESCALAS DE DIBUJO
• 3.1. Clases de escalas: natural, de ampliación y reducción
• 3.2. Determinación de escalas
• 3.3. Alcalímetro y su uso
• 3.4. Aplicaciones
• 4. DIMENSIONAMIENTO, SIGNOS Y ESPECIFICACIONES EN EL ACOTADO
• 4.1. Clases de cotas
• 4.2. Acotación de aristas rectas y oblicuas
• 4.3. Formas de acotado: en paralelo y en cadena
• 4.4. Acotación de diámetros, radios y cuadrados
• 4.5. Signos y símbolos en el acotado
• 5. PROYECCIÓN DIÉDRICA Y ORTOGONAL
• 5.1. Teoría de la proyección, los cuatro cuadrantes de monje (giros y abatimientos)
• 5.2. Proyección de un cuerpo norma americana
• 5.3. Proyección de un cuerpo norma europea
• 5.4. Proyecciones cónicas y cilíndricas
• 5.5. Representación de cuerpos tridimensionales en un plano, en el Sistema Internacional
• 5.6. Reglas de proyección'),
  ('Mecánica Automotriz', '4°', 'METROLOGÍA AUTOMOTRIZ I', '• 1. FUNDAMENTOS DE MECÁNICA DE BANCO
• 1.1. Concepto de taller de ajuste; áreas de trabajo
• 1.2. Herramientas manuales
• 1.3. Materiales empleados en el taller y sus propiedades
• 1.4. Tornillo de banco
• 1.5. Características clasificación y usos
• 1.6. Normas de seguridad y mantenimiento
• 2. FUNDAMENTOS DE LA METROLOGÍA
• 2.1. Conceptos e introducción
• 2.2. Clasificación y aplicación
• 2.3. Medidas, mediciones y técnicas para medir
• 3. SISTEMAS Y UNIDADES DE MEDIDAS
• 3.1. Concepto y clasificación de unidades
• 3.2. Sistemas Internacionales
• 3.3. Sistema Inglés
• 3.4. Tabla de equivalencias y conversiones
• 4. INSTRUMENTOS DE MEDICIÓN
• 4.1. Concepto de precisión, exactitud y errores de medición
• 4.2. Calibrador vernier
• 4.3. Tornillo micrómetro
• 4.4. Reloj comparador
• 4.5. Calibrador de láminas
• 4.6. Plastigage hilo plástico de tolerancias
• 4.7. Tacómetro
• 4.8. Manómetros
• 4.9. Vacuómetro
• 4.10. Multitester
• 5. CALIBRADOR VERNIER (PIE DE REY)
• 5.1. Nomenclatura
• 5.2. Tipos de calibradores: de altura, de profundidades y de interiores
• 5.3. Manejo correcto
• 5.4. Ejercicios de medición
• 5.5. Clases de precisión
• 5.5.1. Del sistema inglés
• 5.5.2. Del sistema internacional
• 5.6. Ejercicios de medición
• 5.7. Normas de uso y mantenimiento'),
  ('Mecánica Automotriz', '5°', 'METROLOGÍA AUTOMOTRIZ II', '• 1. EL MICRÓMETRO
• 1.1. Nomenclatura
• 1.2. Clasificación
• 1.3. Manejo correcto
• 1.4. Aspectos a considerar
• 1.5. Normas de uso y mantenimiento
• 1.6. Ejercicios de medición
• 2. INSTRUMENTOS DE MEDICIÓN CON INDICADORES DE CARÁTULA
• 2.1. Reloj comparador
• 2.2. Alexómetro
• 2.3. Manómetros de presión'),
  ('Mecánica Automotriz', '5°', 'MOTORES A GASOLINA II', '• 1. EL MOTOR Y SUS COMPONENTES
• 1.1. Clasificación de motores
• 1.2. Principios de funcionamiento
• 1.3. Elementos fijos
• 1.4. Elementos móviles
• 2. SISTEMA DE DISTRIBUCIÓN
• 2.1. Función y componentes de sistema de distribución
• 2.2. Tipos de distribución
• 2.3. Diagnóstico y mantenimiento
• 2.4. Detección de fallas y soluciones
• 3. SISTEMA DE LUBRICACIÓN
• 3.1. Función y componentes de sistema de lubricación
• 3.2. Tipos de lubricación
• 3.3. Clasificación de los lubricantes
• 3.4. Diagnóstico y mantenimiento
• 4. SISTEMA DE REFRIGERACIÓN DEL MOTOR
• 4.1. Función y componentes de sistemas de refrigeración del motor
• 4.2. Tipos de sistemas de refrigeración
• 4.3. Diagnóstico y mantenimiento
• 4.4. Detección de fallas y soluciones
• 5. SISTEMA DE ALIMENTACIÓN
• 5.1. Función y componentes del sistema de alimentación
• 5.2. Tipos de sistemas de alimentación
• 5.3. Diagnóstico y mantenimiento
• 5.4. Detección de fallas y soluciones
• 6. SISTEMA DE ENCENDIDO
• 6.1. Función y componentes sistema del sistema de encendido
• 6.2. Clasificación y tipos
• 6.3. Comprobación y diagnóstico
• 6.4. Detección de fallas y soluciones'),
  ('Mecánica Automotriz', '5°', 'ELECTRICIDAD AUTOMOTRIZ I', '• 1. FUNDAMENTOS DE ELECTRICIDAD
• 1.1. Concepto de electricidad
• 1.2. Electricidad estática y electricidad dinámica
• 1.3. Corriente eléctrica
• 1.4. Acciones causadas por la corriente eléctrica
• 1.5. Aislantes, conductores y semiconductores
• 1.6. Tabla del número y sección de los conductores según la intensidad
• 1.7. Empalme y unión soldada de cables conductores
• 2. MAGNITUDES ELÉCTRICAS E INSTRUMENTOS DE MEDICIÓN
• 2.1. Amperaje unidades de medida y sub múltiplos
• 2.2. Voltaje, unidades de medida y sub múltiplos
• 2.3. Resistencia eléctrica unidades de medida y sub múltiplos
• 2.4. Ley de Ohm
• 2.5. Ley de Potencia eléctrica
• 2.6. Uso del multímetro analógico y digital
• 3. SISTEMAS DE ARRANQUE
• 3.1. Función y componentes del sistema de sistemas de arranque
• 3.2. Tipos de motores de arranque
• 3.3. Circuito del sistema de arranque
• 3.4. Diagnóstico y mantenimiento.
• 4. SISTEMAS DE CARGA
• 4.1. Función
• 4.2. Componentes
• 4.3. Tipos de sistema de carga
• 4.4. Circuito de carga
• 4.5. Diagnóstico y mantenimiento
• 5. SISTEMAS DE ENCENDIDO
• 5.1. Función y componentes del sistema del sistema de encendido
• 5.2. Diagnóstico y mantenimiento'),
  ('Mecánica Automotriz', '5°', 'MATEMÁTICA AUTOMOTRIZ', '• 1. ARITMÉTICA Y GEOMETRÍA
• 1.1. Regla de tres simple y compuesta
• 1.2. Cálculo de área y volumen
• 1.3. Aplicaciones
• 2. CÁLCULOS EN EL MOTOR
• 2.1. Cálculo de la cilindrada
• 2.2. Cálculo de la cámara de compresión
• 2.3. Cálculo de la compresión y par Motor
• 3. CONSUMO
• 3.1. Consumo de combustible
• 3.2. Poder calorífico
• 4. CÁLCULO DE LONGITUDES
• 4.1. Sistema internacional de unidades de medida
• 4.2. Escalas, división de longitudes
• 4.3. Longitudes extendidas
• 4.4. Longitudes de muelles'),
  ('Mecánica Automotriz', '5°', 'FISICOQUÍMICA AUTOMOTRIZ', '• 2. INTRODUCCIÓN A LA MECÁNICA DE FLUIDOS
• 2.1. Hidrostática
• 2.2. Densidad
• 2.3. Presión
• 2.4. Empuje y principio de Arquímedes
• 2.5. La prensa hidráulica
• 2.6. Hidrodinámica conceptos, fórmulas y unidades
• 3. CALORIMETRÍA
• 3.1. Calor específico y mediciones de calor
• 3.2. Principio fundamental de la calorimetría
• 3.3. Aplicaciones de calorimetría en mecánica automotriz
• 4. TERMOMETRÍA
• 4.1. Temperaturas y energías
• 4.2. Escalas y mediciones de temperatura
• 4.3. Dilatación de los cuerpos
• 4.4. Aplicaciones de termometría en mecánica automotriz
• 5. QUÍMICA DEL PETRÓLEO
• 5.1. El petróleo y sus propiedades
• 5.2. Destilación del petróleo
• 5.3. Aplicaciones en la industria
• 6. PLÁSTICOS
• 6.1. Plásticos y su clasificación
• 6.2. Materiales termoplásticos
• 6.3. Materiales termofraguantes
• 6.4. Plásticos de celulosa, caseína, urea y fenol formaldehído'),
  ('Mecánica Automotriz', '5°', 'DESARROLLO DE LA CREATIVIDAD Y MIRADA EMPRESARIAL', '• 1. CREATIVIDAD, INNOVACIÓN EMPRENDEDURISMO
• 1.1. Creatividad e innovación
• 1.2. Emprendimiento
• 1.3. Cualidades de un emprendedor
• 1.4. Estudio de mercado
• 1.5. Modelo de negocio
• 1.6. Plan de negocio
• 1.7. De la idea a la acción
• 2. MODALIDADES DE GRADUACIÓN EN EL BACHILLERATO TÉCNICO HUMANÍSTICO
• 2.1. Modalidades de graduación
• 2.1.1. Proyecto de Emprendimiento Productivo
• 2.1.2. Proyecto de Innovación
• 2.1.3. Práctica Laboral Comunitaria
• 2.2. Perfil de grado'),
  ('Mecánica Automotriz', '6°', 'MOTORES A GASOLINA III', '• 1. DESGASTE Y AVERÍAS DEL MOTOR
• 1.1. Características de los motores gastados.
• 1.2. Medición de la compresión, diagnóstico de consumo de aceite
• 2. VERIFICACIÓN DE CULATAS
• 2.1. Concepto
• 2.2. Tolerancia
• 2.3. Verificación y reparación de válvulas, asientos y guías de válvulas
• 3. REEMPLAZO Y ARMADO DE PIEZAS DEL MOTOR
• 3.1. Reemplazo de piezas fijas y móviles del motor
• 3.2. Montaje de piezas fijas y móviles del motor
• 3.3. Ensamblado y torques
• 3.4. Sincronización de la distribución
• 3.5. Chequeo de válvulas
• 3.6. Diagnóstico y afinación del motor'),
  ('Mecánica Automotriz', '6°', 'TRANSMISIONES I SISTEMA DE DIRECCIÓN 1.', '• 1.1. Tipos de dirección
• 1.2. Mantenimiento
• 2. SISTEMA DE FRENOS
• 2.1. Tipos de frenos
• 2.2. Mantenimiento
• 3. SISTEMA DE SUSPENSIÓN
• 3.1. Tipos de suspensión
• 3.2. Mantenimiento'),
  ('Mecánica Automotriz', '6°', 'CHAPERÍA Y SOLDADURA II', '• 1. ABRASIVOS Y HERRAMIENTAS DE ACABADO
• 1.1. Herramientas manual y eléctrica para lijar
• 1.2. Tipos de masillas y fibras
• 1.3. Elementos contaminantes del medioambiente por las pinturas, fibras que se desprender
• 2. PINTADO Y AJUSTE DE ACABADO FINAL
• 2.1. Tipos de pinturas
• 2.2. Preparación de la carrocería antes de pintar
• 2.3. Determinación del tipo de pintura antigua
• 2.4. Herramientas de pintado con pistolas de alta y baja presión
• 2.5. Condiciones de pintado y movimiento de pasada de pintura
• 2.6. Acabado final con cera y pulimentos'),
  ('Mecánica Automotriz', '6°', 'ELECTRICIDAD AUTOMOTRIZ II', '• 1. TEORÍA BÁSICA DE CIRCUITOS ELÉCTRICOS
• 1.1. Circuitos eléctricos
• 1.2. Carga y consumidores
• 1.3. Caída de tensión o voltaje
• 1.4. Circuitos eléctricos automotrices
• 1.5. Cargas conectadas en serie, paralelo
• 1.6. Diagnóstico y mantenimiento
• 2. SISTEMA DE ALUMBRADO Y ACCESORIOS
• 2.1. Función y componentes sistema de alumbrado
• 2.2. Accesorios
• 2.3. Circuitos eléctricos
• 2.4. Circuitos de alumbrado y accesorios
• 2.5. Diagnóstico y mantenimiento
• 3. ESCÁNER PARA DETECTAR FALLAS DEL AUTOMÓVIL
• 3.1. Función del escáner
• 3.2. Manejo correcto del escáner
• 3.3. Precauciones y cuidados en el manejo'),
  ('Mecánica Automotriz', '6°', 'INTRODUCCIÓN A INYECCIONES A GASOLINA I Y GAS NATURAL VEHICULAR', '• 1. EVOLUCIÓN DE LA INYECCIÓN A GASOLINA
• 1.1. Ventajas de la inyección a gasolina
• 1.2. Clasificación
• 1.3. Cuidados y precauciones de un sistema de inyección a gasolina
• 2. SISTEMA DE ALIMENTACIÓN
• 2.1. Depósito de combustible
• 2.2. Bombas de combustible
• 2.3. Filtros de combustible
• 2.4. Inyector de arranque en frío
• 2.5. Regulador de presión
• 3. SISTEMA DE CONTROL ELECTRÓNICO
• 3.1. Unidad de control electrónico
• 3.2. Sensores
• 3.3. Actuadores
• 3.4. Diagnóstico
• 4. SISTEMA DE ALIMENTACIÓN DE GAS NATURAL PARA ALIMENTACIÓN VEHICULAR
• 4.1. Gas natural
• 4.2. Motores de combustión interna
• 4.3. Funcionamiento del sistema de carburadores y sistema de inyección
• 4.4. Componentes del sistema a gas natural vehicular (GNV)'),
  ('Mecánica Automotriz', '6°', 'INTRODUCCIÓN A MOTORES A DIESEL I', '• 1. PRINCIPIO DE TRABAJO DE LOS MOTORES DIÉSEL
• 1.1. Historia y evolución
• 1.2. Aplicación del motor diesel
• 1.3. Principios de operación del motor
• 2. CICLOS DE TRABAJO DEL MOTOR A DIÉSEL
• 2.1. El motor de 4 tiempos
• 2.2. Descripción del diagrama teórico y práctico
• 2.3. Diferencia entre los ciclos
• 3. COMPARACIÓN DE UN MOTOR OTTO Y DIÉSEL
• 3.1. Relación volumétrica
• 3.2. Combustibles
• 3.3. Encendido'),
  ('Mecánica Automotriz', '6°', 'TALLER DE MODALIDAD DE GRADUACIÓN', '• 1. DEFENSA DE GRADO
• 1.1. Ejecución de las modalidades de graduación
• 1.2. Defensa de grado'),
  ('Gastronomía', '4°', 'INOCUIDAD ALIMENTARIA, SEGURIDAD OCUPACIONAL Y MEDIO AMBIENTE', '• 1. SEGURIDAD Y SALUD OCUPACIONAL
• 1.1. Normas de seguridad industrial; ISO 45001
• 1.2. Manipulación de alimentos
• 1.3. Contaminación
• 1.3.1. Directa
• 1.3.2. Cruzada
• 1.4. Señalización de seguridad industrial
• 1.5. Código de colores de seguridad industrial
• 2. BUENAS PRÁCTICAS DE MANUFACTURA (BPM)
• 2.1. Infraestructura
• 2.2. Materias primas e insumos
• 2.3. Personal
• 2.4. Equipos
• 2.5. Servicios
• 2.6. Manejo de desechos
• 2.7. Control de plagas
• 2.8. Transporte
• 3. INFRAESTRUCTURA Y USO EFICIENTE DE ENERGÍAS
• 3.1. Instalaciones hidráulicas y sanitarias
• 3.2. Instalaciones de gas y su uso eficiente
• 3.3. Instalaciones eléctricas y su uso eficiente
• 3.4. Iluminación
• 3.5. Campanas
• 3.6. Extractores
• 4. PRIMEROS AUXILIOS
• 4.1. Los primeros auxilios
• 4.2. Principios básicos y normas de actuación en primeros auxilios
• 4.3. Reconocimiento de signos vitales y reanimación
• 4.4. Material y locales de primeros auxilios
• 4.5. Tipos de riesgos
• 5. DERECHO LABORAL
• 5.1. Derecho al trabajo y al empleo
• 5.2. Ley General del Trabajo
• 5.3. Responsabilidades y derechos del trabajador y empleador
• 6. SISTEMAS DE GESTIÓN AMBIENTAL ISO 14001
• 6.1. Sistemas de gestión ambiental ISO 14001
• 6.2. Consumo y uso responsable de los recursos naturales
• 6.3. Manejo eficiente del agua
• 6.4. Ahorro de energía
• 6.5. Manejo de residuos sólidos y líquidos
• 6.6. Aplicación de políticas ambientales acústicas, visuales y respiratorias
• 6.7. Análisis de la contaminación del medioambiente
• 6.8. Empresas que cumplen con la ISO 14001 en Bolivia'),
  ('Gastronomía', '4°', 'INFORMÁTICA APLICADA A LA GASTRONOMÍA', '• 1. OFIMÁTICA APLICADA
• 1.1. Procesadores de texto
• 1.2. Hojas de cálculo
• 1.3. Presentaciones multimedia
• 1.4. Aplicaciones de la ofimática aplicado a la gastronomía
• 2. MICROSOFT EXCEL APLICADO A LA GASTRONOMÍA
• 2.1. Fórmulas
• 2.2. Operadores aritméticos
• 2.3. Prioridad de los operadores
• 2.4. Fórmulas con funciones
• 2.5. Cálculo de ingredientes y cantidades con Excel
• 2.6. Elaboración de los gastos por mes
• 2.7. Documentos con Excel aplicados a la gastronomía
• 3. GRÁFICOS E IMÁGENES EN LA ELABORACIÓN DE MENÚS
• 3.1. Edición de gráficos utilizando aplicaciones
• 3.1.1. Publisher
• 3.1.2. Microsoft Paint
• 3.1.3. Corel Draw
• 3.1.4. Photoshop
• 1. FORMATO, VISTA E IMPRESIÓN DE PUBLICACIONES
• 1.1. Formato y estilo de una publicación
• 1.1.1. Márgenes orientación tamaño
• 1.1.2. Encabezado y pie de página
• 1.1.3. Bordes
• 1.1.4. Modificación de bordes
• 2. USO DE APLICACIONES AUDIO VISUALES Y DE EDICIÓN
• 2.1. Edición de fotografías e imágenes
• 2.2. Edición de videos
• 3. USO DE PLATAFORMAS VIRTUALES
• 3.1. Herramientas de almacenamiento en la nube
• 3.2. Herramientas de mensajería
• 3.3. Herramientas de trabajo colaborativo
• 3.4. Herramientas para video conferencias'),
  ('Gastronomía', '4°', 'NUTRICIÓN Y DIETÉTICA I', '• 1. ALIMENTACIÓN Y NUTRICIÓN
• 1.1. Concepto de nutrición
• 1.2. Concepto de alimentación
• 1.3. Clasificación de alimentos y nutrientes
• 2. MACRONUTRIENTES
• 2.1. Carbohidratos
• 2.2. Grasas
• 2.3. Proteínas
• 2.4. Funciones dentro el organismo
• 2.5. Necesidad diaria
• 2.6. Aplicación de los macronutrientes dentro la cocina'),
  ('Gastronomía', '4°', 'TÉCNICAS CULINARIAS E HISTORIA DE LA GASTRONOMÍA I', '• 1. HISTORIA DE LA GASTRONOMÍA Y TERMINOLOGÍA CULINARIA
• 1.1. Época antigua
• 1.2. Época media
• 1.3. Época contemporánea
• 1.4. Nuevas tendencias gastronómicas
• 1.5. Terminología culinaria
• 2. CLASIFICACIÓN DE LOS ALIMENTOS
• 1.3. Hortalizas
• 1.4. Tubérculos
• 1.5. Legumbres
• 1.6. Cereales
• 1.7. Frutas
• 3. CONDIMENTOS, ESPECIAS Y HIERBAS AROMÁTICAS
• 3.1. Origen y procedencia
• 3.2. Clasificación de los condimentos, especias y hierbas
• 3.3. Aplicación en la elaboración del producto'),
  ('Gastronomía', '5°', 'TÉCNICAS CULINARIAS E HISTORIA DE LA GASTRONOMÍA II', '• 1. CLASIFICACIÓN Y CORTES
• 1.1. Cortes en verduras, hortalizas y tubérculos
• 1.2. Cortes y limpieza de carnes
• 1.3. Clasificación y cortes en carnes
• 1.3.1. Cortes en bovinos
• 1.3.2. Cortes en porcinos
• 1.3.3. Cortes en ovinos
• 1.3.4. Cortes en aves
• 1.3.5. Pescados y mariscos
• 1.4. Cortes y limpieza de despojos y menudencias
• 2. TÉCNICAS Y MÉTODOS DE COCCIÓN
• 2.1. Métodos
• 2.1.1. Expansión y su técnica
• 2.1.2. Concentración y su técnica
• 2.1.3. Mixto y sus técnicas
• 3. ELABORACIÓN DE SALSAS MADRES Y DERIVADAS
• 3.1. Historia y origen de las salsas
• 3.2. Clasificación
• 3.3. Jugos: cárnicos (vacuno, aves, peces y mariscos) y vegetales
• 3.4. Roux
• 3.5. Salsas por reducción
• 3.6. Salsas por espesada
• 3.7. Salsas por emulsión
• 3.8. Salsas calientes
• 3.8.1. Salsa holandesa y bernaisse
• 3.9. Salsas frías
• 3.9.1. Salsa mayonesa
• 3.10. Mantequillas compuestas y aceites saborizados
• 4. ELABORACIÓN DE FONDOS GOURMET
• 4.1. Fondo moreno de res
• 4.2. Fondo blanco de ave
• 4.3. Fondos de gourmet
• 5. ELABORACIÓN DE GUARNICIONES SIMPLES Y COMPUESTAS
• 5.1. Ensaladas
• 5.2. Entremeses
• 5.3. Guarniciones con arroz
• 5.4. Guarniciones con pastas
• 5.5. Guarniciones con tubérculos
• 5.6. Guarniciones con hortalizas
• 5.7. Guarniciones mixtas'),
  ('Gastronomía', '5°', 'PROCEDIMIENTOS BÁSICOS DE REPOSTERÍA, PASTELERÍA Y PANADERÍA I', '• 1. HISTORIA DE LA PANADERÍA
• 1.1. Origen de la panadería
• 1.2. Renacimiento al siglo XIX
• 1.3. La revolución industrial
• 1.4. Época contemporánea
• 2. INFRAESTRUCTURA Y EQUIPAMIENTO
• 2.1. Ubicación de áreas de trabajo
• 2.2. Equipos de panificación
• 2.2.1. Hornos semi industriales
• 2.2.2. Cámaras fermentadoras
• 2.2.3. Cámaras de refrigeración
• 2.2.4. Cámaras frigoríficas
• 2.3. Utensilios y menaje de panadería'),
  ('Gastronomía', '5°', 'PROCEDIMIENTOS BÁSICOS DE REPOSTERÍA, PASTELERÍA Y PANADERÍA II', '• 1. ELABORACIONES BÁSICAS DE PANADERÍA
• 1.1. Masas basase de pan blanco
• 1.2. Masa base de panes integrales y dulces
• 1.3. Masas liquidas y semi líquidas
• 1.4. Masas estructuradas aireadas y quebradas
• 1.5. Empanadas y rollos
• 1.6. Galletas integrales, con sabores y bicolores
• 1.7. Alfajores
• 2. MASAS BATIDAS
• 2.1. Queque básico y sus variaciones
• 2.2. Brazo gitano
• 3. MASAS FRITAS
• 3.1. Donas
• 3.2. Tawa tawas
• 3.3. Buñuelos
• 3.4. Pastel de api
• 4. MASAS QUEBRADAS
• 4.1. Pie de limón, manzana y otros
• 4.2. Repostería nacional
• 4.3. Cuñapé
• 4.4. Roscas de maíz
• 4.5. Empanadas de maíz
• 5. MERENGUES Y MASAS MERENGADAS
• 5.1. Merengue italiano
• 5.2. Merengue francés
• 5.3. Merengue suizo'),
  ('Gastronomía', '5°', 'PROCEDIMIENTOS BÁSICOS DE REPOSTERÍA, PASTELERÍA Y PANADERÍA II', '• 6. MASAS QUEBRADAS
• 6.1. Pie de limón, manzana y otros
• 6.2. Repostería nacional
• 6.2.1. Cuñapé
• 6.2.2. Roscas de maíz
• 6.2.3. Empanadas de maíz
• 7. MERENGUES Y MASAS MERENGUADAS
• 7.1. Merengue italiano
• 7.2. Merengue francés
• 7.3. Merengue suizo'),
  ('Gastronomía', '5°', 'NUTRICIÓN Y DIETÉTICA II', '• 1. NECESIDAD ENERGÉTICA
• 1.1. Necesidad energética
• 1.2. Peso corporal
• 1.3. Energía diaria
• 1.4. Tablas de valor nutricional de los alimentos
• 1.5. Gramaje de alimentos que intervienen en un menú
• 2. ALIMENTACIÓN EQUILIBRADA
• 2.1. Requisitos básicos
• 2.2. Dietas para diferentes edades
• 2.3. Dietas según necesidades particulares
• 2.4. Enfermedades ligadas a defectos de nutrición
• 3. ELABORACIÓN DEL MENÚ SEMANAL
• 3.1. Componentes del menú
• 3.2. Normas para elaborar menús
• 3.3. Secuencia de platos'),
  ('Gastronomía', '5°', 'TALLER DE MODALIDAD DE GRADUACIÓN Y DESARROLLO DE LA CREATIVIDAD', '• 1. CREATIVIDAD, INNOVACIÓN EMPRENDEDURISMO
• 1.1. Creatividad e innovación
• 1.2. Emprendimiento
• 1.3. Cualidades de un emprendedor
• 1.4. Estudio de mercado
• 1.5. Modelo de negocio
• 1.6. Plan de negocio
• 1.7. De la idea a la acción
• 2. MODALIDADES DE GRADUACIÓN EN EL BACHILLERATO TÉCNICO HUMANÍSTICO
• 2.1. Modalidades de graduación
• 2.1.1. Proyecto de Emprendimiento Productivo
• 2.1.2. Proyecto de Innovación
• 2.1.3. Práctica Laboral Comunitaria
• 2.2. Perfil de grado'),
  ('Gastronomía', '6°', 'SERVICIO DE COMEDOR ETIQUETA Y PROTOCOLO', '• 1. ETIQUETA Y PROTOCOLO
• 1.1. Normas básicas de educación
• 1.2. Puntualidad como invitado
• 1.3. Puntualidad como anfitrión
• 2. RELACIONES PÚBLICAS
• 2.1. Vestimenta para cada ocasión
• 2.2. Los modos de hablar y saludar
• 2.3. Formas de presentación
• 2.4. Comunicación oral
• 2.5. Comunicación gestual y mímica
• 2.6. Comunicación escrita
• 3. TIPOS DE MONTAJE DE MESAS
• 3.1. Clasificación de montajes de mesa
• 3.2. Montaje de mesas en eventos
• 4. ETIQUETA EN LA MESA
• 4.1. El correcto uso de los cubiertos
• 4.2. El correcto uso de la cristalería
• 4.3. El correcto uso de la servilleta
• 5. ATENCIÓN AL CLIENTE
• 5.1. Recepción al cliente
• 5.2. Presentación del menú o carta
• 6. PLANIFICACIÓN DE SALONES
• 6.1. Armado de salones
• 6.2. Organización de horarios en salones
• 7. DOCUMENTOS DE SERVICIO
• 7.1. Comanda
• 7.2. Control interno
• 7.3. Hoja de traspaso
• 7.4. Nota de remisión
• 7.5. Nota de devolución
• 8. MENÚ
• 8.1. El menú composición y elaboración del menú
• 8.2. La carta clásica y moderna
• 8.3. Tipos de menú'),
  ('Gastronomía', '6°', 'INTRODUCCIÓN A GASTRONOMÍA NACIONAL', '• 1. GASTRONOMÍA DEL ALTIPLANO
• 1.1. Gastronomía de las provincias
• 1.2. Historia, origen, características y clasificación de los platos típicos
• 1.3. Platos representativos ancestrales y comerciales
• 1.3.1. Elaboración y preparación
• 2. GASTRONOMÍA DE LOS VALLES
• 2.1. Gastronomía de las provincias
• 2.2. Historia, origen, características y clasificación de los platos típicos
• 2.3. Platos representativos ancestrales y comerciales
• 2.3.1. Elaboración y preparación
• 3. GASTRONOMÍA DEL ORIENTE
• 3.1. Gastronomía de las provincias
• 3.2. Historia, origen, características y clasificación de sus platos típicos
• 3.3. Platos representativos ancestrales y comerciales
• 3.3.1. Elaboración y preparación'),
  ('Gastronomía', '6°', 'INGLÉS TÉCNICO', '• 1. PRESENT CONTINUOUS
• 1.1. Affirmative, negative and interrogative statements using ING
• 2. GLOSSARY OF FOOD
• 2.1. Fruits
• 2.2. Vegetables
• 2.3. Cereals
• 2.4. Milk products
• 2.5. Meats
• 2.6. Drinks
• 3. DESSERTS
• 3.1. Recipes of desserts
• 3.2. Useful verbs of desserts
• 3.3. Useful gastronomy verbs
• 4. KITCHEN WARES AND EQUIPMENTS
• 4.1. Bakery wares
• 4.2. Pots
• 4.3. Frying pans
• 4.4. Equipment’s
• 4.5. Glasses and cups
• 4.6. Tables cuvers
• 5. PRESENTATION OF DISHES
• 5.1. Table covering
• 5.2. Preposition of place
• 6. INTERPERSONAL RELATIONSHIPS
• 6.1. Even presentation
• 6.2. Meeting people
• 6.3. Giving information and information questions
• 6.4. Say good-bye and thank giving
• 7. CUSTOMER SERVICE
• 7.1. Waiter introducing
• 7.2. Ask for order
• 7.3. Usual questions
• 7.4. Usual answers
• 7.5. Explaining kind of dishes
• 8. BAR
• 8.1. Drinks vocabulary
• 8.2. Useful verbs for making drinks
• 8.3. Mixing
• 8.4. Blending
• 8.5. Kind of glasses used in bar
• 9. KITCHEN
• 9.1. International food
• 9.2. International condiments
• 9.3. Kitchen furniture'),
  ('Gastronomía', '6°', 'INTRODUCCIÓN A GASTRONOMÍA INTERNACIONAL', '• 1. ELABORACIÓN DE FONDOS GOURMET
• 1.1. Fondo oscuro
• 1.2. Fondo claro
• 1.3. Fondo de fumet
• 2. ELABORACIÓN DE SALSAS MADRES Y DERIVADAS
• 2.1. Salsa velouté
• 2.2. Salsa española
• 2.3. Salsa de tomate
• 2.4. Salsa holandesa
• 2.5. Mayonesa
• 3. ELABORACIÓN DE GUARNICIONES SIMPLES Y COMPUESTAS
• 3.1. Elaboración de ensaladas y entremeses
• 3.2. Elaboración de guarniciones con arroz
• 3.3. Elaboración de guarniciones con pastas
• 4. ELABORACIÓN DE MENÚS
• 4.1. Clasificación de menús estándar
• 4.2. Redacción de menús'),
  ('Gastronomía', '6°', 'ORGANIZACIÓN Y GESTIÓN DE ALIMENTOS Y BEBIDAS', '• 1. ORGANIZACIÓN DE EMPRESAS GASTRONÓMICAS
• 1.1. Organigrama en empresas gastronómicas
• 1.2. Organigrama del área de restaurante
• 1.3. Funciones del personal del restaurante
• 1.4. Funciones del jefe de sala/ maitre
• 1.5. Funciones del jefe de sector
• 1.6. Funciones del jefe de rango
• 1.7. Funciones del sumiller
• 1.8. Funciones del camarero de mesa
• 1.9. Funciones del camarero de barra
• 1.10. Funciones del encargado de caja
• 2. ORGANIZACIÓN Y FUNCIONES EN COCINA
• 2.1. Organigrama del área de cocina
• 2.2. Funciones del personal del área de cocina
• 2.2.1. Funciones del chef ejecutivo
• 2.2.2. Funciones del chef operativo o de cocina
• 2.2.3. Funciones del sous chef
• 2.2.4. Funciones del chef de partida
• 2.2.5. Funciones del garde manger
• 2.2.6. Funciones del cocinero
• 2.2.7. Funciones del entremetier
• 2.2.8. Funciones del poissonnier
• 2.2.9. Funciones del rotisseur
• 2.2.10. Funciones del sausier
• 2.2.11. Funciones del ayudante de cocina
• 2.2.12. Funciones del personal de limpieza
• 3. ORGANIZACIÓN Y FUNCIONES EN REPOSTERÍA Y PASTELERÍA
• 3.1. Organigrama de la repostería y pastelería
• 3.2. Funciones del personal de repostería y pastelería
• 3.2.1. Funciones del chef repostero o pastelero
• 3.2.2. Funciones del patissier o pastelero
• 3.2.3. Funciones del ayudante de pastelería
• 4. ORGANIZACIÓN Y FUNCIONES EN PANADERÍA
• 4.1. Organigrama de la panadería
• 4.2. Funciones del personal del área de panadería
• 4.2.1. Funciones del jefe de producción
• 4.2.2. Funciones del panadero
• 4.2.3. Funciones del ayudante de panadería
• 5. ORGANIZACIÓN Y FUNCIONES DEL PERSONAL DE COMPRAS Y ALMACENES
• 5.1. Organigrama del área de economato
• 5.2. Funciones del personal de economato
• 5.3. Organización del área de compras y almacenes'),
  ('Gastronomía', '6°', 'TALLER DE MODALIDAD DE GRADUACIÓN', '• 1. DEFENSA DE GRADO
• 1.1. Ejecución de las modalidades de graduación
• 1.2. Defensa de grado'),
  ('Transformación de Alimentos', '4°', 'SEGURIDAD Y SALUD OCUPACIONAL', '• Normas de seguridad industrial; ISO 45001
• Normas técnicas para ambientes de trabajo
• Indumentaria e implementos de seguridad y bioseguridad Equipos de protección personal - Protectores corporales y de extremidades -
• Señalización de seguridad industrial Código de colores de seguridad industrial'),
  ('Transformación de Alimentos', '4°', 'PRIMEROS AUXILIOS', '• Los primeros auxilios
• Principios básicos y normas de actuación en primeros auxilios
• Reconocimiento de signos vitales y reanimación
• Material y locales de primeros auxilios
• Tipos de riesgos'),
  ('Transformación de Alimentos', '4°', 'DERECHO LABORAL', '• Derecho al trabajo y al empleo
• Ley General del Trabajo
• Responsabilidades y derechos del trabajador y empleador'),
  ('Transformación de Alimentos', '4°', 'SISTEMAS DE GESTIÓN AMBIENTAL ISO 14001', '• Sistemas de gestión ambiental ISO 14001
• Consumo y uso responsable de los recursos naturales
• Manejo eficiente del agua
• Ahorro de energía
• Manejo de residuos sólidos y líquidos
• Aplicación de políticas ambientales acústicas, visuales y respiratorias
• Análisis de la contaminación del medioambiente
• Empresas que cumplen con la ISO 14001 en Bolivia'),
  ('Transformación de Alimentos', '4°', 'OPERACIONES UNITARIAS I', '• Introducción a las operaciones unitarias
• Interpretación y análisis de diagramas de flujo para la producción'),
  ('Transformación de Alimentos', '4°', 'BALANCE DE MATERIA', '• Introducción Procesos continuos e intermitentes Balance general de materia (entrada y salida)'),
  ('Transformación de Alimentos', '4°', 'MÁQUINAS Y EQUIPOS I', '• Introducción a máquinas, equipos e instrumentos.
• Uso correcto de equipos industriales alimentarios
• Identificación de las partes de máquinas equipos e instrumentos de uso en la industria alimentaria.
• Controles de monitoreo de los equipos
• Máquinas y Equipos
• Suministro de agua y vapor
• Equipos para la sección de operaciones preliminares
• Equipos de esterilización'),
  ('Transformación de Alimentos', '4°', 'BUENAS PRÁCTICAS DE MANUFACTURA (BPM)', '• Definiciones, objetivo y ámbito de aplicación
• Infraestructura e instalaciones
• Materias primas (MP) e insumos
• Procesos y producto terminado
• Maquinaria, equipos y utensilios Personal Control de aguas, control de plagas y manejo de desechos Transporte
• Limpieza y desinfección'),
  ('Transformación de Alimentos', '4°', 'ANÁLISIS DE PELIGROS Y PUNTOS CRÍTICOS DE CONTROL (APPCC Y HACCP)', '• Introducción, definiciones
• Beneficios de la aplicación de sistemas HACCP
• Principios del sistema HACCP
• Puntos críticos de control PCC, limites críticos, monitoreo/vigilancia de los PCC'),
  ('Transformación de Alimentos', '4°', 'SEGURIDAD E INOCUIDAD ALIMENTARIA ISO 22000', '• Inocuidad de los alimentos
• Contaminación cruzada
• Enfermedades transmitidas por los alimentos (ETA)
• Cadena alimentaria Seguridad alimentaria Normas legislativas nacionales (SENASAG, IBNORCA) e internacionales (codex alimentarius)'),
  ('Transformación de Alimentos', '4°', 'ANÁLISIS DE ALIMENTOS BROMATOLÓGICO', '• Introducción de análisis de alimentos
• Análisis sensorial (organoléptico)
• Análisis fisicoquímico
• Medición de temperaturas
• Medición de pH
• Medición de refractómetro
• Medición de densidad'),
  ('Transformación de Alimentos', '4°', 'ANÁLISIS MICROBIOLÓGICO DE LOS ALIMENTOS', '• Criterios microbiológicos
• Análisis de mohos y levaduras
• Análisis de colifirmes totales
• Análisis de salmonella SP
• Análisis de aerobios meso filos
• Análisis de E. coli
• Análisis de staphylococcus aureus
• Microorganismos anaerobios'),
  ('Transformación de Alimentos', '5°', 'SISTEMAS DE GESTIÓN AMBIENTAL ISO 14001', '• Sistemas de gestión ambiental ISO 14001
• Consumo y uso responsable de los recursos naturales
• Manejo eficiente del agua
• Ahorro de energía
• Manejo de residuos sólidos y líquidos
• Aplicación de políticas ambientales acústicas, visuales y respiratorias
• Análisis de la contaminación del medioambiente
• Empresas que cumplen con la ISO 14001 en Bolivia'),
  ('Transformación de Alimentos', '5°', 'MATEMÁTICA APLICADA', '• Proporcionalidad y porcentaje
• Razones y proporciones
• Magnitudes proporcionales Regla de tres Porcentaje'),
  ('Transformación de Alimentos', '5°', 'COSTOS DE PRODUCCIÓN', '• Costos fijos
• Costos variables
• Costo total
• Cantidad de producción
• Precio unitario
• Precio de venta
• Costo beneficio'),
  ('Transformación de Alimentos', '5°', 'FÍSICA APLICADA', '• Introducción a la física en la industria de alimentos.
• Sistema de unidades (longitud, superficie, volumen, peso y temperatura)
• Factores de conversión entre unidades.'),
  ('Transformación de Alimentos', '5°', 'MEDIDAS Y ERRORES', '• Medida y medición Exactitud y precisión Tipos de errores'),
  ('Transformación de Alimentos', '5°', 'QUÍMICA APLICADA', '• Introducción a la química de los alimentos
• El agua
• Carbohidratos
• Proteínas
• Lípidos
• Enzimas
• Vitaminas y minerales
• Aditivos alimentarios'),
  ('Transformación de Alimentos', '5°', 'DISOLUCIONES', '• Tipos de soluciones
• Propiedades de una solución
• Unidades de concentraciones físicas (%m/m, %m/v)
• Unidades de concentraciones químicas (normalidad, molaridad, ppm)'),
  ('Transformación de Alimentos', '5°', 'OPERACIONES UNITARIAS II', '• Evaporación Secado y deshidratado Filtración Tamizado Refrigeración y congelación'),
  ('Transformación de Alimentos', '5°', 'BUENAS PRÁCTICAS DE MANUFACTURA (BPM)', '• Definiciones, objetivo y ámbito de aplicación
• Infraestructura e instalaciones
• Materias primas (MP) e insumos
• Procesos y producto terminado
• Maquinaria, equipos y utensilios Personal Control de aguas, control de plagas y manejo de desechos Transporte
• Limpieza y desinfección'),
  ('Transformación de Alimentos', '5°', 'ANÁLISIS DE PELIGROS Y PUNTOS CRÍTICOS DE CONTROL (APPCC Y HACCP)', '• Introducción, definiciones
• Beneficios de la aplicación de sistemas HACCP
• Principios del sistema HACCP
• Puntos críticos de control PCC, limites críticos, monitoreo/vigilancia de los PCC de productos alimenticios en la industria de cereales, a la carrera. de productos elaborados de acuerdo a la potencialidad agregado, con responsabilidad en el cuidado y preservación y procesamiento de cereales, frutas, hortalizas,'),
  ('Transformación de Alimentos', '5°', 'INGLÉS TÉCNICO MACHINES AND EQUIPMENTS (MAINTENANCE)', '• Types of machines and equipments
• Specific information (equipments and machines) Maintenance and procedures Special vocabulary Exercises and activities'),
  ('Transformación de Alimentos', '5°', 'TECHNICAL SPECIFICATIONS, MANUALS AND PROCESS', '• Technical worksheets
• Technical processes'),
  ('Transformación de Alimentos', '5°', 'MÁQUINAS Y EQUIPOS II', '• Equipos de esterilización
• Equipos para el procesamiento de industria de cereales
• Equipos para el procesamiento de industria de lácteos
• Equipos para el procesamiento de industria de Frutas y hortalizas
• Equipos para el procesamiento de industria de cárnicos Equipos para el procesamiento de industria de bebidas.'),
  ('Transformación de Alimentos', '5°', 'INDUSTRIA DE CEREALES Y SUS DERIVADOS', '• Introducción a los cereales
• Tipos de cereales
• Características del grano de cereal y su composición
• Valor nutricional
• Tipos de harina
• Tipos de almidón'),
  ('Transformación de Alimentos', '5°', 'OBTENCIÓN DE LA HARINA SEGÚN EL CONTEXTO', '• Materia prima
• Limpieza
• Molienda
• Tamizado
• Almacenamiento'),
  ('Transformación de Alimentos', '5°', 'PRODUCTOS HORNEADOS', '• Productos de panificación
• Productos de pastelería
• Galletería
• Importancia del gluten Leudantes'),
  ('Transformación de Alimentos', '5°', 'PRODUCTOS DERIVADOS DE CEREALES', '• Pastas alimenticias
• Productos a partir de insuflados
• Sopas instantáneas'),
  ('Transformación de Alimentos', '5°', 'ANÁLISIS MICROBIOLÓGICO DE LOS ALIMENTOS', '• Criterios microbiológicos
• Análisis de mohos y levaduras
• Análisis de colifirmes totales
• Análisis de salmonella SP
• Análisis de aerobios meso filos
• Análisis de E. coli
• Análisis de staphylococcus aureus
• Microorganismos anaerobios frutas, hortalizas y lácteos, además de conocer las del sector, promoviendo la sostenibilidad de la Madre Tierra. lácteos y cárnicos, promoviendo la generación de'),
  ('Transformación de Alimentos', '5°', 'INDUSTRIA DE FRUTAS Y HORTALIZAS', '• Introducción
• Clasificación y características de las frutas
• Clasificación y características de las hortalizas'),
  ('Transformación de Alimentos', '5°', 'MÉTODOS DE CONSERVACIÓN', '• Pasteurización Esterilización
• Congelación
• Deshidratación
• Conservación química'),
  ('Transformación de Alimentos', '5°', 'PRODUCTOS DERIVADOS DE FRUTAS Y HORTALIZAS', '• Néctares
• Mermeladas
• Pastas y jaleas
• Frutas confitadas
• Productos deshidratados
• Productos concentrados
• Productos fermentados y encurtidos
• Enlatados (almíbares)'),
  ('Transformación de Alimentos', '5°', 'INDUSTRIA DE LÁCTEOS', '• Introducción Composición y propiedades nutricionales de la leche. Características físicas y microbiológicas
• Control de calidad de la leche'),
  ('Transformación de Alimentos', '5°', 'MÉTODOS DE CONSERVACIÓN Y PROCESOS TECNOLÓGICOS', '• Recepción y tratamientos previos de la leche
• Homogenización, filtración
• Tratamiento térmico (pasteurización y ultra pasteurización)
• Concentración
• Deshidratación
• Fermentación'),
  ('Transformación de Alimentos', '5°', 'PRODUCTOS DERIVADOS DE LA LECHE', '• Leches fermentadas (yogurt)
• Quesos
• Mantequilla
• Leches concentradas
• Helados
• Bebidas lácteas'),
  ('Transformación de Alimentos', '5°', 'CREATIVIDAD, INNOVACIÓN Y EMPRENDIMIENTO', '• Creatividad e innovación Emprendimiento Cualidades de un emprendedor
• Estudio de mercado
• Modelo de negocio
• Plan de negocio
• De la idea a la acción'),
  ('Transformación de Alimentos', '5°', 'MODALIDADES DE GRADUACIÓN EN EL BACHILLERATO TÉCNICO HUMANÍSTICO', '• Modalidades de graduación - Proyecto de Emprendimiento Productivo - Proyecto de Innovación - Práctica Laboral Comunitaria
• Perfil de grado'),
  ('Transformación de Alimentos', '6°', 'DISOLUCIONES', '• Tipos de soluciones
• Propiedades de una solución
• Unidades de concentraciones físicas (%m/m, %m/v)
• Unidades de concentraciones químicas (normalidad, molaridad, ppm)'),
  ('Transformación de Alimentos', '6°', 'OPERACIONES UNITARIAS II', '• Evaporación Secado y deshidratado Filtración Tamizado Refrigeración y congelación'),
  ('Transformación de Alimentos', '6°', 'ESTADÍSTICA APLICADA', '• Definición de estadística en la industria alimentaria
• Distribución normal y binomial Distribución de frecuencia Organización de datos Variables Tablas estadísticas
• Representaciones graficas (histogramas, polígonos)'),
  ('Transformación de Alimentos', '6°', 'INDUSTRIA CÁRNICA', '• Técnicas de faeneo
• Clasificación y utilización de diferentes cortes de carne
• Materias primas y aditivos permitidos en la industria cárnica'),
  ('Transformación de Alimentos', '6°', 'MÉTODOS DE CONSERVACIÓN Y PROCESOS TECNOLÓGICOS', '• Refrigeración
• Congelación Deshidratación Productos cocidos Ahumado Curado'),
  ('Transformación de Alimentos', '6°', 'PRODUCTOS CÁRNICOS', '• Productos cárnicos empanizados
• Productos cárnicos crudos
• Productos cárnicos cocidos
• Productos cárnicos precocidos
• Productos cárnicos curados
• Productos cárnicos desecados, secos o salados'),
  ('Transformación de Alimentos', '6°', 'PRODUCTOS HORNEADOS', '• Productos de panificación
• Productos de pastelería
• Galletería
• Importancia del gluten Leudantes'),
  ('Transformación de Alimentos', '6°', 'PRODUCTOS DERIVADOS DE CEREALES', '• Pastas alimenticias
• Productos a partir de insuflados
• Sopas instantáneas estadísticos, para la implementación de estrategias y procesamiento de cárnicos, bebidas y azucares, y envasado de productos alimenticios con la finalidad en la transformación de alimentos, respondiendo locales, regionales y territoriales.'),
  ('Transformación de Alimentos', '6°', 'PRODUCTOS TIPO INDUSTRIALES', '• Industria de bebidas
• Sistemas de tratamiento de agua
• Agua embotellada Bebidas tipo industriales - Gaseosas - Vinos'),
  ('Transformación de Alimentos', '6°', 'INDUSTRIA DE AZUCARES', '• Confitería tipo industrial
• Dulces
• Chicles
• Gomitas
• Marshmello'),
  ('Transformación de Alimentos', '6°', 'INDUSTRIALIZACIÓN DE PRODUCTOS ALIMENTICIOS SEGÚN EL CONTEXTO', '• Generación de emprendimientos productivos de acuerdo a la realidad del contexto
• Transformación de alimentos según el contexto educativo'),
  ('Transformación de Alimentos', '6°', 'PRODUCTOS DERIVADOS DE LA LECHE', '• Leches fermentadas (yogurt)
• Quesos
• Mantequilla
• Leches concentradas
• Helados
• Bebidas lácteas'),
  ('Transformación de Alimentos', '6°', 'CREATIVIDAD, INNOVACIÓN Y EMPRENDIMIENTO', '• Creatividad e innovación Emprendimiento Cualidades de un emprendedor
• Estudio de mercado
• Modelo de negocio
• Plan de negocio
• De la idea a la acción'),
  ('Transformación de Alimentos', '6°', 'MODALIDADES DE GRADUACIÓN EN EL BACHILLERATO TÉCNICO HUMANÍSTICO', '• Modalidades de graduación - Proyecto de Emprendimiento Productivo - Proyecto de Innovación - Práctica Laboral Comunitaria
• Perfil de grado de buena calidad que garanticen una mejora continua promoviendo la generación de emprendimientos de aprovechar la materia prima del contexto, a las demandas, problemáticas y necesidades del'),
  ('Transformación de Alimentos', '6°', 'CONTROL DE CALIDAD EN LA INDUSTRIA ALIMENTARIA', '• Control de calidad
• Variaciones en la calidad del producto Herramientas de calidad - Ciclo PDCA - Diagrama de pareto - Diagrama de ishikawa
• Sistemas de gestión de la calidad
• Norma ISO 9001
• Taller de control de calidad de productos terminados de acuerdo al contexto educativo'),
  ('Transformación de Alimentos', '6°', 'DEFENSA DE GRADO', '• Ejecución de las modalidades de graduación
• Defensa de grado'),
  ('Textiles y Confecciones', '4°', 'SEGURIDAD Y SALUD OCUPACIONAL', '• Normas de seguridad industrial; ISO 45001 Normas técnicas para ambientes de trabajo Indumentaria e implementos de seguridad y bioseguridad - Equipos de protección personal - Protectores corporales y de extremidades
• Señalización de seguridad industrial
• Código de colores de seguridad industrial'),
  ('Textiles y Confecciones', '4°', 'PRIMEROS AUXILIOS', '• Los primeros auxilios Principios básicos y normas de actuación en primeros auxilios Reconocimiento de signos vitales y reanimación Material y locales de primeros auxilios
• Tipos de riesgos'),
  ('Textiles y Confecciones', '4°', 'DERECHO LABORAL', '• Derecho al trabajo y al empleo
• Ley General del Trabajo Responsabilidades y derechos del trabajador y empleador'),
  ('Textiles y Confecciones', '4°', 'SISTEMAS DE GESTIÓN AMBIENTAL ISO 14001', '• Sistemas de gestión ambiental ISO 14001 Consumo y uso responsable de los recursos naturales Manejo eficiente del agua
• Ahorro de energía
• Manejo de residuos sólidos y líquidos
• Aplicación de políticas ambientales acústicas, visuales y respiratorias
• Análisis de la contaminación del medioambiente
• Empresas que cumplen con la ISO 14001 en Bolivia'),
  ('Textiles y Confecciones', '4°', 'HERRAMIENTAS, EQUIPOS Y MÁQUINAS EN INDUSTRIA TEXTIL Y CONFECCIÓN', '• Tipos de máquinas
• Herramientas, materiales y accesorios'),
  ('Textiles y Confecciones', '4°', 'INTRODUCCIÓN A LA INDUSTRIA TEXTIL', '• Definición de hilatura
• Clasificación de fibras por su origen
• proceso de hilatura Tipos de teñido Clasificación de tejidos (tejido punto, tejido plano y no tejido)'),
  ('Textiles y Confecciones', '4°', 'OPERATIVIDAD DE MÁQUINAS INDUSTRIALES,', '• Maquina recta
• Overlock, elastiquera, collareta, ojaladora
• Nomenclatura de máquinas industriales
• Enhebrado de la máquinas industriales
• Regulación y tensión de hilos'),
  ('Textiles y Confecciones', '4°', 'INGLÉS TÉCNICO MACHINES AND EQUIPMENTS', '• Types of machines and equipments
• Specific information (equipments and machines)
• Maintenance and procedures
• Special vocabulary
• Exercises and activities
• Technical worksheets
• Technical processes'),
  ('Textiles y Confecciones', '4°', 'CONFECCIÓN BÁSICA DE PRENDAS', '• Técnicas de costura
• Almohadas
• Cortinas
• Diferente tipos fundas
• Juego de sabanas'),
  ('Textiles y Confecciones', '4°', 'ELABORACIÓN DE PRENDAS TEJIDAS', '• Chalinas Guantes Ponchos'),
  ('Textiles y Confecciones', '5°', 'INTRODUCCIÓN TEXTIL', '• Terminología textil
• Proceso de la hilatura
• Apertura, cardado, manuales, peinadora, mecheras y continuas de anillos
• Clasificación de los telares artesanales: cuadrado, circular, vertical y triangular Clasificación Industriales Tejido plano, tejido punto y no tejidos Introducción al acabado Acabados mecánicos y químicos
• Elaboración de prendas tejidas
• Instrucción al acabado embellecimiento de prendas'),
  ('Textiles y Confecciones', '5°', 'MATEMÁTICA PARA LA INDUSTRIA DEL TEJIDO', '• Proporcionalidad y porcentaje - Razones y proporciones - Magnitudes proporcionales - Regla de tres - Porcentaje
• Determinación de costos unitarios y costos de producción
• Determinación del punto de equilibrio
• Manejo de costos con hojas de cálculo
• Aplicaciones'),
  ('Textiles y Confecciones', '5°', 'OPERATIVIDAD DE MANTENIMIENTO DE MÁQUINAS INDUSTRIALES DE CONFECCIÓN', '• Nomenclatura de las máquinas de confección
• Calibración de las diferentes máquinas
• Operatividad de las diferentes máquinas industriales y elaboración de prendas.
• Causas de posibles fallas Mantenimiento preventivo y correctivo'),
  ('Textiles y Confecciones', '5°', 'OFIMÁTICA APLICADA', '• Procesadores de texto Hojas de cálculo
• Presentaciones multimedia
• Aplicaciones de la ofimática'),
  ('Textiles y Confecciones', '5°', 'DISEÑO DE MODAS Y SOFTWARE TEXTIL', '• Diseño de moda
• Anatomía del cuerpo humano
• Teoría de la moda
• Teoría de luz y sombra
• Técnicas para el diseño de colores
• Nociones básicas
• Diseño grafico
• Programa para bordado computarizado
• Programa de patronaje
• Programa para procesos textiles'),
  ('Textiles y Confecciones', '5°', 'TÉCNICAS DE LABORATORIO Y ANÁLISIS DE FIBRAS', '• Técnicas de laboratorio
• Material de laboratorio
• Medición correcta de los volúmenes
• Técnicas de pipeteo
• Análisis de fibra
• Clasificación de las fibras Fibras naturales Fibras manufacturadas Análisis de combustión Análisis cualitativo'),
  ('Textiles y Confecciones', '5°', 'CREATIVIDAD, INNOVACIÓN Y EMPRENDIMIENTO', '• Creatividad e innovación
• Emprendimiento
• Cualidades de un emprendedor
• Estudio de mercado
• Modelo de negocio
• Plan de negocio'),
  ('Textiles y Confecciones', '5°', 'MODALIDADES DE GRADUACIÓN EN EL BACHILLERATO TÉCNICO HUMANÍSTICO', '• Modalidades de graduación - Proyecto de Emprendimiento Productivo - Proyecto de Innovación - Práctica Laboral Comunitaria
• Perfil de grado'),
  ('Textiles y Confecciones', '6°', 'PRE TRATAMIENTO TEXTIL', '• Introducción al pre tratamiento
• Pre tratamiento para algodón
• Pre tratamiento de la lana
• Cálculos generales para el proceso de pre tratamiento
• Descruce y blanqueo químico
• Productos químicos y auxiliares empleados
• Variables a controlar durante el proceso (temperatura, tiempo y pH)
• Lavado de fibras proteicas
• Productos químicos y auxiliares empleados
• Variables a controlar durante el proceso (temperatura, tiempo y pH)'),
  ('Textiles y Confecciones', '6°', 'PATRONAJE ESCALONADO Y SOFTWARE TEXTIL', '• Patronaje escalonado de prendas
• Transformación de patrones de acuerdo, al diseño basado a las tendencias, temporadas y estilos
• Software textil - Corel Draw - Wilcom - Virtual Fashion - Ilustrator'),
  ('Textiles y Confecciones', '6°', 'CONFECCIÓN DE PRENDAS DE ACUERDO AL CONTEXTO', '• Toma de medidas y revisión de tallas
• Aplicación de patrones
• Cortado y unión de las piezas
• Proceso de acabado de la prenda. Control de calidad'),
  ('Textiles y Confecciones', '6°', 'TEJIDO DE PUNTO', '• Tipos de punto
• Puntos calados
• Puntos tusch
• Puntos con diseños
• Tipos de guardas
• Guardas simples
• Tipos de cuellos y sisas
• Cuello V, redondo, cuadrado y de fantasía,
• Sisa recta, ranglan, curva y fantasía
• Elaboración de diferentes prendas tejidas de acuerdo al contexto'),
  ('Textiles y Confecciones', '6°', 'DEFENSA DE GRADO', '• Ejecución de las modalidades de graduación
• Defensa de grado'),
  ('Construcción Civil', '4°', 'SEGURIDAD Y SALUD OCUPACIONAL', '• Normas de seguridad industrial; ISO 45001 Normas técnicas para ambientes de trabajo Indumentaria e implementos de seguridad y bioseguridad - Equipos de protección personal - Protectores corporales y de extremidades
• Señalización de seguridad industrial
• Código de colores de seguridad industrial'),
  ('Construcción Civil', '4°', 'PRIMEROS AUXILIOS', '• Los primeros auxilios Principios básicos y normas de actuación en primeros auxilios
• Reconocimiento de signos vitales y reanimación
• Material y locales de primeros auxilios
• Tipos de riesgos'),
  ('Construcción Civil', '4°', 'DERECHO LABORAL', '• Derecho al trabajo y al empleo
• Ley General del Trabajo
• Responsabilidades y derechos del trabajador y empleador'),
  ('Construcción Civil', '4°', 'SISTEMAS DE GESTIÓN AMBIENTAL ISO 14001', '• Sistemas de gestión ambiental ISO 14001
• Consumo y uso responsable de los recursos naturales
• Manejo eficiente del agua
• Ahorro de energía
• Manejo de residuos sólidos y líquidos Aplicación de políticas ambientales acústicas, visuales y respiratorias Análisis de la contaminación del medioambiente Empresas que cumplen con la ISO 14001 en Bolivia'),
  ('Construcción Civil', '4°', 'CONSTRUCCIONES CIVILES I', '• Construcciones civiles
• Tipos de construcción civil
• Roles y responsabilidades en construcción civil - Cliente - Administrador del contrato - Ingeniero civil - Arquitecto - Contratista - Encargado de obra - Albañiles y personal de obra Proyectos de construcción civil
• Etapas de puesta en marcha de un proyecto - Obra gruesa - Terminaciones - Instalaciones
• Normas generales de construcción civil
• Normativas locales de construcciones civiles'),
  ('Construcción Civil', '4°', 'MATERIALES DE CONSTRUCCIÓN CIVIL I', '• Evolución de materiales de construcción
• Clasificación y tipos de materiales de construcción
• Propiedades de los materiales de construcción
• Principales materiales de construcción en el contexto'),
  ('Construcción Civil', '4°', 'DIBUJO TÉCNICO', '• Dibujo arquitectónico
• Simbología
• Emplazamiento
• Plano de cimentación
• Planos de planta
• Planos de cubierta Fachadas, elevaciones o alzados Cortes y secciones Carimbo'),
  ('Construcción Civil', '4°', 'ARITMÉTICA Y GEOMETRÍA', '• Operaciones con números enteros
• Operaciones con números racionales
• Regla de tres simple y compuesta
• Figuras geométricas
• Cálculo de área y volumen
• Aplicaciones'),
  ('Construcción Civil', '5°', 'MATEMÁTICA APLICADA A LA CONSTRUCCIÓN CIVIL', '• Algebra aplicada a la construcción civil
• Geometría y trigonometría aplicada - Elementos básicos del método deductivo - Ángulos - Triángulos - Cuadriláteros - Razones y funciones trigonométricas - Teorema de Pitágoras - Resolución de triángulos - Identidades trigonométricas Problemas aplicados a la construcción civil'),
  ('Construcción Civil', '5°', 'MATERIALES DE CONSTRUCCIÓN CIVIL II', '• Reseña histórica de los materiales de construcción
• Concepto y definiciones de los materiales de construcción
• Clasificación de los materiales de construcción'),
  ('Construcción Civil', '5°', 'MATERIALES PÉTREOS', '• Tipos de rocas. - Eruptivas - Sedimentarias - Metamórficas Materiales cerámicos'),
  ('Construcción Civil', '5°', 'AGREGADOS', '• Agregado grueso
• Agregado fino
• Procedencia
• Importancia en la construcción
• Cal
• Cemento
• Yeso'),
  ('Construcción Civil', '5°', 'MORTEROS Y HORMIGONES', '• Definición de mortero
• Tipos de mortero
• Definición de hormigones
• Tipos de hormigones
• Usos en la construcción'),
  ('Construcción Civil', '5°', 'MATERIALES ORGÁNICOS', '• La madera El bambú
• La paja'),
  ('Construcción Civil', '5°', 'MATERIALES CERÁMICOS', '• Ladrillos
• Tejas
• Cerámicas
• Revestimientos'),
  ('Construcción Civil', '5°', 'MATERIALES FERROSOS Y NO FERROSOS', '• Hierro
• Aluminio'),
  ('Construcción Civil', '5°', 'PLÁSTICOS Y POLÍMEROS', '• PVC
• Chapas plásticas'),
  ('Construcción Civil', '5°', 'PINTURAS Y BARNICES', '• Definición de pinturas Clasificación de pinturas Definición de barnices Clasificación de barnices Diluyentes
• Secantes'),
  ('Construcción Civil', '5°', 'FÍSICA APLICADA A CONSTRUCCIÓN CIVIL', '• Generalidades
• La física como ciencia'),
  ('Construcción Civil', '5°', 'MEDICIONES Y UNIDADES', '• Las cantidades físicas, patrones y unidades
• Sistema de unidades
• Análisis dimensional'),
  ('Construcción Civil', '5°', 'VECTORES', '• Vectores y escalares Suma y multiplicación de vectores Leyes vectoriales en la física aplicada'),
  ('Construcción Civil', '5°', 'ESTÁTICA', '• Primera Ley de Newton
• Fuerza
• Masa
• Segunda Ley de Newton
• Tercera Ley de Newton
• Peso y masa
• Aplicación de las leyes de Newton'),
  ('Construcción Civil', '5°', 'CONSTRUCCIONES CIVILES II', '• Generalidades Fases del proceso constructivo Herramientas y equipo'),
  ('Construcción Civil', '5°', 'OBRAS PRELIMINARES: TRAZADO Y REPLANTEO', '• Reconocimiento del terreno
• Instalación de faenas
• Plano de ejes
• Replanteo manual
• Replanteo con equipos
• Trazado
• Materiales y herramientas'),
  ('Construcción Civil', '5°', 'EXCAVACIONES Y CIMENTACIONES', '• Tipos de excavaciones
• Cimentación corrida
• Cimentación aislada
• Cimentaciones especiales
• Losa de fundación - Pilotes - Materiales y herramientas'),
  ('Construcción Civil', '5°', 'SOBRECIMIENTOS E IMPERMEABILIZACIÓN', '• Tipos de sobrecimientos
• Tipos de impermeabilización
• Materiales y herramientas'),
  ('Construcción Civil', '5°', 'CERRAMIENTOS VERTICALES', '• Concepto de cerramientos
• Tipos de muro
• Tipos de aparejos
• Materiales y herramientas'),
  ('Construcción Civil', '5°', 'ESTRUCTURAS DE HORMIGÓN ARMADO', '• Zapatas
• Columnas
• Vigas
• Materiales y herramientas'),
  ('Construcción Civil', '5°', 'CERRAMIENTOS HORIZONTALES', '• Concepto Tipos de cerramientos horizontal Losa llena de hormigón armado Losa aligerada
• Materiales y herramientas'),
  ('Construcción Civil', '5°', 'CUBIERTAS', '• Concepto
• Tipos de cubierta
• Materiales y herramientas'),
  ('Construcción Civil', '5°', 'INTERPRETACIÓN DE PLANOS TÉCNICOS', '• Simbología y normas
• Planos estructurales
• Planos hidrosanitarios
• Planos eléctricos
• Planos de instalaciones especiales
• Planos de detalle'),
  ('Construcción Civil', '5°', 'DIBUJO ARQUITECTÓNICO COMPUTARIZADO AUTOCAD (2D)', '• Uso de herramientas de dibujo y modificación Aplicación de comandos en un plano arquitectónico - Plano de planta - Plano de emplazamiento - Plano de cimentación - Plano de elevaciones y alzados - Plano de cortes o secciones - Planos de carpintería - Plano de detalles constructivos - Carimbo'),
  ('Construcción Civil', '5°', 'METODOLOGÍA DE INVESTIGACIÓN', '• Conceptualización y características de la investigación Tipos de investigación - Cualitativa - Cuantitativa
• Métodos de investigación - Método inductivo - Método comparativo - Método científico
• Instrumentos y técnicas de recolección de datos
• Estructura del diseño de investigación - Título - Planteamiento del problema - Objetivos de la investigación - Justificación y factibilidad - Alcances y limitaciones'),
  ('Construcción Civil', '5°', 'CREATIVIDAD, INNOVACIÓN Y EMPRENDIMIENTO', '• Creatividad e innovación Emprendimiento Cualidades de un emprendedor Estudio de mercado Modelo de negocio
• Plan de negocio
• De la idea a la acción'),
  ('Construcción Civil', '5°', 'MODALIDADES DE GRADUACIÓN EN EL BACHILLERATO TÉCNICO HUMANÍSTICO', '• Modalidades de graduación - Proyecto de Emprendimiento Productivo - Proyecto de Innovación - Práctica Laboral Comunitaria
• Perfil de grado'),
  ('Construcción Civil', '6°', 'CONSTRUCCIONES CIVILES III', '• Generalidades
• Sistemas de trabajo
• Estudio de la documentación
• Pasos para efectuar un cómputo métrico'),
  ('Construcción Civil', '6°', 'ANÁLISIS DE PRECIOS UNITARIOS', '• Materiales de construcción
• Mano de obra
• Herramientas y equipo
• Rendimientos
• Gastos generales
• Utilidad
• Impuestos
• Planillas'),
  ('Construcción Civil', '6°', 'CÓMPUTOS MÉTRICOS', '• Identificación de un ítem Cubicación Planillas'),
  ('Construcción Civil', '6°', 'PRESUPUESTO', '• Por comparación
• Por análisis de precios unitarios
• Planillas'),
  ('Construcción Civil', '6°', 'ESPECIFICACIONES TÉCNICAS', '• Identificación del ítem
• Descripción del ítem
• Procesos constructivos
• Unidad de cómputos'),
  ('Construcción Civil', '6°', 'SISTEMAS DE CONTROL MEDIANTE APLICACIÓN INFORMÁTICA', '• Planilla electrónica Manejo de precios unitarios Presupuesto Diagramas de seguimiento'),
  ('Construcción Civil', '6°', 'REVOQUES Y ENLUCIDOS', '• Revoques interiores
• Revoques exteriores
• Molduras
• Uso y aplicaciones
• Materiales y herramientas'),
  ('Construcción Civil', '6°', 'CARPINTERÍA EN MADERA, ALUMINIO, METAL', '• Marcos
• Puertas y ventanas
• Protección
• Quincallera Materiales y herramientas'),
  ('Construcción Civil', '6°', 'COMPOSICIÓN Y EQUILIBRIO DE SISTEMAS DE FUERZA', '• Estática de la partícula de cuerpo rígido
• Grados de libertad
• Vínculos
• Reacciones de apoyo'),
  ('Construcción Civil', '6°', 'ESTRUCTURAS ISOSTÁTICAS', '• Análisis de sistemas isostáticos
• Momentos Momento respecto a un punto Momento respecto a un eje Teorema de Varignon'),
  ('Construcción Civil', '6°', 'FUERZAS CORTANTES, NORMALES Y MOMENTOS FLECTORES', '• Momento de un par
• Traslación de una fuerza
• Fuerzas cortantes
• Fuerzas normales
• Diagrama de normales
• Diagrama de cortantes
• Diagrama de momentos'),
  ('Construcción Civil', '6°', 'HIDROSTÁTICA E HIDRODINÁMICA', '• Generalidades
• Propiedades físicas de los fluidos
• Hidrostática
• Presión de los fluidos Fuerza hidrostática Empuje y flotación Hidrodinámica Equilibrio relativo del movimiento
• Viscosidad'),
  ('Construcción Civil', '6°', 'INSTALACIONES SANITARIAS Y ELÉCTRICAS', '• Tipos y trazos de la simbología sanitaria
• Dimensiones mínimas requeridas para las instalaciones sanitarias'),
  ('Construcción Civil', '6°', 'MATERIALES COMPONENTES DEL HORMIGÓN', '• Cementos
• Clasificación
• Cementos de la clase pórtland
• Propiedades químicas, físicas y mecánicas Agua, de amasado y de curado Áridos, arena, grava, granulometría
• Módulo granulométrico'),
  ('Construcción Civil', '6°', 'ENSAYO DEL CEMENTO Y AGREGADOS', '• Peso Específico del cemento
• Consistencia normal del cemento
• Tiempo de fraguado del cemento
• Granulometría
• Peso específico del agregado grueso y fino
• Porcentaje de absorción del agregado grueso y fino Equivalente de arena Desgaste del agregado grueso'),
  ('Construcción Civil', '6°', 'DOSIFICACIÓN DE MEZCLAS', '• Determinación de la resistencia media
• Determinación de la relación agua /cemento
• Determinación del tamaño máximo del agregado
• Consistencia del hormigón
• Dosificación de hormigones método CBH, ACI
• Correcciones'),
  ('Construcción Civil', '6°', 'PROPIEDADES DEL HORMIGÓN', '• Clasificación y tipos de hormigón
• Propiedades del hormigón fresco
• Propiedades del hormigón endurecido
• Retracción del hormigón
• Características mecánicas del hormigón
• Durabilidad del hormigón'),
  ('Construcción Civil', '6°', 'ENSAYOS DEL HORMIGÓN', '• Ensayo del hormigón fresco Extracción y ensayo de probetas testigo
• Ensayos no destructivos
• Ensayos de control de calidad del hormigón'),
  ('Construcción Civil', '6°', 'PREPARACIÓN PUESTA EN OBRA Y CURADO', '• Preparación del hormigón
• Transporte del hormigón
• Empleo del hormigón preparado'),
  ('Carpintería en Madera y Metal', '4°', 'REVESTIMIENTOS DE PISOS Y MUROS', '• Tipos de revestimientos de pisos
• Tipos de revestimiento de muros
• Revestimientos especiales
• Materiales y herramientas'),
  ('Carpintería en Madera y Metal', '4°', 'CIELOS', '• Concepto
• Cielo falso y raso
• Usos y aplicaciones Materiales y herramientas'),
  ('Carpintería en Madera y Metal', '4°', 'PINTURA Y TEXTURA', '• Tipos de pinturas
• Pintura al agua
• Pintura al aceite
• Ocres
• Pigmentos
• Tipos de textura
• Aplicaciones
• Materiales y herramientas'),
  ('Carpintería en Madera y Metal', '4°', 'SEGURIDAD Y SALUD OCUPACIONAL', '• Normas de seguridad industrial; ISO 45001
• Normas técnicas para ambientes de trabajo
• Indumentaria e implementos de seguridad y bioseguridad - Equipos de protección personal - Protectores corporales y de extremidades Señalización de seguridad industrial
• Código de colores de seguridad industrial'),
  ('Carpintería en Madera y Metal', '4°', 'PRIMEROS AUXILIOS', '• Los primeros auxilios
• Principios básicos y normas de actuación en primeros auxilios
• Reconocimiento de signos vitales y reanimación
• Material y locales de primeros auxilios
• Tipos de riesgos'),
  ('Carpintería en Madera y Metal', '4°', 'DERECHO LABORAL', '• Derecho al trabajo y al empleo
• Ley General del Trabajo
• Responsabilidades y derechos del trabajador y empleador'),
  ('Carpintería en Madera y Metal', '4°', 'SISTEMAS DE GESTIÓN AMBIENTAL ISO 14001', '• Sistemas de gestión ambiental ISO 14001 Consumo y uso responsable de los recursos naturales
• Manejo eficiente del agua
• Ahorro de energía
• Manejo de residuos sólidos y líquidos
• Aplicación de políticas ambientales acústicas, visuales y respiratorias
• Análisis de la contaminación del medioambiente
• Empresas que cumplen con la ISO 14001 en Bolivia'),
  ('Carpintería en Madera y Metal', '4°', 'INGLÉS TÉCNICO MACHINES AND EQUIPMENTS', '• Types of machines and equipments Specific information (equipments and machines) Maintenance and procedures Special vocabulary Exercises and activities
• Technical worksheets
• Technical processes sociocomunitarios, conocimientos teórico prácticos de trabajo, el plano y la planificación general de la de emprendimiento productivo e innovación tecnológica, de la matriz productiva y la reactivación económica proceso de construcción de mobiliario, asumiendo una máquinas y equipos industriales necesarios, de acuerdo a las especificaciones técnicas del proyecto'),
  ('Carpintería en Madera y Metal', '4°', 'INTRODUCCIÓN A LA CARPINTERÍA EN MADERA Y METAL', '• Conceptualización e importancia de la carpintería en madera y metal Especialidades de la carpintería en madera Especialidades de la carpintería en metal'),
  ('Carpintería en Madera y Metal', '4°', 'LA MADERA Y SUS DERIVADOS', '• Concepto
• Estructura de la madera
• Composición básica de la madera, propiedades físicas y enfermedades de la madera'),
  ('Carpintería en Madera y Metal', '4°', 'TRATAMIENTO DE LA MADERA PLANCHA LISA Y PERFILES DE METAL', '• Medidas de plancha lisa superficie y espesor
• Tipos de perfiles, angulares, tubos y rectangulares'),
  ('Carpintería en Madera y Metal', '4°', 'COMERCIALIZACIÓN DE LA MADERA Y METAL', '• Formas de ventas de la madera
• Cubicación de la madera Ejercicios de aplicación Formas de venta de metales toneladas, hojas, barras y espesores'),
  ('Carpintería en Madera y Metal', '4°', 'DIBUJO TÉCNICO APLICADO EN MADERA Y METAL', '• Conocimiento y descripción de los instrumentos de precisión del dibujo
• Clases de líneas en dibujo técnico diversos trazos
• Construcción de figuras planas y proyecciones
• Dibujo geométrico'),
  ('Carpintería en Madera y Metal', '4°', 'UNIONES Y ENSAMBLES EN MADERA', '• Ensamble simple y compuesto
• Clases de ensambles
• Ensamble a media madera
• Ensamble de caja y espiga
• Ensamble de cola de milano
• Ensamble de horquilla
• Uniones con tarugos y tornillos'),
  ('Carpintería en Madera y Metal', '4°', 'CONTROL DE CALIDAD EN OBRA', '• Ensayos del hormigón fresco
• Ensayos in situ
• Consistencia del Hormigón'),
  ('Carpintería en Madera y Metal', '4°', 'NOCIONES DE MECÁNICA DE SUELOS Y ENSAYOS', '• Capacidad portante del terreno'),
  ('Carpintería en Madera y Metal', '4°', 'DEFENSA DE GRADO', '• Ejecución de las modalidades de graduación
• Defensa de grado plenos, capaces de construir muebles, aberturas y obra, aplicando los criterios de seguridad establecidos orientados a la preservación de la Madre Tierra del Estado Plurinacional de Bolivia. visión integral con actitud crítica. utilizando normas de higiene, seguridad y de mobiliario, demostrando responsabilidad y orden en'),
  ('Carpintería en Madera y Metal', '4°', 'CILINDRADO DE PLANCHAS Y PERFILES', '• Cilindrado de plancha lisa
• Cilindrado de tubos redondos
• Cilindrado de tubos rectangulares Práctica de taller'),
  ('Carpintería en Madera y Metal', '4°', 'TECNOLOGÍA DE LAS HERRAMIENTAS Y NORMAS DE SEGURIDAD INDUSTRIAL', '• Herramientas: - De golpe - De aserrado - De sujeción - De cepillado - De desbaste - De medida (SMD y SI) trazo y verificación
• Auxiliares
• Alicates de presión alicates de punta
• Sisalla manual
• Práctica de taller'),
  ('Carpintería en Madera y Metal', '4°', 'MÁQUINAS PORTÁTILES PARA MADERA', '• Sierra circular Sierra caladora Cepillo eléctrico Router (fresadora portátil) Lijadora de banda y orbital Taladro manual'),
  ('Carpintería en Madera y Metal', '4°', 'MÁQUINAS PORTÁTILES PARA METAL', '• Amoladora
• Taladro manual
• Arco electrónico portátil
• Soldadura de punto portátil'),
  ('Carpintería en Madera y Metal', '4°', 'TECNOLOGÍA DE LAS MÁQUINAS', '• Concepto de maquinaria
• Partes elementales de todo maquina
• Normas de seguridad de las maquinarias'),
  ('Carpintería en Madera y Metal', '5°', 'TRANSFORMACIÓN DE LA MATRIZ PRODUCTIVA', '• Cadena productiva
• sectores generadores de ingresos y empleo.
• Independencia económica'),
  ('Carpintería en Madera y Metal', '5°', 'SEGURIDAD INDUSTRIAL Y MANTENIMIENTO I', '• Seguridad industrial laboral
• Normas de seguridad
• Mantenimiento (correctivo, preventivo y Predictivo) de máquinas y herramientas manuales'),
  ('Carpintería en Madera y Metal', '5°', 'TALLER DE MÁQUINAS INDUSTRIALES PARA MADERA', '• Sierra sin fin Sierra circular Tupi
• Regroseadora
• Cepilladora
• Escuadradora
• Torno'),
  ('Carpintería en Madera y Metal', '5°', 'ARITMÉTICA Y GEOMETRÍA', '• Regla de tres simple y compuesta
• Cálculo de área y volumen
• Triangulo y relaciones trigonométricas
• Teorema de Pitágoras
• Aplicaciones'),
  ('Carpintería en Madera y Metal', '5°', 'CUBICACIONES I', '• Formula de cubicación
• Práctica de aplicación'),
  ('Carpintería en Madera y Metal', '5°', 'OFIMÁTICA APLICADA', '• Procesadores de texto
• Hojas de cálculo
• Presentaciones multimedia
• Aplicaciones de la ofimática aplicada'),
  ('Carpintería en Madera y Metal', '5°', 'INGLÉS TÉCNICO MACHINES AND EQUIPMENTS', '• Types of machines and equipments
• Specific information (equipments and machines)
• Maintenance and procedures
• Special vocabulary
• Exercises and activities Technical worksheets Technical processes'),
  ('Carpintería en Madera y Metal', '5°', 'TALLER DE MÁQUINAS INDUSTRIALES PARA METAL', '• Arco eléctrico
• Equipo de soldadura oxiacetileno
• Soldadora de punto eléctrico
• Soldadura de TIG y MIG
• Plegadora de plancha lisa
• Plegadora de tubos
• Práctica de taller'),
  ('Carpintería en Madera y Metal', '5°', 'MANEJO DE MÁQUINAS PORTÁTILES, MAQUINARIA Y HERRAMIENTAS MANUALES', '• Máquinas portátiles: sierra circular, sierra caladora, cepillo eléctrico, router (tupi), lijadora de banda y orbital, taladro manual Práctica de taller'),
  ('Carpintería en Madera y Metal', '5°', 'DIBUJO TÉCNICO ESPECIALIZADO I DISEÑO Y LECTURA DE PLANOS', '• Clases de escalas
• Proyectos de trabajo anual diseños de diferentes intenciones de muebles u otros.
• Croquis, plano en escala, despiece y cálculo de materiales
• Práctica de taller'),
  ('Carpintería en Madera y Metal', '5°', 'COSTOS Y PRESUPUESTOS', '• Reforzamiento de cubicación de la madera
• Cálculo de material de trabajo (madera)
• Cálculo de otros materiales (pegamentos, barnices, etc)
• Depreciación de maquinarias y herramienta'),
  ('Carpintería en Madera y Metal', '5°', 'PRÁCTICA DE TALLER CONSTRUCCIÓN DE MUEBLE EN PLANCHA LISA', '• Trazado en plancha lisa Cortes con sisalla y tijeras Picado de ángulos
• Plegado de piezas
• Armado de piezas
• Práctica de taller'),
  ('Carpintería en Madera y Metal', '5°', 'MATERIALES AUXILIARES DE TRABAJO', '• Cola, carpicola, diferentes pegamentos
• Lijas de diferentes números
• Lijas de agua
• Clavos, tornillos de diferentes medidas
• Preparado de masillas'),
  ('Carpintería en Madera y Metal', '5°', 'TÉCNICAS DE ACABADO EN MADERA Y PROCESO DE APLICACIÓN', '• Barnices a base de nitrocelulosa brillo y mate
• Tintes de agua
• tintes a base de alcohol
• tintes químicos
• Técnicas de acabados
• Laqueado, vitrificado, envejecido, craquelado
• Práctica de taller'),
  ('Carpintería en Madera y Metal', '5°', 'TÉCNICAS DE ACABADO EN METAL Y PROCESO DE APLICACIÓN', '• Amolado y limado de piezas Lavado de estructuras Limpieza de estructura Aplicación de pinturas (liquidas, electroestática) Secado al ambiente y horno'),
  ('Carpintería en Madera y Metal', '5°', 'PRÁCTICA DE TALLER', '• Ejecución y proceso de trabajo de proyecto anual
• Manipulación y uso específico herramientas manuales y eléctricas
• Manipulación y uso específico de cada de Maquinarias
• Ejecución y construcción del proyecto anual de trabajos por grupos (despiece en madera, armado de piezas, acabado)
• Construcción de muebles'),
  ('Carpintería en Madera y Metal', '5°', 'CREATIVIDAD, INNOVACIÓN Y EMPRENDEDURISMO', '• Creatividad e innovación Emprendimiento Cualidades de un emprendedor Estudio de mercado Modelo de negocio
• Plan de negocio
• De la idea a la acción'),
  ('Carpintería en Madera y Metal', '5°', 'MODALIDADES DE GRADUACIÓN EN EL BACHILLERATO TÉCNICO HUMANÍSTICO', '• Modalidades de graduación - Proyecto de Emprendimiento Productivo - Proyecto de Innovación - Práctica Laboral Comunitaria
• Perfil de grado'),
  ('Carpintería en Madera y Metal', '6°', 'SEGURIDAD INDUSTRIAL Y MANTENIMIENTO II', '• Seguridad Industrial Laboral
• Normas de Seguridad
• Mantenimiento de máquinas (de nuestro contexto socioproductivo)'),
  ('Carpintería en Madera y Metal', '6°', 'MANTENIMIENTO DE HERRAMIENTAS AFILADO DE ACCESORIOS', '• Importancia del mantenimiento
• Afilado de sierras
• El triscado (trabado) de dientes de sierras
• Afilado de cuchillas y fresas'),
  ('Carpintería en Madera y Metal', '6°', 'TECNOLOGÍA DE LAS MÁQUINAS', '• aplicación específica de cada máquina Seguridad industrial en el uso de las máquinas y área de trabajo
• práctica de trabajos con las diferentes máquinas del taller'),
  ('Carpintería en Madera y Metal', '6°', 'CUBICACIONES II', '• Uso constante de la fórmula de cubicación
• Formula de cubicación abreviada
• Práctica de aplicación'),
  ('Carpintería en Madera y Metal', '6°', 'CONTROL DE CALIDAD DE MUEBLES EN MADERA Y METAL', '• Sistema de gestión de calidad ISO 9001
• Análisis e importancia de la calidad del producto
• Técnicas para mejorar la calidad
• Sistema de gestión ambiental ISO 14001'),
  ('Carpintería en Madera y Metal', '6°', 'ELABORACIÓN Y GESTIÓN DE PROYECTOS SOCIOPRODUCTIVOS EN MADERA Y METAL', '• Objetivo del proyecto (general y especifico
• Planteamiento del proyecto y fundamentación
• Costos y presupuestos'),
  ('Carpintería en Madera y Metal', '6°', 'DIBUJO TÉCNICO ESPECIALIZADO II LECTURA DE PLANOS', '• Interpretación de escalas
• Aplicaciones'),
  ('Carpintería en Madera y Metal', '6°', 'DISEÑO DE PROYECTO DE TRABAJO', '• Croquis
• Plano de trabajo
• Despiece
• Cálculos de materiales
• Presupuesto'),
  ('Carpintería en Madera y Metal', '6°', 'PROCESO DE CONSTRUCCIÓN DE MUEBLE EN MADERA Y METAL', '• Diferencia entre mueble macizo y mueble enchapado (bastidores) Muebles en derivados de la madera (trupán, melanina, multilaminado, etc)
• Maderas apropiadas para la construcción de un mueble'),
  ('Carpintería en Madera y Metal', '6°', 'PROCESO DE INSTALACIÓN DE HERRAJES', '• Uso específico de herramientas eléctricas
• Práctica de colocación de bisagras, picaportes, pispot, jaladores y rieles
• Colocación y ajuste de puertas
• Cajones de muebles'),
  ('Carpintería en Madera y Metal', '6°', 'PRÁCTICA DE TALLER', '• Inicio del trabajo anual como proyecto de grado
• Dibujo del plano del proyecto
• Despiece para preparar todas las piezas'),
  ('Carpintería en Madera y Metal', '6°', 'APLICACIÓN DE NUEVAS TECNOLOGÍAS DERIVADOS DE LA MADERA', '• Venestas, fibra de madera (cartón prensado)
• Placas enchapadas, rústicas y finas
• Tableros de aglomerados (rústicas, enchapados, etc.)
• Tableros de trupán o MDF (de media densidad)
• Melamina y tapacantos'),
  ('Carpintería en Madera y Metal', '6°', 'TRATAMIENTO SUPERFICIAL DE LA MADERA, TÉCNICAS DE DIFERENTES ACABADOS EN MADERA Y METAL', '• Tipos de acabados Fondos y selladores Barnizado Laqueado Craquelado
• Envejecido'),
  ('Carpintería en Madera y Metal', '6°', 'TRATAMIENTO Y RESTAURACIÓN DE METALES', '• Masillado
• Chapería de piezas
• Lijado y amolado de piezas
• Aplicación de pinturas'),
  ('Carpintería en Madera y Metal', '6°', 'PRÁCTICA DE TALLER', '• Ejecución y construcción del proyecto anual de trabajo por grupos
• Despiece en madera, armado de piezas y ejecución del trabajo
• Roperos, cómodas, catres, juegos de comedor, modulares pequeños y otros Ejecución, construcción y conclusión de trabajos anuales propuestos Aplicación y técnicas de acabado'),
  ('Carpintería en Madera y Metal', '6°', 'DEFENSA DE GRADO', '• Ejecución de las modalidades de graduación
• Defensa de grado'),
  ('Química Industrial', '4°', 'SEGURIDAD Y SALUD OCUPACIONAL', '• Normas de seguridad industrial; ISO 45001
• Normas técnicas para ambientes de trabajo
• Indumentaria e implementos de seguridad y bioseguridad - Equipos de protección personal - Protectores corporales y de extremidades
• Señalización de seguridad industrial
• Código de colores de seguridad industrial'),
  ('Química Industrial', '4°', 'PRIMEROS AUXILIOS', '• Los primeros auxilios
• Principios básicos y normas de actuación en primeros auxilios
• Reconocimiento de signos vitales y reanimación
• Material y locales de primeros auxilios
• Tipos de riesgos'),
  ('Química Industrial', '4°', 'DERECHO LABORAL', '• Derecho al trabajo y al empleo
• Ley General del Trabajo
• Responsabilidades y derechos del trabajador y empleador'),
  ('Química Industrial', '4°', 'SISTEMAS DE GESTIÓN AMBIENTAL ISO 14001', '• Sistemas de gestión ambiental ISO 14001
• Consumo y uso responsable de los recursos naturales
• Manejo eficiente del agua
• Ahorro de energía
• Manejo de residuos sólidos y líquidos
• Aplicación de políticas ambientales acústicas, visuales y respiratorias
• Análisis de la contaminación del medioambiente
• Empresas que cumplen con la ISO 14001 en Bolivia'),
  ('Química Industrial', '4°', 'MATEMÁTICA PARA QUÍMICA INDUSTRIAL', '• Proporcionalidad y porcentaje - Razones y proporciones - Magnitudes proporcionales - Regla de tres - Porcentaje
• Determinación de costos unitarios y costos de producción
• Determinación del punto de equilibrio Manejo de costos con hojas de cálculo'),
  ('Química Industrial', '4°', 'QUÍMICA GENERAL', '• Mezclas químicas
• Soluciones ideales
• Procesos físicos y químicos en la industria
• Conservantes químicos y naturales
• Tensoactivos
• Métodos de transferencia de masa, calentamiento y de separación de mezclas
• Calor y temperatura'),
  ('Química Industrial', '4°', 'MATERIALES Y EQUIPOS DE LABORATORIO', '• Normas de seguridad e higiene en el laboratorio de química
• Reconocimiento y clasificación de los materiales de laboratorio
• Limpieza de los materiales de laboratorio
• Función de los materiales y equipos de Laboratorio
• Lectura e interpretación de datos de equipos de laboratorio'),
  ('Química Industrial', '4°', 'QUÍMICA INORGÁNICA', '• Estructura atómica Enlace químico Nomenclatura de compuestos complejos Estequiometria
• Estudio de los principales compuestos C, H, O, N, S'),
  ('Química Industrial', '5°', 'INGLÉS TÉCNICO MACHINES AND EQUIPMENTS', '• Types of machines and equipments
• Specific information (equipments and machines)
• Maintenance and procedures
• Special vocabulary Exercises and activities
• Technical worksheets
• Technical processes'),
  ('Química Industrial', '5°', 'ANÁLISIS QUÍMICO CUALITATIVO', '• Introducción al análisis cualitativo
• Propiedades organolépticas de la materia
• Potencial hidrogeno
• Operaciones generales del análisis químico cualitativo
• Ensayos y reacciones por vía seca y vía húmeda
• Clasificación analítica de los cationes grupo I – II'),
  ('Química Industrial', '5°', '– III – IV – V', '• Control de calidad cualitativo'),
  ('Química Industrial', '5°', 'OPERACIONES Y PROCESOS UNITARIOS', '• Destilación Evaporación Absorción Extracción Oxidación y reducción
• Cristalización
• Combustión
• Fermentación
• Saponificación'),
  ('Química Industrial', '5°', 'QUÍMICA ORGÁNICA I', '• Hidrocarburos lineales y cíclicos Aminas y amidas Alcoholes Polímeros y plásticos Crakeo
• Biomasa'),
  ('Química Industrial', '5°', 'APLICACIÓN DE LA QUÍMICA INDUSTRIAL', '• Métodos en la industria química en diagramas de flujo
• Tratamiento de aguas
• Industria del cemento
• Industria de la cerámica
• Industria del vidrio
• Industria del ácido sulfúrico
• Industria del ácido clorhídrico
• Industria del ácido nítrico
• Industria del amoniaco
• Abonos químicos
• Industria de productos de limpieza
• Otros de acuerdo a las vocaciones productivas'),
  ('Química Industrial', '5°', 'OFIMÁTICA APLICADA', '• Procesadores de texto Hojas de cálculo
• Presentaciones multimedia
• Aplicaciones de la ofimática aplicada'),
  ('Química Industrial', '5°', 'MICROBIOLOGÍA INDUSTRIAL', '• Microbiología general Influencia del medio sobre los microorganismos Fermentación alcohólica y láctica Microbiología de alimentos Análisis microbiológico de los alimentos'),
  ('Química Industrial', '5°', 'CREATIVIDAD, INNOVACIÓN Y EMPRENDIMIENTO', '• Creatividad e innovación
• Emprendimiento
• Cualidades de un emprendedor
• Estudio de mercado
• Modelo de negocio
• Plan de negocio
• De la idea a la acción'),
  ('Química Industrial', '5°', 'MODALIDADES DE GRADUACIÓN EN EL BACHILLERATO TÉCNICO HUMANÍSTICO', '• Modalidades de graduación - Proyecto de Emprendimiento Productivo - Proyecto de Innovación - Práctica Laboral Comunitaria Perfil de grado'),
  ('Química Industrial', '6°', 'FISICOQUÍMICA APLICADA', '• Estudio de gases reales
• Propiedades de líquidos
• Calorimetría
• Espectroscopia
• Fotoquímica'),
  ('Química Industrial', '6°', 'QUÍMICA GENERAL II', '• Propiedades coligativas de la materia
• Equilibrio químico
• Equilibrio iónico'),
  ('Química Industrial', '6°', 'ANÁLISIS CUANTITATIVO', '• Introducción al análisis cuantitativo
• Análisis gravimétrico
• Análisis volumétrico
• Reacciones de precipitación
• Titulaciones óxido reducción
• Control de calidad cuantitativo'),
  ('Química Industrial', '6°', 'PROYECTOS', '• Técnicas de investigación y recolección de datos
• Tipos de proyecto'),
  ('Química Industrial', '6°', 'QUÍMICA ORGÁNICA II', '• Petroquímica
• Gas natural y petróleo
• Aceites y grasas
• Éteres y esteres.
• cidos sulfónicos y derivados
• Hidratos de carbono.
• Aminoácidos, péptidos y proteínas.
• Contaminantes orgánicos y tratamientos
• Aplicaciones en la productividad'),
  ('Mecánica Industrial', '4°', 'SEGURIDAD Y SALUD OCUPACIONAL', '• Normas de seguridad
• Normas técnicas para ambientes de trabajo
• Indumentaria e implementos de seguridad y bioseguridad - Equipos de protección personal - Protectores corporales y extremidades
• Normas y cuidados específicos
• Señalización de Seguridad
• Colores de seguridad
• Tipos de señales
• Prevención de incendios
• Primeros auxilios
• Principios básicos y normas de actuación en primeros auxilios
• Trabajo en taller
• Trabajo en altura
• Trabajo en campo
• Trabajo en lugares confinados'),
  ('Mecánica Industrial', '4°', 'DERECHO LABORAL', '• Derecho al trabajo y al empleo
• Ley General del Trabajo Responsabilidades y derechos del trabajador y empleador'),
  ('Mecánica Industrial', '4°', 'SISTEMAS DE GESTIÓN AMBIENTAL ISO 14001', '• Consumo y uso responsable de los recursos naturales
• Manejo eficiente del agua
• Ahorro de energía
• Manejo de residuos sólidos y líquidos
• Aplicación de políticas ambientales acústicas, visuales y respiratorias
• Análisis de la contaminación del medioambiente
• Empresas que cumplen con la ISO 14001 en Bolivia'),
  ('Mecánica Industrial', '4°', 'MÁQUINAS Y HERRAMIENTAS', '• Historia de las herramientas y máquinas y herramientas
• Diseño y uso de máquinas herramientas'),
  ('Mecánica Industrial', '4°', 'TECNOLOGÍA Y TALLER', '• Herramientas de sujeción: tornillos de banco y prensas
• Operaciones básicas de sujeción
• Operaciones en los tornillos de banco'),
  ('Mecánica Industrial', '4°', 'MECÁNICA DE BANCO', '• Limas, destornilladores, alicates y llaves
• Martillos, cinceles y cortafríos
• Arcos de sierra'),
  ('Mecánica Industrial', '4°', 'METROLOGÍA', '• Introducción
• Teorización
• Sistemas de medidas
• Instrumentos de medición
• Medidas ancestrales'),
  ('Mecánica Industrial', '4°', 'INSTRUMENTOS DE MEDIDA NO PRECISAS', '• Medición con regla Medición con flexómetro Medición con escuadras
• Medición con transportador'),
  ('Mecánica Industrial', '4°', 'MEDIDAS CON INSTRUMENTOS DE PRECISIÓN', '• Medición con calibrador vernier
• Micrómetro
• Reloj comparador
• Multímetro'),
  ('Mecánica Industrial', '4°', 'CUIDADOS PRESERVACIÓN DE LOS INSTRUMENTOS DE MEDICIÓN', '• Medidas de SST para la aplicación de Instrumentos de medición
• Demostración
• Experimentación o aplicación'),
  ('Mecánica Industrial', '4°', 'INSTRUMENTOS DE TRAZADO', '• Trazado: plano y trazado al aire
• Instrumentos de trazado: reglas, escuadras, gramiles, niveles y granetes'),
  ('Mecánica Industrial', '4°', 'DIBUJO TÉCNICO Y LECTURA DE PLANOS', '• Reconocimiento de símbolos
• Elaboración de un cajetín o carimbo y plegado de plano'),
  ('Mecánica Industrial', '4°', 'HERRAMIENTAS Y MÁQUINAS MANUALES DE CORTE', '• Tijeras, clasificación y técnicas
• Técnicas de trabajo
• Técnicas de operación con las herramientas y equipos
• Cizallas manuales, cortes rectas y curvas
• Cizallas mecánicas. de aire comprimidos, guillotina y sacabocados'),
  ('Mecánica Industrial', '4°', 'NORMAS DE SEGURIDAD EN EL MANEJO DE MÁQUINAS', '• Señalética Ergonomía'),
  ('Mecánica Industrial', '4°', 'ROSCADO MANUAL', '• Machos y tarrajas
• Tablas de roscar'),
  ('Mecánica Industrial', '5°', 'DERECHO LABORAL', '• Derecho al trabajo y al empleo
• Ley General del Trabajo Responsabilidades y derechos del trabajador y empleador'),
  ('Mecánica Industrial', '5°', 'SISTEMAS DE GESTIÓN AMBIENTAL ISO 14001', '• Consumo y uso responsable de los recursos naturales
• Manejo eficiente del agua
• Ahorro de energía
• Manejo de residuos sólidos y líquidos
• Aplicación de políticas ambientales acústicas, visuales y respiratorias
• Análisis de la contaminación del medioambiente
• Empresas que cumplen con la ISO 14001 en Bolivia'),
  ('Mecánica Industrial', '5°', 'TRATAMIENTOS TÉRMICOS Y ALEACIONES', '• Metales tecnológicos en la industria
• Calentamiento, punto crítico inferior y superior del tratamiento térmico Variación de propiedades de las aleaciones Curvas de enfriamiento de los materiales'),
  ('Mecánica Industrial', '5°', 'SOLDADURA EN PROCESOS INDUSTRIALES', '• Soldadura blanda
• Soldadura con estaño
• Soldadura oxiacetilénica (autógena)'),
  ('Mecánica Industrial', '5°', 'SOLDADURA ELÉCTRICA Y MÁQUINAS DE SOLDAR', '• Soldadura eléctrica con electrodo revestido'),
  ('Mecánica Industrial', '5°', '(SMAW)', '• Soldadura eléctrica con electrodo no revestido'),
  ('Mecánica Industrial', '5°', '(GMAW, GTAW) TÉCNICAS Y NORMAS SOBRE POSICIONES DE TRABAJO EN SOLDADURA (IBNORCA)', '• Posición plano horizontal (1–G)
• Posición cornisa (2–G) Posición vertical ascendente y descendente (3– G) Posición sobre cabeza (4–G)'),
  ('Mecánica Industrial', '5°', 'METROLOGÍA', '• Introducción
• Teorización
• Sistemas de medidas
• Instrumentos de medición
• Medidas ancestrales'),
  ('Mecánica Industrial', '5°', 'INSTRUMENTOS DE MEDIDA NO PRECISAS', '• Medición con regla Medición con flexómetro Medición con escuadras
• Medición con transportador'),
  ('Mecánica Industrial', '5°', 'MEDIDAS CON INSTRUMENTOS DE PRECISIÓN', '• Medición con calibrador vernier
• Micrómetro
• Reloj comparador
• Multímetro'),
  ('Mecánica Industrial', '5°', 'CUIDADOS PRESERVACIÓN DE LOS INSTRUMENTOS DE MEDICIÓN', '• Medidas de SST para la aplicación de Instrumentos de medición
• Demostración
• Experimentación o aplicación capacidades orientadas a iniciativas productivas los componentes necesarios para cubrir la demanda práctica del taller, demostrando responsabilidad, prudencia'),
  ('Mecánica Industrial', '5°', 'TIPOS DE ELECTRODOS', '• Electrodos revestidos y funciones
• Cálculo de amperaje, clasificación y codificación según norma AWS Selección y aplicación correcta del electrodo: Material base: espesor, forma, tipo de junta'),
  ('Mecánica Industrial', '5°', 'ELECTRICIDAD EN LA INDUSTRIA', '• Corriente continua
• Corrientes alterna'),
  ('Mecánica Industrial', '5°', 'CIRCUITOS ELÉCTRICOS', '• Circuito elemental
• Circuito en serie
• Circuito en paralelo
• Circuito mixto'),
  ('Mecánica Industrial', '5°', 'CONEXIONES ELÉCTRICAS', '• Monofásico
• Trifásico'),
  ('Mecánica Industrial', '5°', 'CIRCUITOS DE CONTROL ELÉCTRICO', '• Circuito de control de mando Circuito de fuerza Aplicación práctica en una maquina'),
  ('Mecánica Industrial', '5°', 'DIBUJO TÉCNICO Y AUTOCAD', '• Diseño de estructuras metálicas
• Tipos de perfiles
• Cálculo estructural
• Tipos estructuras
• AutoCAD
• Diseños planos'),
  ('Mecánica Industrial', '5°', 'NORMAS DE SEGURIDAD EN EL MANEJO DE MÁQUINAS', '• Señalética Ergonomía'),
  ('Mecánica Industrial', '5°', 'ROSCADO MANUAL', '• Machos y tarrajas
• Tablas de roscar e innovadoras, respondiendo a las necesidades y de su contexto, asumiendo con responsabilidad su y resguardo hacia su integridad física y la de sus'),
  ('Mecánica Industrial', '5°', 'EQUIPOS BÁSICOS EN UNA MAESTRANZA', '• Torno
• Fresadora
• Taladro de banco Amoladora Ingletadora Esmeril Prensa hidráulica
• Plegadora
• Cepilladora'),
  ('Mecánica Industrial', '5°', 'MANTENIMIENTO MÁQUINAS', '• Tipos de mantenimiento
• Fichas técnicas y kardex
• Lubricantes'),
  ('Mecánica Industrial', '5°', 'CREATIVIDAD, INNOVACIÓN Y EMPRENDIMIENTO', '• Creatividad e innovación
• Emprendimiento
• Cualidades de un emprendedor
• Estudio de mercado Modelo de negocio Plan de negocio De la idea a la acción'),
  ('Mecánica Industrial', '5°', 'MODALIDADES DE GRADUACIÓN EN EL BACHILLERATO TÉCNICO HUMANÍSTICO', '• Modalidades de graduación - Proyecto de Emprendimiento Productivo - Proyecto de Innovación - Práctica Laboral Comunitaria
• Perfil de grado'),
  ('Mecánica Industrial', '6°', 'EL TORNO EN LA INDUSTRIA', '• Tipos de torno y descripción
• Normas de seguridad en el manejo del torno
• Montaje, nivelación y verificación del torno
• Ajustes en torno
• Afilado de cuchillas'),
  ('Mecánica Industrial', '6°', 'OPERACIONES EN EL TORNO MECÁNICO', '• Cilindrado
• Refrentado
• Torneado cónico
• Tronzado
• Torneado de forma Tipos de rosca Moleteado Roscado en el torno'),
  ('Mecánica Industrial', '6°', 'SISTEMA DE ROSCAS EN EL TORNO', '• Clasificación de roscas
• Técnicas y métodos de roscado exterior e interior
• Técnicas de verificación plantillas y cuenta hilos'),
  ('Mecánica Industrial', '6°', 'CONTABILIDAD BÁSICA APLICADA A UNIDAD PRODUCTIVA', '• Diferencia entre ingresos, egresos, costos, gastos y perdidas
• Elementos del costo de un producto (materiales, costos indirectos de producción y utilidades)
• Presupuesto'),
  ('Mecánica Industrial', '6°', 'NORMAS DE CALIDAD', '• ISO 9001
• ISO 14001
• Aplicación a los proceso productivos'),
  ('Mecánica Industrial', '6°', 'INGLÉS TÉCNICO MACHINES AND EQUIPMENTS', '• Types of machines and equipments Specific information (equipments and machines) Maintenance and procedures
• Special vocabulary
• Exercises and activities
• Technical worksheets
• Technical processes'),
  ('Mecánica Industrial', '6°', 'APLICACIÓN DE PROYECTO DE EMPRENDIMIENTO PRODUCTIVO', '• Introducción
• Generación de emprendimientos
• La micro y mediana empresa'),
  ('Mecánica Industrial', '6°', 'DEFENSA DE GRADO', '• Ejecución de las modalidades de graduación
• Defensa de grado'),
  ('Electricidad Industrial', '4°', 'SEGURIDAD Y SALUD OCUPACIONAL', '• Normas de seguridad industrial; ISO 45001
• Normas técnicas para ambientes de trabajo
• Indumentaria e implementos de seguridad y bioseguridad - Equipos de protección personal - Protectores corporales y de extremidades
• Señalización de seguridad industrial Código de colores de seguridad industrial'),
  ('Electricidad Industrial', '4°', 'PRIMEROS AUXILIOS', '• Los primeros auxilios
• Principios básicos y normas de actuación en primeros auxilios
• Reconocimiento de signos vitales y reanimación
• Material y locales de primeros auxilios
• Tipos de riesgos'),
  ('Electricidad Industrial', '4°', 'DERECHO LABORAL', '• Derecho al trabajo y al empleo
• Ley General del Trabajo
• Responsabilidades y derechos del trabajador y empleador'),
  ('Electricidad Industrial', '4°', 'SISTEMAS DE GESTIÓN AMBIENTAL ISO 14001', '• Sistemas de gestión ambiental ISO 14001
• Consumo y uso responsable de los recursos naturales
• Manejo eficiente del agua
• Ahorro de energía
• Manejo de residuos sólidos y líquidos
• Aplicación de políticas ambientales acústicas, visuales y respiratorias
• Análisis de la contaminación del medioambiente
• Empresas que cumplen con la ISO 14001 en Bolivia'),
  ('Electricidad Industrial', '4°', 'MAGNITUDES ELÉCTRICAS', '• Introducción
• Cargas eléctricas
• Tensión y voltaje
• Intensidad de corriente
• Resistencia eléctrica
• Potencia eléctrica'),
  ('Electricidad Industrial', '4°', 'HERRAMIENTAS BÁSICAS DEL ELECTRICISTA', '• Herramientas
• Alicates (universal, corte y punta)
• Destornilladores (plano y estrella)
• Destornillador detector de corriente
• Pelacables
• Remachadora
• Flexómetro
• Martillo del electricista
• Pasa cable Cinta aislante Elementos complementarios'),
  ('Electricidad Industrial', '4°', 'MEDIDAS ELÉCTRICAS', '• Generalidades en medidas Errores sobre las medidas Errores en los instrumentos Equipos de medida - Ohmímetro - Voltímetro - Amperímetro - Pinza amperimétrica - Instrumentos eléctricos de medición (multitester digital y analógico) - Vatímetro - Telurómetro'),
  ('Electricidad Industrial', '4°', 'ENERGÍAS ALTERNATIVAS Y SU TRANSFORMACIÓN A ENERGÍA ELÉCTRICA', '• Tipos de energía Energía fotovoltaica
• Energía eólica
• Energía hidráulica
• Energía geotérmica'),
  ('Electricidad Industrial', '4°', 'DIBUJO DE ESPECIALIDAD', '• Normas nacionales e internacionales Simbología eléctrica Diseño de planos arquitectónicos Diseño de planos eléctricos Lectura e interpretación de planos eléctricos'),
  ('Electricidad Industrial', '4°', 'MAGNETISMO Y ELECTROMAGNETISMO', '• Imanes
• Propiedades magnéticas
• Clases de imanes
• Campo magnético (bobinas)
• Inducción magnética (FEM)'),
  ('Electricidad Industrial', '4°', 'PILAS ELÉCTRICAS', '• Partes constitutivas Principio de funcionamiento
• Acoplamiento (serie y paralelo)'),
  ('Electricidad Industrial', '4°', 'BATERÍAS Y ACUMULADORES ACIDO DE PLOMO', '• Introducción
• Partes de la batería
• Componentes de funcionamiento
• Acoplamientos'),
  ('Electricidad Industrial', '5°', 'TEORÍA ELECTRÓNICA', '• Producción de la electricidad.
• Corriente eléctrica
• Conductores eléctricos
• Codificación de conductores AWG, CM y MCM
• Tipos de aislantes y sus propiedades
• Análisis del circuito eléctrico ( en serie, paralelo y mixto)
• Ley de Ohm.
• Ley de potencias
• Ley de Kirchhoff
• Prácticas de aplicación'),
  ('Electricidad Industrial', '5°', 'EMPALMES DE CONDUCTORES ELÉCTRICOS', '• Tipos de empalmes
• Empalme sencillo
• Empalme wester unión
• Empalme de T o derivación Tipos de empalmes trenzados Empalme anudado Tipos de empalme en derivación Empalme de accesorios
• Empalme recto britania
• Empalme de un cable en derivación
• Empalme telefónico
• Empalme unión doble vuelta'),
  ('Electricidad Industrial', '5°', 'CORRIENTE ALTERNA', '• Generación de CA
• Función periódica
• Función senoidal
• Valor medio y eficaz'),
  ('Electricidad Industrial', '5°', 'IMPEDANCIA ELÉCTRICA', '• Circuito inductivo
• Circuito capacitivo
• Circuito RL Circuito RC Ejercicios de aplicación'),
  ('Electricidad Industrial', '5°', 'INTRODUCCIÓN A LAS INSTALACIONES DOMICILIARIAS', '• Introducción
• Normas y reglamento de trabajo en instalaciones eléctricas domiciliarias (norma'),
  ('Electricidad Industrial', '5°', 'NB777, DIN, UNE, ANSI)', '• Uso de herramientas del electricista
• Tipos de esquemas en instalaciones eléctricas (unifilar, multifilar)
• Elaboración de planos eléctricos'),
  ('Electricidad Industrial', '5°', 'INSTALACIONES ELÉCTRICAS DOMICILIARIAS I', '• Acometidas según NB777
• Contador de energía eléctrica (digital y analógico)
• Cuadros de control y protección
• Descripción general de los cuadros eléctricos
• Elementos y componentes de los tableros Tipos de montajes Protección puesta a tierra Realización de esquemas en prácticas eléctricas con lámparas incandescentes'),
  ('Electricidad Industrial', '5°', 'ELECTRÓNICA BÁSICA', '• Resistores lineales y no lineales
• Condensadores
• Rectificadores
• Transistores
• Tiristores
• Triac
• Circuitos integrados
• Elaboración de proyectos electrónicos'),
  ('Electricidad Industrial', '5°', 'INGLÉS TÉCNICO MACHINES AND EQUIPMENTS', '• Types of machines and equipments
• Specific information (equipments and machines)
• Maintenance and procedures Special vocabulary
• Exercises and activities
• Technical worksheets
• Technical processes'),
  ('Electricidad Industrial', '5°', 'ROBÓTICA BÁSICA', '• Lenguaje de programación Arduino
• Componentes de accionamiento (sensores, motores no convencionales) Aplicación con micro controlador Arduino Formas de ruteo y programación Ejemplos aplicados (seguidores de línea, evasores de obstáculos y seguidores de luz) Proyectos de robótica'),
  ('Electricidad Industrial', '5°', 'CREATIVIDAD, INNOVACIÓN Y EMPRENDIMIENTO', '• Creatividad e innovación
• Emprendimiento
• Cualidades de un emprendedor
• Estudio de mercado
• Modelo de negocio
• Plan de negocio
• De la idea a la acción'),
  ('Electricidad Industrial', '5°', 'MODALIDADES DE GRADUACIÓN EN EL BACHILLERATO TÉCNICO HUMANÍSTICO', '• Modalidades de graduación - Proyecto de Emprendimiento Productivo - Proyecto de Innovación - Práctica Laboral Comunitaria Perfil de grado'),
  ('Electricidad Industrial', '6°', 'LUMINOTECNIA', '• Magnitudes y medidas
• Luz y visión
• Fotometría del color
• Lámparas y luminarias
• Tipos de lámparas
• Iluminación de interiores Métodos de cálculo Iluminación de exteriores'),
  ('Electricidad Industrial', '6°', 'INSTALACIONES ELÉCTRICAS DOMICILIARIAS II', '• Introducción
• Circuitos derivados
• Circuitos de iluminación
• Circuitos de tomacorrientes
• Circuitos de fuerza
• Elaboración de esquemas y prácticas con: lámparas incandescentes
• Elaboración de esquemas y prácticas con: lámparas fluorescentes y leds
• Elaboración de esquemas y prácticas con: tomacorrientes'),
  ('Electricidad Industrial', '6°', 'DOMÓTICA', '• Introducción
• Elementos y componentes
• Tipos de sensores
• Tipos de controladores (reloj digital y analógico)'),
  ('Electricidad Industrial', '6°', 'REPARACIÓN DE ARTEFACTOS ELECTRODOMÉSTICOS', '• Reparación de artefactos resistivos. Planchas eléctricas Duchas eléctricas. Detección de fallas.
• Cambio de repuestos y accesorios'),
  ('Electricidad Industrial', '6°', 'REPARACIÓN DE ARTEFACTOS INDUCTIVOS', '• Licuadoras
• Ventiladoras
• Zumidoras
• Refrigerador'),
  ('Electricidad Industrial', '6°', 'MOTORES MONOFÁSICOS Y TRIFÁSICOS', '• Clasificación'),
  ('Electricidad Industrial', '6°', 'CUADROS DE CONTROL Y PROTECCIÓN INDUSTRIAL', '• Descripción general de tableros eléctricos
• Elementos y componentes de los tableros
• Tipos de montaje (estrella y delta)
• Esquemas eléctricos industriales'),
  ('Electricidad Industrial', '6°', 'INSTALACIONES INDUSTRIALES', '• Control de motores eléctricos Selección de elementos de protección - Fusibles - Interruptor automático magnético - Relé de protección de desequilibrio
• Arranque de motores eléctricos - Arranque directo para motores monofásicos - Arranque directo para motores trifásicos - Arranque con inversión de giro - Arranque estrella y triangulo
• Proyecto de instalación en baja tensión'),
  ('Electricidad Industrial', '6°', 'AUTOMATIZACIÓN INDUSTRIAL BÁSICA', '• Esquemas eléctricos industriales'),
  ('Electrónica', '4°', 'SEGURIDAD Y SALUD OCUPACIONAL', '• Normas de seguridad
• Normas técnicas para ambientes de trabajo
• Indumentaria e implementos de seguridad y bioseguridad - Equipos de protección personal - Protectores corporales y extremidades
• Normas y cuidados específicos
• Señalización de seguridad
• Colores de seguridad
• Tipos de señales
• Prevención de incendios
• Primeros auxilios
• Principios básicos y normas de actuación en primeros auxilios'),
  ('Electrónica', '4°', 'DERECHO LABORAL', '• Derecho al trabajo y al empleo Ley General del Trabajo Responsabilidades y derechos del trabajador y empleador'),
  ('Electrónica', '4°', 'SISTEMAS DE GESTIÓN AMBIENTAL ISO 14001', '• Consumo y uso responsable de los recursos naturales
• Manejo eficiente del agua
• Ahorro de energía
• Manejo de residuos sólidos y líquidos
• Aplicación de políticas ambientales acústicas, visuales y respiratorias
• Análisis de la contaminación del medioambiente
• Empresas que cumplen con la ISO 14001 en Bolivia'),
  ('Electrónica', '4°', 'INTRODUCCIÓN A LA ELECTRÓNICA', '• Introducción
• Antecedentes históricos de la electrónica
• La automática
• Avanzando a una nueva era'),
  ('Electrónica', '4°', 'MATEMÁTICA APLICADA A ELECTRÓNICA I', '• Proporcionalidad y porcentaje - Razones y proporciones - Magnitudes proporcionales - Regla de tres - Porcentaje
• Aplicaciones a la electrónica'),
  ('Electrónica', '4°', 'MANEJO APLICACIÓN DE DISPOSITIVOS MÓVILES O CALCULADORAS PARA LA TECNOLOGÍA ELECTRÓNICA', '• Texas instruments voyage 200 HP prime'),
  ('Electrónica', '4°', 'COMPONENTES ELECTRÓNICOS', '• Componentes electrónicos y sus funciones
• Laboratorio'),
  ('Electrónica', '4°', 'FÍSICA PARA ELECTRÓNICA', '• Magnetismo Electrostática
• Electromagnetismo.
• Radiación electromagnética'),
  ('Electrónica', '4°', 'PRODUCTO TECNOLÓGICO CON ELECTROIMÁN', '• Relé
• Cerradura eléctrica'),
  ('Electrónica', '5°', 'MATEMÁTICA APLICADA A ELECTRÓNICA II', '• Algebra lineal aplicada Números complejos
• Geometría analítica y del espacio'),
  ('Electrónica', '5°', 'ANÁLISIS DE CIRCUITOS', '• Definiciones y unidades
• Circuitos en serie, paralelo y mixto
• Métodos de análisis de circuitos
• Teoremas de redes
• Análisis en régimen transitorio'),
  ('Electrónica', '5°', 'ELECTRÓNICA ANALÓGICA', '• El diodo semiconductor El transistor bipolar (BJT) Amplificadores de potencia Fuentes reguladas
• Circuitos integrados'),
  ('Electrónica', '5°', 'PRODUCTO DE CIRCUITOS ANALÓGICOS BÁSICOS', '• Generador de onda cuadrada con el CI NE555
• Amplificador de audio con el CI LM380N'),
  ('Electrónica', '5°', 'INSTRUMENTOS Y COMPONENTES ELECTRÓNICOS PARA LA PRODUCCIÓN', '• Unidades de medida en electrónica
• Instrumentos básicos de medición
• Técnicas de soldadura
• Componentes pasivos
• Resistores especiales (LDR, TDR y VDR)
• Capacitores polarizados y no polarizados
• Componentes activos
• Diseño y montaje de circuitos impresos
• El osciloscopio y generador de funciones'),
  ('Electrónica', '5°', 'PRODUCTO TECNOLÓGICO', '• Fuente regulable de 0 a 30V Fuente simétrica de +12V/-12V'),
  ('Electrónica', '5°', 'INGLÉS TÉCNICO MACHINES AND EQUIPMENTS', '• Types of machines and equipments
• Specific information (equipments and machines)
• Maintenance and procedures Special vocabulary
• Exercises and activities
• Technical worksheets
• Technical processes'),
  ('Electrónica', '5°', 'ELECTRÓNICA DIGITAL', '• Conceptos digitales Sistemas de numeración, operaciones y códigos
• Compuertas lógicas
• Algebra de boole y simplificación lógica
• Circuitos combinacionales
• Dispositivos lógico programables
• Simuladores (programas de simulación en software)'),
  ('Electrónica', '5°', 'PRODUCTO DE CIRCUITOS DIGITAL BÁSICOS', '• Semáforo Decodificador BCD a 7 segmentos'),
  ('Electrónica', '5°', 'CREATIVIDAD, INNOVACIÓN Y EMPRENDIMIENTO', '• Creatividad e innovación
• Emprendimiento
• Cualidades de un emprendedor
• Estudio de mercado
• Modelo de negocio
• Plan de negocio
• De la idea a la acción'),
  ('Electrónica', '5°', 'MODALIDADES DE GRADUACIÓN EN EL BACHILLERATO TÉCNICO HUMANÍSTICO', '• Modalidades de graduación - Proyecto de Emprendimiento Productivo - Proyecto de Innovación - Práctica laboral comunitaria
• Perfil de grado'),
  ('Electrónica', '6°', 'ANÁLISIS DE CIRCUITOS', '• Definiciones y unidades
• Circuitos en serie, paralelo y mixto
• Métodos de análisis de circuitos
• Teoremas de redes
• Análisis en régimen transitorio'),
  ('Electrónica', '6°', 'ELECTRÓNICA ANALÓGICA', '• El diodo semiconductor El transistor bipolar (BJT) Amplificadores de potencia Fuentes reguladas
• Circuitos integrados'),
  ('Electrónica', '6°', 'PRODUCTO DE CIRCUITOS ANALÓGICOS BÁSICOS', '• Generador de onda cuadrada con el CI NE555
• Amplificador de audio con el CI LM380N'),
  ('Electrónica', '6°', 'PRODUCTO TECNOLÓGICO', '• Fuente regulable de 0 a 30V Fuente simétrica de +12V/-12V'),
  ('Electrónica', '6°', 'INGLÉS TÉCNICO MACHINES AND EQUIPMENTS', '• Types of machines and equipments
• Specific information (equipments and machines)
• Maintenance and procedures Special vocabulary
• Exercises and activities
• Technical worksheets
• Technical processes dispositivos electrónicos, planifica y desarrolla instalaciones de robótica y programación con capacidad crítica, contribuyendo en el ámbito de la electrónica, respondiendo locales, regionales y territoriales.'),
  ('Electrónica', '6°', 'PRODUCTO DE CIRCUITOS DIGITAL BÁSICOS', '• Semáforo Decodificador BCD a 7 segmentos'),
  ('Electrónica', '6°', 'CREATIVIDAD, INNOVACIÓN Y EMPRENDIMIENTO', '• Creatividad e innovación
• Emprendimiento
• Cualidades de un emprendedor
• Estudio de mercado
• Modelo de negocio
• Plan de negocio
• De la idea a la acción'),
  ('Electrónica', '6°', 'MODALIDADES DE GRADUACIÓN EN EL BACHILLERATO TÉCNICO HUMANÍSTICO', '• Modalidades de graduación - Proyecto de Emprendimiento Productivo - Proyecto de Innovación - Práctica laboral comunitaria
• Perfil de grado eléctricas en baja tensión, elabora prototipos de a la transformación de la matriz productiva a las demandas, problemáticas y necesidades del'),
  ('Electromecánica', '4°', 'MATEMÁTICA APLICADA A ELECTRÓNICA III', '• Ecuaciones diferenciales ordinarias
• La transformada de Laplace
• Series de Fourier'),
  ('Electromecánica', '4°', 'SEGURIDAD Y SALUD OCUPACIONAL', '• Normas de seguridad industrial; ISO 45001
• Normas técnicas para ambientes de trabajo
• Indumentaria e implementos de seguridad y bioseguridad - Equipos de protección personal - Protectores corporales y de extremidades
• Señalización de seguridad industrial
• Código de colores de seguridad industrial'),
  ('Electromecánica', '4°', 'PRIMEROS AUXILIOS', '• Los primeros auxilios
• Principios básicos y normas de actuación en primeros auxilios
• Reconocimiento de signos vitales y reanimación
• Material y locales de primeros auxilios
• Tipos de riesgos'),
  ('Electromecánica', '4°', 'DERECHO LABORAL', '• Derecho al trabajo y al empleo
• Ley General del Trabajo
• Responsabilidades y derechos del trabajador y empleador'),
  ('Electromecánica', '4°', 'SISTEMAS DE GESTIÓN AMBIENTAL ISO 14001', '• Sistemas de gestión ambiental ISO 14001 Consumo y uso responsable de los recursos naturales Manejo eficiente del agua Ahorro de energía
• Manejo de residuos sólidos y líquidos
• Aplicación de políticas ambientales acústicas, visuales y respiratorias
• Análisis de la contaminación del medioambiente
• Empresas que cumplen con la ISO 14001 en Bolivia'),
  ('Electromecánica', '4°', 'SEGUNDO TRIMESTRE ANÁLISIS DE CIRCUITOS II', '• Formas de ondas senoidal alterna Análisis fasorial Métodos de análisis de circuitos alternas
• Potencia compleja
• Circuitos resonantes
• Análisis de redes trifásicas
• Análisis del diagrama en bloques de receptor de radio AM y FM
• Análisis del diagrama en bloques de TV'),
  ('Electromecánica', '4°', 'INSTALACIONES ELÉCTRICAS SIMBOLOGÍA ELÉCTRICA SISTEMAS DE BAJA, MEDIA Y ALTA TENSIÓN', '• Norma boliviana NB-777
• Cableado eléctrico
• Instalaciones eléctricas
• Auxiliares y especiales
• Sistemas de protección eléctrica sociocomunitarios, conocimientos plenos y habilidades dar respuestas y soluciones a los desafíos de la industria, orientados a la preservación de la Madre Tierra y económica del Estado Plurinacional de Bolivia. eléctricos en corriente continua y alterna, detallando y mecánicos en dibujo electromecánico, aplicados y frezado, instalaciones de aire acondicionado y tratamientos'),
  ('Electromecánica', '4°', 'METROLOGÍA Y MEDICIONES ELÉCTRICAS', '• Introducción a la metrología
• Uso del calibrador (vernier/pie de rey). Uso del tornillo micrométrico. Uso del multímetro (multitester) El protfoboard Mediciones eléctricas (voltaje, corriente alterna y continua)'),
  ('Electromecánica', '4°', 'CIRCUITOS ELÉCTRICOS', '• Componentes pasivos
• Corriente voltaje y resistencia
• Análisis de circuitos eléctricos
• Análisis de circuitos de corriente CC y leyes de procedimientos de aplicación
• Formas de onda senoidal alterna'),
  ('Electromecánica', '4°', 'MATEMÁTICA APLICADA', '• Proporcionalidad y porcentaje - Razones y proporciones - Magnitudes proporcionales - Regla de tres - Porcentaje'),
  ('Electromecánica', '4°', 'TERCER TRIMESTRE MANTENIMIENTO CORRECTIVO Y PREVENTIVO DE ELECTRÓNICOS PARA LA COMUNIDAD', '• Ensamblaje y reparación de computadoras Mantenimiento de equipo de computación instalación de sistemas operativos
• Tecnología de redes topología y cableado estructurado'),
  ('Electromecánica', '4°', 'CABLEADO ESTRUCTURADO BÁSICO', '• Introducción
• Componentes de un cableado estructurado
• Cables norma T568A y norma T568B
• Estándares de red'),
  ('Electromecánica', '4°', 'DEFENSA DE GRADO', '• Ejecución de las modalidades de graduación
• Defensa de grado integradas de electricidad, electrónica, mecánica, a través del desarrollo creativo de proyectos de el cuidado del medioambiente, para contribuir a la la forma de la corriente eléctrica. a proyectos productivos a medianas escalas. térmicos en aluminio.'),
  ('Electromecánica', '4°', 'FÍSICA APLICADA A ELECTROMECÁNICA', '• Magnitudes y unidades
• Vectores Cinemática y dinámica Trabajo, energía y potencia'),
  ('Electromecánica', '4°', 'DIBUJO ELECTROMECÁNICO', '• Introducción al dibujo técnico
• Geometría, figuras planas y vistas isométricas
• Acotaciones
• Ajustes, tolerancias y acabado de superficies
• Ruedas dentadas
• Dibujo eléctrico
• Diseño electromecánico en otro software CAD'),
  ('Electromecánica', '4°', 'TECNOLOGÍA MECÁNICA I', '• Condiciones de trabajo
• Instrumentos de medición mecánica
• Banco de trabajo Herramientas manuales de taller Instrumentos y herramientas de trazado Herramientas de corte Herramientas de desbaste El taladro
• Afilado de herramientas de corte y perforado'),
  ('Electromecánica', '5°', 'MATEMÁTICA APLICADA A ELECTROMECÁNICA', '• Algebra y lógica funcional
• Sistemas lineales
• Trigonometría
• Determinantes
• Números complejos'),
  ('Electromecánica', '5°', 'SOLDADURA', '• Introducción a la soldadura eléctrica
• Máquinas eléctricas de soldar
• Posiciones de soldadura por arco eléctrico
• Electrodos
• Soldadura eléctrica
• Soldadura oxiacetilénica Equipos y accesorios'),
  ('Electromecánica', '5°', 'INSTALACIONES ELÉCTRICAS DOMICILIARIAS', '• Conceptos generales
• Herramientas de instalaciones eléctricas
• Norma NB-777
• Potencia eléctrica
• Dimensionamiento e instalación de conductores
• Dispositivos de protección
• Planos eléctricos
• Luminotecnia
• Empalmes y doblado de tubos PVC
• Instalación de circuitos (iluminación, toma corrientes, fuerza y especiales)
• Instalación de dispositivos de protección (principal y secundaria)
• Domótica'),
  ('Electromecánica', '5°', 'ELECTRÓNICA I', '• Simbología electrónica
• Componentes pasivos
• Diodos semiconductores
• Transistores
• Otros semiconductores
• Fuente de regulación variable'),
  ('Electromecánica', '5°', 'QUÍMICA APLICADA A ELECTROMECÁNICA', '• Conceptos fundamentales
• Nomenclatura orgánica e inorgánica
• Estructura electrónica de los átomos
• Estados de agregación
• Reacciones de oxidación y reducción
• Electroquímica'),
  ('Electromecánica', '5°', 'CIENCIA DE LOS MATERIALES', '• Caracterización de los tipos de materiales: Utilidad y aplicación
• Clases de materiales: metales y no metales.
• Metales ferrosos y no ferrosos
• Materiales conductores, aislantes y semiconductores
• Estructuras metalográfica: estados de la materia
• Polímeros: utilidad y aplicación
• Clases de: polimerización y grado de polimerización
• Plásticos y termoplásticos'),
  ('Electromecánica', '5°', 'INTRODUCCIÓN A LOS TRATAMIENTOS TÉRMICOS', '• Características de los materiales metálicos y hornos de fundición
• Conformado de metales
• Ensayo y tratamientos de materiales
• Tratamientos termoquímicos y electrolíticos
• Fundición de metales'),
  ('Electromecánica', '5°', 'CREATIVIDAD, INNOVACIÓN Y EMPRENDIMIENTO', '• Creatividad e innovación
• Emprendimiento
• Cualidades de un emprendedor
• Estudio de mercado
• Modelo de negocio
• Plan de negocio De la idea a la acción'),
  ('Electromecánica', '5°', 'MODALIDADES DE GRADUACIÓN EN EL BACHILLERATO TÉCNICO HUMANÍSTICO', '• Modalidades de graduación - Proyecto de Emprendimiento Productivo - Proyecto de Innovación - Práctica Laboral Comunitaria
• Perfil de grado'),
  ('Electromecánica', '6°', 'PROGRAMACIÓN APLICADO A ELECTRÓNICA', '• Algoritmos Lenguajes de programación Estructuras secuenciales
• Estructuras condicionales
• Estructuras repetitivas
• Arreglos
• Programación y microcontroladores en proyectos de innovación
• Microcontrolador Arduino
• Programación de Arduino
• Proyectos de aplicación: elaboración de un robot (robótica)'),
  ('Electromecánica', '6°', 'MATEMÁTICA APLICADA A ELECTRÓNICA III', '• Ecuaciones diferenciales ordinarias
• La transformada de Laplace
• Series de Fourier'),
  ('Electromecánica', '6°', 'ELECTRÓNICA II', '• Circuitos integrados 555
• Circuitos integrados 4017
• TRIAC
• SCR
• Arduino
• Programación en software libre
• Proyectos de aplicación a través de Arduino'),
  ('Electromecánica', '6°', 'INTRODUCCIÓN A LAS MÁQUINAS ELÉCTRICAS', '• Magnetismo y electromagnetismo
• Características constructivas de las máquinas de CC y CA
• Generadores de CC Dínamos Motores de CC y CA Transformadores y bobinado de transformadores Generadores de corriente alterna
• Diagnóstico de fallas y prueba de funcionamiento'),
  ('Electromecánica', '6°', 'INGLÉS TÉCNICO MACHINES AND EQUIPMENTS', '• Types of machines and equipments
• Specific information (equipments and machines) Maintenance and procedures
• Special vocabulary
• Exercises and activities
• Technical worksheets Technical processes'),
  ('Electromecánica', '6°', 'ANÁLISIS DE CIRCUITOS II', '• Formas de ondas senoidal alterna Análisis fasorial Métodos de análisis de circuitos alternas
• Potencia compleja
• Circuitos resonantes
• Análisis de redes trifásicas
• Análisis del diagrama en bloques de receptor de radio AM y FM
• Análisis del diagrama en bloques de TV'),
  ('Electromecánica', '6°', 'INSTALACIONES ELÉCTRICAS SIMBOLOGÍA ELÉCTRICA SISTEMAS DE BAJA, MEDIA Y ALTA TENSIÓN', '• Norma boliviana NB-777
• Cableado eléctrico
• Instalaciones eléctricas
• Auxiliares y especiales
• Sistemas de protección eléctrica sociocomunitarios, conocimientos plenos y habilidades dar respuestas y soluciones a los desafíos de la industria, orientados a la preservación de la Madre Tierra y económica del Estado Plurinacional de Bolivia.'),
  ('Electromecánica', '6°', 'INSTALACIONES ELÉCTRICAS INDUSTRIALES', '• Elementos de instalaciones industriales
• Elementos de maniobra y protecciones industriales
• Tableros de distribución
• Factor de potencia'),
  ('Electromecánica', '6°', 'TECNOLOGÍA MECÁNICA II', '• El torno mecánico
• Accesorios del torno
• Herramientas de corte
• Montaje de piezas
• Aceros para el mecanizado
• Operaciones en el torno Tipos de torneado La máquina fresadora (accesorios y herramientas) Introducción al control numérico computarizado, tipos de CNC (plotter, router, 3D, etc.)
• Proyecto de aplicación (CNC)'),
  ('Electromecánica', '6°', 'REFRIGERACIÓN BÁSICA', '• Componentes básicos de la refrigeración
• Dispositivos periféricos
• Diagnóstico y reparación de averías
• Carga y descarga da gas refrigerante'),
  ('Electromecánica', '6°', 'MANTENIMIENTO CORRECTIVO Y PREVENTIVO DE ELECTRÓNICOS PARA LA COMUNIDAD', '• Ensamblaje y reparación de computadoras Mantenimiento de equipo de computación instalación de sistemas operativos
• Tecnología de redes topología y cableado estructurado'),
  ('Electromecánica', '6°', 'CABLEADO ESTRUCTURADO BÁSICO', '• Introducción
• Componentes de un cableado estructurado
• Cables norma T568A y norma T568B
• Estándares de red'),
  ('Electromecánica', '6°', 'DEFENSA DE GRADO', '• Ejecución de las modalidades de graduación
• Defensa de grado integradas de electricidad, electrónica, mecánica, a través del desarrollo creativo de proyectos de el cuidado del medioambiente, para contribuir a la'),
  ('Electromecánica', '6°', 'DIBUJO ELECTROMECÁNICO', '• Normas nacionales e internacionales para el dibujo técnico
• Formatos (tamaños, rótulos, márgenes y recuadros)
• Líneas
• Escalas
• Perspectivas
• Dibujos ortográficos
• Cortes
• Secciones
• Acotación, ajustes y tolerancias
• Dibujo de ensamble'),
  ('Electromecánica', '6°', 'CIRCUITOS ELÉCTRICOS', '• Elementos de un circuito eléctrico Generadores y acumuladores Conductores Receptores Elementos de maniobra y control Elementos de protección
• Tipos de circuito eléctrico
• Esquemas eléctricos
• Medidas en circuitos eléctricos
• Las instalaciones eléctricas'),
  ('Electromecánica', '6°', 'SOLDADURA, TECNOLOGÍA Y TALLER ELECTROMECÁNICO', '• Procesos termo químicos
• Procesos de arco eléctrico - Características comunes'),
  ('Robótica', '4°', 'SEGURIDAD Y SALUD OCUPACIONAL', '• Normas de seguridad industrial; ISO 45001
• Normas técnicas para ambientes de trabajo
• Indumentaria e implementos de seguridad y bioseguridad - Equipos de protección personal - Protectores corporales y de extremidades
• Señalización de seguridad industrial
• Código de colores de seguridad industrial'),
  ('Robótica', '4°', 'PRIMEROS AUXILIOS', '• Los primeros auxilios
• Principios básicos y normas de actuación en primeros auxilios
• Reconocimiento de signos vitales y reanimación
• Material y locales de primeros auxilios
• Tipos de riesgos'),
  ('Robótica', '4°', 'DERECHO LABORAL', '• Derecho al trabajo y al empleo
• Ley General del Trabajo
• Responsabilidades y derechos del trabajador y empleador'),
  ('Robótica', '4°', 'SISTEMAS DE GESTIÓN AMBIENTAL ISO 14001', '• Sistemas de gestión ambiental ISO 14001 Consumo y uso responsable de los recursos naturales
• Manejo eficiente del agua
• Ahorro de energía
• Manejo de residuos sólidos y líquidos
• Aplicación de políticas ambientales acústicas, visuales y respiratorias
• Análisis de la contaminación del medioambiente
• Empresas que cumplen con la ISO 14001 en Bolivia'),
  ('Robótica', '4°', 'INTRODUCCIÓN A LA ROBÓTICA', '• Historia de la robótica
• Las leyes de la robótica
• Aplicaciones del robot
• Máquinas automáticas
• Sistemas de control'),
  ('Robótica', '4°', 'TIPOS Y PARTES DE UN ROBOT', '• El robot - Clasificación - Electrónica del robot - Mecánica del robot - Programa del robot - Fuente de energía'),
  ('Robótica', '4°', 'HERRAMIENTAS Y MÁQUINAS', '• Herramientas simpes y compuestas
• La instrumentación
• Elementos mecánicos de transmisión
• Elementos mínimos
• El mantenimiento'),
  ('Robótica', '4°', 'ELECTRÓNICA DEL ROBOT', '• Componentes electrónicos
• Circuitos integrados Simbología electrónica Acoplamientos de entrada y salida El circuito eléctrico'),
  ('Robótica', '4°', 'PROYECTO TRIMESTRAL', '• “Construcción de un robot con material reciclado”'),
  ('Robótica', '4°', 'MECÁNICA DEL ROBOT', '• Principios generales de las máquinas
• Elementos motrices: neumáticos, hidráulicos y eléctricos'),
  ('Robótica', '4°', 'PROGRAMACIÓN DE ROBOTS', '• Leguajes de programación
• Las instrucciones
• Estructura y diagrama de flujo
• Lógica secuencial
• Lógica condicional
• Lógica repetitiva'),
  ('Robótica', '4°', 'INTRODUCCIÓN AL DIBUJO 3D', '• Dibujo técnico
• La imagen vectorial y digital
• Diseño gráfico 3D'),
  ('Robótica', '4°', 'DISEÑO CAD/CAM', '• Software de dibujo 3D
• Exportación de archivos
• Impresión de piezas en una impresora 3D'),
  ('Robótica', '4°', 'PROYECTO TRIMESTRAL', '• “Diseño e impresión de piezas en 3D”'),
  ('Robótica', '5°', 'LENGUAJES DE PROGRAMACIÓN PARA ROBOTS', '• Lenguaje escrito y grafico
• Variables
• Instrucciones
• Estructura de control
• Leguaje gráfico
• Lenguaje escrito'),
  ('Robótica', '5°', 'PLATAFORMAS Y SIMULADORES', '• Plataformas Online
• Plataformas Offline
• Taller de simuladores'),
  ('Robótica', '5°', 'MICROCONTROLADOR Y MICROPROCESADOR', '• El microcontrolador El microprocesador Comparación'),
  ('Robótica', '5°', 'INGLÉS TÉCNICO', '• Personal information and occupations
• Measurement units
• At work (simple present)
• Industrial security
• During the work (present progresive)
• Materials
• Machines and equipments
• What did you do at work yesterday?'),
  ('Robótica', '5°', 'PROYECTO TRIMESTRAL', '• “Simulación de un proyecto en computadora”'),
  ('Robótica', '5°', 'MÓDULOS Y SENSORES', '• Funcionamiento del sensor
• Sensores digitales
• Sensores reflectivos
• QTR-TCRT5000-CNY70
• Sensor de temperatura y humedad relativa DHT11
• Sensor de distancia ultrasónico HC-SR04
• Sensor de proximidad PIR
• Sensores analógicos
• Sensor de temperatura LM35'),
  ('Robótica', '5°', 'ACTUADORES', '• Tipos de motores Motores DC Motores pasos a paso Motores servo Salida a relé'),
  ('Robótica', '5°', 'SISTEMAS DE CONTROL', '• Control On-Off
• Control PID'),
  ('Robótica', '5°', 'PROYECTO TRIMESTRAL', '• “Monitorear el medioambiente”'),
  ('Robótica', '5°', 'ADMINISTRACIÓN COSTOS DE PRESUPUESTOS', '• Elaboración de planillas de presupuestos
• Costos de producción'),
  ('Robótica', '5°', 'ROBÓTICA PROGRAMADA', '• IDE de Arduino
• La estructura del programa de Arduino
• Variables
• Instrucciones
• Estructuras de control en Arduino'),
  ('Robótica', '5°', 'PROYECTO TRIMESTRAL', '• “Robot autónomo con capacidad de seguir línea con control automático”'),
  ('Robótica', '5°', 'CREATIVIDAD, INNOVACIÓN Y EMPRENDIMIENTO', '• Creatividad e innovación Emprendimiento
• Cualidades de un emprendedor
• Estudio de mercado
• Modelo de negocio
• Plan de negocio
• De la idea a la acción'),
  ('Robótica', '5°', 'MODALIDADES DE GRADUACIÓN EN EL BACHILLERATO TÉCNICO HUMANÍSTICO', '• Modalidades de graduación - Proyecto de Emprendimiento Productivo - Proyecto de Innovación - Práctica Laboral Comunitaria
• Perfil de grado'),
  ('Robótica', '6°', 'ROBOT AUTÓNOMO CON MÚLTIPLES SENSORES', '• Robot-seguidor de línea y evasor de obstáculos'),
  ('Robótica', '6°', 'RECOLECCIÓN Y PROCESAMIENTO DE DATOS (ROBOT-DATA LOGGER)', '• Estructuras de datos'),
  ('Robótica', '6°', 'AUTOMATIZACIÓN INDUSTRIAL', '• Dispositivos de control y automatización Tableros de control Programación de PLC'),
  ('Sistemas Informáticos', '4°', 'SEGURIDAD Y SALUD OCUPACIONAL', '• Normas de seguridad industrial; ISO 45001
• Normas técnicas para ambientes de trabajo
• Indumentaria e implementos de seguridad y bioseguridad - Equipos de protección personal - Protectores corporales y de extremidades
• Señalización de seguridad industrial
• Código de colores de seguridad industrial'),
  ('Sistemas Informáticos', '4°', 'PRIMEROS AUXILIOS', '• Los primeros auxilios
• Principios básicos y normas de actuación en primeros auxilios
• Reconocimiento de signos vitales y reanimación
• Material y locales de primeros auxilios
• Tipos de riesgos'),
  ('Sistemas Informáticos', '4°', 'DERECHO LABORAL', '• Derecho al trabajo y al empleo
• Ley General del Trabajo
• Responsabilidades y derechos del trabajador y empleador'),
  ('Sistemas Informáticos', '4°', 'SISTEMAS DE GESTIÓN AMBIENTAL ISO 14001', '• Sistemas de gestión ambiental ISO 14001 Consumo y uso responsable de los recursos naturales Manejo eficiente del agua
• Ahorro de energía
• Manejo de residuos sólidos y líquidos
• Aplicación de políticas ambientales acústicas, visuales y respiratorias
• Análisis de la contaminación del medioambiente
• Empresas que cumplen con la ISO 14001 en Bolivia'),
  ('Sistemas Informáticos', '4°', 'INFORMÁTICA BÁSICA', '• Ciencia
• Tecnología
• Información
• Informática
• Computadora
• Datos
• Sistema informático
• La informática y la sociedad
• Esquema básico del elemento físico (Hardware)
• Esquema básico del elemento lógico (Software)'),
  ('Sistemas Informáticos', '4°', 'EVOLUCIÓN HISTÓRICA', '• Hechos y personajes históricos Generación de computadoras'),
  ('Sistemas Informáticos', '4°', 'LA INFORMACIÓN Y SU REPRESENTACIÓN', '• Introducción Sistema decimal
• Sistema Binario y operaciones básicas (suma, resta, multiplicación y división)
• Sistema octal
• Sistema hexadecimal
• Conversiones entre sistemas de numeración.'),
  ('Sistemas Informáticos', '4°', 'HARDWARE DE COMPUTADORAS NOCIONES DE ELECTRÓNICA BÁSICA', '• Nociones básicas de electricidad y electrónica Ley de Ohm Resistencias Diodos Transistores
• Circuitos integrados
• Instrumentos básicos'),
  ('Sistemas Informáticos', '4°', 'TALLER DE ELECTRÓNICA BÁSICA', '• Simulación de circuitos por software
• Manejo de instrumentos
• Proyectos básicos'),
  ('Sistemas Informáticos', '4°', 'ARQUITECTURA DE COMPUTADORAS', '• Microprocesadores
• Memorias
• Arquitectura
• Dispositivos de entrada/salida
• Comunicación interna de la computadora
• Comunicación externa de la computadora Selección de componentes para el ensamblado de computadoras'),
  ('Sistemas Informáticos', '4°', 'ENSAMBLAJE DE UNA COMPUTADORA', '• Identificación de elementos y partes de la computadora
• Ensamblado de la placa madre, microprocesador y el cooler
• Ensamblado de tarjetas de memoria y unidades de Almacenamiento
• Ensamblado de unidades de disco extraíbles
• Conexiones en la computadora y fuente de energía'),
  ('Sistemas Informáticos', '4°', 'INSTALACIÓN DE SOFTWARE', '• Configuración del BIOS
• Instalación del sistema operativo
• Configuración e instalación de controladores
• Instalación de software de aplicación
• Instalación de antivirus'),
  ('Sistemas Informáticos', '4°', 'MANTENIMIENTO PREVENTIVO Y CORRECTIVO', '• Importancia del mantenimiento Mantenimiento preventivo Mantenimiento correctivo'),
  ('Sistemas Informáticos', '4°', 'SISTEMAS OPERATIVOS', '• Introducción de sistemas operativos
• Definición del sistema operativo
• Evolución de los sistemas operativos
• Esquema general de un sistema operativo'),
  ('Sistemas Informáticos', '4°', 'ADMINISTRACIÓN DE MEMORIA', '• Introducción
• Esquema de asignación de memoria
• Memoria principal y secundaria
• Memoria cache'),
  ('Sistemas Informáticos', '4°', 'SISTEMAS DE ARCHIVOS', '• Introducción a los sistemas de archivos Archivos
• Directorios y carpetas
• Operaciones con directorios y carpetas
• Sistema de archivo FAT, NTFS, etc.'),
  ('Sistemas Informáticos', '4°', 'SISTEMAS OPERATIVOS CON LICENCIA', '• Introducción
• Tipos de sistemas operativos
• Características de sistemas operativos
• Configuración de sistemas operativos
• Modo de consola MS-DOS'),
  ('Sistemas Informáticos', '4°', 'SISTEMAS OPERATIVOS LIBRES', '• Introducción Tipos de Sistemas operativos
• Características de sistemas operativos
• Configuración de sistemas operativos
• Modo de consola SHELL'),
  ('Sistemas Informáticos', '4°', 'UTILITARIOS', '• Compresores
• Antivirus
• Desfragmentadores
• Copias de seguridad'),
  ('Sistemas Informáticos', '4°', 'INFORMÁTICA APLICADA PROCESADORES DE TEXTO', '• Definición del procesador de texto
• Entorno de Trabajo Guardar, importación y exportación Administración de fuentes, párrafos y estilos Inserción de objetos, imágenes, en un documento
• Dibujar en el documento
• Diseño del documento
• Disposiciones del documento
• Referencias del documento
• Manejo de correspondencia
• Revisión de ortografía
• Vistas e impresión
• Plantillas
• Seguridad en los documentos'),
  ('Sistemas Informáticos', '4°', 'HOJAS ELECTRÓNICAS', '• Configuración de las hojas de cálculo
• Formulas, funciones y series
• Ordenar y filtrar
• Agrupar y desagrupar
• Gráficos
• Macros Seguridad y privacidad'),
  ('Sistemas Informáticos', '4°', 'DISEÑADORES DE DIAPOSITIVAS', '• Tipos de herramientas de presentación
• Creación de diapositivas
• Administración de diapositivas
• Configuración de diapositivas
• Configuración de efectos visuales y sonido
• Importación y exportación de presentaciones
• Impresión
• Plantillas'),
  ('Sistemas Informáticos', '4°', 'INTERNET Y APLICACIONES', '• Introducción a internet
• Formas de conectarse a internet
• Tipos de navegadores
• Buscadores
• Correos electrónicos
• Compras por internet Seguridad por internet Aplicaciones por internet'),
  ('Sistemas Informáticos', '5°', 'EVOLUCIÓN HISTÓRICA', '• Hechos y personajes históricos Generación de computadoras'),
  ('Sistemas Informáticos', '5°', 'ÁLGEBRA BOOLEANA', '• El álgebra de Boole
• Compuertas lógicas
• Funciones lógicas Axiomas teoremas y propiedades Simplificación de expresiones booleanas Circuitos lógicos'),
  ('Sistemas Informáticos', '5°', 'INTRODUCCIÓN A LA TECNOLOGÍA GRÁFICA Y MULTIMEDIA', '• Los elementos que componen el concepto visual
• Los elementos que componen la imagen digital
• Análisis de medios gráficos y multimedia
• Clasificación del software dirigido a la tecnología gráfica
• Herramientas de diseño gráfico
• Herramientas multimedia'),
  ('Sistemas Informáticos', '5°', 'TRATAMIENTOS DE IMÁGENES VECTORIALES', '• Instalación y configuración del entorno de Adobe Illustrator y Adobe Photoshop
• Recursos y periféricos Vectores y mapas de bits La bidimensional y tridimensional Creación de imágenes Aplicaciones vectoriales Fotomontaje digital
• Creación y edición de imágenes
• Añadir y eliminar objetos gráficos
• Animación de objetos gráficos'),
  ('Sistemas Informáticos', '5°', 'TRATAMIENTOS DE IMÁGENES MATRICIALES', '• Instalación y configuración del entorno de Adobe Flash
• Recursos y periféricos
• Espacio de trabajo
• Creación y edición de imágenes
• Gráficos matriciales
• Añadir y eliminar objetos gráficos
• Animación de objetos gráficos'),
  ('Sistemas Informáticos', '5°', 'DISEÑO EDITORIAL', '• Introducción
• Formatos y plantillas
• Bocetaje, diagramación y comunicación visual
• Instalación y configuración del entorno de trabajo para el desarrollo aplicativo editorial Análisis y selección de temas Área de trabajo Operaciones básicas Herramientas de edición
• Taller de diseño publicitario'),
  ('Sistemas Informáticos', '5°', 'INGLÉS TÉCNICO', '• Personal information and occupations
• Measurement units
• At work (simple present)
• Industrial security
• During the work (present progresive)
• Materials Machines and equipments'),
  ('Sistemas Informáticos', '5°', 'INSTALACIÓN DE SOFTWARE', '• Configuración del BIOS
• Instalación del sistema operativo
• Configuración e instalación de controladores
• Instalación de software de aplicación
• Instalación de antivirus'),
  ('Sistemas Informáticos', '5°', 'MANTENIMIENTO PREVENTIVO Y CORRECTIVO', '• Importancia del mantenimiento Mantenimiento preventivo Mantenimiento correctivo'),
  ('Sistemas Informáticos', '5°', 'SISTEMAS OPERATIVOS', '• Introducción de sistemas operativos
• Definición del sistema operativo
• Evolución de los sistemas operativos
• Esquema general de un sistema operativo'),
  ('Sistemas Informáticos', '5°', 'ADMINISTRACIÓN DE MEMORIA', '• Introducción
• Esquema de asignación de memoria
• Memoria principal y secundaria
• Memoria cache los problemas cotidianos de nuestra sociedad, analizando para poder traducirlos en un lenguaje de programación con base de datos para el beneficio de entidades del'),
  ('Sistemas Informáticos', '5°', 'INTRODUCCIÓN A LA PROGRAMACIÓN', '• Definición de programación
• Definición de algoritmo
• Tipos de algoritmos, gráficos (diagramas de flujo) y no grafico (pseudocódigo) Metodología para la solución de problemas por medio de computadora Traductores (intérpretes y compiladores)'),
  ('Sistemas Informáticos', '5°', 'DISEÑO DE ALGORITMOS', '• Concepto de algoritmo
• Partes de un algoritmo
• Características de los algoritmos
• Constantes, variables y expresiones
• Datos
• Tipos de datos
• Constantes y variables
• Operadores aritméticos y lógicos
• Expresiones aritméticas y lógicas
• Herramientas para la representación de algoritmos
• Pseudocódigo Diagramas de flujo'),
  ('Sistemas Informáticos', '5°', 'INTRODUCCIÓN AL LENGUAJE DE PROGRAMACIÓN', '• Definición de lenguaje de programación Lenguajes de programación
• Lenguajes de alto y bajo nivel
• Estructura general de un programa
• Codificación y ejecución de un programa'),
  ('Sistemas Informáticos', '5°', 'PROGRAMACIÓN ESTRUCTURADA', '• Definición de programación estructurada
• Tipos de datos (char, int, float, bouble, long y string)
• Declaración de variables y constantes
• Asignación de variables
• Operadores aritméticos
• Operadores relacionales
• Estructura secuencial
• Estructura condicional
• Estructuras repetitivas'),
  ('Sistemas Informáticos', '5°', 'ARREGLOS UNIDIMENSIONALES Y BIDIMENSIONALES', '• Introducción a los arreglos
• Arreglos unidimensionales Aplicaciones con arreglos unidimensionales Arreglos bidimensionales Aplicaciones con arreglos bidimensionales'),
  ('Sistemas Informáticos', '5°', 'MANEJO DE CADENAS', '• Creación de cadenas
• Manejo de cadenas
• Manipulación de caracteres y cadenas'),
  ('Sistemas Informáticos', '5°', 'HOJAS ELECTRÓNICAS', '• Configuración de las hojas de cálculo
• Formulas, funciones y series
• Ordenar y filtrar
• Agrupar y desagrupar
• Gráficos
• Macros Seguridad y privacidad'),
  ('Sistemas Informáticos', '5°', 'DISEÑADORES DE DIAPOSITIVAS', '• Tipos de herramientas de presentación
• Creación de diapositivas
• Administración de diapositivas
• Configuración de diapositivas
• Configuración de efectos visuales y sonido
• Importación y exportación de presentaciones
• Impresión
• Plantillas'),
  ('Sistemas Informáticos', '5°', 'INTERNET Y APLICACIONES', '• Introducción a internet
• Formas de conectarse a internet
• Tipos de navegadores
• Buscadores
• Correos electrónicos
• Compras por internet Seguridad por internet Aplicaciones por internet la idoneidad y complejidad de los algoritmos específico. entorno de la comunidad educativa.'),
  ('Sistemas Informáticos', '5°', 'INTRODUCCIÓN AL LENGUAJE DE PROGRAMACIÓN', '• Introducción al lenguaje de programación
• Selección del lenguaje de programación
• Compiladores de lenguaje de programación Instalación del compilador'),
  ('Sistemas Informáticos', '5°', 'DESCRIPCIÓN Y USO DEL ENTORNO DE UN LENGUAJE DE PROGRAMACIÓN', '• Partes de compilador'),
  ('Sistemas Informáticos', '5°', 'CODIFICACIÓN Y EJECUCIÓN DE UN PROGRAMA', '• Almacenamiento y recuperación del archivo del código fuente
• Compilación y ejecución
• Tipos de datos variables y constantes
• Operadores
• Estructuras de selección: if, if-else
• Estructura de selección múltiple: switch
• Estructuras de repetición: for, while y do/while
• Sentencias break y continue'),
  ('Sistemas Informáticos', '5°', 'PROCEDIMIENTOS Y FUNCIONES', '• Definición de procedimientos Llamada a procedimientos Definición funciones Llamadas a funciones'),
  ('Sistemas Informáticos', '5°', 'DISEÑO Y PROGRAMACIÓN WEB I INTRODUCCIÓN A APLICACIONES WEB', '• Introducción al diseño web
• Redes sociales
• El lenguaje HTML
• Atributos para las paginas
• Listas, inserción de multimedios e hiperenlaces
• Creación de tablas
• Formularios y marcos
• Hojas de estilo CSS
• Maquetación
• Lenguaje JavaScript'),
  ('Sistemas Informáticos', '5°', 'CREATIVIDAD, INNOVACIÓN Y EMPRENDIMIENTO', '• Creatividad e innovación
• Emprendimiento
• Cualidades de un emprendedor
• Estudio de mercado
• Modelo de negocio Plan de negocio De la idea a la acción'),
  ('Sistemas Informáticos', '5°', 'MODALIDADES DE GRADUACIÓN EN EL BACHILLERATO TÉCNICO HUMANÍSTICO', '• Modalidades de graduación - Proyecto de Emprendimiento Productivo - Proyecto de Innovación - Práctica Laboral Comunitaria
• Perfil de grado'),
  ('Sistemas Informáticos', '6°', 'DISEÑO EDITORIAL', '• Introducción
• Formatos y plantillas
• Bocetaje, diagramación y comunicación visual
• Instalación y configuración del entorno de trabajo para el desarrollo aplicativo editorial Análisis y selección de temas Área de trabajo Operaciones básicas Herramientas de edición
• Taller de diseño publicitario'),
  ('Sistemas Informáticos', '6°', 'INGLÉS TÉCNICO', '• Personal information and occupations
• Measurement units
• At work (simple present)
• Industrial security
• During the work (present progresive)
• Materials Machines and equipments'),
  ('Sistemas Informáticos', '6°', 'REDES DE COMPUTADORAS INTRODUCCIÓN A REDES', '• Introducción a redes'),
  ('Sistemas Informáticos', '6°', 'TIPOS DE REDES Y TOPOLOGÍA', '• Tipos MAN, WLAN, LAN y WAN Topologías de red: estrella, bus, anillo, token ring e híbridos'),
  ('Sistemas Informáticos', '6°', 'MEDIOS DE TRANSMISIÓN Y DISPOSITIVOS', '• Cable UTP
• Fibra óptica
• Especificación técnica (control de ancho de banda)
• Tarjeta de red
• Repetidores
• Briges
• Hub
• Switch
• Router
• Brouters Firewall Accees Point'),
  ('Sistemas Informáticos', '6°', 'MODELOS DE REFERENCIA OSI', '• Definición
• Características
• Capa de modelo OSI
• Funcionamiento del modelo OSI'),
  ('Sistemas Informáticos', '6°', 'MODELO TCP/IP', '• Definición
• Características
• Capas del modelo TCP/IP
• Funcionamiento'),
  ('Sistemas Informáticos', '6°', 'DIRECCIONAMIENTO IP Y SUBREDES', '• Estructura básica
• Clases de IP
• Subredes estructuras
• Mascara (variables y estativas)'),
  ('Sistemas Informáticos', '6°', 'SERVICIOS TCP/IP', '• Modelo cliente servidor y modelo peer to peer
• Dirección IPv4 y IPv6
• Introducción subneteo DNS – DHCP ( IPS dinámicos y estáticos) Diagnóstico de la red Diseño de red (pack trace)'),
  ('Sistemas Informáticos', '6°', 'CABLEADO ESTRUCTURADO', '• Introducción
• Componentes de un cableado estructurado
• Cables: norma A y norma B
• Estándares de red'),
  ('Sistemas Informáticos', '6°', 'REDES INALÁMBRICAS', '• Instalación y configuración de una red LAN –'),
  ('Sistemas Informáticos', '6°', 'WLAN', '• Configuración de router inalámbrico'),
  ('Sistemas Informáticos', '6°', 'ARREGLOS UNIDIMENSIONALES Y BIDIMENSIONALES', '• Introducción a los arreglos
• Arreglos unidimensionales Aplicaciones con arreglos unidimensionales Arreglos bidimensionales Aplicaciones con arreglos bidimensionales'),
  ('Sistemas Informáticos', '6°', 'MANEJO DE CADENAS', '• Creación de cadenas
• Manejo de cadenas
• Manipulación de caracteres y cadenas una configuración adecuada de redes de computadoras, móviles, utilizando diferentes lenguajes de programación innovadora de gran impacto social. y correctivo del hardware y software, utilizando operativo y programas de una computadora, asumiendo para comunicar de manera efectiva la información gráfica, a resolver problemas de las actividades económicas y y redes con dispositivos y conectores para poder'),
  ('Sistemas Informáticos', '6°', 'DISEÑO Y PROGRAMACIÓN WEB II APLICACIONES WEB', '• Fundamentos de internet Aplicación práctica del lenguaje HTML Aplicación práctica de hojas de estilo Aplicativo en el lenguaje JavaScript Maquetación'),
  ('Sistemas Informáticos', '6°', 'DISEÑO WEB RESPONSIVO', '• Introducción
• Compatibilidad con los navegadores
• Menú desplegable
• Tipografía, formas y botones
• Formularios y modales
• Diseño con rejillas (gridview) y tablas
• Carrusel e imágenes
• Componentes adicionales de diseño
• JQUERY
• Desarrollo web con Jquery
• Animación con Jquery
• Manejo de eventos Validación de formularios'),
  ('Sistemas Informáticos', '6°', 'DESARROLLO DE APLICACIONES WEB CLIENTE SERVIDOR', '• Introducción a la programación web
• Sintaxis y estructuras de control
• Programación orientada a objetos
• Conectividad a bases de datos
• Uso de AJAX en aplicaciones web'),
  ('Sistemas Informáticos', '6°', 'BASE DE DATOS FUNDAMENTOS DE BASE DE DATOS', '• Introducción de base de datos
• Diseño de base de datos'),
  ('Sistemas Informáticos', '6°', 'MODELO ENTIDAD RELACIÓN', '• Conceptos básicos
• Diagrama entidad y relación
• Relaciones
• Claves'),
  ('Sistemas Informáticos', '6°', 'GESTORES DE BASE DE DATOS', '• Arquitectura de un gestor de base de datos
• Independencia de datos
• Lenguaje e interfaces Entorno de un sistema de base de datos Creación y mantenimiento de una base de datos'),
  ('Sistemas Informáticos', '6°', 'EL LENGUAJE SQL', '• Estructura básica
• Operaciones sobre conjuntos
• Funciones de agregación
• Subconsultas anidadas
• Lenguaje de definición de datos'),
  ('Sistemas Informáticos', '6°', 'CREATIVIDAD, INNOVACIÓN Y EMPRENDIMIENTO', '• Creatividad e innovación
• Emprendimiento
• Cualidades de un emprendedor
• Estudio de mercado
• Modelo de negocio Plan de negocio De la idea a la acción'),
  ('Sistemas Informáticos', '6°', 'MODALIDADES DE GRADUACIÓN EN EL BACHILLERATO TÉCNICO HUMANÍSTICO', '• Modalidades de graduación - Proyecto de Emprendimiento Productivo - Proyecto de Innovación - Práctica Laboral Comunitaria
• Perfil de grado así como utiliza herramientas de programación web, cliente servidor, para la motivación para herramientas, instrumentos, instaladores y equipos una visión productiva e integral de la carrera de utilizando herramientas de diseño asistido por productivas con conciencia social. ofrecer un servicio de conexión óptima a internet,'),
  ('Sistemas Informáticos', '6°', 'TECNOLOGÍAS DE DISPOSITIVOS MÓVILES', '• Introducción a las tecnologías de dispositivos móviles
• La evolución del ecosistema móvil Tipos de tecnologías de comunicación disponibles Servicios y tecnologías IP que aprovechan los dispositivos móviles
• La guerra de plataformas
• Concepción y publicación de Apps'),
  ('Sistemas Informáticos', '6°', 'MODELOS DE NEGOCIO EN APPS', '• Modelos de negocio de Apps
• Seguimiento y comunicación
• Aspectos legales'),
  ('Sistemas Informáticos', '6°', 'DESARROLLO DE APLICACIONES EN ANDROID', '• Introducción a Android
• Herramientas de desarrollo SDK de Android y de tipo de actividad
• Creación y depuración de Apps
• Administración de recursos Android manifest y gradle Interfaz de usuario de Android Views y ViewGroups Listas, recyclerview y cards Intents
• Menús (simples y personalizados)
• Diálogos y notificaciones'),
  ('Sistemas Informáticos', '6°', 'ARQUITECTURA DE DESARROLLO CON ANDROID', '• Arquitecturas de desarrollo (MVC y MVP)
• Drag and Drop y controles avanzados
• Widgets de escritorio y Live Wallpapers
• Almacenamiento (shared preferences, archivos internos y externos)
• Bases de datos con SQLite y REALM
• Sensores
• Geolocalización y mapas
• Servicios y alarmas'),
  ('Sistemas Informáticos', '6°', 'PUBLICACIÓN DE APLICACIONES PARA DISPOSITIVOS MÓVILES', '• Introducción
• Cuenta de programador
• Como subir una aplicación en App Store
• Publicar Apps gratis Publicar aplicaciones en Play Store Subir Apps e Apple Store Trabajando con observadores Almacenamiento local
• Notificaciones push
• Deploy e instalación en teléfonos'),
  ('Sistemas Informáticos', '6°', 'DEFENSA DE GRADO', '• Ejecución de las modalidades de graduación
• Defensa de grado'),
  ('Contaduría General', '4°', 'SEGURIDAD Y SALUD OCUPACIONAL', '• Normas de seguridad industrial; ISO 45001
• Normas técnicas para ambientes de trabajo
• Indumentaria e implementos de seguridad y bioseguridad - Equipos de protección personal - Protectores corporales y de extremidades
• Señalización de seguridad industrial
• Código de colores de seguridad industrial'),
  ('Contaduría General', '4°', 'PRIMEROS AUXILIOS', '• Los primeros auxilios Principios básicos y normas de actuación en primeros auxilios
• Reconocimiento de signos vitales y reanimación
• Material y locales de primeros auxilios
• Tipos de riesgos'),
  ('Contaduría General', '4°', 'DERECHO LABORAL', '• Derecho al trabajo y al empleo Ley General del Trabajo Responsabilidades y derechos del trabajador y empleador'),
  ('Contaduría General', '4°', 'SISTEMAS DE GESTIÓN AMBIENTAL ISO 14001', '• Sistemas de gestión ambiental ISO 14001
• Consumo y uso responsable de los recursos naturales
• Manejo eficiente del agua
• Ahorro de energía Manejo de residuos sólidos y líquidos Aplicación de políticas ambientales acústicas, visuales y respiratorias Análisis de la contaminación del medioambiente Empresas que cumplen con la ISO 14001 en Bolivia'),
  ('Contaduría General', '4°', 'REALIDAD ECONÓMICA EN LAS SOCIEDADES', '• Fundamentos de la economía plurinacional Estructura del sistema económico y factores de producción en Bolivia Tipos de sociedades según el código de comercio'),
  ('Contaduría General', '4°', 'ADMINISTRACIÓN COMERCIAL', '• Introducción a la administración
• La empresa y la responsabilidad social
• Proceso administrativo
• Planeación
• Organización
• Dirección
• Control'),
  ('Contaduría General', '4°', 'DOCUMENTOS MERCANTILES', '• Introducción La factura El cheque Letra de cambio
• Pagaré
• Boleta de garantía
• El recibo
• Notas de contabilidad
• DUI y DUE (póliza de importación y exportación)'),
  ('Contaduría General', '4°', 'DERECHO DE COMERCIO', '• Nociones generales del derecho
• El comerciante, obligaciones y libros contables
• Los actos de comercio
• El registro de comercio
• Auxiliares del comercio y del comerciante'),
  ('Contaduría General', '5°', 'PRIMEROS AUXILIOS', '• Los primeros auxilios Principios básicos y normas de actuación en primeros auxilios
• Reconocimiento de signos vitales y reanimación
• Material y locales de primeros auxilios
• Tipos de riesgos'),
  ('Contaduría General', '5°', 'DERECHO LABORAL', '• Derecho al trabajo y al empleo Ley General del Trabajo Responsabilidades y derechos del trabajador y empleador'),
  ('Contaduría General', '5°', 'SISTEMAS DE GESTIÓN AMBIENTAL ISO 14001', '• Sistemas de gestión ambiental ISO 14001
• Consumo y uso responsable de los recursos naturales
• Manejo eficiente del agua
• Ahorro de energía Manejo de residuos sólidos y líquidos Aplicación de políticas ambientales acústicas, visuales y respiratorias Análisis de la contaminación del medioambiente Empresas que cumplen con la ISO 14001 en Bolivia'),
  ('Contaduría General', '5°', 'NÚMEROS REALES', '• Operaciones y propiedades La recta numérica
• Aplicaciones'),
  ('Contaduría General', '5°', 'PROPORCIONALIDAD', '• Razones y proporciones
• Porcentajes
• Regla de tres simples
• Regla de tres compuestas
• Reparto proporcional regla de compañía'),
  ('Contaduría General', '5°', 'OPERACIONES ALGEBRAICAS', '• Adición y multiplicación
• Operaciones algebraicas
• Aplicaciones'),
  ('Contaduría General', '5°', 'ECUACIONES LINEALES Y CUADRÁTICAS', '• Sistemas de ecuaciones Aplicaciones'),
  ('Contaduría General', '5°', 'PROGRESIONES', '• Progresiones aritméticas
• Progresiones geométricas
• Aplicaciones'),
  ('Contaduría General', '5°', 'LÓGICA MATEMÁTICA', '• Proporciones, conectivos y operaciones
• Tablas de verdad y tautologías
• Razonamiento y cuantificación'),
  ('Contaduría General', '5°', 'INTRODUCCIÓN A LA CONTABILIDAD', '• Comercio
• Comerciante
• Requisitos para ser comerciante
• Obligaciones del comerciante
• Documentos mercantiles
• Definición de contabilidad
• Campo de acción de la contabilidad
• Actividad del proceso de la contabilidad
• División de la contabilidad'),
  ('Contaduría General', '5°', 'ECUACIÓN DE BALANCE', '• Introducción
• Fundamentos de la partida doble
• Activo
• Pasivo Patrimonio Variaciones en la ecuación de balance Hechos permutativos Hechos modificativos
• Hechos mixtos'),
  ('Contaduría General', '5°', 'MANUAL Y PLAN DE CUENTAS', '• Definición de la cuenta Definición de manual de cuentas
• Partes de una cuenta
• Reglas para el movimiento de las cuentas
• Activo
• Pasivo
• Patrimonio
• Egresos
• Ingresos
• Clasificación de las cuentas
• Cuentas reales o de balance
• Cuentas nominales o de resultados
• Nomenclatura de las cuentas'),
  ('Contaduría General', '5°', 'TRATAMIENTO CONTABLE DE LOS IMPUESTOS VIGENTES', '• IVA (cálculo de alícuota y llenado de formulario) Registro de compras IVA Registro de ventas IVA'),
  ('Contaduría General', '5°', 'RC-IVA', '• IT (cálculo de alícuota y llenado de formulario)
• IUE (cálculo de alícuota y llenado de formulario)'),
  ('Contaduría General', '5°', 'REGISTRO CONTABLES', '• Libros que obliga el Código de Comercio
• Libros principales
• Libros auxiliares
• Condiciones intrínsecas y extrínsecas
• Libro diario
• Formato
• Asiento
• Clases de asiento
• Libro mayor: partes que componen el libro mayor
• Balance de comprobación de sumas y saldos'),
  ('Contaduría General', '5°', 'AJUSTE Y REGULARIZACIÓN DE CUENTAS', '• Estimaciones contables y errores para los asientos de ajuste
• Actualización y depreciación del activo fijo
• Ingresos y gastos acumulados
• Ingresos y gastos diferidos
• Registro de inventarios
• Gastos de organización
• Previsión para cuentas incobrables
• Ajustes de gestiones anteriores y/o extraordinarias Errores en libros Hoja de trabajo de 10 y 12 columnas Práctica contable'),
  ('Contaduría General', '5°', 'DERECHO DE COMERCIO', '• Nociones generales del derecho
• El comerciante, obligaciones y libros contables
• Los actos de comercio
• El registro de comercio
• Auxiliares del comercio y del comerciante el modelo y plan de negocios. al manual y plan de cuentas establecido. asumiendo una actitud responsable y crítica para consolidar el emprendimiento, considerando'),
  ('Contaduría General', '5°', 'ESTADOS FINANCIEROS', '• Estado de resultados Objeto e importancia
• Ventas netas
• Costo de ventas
• Gastos de operación
• Ingresos y egresos
• Asientos de cierre preparatorios
• Balance general
• Concepto e importancia
• Estructura del balance general
• Activo
• Pasivo
• Patrimonio
• Asientos de cierre definitivos'),
  ('Contaduría General', '5°', 'SISTEMAS Y MÉTODOS DE INVENTARIOS', '• Definiciones Control periódico (en base a cuentas auxiliares) Control perpetuo (en base a cuenta desdoblada) Kárdex físico valorado por promedios ponderados PEPS y UEPS'),
  ('Contaduría General', '5°', 'PLANILLA DE SUELDOS', '• Marco normativo para la elaboración de planillas
• Elaboración de planilla de sueldos
• Elaboración de planilla de cargas sociales
• Elaboración de planilla tributaria'),
  ('Contaduría General', '5°', 'BURÓ DE CONTABILIDAD', '• Aplicación práctica de obligaciones del comerciante
• Aplicación práctica de documentos mercantiles
• Aplicación práctica de llenado de formularios
• Aplicación práctica de libros de contabilidad
• Aplicación práctica de preparación de estados financieros
• Aplicación práctica de asientos de cierre'),
  ('Contaduría General', '5°', 'CREATIVIDAD, INNOVACIÓN Y EMPRENDIMIENTO', '• Creatividad e innovación
• Emprendimiento
• Cualidades de un emprendedor
• Estudio de mercado
• Modelo de negocio Plan de negocio De la idea a la acción'),
  ('Contaduría General', '5°', 'MODALIDADES DE GRADUACIÓN EN EL BACHILLERATO TÉCNICO HUMANÍSTICO', '• Modalidades de graduación - Proyecto de Emprendimiento Productivo - Proyecto de Innovación - Práctica Laboral Comunitaria
• Perfil de grado'),
  ('Contaduría General', '6°', 'INFORMÁTICA CONTABLE', '• Introducción a la informática
• Procesador de texto - Microsoft Word
• Sistema de contabilidad informático para Windows – módulo contable Hoja electrónica – Excel I – II
• Nuevos formularios electrónicos sin'),
  ('Contaduría General', '6°', 'INTRODUCCIÓN A LA ESTADÍSTICA', '• Conceptos básicos
• División de la estadística
• Población y muestra
• Variables y su clasificación
• Técnica de recolección de datos'),
  ('Contaduría General', '6°', 'ORGANIZACIÓN DE DATOS', '• Revisión y corrección de datos Distribución de frecuencias'),
  ('Contaduría General', '6°', 'ESTADÍSTICA APLICADA ESTADÍGRAFOS DE TENDENCIA CENTRAL Y DE POSICIÓN', '• Ventajas y desventajas de las variables
• Media aritmética
• Moda
• Mediana
• Media armónica
• Cuartiles'),
  ('Contaduría General', '6°', 'INGLÉS COMERCIAL', '• People and jobs
• You and your company
• Vocabulary of meetings
• Verbs and collocations
• Marketing vocabulary Special vocabulary Vocabulary in context'),
  ('Contaduría General', '6°', 'ECONOMÍA APLICADA', '• Mecánica del mercado
• Elección del consumidor y la demanda
• Producción y utilización de insumos Maximización de las ganancias en las empresas'),
  ('Contaduría General', '6°', 'CONTABILIDAD INTERMEDIA MARCO NORMATIVO Y GENERALIDADES DE LA CONTABILIDAD', '• Disposiciones técnicas vigentes en Bolivia
• Normas de contabilidad vigentes
• Estados financieros
• Balance general (estado de situación financiera)
• Estado de resultados (estado de situación económica)
• Estado de flujo de efectivo Estado de evolución del patrimonio neto (Estado de cambios en el patrimonio neto) Notas a los estados financieros Actividad del proceso de contabilidad
• Definición de contabilidad'),
  ('Contaduría General', '6°', 'SISTEMA FINANCIERO NACIONAL', '• Sistema bancario
• Historia de la banca
• Definición de banco Sistema no bancario Fondos financieros privados
• Cooperativas de ahorro y crédito
• Mutuales de ahorro y préstamos para la vivienda
• Empresa auxiliares de servicios financieros
• Importancia de la contabilidad en las entidades financieras'),
  ('Contaduría General', '6°', 'CONSTITUCIÓN Y ORGANIZACIÓN DE UNA ENTIDAD FINANCIERA', '• Constitución y requisitos Bancos Fondos financieros privados Cooperativas Mutuales de ahorro y préstamo
• Organización
• Estructura organizativa
• Manual de cuentas
• Nomenclatura de cuentas
• Patrimonio de las entidades financieras
• Bancos
• Cooperativas
• Ciclo contable
• Comprobantes contables
• Registro contable
• Libro diario
• Libro mayor
• Balance de comprobación de sumas y saldos
• Ajustes de operaciones
• Hoja de trabajo para elaborar los estados financieros Estados financieros Aspectos impositivos para las entidades financieras'),
  ('Contaduría General', '6°', 'DEFENSA DE GRADO', '• Ejecución de las modalidades de graduación
• Defensa de grado')
) AS v(area, grado, titulo, descripcion)
WHERE c.nivel = 'BTH' AND c.area = v.area AND c.grado = v.grado
  AND upper(c.titulo) = v.titulo
  AND coalesce(c.descripcion, '') = '';
