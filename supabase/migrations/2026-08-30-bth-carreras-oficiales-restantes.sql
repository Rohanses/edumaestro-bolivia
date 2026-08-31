-- Las 23 carreras de BTH que el documento oficial trae y el catálogo no tenía.
--
-- El catálogo cubría 14 carreras. Los Planes y Programas del BTH 2023 desarrollan
-- 37: faltaban Turismo y Hotelería, Agropecuaria, Veterinaria, Agroecología, las
-- cuatro de música, Teatro, Danza, Diseño Gráfico, Comunicación, Belleza
-- Integral, Salud y Primeros Auxilios y las administrativas. Un maestro de esas
-- carreras no encontraba su especialidad en la lista.
--
-- Idempotente: reejecutarlo no duplica nada.
INSERT INTO public.cat_contenidos
  (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida,
   periodos_sugeridos, notas)
SELECT v.*
FROM (VALUES
  ('BTH', 'Agropecuaria', '4°', 1, 'SEGURIDAD OCUPACIONAL Y MEDIO AMBIENTE', '• 1. EL ECOSISTEMA DE LA REGIÓN: CONSERVACIÓN Y MITIGACIÓN
• 1.1. Ecosistema y medioambiente de la región
• 1.2. Características bioclimáticas
• 1.3. Pisos ecológicos
• 1.4. Áreas protegidas
• 1.5. Asentamientos humanos
• 1.6. Manejo y conservación del medioambiente
• 1.7. Método de protección contra los riesgos de erosión
• 1.8. Uso adecuado de materiales, herramientas, equipos y maquinaria para la conservación y mitigación
• 1.9. Manejo y almacenamiento de residuos y productos agropecuarios
• 1.10. Ley 1333 y su reglamentación
• 1.11. Sistemas de gestión ambiental ISO 14001
• 2. SEGURIDAD Y SALUD OCUPACIONAL
• 2.1. Normas de seguridad industrial; ISO 45001
• 2.2. Normas técnicas para ambientes de trabajo
• 2.3. Indumentaria e implementos de seguridad y bioseguridad
• 2.3.1. Equipos de protección personal
• 2.3.2. Protectores corporales y de extremidades
• 2.4. Señalización de seguridad industrial
• 2.5. Código de colores de seguridad industrial
• 3. PRIMEROS AUXILIOS
• 3.1. Los primeros auxilios
• 3.2. Principios básicos y normas de actuación en primeros auxilios
• 3.3. Reconocimiento de signos vitales y reanimación
• 3.4. Material y locales de primeros auxilios
• 3.5. Tipos de riesgos
• 4. DERECHO LABORAL
• 4.1. Derecho al trabajo y al empleo
• 4.2. Ley General del Trabajo
• 4.3. Responsabilidades y derechos del trabajador y empleador', 1, 8, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Agropecuaria', '4°', 1, 'BOTÁNICA Y FISIOLOGÍA VEGETAL', '• 1. CÉLULA Y TEJIDO VEGETAL
• 1.1. Morfología
• 1.2. Partes de la célula
• 1.3. Funciones esenciales de la célula
• 1.4. Multiplicación
• 1.5. Modificaciones de la membrana celular
• 1.6. Modificaciones de la estructura celular
• 1.7. Partes del tejido
• 1.8. Tejido meristemático, de protección, de sostén, de elaboración y de conducción
• 2. ORGANOGRAFÍA VEGETAL
• 2.1. Estructura del cormo típico
• 2.2. Morfología
• 2.3. Organografía vegetal
• 2.4. Organografía reproductiva
• 2.5. La semilla
• 2.6. Factores de la germinación
• 3. BOTÁNICA SISTEMÁTICA
• 3.1. Clasificaciones antiguas y modernas
• 3.2. Organismos inferiores
• 3.3. Algas, musgos, hongos y bacterias
• 3.4. Subdivisión angiosperma
• 3.5. Clasificación
• 3.6. Clases y órdenes
• 3.7. Clase monocotiledónea
• 3.8. Órdenes y familias
• 3.9. Clase dicotiledónea
• 3.10. Órdenes y familias
• 3.11. Estudio de los géneros y especies de interés agrícola', 2, 8, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Agropecuaria', '4°', 2, 'HERRAMIENTAS Y TALLER DE MAQUINARIA AGRÍCOLA', '• 1. ORGANIZACIÓN DEL TALLER
• 1.1. Aspectos físicos del taller
• 1.2. Croquis de ubicación
• 1.3. Selecciones de un taller rural
• 1.4. Normas de seguridad y salud ocupacional
• 1.5. herramientas y equipos de soldadura
• 1.6. Herramientas de corte, presión y golpe
• 1.7. Herramientas de golpe y ajuste
• 1.8. Prácticas de soldadura de arco
• 2. INTRODUCCIÓN A LA MAQUINARIA AGRÍCOLA
• 2.1. Evolución de la maquinaria agrícola
• 2.2. Clasificación de maquinaria
• 3. MANTENIMIENTO GENERAL DEL TRACTOR Y MOTOCULTOR
• 3.1. Tipos de mantenimiento.
• 3.2. Mantenimiento de las máquinas y herramientas
• 3.3. Reposición de las piezas desgastadas
• 3.4. Prácticas de taller
• 3.5. El tractor y motocultor en la mecanización agropecuaria
• 3.6. Operación, mantenimiento, precauciones y señalización
• 3.7. Cambio de aceite al motor y caja de cambio
• 3.8. Cambio de líquido hidráulico
• 3.9. Cambio de filtros de combustible, aceite, y aire
• 3.10. Clases de lubricantes
• 3.11. Regulado de aire y agua de llantas del tractor
• 3.12. Vulcanización', 1, 8, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Agropecuaria', '4°', 3, 'INTRODUCCIÓN A LA ECOLOGÍA Y AGRO CLIMATOLOGÍA', '• 1. ECOLOGÍA
• 1.1. Historia de la ecología
• 1.2. División de la ecología
• 1.3. Ecosistemas
• 1.4. Factores ecológicos
• 1.5. Bióticos y abióticos
• 1.6. Comunidad y población
• 1.7. Los ciclos ecológicos
• 1.8. El ciclo del agua, del nitrógeno, del carbono
• 2 ESTUDIO DE LOS ECOSISTEMAS
• 2.1. Dependencias nutricionales de los ecosistemas
• 2.2. Organismos autótrofos y heterótrofos
• 2.3. Cadenas y redes alimenticias
• 2.4. Adaptaciones y nichos ecológicos
• 2.5. Relaciones inter específicas
• 2.6. Simbiosis y antagonismo
• 2.7. Clasificación ecológica
• 2.8. Mapa ecológico
• 2.9. Simbología ecológica
• 3 METEOROLOGÍA Y AGRO CLIMATOLOGÍA
• 3.1. Estructura y composición de la atmósfera
• 3.2. Definición de meteorología y climatología
• 3.3. Tiempo y clima
• 3.4. Aplicaciones, predicciones y estadísticas climáticas
• 3.5. Importancia del clima en la producción
• 4. ESTACIÓN METEOROLÓGICA
• 4.1. Elementos del tiempo y clima
• 4.2. Temperatura
• 4.3. Nubosidad
• 4.4. Precipitación
• 4.5. Radiación solar
• 4.6. Viento
• 4.7. Evaporación
• 4.8. Presión atmosférica
• 4.9. Humedad atmosférica
• 4.10. Heladas
• 4.11. Fase fenológica
• 4.12. Observaciones fenológicas
• 4.13. Índices bioclimáticos
• 4.14. Registros', 1, 8, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Agropecuaria', '5°', 1, 'EDAFOLOGÍA Y CONSERVACIÓN DE SUELOS', '• 1. INTRODUCCIÓN AL ESTUDIO DE SUELOS
• 1.1. Edafología
• 1.2. Factores y procesos de formación del suelo
• 1.3. Perfil del suelo
• 1.4. Composición del suelo
• 2. PROPIEDADES FÍSICAS DEL SUELO
• 2.1. Propiedades físicas del suelo
• 2.2. Clases de suelos y sus nombres texturales
• 2.3. Densidad aparente y densidad real
• 2.4. Porcentaje de porosidad
• 2.5. Estructura de los suelos
• 2.6. Clases de estructura
• 2.7. Otras propiedades físicas
• 3. PROPIEDADES QUÍMICAS DEL SUELO
• 3.1. Potencial de hidrogeno (pH)
• 3.2. Conductividad eléctrica
• 3.3. Coloides del suelo
• 3.4. Bases intercambiables
• 3.5. Capacidad de intercambio catiónico (CIC)
• 4. MATERIA ORGÁNICA
• 4.1. Influencia de la materia orgánica
• 4.2. Fuentes de materia orgánica
• 4.3. Descomposición de la materia orgánica
• 4.4. Origen del humus y turba
• 4.5. Relación carbono-nitrógeno
• 5. INTRODUCCIÓN AL MANEJO SUELOS
• 5.1. Degradación del suelo
• 5.2. Factores que influyen en la degradación de suelos: riego, Maquinarias agrícolas
• 5.3. Mono cultivo, fertilización y sobrepastoreo
• 5.4. Agentes que influyen en la erosión: agua, viento y temperatura
• 5.5. Factores biológicos
• 5.6. Tipos de erosión: erosión hídrica y erosión eólica
• 6. MANEJO DE SUELOS ÁCIDOS Y ALCALINOS
• 6.1. Naturaleza de la acidez del suelo
• 6.2. Encalado
• 6.3. Efectos del encalado
• 6.4. Naturaleza de salinidad del suelo
• 6.5. Prácticas de recuperación de suelos alcalino
• 7. PRÁCTICAS CULTURALES Y MECÁNICAS
• 7.1. Cultivos de cobertura y los abonos verdes
• 7.2. Rotación de cultivos
• 7.3. Cultivos en curvas de nivel
• 7.4. Cultivos en fajas
• 7.5. Cultivos de cobertura
• 7.6. Canales de desviación
• 7.7. Construcción de terrazas
• 7.8. Control de cárcavas', 1, 12, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Agropecuaria', '5°', 1, 'AGUA Y RIEGOS', '• 1. EL SUELO COMO RESERVORIO DE AGUA
• 1.1. Importancia de la textura y estructura del suelo agrícola
• 1.2. Densidad real
• 1.3. Densidad aparente
• 1.4. Porosidad del suelo
• 1.5. Capacidad de campo de un suelo y punto de marchitez
• 1.6. Humedad aprovechable
• 1.7. Velocidad de infiltración
• 1.8. Relación agua - suelo - planta', 2, 12, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Agropecuaria', '5°', 2, 'PRODUCCIÓN AGRÍCOLA Y BIOINSUMOS', '• 1. GENERALIDADES E IMPORTANCIA ECONÓMICA
• 1.1. Generalidades
• 1.2. Importancia y utilidad de los cultivos
• 1.3. Variedades de cultivos de la zona
• 1.4. Planificación de la producción
• 1.5. Semillas y formas de desinfección
• 1.6. Requerimientos edafoclimáticos de los cultivos
• 1.7. Siembra directa
• 1.8. Siembra indirecta
• 1.9. Densidad de siembra de los cultivos
• 1.10. Almácigos y trasplante
• 2. CONTROL DE PLAGAS Y ENFERMEDADES
• 2.1. Químico, biológico y mecánico
• 2.2. Medidas preventivas', 1, 12, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Agropecuaria', '5°', 3, 'SISTEMAS COMPUTACIONALES Y REDACCIÓN TÉCNICA', '• 1. OFIMÁTICA APLICADA
• 1.1. Procesadores de texto
• 1.2. Hojas de cálculo
• 1.3. Presentaciones multimedia
• 1.4. Base de datos
• 1.5. Presentaciones multimedia y base de datos aplicados a agropecuaria
• 2. TECNOLOGÍAS DE LA INFORMACIÓN Y LA COMUNICACIÓN APLICADA A LA AGROPECUARIA
• 2.1. Conectividad
• 2.2. Navegadores
• 2.3. Buscadores
• 2.4. Recursos y herramienta digitales para agropecuaria
• 3. REDACCIÓN TÉCNICA
• 3.1. Características de la redacción técnica
• 3.2. Tipos de redacción técnica aplicados a la agropecuaria
• 3.2.1. Informe de laboratorio
• 3.2.2. Informe científico
• 3.2.3. Informe técnico
• 3.2.4. Informe de avance de proyectos
• 3.2.5. Ensayos
• 3.2.6. Monografías', 1, 12, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Agropecuaria', '5°', 3, 'DESARROLLO DE LA CREATIVIDAD Y MIRADA EMPRESARIAL', '• 1. CREATIVIDAD, INNOVACIÓN Y EMPRENDIMIENTO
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
• 2.2. Perfil de grado', 2, 12, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Agropecuaria', '6°', 1, 'ANATOMÍA Y FISIOLOGÍA ANIMAL', '• 1. FUNCIONAMIENTO DE LOS ÓRGANOS EN LAS DIFERENTES ESPECIES DE PRODUCCIÓN ANIMAL
• 1.1. Terminología anatómica
• 1.2. Osteología de los animales domésticos
• 1.3. Artrología
• 1.4. Miología
• 1.5. Órganos de los sentidos
• 1.6. Sistema endocrino
• 1.7. Sistema nervioso
• 1.8. Sistema digestivo
• 1.9. Sistema urinario
• 1.10. Sistema respiratorio
• 1.11. Sistema circulatorio
• 1.12. Sistema de la reproducción de hembras y machos
• 1.13. Glándulas mamarias
• 1.14. Valores fisiológicos de las diferentes especies de producción
• 2. EVALUACIÓN DEL ESTADO DEL DESARROLLO DE UN ANIMAL
• 2.1. Tablas de desarrollo de acorde a la especie
• 2.2. Medidas morfológicas por raza y sistema de producción
• 2.3. Utilización de equipos y materiales para medidas corporales
• 2.4. Parámetros de producción según género y especie
• 3. CLASIFICACIÓN TAXONÓMICA DE LOS ANIMALES DOMÉSTICOS
• 3.1. Taxonomía de los animales domésticos
• 3.2. Glosario de términos taxonómicas
• 3.3. Zoología de animales domésticos
• 3.4. Registro de datos
• 3.5. Elaboración de planillas y hojas de registros', 1, 12, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Agropecuaria', '6°', 1, 'PRODUCCIÓN PECUARIA Y NUTRICIÓN ANIMAL', '• 1. GENERALIDADES DE PRODUCCIÓN PECUARIA
• 1.1. La pecuaria
• 1.2. Origen y características de los animales de granja
• 1.3. Razas y líneas de los animales de granja
• 2. MANEJO Y CRIANZA DE ANIMALES MENORES
• 2.1. Selección de razas y líneas
• 2.2. Alimentación y nutrición
• 2.3. Sanidad
• 2.4. Infraestructura
• 2.5. Costos de producción y registros
• 3. MANEJO Y CRIANZA DE ANIMALES MAYORES
• 3.1. Selección de razas y líneas
• 3.2. Alimentación y nutrición
• 3.3. Sanidad
• 3.4. Infraestructura
• 3.5. Costos de producción y registros
• 4. NUTRICIÓN ANIMAL
• 4.1. Nutrición animal
• 4.2. Bromatología
• 4.3. Proteínas
• 4.4. Carbohidratos
• 4.5. Lípidos y grasas
• 4.6. Vitaminas
• 4.7. Minerales
• 4.8. Agua
• 5. REQUERIMIENTOS NUTRICIONALES
• 5.1. Requerimientos nutricionales
• 5.2. Formulación de raciones
• 5.3. Programa para calcular raciones', 2, 12, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Agropecuaria', '6°', 1, 'SANIDAD ANIMAL', '• 1. SANIDAD ANIMAL
• 1.1. La sanidad animal
• 1.2. Salud y enfermedad
• 1.3. La naturaleza de la enfermedad
• 1.4. Principales enfermedades en los animales
• 1.5. Causas de la enfermedad: cooperante, estimulante y predisponente
• 1.6. Clasificación de las enfermedades
• 1.7. Enfermedades infecciosas, parasitarias, metabólicas y carenciales
• 1.8. Enfermedades congénitas
• 1.9. Higiene, profilaxis y medidas profilácticas
• 1.10. Desinfección agente desinfectantes (físicos y químicos)
• 2. MANIFESTACIONES Y SIGNOS DE ENFERMEDAD
• 2.1. Consideraciones generales
• 2.2. Síntomas (generales y particulares)
• 2.3. Síndrome, agresividad e inmunidad
• 2.4. Enfermedades aguda, crónica, subaguda y sobreaguda
• 2.5. Infección contagiosa
• 2.6. Enfermedad epizoótica, enzoótica, esporádica
• 2.7. Septicemia, bacteriemia, toxemia
• 2.8. Terminación de la enfermedad', 3, 12, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Agropecuaria', '6°', 2, 'TRANSFORMACIÓN DE PRODUCTOS AGROPECUARIOS', '• 1. LOS ALIMENTOS
• 1.1. Naturaleza de los alimentos
• 1.2. Funciones de los alimentos
• 1.3. Clasificación de los alimentos
• 1.3.1. Alimentos perecibles
• 1.3.2. Alimentos no perecibles
• 1.3.3. Clasificación de los alimentos por su pH
• 1.4. Composición de los alimentos
• 1.4.1. Hidratos de carbono
• 1.4.2. Lípidos
• 1.4.3. Proteínas
• 1.4.4. Agua, vitaminas y minerales
• 2. TECNOLOGÍA DE ALIMENTOS
• 2.1. Orígenes de la tecnología de alimentos
• 2.2. Objetivos de la tecnología de alimentos
• 2.3. Aspectos técnicos
• 2.4. Ciencia de los alimentos
• 3. PROCESADO DE FRUTAS Y HORTALIZAS
• 3.1. Elaboración de mermeladas y confituras
• 3.2. Jugos y néctares
• 3.3. Productos deshidratados
• 3.4. Pastas y salsas
• 3.5. Productos fermentados
• 3.6. Encurtidos de hortalizas
• 4. PROCESOS DE TRANSFORMACIÓN DE CÁRNICOS
• 4.1. Reconocimiento y manejo de mataderos
• 4.2. La faena de los animales obtención y valoración de la carne
• 4.3. Clasificación y utilización de diferentes cortes de la carne
• 4.4. Microbiología y deterioro de la carne
• 4.5. Materias primas, conservación de la carne y procesamiento
• 4.6. Productos cárnicos (chorizos, salami, mortadela, queso de cerdo y otros)
• 4.7. Almacenado
• 4.8. Transporte
• 4.9. Cadena de frío
• 5. PROCESO DE TRANSFORMACIÓN DE LA LECHE
• 5.1. Generalidades de la leche
• 5.2. Métodos de conservación de la leche
• 5.3. Derivados lácteos: leche pasteurizada, yogurt, quesos, mantequillas, crema, dulce de leche y otros
• 5.4. Almacenado
• 5.5. Transporte
• 5.6. Cadena de frío', 1, 12, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Agropecuaria', '6°', 2, 'ESTADÍSTICA APLICADA', '• 1. RAZONES, PROPORCIONES Y REGLA DE TRES APLICADOS A LA COMUNIDAD
• 1.1. Razones y proporciones
• 1.2. Regla de tres simples
• 1.3. Regla de tres compuesta
• 1.4. Problemas aplicados al contexto y la tecnología
• 2. SISTEMAS DE ECUACIONES LINEALES EN LA ACTIVIDAD PRODUCTIVA DE LA REGIÓN
• 2.1. Sistemas de ecuaciones de primer grado con dos incógnitas
• 2.2. Métodos de resolución
• 2.2.1. Sustitución
• 2.2.2. Igualación
• 2.2.3. Reducción
• 2.2.4. Determinantes
• 2.2.5. Gráfico
• 2.3. Sistemas de ecuaciones de primer grado con tres incógnitas
• 2.4. Método de resolución
• 2.4.1. Reducción
• 2.4.2. Determinantes
• 2.5. Resolución de problemas aplicados al contexto y la tecnología
• 3. INTRODUCCIÓN A LA GEOMETRÍA ANALÍTICA APLICADA AL CONTEXTO Y A LA TECNOLOGÍA
• 3.1. Sistemas de coordenadas rectangulares y su relación con los saberes ancestrales
• 3.2. Distancia entre dos puntos
• 3.3. División de un segmento en una razón dada
• 3.4. Área de un polígono
• 3.5. Pendiente de una recta
• 3.6. Ángulo entre dos rectas
• 3.7. Condiciones de paralelismo y perpendicularidad
• 3.8. Resolución de problemas aplicados al contexto y la tecnología', 2, 12, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Agropecuaria', '6°', 3, 'TALLER MODALIDAD DE GRADUACIÓN', '• 1. DEFENSA DE GRADO
• 1.1. Ejecución de las modalidades de graduación
• 1.2. Defensa de grado', 1, 12, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Viticultura y Enología', '4°', 1, 'CALIDAD, SEGURIDAD LABORAL Y MEDIOAMBIENTE', '• 1. SEGURIDAD Y SALUD OCUPACIONAL
• 1.1. Normas de seguridad industrial; ISO 45001
• 1.2. Normas técnicas para ambientes de trabajo
• 1.3. Indumentaria e implementos de seguridad y bioseguridad
• 1.3.1. Equipos de protección personal
• 1.3.2. Protectores corporales y de extremidades
• 1.4. Señalización de seguridad industrial
• 1.5. Código de colores de seguridad industrial
• 2. SEGURIDAD EN LA INDUSTRIA VITIVINÍCOLA
• 2.1. Visión general y efectos sobre el trabajo
• 2.2. Tipos de Riesgo
• 2.3. Buenas prácticas en la industria vitivinícola
• 2.4. Prácticas en la viticultura BPA
• 2.5. Buenas prácticas de manufactura en enología BPM
• 3. PRIMEROS AUXILIOS
• 3.1. Los primeros auxilios
• 3.2. Principios básicos y normas de actuación en primeros auxilios
• 3.3. Reconocimiento de signos vitales y reanimación
• 3.4. Material y locales de primeros auxilios
• 3.5. Tipos de riesgos
• 4. DERECHO LABORAL
• 4.1. Derecho al trabajo y al empleo
• 4.2. Ley General del Trabajo
• 4.3. Responsabilidades y derechos del trabajador y empleador
• 5. SISTEMAS DE GESTIÓN AMBIENTAL ISO 14001
• 5.1. Sistemas de gestión ambiental ISO 14001
• 5.2. Consumo y uso responsable de los recursos naturales
• 5.3. Manejo eficiente del agua
• 5.4. Ahorro de energía
• 5.5. Manejo de residuos sólidos y líquidos
• 5.6. Aplicación de políticas ambientales acústicas, visuales y respiratorias
• 5.7. Análisis de la contaminación del medioambiente
• 5.8. Empresas que cumplen con la ISO 14001 en Bolivia', 1, 8, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Viticultura y Enología', '4°', 2, 'BOTÁNICA Y FISIOLOGÍA VITÍCOLA', '• 1. BOTÁNICA
• 1.1. Citología
• 1.2. Partes de una célula vegetal
• 1.3. Mitosis y meiosis
• 1.4. Anatomía de las plantas de vid
• 1.5. Tejido meristemático y parenquimático
• 1.6. Tejido epidérmico
• 1.7. Tejido de sostén y tejido de conducción
• 2. MORFOLOGÍA EXTERNA DE LAS PLANTAS Y DE LA VID
• 2.1. La raíz y sus partes
• 2.2. El tallo y sus partes
• 2.3. La hoja y sus partes
• 2.4. La flor y sus partes
• 2.5. El fruto y sus partes
• 2.6. Clasificación morfológica en práctica
• 3. BOTÁNICA SISTEMÁTICA
• 3.1. Generalidades
• 3.2. Clasificación de las plantas
• 3.3. Grado de afinidad de las plantas
• 3.4. División de los reinos
• 3.5. Clasificación
• 3.6. Reino vegetal, monocotiledóneas y dicotiledóneas
• 4. LA FISIOLOGÍA VITÍCOLA
• 4.1. La fisiología
• 4.2. Relación de la fisiología vitícola con otras ciencias
• 4.3. Factores hereditarios y ambientales que afectan la fisiología de la vid
• 4.4. Interrelaciones de factores bióticos en la Fisiología de la vid
• 5. FUNCIÓN DEL AGUA EN LAS PLANTAS DE VID
• 5.1. Absorción del agua en las plantas de vid
• 5.2. El agua en el suelo
• 5.3. Raíces, sistemas radicales
• 5.4. Mecanismos de absorción
• 5.5. Conducción del agua en la planta de vid
• 5.6. Pérdida de agua en las plantas
• 5.7. Mecanismos de apertura y cierres de estomas
• 5.8. Perdida de agua de forma líquida y vapor
• 6. FISIOLOGÍA DE LA NUTRICIÓN VITÍCOLA
• 6.1. Fotosíntesis
• 6.2. Factores ambientales que afectan las actividades fotosintéticas
• 6.3. Proceso fotosintético en los cloroplastos
• 6.4. Estimación y cuantificación de estomas
• 6.5. Medición del área foliar
• 6.6. Elementos esenciales
• 6.7. Fuentes alternativas de nutrientes
• 6.8. Factores que afectan la velocidad de absorción
• 6.9. Transporte de nutrientes desde la raíz hasta las hojas
• 7. CRECIMIENTO Y DESARROLLO DE LA PLANTA DE VID
• 7.1. Ciclo fisiológico de crecimiento y desarrollo de brotes
• 7.2. Reguladores de crecimiento (auxinas, giberelinas, citoquininas, ácido abscísico)
• 7.3. Interacción hormonal a nivel celular
• 7.4. Otros reguladores de crecimiento
• 7.5. Desarrollo de la inflorescencia
• 7.6. Periodo de floración
• 7.7. Problemas de polinización y fecundación
• 7.8. Crecimiento acumulado del fruto
• 7.9. Fase herbácea de la baya
• 7.10. Fase de maduración de la baya', 1, 8, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Viticultura y Enología', '4°', 3, 'HISTORIA DE LA VITICULTURA Y LA ENOLOGÍA', '• 1. HISTORIA DE LA VITICULTURA Y ENOLOGÍA EN BOLIVIA
• 1.1. El origen histórico de las explotaciones vitivinícolas en Bolivia
• 1.2. Desarrollo geográfico de los primeros cultivos de cultivo de la vid
• 1.3. La vitivinicultura boliviana en la actualidad y sus posicionamientos estratégicos
• 2. ANTECEDENTES DE LA VITICULTURA EN TARIJA
• 2.1. Características históricas sobre la viticultura de nuestro contexto
• 2.2. Formación de los primeros parrones de vid
• 3. PRÁCTICAS CULTURALES ANCESTRALES DE LA VITICULTURA
• 3.1. Uso y manejo de las técnicas del amarrado en la vid
• 3.2. Estrategias y modos de la cosecha
• 3.3. Uso de herramientas manuales agrícolas
• 4. PRÁCTICAS CULTURALES ANCESTRALES DE LA ENOLOGÍA
• 4.1. Uso y manejo de vasijas y otros utensilios enológicos
• 4.2. Prácticas estratégicas para el cuidado y conservado del vino
• 4.3. Aspectos distintivos de la producción vitivinícola', 1, 8, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Viticultura y Enología', '4°', 3, 'INGLÉS TÉCNICO', '• 1. INFORMACIÓN PERSONAL
• 1.1. Nice to meet you
• 1.2. Five W´s and one H
• 1.3. Subject pronouns and To Be verb
• 1.4. Simple present time
• 2. LOS ARTÍCULOS Y LOS CUANTIFICADORES
• 2.1. The definite article
• 2.2. Use de word "The"
• 2.3. The indefinite article
• 2.4. Use of "a" and "an"
• 2.5. Quantifiers
• 3. OCUPACIONES - EL TÉCNICO VITICULTOR Y EL TÉCNICO ENÓLOGO
• 3.1. Jobs
• 3.2. Viticulture and viticulture technician
• 3.3. Oenology and oenology technician
• 4. LA VID Y EL VINO
• 4.1. The vine
• 4.2. Vine parts
• 4.3. Viticultural machinery
• 4.4. The wine
• 4.5. Winemaking, process flowchart
• 4.6. Equipment for wine industry
• 5. PREPOSICIONES Y CONECTORES GRAMATICALES
• 5.1. Prepositions
• 5.2. Grammar connectors
• 6. MATERIALES DE LABORATORIO Y HOJAS DE ESPECIFICACIONES
• 6.1. Lab materials
• 6.2. Datsheets
• 7. ANÁLISIS SENSORIAL O CATA DE VINOS
• 7.1. The sensory analisys
• 7.2. Wine tasting methodology', 2, 8, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Viticultura y Enología', '5°', 1, 'MICROBIOLOGÍA VITIVINÍCOLA', '• 1. INTRODUCCIÓN A LA MICROBIOLOGÍA
• 1.1. Historia de la microbiología
• 1.2. Definición, morfología y estructura de los microorganismos
• 1.3. Células procariotas y eucariotas
• 1.4. Estructura celular
• 2. PARTES Y USOS DEL MICROSCOPIO
• 2.1. Generalidades
• 2.2. Partes de un microscopio óptico.
• 2.3. Sistema óptico
• 2.4. Sistema mecánico
• 2.5. Mantenimiento y precauciones
• 3. CARACTERÍSTICAS Y CLASIFICACIÓN DE LOS MICROORGANISMOS
• 3.1. Nomenclatura y clasificación de los microorganismos
• 3.2. Características y clasificación de bacterias
• 3.3. Características y clasificación de hongos
• 3.4. Características y clasificación de protozoos
• 3.5. Características y clasificación de algas
• 4. MICROBIOLOGÍA ENOLÓGICA
• 4.1. Grupos microbianos de importancia en enología
• 4.2. Identificación y diferenciación de levaduras y bacterias en enología
• 4.3. Alteraciones del vino de origen microbiano
• 5. LEVADURAS DE VINIFICACIÓN
• 5.1. Características
• 5.2. Clasificación de las levaduras para vinificación y su aplicación
• 5.3. Metabolismo de las levaduras
• 5.4. Desarrollo de las levaduras
• 6. LAS BACTERIAS LÁCTICAS
• 6.1. Características
• 6.2. Taxonomía e identificación
• 6.3. Metabolismo de las bacterias
• 6.4. Desarrollo de las bacterias
• 7. LAS BACTERIAS ACÉTICAS
• 7.1. Características principales
• 7.2. Metabolismo de las bacterias acéticas
• 7.3. Evolución de las bacterias acéticas', 1, 12, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Viticultura y Enología', '5°', 1, 'EDAFOLOGÍA VITÍCOLA', '• 1. INTRODUCCIÓN A LA EDAFOLOGÍA
• 1.1. Generalidades
• 1.2. Descripción del suelo agrícola
• 1.3. El perfil del suelo
• 1.4. Nomenclatura de los horizontes del suelo
• 1.5. Principales horizontes
• 1.6. Letras sufijo, prefijo, más usuales
• 1.7. Descripción de horizontes del suelo
• 1.8. La materia orgánica del suelo
• 1.9. Descripción de calicatas del suelo
• 2. MATERIA ORGÁNICA DEL SUELO
• 2.1. Materia orgánica del suelo
• 2.2. Principales agregados
• 2.3. Propiedades de la materia orgánica
• 2.4. Distribución de la materia orgánica en el suelo
• 2.5. Ventajas de su aplicación al suelo
• 2.6. Rotación de cultivos
• 2.7. Abonos verdes
• 2.8. Transporte de nutrientes desde la raíz hasta las hojas
• 3. PROPIEDADES FÍSICAS DEL SUELO
• 3.1. Apreciación de la textura del suelo
• 3.2. Métodos para determinar la textura en laboratorio
• 3.3. Clases texturales
• 3.4. Clases de tamaño de partículas de las familias texturales
• 3.5. Densidad y porosidad del suelo
• 3.6. Porosidad
• 3.7. Consistencia del suelo
• 3.8. Color del suelo', 2, 12, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Viticultura y Enología', '5°', 2, 'VITICULTURA I', '• 1. ORGANOGRAFÍA DE LA VID
• 1.1. Introducción
• 1.2. Zonas de la planta
• 1.3. Zona radicular
• 1.4. Zona aérea
• 2. FENOLOGÍA DE LA VID
• 2.1. Fenología de la vid
• 2.2. Fases fenológicas
• 2.3. Descripción fenológica
• 2.4. Clasificación botánica de la vid
• 2.5. Variedades de vid
• 3. CICLOS VEGETATIVOS Y REPRODUCTIVOS
• 3.1. Ciclo vegetativo anual
• 3.2. Ciclo reproductor
• 3.3. Iniciación floral
• 3.4. Floración, cuajado y corrimiento
• 3.5. Desarrollo de las bayas
• 4. AMPELOGRAFÍA DE LA VID
• 4.1. Origen y evolución de la vid
• 4.2. Sistemática de la vid y características de sus principales especies
• 4.3. Erosión genética de la vid
• 4.4. Características ampelográficas
• 4.5. Características ampelográficas varietales
• 4.6. Morfología de la vid
• 4.7. Principales características varietales de variedades de mesa
• 4.8. Principales características de variedades de vino
• 4.9. Clasificación ampelográfica e Identificación varietal
• 5. PODA DE LA VID
• 5.1. Conceptos generales
• 5.2. Importancia de la poda en el viñedo
• 5.3. Elementos de la poda
• 5.4. Poda de invierno
• 5.5. Poda de verano
• 5.6. Elementos principales de la poda, tronco, brazos cargadores y pitones
• 5.7. Operaciones en verde
• 6. SISTEMAS DE PODA DE PRODUCCIÓN Y SUS PRINCIPALES EFECTOS
• 6.1. Sistema guyot
• 6.2. Poda de cordón
• 6.3. Otros sistemas
• 7. SISTEMAS DE CONDUCCIÓN
• 7.1. Antecedentes y tendencias actuales
• 7.2. Conceptos y caracterización del sistema de conducción
• 7.3. Diferentes sistemas de conducción
• 7.4. Sistemas de conducción con apoyo y sin apoyo', 1, 12, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Viticultura y Enología', '5°', 3, 'MATEMÁTICA APLICADA', '• 1. CÁLCULO DE MEDIDAS UTILIZADAS EN LA VITIVINICULTURA
• 1.1. Unidades de medida (masa, volumen y superficies)
• 1.2. Unidades de medición
• 1.3. Notación científica (sistema abreviado de números)
• 1.4. Prefijos y símbolos más utilizados
• 1.5. Conversión de unidades más útiles
• 1.6. Ejercicios prácticos de aplicación
• 2. REGLA DE TRES
• 2.1. Introducción
• 2.2. Regla de tres simple - directa e inversa
• 2.3. Regla de tres compuesta
• 2.4. Regla de tres compuesta directa
• 2.5. Regla de tres compuesta inversa
• 2.6. Regla de tres compuesta mixta
• 2.7. Porcentajes
• 2.8. Ejercicios de aplicación regla simple y compuesta
• 3. CÁLCULO DEL MOVIMIENTO DE FLUIDOS
• 3.1. La hidrodinámica
• 3.2. Líneas de corriente
• 3.3. Tubo de corriente
• 3.4. Ecuación de continuidad
• 3.5. Caudal
• 3.6. Teorema de Bernoulli
• 3.7. Problemas de aplicación', 1, 12, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Viticultura y Enología', '5°', 3, 'TALLER DE MODALIDAD DE GRADUACIÓN Y DESARROLLO DE LA CREATIVIDAD', '• 1. CREATIVIDAD, INNOVACIÓN Y EMPRENDIMIENTO
• 1.1. Creatividad e innovación
• 1.2. Emprendimiento
• 1.3. Cualidades de un emprendedor
• 1.4. Estudio de mercado
• 1.5. Modelo de negocio
• 1.6. Plan de negocio
• 1.7. De la idea a la acción
• 2. MODALIDADES DE GRADUACIÓN EN EL BACHILLERATO TÉCNICO HUMANÍSTICO
• 2.1. Modalidades de graduación
• 2. Proyecto de Emprendimiento Productivo
• 3. Proyecto de Innovación
• 4. Práctica Laboral Comunitaria
• 2.2. Perfil de grado', 2, 12, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Viticultura y Enología', '6°', 1, 'LABORES VITÍCOLAS Y MAQUINARIA', '• 1. PRODUCCIÓN DE PLANTINES
• 1.1. Producción de plantines francos
• 1.2. Producción de plantines injertados en campo
• 2. PLANTACIÓN DEL VIÑEDO
• 2.1. Principales labores de plantación
• 2.2. Preparación del terreno
• 2.3. Acondicionamiento del terreno
• 2.4. Orientación, trazado, sistemas de conducción
• 2.5. Plantación
• 3. LABORES CULTURALES DEL VIÑEDO
• 3.1. Desmalezado
• 3.2. Riego
• 3.3. Manejo de plantines en crecimiento
• 3.4. Manejo de viñedos en producción
• 3.5. Manejo del control fitosanitario
• 3.6. Tratamiento fitosanitario en cada ciclo de la vida
• 3.7. Fertilización de invierno, verano y foliar
• 4. COSECHA DE UVA
• 4.1. Medición de la madurez
• 4.2. Cosecha de uva de mesa y vinificación
• 4.3. Cosecha de uva para almacenaje en frio
• 5. CLIMATOLOGÍA - ELEMENTOS POSITIVOS Y ADVERSOS PARA LA VID
• 5.1. Horas frio en viticultura
• 5.2. Cálculo de horas frio
• 5.3. Tratamientos para el letargo
• 5.4. Adversidades climáticas de la vid
• 5.5. Heladas de primavera
• 5.6. Granizo
• 5.7. Otras adversidades en la viticultura
• 6. TÉCNICAS DE RIEGO
• 6.1. Tipos de riego
• 6.2. Componentes de sistemas de riego
• 6.3. Dosis se riego
• 6.4. Demanda de agua para riego
• 6.5. Riego por goteo
• 7. ENFERMEDADES Y PLAGAS DE LA VID
• 7.1. Enfermedades de la vid
• 7.2. Plagas de la vid
• 7.3. Uso de plaguicidas en la producción de vid
• 7.4. Métodos de control de plagas
• 8. MAQUINARIA VITÍCOLA
• 8.1. Importancia y evolución de la maquinaria vitícola
• 8.2. Tecnología de la maquinaria vitícola.
• 8.3. Tractores viñateros
• 8.4. Implementos vitícolas y sus funciones
• 8.5. Maquinaria fitosanitaria', 1, 12, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Viticultura y Enología', '6°', 1, 'ENOLOGÍA BÁSICA', '• 1. ENOLOGÍA
• 1.1. Desarrollo de la enología Bolivia
• 1.2. Control de calidad y tipo de vinos
• 1.3. Esquematización del proceso de elaboración de vinos
• 1.4. Composición del vino
• 2. MADURACIÓN DE LA UVA
• 2.1. Evolución de los compuestos de la uva
• 2.2. Controles de la evolución de la madurez
• 2.3. Determinación del momento de la vendimia
• 2.4. Sobre maduración de la uva y las añadas
• 2.5. Transporte de la uva de la viña y recepción en la bodega
• 2.6. Características organolépticas en diferentes periodos de la maduración
• 3. TRATAMIENTOS MECÁNICOS APLICADOS A LA VENDIMIA - UVA
• 3.1. La vendimia: tratamiento mecánico, tratamiento químico
• 3.2. Valoración y selección de uva
• 3.3. Despalillado y estrujado de la uva
• 3.4. Escurrido y prensado
• 3.5. Desfangado', 2, 12, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Viticultura y Enología', '6°', 2, 'ENOLOGÍA BÁSICA', '• 4. FENÓMENOS PREFERMENTATIVOS
• 4.1. Mejoras y corrección de Vendimias
• 4.2. Transformaciones enzimáticas
• 4.3. Maceraciones
• 4.4. Factores de oxidación en vendimias y vinos
• 4.5. Transformaciones microbianas, levaduras y bacterias
• 5. EL ANHÍDRIDO SULFUROSO E INSUMOS COMPLEMENTARIOS EN LA VENDIMIA
• 5.1. Propiedades del anhídrido sulfuroso
• 5.2. Sulfitado de la vendimia
• 5.3. Estados del anhídrido sulfuroso en los vinos
• 5.4. Dosis de aplicación
• 5.5. Modos de empleo
• 6. VINIFICACIONES TRADICIONALES EN BLANCO, TINTO, ROSADO Y DULCES
• 6.1. Esquematización de los procesos de vinificación
• 6.2. Técnica de vinificación: blancos, rosados dulces y otros
• 6.3. Legislación de los vinos
• 7. PROCESO DE ELABORACIÓN DE VINO BASE Y DESTILACIÓN DE SINGANI
• 7.1. Elaboración de vino base para destilación
• 7.2. Controles y dosificación de conservantes
• 7.3. Los efectos de los orujos y borras en el destilado
• 7.4. Legislación del singani
• 7.5. Proceso de destilación
• 7.6. Controles en el proceso de destilación
• 7.7. Procesos y mejores realizadas al singani', 1, 12, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Viticultura y Enología', '6°', 2, 'TÉCNICAS ENOLÓGICAS Y MAQUINARIA', '• 1. LA BODEGA
• 1.1. La bodega
• 1.2. Orientación y ubicación de la bodega
• 1.3. Locales de una bodega
• 1.4. Drenajes
• 2. OPERACIONES GENERALES EN LAS DIFERENTES VINIFICACIONES
• 2.1. Encubado
• 2.2. Mejoras y correcciones de vendimias
• 2.3. Siembra de lavaduras, enzimas y nutrientes
• 2.4. Tratamientos y fenómenos pre fermentativos
• 2.5. Remontajes y bazuqueo
• 3. APLICACIÓN DE INSUMOS EN EL PROCESO DE VINIFICACIÓN
• 3.1. Corrección de vendimias defectuosas
• 3.2. Insumos usados en la etapa de molienda conservantes y antioxidante
• 3.3. Insumos de encubado
• 3.4. Intervenciones durante la fermentación alcohólica
• 3.5. Insumos y control de la fermentación maloláctica
• 3.6. Insumos de estabilización y conservación del vino
• 4. INSUMOS DE CLARIFICACIÓN Y FILTRACIÓN
• 4.1. Aspectos a conocer de la limpidez del vino
• 4.2. Tipos de clarificante: orgánicos (proteicos), minerales y químicos
• 4.3. Ensayos de manejo y aplicación de clarificantes
• 4.4. Formas y tipos de filtración
• 4.5. Mecanismo de la clarificación y mecanismos de filtración
• 5. MAQUINARIA Y EQUIPOS EN EL PROCESO DE VINIFICACIÓN
• 5.1. Mecanismo de funcionamiento de las moledoras - despalilladoras
• 5.2. Tipos de bombas (centrifugas, bombas pistón, etc.)
• 5.3. Tipos de prensas
• 5.4. Tanques de fermentación
• 5.5. Depósitos de vinificación en general
• 5.6. Filtros para vinos
• 5.7. Equipos adicionales en la vinificación', 2, 12, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Viticultura y Enología', '6°', 3, 'QUÍMICA APLICADA', '• 1. CONCEPTOS FUNDAMENTALES EN VITICULTURA Y ENOLOGÍA
• 1.1. Importancia de la química para la vida
• 1.2. Materia y energía, masa, densidad
• 1.3. Factores de conversión de unidades utilizadas en viticultura y enología
• 1.4. Temperatura y escalas de temperatura
• 1.5. Problemas de aplicación
• 2. ESTRUCTURA DE ÁTOMOS Y MOLÉCULAS EN VITICULTURA Y ENOLOGÍA
• 2.1. Los elementos, compuestos y la tabla periódica
• 2.2. Los átomos, número atómico y peso atómico
• 2.3. Molécula y peso molecular
• 2.4. Mol y volumen molar
• 2.5. Problemas de aplicación
• 3. QUÍMICA INORGÁNICA
• 3.1. Formación de ácidos y bases
• 3.2. Compuestos ternarios, ácidos, radicales y sales
• 3.3. Los ácidos y bases utilizados en viticultura y enología
• 3.4. Escalas de pH, soluciones valoradas e indicadores
• 3.5. Reacciones químicas
• 4. QUÍMICA ORGÁNICA
• 4.1. Compuestos orgánicos y su importancia en enología
• 4.2. Clasificación de los compuestos orgánicos
• 4.3. Alcoholes, azúcares, cetonas, aldehídos y ácidos carboxílicos
• 5. COMPOSICIÓN QUÍMICA DE LA BAYA
• 5.1. Composición del escobajo
• 5.2. Composición de la semilla
• 5.3. Composición del hollejo
• 5.4. Composición de la pulpa
• 6. COMPOSICIÓN QUÍMICA DEL MOSTO DE UVA
• 6.1. Introducción
• 6.2. Azucares presentes en la baya
• 6.3. Sustancias aromáticas
• 6.4. Ácidos orgánicos
• 6.5. Compuestos fenólicos
• 6.6. Sales y minerales presentes en la baya', 1, 12, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Viticultura y Enología', '6°', 3, 'TALLER DE MODALIDAD DE GRADUACIÓN', '• 1. DEFENSA DE GRADO
• 1.1. Ejecución de las modalidades de graduación
• 1.2. Defensa de grado', 2, 12, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Turismo y Hotelería', '4°', 1, 'SEGURIDAD TURÍSTICA Y PRIMEROS AUXILIOS', '• 1. SEGURIDAD EN TURISMO
• 1.1. Principios básicos de la seguridad turística
• 1.2. Variables generales de inseguridad
• 1.3. Gestión de riesgo de la actividad turística
• 1.4. Riesgo, amenaza y vulnerabilidad
• 1.5. Geografía, clima y condiciones
• 1.6. Plan de prevención y manejo de Riesgos
• 1.7. Pautas para abandonar lugares con riesgo
• 1.8. Protocolo de seguridad
• 1.9. Prevención y evaluación de riesgos en actividades turísticas
• 1.10. Protocolos de acción
• 1.11. Atención a personas con discapacidad
• 2. EL GUÍA DE TURISMO Y LOS RIESGOS DE SU PROFESIÓN
• 2.1. Preparación
• 2.2. Alimentación e hidratación
• 2.3. Grupo humano
• 3. PRIMEROS AUXILIOS
• 3.1. Primeros auxilios
• 3.2. Principios básicos y normas de actuación en primeros auxilios
• 3.3. Reconocimiento de signos vitales y reanimación
• 3.4. Elementos de un botiquín
• 3.5. Tipos de accidentes y como auxiliarlos
• 3.6. Normas de actuación
• 3.7. PAS (proteger, avisar y socorrer)
• 3.8. Evaluación secundaria
• 3.9. VOS (ver, oír y sentir)
• 3.10. RCP (Respiración cardiopulmonar)
• 4. DERECHO LABORAL
• 4.1. Derecho al trabajo y al empleo
• 4.2. Ley General del Trabajo
• 4.3. Responsabilidades y derechos del trabajador y empleador
• 5. SISTEMAS DE GESTIÓN AMBIENTAL ISO 14001
• 5.1. Sistemas de gestión ambiental ISO 14001
• 5.2. Consumo y uso responsable de los recursos naturales
• 5.3. Aplicación de políticas ambientales acústicas, visuales y respiratorias
• 5.4. Análisis de la contaminación del medioambiente
• 5.5. Empresas que cumplen con la ISO 14001 en Bolivia', 1, 8, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Turismo y Hotelería', '4°', 2, 'NORMATIVA Y LEGISLACIÓN TURÍSTICA', '• 1. LEY GENERAL DEL TURISMO N° 292
• 1.1. Ámbito de aplicación y disipaciones generales
• 1.2. Marco institucional
• 1.3. Importancia del turismo, principios, definiciones
• 1.4. Objetivo de la política estatal, ente rector, atribuciones
• 1.5. Competencias de otros organismos
• 1.6. Gobierno departamental
• 1.7. Gobiernos municipales
• 2. REGLAMENTOS ESPECÍFICOS
• 2.1. Normativa departamental
• 2.2. Categorización de establecimiento de hospedaje y servicios
• 2.3. Consejos departamentales, derechos y obligaciones
• 2.4. Registros departamentales y nacionales de turismo
• 2.5. Empresas operadoras de servicios turístico, empresas de viaje
• 2.6. Empresas extranjeras prestadoras de servicios turísticos
• 2.7. Sanciones
• 2.8. Procedimientos para sanciones
• 2.9. Reglamentos de empresas operadoras de turismo receptivo
• 2.10. Reglamento de establecimientos de hospedaje
• 2.11. Reglamentos de restaurantes turísticos y peñas folklóricas
• 2.12. Reglamento de la policía turística
• 3. REGLAMENTO DE HOSPEDAJE TURÍSTICO EN BOLIVIA
• 3.1. Condiciones generales
• 3.2. Condiciones específicas
• 3.3. Aplicación de la Reglamentación vigente', 1, 8, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Turismo y Hotelería', '4°', 2, 'TECNOLOGÍA DE LA INFORMACIÓN APLICADA AL TURISMO', '• 1. MARKETING DIGITAL
• 1.1. Marketing
• 1.2. Herramientas de marketing digital para emprendimientos productivos
• 1.3. Taller: marketing digital para emprendimientos productivos del contexto
• 2. OFIMÁTICA APLICADA AL TURISMO
• 2.1. Procesadores de texto
• 2.2. Procesadores de hojas de cálculo
• 2.3. Aplicaciones para presentaciones interactivas
• 2.4. Base de datos aplicadas al turismo
• 2.5. Herramientas digitales en línea para la promoción de productos turísticos', 2, 8, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Turismo y Hotelería', '4°', 3, 'LENGUA ORIGINARIA', '• 1. CARACTERÍSTICAS DE LA LENGUA ORIGINARIA
• 1.1. Las vocales y las consonantes
• 1.2. Fonética del idioma originario
• 1.3. Formación de palabras
• 1.4. Verbos más comunes
• 2. APRENDIENDO A RELACIONARSE CON LAS PERSONAS
• 2.1. Presentación
• 2.2. Pregunta para conocer a otra persona: nombre, lugar donde vive, procedencia y otros
• 2.3. Preguntas para saber direcciones
• 3. PRINCIPIOS DIDÁCTICOS EN LA ENSEÑANZA DE LA LENGUA ORIGINARIA
• 3.1. Culturales
• 3.2. Tradiciones y costumbres (danzas, descripción de ropa tradicional y textiles)
• 3.3. Nombres de lugares turísticos en lengua originaria
• 4. EL ENTORNO SOCIAL
• 4.1. La vestimenta
• 4.2. El tiempo
• 4.3. Lugares públicos
• 4.4. Ocupaciones y profesiones
• 5. EL ENTORNO LABORAL
• 5.1. Atención y servicio al cliente
• 5.2. Preguntando sobre las personas
• 5.3. Procedencia
• 5.4. Pertenencia posesivos
• 5.5. Atención telefónica
• 6. DIÁLOGOS
• 6.1. En la casa
• 6.2. En el mercado
• 6.3. En el centro de salud
• 6.4. En la oficina
• 6.5. En las actividades turística', 1, 8, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Turismo y Hotelería', '5°', 1, 'PRINCIPIOS BÁSICOS DEL TURISMO', '• 1. ORIGEN Y EVOLUCIÓN DEL TURISMO
• 1.1. Edad antigua
• 1.2. Edad media
• 1.3. Edad moderna
• 1.4. Edad contemporánea
• 1.5. Estadística sobre turismo internacional en la actualidad
• 1.6. Inter, multi y transdisciplinariedad del turismo
• 2. SISTEMA Y PRODUCTOS TURÍSTICOS
• 2.1. Sistema turístico
• 2.2. Elementos del sistema turístico
• 2.3. Producto turístico
• 2.4. Elementos del producto turístico
• 3. OFERTA TURÍSTICA
• 3.1. Atractivo turístico
• 3.2. Recurso turístico
• 3.3. Patrimonio turístico
• 3.4. Categorización
• 3.5. Jerarquización
• 4. ATRACTIVOS TURÍSTICOS SEGÚN LA CATEGORIZACIÓN
• 4.1. Sitios naturales
• 4.2. Patrimonio urbano arquitectónico, artístico, museos y manifestaciones culturales
• 4.3. Etnografía y folklore
• 4.4. Realizaciones técnicas científicas
• 4.5. Acontecimientos programados
• 5. INVENTARIARÍAN Y JERARQUIZACIÓN DE ATRACTIVOS TURÍSTICOS
• 5.1. Diagnóstico del contexto turístico
• 5.2. Recolección de la información
• 5.3. Verificación de campo
• 5.4. Elaboración de la ficha de inventario
• 5.5. Jerarquización
• 5.6. Ficha de jerarquización de recursos turísticos', 1, 12, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Turismo y Hotelería', '5°', 2, 'GEOGRAFÍA TURÍSTICA', '• 1. GEOGRAFÍA TURÍSTICA Y BOLIVIANA
• 1.1. Geografía turística y boliviana
• 1.2. Localización de las actividades turísticas
• 1.3. Factores espaciales, ambientales, culturales y medioambiente
• 1.4. Factores dinámicos
• 1.5. Áreas geográficas bolivianas
• 2. DESTINOS TURÍSTICOS DE BOLIVIA
• 2.1. Salar de Uyuni
• 2.2. Sucre Potosí
• 2.3. Lago Titicaca
• 2.4. Tiwanaku
• 2.5. Madidi
• 2.6. Oruro
• 2.7. Carnaval
• 2.8. Trópico de Cochabamba
• 2.9. El Chaco
• 2.10. Misiones
• 2.11. Pantanal
• 2.12. Amazonía
• 3. SISTEMAS DE INFORMACIÓN GEOGRÁFICA
• 3.1. Sistema de información
• 3.2. Google Earth
• 3.3. Producción cartografía turística
• 3.4. Producción de mapas turísticos físicos y digitales del contexto', 1, 12, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Turismo y Hotelería', '5°', 2, 'TURISMO SUSTENTABLE', '• 1. CARACTERÍSTICAS DEL TURISMO SUSTENTABLE Y SOSTENIBLE
• 1.1. El Turismo sostenible
• 1.2. El Turismo sustentable
• 2. DESARROLLO DEL TURISMO SUSTENTABLE Y SOSTENIBLE
• 2.1. Económico
• 2.2. Sociocultural
• 2.3. Medioambiental
• 3. PILARES DE LA SOSTENIBILIDAD TURÍSTICA
• 3.1. Cambio climático
• 3.2. Destrucción de ecosistemas
• 4. TIPOS
• 4.1. Ecoturismo
• 4.2. Turismo rural
• 4.3. Turismo comunitario', 2, 12, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Turismo y Hotelería', '5°', 3, 'ADMINISTRACIÓN HOTELERA Y RELACIONES PÚBLICAS', '• 1. RELACIONES PÚBLICAS
• 1.1. Su significación e implicaciones
• 1.2. Identidad e imagen corporativa
• 1.3. Hablar en público y 1ra palabra escrita, locución y redacción
• 2. ADMINISTRACIÓN HOTELERA
• 2.1. Hotelería
• 2.2. Clasificación y categorización de establecimientos
• 2.3. Organización y estructura funcional del hotel
• 2.4. Prácticas de administración hotelera
• 3. ORGANIZACIÓN DE EVENTOS Y TIPOS DE EVENTOS
• 3.1. Clasificación de eventos
• 3.2. Planificación de eventos
• 3.3. Organización de eventos: Congresos, ferias y convenciones
• 3.4. El fam tour y otras modalidades de promoción
• 3.5. Evaluación de las acciones implementadas, desde esta área
• 4. PROTOCOLO
• 4.1. Tipos de protocolo
• 4.2. Protocolo como guía de acción
• 4.3. Normas de comportamiento social', 1, 12, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Turismo y Hotelería', '5°', 3, 'DESARROLLO DE LA CREATIVIDAD Y MIRADA EMPRESARIAL', '• 1. CREATIVIDAD, INNOVACIÓN Y EMPRENDIMIENTO
• 1.1. Creatividad e innovación
• 1.2. Emprendimiento
• 1.3. Cualidades de un emprendedor
• 1.4. Estudio de mercado
• 1.5. Modelo de negocio
• 1.6. Plan de negocio
• 1.7. De la idea a la acción
• 2. GESTIÓN DE EMPRESAS TURÍSTICAS
• 2.1. Gestión de recursos humanos en el sector turístico
• 2.2. Gestión medioambiental en la empresa turística
• 2.3. Gestión de la PyME turística
• 3. LA EMPRESA (NEGOCIO) Y SUS OBLIGACIONES
• 3.1. Como constituir una empresa
• 3.2. Proceso para patentar
• 3.3. Estructura de contratos
• 4. MODALIDADES DE GRADUACIÓN EN EL BACHILLERATO TÉCNICO HUMANÍSTICO
• 4.1. Modalidades de graduación
• 4.1.1. Proyecto de Emprendimiento productivo
• 4.1.2. Proyecto de Innovación
• 4.1.3. Práctica Laboral Comunitaria
• 4.2. Perfil de grado', 2, 12, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Turismo y Hotelería', '6°', 1, 'PATRIMONIO CULTURAL Y NATURAL DE BOLIVIA', '• 1. HISTORIA DE BOLIVIA
• 1.1. Bolivia prehispánica
• 1.2. Régimen colonial
• 1.3. La república
• 1.4. Estado Plurinacional de Bolivia
• 2. CARACTERÍSTICAS DEL PATRIMONIO CULTURAL TANGIBLE E INTANGIBLE
• 2.1. Conceptualización de patrimonio turístico cultural
• 2.2. Características de la cultura
• 2.3. Elementos componentes de la cultura
• 2.4. Expresiones culturales de los pueblos de Bolivia
• 2.5. Legislación del patrimonio cultural boliviano
• 2.6. Patrimonio nacional
• 2.7. Patrimonio cultural y natural
• 3. ETNOGRAFÍA Y FOLKLORE
• 3.1. El folklore
• 3.2. Orígenes del hecho folklórico
• 3.3. Bailes, danzas y ritos ceremoniales de Bolivia (altiplano, valles y el oriente)
• 4. TRADICIONES Y SABERES LOCALES
• 4.1. Características generales
• 4.2. Lectura literal, alegórica, simbólica
• 4.3. Mitos y leyendas de Bolivia (andes, valles y oriente)
• 5. ASPECTOS GENERALES DEL PATRIMONIO NATURAL Y PAISAJÍSTICO
• 5.1. Criterios introductorios
• 5.2. Conceptualización de patrimonio natural
• 5.3. Características patrimonio natural de Bolivia
• 6. ÁREAS PROTEGIDAS DE BOLIVIA
• 6.1. Marco conceptual básico
• 6.2. SERNAP
• 6.3. Clasificación de las áreas protegidas
• 6.4. Descripción de las 22 área protegidas de Bolivia
• 7. PLAN DE MANEJO DE ÁREAS PROTEGIDAS
• 7.1. Zonificación del área
• 7.2. Determinación de capacidad de carga
• 7.3. Diseño de programas y proyecto', 1, 12, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Turismo y Hotelería', '6°', 2, 'DISEÑO DE PRODUCTOS TURÍSTICOS', '• 1. EL TURISMO
• 1.1. Sistema turístico
• 1.2. Turismo comunitario, sostenible y responsable
• 1.3. Productos turísticos
• 1.4. Tipos de productos turísticos
• 2. PRODUCTOS TURÍSTICOS
• 2.1. Elementos de un producto turístico
• 2.2. Clasificación de los productos turísticos
• 2.2.1. Productos turísticos naturales
• 2.2.2. Productos turísticos culturales
• 2.2.3. Productos turísticos de aventura
• 3. ELABORACIÓN DE UN PRODUCTO TURÍSTICO
• 3.1. Atractivos turísticos
• 3.2. Accesibilidad
• 3.3. Facilidades
• 3.4. Imagen
• 3.5. Costo y precio
• 4. DISEÑO DE PRODUCTOS TURÍSTICOS
• 4.1. Identificación del potencial turístico
• 4.2. Situación actual
• 4.3. Análisis FODA
• 4.4. Determinación de programas
• 4.5. Nombre del producto
• 4.6. Objetivos
• 4.7. Problema
• 4.8. Oferta
• 4.9. Demanda
• 4.10. La superestructura
• 4.11. Paquetes turísticos
• 4.12. Costos y precio
• 4.13. Comercialización', 1, 12, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Turismo y Hotelería', '6°', 2, 'TÉCNICAS DE MANEJO DE GRUPO', '• 1. TÉCNICAS DE ANIMACIÓN DE GRUPOS
• 1.1. Introducción a la animación turística
• 1.2. Tipos de animación
• 1.3. Segmentos en la animación turística
• 2. PRÁCTICAS DE GUIADO
• 2.1. Espacios turísticos
• 2.2. Prácticas en áreas cerradas
• 2.3. Técnicas e instrumentos a utilizar
• 2.4. Prácticas en áreas abiertas
• 2.5. Técnicas e instrumentos a utilizar
• 2.6. Práctica demostrativa
• 2.7. Actividades para desarrollar el tour', 2, 12, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Turismo y Hotelería', '6°', 3, 'INGLÉS', '• 1. MEETING PEOPLE
• 1.1. To Be verb
• 1.2. Modal verbs Should/shouldn''t
• 1.3. Countries, nationalities and food
• 1.4. Cardinal and ordinal numbers
• 1.5. International signs
• 1.6. Dialogue: meeting people
• 2. AT THE AIRPORT
• 2.1. Simple present tense
• 2.2. Information questions
• 2.3. An advertisement
• 2.4. Information on an airline ticket
• 2.5. Arriving and departing
• 2.6. Dialogue: at the airport
• 3. TIMETABLES AND SCHUDULES
• 3.1. Frequency adverbs and time expressions
• 3.2. Possessive adjectives and prepositions of time
• 3.3. Time and time differences
• 3.4. Arrival and departure
• 3.5. Airline timetable
• 3.6. Dialogue: Two colleagues discussing about their job schedules
• 4. AT THE HOTEL
• 4.1. There is/there are / some and any
• 4.2. Singular and plural nouns
• 4.3. Countable and uncountable nouns
• 4.4. Hotels and hotel rooms
• 4.5. Acomodation
• 4.6. Dialogue: at the hotel
• 5. AT THE RESTAURANT
• 4.4. Present continuous tense
• 4.5. Compounds with SOME and ANY
• 4.6. Both and, either or, neither nor
• 4.7. Foods and drinks
• 4.8. Vocabulary in the restaurant
• 4.9. Dialogue: in the restaurant
• 6. INGLÉS TÉCNICO APLICADO AL TURISMO
• 6.1. Vocabulario básico
• 6.1.1. Expresiones dentro del transporte, hotel y restaurante', 1, 12, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Turismo y Hotelería', '6°', 3, 'TALLER DE MODALIDAD DE GRADUACIÓN', '• 1. DEFENSA DE GRADO
• 1.1. Ejecución de las modalidades de graduación
• 1.2. Defensa de grado', 2, 12, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Agroecología', '4°', 1, 'SEGURIDAD Y SALUD OCUPACIONAL', '• Normas de seguridad industrial; ISO 45001
• Normas técnicas para ambientes de trabajo
• Indumentaria e implementos de seguridad y bioseguridad - Equipos de protección personal - Protectores corporales y de extremidades Señalización de seguridad industrial Código de colores de seguridad industrial', 1, 8, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Agroecología', '4°', 1, 'PRIMEROS AUXILIOS', '• Los primeros auxilios
• Principios básicos y normas de actuación en primeros auxilios
• Reconocimiento de signos vitales y reanimación
• Material y locales de primeros auxilios
• Tipos de riesgos', 2, 8, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Agroecología', '4°', 1, 'DERECHO LABORAL', '• Derecho al trabajo y al empleo
• Ley General del Trabajo
• Responsabilidades y derechos del trabajador y empleador', 3, 8, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Agroecología', '4°', 1, 'SISTEMAS DE GESTIÓN AMBIENTAL ISO 14001', '• Sistemas de gestión ambiental ISO 14001 Consumo y uso responsable de los recursos naturales Manejo eficiente del agua Ahorro de energía
• Manejo de residuos sólidos y líquidos
• Aplicación de políticas ambientales acústicas, visuales y respiratorias
• Análisis de la contaminación del medioambiente
• Empresas que cumplen con la ISO 14001 en Bolivia', 4, 8, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Agroecología', '4°', 2, 'MAQUINARIA AGRÍCOLA', '• Organización de taller
• Herramientas agrícolas
• Evolución de la maquinaria agrícola Clasificación de maquinaria Mantenimiento de maquinaria agrícola', 1, 8, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Agroecología', '4°', 2, 'IMPLEMENTOS AGRÍCOLAS', '• Importancia
• Clases de arados, rastras, rome plow, subsolador, niveladoras y otras
• Regulación de los arados, rastras y subsolador
• Operación, mantenimiento y reparación de los implementos
• Prácticas agrícolas', 2, 8, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Agroecología', '4°', 2, 'INTRODUCCIÓN A BOTÁNICA GENERAL', '• Características y definición
• División de la botánica
• Botánica pura
• Botánica aplicada', 3, 8, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Agroecología', '4°', 2, 'ORGANOLOGÍA VEGETAL', '• Definición
• Estructura del cormo típico
• Morfología Organografía vegetal Organografía reproductiva', 4, 8, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Agroecología', '4°', 2, 'FISIOLOGÍA VEGETAL', '• Introducción
• Difusión, osmosis y plasmólisis
• Absorción, conducción y perdida de agua en las plantas
• Fotosíntesis y respiración
• Factores que afectan la velocidad de la respiración', 1, 8, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Agroecología', '4°', 2, 'INTRODUCCIÓN AL ESTUDIO DE SUELOS', '• Introducción
• Definición edafología
• Factores y procesos de formación del suelo
• Perfil del suelo
• Composición del suelo', 2, 8, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Agroecología', '4°', 3, 'PROPIEDADES FÍSICAS DEL SUELO', '• Textura
• Clasificación de las partículas del suelo
• Clases de suelos y sus nombres texturales Densidad aparente y densidad real Porcentaje de porosidad Estructura de los suelos Clases de estructura Otras propiedades físicas; color', 1, 8, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Agroecología', '4°', 3, 'PROPIEDADES QUÍMICAS DEL SUELO', '• Definición
• PH
• Conductividad eléctrica
• Coloides del suelo
• Bases intercambiables
• Capacidad de intercambio catiónico (CIC)', 2, 8, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Agroecología', '4°', 3, 'AGUA Y AIRE DEL SUELO', '• Importancia
• Comportamiento del agua y aire en el suelo
• Movimiento del agua en el suelo
• Clases de agua en el suelo', 3, 8, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Agroecología', '4°', 3, 'BASES CONCEPTUALES DE LA AGROECOLOGÍA Y LA AGRICULTURA SUSTENTABLE', '• Conceptualización y el desarrollo de la agroecología Agricultura moderna o de alto insumos La sustentabilidad del modelo agrícola actual.
• La agroecología: el enfoque necesario para una agricultura sustentable
• Sustentabilidad ecología vs rentabilidad económica
• El análisis económico de la sustentabilidad', 4, 8, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Agroecología', '4°', 3, 'ASPECTOS BÁSICOS DEL FUNCIONAMIENTO DE LOS AGRO ECOSISTEMAS', '• El agro ecosistema
• La biodiversidad en el agro ecosistema
• Desarrollo y evolución de los ecosistemas
• Manejo de nutrientes en los agro ecosistemas
• Recursos de un agro ecosistema
• Principios de ecología de poblaciones', 1, 8, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Agroecología', '4°', 3, 'BASES ECOLÓGICO PARA EL MANEJO SUSTENTABLES DE AGRO ECOSISTEMAS', '• Principios para el manejo ecosistemas de plagas Principio de manejo de malezas
• Principio de manejo ecológico de enfermedades de cultivos
• Manejo de la biodiversidad en agro ecosistema
• Aplicación de la agroecología en los sistemas de producción
• Metodología y herramientas que utiliza agroecología', 2, 8, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Agroecología', '5°', 1, 'BOTÁNICA SISTEMÁTICA', '• Definición
• Clasificaciones antiguas y modernas.
• Organismos inferiores
• Algas, hongos, bacterias
• Subdivisión angiosperma', 1, 12, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Agroecología', '5°', 1, 'CLASIFICACIÓN DE BOTÁNICA SISTEMÁTICA', '• Clases y órdenes
• Clase monocotiledónea
• Órdenes y familias
• Clase dicotiledónea
• Órdenes y familias
• Estudio de los géneros y especies de interés agrícola', 2, 12, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Agroecología', '5°', 1, 'INTRODUCCIÓN A LA AGRO CLIMATOLOGÍA', '• Estructura y composición de la atmósfera Definición de meteorología y climatología Tiempo y clima Aplicaciones, predicciones y estadísticas climáticas
• Importancia del clima en la producción
• Estación meteorológica', 3, 12, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Agroecología', '5°', 1, 'TEMPERATURA', '• Concepto
• Causas de la variada distribución de la temperatura
• Variación de la temperatura con la altura
• Variación diaria de la temperatura
• Representaciones gráficas
• Medida de la temperatura
• La temperatura y los fenómenos vegetativos', 4, 12, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Agroecología', '5°', 1, 'PRECIPITACIÓN', '• Clases de precipitación
• Medida de la precipitación
• Isoyetas
• Régimen pluviométrico
• Precipitación artificial o forzada Tormentas', 1, 12, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Agroecología', '5°', 2, 'ELEMENTOS Y FACTORES DEL CLIMA', '• Radiación solar
• Viento
• Evaporación
• Presión atmosférica
• Humedad atmosférica
• Heladas', 1, 12, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Agroecología', '5°', 2, 'ABONOS ORGÁNICOS EN LA PRODUCCIÓN AGROECOLÓGICA', '• Definición de abonos orgánicos
• Importancia de abonos orgánicos en agricultura
• Tipos de abonos orgánicos - Estiércol - Abonos verdes - Turba - Compost - Humus de lombriz - Biol - Purines Abonos foliares naturales - Humus hidrolizado - Siliprev abono foliar
• Fungicidas naturales - Caldo sulfocálsico - Caldo bordelés
• Composición de abonos
• Ensayos y resultados con abonos orgánicos', 2, 12, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Agroecología', '5°', 2, 'BASES CONCEPTUALES DE LA AGROECOLOGÍA', '• Conceptualización y el desarrollo de la agroecología
• Agricultura moderna o de alto insumos
• La sustentabilidad del modelo agrícola actual.
• Principios básicos de la agroecología
• La agroecología: el enfoque necesario para una agricultura sustentable
• Sustentabilidad ecología vs rentabilidad económica El análisis económico de la sustentabilidad', 3, 12, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Agroecología', '5°', 3, 'ECOLOGÍA DE CULTIVOS AGRÍCOLAS', '• Fase fenológica
• Observaciones fenológicas
• Índices bioclimáticos
• Registros', 1, 12, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Agroecología', '5°', 3, 'INFRAESTRUCTURA AGROECOLÓGICA', '• Generalidades de la infraestructura agroecológica
• Depósitos agroecológicos
• Silo de almacenamiento
• almacenamiento hermético
• Plan de tratamiento agroecológicas', 2, 12, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Agroecología', '5°', 3, 'CREATIVIDAD, INNOVACIÓN Y EMPRENDEDURISMO', '• Creatividad e innovación Emprendimiento Cualidades de un emprendedor Estudio de mercado
• Modelo de negocio
• Plan de negocio
• De la idea a la acción', 3, 12, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Agroecología', '5°', 3, 'MODALIDADES DE GRADUACIÓN EN EL BACHILLERATO TÉCNICO HUMANÍSTICO', '• Modalidades de graduación - Proyecto de Emprendimiento Productivo - Proyecto de Innovación - Práctica Laboral Comunitaria
• Perfil de grado', 4, 12, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Agroecología', '6°', 1, 'HORTICULTURA GENERAL', '• Generalidades de la horticultura
• Multiplicación de especies hortícolas
• Implantación del cultivo
• Labores culturales
• Cosecha y almacenamiento
• Hortalizas de hoja
• Hortalizas de fruto
• Hortalizas de raíz y bulbo', 1, 12, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Agroecología', '6°', 1, 'FLORICULTURA', '• Generalidades
• Tipos de flores
• Flores de corte (gladiolo, rosa, clavel y jazmín)
• Parques y jardines
• Diseño de jardines Sustratos', 2, 12, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Agroecología', '6°', 1, 'LA FRUTICULTURA', '• Importancia de la fruticultura', 3, 12, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Agroecología', '6°', 1, 'CULTIVO DE CÍTRICOS (LIMA, LIMÓN, NARANJA Y MANDARINA)', '• Selección de semillas para el pie injerto
• Selección de porta injerto
• Clima y suelos
• Prácticas culturales
• Poda Propagación Fertilización Plagas y enfermedades Cosecha, embalaje, comercialización
• Costos de producción principales zonas frutícolas del país', 4, 12, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Agroecología', '6°', 2, 'EL CULTIVO DE LAS DIVERSAS FRUTAS DEL CONTEXTO', '• Características botánicas
• Porta injertos
• Variedades
• Cuidados de plantas en el vivero
• Enjertación
• Trasplante y distancias de plantación
• Labores culturales
• Podas de formación y fructificación
• Plagas y enfermedades
• Cosecha y comercialización
• Costos de producción', 1, 12, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Agroecología', '6°', 2, 'DASONOMÍA', '• Importancia y definición División de la dasonomía La silvicultura (el bosque)
• Densidad de bosque
• Características del sistema radicular, tronco y hojas
• Regeneración natural, sus características
• El árbol', 2, 12, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Agroecología', '6°', 3, 'DASOMETRÍA', '• Importancia y definición
• Medición de árboles forestales: altura y diámetro del fuste
• Cálculo de volumen del árbol en pie cúbico (m3) y árbol caído (pie tabla)
• Alternativas de corte
• Manejo del bosque (raleo selectivos, sistemáticos y combinados)
• Podas naturales y artificiales
• Efectos de la poda en la madera
• Prácticas de campo', 1, 12, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Agroecología', '6°', 3, 'VIVERO FORESTAL', '• Definición
• Factores a considerar Instalaciones y manejo del vivero forestal', 2, 12, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Agroecología', '6°', 3, 'AGROFORESTERÍA', '• Importancia y definición
• Sistemas: agrosilvícola, silvopastoril y Agrosilvopastoril
• Prácticas y técnicas en los sistemas
• Beneficios directos e indirectos de la agroforestería
• Limitaciones de la agroforestería', 3, 12, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Agroecología', '6°', 3, 'GESTIÓN AMBIENTAL', '• Marco conceptual Ecología Administración ambiental Desarrollo sostenible
• Estrategias para la implementación del desarrollo sostenible
• Ecosistema
• El deterioro ambiental
• Contaminación', 4, 12, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Agroecología', '6°', 3, 'DEFENSA DE GRADO', '• Ejecución de las modalidades de graduación
• Defensa de grado', 1, 12, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Veterinaria y Zootecnia', '4°', 1, 'SEGURIDAD Y SALUD OCUPACIONAL', '• Normas de seguridad industrial; ISO 45001
• Normas técnicas para ambientes de trabajo
• Indumentaria e implementos de seguridad y bioseguridad - Equipos de protección personal - Protectores corporales y de extremidades
• Señalización de seguridad industrial
• Código de colores de seguridad industrial', 1, 8, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Veterinaria y Zootecnia', '4°', 1, 'PRIMEROS AUXILIOS', '• Los primeros auxilios
• Principios básicos y normas de actuación en primeros auxilios
• Reconocimiento de signos vitales y reanimación
• Material y locales de primeros auxilios
• Tipos de riesgos', 2, 8, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Veterinaria y Zootecnia', '4°', 1, 'DERECHO LABORAL', '• Derecho al trabajo y al empleo Ley General del Trabajo Responsabilidades y derechos del trabajador y empleador', 3, 8, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Veterinaria y Zootecnia', '4°', 1, 'SISTEMAS DE GESTIÓN AMBIENTAL ISO 14001', '• Sistemas de gestión ambiental ISO 14001
• Consumo y uso responsable de los recursos naturales
• Manejo eficiente del agua
• Ahorro de energía Manejo de residuos sólidos y líquidos Aplicación de políticas ambientales acústicas, visuales y respiratorias Análisis de la contaminación del medioambiente
• Empresas que cumplen con la ISO 14001 en Bolivia', 4, 8, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Veterinaria y Zootecnia', '4°', 2, 'VETERINARIA Y ZOOTÉCNICA', '• Veterinaria
• Principios generales de la zootecnia
• Ámbitos de acción laboral
• Animales mayores Animales menores', 1, 8, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Veterinaria y Zootecnia', '4°', 2, 'MICROBIOLOGÍA GENERAL', '• Conceptos y generalidades Microorganismos
• Taxonomía
• Microscopía', 2, 8, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Veterinaria y Zootecnia', '4°', 2, 'BIOQUÍMICA VETERINARIA I', '• Introducción a la bioquímica veterinaria
• Carbohidratos
• Lípidos
• Proteínas
• Enzimas
• Vitaminas
• Ácidos nucleicos
• Minerales', 3, 8, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Veterinaria y Zootecnia', '4°', 3, 'ANATOMÍA Y FISIOLOGÍA VETERINARIA', '• Generalidades
• Sistema óseo
• Sistema muscular
• Sistema articular Sistema circulatorio Sistema respiratorio Sistema digestivo Sistema urinario Sistema endocrino
• Sistema tegumentario', 1, 8, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Veterinaria y Zootecnia', '4°', 3, 'INTRODUCCIÓN A SANIDAD ANIMAL', '• Sanidad animal
• Principales enfermedades en los animales mayores y menores de la región
• Programas de salud animal
• Práctica de reconocimiento de enfermedades en los animales', 2, 8, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Veterinaria y Zootecnia', '5°', 1, 'BIOQUÍMICA VETERINARIA II', '• Generalidades del metabolismo celular
• Metabolismo de carbohidratos
• Metabolismo de lípidos
• Metabolismo de proteínas', 1, 12, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Veterinaria y Zootecnia', '5°', 1, 'MICROBIOLOGÍA VETERINARIA', '• Generalidades
• Virología
• Bacteriología
• Micología
• Parasitología', 2, 12, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Veterinaria y Zootecnia', '5°', 1, 'SANIDAD ANIMAL, FARMACOLOGÍA Y BIENESTAR ANIMAL', '• Herramientas, equipos e instrumentos veterinarios Principales enfermedades en los animales mayores y menores de la región Farmacología química y biológica
• Cronograma de calendario sanitario regionalizado
• Enfermedades zoonóticas', 3, 12, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Veterinaria y Zootecnia', '5°', 2, 'CRIANZA, MANEJO Y CIRUGÍA ANIMAL', '• Semiología y etología animal
• Cirugía animal', 1, 12, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Veterinaria y Zootecnia', '5°', 2, 'GENÉTICA Y MEJORAMIENTO ANIMAL', '• Generalidades y Ley de Mendel
• Características genotípicas y fenotípicas del animal.
• Manejo y mejoramiento genético del animal
• Clasificación y selección de razas según su especie y producción
• Selección de reproductores
• Técnicas de reproducción', 2, 12, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Veterinaria y Zootecnia', '5°', 3, 'HERRAMIENTAS, EQUIPOS Y MÁQUINAS EN VETERINARIA Y ZOOTECNIA', '• Mantenimiento preventivo
• Mantenimiento correctivo
• Estuche quirúrgico
• Pistola dosificadora
• Trocar
• Fonendoscopio
• Termómetro digital y de mercurio
• Jeringas y agujas
• Mocheta o nariguera
• Microscopio
• Equipo de laboratorio
• Ordeñadora mecánica
• Equipo de inseminación animal
• Equipo de ultrasonografía Equipo de rayos X', 1, 12, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Veterinaria y Zootecnia', '5°', 3, 'CREATIVIDAD, INNOVACIÓN Y EMPRENDIMIENTO', '• Creatividad e innovación
• Emprendimiento
• Cualidades de un emprendedor
• Estudio de mercado
• Modelo de negocio
• Plan de negocio
• De la idea a la acción', 2, 12, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Veterinaria y Zootecnia', '5°', 3, 'MODALIDADES DE GRADUACIÓN EN EL BACHILLERATO TÉCNICO HUMANÍSTICO', '• Modalidades de graduación - Proyecto de Emprendimiento Productivo - Proyecto de Innovación - Práctica Laboral Comunitaria
• Perfil de grado', 3, 12, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Veterinaria y Zootecnia', '6°', 1, 'ZOOTECNIA DE ANIMALES MENORES E INFRAESTRUCTURA', '• Cunicultura (jaulas y pozas)
• Avicultura (galpones)
• Piscicultura (estanques)
• Animales de compañía (mascotas)', 1, 12, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Veterinaria y Zootecnia', '6°', 1, 'COSTOS DE PRODUCCIÓN', '• Materiales, mano de obra, otros
• Factores y costos de inversión
• Costos directos e indirectos de producción
• Análisis de los costos de operación Criterios del costo total Impacto socioambiental Sistema de seguimiento y evaluación', 2, 12, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Veterinaria y Zootecnia', '6°', 1, 'REGISTRO Y APERTURA DE UNIDADES PRODUCTIVAS', '• Granjas
• Normativas nacionales y de la Entidades Territoriales Autónomas', 3, 12, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Veterinaria y Zootecnia', '6°', 2, 'ANATOMÍA Y FISIOLOGÍA DE LA REPRODUCCIÓN', '• Aparato reproductor del macho
• Aparato reproductor de la hembra
• Gestación y parto
• Patologías de la reproducción', 1, 12, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Veterinaria y Zootecnia', '6°', 2, 'CONSTRUCCIONES RURALES Y DISEÑO DE INFRAESTRUCTURA', '• Estudio topográfico
• Ubicación del terreno
• Diseño y construcción de infraestructura.
• Utilización de materiales locales y no locales', 2, 12, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Veterinaria y Zootecnia', '6°', 2, 'ZOOTECNIA DE ANIMALES MAYORES E INFRAESTRUCTURA', '• Bovinos (establos) Camélidos (cobertizos)
• Caprinos (apriscos)
• Porcinos (porquerizas)
• Ovinos (apriscos)', 3, 12, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Veterinaria y Zootecnia', '6°', 3, 'ECOLOGÍA Y MEDIOAMBIENTE', '• Generalidades
• Características medioambientales
• Producción de animales típicos de cada región
• Cambio climático', 1, 12, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Veterinaria y Zootecnia', '6°', 3, 'DEFENSA DE GRADO', '• Ejecución de las modalidades de graduación
• Defensa de grado', 2, 12, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Gestión Ambiental', '4°', 1, 'SEGURIDAD Y SALUD OCUPACIONAL', '• Normas de seguridad
• Normas técnicas para ambientes de trabajo
• Indumentaria e implementos de seguridad y bioseguridad - Equipos de protección personal - Protectores corporales y extremidades Normas y cuidados específicos Señalización de seguridad Colores de seguridad
• Tipos de señales
• Prevención de incendios
• Primeros auxilios
• Principios básicos y normas de actuación en primeros auxilios', 1, 8, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Gestión Ambiental', '4°', 1, 'DERECHO LABORAL', '• Derecho al trabajo y al empleo
• Ley General del Trabajo
• Responsabilidades y derechos del trabajador y empleador', 2, 8, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Gestión Ambiental', '4°', 1, 'SISTEMAS DE GESTIÓN AMBIENTAL ISO 14001', '• Consumo y uso responsable de los recursos naturales
• Manejo eficiente del agua
• Ahorro de energía
• Manejo de residuos sólidos y líquidos
• Aplicación de políticas ambientales acústicas, visuales y respiratorias Análisis de la contaminación del medioambiente Empresas que cumplen con la ISO 14001 en Bolivia', 3, 8, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Gestión Ambiental', '4°', 2, 'INTRODUCCIÓN A LA GESTIÓN AMBIENTAL', '• Importancia de la gestión ambiental
• La necesidad de atención al medioambiente
• Campos de intervención de la gestión ambiental
• La naturaleza: dos relaciones diferentes Concepción científica de los recursos naturales Concepción indígena de la madre tierra y el territorio Identificación de conceptos básicos de la gestión ambiental
• Gestión ambiental
• Sistema
• Sistema vivo
• Ecosistema
• Medioambiente
• Acciones antrópicas
• Sociedad
• Tierra territorio
• Historia de la gestión ambiental
• Tratados internacionales ambientales
• Gestión ambiental (ámbito laboral) - Instituciones públicas y privadas - Economías circular
• Desarrollo sostenible
• Desarrollo sustentable', 1, 8, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Gestión Ambiental', '4°', 3, 'ECOLOGÍA', '• Definición de ecología
• Bioindicadores ambientales
• Factores abióticos
• Clima Aire Suelo Agua Factores bióticos Fauna
• Flora', 1, 8, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Gestión Ambiental', '4°', 3, 'ÁREAS PROTEGIDAS', '• Conceptos y tipificaciones de las áreas protegidas
• Reserva natural de inmovilización
• Parques nacionales
• Áreas naturales de manejo integral
• Reservas de vida silvestre
• Inspección y control dentro de áreas protegidas', 2, 8, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Gestión Ambiental', '5°', 1, 'GESTIÓN DE LA CALIDAD DEL AIRE', '• La atmosfera
• Contaminación del aire
• Identificación e impactos ambientales
• Calidad del aire (práctica en laboratorio)
• Control y prevención de la contaminación sonora (práctica en laboratorio)
• Identificación y evaluación de impactos ambientales en el municipio', 1, 12, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Gestión Ambiental', '5°', 1, 'GESTIÓN DE LA CALIDAD DEL AGUA', '• El agua (potable y residuales) Contaminación del agua Identificación e impactos ambientales
• Análisis de la calidad del agua (práctica en laboratorio, protocolo de toma de muestra)
• Calidad del agua (práctica en laboratorio)
• Tratamiento de agua potable y residual (práctica en laboratorio)
• Primario
• Secundario
• Fitorremediación
• Control y prevención de la contaminación del agua (prácticas laboratorios) Identificación y evaluación de impactos ambientales en el municipio', 2, 12, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Gestión Ambiental', '5°', 2, 'GESTIÓN DE CALIDAD DE LOS SUELOS', '• Los suelos
• Contaminación de los suelos
• Identificación e impactos ambientales
• Protocolos en la toma de muestras de los suelos.
• Calidad de los suelos
• Tratamiento de los suelos (prácticas laboratorios)
• Control y prevención de la contaminación de los suelos (práctica en laboratorio)
• Control y prevención del uso de agroquímicos (práctica en laboratorio)
• Identificación y evaluación de impactos ambientales en el municipio', 1, 12, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Gestión Ambiental', '5°', 2, 'ÁREAS PROTEGIDAS Y ECOTURISMO', '• Tipificación de áreas protegidas
• Bioindicadores
• Tipos de bioindicadores
• Bioindicadores de adaptación al ecoturismo en el municipio
• Áreas protegidas en el municipio
• Áreas protegidas en Bolivia Rutas ecológicas del municipio Ambientación de espacios para visitas de áreas protegidas', 2, 12, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Gestión Ambiental', '5°', 2, 'ELABORACIÓN DE PERFILES DE PROYECTOS AMBIENTALES', '• Naturaleza del proyecto
• Fundamentación
• Objetivos
• Metas
• Ubicación
• Procedimiento, metodología de aplicación
• Cronograma
• Recursos', 3, 12, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Gestión Ambiental', '5°', 3, 'NORMATIVA AMBIENTAL', '• Constitución Política del Estado
• Ley 1333 y sus reglamentos
• Ley de la madre tierra
• Ley 755 de gestión integral de residuos
• Convenios y tratados
• Objetivos de desarrollo sostenible (ODS)
• Conferencia Mundial de los Pueblos sobre el Cambio Climático y los Derechos de la Madre Tierra', 1, 12, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Gestión Ambiental', '5°', 3, 'SIG I', '• Sistema de Información geográfica en factores de gestión ambiental I', 2, 12, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Gestión Ambiental', '5°', 3, 'CREATIVIDAD, INNOVACIÓN Y EMPRENDIMIENTO', '• Creatividad e innovación
• Emprendimiento
• Cualidades de un emprendedor
• Estudio de mercado
• Modelo de negocio
• Plan de negocio
• De la idea a la acción', 3, 12, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Gestión Ambiental', '5°', 3, 'MODALIDADES DE GRADUACIÓN EN EL BACHILLERATO TÉCNICO HUMANÍSTICO', '• Modalidades de graduación - Proyecto de Emprendimiento Productivo - Proyecto de Innovación - Práctica Laboral Comunitaria
• Perfil de grado', 4, 12, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Gestión Ambiental', '6°', 1, 'SIG II', '• Sistema de Información geográfica en factores de gestión ambiental II', 1, 12, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Gestión Ambiental', '6°', 1, 'GESTIÓN INTEGRAL DE RESIDUOS SÓLIDOS', '• Clasificación de residuos sólidos - Residuos sólidos orgánicos - Residuos sólidos reciclables - Residuos no aprovechables - Identificación y evaluación de impactos ambientales en el municipio - Procesos de la gestión de residuos solidos - Separación en origen - Transporte - Disposición final Tratamiento de residuos sólidos orgánicos - Elaboración de compost - Elaboración de humus de lombriz - Elaboración de biol
• Tratamiento de residuos sólidos reciclables - Reducir - Reciclar - Reusar - Identificación de centros de acopio en el municipio
• Tratamiento de residuos no aprovechables - Manejo de botaderos - Control de vertedero', 2, 12, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Gestión Ambiental', '6°', 2, 'CAMBIO CLIMÁTICO GESTIÓN DE RIESGOS Y DESASTRES', '• Cambio climático - Bioremediación - Efecto invernadero (gases de efecto invernadero) - Calentamiento global - Mitigación - Resiliencia - Planes de contingencia
• Gestión de riesgos y desastres - Inundaciones - Heladas - Incendios - Movimientos sísmicos - Otros, de acuerdo a las necesidades municipales', 1, 12, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Gestión Ambiental', '6°', 2, 'PROBLEMÁTICAS AMBIENTALES', '• La problemática ambiental en el municipio y campos de intervención - Contaminación del agua - Contaminación del aire - Mal manejo de residuos solidos - Perdida de bosques (deforestación) - Degradación de suelos - Contaminación de alimentos - Disminución de especies vegetales y animales
• Amenazas y su clasificación - Físicas - Biológicas - Antrópicas Tipificación vulnerabilidades - Económica - Natural - Social - Antrópicas', 2, 12, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Gestión Ambiental', '6°', 3, 'ELABORACIÓN DE POA SECTORIAL', '• Introducción a planificación estrategia Estructura y elaboración de POA sectorial', 1, 12, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Gestión Ambiental', '6°', 3, 'SERVICIOS AMBIENTALES', '• Inspecciones ambientales
• Controles ambientales en aire
• Controles ambientales en suelo
• Controles ambientales en agua', 2, 12, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Gestión Ambiental', '6°', 3, 'ECONOMÍA CIRCULAR Y EMPRENDIMIENTOS', '• Emprendimientos de triple impacto
• Agentes productivos
• Modelos de negocios (canvas)
• MyPES', 3, 12, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Gestión Ambiental', '6°', 3, 'DEFENSA DE GRADO', '• Ejecución de las modalidades de graduación
• Defensa de grado', 4, 12, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Administración de Empresas', '4°', 1, 'SEGURIDAD Y SALUD OCUPACIONAL', '• Normas de seguridad industrial; ISO 45001
• Normas técnicas para ambientes de trabajo
• Indumentaria e implementos de seguridad y bioseguridad - Equipos de protección personal - Protectores corporales y de extremidades Señalización de seguridad industrial Código de colores de seguridad industrial', 1, 8, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Administración de Empresas', '4°', 1, 'PRIMEROS AUXILIOS', '• Los primeros auxilios
• Principios básicos y normas de actuación en primeros auxilios
• Reconocimiento de signos vitales y reanimación
• Material y locales de primeros auxilios
• Tipos de riesgos', 2, 8, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Administración de Empresas', '4°', 1, 'DERECHO LABORAL', '• Derecho al trabajo y al empleo
• Ley General del Trabajo
• Responsabilidades y derechos del trabajador y empleador', 3, 8, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Administración de Empresas', '4°', 1, 'SISTEMAS DE GESTIÓN AMBIENTAL ISO 14001', '• Sistemas de gestión ambiental ISO 14001
• Consumo y uso responsable de los recursos naturales
• Manejo eficiente del agua
• Ahorro de energía Manejo de residuos sólidos y líquidos Aplicación de políticas ambientales acústicas, visuales y respiratorias Análisis de la contaminación del medioambiente
• Empresas que cumplen con la ISO 14001 en Bolivia', 4, 8, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Administración de Empresas', '4°', 2, 'NORMAS APA Y VANCOUVER', '• Conceptos básicos
• Detalle de fuentes
• Libro
• Página web
• Revista digital Especialidades Citas', 1, 8, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Administración de Empresas', '4°', 2, 'ESTADÍSTICA', '• Introducción a la estadística
• Recolección de datos
• Manejo de datos cualitativos', 2, 8, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Administración de Empresas', '4°', 3, 'FUNDAMENTOS DE LA ADMINISTRACIÓN I', '• Introducción a la administración
• Surgimiento y evolución de la teoría administrativa
• La empresa como organización
• La cultura organizacional y el ambiente', 1, 8, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Administración de Empresas', '4°', 3, 'CONTABILIDAD GENERAL PARA ADMINISTRADORES', '• I Introducción a la contabilidad de las empresas Constitución de empresas
• Plan de cuentas y ecuación contable
• Balance de apertura
• Registro de las operaciones contables', 2, 8, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Administración de Empresas', '5°', 1, 'FUNDAMENTOS DE LA ADMINISTRACIÓN II', '• Introducción a la administración Concepto de la administración La empresa como organización Proceso administrativo Planeación
• Organización
• Dirección
• Control', 1, 12, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Administración de Empresas', '5°', 1, 'CONTABILIDAD GENERAL PARA ADMINISTRADORES', '• II
• Introducción a la contabilidad
• Registro y operaciones del libro mayor
• Balance de comprobación y hoja de trabajo
• Estados financieros contables
• Ajustes contables
• Asientos de cierre y reapertura de actividades empresariales', 2, 12, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Administración de Empresas', '5°', 1, 'DERECHO LABORAL', '• Principios fundamentales y normativos del derecho laboral Principios procésales, derechos beneficios sociales del trabajador
• Autoridades en materia laboral
• Normas laborales, derechos obligaciones del trabajador y del empleador vigentes en Bolivia
• Relaciones contractuales en la legislación laboral, derechos y obligaciones emergentes de cada modalidad de contrato
• Derechos y beneficios sociales', 3, 12, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Administración de Empresas', '5°', 2, 'DOCUMENTOS MERCANTILES', '• Introducción y definición Importancia de la documentación mercantil El pagaré Cheque Recibo
• Factura
• Vale
• Tarjetas de control físico y valorado
• Póliza de exportación', 1, 12, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Administración de Empresas', '5°', 2, 'TRIBUTARIA', '• Conceptos básicos
• Impuestos vigentes
• Tipos de impuestos
• El código tributario boliviano
• Llenado de formularios 400, 200, 500.', 2, 12, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Administración de Empresas', '5°', 2, 'MATEMÁTICA FINANCIERA I', '• Regla de tres simple y compuesta
• Porcentaje Reparto proporcional Regla de compañía Interés simple', 3, 12, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Administración de Empresas', '5°', 2, 'INGLÉS COMERCIAL', '• People and jobs
• You and your company
• Vocabulary of meetings
• Verbs and collocations
• Marketing vocabulary
• Special vocabulary
• Vocabulary in context', 4, 12, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Administración de Empresas', '5°', 3, 'DERECHO DE COMERCIO', '• Nociones generales del derecho El comerciante, obligaciones y libros contables Los actos de comercio El registro de comercio Auxiliares del comercio y del comerciante', 1, 12, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Administración de Empresas', '5°', 3, 'MICRO Y MACRO ECONOMÍA', '• Introducción
• Demanda y oferta
• Preferencias, utilidad y elección del consumidor
• Demanda del consumidor
• Investigación de los conceptos de elasticidad
• Bajo competencia perfecta
• Los mercados competitivos y el papel del empresa', 2, 12, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Administración de Empresas', '5°', 3, 'CREATIVIDAD, INNOVACIÓN Y EMPRENDEDURISMO', '• Creatividad e innovación
• Emprendimiento
• Cualidades de un emprendedor Estudio de mercado Modelo de negocio Plan de negocio De la idea a la acción', 3, 12, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Administración de Empresas', '5°', 3, 'MODALIDADES DE GRADUACIÓN EN EL BACHILLERATO TÉCNICO HUMANÍSTICO', '• Modalidades de graduación
• Proyecto de Emprendimiento Productivo
• Proyecto de Innovación
• Práctica Laboral Comunitaria
• Perfil de grado', 4, 12, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Administración de Empresas', '6°', 1, 'MATEMÁTICA FINANCIERA II', '• Descuentos comercial y racional
• Interés compuesto
• Anualidades', 1, 12, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Administración de Empresas', '6°', 2, 'APLICACIÓN DEL REGISTRO Y APERTURA DE UNIDADES PRODUCTIVAS', '• Formalización de emprendimientos
• Ciudadanía digital', 1, 12, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Administración de Empresas', '6°', 3, 'MARKETING DIGITAL', '• Marketing
• Herramientas de marketing digital para emprendimientos productivos', 1, 12, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Mercadotecnia', '4°', 1, 'SEGURIDAD Y SALUD OCUPACIONAL', '• Normas de seguridad industrial; ISO 45001 Normas técnicas para ambientes de trabajo Indumentaria e implementos de seguridad y bioseguridad - Equipos de protección personal - Protectores corporales y de extremidades
• Señalización de seguridad industrial
• Código de colores de seguridad industrial', 1, 8, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Mercadotecnia', '4°', 1, 'PRIMEROS AUXILIOS', '• Los primeros auxilios Principios básicos y normas de actuación en primeros auxilios
• Reconocimiento de signos vitales y reanimación
• Material y locales de primeros auxilios
• Tipos de riesgos', 2, 8, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Mercadotecnia', '4°', 1, 'DERECHO LABORAL', '• Derecho al trabajo y al empleo
• Ley General del Trabajo
• Responsabilidades y derechos del trabajador y empleador', 3, 8, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Mercadotecnia', '4°', 1, 'SISTEMAS DE GESTIÓN AMBIENTAL ISO 14001', '• Sistemas de gestión ambiental ISO 14001
• Consumo y uso responsable de los recursos naturales
• Manejo eficiente del agua
• Ahorro de energía
• Manejo de residuos sólidos y líquidos
• Aplicación de políticas ambientales acústicas, visuales y respiratorias
• Análisis de la contaminación del medio ambiente
• Empresas que cumplen con la ISO 14001 en Bolivia', 4, 8, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Mercadotecnia', '4°', 2, 'CONCEPTOS BÁSICOS DE RECURSOS HUMANOS', '• Definición de talento humano
• Visión, misión y filosofía organizacional - Organigrama - Identificación de actores y recursos
• Detección de necesidades, análisis de puestos y perfil de competencias
• Atracción del personal hacia la empresa Reclutamiento', 1, 8, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Mercadotecnia', '4°', 2, 'RETENCIÓN DEL PERSONAL', '• Motivación Capacitación y desarrollo
• Solución de conflictos
• Procesos de negociación
• Equilibrio vida personal y profesional', 2, 8, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Mercadotecnia', '4°', 2, 'INTRODUCCIÓN A LA ADMINISTRACIÓN', '• Definición
• Objeto de estudio', 3, 8, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Mercadotecnia', '4°', 2, 'CONCEPTOS ADMINISTRATIVOS', '• Eficiencia-eficacia
• Habilidades de un administrador
• Teoría general de la administración TGA
• Liderazgo y tipos de liderazgo
• Organización informal y lineal
• Principios básicos de la organización
• Responsabilidad social
• Autoridad
• Centralización y descentralización', 4, 8, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Mercadotecnia', '4°', 2, 'HISTORIA Y ENFOQUES DE LA ADMINISTRACIÓN', '• Antecedentes históricos Enfoque clásico
• Enfoque humanístico
• Enfoque neoclásico
• Enfoque estructuralista
• Enfoque del comportamiento en la administración
• Enfoque sistémico
• Enfoque situacional', 1, 8, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Mercadotecnia', '4°', 3, 'ELABORACIÓN Y GESTIÓN DE PROYECTO. PLANEACIÓN Y ORGANIZACIÓN PLANEACIÓN', '• Árbol de problemas.
• FODA
• Planificación estratégica
• Enfoque marco lógico
• Paquete de trabajo.', 1, 8, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Mercadotecnia', '4°', 3, 'ORGANIZACIÓN', '• Materiales Localización Beneficiarios
• Proceso productivo
• Presupuesto', 2, 8, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Mercadotecnia', '4°', 3, 'DIRECCIÓN Y CONTROL', '• Dirección
• Herramientas de dirección
• Liderazgo
• Diagrama de Gantt
• Diagrama de redes
• Cronograma
• Motivación
• Trabajo en equipo', 3, 8, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Mercadotecnia', '4°', 3, 'CONTROL', '• Evaluación de resultados', 4, 8, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Mercadotecnia', '4°', 3, 'PROYECTO FINAL', '• Parámetros de evaluación
• Resumen ejecutivo Aportes Oportunidades Amenazas', 1, 8, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Mercadotecnia', '5°', 1, 'FUNDAMENTOS DE MERCADOTECNIA', '• La mercadotecnia
• El entorno
• El mercado
• La segmentación de mercados
• La mezcla comercial
• El producto
• El precio
• La distribución
• La comunicación', 1, 12, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Mercadotecnia', '5°', 1, 'COMPORTAMIENTO DEL CONSUMIDOR', '• El estudio del comportamiento del consumidor
• Necesidades y motivación del consumidor
• Percepción
• Experiencia y aprendizaje.
• Actitudes cultura grupos sociales y clases sociales La familia Toma de decisiones del consumidor', 2, 12, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Mercadotecnia', '5°', 1, 'ADMINISTRACIÓN DE LA MERCADOTECNIA', '• Introducción a la administración de la mercadotecnia.
• El proceso administrativo aplicado a la mercadotecnia', 3, 12, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Mercadotecnia', '5°', 2, 'SERVICIO Y ATENCIÓN AL CLIENTE', '• Servicio al cliente
• Atención al cliente
• Etapas de atención al cliente
• Telemarketing
• Diferencias y complementariedad entre el servicio
• Atención al cliente
• La administración de las quejas y la construcción de lealtad de los clientes', 1, 12, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Mercadotecnia', '5°', 2, 'COMUNICACIÓN CORPORATIVA', '• Definición.
• Comunicación en la empresa.
• Identidad e imagen corporativa.
• Definición.
• Características y elementos.', 2, 12, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Mercadotecnia', '5°', 2, 'COMUNICACIÓN INTERNA Y EXTERNA', '• Elementos de la comunicación interna. Instrumentos de comunicación interna.
• Comunicación interna operativa.
• Comunicación interna estratégica.
• Comunicación interna de notoriedad.', 3, 12, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Mercadotecnia', '5°', 2, 'INGLÉS COMERCIAL', '• People and jobs
• You and your company
• Vocabulary of meetings
• Verbs and collocations
• Marketing vocabulary
• Special vocabulary
• Vocabulary in context', 4, 12, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Mercadotecnia', '5°', 3, 'HERRAMIENTAS DE COMUNICACIÓN INTERNA', '• Cartelera
• House organ y newsletter
• Buzón de sugerencias
• Auditoria interna
• Eventos internos
• Inducción
• Señalética', 1, 12, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Mercadotecnia', '5°', 3, 'HERRAMIENTAS DE COMUNICACIÓN EXTERNA', '• Relaciones públicas
• Notas de prensa
• Publicidad
• Web corporativa
• Blog
• Marketing digital', 2, 12, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Mercadotecnia', '5°', 3, 'CREATIVIDAD, INNOVACIÓN Y EMPRENDIMIENTO', '• Creatividad e innovación Emprendimiento Cualidades de un emprendedor
• Estudio de mercado
• Modelo de negocio
• Plan de negocio
• De la idea a la acción', 3, 12, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Mercadotecnia', '5°', 3, 'MODALIDADES DE GRADUACIÓN EN EL BACHILLERATO TÉCNICO HUMANÍSTICO', '• Modalidades de graduación - Proyecto de Emprendimiento Productivo - Proyecto de Innovación - Práctica Laboral Comunitaria
• Perfil de grado', 4, 12, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Mercadotecnia', '6°', 1, 'MERCADOTECNIA PÚBLICA DE SERVICIO SOCIAL', '• Introducción
• El sistema de servicio
• Mercadotecnia social
• Mercadotecnia política y electoral
• Mercadotecnia publica
• Mercadotecnia turística', 1, 12, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Mercadotecnia', '6°', 1, 'PRODUCTO', '• Mercadotecnia de servicios
• Mercadotecnia de productos internacionales
• Estrategia de desarrollo de nuevos productos Estrategias del ciclo de vida del producto Características y beneficios del producto Niveles del producto Clasificación de los productos', 2, 12, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Mercadotecnia', '6°', 1, 'DETERMINACIÓN DE COSTOS Y PRECIOS', '• Elementos básicos del costo
• Costo de la producción
• Costo de la comercialización
• Costo administrativo
• Políticas y determinación de precios', 3, 12, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Mercadotecnia', '6°', 2, 'CANALES DE DISTRIBUCIÓN', '• Importancia de los canales de distribución
• Diseño de canales de distribución
• Administración del canal
• Selección de los miembros del canal
• Motivación
• Evaluación
• Logística de marketing y administración de la cadena de suministro
• Venta al detalle y al mayoreo', 1, 12, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Mercadotecnia', '6°', 2, 'ADMINISTRACIÓN DE VENTAS', '• Las ventas y su importancia Tipos de venta Ventas personales, sus tipos y procesos Gerencia en la administración de ventas - Fuerza y equipo de ventas - Compensación - Auditorias de ventas - Pronóstico de la demanda - Planificación de ventas', 2, 12, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Mercadotecnia', '6°', 2, 'INVESTIGACIÓN DE MERCADOS', '• Segmentación de mercados
• Sistema de información de mercadotecnia (SIM)', 3, 12, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Mercadotecnia', '6°', 3, 'COMUNICACIÓN DE MARKETING INTEGRADA', '• La mezcla de comunicaciones de marketing', 1, 12, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Mercadotecnia', '6°', 3, 'PUBLICIDAD', '• Historia de la publicidad
• El mensaje publicitario
• La publicidad como proceso creativo
• Los medios publicitarios
• La televisión y radio
• Prensa y revista
• Promoción de ventas
• Marketing Digital
• Características Herramientas', 2, 12, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Mercadotecnia', '6°', 3, 'MERCADOTECNIA DIRECTA Y RELACIONES PÚBLICAS', '• La mercadotecnia directa
• Medios de difusión
• Los medios propios de la mercadotecnia directa
• La mercadotecnia de respuesta directa en los medios publicitarios
• Las relaciones públicas aplicadas a la mercadotecnia.', 3, 12, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Mercadotecnia', '6°', 3, 'DEFENSA DE GRADO', '• Ejecución de las modalidades de graduación
• Defensa de grado', 4, 12, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Secretariado Ejecutivo', '4°', 1, 'SEGURIDAD Y SALUD OCUPACIONAL', '• Normas de seguridad industrial; ISO 45001
• Normas técnicas para ambientes de trabajo
• Indumentaria e implementos de seguridad y bioseguridad - Equipos de protección personal - Protectores corporales y de extremidades
• Señalización de seguridad industrial
• Código de colores de seguridad industrial', 1, 8, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Secretariado Ejecutivo', '4°', 1, 'PRIMEROS AUXILIOS', '• Los primeros auxilios
• Principios básicos y normas de actuación en primeros auxilios
• Reconocimiento de signos vitales y reanimación
• Material y locales de primeros auxilios
• Tipos de riesgos', 2, 8, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Secretariado Ejecutivo', '4°', 1, 'DERECHO LABORAL', '• Derecho al trabajo y al empleo Ley General del Trabajo Responsabilidades y derechos del trabajador y empleador', 3, 8, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Secretariado Ejecutivo', '4°', 1, 'SISTEMAS DE GESTIÓN AMBIENTAL ISO 14001', '• Sistemas de gestión ambiental ISO 14001
• Consumo y uso responsable de los recursos naturales
• Manejo eficiente del agua
• Ahorro de energía Manejo de residuos sólidos y líquidos Aplicación de políticas ambientales acústicas, visuales y respiratorias Análisis de la contaminación del medioambiente
• Empresas que cumplen con la ISO 14001 en Bolivia', 4, 8, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Secretariado Ejecutivo', '4°', 2, 'PERFIL SECRETARIAL', '• Secretariado ejecutivo
• Habilidades que precisa la(el) secretaria(o) actual La funcionalidad del espacio laboral Perfil y formación secretarial El vestuario Los modales
• Actitudes
• Posturas', 1, 8, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Secretariado Ejecutivo', '4°', 2, 'FORMACIÓN PROFESIONAL', '• Organización y condiciones funcionales del trabajo dentro y fuera de la oficina
• Servicios de comunicación y atención al cliente
• Relaciones Humanas en el trabajo
• Relaciones Públicas
• Inventario de equipos y documentación
• Decálogo de la atención al cliente (polémico, minucioso, indeciso, impulsivo, desconfiado)', 2, 8, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Secretariado Ejecutivo', '4°', 2, 'CALIGRAFÍA PALMER GENERALIDADES', '• Indicaciones de la postura corporal
• Práctica de la escritura
• Prácticas de exactitud
• Producción de documentos manuscritos
• Escritura precisa y veloz', 3, 8, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Secretariado Ejecutivo', '4°', 2, 'GENERALIDADES', '• Partes principales de la computadora', 4, 8, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Secretariado Ejecutivo', '4°', 2, 'INICIACIONES PRELIMINARES', '• Teclas guías
• Alcance progresivo de las teclas con letras
• Alcance de teclas para mayúsculas
• Alcance de teclas de signos de puntuación
• Alcance de teclas de números', 1, 8, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Secretariado Ejecutivo', '4°', 2, 'DIGITACIÓN Y ESCRITURA', '• Técnicas de digitación
• Ejercicios de exactitud y precisión
• Ejercicios de velocidad
• Producción mecanográfica computarizada
• Transcripción de textos', 2, 8, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Secretariado Ejecutivo', '4°', 3, 'OFIMÁTICA I MICROSOFT WORD BÁSICO', '• Generalidades Operaciones básicas para el manejo de Word (abrir, guardar, copiar, pegar, cortar, reemplazar, eliminar) Descripción de la pantalla de Word Conocimiento y aplicación de la barra de herramientas y cinta informática
• Barra de herramientas de accesos rápidos
• Crear cartas y correspondencia
• Seleccionar el tipo de documento a que se va a generar
• Crear documento base
• Crear la carta modelo
• Insertar los campos en el documento
• Combinar cartas y etiquetas con otros orígenes de datos
• Editar listas de destinatarios
• Aplicación práctica para la elaboración de documentos mercantiles y producción de textos', 1, 8, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Secretariado Ejecutivo', '4°', 3, 'REDACCIÓN Y CORRESPONDENCIA DIGITAL', '• Redacción administrativa
• Redacción de solicitudes
• Redacción de informes
• Redacción de cartas
• Redacción de notas', 2, 8, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Secretariado Ejecutivo', '4°', 3, 'EL MENSAJE COMERCIAL', '• Creación progresiva del mensaje Técnica de 1-2-3
• Comunicaciones breves
• Avisos
• Comunicados
• Tarjetas
• Generalidades de la contabilidad
• Tarjeta familiar, social y comercial', 3, 8, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Secretariado Ejecutivo', '4°', 3, 'EL SOBRE', '• Doblado e inserción de la carta en el sobre
• Clases de sobres
• Sobres oficio, carta, americano, con ventana, esquela y manila
• Rotulado del sobre', 4, 8, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Secretariado Ejecutivo', '5°', 1, 'DERECHO LABORAL', '• Derecho al trabajo y al empleo Ley General del Trabajo Responsabilidades y derechos del trabajador y empleador', 1, 12, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Secretariado Ejecutivo', '5°', 1, 'SISTEMAS DE GESTIÓN AMBIENTAL ISO 14001', '• Sistemas de gestión ambiental ISO 14001
• Consumo y uso responsable de los recursos naturales
• Manejo eficiente del agua
• Ahorro de energía Manejo de residuos sólidos y líquidos Aplicación de políticas ambientales acústicas, visuales y respiratorias Análisis de la contaminación del medioambiente
• Empresas que cumplen con la ISO 14001 en Bolivia', 2, 12, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Secretariado Ejecutivo', '5°', 1, 'INTRODUCTIONS AND GREETINGS', '• Jobs and professions Requests
• The secretary
• Companies
• Office rules
• Work routines
• Reading skills
• Talking about social, economic events', 3, 12, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Secretariado Ejecutivo', '5°', 1, 'DOCUMENTOS MERCANTILES', '• Nociones generales
• Requisitos legales
• Aspectos formales
• Cheques
• Documentos de crédito
• Documentos de tributación
• Facturas y recibos Pólizas Giros bancarios', 4, 12, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Secretariado Ejecutivo', '5°', 1, 'LENGUA ORIGINARIA DE LA REGIÓN', '• Las vocales y las consonantes
• Fonética del idioma originario
• Formación de palabras
• Verbos más comunes', 1, 12, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Secretariado Ejecutivo', '5°', 1, 'SALUDOS EN LENGUA ORIGINARIA', '• Expresiones de saludos
• Expresiones de despedidas', 2, 12, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Secretariado Ejecutivo', '5°', 1, 'APRENDIENDO A RELACIONARSE CON LAS PERSONAS EN LENGUA ORIGINARIA', '• Lo números
• El entorno social
• El tiempo', 3, 12, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Secretariado Ejecutivo', '5°', 1, 'DIÁLOGOS EN LENGUA ORIGINARIA', '• En la casa
• En el mercado
• En la oficina', 4, 12, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Secretariado Ejecutivo', '5°', 2, 'CALIGRAFÍA PALMER GENERALIDADES', '• Indicaciones de la postura corporal
• Práctica de la escritura
• Prácticas de exactitud
• Producción de documentos manuscritos
• Escritura precisa y veloz', 1, 12, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Secretariado Ejecutivo', '5°', 2, 'GENERALIDADES', '• Partes principales de la computadora', 2, 12, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Secretariado Ejecutivo', '5°', 2, 'INICIACIONES PRELIMINARES', '• Teclas guías
• Alcance progresivo de las teclas con letras
• Alcance de teclas para mayúsculas
• Alcance de teclas de signos de puntuación
• Alcance de teclas de números', 3, 12, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Secretariado Ejecutivo', '5°', 2, 'DIGITACIÓN Y ESCRITURA', '• Técnicas de digitación
• Ejercicios de exactitud y precisión
• Ejercicios de velocidad
• Producción mecanográfica computarizada
• Transcripción de textos y extranjera para relacionarse interpersonales y de atención de la ciudadanía y del contexto. de diversos documentos, tomando en cuenta de documentos mercantiles y rendiciones de cuentas,', 4, 12, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Secretariado Ejecutivo', '5°', 2, 'CONTABILIDAD', '• Ciclo contable Balance de comprobación
• Ajuste y regularización de cuentas
• Papeles de trabajo', 1, 12, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Secretariado Ejecutivo', '5°', 2, 'REDACCIÓN Y CORRESPONDENCIA II REDACCIÓN DE COMUNICACIONES INTERNAS', '• La carta comercial
• Redacción de cartas comerciales
• Redacción de cartas de crédito
• Redacción de cartas de cobranza
• Respuesta a pedidos (envíos)
• Reclamos
• Respuesta a reclamos
• Remesa', 2, 12, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Secretariado Ejecutivo', '5°', 2, 'OFIMÁTICA II WORD AVANZADO', '• Generalidades Aplicación de herramientas para el uso de Word avanzado
• Convertir texto a tabla y tabla a texto
• Autoformatos
• Navegación (búsqueda avanzada, descarga de archivos, guardado de páginas)
• Desproteger parte del documento
• Creación de plantillas (macros)
• Aplicación práctica
• Sistema de protección
• Protección del archivo
• Ordenar contenido de la tabla
• Dividir una tabla y una celda
• Insertar fórmulas a una tabla y de una tabla
• Encabezados de la tabla', 3, 12, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Secretariado Ejecutivo', '5°', 3, 'REDACCIÓN Y CORRESPONDENCIA DIGITAL', '• Redacción administrativa
• Redacción de solicitudes
• Redacción de informes
• Redacción de cartas
• Redacción de notas', 1, 12, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Secretariado Ejecutivo', '5°', 3, 'EL MENSAJE COMERCIAL', '• Creación progresiva del mensaje Técnica de 1-2-3
• Comunicaciones breves
• Avisos
• Comunicados
• Tarjetas
• Generalidades de la contabilidad
• Tarjeta familiar, social y comercial', 2, 12, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Secretariado Ejecutivo', '5°', 3, 'EL SOBRE', '• Doblado e inserción de la carta en el sobre
• Clases de sobres
• Sobres oficio, carta, americano, con ventana, esquela y manila
• Rotulado del sobre al público, a través de un diálogo respetuoso y la intencionalidad y particularidades de la actividad en el marco de las reglamentaciones establecidas y', 3, 12, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Secretariado Ejecutivo', '5°', 3, 'NOCIONES GENERALES DE GRAMÁTICA', '• Lenguaje y comunicación
• Composición y redacción
• El párrafo
• Clasificación de las palabras por su semejanza
• Proceso de formación de palabras
• Prácticas de recuperación ortográficas
• Vicios de lenguaje
• Palabras que se escriben unidas o separadas según su significado', 4, 12, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Secretariado Ejecutivo', '5°', 3, 'CREATIVIDAD, INNOVACIÓN Y EMPRENDIMIENTO', '• Creatividad e innovación
• Emprendimiento
• Cualidades de un emprendedor
• Estudio de mercado
• Modelo de negocio Plan de negocio De la idea a la acción', 1, 12, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Secretariado Ejecutivo', '5°', 3, 'MODALIDADES DE GRADUACIÓN EN EL BACHILLERATO TÉCNICO HUMANÍSTICO', '• Modalidades de graduación - Proyecto de Emprendimiento Productivo - Proyecto de Innovación - Práctica Laboral Comunitaria
• Perfil de grado', 2, 12, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Secretariado Ejecutivo', '6°', 1, 'OFIMÁTICA APLICADA', '• Procesadores de texto Hojas de cálculo Presentaciones multimedia
• Aplicaciones de la ofimática aplicada', 1, 12, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Secretariado Ejecutivo', '6°', 1, 'INTERNET', '• Navegación (búsqueda avanzada, descarga de archivos, guardado de páginas)
• Manejo de servidores de correos electrónicos gratuitos e institucionales. (Hotmail, Gmail, otros)', 2, 12, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Secretariado Ejecutivo', '6°', 1, 'RELACIONES HUMANAS INTRODUCCIÓN A LAS RELACIONES PÚBLICAS', '• El público
• Las relaciones públicas en el espacio laboral
• Recursos comunicacionales en relaciones Públicas
• Estrategias de las relaciones públicas', 3, 12, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Secretariado Ejecutivo', '6°', 2, 'CORRESPONDENCIA COMERCIAL PERSONAL', '• El certificado El informe El acta
• La carta', 1, 12, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Secretariado Ejecutivo', '6°', 2, 'CORRESPONDENCIA OFICIAL', '• Correspondencia diplomática
• Transcripción de documentos
• Cobranza simple
• Cobranza en serie
• Transcripción de documentos', 2, 12, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Secretariado Ejecutivo', '6°', 2, 'TRANSCRIPCIÓN DE DOCUMENTOS', '• Aplicación de la estructura de la carta
• Aplicación de estilos y puntuaciones
• Comunicaciones Internas
• Cartas comerciales y financieras
• Correspondencia personal Certificados Correspondencia oficial', 3, 12, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Secretariado Ejecutivo', '6°', 3, 'ARCHIVOS DE DOCUMENTOS FÍSICO Y DIGITAL', '• El Archivo Concepto y generalidades Objetivos e importancia
• Terminología básica', 1, 12, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Secretariado Ejecutivo', '6°', 3, 'TEORÍA DEL ARCHIVO DE DATOS', '• El origen del archivo
• Etapas del archivo
• Teoría del valor documental
• Ciclo vital de los documentos', 2, 12, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Secretariado Ejecutivo', '6°', 3, 'REGLAS Y ORDEN PARA ARCHIVAR', '• Sistemas de archivo
• Gestión documental
• Archivo digital', 3, 12, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Secretariado Ejecutivo', '6°', 3, 'DEFENSA DE GRADO', '• Ejecución de las modalidades de graduación Defensa de grado', 4, 12, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Diseño Gráfico', '4°', 1, 'SEGURIDAD Y SALUD OCUPACIONAL', '• Normas de seguridad industrial; ISO 45001
• Normas técnicas para ambientes de trabajo
• Indumentaria e implementos de seguridad y bioseguridad - Equipos de protección personal - Protectores corporales y extremidades
• Normas y cuidados específicos
• Señalización de seguridad
• Colores de seguridad
• Tipos de señales
• Prevención de incendios', 1, 8, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Diseño Gráfico', '4°', 1, 'PRIMEROS AUXILIOS', '• Los primeros auxilios
• Principios básicos y normas de actuación en primeros auxilios
• Reconocimiento de signos vitales y reanimación
• Material y locales de primeros auxilios
• Tipos de riesgos', 2, 8, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Diseño Gráfico', '4°', 1, 'DERECHO LABORAL', '• Derecho al trabajo y al empleo
• Ley General del Trabajo
• Responsabilidades y derechos del trabajador empleador', 3, 8, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Diseño Gráfico', '4°', 1, 'SISTEMAS DE GESTIÓN AMBIENTAL ISO 14001', '• Consumo y uso responsable de los recursos naturales Manejo eficiente del agua
• Ahorro de energía
• Manejo de residuos sólidos y líquidos
• Aplicación de políticas ambientales acústicas, visuales y respiratorias
• Análisis de la contaminación del medioambiente
• Empresas que cumplen con la ISO 14001 en Bolivia', 4, 8, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Diseño Gráfico', '4°', 2, 'INTRODUCCIÓN AL DISEÑO GRÁFICO', '• Historia
• Fundamentos
• Ramas', 1, 8, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Diseño Gráfico', '4°', 2, 'ADOBE PHOTOSHOP', '• Funciones del programa
• Compatibilidad del procesador y tarjeta de video
• Instalación
• Herramientas básicas
• Espacio de trabajo personalizado
• Manejo de capas
• Muestras de color
• Atajos de teclado', 2, 8, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Diseño Gráfico', '4°', 2, 'EDICIÓN FOTOGRÁFICA', '• Importación de imágenes
• Tipos de resolución
• Ajustes de imagen
• Efectos de imagen
• Exportación (JPG, PNG, PSD, etc.) y PRINCIPIOS BÁSICOS DEL COLOR
• Colores primarios
• Secundarios Terciarios Complementarios', 3, 8, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Diseño Gráfico', '4°', 2, 'COMBINACIONES CROMÁTICAS EN DISEÑO', '• Círculo cromático
• Análogos
• Complementarios', 4, 8, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Diseño Gráfico', '4°', 2, 'PSICOLOGÍA DEL COLOR', '• Percepción del color depende de la experiencia individual
• Significado de los colores', 1, 8, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Diseño Gráfico', '4°', 2, 'COLOR PARA EL MEDIO IMPRESO', '• Síntesis sustractiva: el modelo CMYK
• Síntesis aditiva: el modelo RGB', 2, 8, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Diseño Gráfico', '4°', 3, 'CLASIFICACIÓN TIPOGRÁFICA', '• Fuentes de letras
• Trabajo con textos
• Texto en un trazado', 1, 8, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Diseño Gráfico', '4°', 3, 'ELEMENTOS TIPOGRÁFICOS', '• Anatomía de la letra
• Ancho o grueso
• Espaciado tracking', 2, 8, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Diseño Gráfico', '4°', 3, 'TIPOGRAFÍA DIGITAL', '• Tipografía para web
• Tipos de letra informáticos', 3, 8, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Diseño Gráfico', '4°', 3, 'PSICOLOGÍA DE LA TIPOGRAFÍA', '• Colores Emociones a los distintos tipos de letra y fuente', 4, 8, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Diseño Gráfico', '4°', 3, 'DISEÑO DE LOGOTIPOS', '• Análisis de logotipos
• Creación de logotipos
• Banner publicitario', 1, 8, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Diseño Gráfico', '4°', 3, 'APLICACIONES GRÁFICAS E IDENTIDAD CORPORATIVA', '• Identidad corporativa
• Diseño corporativo
• Diseño de banners institucionales', 2, 8, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Diseño Gráfico', '5°', 1, 'ADOBE ILUSTRATOR', '• Funciones del programa Compatibilidad del procesador y tarjeta de video
• Instalación
• Herramientas básicas
• Espacio de trabajo personalizado
• Formatos y plantillas
• Organización de mesas de trabajo
• Manejo de Capas
• Panel de color
• Atajos de teclado', 1, 12, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Diseño Gráfico', '5°', 1, 'EDICIÓN DE GRÁFICOS', '• Importar y exportar imágenes Vectorización de imágenes Nodos Malla
• Color
• Ilustración vectorial a partir de una imagen
• Ilustración creativa', 2, 12, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Diseño Gráfico', '5°', 1, 'DISEÑO CREATIVO', '• Diseño de logotipos
• Diseño de tarjetas de presentación u otros
• Diseño de banners', 3, 12, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Diseño Gráfico', '5°', 1, 'INGLÉS TÉCNICO', '• Personal information and occupations Measurement units
• At work (simple present)
• Industrial security
• During the work (present progresive) Materials
• Machines and equipments', 4, 12, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Diseño Gráfico', '5°', 2, 'ADOBE INDESIGN', '• Funciones del programa Compatibilidad del procesador y tarjeta de video
• Instalación
• Herramientas básicas
• Espacio de trabajo personalizado
• Formatos y plantillas
• Organización de mesas de trabajo
• Manejo de capas
• Panel de color
• Atajos de teclado', 1, 12, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Diseño Gráfico', '5°', 2, 'PROCESO Y PRODUCCIÓN DE TEXTOS', '• Documento de trabajo Imágenes CMYK Herramienta BOOK Uso de Guías
• Incrustar vectores complejos en InDesign
• Incrustación imágenes
• Resolución de las imágenes
• Configuración de idioma del texto
• Tabla de contenidos
• Sangrado para imágenes
• Configuración de Párrafos
• Numeración, viñetas, multinivel
• Índices automáticos
• Columnas periodísticas
• Edición de documentos
• Diagramación y maquetación
• Empaquetado', 2, 12, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Diseño Gráfico', '5°', 2, 'SISTEMAS OPERATIVOS', '• Organizar el escritorio Explorador de Windows Carpetas y archivos', 3, 12, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Diseño Gráfico', '5°', 2, 'HOJA DE CÁLCULO Y PRESENTACIONES', '• Tipos de datos en Excel
• Formulas básicas en Excel
• Graficas a partir de datos específicos
• Diseño de página en la hoja de cálculo', 4, 12, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Diseño Gráfico', '5°', 3, 'SOFTWARE LIBRE Y MERCADEO INTERFAZ GRAFICA DRAMWEAVER, HTML', '• Html5
• Formato
• Etiquetas
• Editores', 1, 12, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Diseño Gráfico', '5°', 3, 'ENTORNO DE DREAMWEAVER', '• Pantalla inicial
• Barra de herramientas
• Inspector de propiedades
• Panel de objetos', 2, 12, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Diseño Gráfico', '5°', 3, 'DESARROLLO DE SITIOS WEB', '• Diseño web Desarrollo web Internet
• Intranet', 3, 12, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Diseño Gráfico', '5°', 3, 'CREATIVIDAD, INNOVACIÓN Y EMPRENDIMIENTO', '• Creatividad e innovación
• Emprendimiento
• Cualidades de un emprendedor
• Estudio de mercado
• Modelo de negocio
• Plan de negocio
• De la idea a la acción', 4, 12, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Diseño Gráfico', '5°', 3, 'MODALIDADES DE GRADUACIÓN EN EL BACHILLERATO TÉCNICO HUMANÍSTICO', '• Modalidades de graduación - Proyecto de Emprendimiento Productivo - Proyecto de Innovación - Práctica Laboral Comunitaria Perfil de grado', 1, 12, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Diseño Gráfico', '6°', 1, 'DISEÑO AUDIOVISUAL ADOBE PREMIERE, FILMORA 9, CAMSTASIA STUDIO', '• 9
• Funciones del programa
• Compatibilidad del procesador y tarjeta de video
• Instalación
• Herramientas
• Recursos', 1, 12, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Diseño Gráfico', '6°', 1, 'EDICIÓN DE VIDEOS', '• Importar multimedia
• Edición de imagen y sonido Rasterizado Efectos Animación Imágenes interactivas Resoluciones de Pantalla (celular, pc, Tablet)
• Exportación de video en diferentes formatos: AVI, WMV, MPEG, MP4, etc.', 2, 12, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Diseño Gráfico', '6°', 2, 'VIDEOS PUBLICITARIOS', '• Diseño de spot publicitario
• Diseño de video sobre desarrollo productivo local, temas sociales, etc.
• Coyuntura', 1, 12, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Diseño Gráfico', '6°', 2, 'EL USO RESPONSABLE DE REDES SOCIALES', '• Creación de blog
• Creación de páginas web
• Creación de cuentas y registro en programas on line
• Publicación de material audiovisual en redes sociales Lineamientos de la comunidad de YouTube, Facebook y Twitter. Marketing digital Ventajas y desventajas de las redes sociales Ciberseguridad
• Ciudadanía digital
• Delitos cibernéticos', 2, 12, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Diseño Gráfico', '6°', 3, 'MANTENIMIENTO PREVENTIVO Y CORRECTIVO', '• Configuración sistema operativos
• Virus informático', 1, 12, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Diseño Gráfico', '6°', 3, 'ADOBE CHARÁCTER ANIMATOR (ANIMACIÓN INTERACTIVA INTERFAZ)', '• Introducción
• Herramientas de trabajo', 2, 12, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Diseño Gráfico', '6°', 3, 'ANIMACIÓN', '• Imagen
• Personajes', 3, 12, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Diseño Gráfico', '6°', 3, 'APLICACIÓN EN CAMPAÑAS PUBLICITARIAS', '• Páginas web Videos Puestos de información', 4, 12, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Diseño Gráfico', '6°', 3, 'DEFENSA DE GRADO', '• Ejecución del perfil
• Defensa de grado', 1, 12, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Comunicación', '4°', 1, 'SEGURIDAD Y SALUD OCUPACIONAL', '• Normas de seguridad industrial; ISO 45001
• Normas técnicas para ambientes de trabajo
• Indumentaria e implementos de seguridad y bioseguridad - Equipos de protección personal - Protectores corporales y de extremidades
• Señalización de seguridad industrial
• Código de colores de seguridad industrial', 1, 8, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Comunicación', '4°', 1, 'PRIMEROS AUXILIOS', '• Los primeros auxilios
• Principios básicos y normas de actuación en primeros auxilios
• Reconocimiento de signos vitales y reanimación
• Material y locales de primeros auxilios
• Tipos de riesgos', 2, 8, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Comunicación', '4°', 1, 'DERECHO LABORAL', '• Derecho al trabajo y al empleo
• Ley General del Trabajo
• Responsabilidades y derechos del trabajador y empleador', 3, 8, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Comunicación', '4°', 1, 'SISTEMAS DE GESTIÓN AMBIENTAL ISO 14001', '• Sistemas de gestión ambiental ISO 14001
• Consumo y uso responsable de los recursos naturales
• Manejo eficiente del agua
• Ahorro de energía
• Manejo de residuos sólidos y líquidos
• Aplicación de políticas ambientales acústicas, visuales y respiratorias
• Análisis de la contaminación del medioambiente
• Empresas que cumplen con la ISO 14001 en Bolivia', 4, 8, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Comunicación', '4°', 2, 'INTRODUCCIÓN A LA COMPUTACIÓN GRÁFICA', '• Manejo de procesador de texto (Word)
• Software de edición de sonido
• Software de edición de imagen
• Software de edición de video', 1, 8, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Comunicación', '4°', 2, 'ESCENOGRAFÍA CÁMARA E ILUMINACIÓN', '• General Puntual (o focal) Ambiente Decorativa', 2, 8, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Comunicación', '4°', 2, 'TEORÍAS DE LA COMUNICACIÓN I', '• Teoría norteamericana
• Teoría europea
• Teoría Latinoamérica', 3, 8, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Comunicación', '4°', 2, 'PROCESOS DE LA COMUNICACIÓN EN BOLIVIA.', '• Comunicación pre republicana
• Comunicación en la república
• Comunicación contemporánea y actual', 4, 8, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Comunicación', '4°', 2, 'TEORÍA DE LA COMUNICACIÓN II', '• La radio
• La televisión
• La prensa
• El cine
• Lo social media
• Redes sociales
• Blog Foros Social Networks Redes sociales', 1, 8, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Comunicación', '4°', 2, 'SEMIÓTICA DE LA IMAGEN', '• Sistemas de signos', 2, 8, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Comunicación', '4°', 3, 'TALLER DE EXPRESIÓN Y COMUNICACIÓN', '• La imagen y la palabra como dimensiones expresivas', 1, 8, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Comunicación', '4°', 3, 'LENGUAJE DE LA IMAGEN', '• Comunicación visual Percepción visual Retórica de la imagen Composición visual', 2, 8, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Comunicación', '4°', 3, 'TALLER DE RADIO I', '• Géneros radiofónicos
• Formatos radiofónicos', 3, 8, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Comunicación', '4°', 3, 'FOTOGRAFÍA I', '• Retrato
• Deporte
• Producto
• Paisaje', 4, 8, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Comunicación', '4°', 3, 'TALLER DE ESCRITURA CREATIVA', '• El taller de periodismo
• El periodismo
• Estructura de la noticia', 1, 8, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Comunicación', '4°', 3, 'TALLER DE SONIDO', '• Edición de audio
• Sound forge
• Adobe audition', 2, 8, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Comunicación', '4°', 3, 'MULTIMEDIA Y REDACCIÓN', '• La noticia La columna El editorial', 3, 8, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Comunicación', '4°', 3, 'DISEÑO Y DIAGRAMACIÓN I', '• Maquetación y diagramación
• Las claves de la diagramación
• Elementos de la diagramación
• Colores y tipografías', 4, 8, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Comunicación', '5°', 1, 'COMUNICACIÓN PARA EL DESARROLLO', '• Inicios y características de la educación para el desarrollo
• Objetivos de desarrollo ODS', 1, 12, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Comunicación', '5°', 1, 'TALLER DE RADIO II', '• El guion y libreto Locución radiofónica', 2, 12, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Comunicación', '5°', 1, 'TALLER DE PERIODISMO', '• La crónica
• El documental
• Taller de video
• Edición de video
• Camtasia
• DaVinci Resolve', 3, 12, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Comunicación', '5°', 1, 'PSICOLOGÍA DE LA COMUNICACIÓN', '• Percepción Aprendizaje Memoria Persuasión Influencia', 4, 12, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Comunicación', '5°', 1, 'DISEÑO Y DIAGRAMACIÓN II', '• Percepción del color
• Especificaciones del color
• Tipografía
• Familias tipográficas
• Legibilidad
• Calidad de materiales', 1, 12, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Comunicación', '5°', 1, 'CREATIVIDAD MULTIMEDIA', '• Diseño multimedia
• innovación audiovisual para el mundo digital', 2, 12, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Comunicación', '5°', 2, 'TALLER DE PRODUCCIÓN AUDIOVISUAL', '• La idea
• Sinopsis
• Guion literario
• Guion técnico y story board
• Plan de rodaje', 1, 12, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Comunicación', '5°', 2, 'REALIDAD NACIONAL', '• La educación, un compromiso de todos
• La cultura como base del desarrollo en Bolivia', 2, 12, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Comunicación', '5°', 2, 'PERIODISMO RADIOFÓNICO', '• La noticia
• El reportaje
• El noticiero', 3, 12, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Comunicación', '5°', 2, 'PERIODISMO TELEVISIVO', '• La noticia El reportaje El noticiero', 4, 12, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Comunicación', '5°', 2, 'INGLÉS COMERCIAL', '• People and jobs
• You and your company
• Vocabulary of meetings
• Verbs and collocations
• Marketing vocabulary
• Special vocabulary
• Vocabulary in context', 1, 12, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Comunicación', '5°', 2, 'OFIMÁTICA APLICADA', '• Procesadores de texto
• Hojas de cálculo
• Presentaciones multimedia
• Aplicaciones de la ofimática aplicada', 2, 12, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Comunicación', '5°', 3, 'PERIODISMO Y ESCRITURA DIGITAL', '• Escritura para social media
• La noticia en redes sociales', 1, 12, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Comunicación', '5°', 3, 'ESTUDIOS DE AUDIENCIA Y POLÍTICAS PÚBLICAS DE COMUNICACIÓN', '• Constitución Política del Estado Ley de imprenta
• Ley de telecomunicaciones', 2, 12, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Comunicación', '5°', 3, 'SOCIAL MEDIA Y SOCIAL NETWORKS', '• Redes sociales
• Blog
• Páginas web', 3, 12, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Comunicación', '5°', 3, 'CREATIVIDAD, INNOVACIÓN Y EMPRENDIMIENTO', '• Creatividad e innovación
• Emprendimiento Cualidades de un emprendedor Estudio de mercado Modelo de negocio Plan de negocio
• De la idea a la acción', 4, 12, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Comunicación', '5°', 3, 'MODALIDADES DE GRADUACIÓN EN EL BACHILLERATO TÉCNICO HUMANÍSTICO', '• Modalidades de graduación - Proyecto de Emprendimiento Productivo - Proyecto de Innovación - Práctica Laboral Comunitaria
• Perfil de grado', 1, 12, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Comunicación', '6°', 1, 'TALLER DE PERIODISMO', '• La crónica
• El documental
• Taller de video
• Edición de video
• Camtasia
• DaVinci Resolve', 1, 12, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Comunicación', '6°', 1, 'PSICOLOGÍA DE LA COMUNICACIÓN', '• Percepción Aprendizaje Memoria Persuasión Influencia', 2, 12, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Comunicación', '6°', 1, 'DISEÑO Y DIAGRAMACIÓN II', '• Percepción del color
• Especificaciones del color
• Tipografía
• Familias tipográficas
• Legibilidad
• Calidad de materiales', 3, 12, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Comunicación', '6°', 1, 'CREATIVIDAD MULTIMEDIA', '• Diseño multimedia
• innovación audiovisual para el mundo digital', 4, 12, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Comunicación', '6°', 1, 'FOTOGRAFÍA II', '• Paisaje viajes', 1, 12, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Comunicación', '6°', 1, 'PLANIFICACIÓN Y GESTIÓN EN LA COMUNICACIÓN', '• El Proceso de planificar las comunicaciones
• Contenido del plan de gestión de las Comunicaciones
• Conceptos clave en las comunicaciones', 2, 12, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Comunicación', '6°', 1, 'COMUNICACIÓN Y EDUCACIÓN', '• La “era de la información” confronta educación y comunicación', 3, 12, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Comunicación', '6°', 1, 'MERCADOTECNIA', '• Introducción a la mercadotecnia
• El mercado
• Investigación de mercados Mezcla de mercadotecnia Ventas', 4, 12, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Comunicación', '6°', 1, 'TECNOLOGÍAS DE LA INFORMACIÓN Y COMUNICACIÓN', '• Las TIC en la sociedad
• La tecnología digital', 1, 12, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Comunicación', '6°', 2, 'REALIDAD NACIONAL', '• La educación, un compromiso de todos
• La cultura como base del desarrollo en Bolivia', 1, 12, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Comunicación', '6°', 2, 'PERIODISMO RADIOFÓNICO', '• La noticia
• El reportaje
• El noticiero', 2, 12, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Comunicación', '6°', 2, 'PERIODISMO TELEVISIVO', '• La noticia El reportaje El noticiero', 3, 12, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Comunicación', '6°', 2, 'INGLÉS COMERCIAL', '• People and jobs
• You and your company
• Vocabulary of meetings
• Verbs and collocations
• Marketing vocabulary
• Special vocabulary
• Vocabulary in context', 4, 12, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Comunicación', '6°', 2, 'OFIMÁTICA APLICADA', '• Procesadores de texto
• Hojas de cálculo
• Presentaciones multimedia
• Aplicaciones de la ofimática aplicada moderna, tomando en cuenta sus características y publicidad, diseño de campañas comunicacionales, social desde la comunicación. y siguiendo el protocolo establecido para el mismo,', 1, 12, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Comunicación', '6°', 2, 'INTRODUCCIÓN A LA IMAGEN CORPORATIVA', '• Imagen corporativa La cultura corporativa', 2, 12, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Comunicación', '6°', 2, 'MARKETING Y PUBLICIDAD', '• Medios y soportes de comunicación
• Atención al cliente, consumidor y usuario
• Marketing digital
• Diseño y elaboración de material de comunicación
• Relaciones públicas y organización de eventos de marketing', 3, 12, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Comunicación', '6°', 2, 'DISEÑO DE CAMPAÑAS COMUNICACIONALES', '• Estrategia de comunicación
• Objetivo de campaña
• Definir el target
• Elección de medios de comunicación', 4, 12, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Comunicación', '6°', 2, 'LENGUA ORIGINARIA DE LA REGIÓN', '• Fonética del idioma originario
• Formación de palabras
• Verbos más comunes Saludos en lengua originaria
• Lo números
• Diálogos en lengua originaria', 1, 12, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Comunicación', '6°', 3, 'SOCIAL MEDIA Y SOCIAL NETWORKS', '• Redes sociales
• Blog
• Páginas web', 1, 12, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Comunicación', '6°', 3, 'CREATIVIDAD, INNOVACIÓN Y EMPRENDIMIENTO', '• Creatividad e innovación
• Emprendimiento Cualidades de un emprendedor Estudio de mercado Modelo de negocio Plan de negocio
• De la idea a la acción', 2, 12, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Comunicación', '6°', 3, 'MODALIDADES DE GRADUACIÓN EN EL BACHILLERATO TÉCNICO HUMANÍSTICO', '• Modalidades de graduación - Proyecto de Emprendimiento Productivo - Proyecto de Innovación - Práctica Laboral Comunitaria
• Perfil de grado técnicas y propósitos de utilización. proyectos en radio y televisión, y otros con contenido según el tipo y necesidades de la información que se', 3, 12, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Comunicación', '6°', 3, 'PROYECTOS EDUCATIVOS EN RADIO Y TELEVISIÓN', '• Planificación del proyecto Finalidad y beneficios educativos
• Contenidos
• Objetivos
• Áreas involucradas
• Temporalización
• Participantes en el proyecto: niveles involucrados
• Evaluación
• Actividades
• Materiales y recursos necesarios', 4, 12, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Comunicación', '6°', 3, 'ÉTICA Y RESPONSABILIDAD SOCIAL DESDE LA COMUNICACIÓN', '• Teorías clásicas y contemporáneas de la ética
• Estándares éticos para los sectores económicos
• La ética en los negocios y emprendimientos Responsabilidad social empresarial y certificaciones éticas', 1, 12, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Comunicación', '6°', 3, 'DEFENSA DE GRADO', '• Ejecución de las modalidades de graduación
• Defensa de grado', 2, 12, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Belleza Integral', '4°', 1, 'SEGURIDAD Y SALUD OCUPACIONAL', '• Normas de seguridad industrial; ISO 45001
• Normas técnicas para ambientes de trabajo
• Indumentaria e implementos de seguridad y bioseguridad - Equipos de protección personal - Protectores corporales y de extremidades Señalización de seguridad industrial Código de colores de seguridad industrial', 1, 8, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Belleza Integral', '4°', 1, 'PRIMEROS AUXILIOS', '• Los primeros auxilios
• Principios básicos y normas de actuación en primeros auxilios
• Reconocimiento de signos vitales y reanimación
• Material y locales de primeros auxilios
• Tipos de riesgos', 2, 8, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Belleza Integral', '4°', 1, 'DERECHO LABORAL', '• Derecho al trabajo y al empleo
• Ley General del Trabajo
• Responsabilidades y derechos del trabajador y empleador', 3, 8, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Belleza Integral', '4°', 1, 'SISTEMAS DE GESTIÓN AMBIENTAL ISO 14001', '• Sistemas de gestión ambiental ISO 14001
• Consumo y uso responsable de los recursos naturales
• Manejo eficiente del agua
• Ahorro de energía Manejo de residuos sólidos y líquidos Aplicación de políticas ambientales acústicas, visuales y respiratorias Análisis de la contaminación del medioambiente
• Empresas que cumplen con la ISO 14001 en Bolivia', 4, 8, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Belleza Integral', '4°', 2, 'INTRODUCCIÓN A LA BELLEZA INTEGRAL', '• Fundamentos de la Belleza', 1, 8, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Belleza Integral', '4°', 2, 'PELUQUERÍA', '• Anatomía del cabello y cuero cabelludo Estructura forma y características del cuero cabelludo Patologías del cabello y cuero cabelludo', 2, 8, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Belleza Integral', '4°', 2, 'CUIDADO CAPILAR', '• Sistema técnico del lavado del cabello
• Sistema técnico de la nutrición capilar o masajes capilares', 3, 8, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Belleza Integral', '4°', 3, 'COSMETOLOGÍA I', '• Fundamentos de la cosmetología
• Estructura de la piel
• Reconocimiento de cosmético para la piel
• Enfermedades de la piel Higiene de la piel Elaboración de productos naturales para tratamientos faciales Tratamientos faciales con productos naturales', 1, 8, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Belleza Integral', '4°', 3, 'PEINADOS BÁSICOS', '• Equipo, herramientas y materiales de trabajo
• Trenzas y sus transformaciones
• Armados y embobinados con ruleros', 2, 8, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Belleza Integral', '5°', 1, 'PEINADOS DE SALÓN', '• Visagismo e imagen personal
• Técnicas para la configuración del peinado
• Uso y manejo adecuado de equipos de herramientas para la elaboración del peinado (trencillas, planchas, secadora)
• Elaboración de peinados', 1, 12, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Belleza Integral', '5°', 1, 'CORTES DE CABELLO', '• Equipo, materiales y herramientas del trabajo para corte de cabello Métodos, técnicas y ángulos en los cortes Cortes femeninos
• Cortes masculinos', 2, 12, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Belleza Integral', '5°', 1, 'COSMETOLOGÍA II', '• Depilación
• Técnicas de depilación tradicional
• Materiales y herramientas de trabajo
• Asepsia y antisepsia', 3, 12, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Belleza Integral', '5°', 2, 'INTRODUCCIÓN A LA MANICURA', '• Fundamentos teóricos
• Instrumentos de trabajo
• Asepsia del instrumento de trabajo
• Patologías de mano y uñas
• Tratamientos de manos y uñas con productos específicos
• Aplicación de técnicas actuales en uñas', 1, 12, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Belleza Integral', '5°', 2, 'MANICURA I', '• Manicura básica tradicional Materiales y herramientas de trabajo Asepsia e instrumental de trabajo
• Aplicación de diferentes técnicas de esmaltado', 2, 12, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Belleza Integral', '5°', 2, 'PEDICURA', '• Pedicura básica tradicional
• Enfermedades de los pies y uñas
• Asepsia e instrumental de trabajo
• Aplicación de diferentes técnicas de esmaltado
• Embellecimiento de los pies', 3, 12, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Belleza Integral', '5°', 3, 'ALISADO Y PERMAMENTACIÓN DEL CABELLO', '• Equipo, materiales y herramientas de trabajo
• Química aplicada a la peluquería
• Técnicas de alisado o planchado con productos químicos y naturales
• Técnicas de permanentación con productos químicos', 1, 12, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Belleza Integral', '5°', 3, 'CREATIVIDAD, INNOVACIÓN Y EMPRENDEDURISMO', '• Creatividad e innovación Emprendimiento Cualidades de un emprendedor
• Estudio de mercado
• Modelo de negocio
• Plan de negocio
• De la idea a la acción', 2, 12, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Belleza Integral', '5°', 3, 'MODALIDADES DE GRADUACIÓN EN EL BACHILLERATO TÉCNICO HUMANÍSTICO', '• Modalidades de graduación - Proyecto de Emprendimiento Productivo - Proyecto de Innovación - Práctica Laboral Comunitaria Perfil de grado', 3, 12, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Belleza Integral', '6°', 1, 'COSMETOLOGÍA CIENTÍFICA', '• Diagnóstico de la piel
• limpieza de cutis profunda
• Asepsia y antisepsia de elementos de trabajo
• Productos para la limpieza facial', 1, 12, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Belleza Integral', '6°', 1, 'TÉCNICAS DE EMBELLECIMIENTO FACIAL', '• Introducción al maquillaje
• Colorimetría
• Clasificación y función de los cosméticos
• Tipos de rostros y sus correcciones
• Preparación de la piel
• Técnicas de maquillaje (día, noche, novia, artístico y fantasía)', 2, 12, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Belleza Integral', '6°', 2, 'MANICURA II', '• Diseño de uñas cortas
• Diseño de uñas largas
• Decoración de uñas
• Aplicación de uñas postizas', 1, 12, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Belleza Integral', '6°', 2, 'INTRODUCCIÓN A LA COLORIMETRÍA', '• Introducción a la colorimetría
• Teoría del color
• Manejo de la rueda cromática de colores
• Color y visagismo', 2, 12, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Belleza Integral', '6°', 3, 'COLORIMETRÍA Y TINTES', '• Química aplicada a la colorimetría
• Técnicas de coloración y decoloración', 1, 12, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Belleza Integral', '6°', 3, 'DEFENSA DE GRADO', '• Ejecución de las modalidades de graduación
• Defensa de grado', 2, 12, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Salud y Primeros Auxilios', '4°', 1, 'SEGURIDAD Y SALUD OCUPACIONAL', '• Normas de seguridad industrial; ISO 45001
• Normas técnicas para ambientes de trabajo
• Indumentaria e implementos de seguridad y bioseguridad - Equipos de Protección Personal - Protectores corporales y extremidades
• Normas y cuidados específicos
• Señalización de Seguridad Colores de seguridad Tipos de señales Prevención de incendios', 1, 8, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Salud y Primeros Auxilios', '4°', 1, 'DERECHO LABORAL', '• Derecho al trabajo y al empleo
• Ley General del Trabajo
• Responsabilidades y derechos del trabajador y empleador', 2, 8, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Salud y Primeros Auxilios', '4°', 1, 'SISTEMAS DE GESTIÓN AMBIENTAL ISO 14001', '• Consumo y uso responsable de los recursos naturales
• Manejo eficiente del agua
• Ahorro de energía
• Manejo de residuos sólidos y líquidos
• Aplicación de políticas ambientales acústicas, visuales y respiratorias
• Análisis de la contaminación del medioambiente
• Empresas que cumplen con la ISO 14001 en Bolivia', 3, 8, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Salud y Primeros Auxilios', '4°', 1, 'MANEJO DE RESIDUOS SÓLIDOS Y BIOSEGURIDAD EN ESTABLECIMIENTOS DE SALUD', '• Clasificación de los residuos sólidos Hospitalarios Separación de bienes Clasificación de los residuos', 4, 8, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Salud y Primeros Auxilios', '4°', 2, 'HISTORIA E IMPORTANCIA DE LOS PRIMEROS AUXILIOS', '• Historia de los primeros auxilios
• El origen del botiquín de los primeros auxilios
• Instituciones que atienden emergencias en Bolivia y el mundo
• Importancia de los primeros auxilios', 1, 8, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Salud y Primeros Auxilios', '4°', 2, 'PRIMEROS AUXILIOS', '• Conceptualización de los primeros auxilios Clasificación de los primeros auxilios Objetivos de los primeros auxilios Principios básicos de los primeros auxilios Etapas de los primeros auxilios
• Botiquín
• Precauciones domiciliarias
• Conducta que debemos seguir (PAS)
• Límites de los primeros auxilios
• Signos vitales
• Valoración del nivel de consciencia
• Puntos Anatómicos para la palpación del pulso
• Soporte vital', 2, 8, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Salud y Primeros Auxilios', '4°', 3, 'NOCIONES DE LA ANATOMÍA HUMANA, FISIOLOGÍA Y PATOLOGÍAS', '• Nociones de anatomía y fisiología del aparato respiratorio, patologías más frecuentes
• Nociones de anatomía y fisiología del aparato cardiovascular, patologías más frecuentes
• Anatomía y fisiología de las principales estructuras del sistema digestivo, patologías más frecuentes Anatomía y fisiología de las principales estructuras del sistema nervioso central, patologías más frecuentes Nociones de anatomía y fisiología del aparato urológico, patologías más frecuentes
• Nociones de anatomía y fisiología del sistema endocrinológico, patologías más frecuentes
• Nociones de anatomía del aparato reproductivo humano, patologías más frecuentes
• Generalidades del aparato locomotor, patologías más frecuentes', 1, 8, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Salud y Primeros Auxilios', '5°', 1, 'PRINCIPIOS Y NORMAS DE PRIMEROS AUXILIOS Y ATENCIÓN PRIMARIA DE SALUD', '• Fundamentos de los primeros auxilios
• Aspectos legales de los primeros auxilios
• ABC de la emergencia
• Marco conceptual de la atención primaria de salud
• Ampliación de la cobertura de los servicios de salud
• Características generales de los programas en la estrategia de atención primaria participación comunitaria
• Descentralización y coordinación interinstitucional Selección de tecnologías en salud y atención primaria', 1, 12, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Salud y Primeros Auxilios', '5°', 1, 'MATERIAL DE PRIMEROS AUXILIOS', '• Contenidos de los botiquines', 2, 12, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Salud y Primeros Auxilios', '5°', 1, 'RECONOCIMIENTO DE SIGNOS VITALES Y REANIMACIÓN', '• Conciencia
• Respiración
• Secuencia de actuación
• Comprobar la vía aérea
• Respiración artificial Reanimación cardiopulmonar', 3, 12, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Salud y Primeros Auxilios', '5°', 1, 'OBSTRUCCIÓN DE LA VÍA AÉREA', '• Atragantamiento
• Ahogamiento
• Electrocución', 4, 12, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Salud y Primeros Auxilios', '5°', 1, 'ALTERACIONES DE LA CONCIENCIA', '• Lipotimia
• Coma
• Epilepsia', 1, 12, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Salud y Primeros Auxilios', '5°', 1, 'MÉTODOS DE TRASLADO', '• Traslado con un solo socorrista
• Traslado con dos socorristas
• Traslado con 3 o más socorristas', 2, 12, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Salud y Primeros Auxilios', '5°', 2, 'HEMORRAGIAS', '• Arteriales
• Venosas
• Capilares
• Hemorragias externas
• Hemorragias Internas
• Hemorragias exteriorizadas', 1, 12, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Salud y Primeros Auxilios', '5°', 2, 'LESIONES EN PARTES BLANDAS, HERIDAS CONTUSIONES', '• Heridas
• Agente casual
• Según la gravedad', 2, 12, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Salud y Primeros Auxilios', '5°', 2, 'LESIONES TRAUMATOLÓGICAS', '• Columna vertebral
• El cráneo', 3, 12, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Salud y Primeros Auxilios', '5°', 2, 'TIPOS DE LESIONES TRAUMATOLÓGICAS', '• Esguince
• Luxación
• Fractura', 4, 12, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Salud y Primeros Auxilios', '5°', 2, 'TRAUMATISMOS DE LA COLUMNA VERTEBRAL', '• Causas
• Síntomas Modo de actuación', 1, 12, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Salud y Primeros Auxilios', '5°', 2, 'QUEMADURAS', '• Piel
• Quemaduras', 2, 12, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Salud y Primeros Auxilios', '5°', 2, 'CLASIFICACIÓN DE LAS QUEMADURAS', '• Profundidad
• Extensión
• Localización', 3, 12, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Salud y Primeros Auxilios', '5°', 2, 'MODO DE ACTUACIÓN ANTE UNA QUEMADURA', '• Medidas generales
• En quemaduras leves
• En quemaduras graves
• Quemaduras químicas
• Quemaduras eléctricas
• Quemaduras por inhalación', 4, 12, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Salud y Primeros Auxilios', '5°', 3, 'LESIONES TÉRMICAS', '• Insolación
• Modo de actuación
• Hipotermia
• Tipos de hipotermia
• Hipotermia sistémica
• 1ra, 2da, 3ra y 4ta fase
• Modo de actuación
• Congelación local
• Tratamiento', 1, 12, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Salud y Primeros Auxilios', '5°', 3, 'LESIONES ELÉCTRICAS', '• Factores propios de la corriente
• Factores personales Modo de actuación', 2, 12, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Salud y Primeros Auxilios', '5°', 3, 'LESIONES OCULARES', '• Los ojos
• Cuerpos extraños y heridas
• Síntomas
• Modo de actuación', 3, 12, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Salud y Primeros Auxilios', '5°', 3, 'CONTUSIONES OCULARES', '• Síntomas
• Modo de actuación', 4, 12, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Salud y Primeros Auxilios', '5°', 3, 'CREATIVIDAD, INNOVACIÓN Y EMPRENDIMIENTO', '• Creatividad e innovación Emprendimiento Cualidades de un emprendedor
• Estudio de mercado
• Modelo de negocio
• Plan de negocio
• De la idea a la acción', 1, 12, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Salud y Primeros Auxilios', '5°', 3, 'MODALIDADES DE GRADUACIÓN EN EL BACHILLERATO TÉCNICO HUMANÍSTICO', '• Modalidades de graduación - Proyecto de Emprendimiento Productivo - Proyecto de Innovación - Práctica Laboral Comunitaria
• Perfil de grado', 2, 12, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Salud y Primeros Auxilios', '6°', 1, 'MATERIAL DE PRIMEROS AUXILIOS', '• Contenidos de los botiquines', 1, 12, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Salud y Primeros Auxilios', '6°', 1, 'RECONOCIMIENTO DE SIGNOS VITALES Y REANIMACIÓN', '• Conciencia
• Respiración
• Secuencia de actuación
• Comprobar la vía aérea
• Respiración artificial Reanimación cardiopulmonar', 2, 12, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Salud y Primeros Auxilios', '6°', 1, 'OBSTRUCCIÓN DE LA VÍA AÉREA', '• Atragantamiento
• Ahogamiento
• Electrocución', 3, 12, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Salud y Primeros Auxilios', '6°', 1, 'ALTERACIONES DE LA CONCIENCIA', '• Lipotimia
• Coma
• Epilepsia', 4, 12, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Salud y Primeros Auxilios', '6°', 1, 'MÉTODOS DE TRASLADO', '• Traslado con un solo socorrista
• Traslado con dos socorristas
• Traslado con 3 o más socorristas', 1, 12, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Salud y Primeros Auxilios', '6°', 1, 'INTOXICACIÓN', '• Concepto de toxico y tipos de intoxicación
• Vías de penetración de los tóxicos
• Tipos de intoxicación según su origen Signos y síntomas de la intoxicación Modo de actuación frente a una intoxicación', 2, 12, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Salud y Primeros Auxilios', '6°', 1, 'INTOXICACIÓN ALIMENTARIA', '• Síntomas de la intoxicación alimentaria
• Modo de actuación ante una intoxicación alimentaria', 3, 12, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Salud y Primeros Auxilios', '6°', 1, 'INTOXICACIÓN POR CONSUMO DE ALCOHOL', '• Signos y síntomas
• Modo de actuación ante una intoxicación aguda por ingesta de alcohol', 4, 12, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Salud y Primeros Auxilios', '6°', 1, 'INTOXICACIONES POR AGENTES VIVOS', '• Picaduras de animales
• Signos y síntomas presentados en picaduras de animales
• Modo de actuación ante picaduras de animales', 1, 12, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Salud y Primeros Auxilios', '6°', 1, 'MORDEDURAS DE ANIMALES', '• Síntomas que se presentan ante una mordedura de serpiente Modo de actuación ante mordeduras de animales', 2, 12, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Salud y Primeros Auxilios', '6°', 2, 'TIPOS DE LESIONES TRAUMATOLÓGICAS', '• Esguince
• Luxación
• Fractura', 1, 12, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Salud y Primeros Auxilios', '6°', 2, 'TRAUMATISMOS DE LA COLUMNA VERTEBRAL', '• Causas
• Síntomas Modo de actuación', 2, 12, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Salud y Primeros Auxilios', '6°', 2, 'QUEMADURAS', '• Piel
• Quemaduras', 3, 12, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Salud y Primeros Auxilios', '6°', 2, 'CLASIFICACIÓN DE LAS QUEMADURAS', '• Profundidad
• Extensión
• Localización', 4, 12, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Salud y Primeros Auxilios', '6°', 2, 'MODO DE ACTUACIÓN ANTE UNA QUEMADURA', '• Medidas generales
• En quemaduras leves
• En quemaduras graves
• Quemaduras químicas
• Quemaduras eléctricas
• Quemaduras por inhalación técnicas y prácticas de primeros auxilios de forma oportuna. con normas de bioseguridad, tipos de accidentes, normas con la atención a pacientes en situaciones de médica correspondiente.', 1, 12, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Salud y Primeros Auxilios', '6°', 2, 'MICROSCOPÍA Y MANEJO DE MICROSCOPIO', '• El microscopio y sus partes
• Parte mecánica
• Parte óptica Manejo del microscopio', 2, 12, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Salud y Primeros Auxilios', '6°', 2, 'LABORATORIO', '• Características
• Principales equipos de un laboratorio clínico', 3, 12, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Salud y Primeros Auxilios', '6°', 2, 'DESINFECTANTES Y ANTISÉPTICOS', '• Alcohol medicinal al 70%
• Hipoclorito de sodio (lavandina)', 4, 12, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Salud y Primeros Auxilios', '6°', 2, 'MATERIALES Y USO CORRECTO DEL MATERIAL DE LABORATORIO', '• Material de vidrio
• Material de plástico
• Lanceta descartable
• Jeringas', 1, 12, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Salud y Primeros Auxilios', '6°', 2, 'TOMA DE MUESTRA DE SANGRE CAPILAR', '• Frotis de sangre Pruebas con sangre capilar Grupos sanguíneos de importancia clínica Sistema A, B, O Sistema Rh
• Otros Grupos sanguíneos sin importancia clínica.', 2, 12, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Salud y Primeros Auxilios', '6°', 3, 'LESIONES OCULARES', '• Los ojos
• Cuerpos extraños y heridas
• Síntomas
• Modo de actuación', 1, 12, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Salud y Primeros Auxilios', '6°', 3, 'CONTUSIONES OCULARES', '• Síntomas
• Modo de actuación', 2, 12, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Salud y Primeros Auxilios', '6°', 3, 'CREATIVIDAD, INNOVACIÓN Y EMPRENDIMIENTO', '• Creatividad e innovación Emprendimiento Cualidades de un emprendedor
• Estudio de mercado
• Modelo de negocio
• Plan de negocio
• De la idea a la acción', 3, 12, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Salud y Primeros Auxilios', '6°', 3, 'MODALIDADES DE GRADUACIÓN EN EL BACHILLERATO TÉCNICO HUMANÍSTICO', '• Modalidades de graduación - Proyecto de Emprendimiento Productivo - Proyecto de Innovación - Práctica Laboral Comunitaria
• Perfil de grado de apertura de ambientes de servicio médico, emergencia.', 4, 12, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Salud y Primeros Auxilios', '6°', 3, 'ELEMENTOS BÁSICOS DE SEMIOLOGÍA, FISIOPATOLOGÍA Y BIOQUÍMICA', '• Terapia física semiología
• Fisiopatología y bioquímica Bioseguridad', 1, 12, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Salud y Primeros Auxilios', '6°', 3, 'NOCIONES BÁSICAS DE FARMACOLOGÍA Y TOXICOLOGÍA', '• Fármacos
• Reacciones adversas a los fármacos
• Intoxicaciones', 2, 12, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Salud y Primeros Auxilios', '6°', 3, 'MEDICINA TRADICIONAL Y SALUD COMUNITARIA', '• Tipos de diagnósticos naturales
• Parto humanizado
• Plantas medicinales su clasificación según las regiones
• Medicina homeopática
• Prevención de enfermedades prevalentes, emergentes y reemergentes medioambiente y saneamiento ambiental', 3, 12, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Salud y Primeros Auxilios', '6°', 3, 'NORMATIVA PARA CENTROS DE ATENCIÓN MÉDICA', '• Consultorio dental
• Gabinete de diagnóstico por imágenes
• Gabinete de diagnóstico por endoscopia
• Laboratorio clínico
• Laboratorio patológico
• Negligencia medica', 4, 12, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Salud y Primeros Auxilios', '6°', 3, 'DEFENSA DE GRADO', '• Ejecución de las modalidades de graduación Defensa de grado', 1, 12, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Arte y Artesanía', '4°', 1, 'SEGURIDAD Y SALUD OCUPACIONAL', '• Normas de seguridad industrial; ISO 45001
• Normas técnicas para ambientes de trabajo
• Indumentaria e implementos de seguridad y bioseguridad - Equipos de protección personal - Protectores corporales y de extremidades Señalización de seguridad industrial Código de colores de seguridad industrial', 1, 8, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Arte y Artesanía', '4°', 1, 'PRIMEROS AUXILIOS', '• Los primeros auxilios
• Principios básicos y normas de actuación en primeros auxilios
• Reconocimiento de signos vitales y reanimación
• Material y locales de primeros auxilios
• Tipos de riesgos', 2, 8, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Arte y Artesanía', '4°', 1, 'DERECHO LABORAL', '• Derecho al trabajo y al empleo
• Ley General del Trabajo
• Responsabilidades y derechos del trabajador y empleador', 3, 8, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Arte y Artesanía', '4°', 1, 'SISTEMAS DE GESTIÓN AMBIENTAL ISO 14001', '• Sistemas de gestión ambiental ISO 14001
• Consumo y uso responsable de los recursos naturales
• Manejo eficiente del agua
• Ahorro de energía Manejo de residuos sólidos y líquidos Aplicación de políticas ambientales acústicas, visuales y respiratorias Análisis de la contaminación del medioambiente
• Empresas que cumplen con la ISO 14001 en Bolivia', 4, 8, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Arte y Artesanía', '4°', 2, 'INTRODUCCIÓN A ARTE Y ARTESANÍA', '• Concepto de arte
• Concepto de artesanía
• Leyes de composición del arte', 1, 8, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Arte y Artesanía', '4°', 2, 'HISTORIA DEL ARTE', '• Arte en la prehistoria Historia del arte universal Grecia Roma
• Historia del arte en Bolivia
• Quechua
• Guaraní
• Aymara', 2, 8, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Arte y Artesanía', '4°', 2, 'HISTORIA DE LA PINTURA', '• Historia de la pintura en Bolivia
• Arte de la pintura sobre tela
• Características de la pintura en tela', 3, 8, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Arte y Artesanía', '4°', 2, 'OFIMÁTICA Y TARJETERÍA I', '• Herramientas y procedimientos ofimáticos
• Uso de Microsoft Office
• Microsoft Word
• Microsoft Excel
• Microsoft PowerPoint', 4, 8, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Arte y Artesanía', '4°', 3, 'COSTOS DE PRODUCCIÓN', '• Materiales, mano de obra, otros
• Factores y costos de inversión
• Costos directos e indirectos de producción
• Análisis de los costos de operación Criterios del costo total: absorción y variable Análisis comparativo de costos Análisis y control de calidad de la materia prima Control de calidad del producto terminado y certificación
• Impacto socioambiental.
• Sistema de seguimiento y evaluación', 1, 8, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Arte y Artesanía', '4°', 3, 'ELABORACIÓN Y GESTIÓN DE PROYECTOS SOCIOPRODUCTIVOS', '• Formas de organización de la comunidad según usos y costumbre
• Nombre o título del proyecto
• Datos referenciales de la comunidad, núcleo o unidad educativa
• Localización del proyecto
• Planteamiento y fundamentación del problema
• Objetivos del proyecto (general y específicos)
• Resultados esperados al final del proyecto
• El plan de acción o actividades necesarias para cada fase
• El tiempo previsto para cada actividad, cada etapa y el tiempo total
• Las personas responsables de cada etapa
• Presupuesto', 2, 8, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Arte y Artesanía', '5°', 1, 'PINTURA DE TELA 1', '• Aplicación de pintura sobre tela Selección de materiales al tipo pintura Combinación de colores Tipos de telas Yute Algodón
• Lino
• Sintética', 1, 12, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Arte y Artesanía', '5°', 1, 'TÉCNICAS DE PINTADO EN TELA', '• Estampado
• Estarcido
• Técnica de la cinta adhesiva
• Técnica de reserva con cera: batik', 2, 12, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Arte y Artesanía', '5°', 1, 'ARTE MANUAL SOBRE PAPEL', '• Concepto e historia de las manualidades
• Manualidades en papel
• Manualidades con material reciclable', 3, 12, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Arte y Artesanía', '5°', 1, 'ARTE DEL BORDADO', '• Arte decorativo Técnicas artísticas', 4, 12, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Arte y Artesanía', '5°', 1, 'ARTE DEL TEJIDO', '• Tejidos de los pueblos de los pueblos indígenas Tipos de fibras para tejidos
• Origen animal vegetal y sintético', 1, 12, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Arte y Artesanía', '5°', 2, 'OFIMÁTICA Y TARJETERÍA II', '• Programas de ofimática Como se pronuncia la ofimática Para que sirve ofimática Programas de diseño Publisher y otros Aplicaciones de tarjetería', 1, 12, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Arte y Artesanía', '5°', 2, 'TÉCNICAS DE FALSO ACABADO Y TEXTURA', '• Técnica de resina
• Pinturas craqueladas
• Pinturas de alto relieve', 2, 12, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Arte y Artesanía', '5°', 2, 'SERIGRAFÍA (VARIEDADES)', '• Concepto e Historia de serigrafía
• Tipos de serigrafía
• Instrumentos de serigrafía
• Inconvenientes de serigrafía
• Serigrafía digital', 3, 12, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Arte y Artesanía', '5°', 2, 'TÉCNICAS EN GOMA EVA', '• Flotado o difuminado
• Aguada
• Termoformado
• Pirograbado
• Efecto toalla
• Estampado
• Estarcido', 4, 12, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Arte y Artesanía', '5°', 2, 'MUÑEQUERÍA', '• Muñequería en tela
• Muñequería artesanal
• Muñequería soft', 1, 12, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Arte y Artesanía', '5°', 3, 'PINTURA EN TELA 2', '• Pintura en tela para cuadros pictóricas Auxiliares para la pintura decorativa Aplicaciones del arte decorativo', 1, 12, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Arte y Artesanía', '5°', 3, 'COSTOS Y PRESUPUESTO', '• Control de ingresos y egresos
• Estadísticas empresariales
• Compra de material necesario', 2, 12, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Arte y Artesanía', '5°', 3, 'CREATIVIDAD, INNOVACIÓN Y EMPRENDEDURISMO', '• Creatividad e innovación
• Emprendimiento
• Cualidades de un emprendedor
• Estudio de mercado
• Modelo de negocio
• Plan de negocio
• De la idea a la acción', 3, 12, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Arte y Artesanía', '5°', 3, 'MODALIDADES DE GRADUACIÓN EN EL BACHILLERATO TÉCNICO HUMANÍSTICO', '• Modalidades de graduación - Proyecto de Emprendimiento Productivo - Proyecto de Innovación - Práctica Laboral Comunitaria Perfil de grado', 4, 12, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Arte y Artesanía', '6°', 1, 'TÉCNICAS EN CINTA', '• Flores de cinta
• Rosa de cinta raso
• Variedad de flores en cinta', 1, 12, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Arte y Artesanía', '6°', 1, 'TÉCNICAS EN BISUTERÍA', '• Insertado
• Engarzado
• Tejido Cadena Mixto', 2, 12, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Arte y Artesanía', '6°', 2, 'TALLER DE ARTE', '• Arte manual en cera
• Tallados
• Modelados', 1, 12, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Arte y Artesanía', '6°', 2, 'DECORACIÓN DE EVENTOS SOCIALES', '• Decoración globos
• Decoración telas
• Decoración luces Piñatería Cotillón', 2, 12, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Arte y Artesanía', '6°', 3, 'PINTURAS ARTÍSTICAS', '• Realismo
• Fotorrealismo
• Expresionismo
• Abstracto
• Arte pop
• Oleo', 1, 12, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Arte y Artesanía', '6°', 3, 'TÉCNICAS EN VIDRIO MIXTA', '• Vasos Platos', 2, 12, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Cerámica y Alfarería', '4°', 1, 'SEGURIDAD Y SALUD OCUPACIONAL', '• Normas de seguridad industrial; ISO 45001 Normas técnicas para ambientes de trabajo Indumentaria e implementos de seguridad y bioseguridad - Equipos de protección personal - Protectores corporales y de extremidades
• Señalización de seguridad industrial
• Código de colores de seguridad industrial', 1, 8, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Cerámica y Alfarería', '4°', 1, 'PRIMEROS AUXILIOS', '• Los primeros auxilios
• Principios básicos y normas de actuación en primeros auxilios
• Reconocimiento de signos vitales y reanimación
• Material y locales de primeros auxilios
• Tipos de riesgos', 2, 8, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Cerámica y Alfarería', '4°', 1, 'DERECHO LABORAL', '• Derecho al trabajo y al empleo Ley General del Trabajo Responsabilidades y derechos del trabajador y empleador', 3, 8, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Cerámica y Alfarería', '4°', 1, 'SISTEMAS DE GESTIÓN AMBIENTAL ISO 14001', '• Sistemas de gestión ambiental ISO 14001
• Consumo y uso responsable de los recursos naturales
• Manejo eficiente del agua
• Ahorro de energía
• Manejo de residuos sólidos y líquidos
• Aplicación de políticas ambientales acústicas, visuales y respiratorias
• Análisis de la contaminación del medioambiente
• Empresas que cumplen con la ISO 14001 en Bolivia', 4, 8, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Cerámica y Alfarería', '4°', 2, 'HISTORIA DE LA CERÁMICA', '• Concepto de la cerámica y alfarería
• Historia sobre la cerámica en la comunidad
• Materiales
• Materia prima “arcilla”
• Agua
• Fuego', 1, 8, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Cerámica y Alfarería', '4°', 2, 'HERRAMIENTAS', '• Características Construcción de herramientas Manipulación', 2, 8, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Cerámica y Alfarería', '4°', 2, 'MÁQUINAS', '• Conceptos
• Características
• Manejo, cuidado y precaución', 3, 8, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Cerámica y Alfarería', '4°', 2, 'TIPOS DE ARCILLA Y EXTRACCIÓN', '• Arcilla roja
• Arcilla blanca
• Arcilla negra', 4, 8, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Cerámica y Alfarería', '4°', 2, 'BARRO GRANDE', '• Concepto Características su aplicación solo en objetos grandes
• Práctica', 1, 8, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Cerámica y Alfarería', '4°', 2, 'BARRO CHICO', '• Concepto
• Características su aplicación en objetos pequeños
• Práctica', 2, 8, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Cerámica y Alfarería', '4°', 3, 'MANIPULACIÓN DE BARRO CHICO', '• Técnica de semillitas
• Dedales
• Sartas
• Media sartas', 1, 8, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Cerámica y Alfarería', '4°', 3, 'PASTAS COLOREADAS', '• Iniciales
• Diseños', 2, 8, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Cerámica y Alfarería', '4°', 3, 'FUNDICIÓN', '• Cocción regular 900º
• Cocción biscocho 700º
• Cocción esmalte 1020º.
• Bisutería
• Manillas con macramé
• Collares con perlas y diseño de cerámica.
• Aretes', 3, 8, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Cerámica y Alfarería', '5°', 1, 'MATRICERÍA', '• Elaboración del diseño o modelo
• Construcción de moldes de alcancía Construcción de moldes de utensilios de cocina', 1, 12, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Cerámica y Alfarería', '5°', 1, 'ELABORACIÓN DE OBJETOS', '• Uso y manejo de los moldes con la elaboración de alcancías
• Elaboración de platos, tazas, ollas y otros', 2, 12, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Cerámica y Alfarería', '5°', 1, 'LA CERÁMICA COMO ARTE', '• El arte
• Los elementos del arte que dan forma a la creatividad
• Tipos de cerámica artística', 3, 12, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Cerámica y Alfarería', '5°', 2, 'PREPARACIÓN DE LA BARBOTINA', '• Concepto
• Características Aplicación', 1, 12, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Cerámica y Alfarería', '5°', 2, 'PRÁCTICA DE LA PLANCHA', '• Concepto
• Plancha en molde
• Plancha artística', 2, 12, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Cerámica y Alfarería', '5°', 2, 'MODELADO', '• Al vacío
• En bulto
• Escultura
• busto En movimiento', 3, 12, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Cerámica y Alfarería', '5°', 2, 'MARKETING DIGITAL', '• Marketing
• Herramientas de marketing digital para emprendimientos productivos
• Taller: marketing digital para emprendimientos productivos del contexto', 4, 12, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Cerámica y Alfarería', '5°', 3, 'PRÁCTICA DEL TORNO', '• Concepto
• Torno a patada Torno eléctrico', 1, 12, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Cerámica y Alfarería', '5°', 3, 'INCISOS', '• Concepto
• Diseño
• Aplicación', 2, 12, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Cerámica y Alfarería', '5°', 3, 'SELLOS', '• Concepto
• Diseño industrial
• Hecho en Bolivia', 3, 12, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Cerámica y Alfarería', '5°', 3, 'CREATIVIDAD, INNOVACIÓN Y EMPRENDIMIENTO', '• Creatividad e innovación Emprendimiento Cualidades de un emprendedor
• Estudio de mercado
• Modelo de negocio
• Plan de negocio
• De la idea a la acción', 4, 12, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Cerámica y Alfarería', '5°', 3, 'MODALIDADES DE GRADUACIÓN EN EL BACHILLERATO TÉCNICO HUMANÍSTICO', '• Modalidades de graduación - Proyecto de Emprendimiento Productivo - Proyecto de Innovación - Práctica Laboral Comunitaria
• Perfil de grado', 1, 12, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Cerámica y Alfarería', '6°', 1, 'PRODUCCIÓN DE OBJETOS', '• Torno Plancha Barbotina', 1, 12, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Cerámica y Alfarería', '6°', 2, 'PRÁCTICA DEL ESMALTE', '• Concepto Esmalte blanco Esmalte cristal', 1, 12, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Cerámica y Alfarería', '6°', 3, 'ESMALTE BAJO CUBIERTA', '• Aplicación del óxido en estado crudo Cocción Biscocho a 900º Aplicación de esmalte trasparente', 1, 12, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Tejidos y Telares', '4°', 1, 'SEGURIDAD Y SALUD OCUPACIONAL', '• Normas de seguridad industrial; ISO 45001
• Normas técnicas para ambientes de trabajo
• Indumentaria e implementos de seguridad y bioseguridad - Equipos de protección personal - Protectores corporales y de extremidades
• Señalización de seguridad industrial
• Código de colores de seguridad industrial', 1, 8, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Tejidos y Telares', '4°', 1, 'PRIMEROS AUXILIOS', '• Los primeros auxilios
• Principios básicos y normas de actuación en primeros auxilios
• Reconocimiento de signos vitales y reanimación
• Material y locales de primeros auxilios
• Tipos de riesgos', 2, 8, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Tejidos y Telares', '4°', 1, 'DERECHO LABORAL', '• Derecho al trabajo y al empleo
• Ley General del Trabajo
• Responsabilidades y derechos del trabajador y empleador', 3, 8, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Tejidos y Telares', '4°', 1, 'SISTEMAS DE GESTIÓN AMBIENTAL ISO 14001', '• Sistemas de gestión ambiental ISO 14001 Consumo y uso responsable de los recursos naturales Manejo eficiente del agua Ahorro de energía
• Manejo de residuos sólidos y líquidos
• Aplicación de políticas ambientales acústicas, visuales y respiratorias
• Análisis de la contaminación del medioambiente
• Empresas que cumplen con la ISO 14001 en Bolivia', 4, 8, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Tejidos y Telares', '4°', 2, 'HISTORIA DE LOS TEJIDOS EN TELARES EN LA REGIÓN', '• Los tejidos a lo largo de la historia
• Procedencia de los tejidos
• Características de los tejidos de la región
• Paso de como armar el telar parado
• Valoración de los tejidos en telar parado', 1, 8, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Tejidos y Telares', '4°', 2, 'PRODUCTOS TEXTILES', '• Características
• Clasificación
• Materia prima para los tejidos (contexto)', 2, 8, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Tejidos y Telares', '4°', 2, 'MATEMÁTICA APLICADA', '• Proporcionalidad y porcentaje - Razones y proporciones - Magnitudes proporcionales - Regla de tres - Porcentaje
• Determinación de costos unitarios y costos de producción
• Determinación del punto de equilibrio
• Manejo de costos con hojas de cálculo', 3, 8, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Tejidos y Telares', '4°', 3, 'MOTRICIDAD FINA EN TEJIDOS', '• Muestrario base
• Técnicas de tejido
• Puntos de tejido a mano
• Bordados
• Puntos de bordados a mano', 1, 8, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Tejidos y Telares', '4°', 3, 'ELABORACIÓN DE PRENDAS TEJIDAS', '• Gorros
• Guantes
• Chalinas
• chompas
• Ponchos
• Bolsos', 2, 8, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Tejidos y Telares', '5°', 1, 'PRIMEROS AUXILIOS', '• Los primeros auxilios
• Principios básicos y normas de actuación en primeros auxilios
• Reconocimiento de signos vitales y reanimación
• Material y locales de primeros auxilios
• Tipos de riesgos', 1, 12, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Tejidos y Telares', '5°', 1, 'DERECHO LABORAL', '• Derecho al trabajo y al empleo
• Ley General del Trabajo
• Responsabilidades y derechos del trabajador y empleador', 2, 12, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Tejidos y Telares', '5°', 1, 'SISTEMAS DE GESTIÓN AMBIENTAL ISO 14001', '• Sistemas de gestión ambiental ISO 14001 Consumo y uso responsable de los recursos naturales Manejo eficiente del agua Ahorro de energía
• Manejo de residuos sólidos y líquidos
• Aplicación de políticas ambientales acústicas, visuales y respiratorias
• Análisis de la contaminación del medioambiente
• Empresas que cumplen con la ISO 14001 en Bolivia', 3, 12, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Tejidos y Telares', '5°', 1, 'INTRODUCCIÓN TEXTIL', '• Terminología textil
• Proceso de la hilatura
• Apertura, cardado, manuares, peinadora, mecheras y continuas de anillos
• Clasificación de los telares artesanales: cuadrado, circular, vertical y triangular
• Clasificación de los tejidos en telar
• Tejidos industriales', 4, 12, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Tejidos y Telares', '5°', 1, 'CLASIFICACIÓN DE LOS TEJIDOS EN TELAR', '• Tejedor en telar convencional de varios pedales Tejedor en telar convencional de maquinilla Tejedor en telar doméstico Hattersley
• Tejedor de tapetes de nudo
• Tejedor de alfombras en telar de lizos
• Tejedor de fique (costales y otros)
• Tintorero de lana', 1, 12, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Tejidos y Telares', '5°', 1, 'TEJIDOS EN FIBRA DE ORIGEN ANIMAL', '• Llama
• Oveja
• Alpaca
• Angora
• Seda
• Cachemira', 2, 12, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Tejidos y Telares', '5°', 2, 'PRODUCTOS TEXTILES', '• Características
• Clasificación
• Materia prima para los tejidos (contexto)', 1, 12, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Tejidos y Telares', '5°', 2, 'MATEMÁTICA APLICADA', '• Proporcionalidad y porcentaje - Razones y proporciones - Magnitudes proporcionales - Regla de tres - Porcentaje
• Determinación de costos unitarios y costos de producción
• Determinación del punto de equilibrio
• Manejo de costos con hojas de cálculo y equipos de tejidos en telares. animal, vegetal y otros.', 2, 12, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Tejidos y Telares', '5°', 2, 'CESTERÍA Y TEJIDOS DE FIBRA DE ORIGEN VEGETAL', '• Cañas huecas Abacá Algodón Algodón orgánico
• Bonote
• Cáñamo
• Lino
• Yute', 3, 12, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Tejidos y Telares', '5°', 2, 'OFIMÁTICA APLICADA', '• Procesadores de texto
• Hojas de cálculo
• Presentaciones multimedia
• Aplicaciones de la ofimática', 4, 12, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Tejidos y Telares', '5°', 2, 'TEJIDO EN TELARES I', '• Estudio de fibras
• Diseño del tejido Combinación de colores Urdido en telar Puntos en telar Ejercicio de tejer las piezas Acabado del tejido', 1, 12, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Tejidos y Telares', '5°', 2, 'INGLÉS TÉCNICO MACHINES AND EQUIPMENTS', '• Types of machines and equipments
• Specific information (equipments and machines)
• Maintenance and procedures
• Special vocabulary
• Exercises and activities
• Technical worksheets
• Technical processes', 2, 12, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Tejidos y Telares', '5°', 3, 'ELABORACIÓN DE PRENDAS TEJIDAS', '• Gorros
• Guantes
• Chalinas
• chompas
• Ponchos
• Bolsos', 1, 12, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Tejidos y Telares', '5°', 3, 'TÉCNICAS DE LABORATORIO Y ANÁLISIS DE FIBRAS', '• Técnicas de laboratorio Material de laboratorio Medición correcta de los volúmenes Técnicas de pipeteo
• Análisis de fibra
• Clasificación de las fibras producción de saberes y conocimientos propios desde la cosmovisión e identidad
• Fibras naturales
• Fibras manufacturadas
• Análisis a la combustión
• Análisis cualitativo', 2, 12, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Tejidos y Telares', '5°', 3, 'CREATIVIDAD, INNOVACIÓN Y EMPRENDIMIENTO', '• Creatividad e innovación
• Emprendimiento
• Cualidades de un emprendedor
• Estudio de mercado Modelo de negocio Plan de negocio De la idea a la acción', 3, 12, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Tejidos y Telares', '5°', 3, 'MODALIDADES DE GRADUACIÓN EN EL BACHILLERATO TÉCNICO HUMANÍSTICO', '• Modalidades de graduación - Proyecto de Emprendimiento Productivo - Proyecto de Innovación - Práctica Laboral Comunitaria
• Perfil de grado', 4, 12, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Tejidos y Telares', '6°', 1, 'PRE TRATAMIENTO TEXTIL', '• Introducción al pre tratamiento Pre tratamiento para algodón Pre tratamiento de la lana
• Cálculos generales para el proceso de pre tratamiento
• Descruce y blanqueo químico
• Productos químicos y auxiliares empleados
• Variables a controlar durante el proceso (temperatura, tiempo y pH)
• Lavado de fibras proteicas.
• Productos químicos y auxiliares empleados
• Variables a controlar durante el proceso (temperatura, tiempo y PH)', 1, 12, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Tejidos y Telares', '6°', 1, 'CONFECCIÓN DE PRENDAS DE ACUERDO AL CONTEXTO', '• Toma de medidas y revisión de tallas Aplicación de patrones Cortado y unión de las piezas Proceso de acabado de la prenda Control de calidad', 2, 12, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Tejidos y Telares', '6°', 2, 'INTRODUCCIÓN A INDUSTRIAL TEXTIL Y TEJIDOS', '• Tejido plano, tejido punto y no tejidos Introducción al acabado Acabados mecánicos y químicos
• Elaboración de prendas tejidas
• Instrucción al acabado embellecimiento de prendas
• Tejidos prendas de vestir
• Control de calidad', 1, 12, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Tejidos y Telares', '6°', 2, 'OPERATIVIDAD Y MANTENIMIENTO DE EQUIPOS Y MÁQUINAS', '• Nomenclatura de las máquinas de tejidos confección Calibración de las diferentes máquinas
• Operatividad de las diferentes máquinas industriales y elaboración de prendas
• Causas de posibles fallas
• Mantenimiento preventivo y correctivo', 2, 12, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Tejidos y Telares', '6°', 3, 'TEJIDO EN TELARES II', '• Diseño de prendas
• Tejido de acuerdo a la solicitud del cliente
• Acabados creativos', 1, 12, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Tejidos y Telares', '6°', 3, 'MERCADO Y COMERCIALIZACIÓN', '• Mercadeo y comercialización
• Las ferias regionales, nacionales e internacionales
• Apertura de mercados', 2, 12, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Tejidos y Telares', '6°', 3, 'PROMOCIÓN CULTURAL', '• Comunicación intercultural su importancia para el trabajo en la cultura y el arte a través de medios audiovisuales
• Marketing para promoción del arte', 3, 12, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Tejidos y Telares', '6°', 3, 'DEFENSA DE GRADO', '• Ejecución de las modalidades de graduación
• Defensa de grado', 4, 12, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Traductor e Intérprete de Lengua Extranjera: Inglés', '4°', 1, 'SEGURIDAD Y SALUD OCUPACIONAL', '• Normas de seguridad
• Normas técnicas para ambientes de trabajo
• Indumentaria e implementos de seguridad y bioseguridad - Equipos de Protección Personal - Protectores corporales y extremidades
• Normas y cuidados específicos
• Señalización de Seguridad Colores de seguridad Tipos de señales Prevención de incendios Primeros auxilios Principios básicos y normas de actuación en primeros auxilios', 1, 8, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Traductor e Intérprete de Lengua Extranjera: Inglés', '4°', 1, 'DERECHO LABORAL', '• Derecho al trabajo y al empleo
• Ley General del Trabajo
• Responsabilidades y derechos del trabajador y empleador', 2, 8, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Traductor e Intérprete de Lengua Extranjera: Inglés', '4°', 1, 'SISTEMAS DE GESTIÓN AMBIENTAL ISO 14001', '• Consumo y uso responsable de los recursos naturales
• Manejo eficiente del agua
• Ahorro de energía
• Manejo de residuos sólidos y líquidos
• Aplicación de políticas ambientales acústicas, visuales y respiratorias
• Análisis de la contaminación del medioambiente
• Empresas que cumplen con la ISO 14001 en Bolivia', 3, 8, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Traductor e Intérprete de Lengua Extranjera: Inglés', '4°', 2, 'ENGLISH LANGUAGE AND GRAMMAR', '• Verb Tenses Review: - Simple present - Simple past - Present continuous - Past continuous - Perfect tense - Past perfect continuous
• Conjunctions to express purpose (in order to, so that, to, in order not to) Adverbs that express quantity: few, a few, Little, a little, several, a lot of, etc. Definite and indefinite articles: a, an, the, 0. Causative forms with have, get
• Future tenses
• Simple future
• Future continuous - Future perfect - Future perfect continuous
• Habits in the past
• Questions with final interrogative clause
• Conjunctions to express contrast', 1, 8, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Traductor e Intérprete de Lengua Extranjera: Inglés', '4°', 2, 'PHRASEOLOGY AND VOCABULARY', '• Family and personal relationships.
• Adjectives formed from nouns.
• Personal qualities.
• Verbal phrases about work
• Leisure activities.
• Phrases to report the results of a survey.
• Time expressions
• Risks and achievements Reactions Physical appearance of places, things, and people Interculturality
• Types of cuisine
• Phrases about travel', 2, 8, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Traductor e Intérprete de Lengua Extranjera: Inglés', '4°', 2, 'WRITING WORKSHOP', '• Descriptive texts
• Comparative texts
• Writing an article
• Semi-formal style
• Translation of short texts.', 3, 8, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Traductor e Intérprete de Lengua Extranjera: Inglés', '4°', 2, 'READING AND LISTENING WORKSHOP', '• Reading texts about topics related to work and leisure to:
• Understand facts and details in the text
• Look for referents Understand vocabulary in context Listening skills exercises to identify: The main idea and topic of the speech Determine attitude and purpose', 4, 8, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Traductor e Intérprete de Lengua Extranjera: Inglés', '4°', 3, 'WRITING WORKSHOP', '• Text Types
• Cause and effect
• Explanatory
• An opinion essay.', 1, 8, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Traductor e Intérprete de Lengua Extranjera: Inglés', '4°', 3, 'READING AND LISTENING WORKSHOP', '• Reading exercises to
• Make inferences
• Determine the purpose of the text Recognize paraphrasing in a text Listening exercises to Make predictions Make inferences
• Reading exercises for consistency
• Listening exercises to categorize information and to summarize a process.', 2, 8, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Traductor e Intérprete de Lengua Extranjera: Inglés', '4°', 3, 'ENGLISH LANGUAGE AND GRAMMAR', '• Indirect speech
• Conditional sentences review.
• Adverbs of time review used with the present perfect
• Auxiliary verbs review to express future plans, intentions, predictions and arrangements
• Review auxiliary verbs to express possibility, probability and logical deduction in the past tense', 3, 8, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Traductor e Intérprete de Lengua Extranjera: Inglés', '4°', 3, 'PHRASEOLOGY AND VOCABULARY', '• Environment
• Verb phrases about money
• Universal history
• Exploring the world
• Occupations and professions
• Analyzing the past
• Evolution and Migration
• Energy Alternatives', 4, 8, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Traductor e Intérprete de Lengua Extranjera: Inglés', '5°', 1, 'ENGLISH-SPEAKING LITERATURE AND CULTURE I', '• Reading and analysis of the book "The Great Gatsby" by F. Scott Fitzgerald
• Analysis of the 20s
• Ethical values and social classes
• Women’s role in society
• Symbolism', 1, 12, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Traductor e Intérprete de Lengua Extranjera: Inglés', '5°', 1, 'WRITING WORKSHOP I', '• Mechanisms of cohesion in sentences.
• Writing journalistic texts and articles.
• Editorials', 2, 12, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Traductor e Intérprete de Lengua Extranjera: Inglés', '5°', 1, 'ENGLISH LANGUAGE AND GRAMMAR I', '• Parts of the speech-
• Review of simple tenses, continuous tenses and perfect tenses: Exceptions. Prepositions: how to differentiate them and when to use them. Punctuation marks: study the differences with Spanish.
• Appropriate use of the apostrophe in the English language', 3, 12, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Traductor e Intérprete de Lengua Extranjera: Inglés', '5°', 1, 'PHRASEOLOGY I', '• Introduction to phraseology
• Phraseological units', 4, 12, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Traductor e Intérprete de Lengua Extranjera: Inglés', '5°', 1, 'TRANSLATION TECHNIQUES AND STRATEGIES I', '• Equivalence
• Listening and speed reading exercises.', 1, 12, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Traductor e Intérprete de Lengua Extranjera: Inglés', '5°', 2, 'ENGLISH-SPEAKING LITERATURE AND CULTURE II', '• Analysis of the book "To kill a Mockingbird"
• Racism, legal system and social inequality
• Moral education', 1, 12, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Traductor e Intérprete de Lengua Extranjera: Inglés', '5°', 2, 'WRITING WORKSHOP II', '• Narrative texts
• Opinion essays', 2, 12, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Traductor e Intérprete de Lengua Extranjera: Inglés', '5°', 2, 'ENGLISH LANGUAGE AND GRAMMAR II', '• Adjectives and adverbs
• Word formation: Prefixes and suffixes.
• Double comparison for emphasis
• Inversion', 3, 12, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Traductor e Intérprete de Lengua Extranjera: Inglés', '5°', 2, 'PHRASEOLOGY II', '• Translation process of phraseological units Colocations Phrasal verbs', 4, 12, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Traductor e Intérprete de Lengua Extranjera: Inglés', '5°', 2, 'TRANSLATION TECHNIQUES AND STRATEGIES II', '• Adaptation
• Listening and speed reading exercises
• Reading strategies
• Audio strategies', 1, 12, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Traductor e Intérprete de Lengua Extranjera: Inglés', '5°', 3, 'ENGLISH-SPEAKING LITERATURE AND CULTURE III', '• Analysis of the book "Animal Farm"
• Totalitarianism, revolution and corruption
• The power of speech and leadership
• The Allegory', 1, 12, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Traductor e Intérprete de Lengua Extranjera: Inglés', '5°', 3, 'WRITING WORKSHOP III', '• Advertisement texts publicitarios.
• Argumentative texts.', 2, 12, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Traductor e Intérprete de Lengua Extranjera: Inglés', '5°', 3, 'ENGLISH LANGUAGE AND GRAMMAR III', '• Indirect questions and embedded questions
• Relative and adverbial clauses
• Singular and plural', 3, 12, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Traductor e Intérprete de Lengua Extranjera: Inglés', '5°', 3, 'PHRASEOLOGY III', '• Errors in Phraseological translation errors Proverbs Sayings', 4, 12, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Traductor e Intérprete de Lengua Extranjera: Inglés', '5°', 3, 'TÉCNICAS Y ESTRATEGIAS DE TRADUCCIÓN', '• La sinonimia léxica
• Ejercicios de audición y lectura rápida', 1, 12, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Traductor e Intérprete de Lengua Extranjera: Inglés', '5°', 3, 'TRANSLATION TECHNIQUES AND STRATEGIES III', '• Lexical synonymy
• Listening exercises and speed-reading exercises.', 2, 12, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Traductor e Intérprete de Lengua Extranjera: Inglés', '5°', 3, 'TRANSLATION WORKSHOP', '• Final work', 3, 12, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Traductor e Intérprete de Lengua Extranjera: Inglés', '5°', 3, 'CREATIVIDAD, INNOVACIÓN Y EMPRENDIMIENTO', '• Creatividad e innovación
• Emprendimiento
• Cualidades de un emprendedor
• Estudio de mercado
• Modelo de negocio
• Plan de negocio
• De la idea a la acción', 4, 12, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Traductor e Intérprete de Lengua Extranjera: Inglés', '5°', 3, 'MODALIDADES DE GRADUACIÓN EN EL BACHILLERATO TÉCNICO HUMANÍSTICO', '• Modalidades de graduación - Proyecto de Emprendimiento Productivo - Proyecto de Innovación - Práctica Laboral Comunitaria
• Perfil de grado', 1, 12, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Traductor e Intérprete de Lengua Extranjera: Inglés', '6°', 1, 'ENGLISH-SPEAKING LITERATURE AND CULTURE IV', '• British culture
• The golden age in the history of England: Elizabeth I, the cultural boom, prominent literary and theatrical figures
• William Shakespeare and other relevant authors; his contribution to the English language; vocabulary created by Shakespeare.
• Analysis of "A Midsummer Night''s Dream" The film A Midsummer Night''s Dream by Michael Hoffman (1999)', 1, 12, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Traductor e Intérprete de Lengua Extranjera: Inglés', '6°', 1, 'WRITING WORKSHOP IV', '• An academic essay
• The play', 2, 12, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Traductor e Intérprete de Lengua Extranjera: Inglés', '6°', 1, 'ENGLISH LANGUAGE AND GRAMMAR IV', '• Article review
• Conditional sentences
• Gerunds and infinitives', 3, 12, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Traductor e Intérprete de Lengua Extranjera: Inglés', '6°', 1, 'PHRASEOLOGY IV', '• Differences between American English and British English Spelling differences between American English and British English
• Pronunciation differences: vowel and consonant phonemes.', 4, 12, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Traductor e Intérprete de Lengua Extranjera: Inglés', '6°', 1, 'CONSECUTIVE INTERPRETATION TECHNIQUES I', '• Introduction to interpretation
• What is Consecutive interpretation
• Note-taking techniques
• Symbols for taking notes', 1, 12, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Traductor e Intérprete de Lengua Extranjera: Inglés', '6°', 2, 'LITERATURA Y CULTURA ANGLOPARLANTE', '• Mujeres en la literatura: siglo XIX
• El papel de mujeres en la sociedad, ciencia y literatura
• Mary Shelley, Jane Austen, las hermana Brontë y otras autoras prominentes: su importancia en la literatura mundial
• Lectura y análisis de Frankenstein
• La película Mary Shelley’s Frankenstein de Kenneth Branagh (1994).', 1, 12, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Traductor e Intérprete de Lengua Extranjera: Inglés', '6°', 2, 'ENGLISH-SPEAKING LITERATURE AND CULTURE V', '• Women in literature: XIX century
• The role of women in society, science and literature
• Mary Shelley, Jane Austen, the Brontë sisters and other prominent authors: their importance in world literature
• Reading and analysis of Frankenstein
• The film Mary Shelley''s Frankenstein by Kenneth Branagh (1994).', 2, 12, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Traductor e Intérprete de Lengua Extranjera: Inglés', '6°', 2, 'WRITING WORKSHOP V', '• Creative writing Biographies', 3, 12, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Traductor e Intérprete de Lengua Extranjera: Inglés', '6°', 2, 'ENGLISH LANGUAGE AND GRAMMAR V', '• The passive voice
• Direct and indirect speech
• Double comparison', 4, 12, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Traductor e Intérprete de Lengua Extranjera: Inglés', '6°', 2, 'PHRASEOLOGY V', '• Classification of phraseological units according to their origin.
• Syntactic classification of phraseological units that are used as nouns, verbs, adjectives, and others.
• Comparative phraseology.', 1, 12, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Traductor e Intérprete de Lengua Extranjera: Inglés', '6°', 2, 'CONSECUTIVE INTERPRETATION TECHNIQUES II', '• How to prepare a consecutive interpretation from English to Spanish Consecutive interpretation of short non- academic videos', 2, 12, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Traductor e Intérprete de Lengua Extranjera: Inglés', '6°', 3, 'ENGLISH-SPEAKING LITERATURE AND CULTURE VI', '• Analysis of The Catcher in the Rye.
• Young people in society: changes throughout history
• Individualism and conformism.
• The evolution of the philosophy of training new generations in the last 100 years
• Peter Weir''s film Dead Poets Society (1989)', 1, 12, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Traductor e Intérprete de Lengua Extranjera: Inglés', '6°', 3, 'WRITING WORKSHOP VI', '• The Biography Literary criticism', 2, 12, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Traductor e Intérprete de Lengua Extranjera: Inglés', '6°', 3, 'ENGLISH LANGUAGE AND GRAMMAR VI', '• Types of sentences
• Parallel structure
• Dependent and independent clauses.
• Regularization of irregular verbs.
• Simplification of spelling.
• Geographic diversification of vocabulary.', 3, 12, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Traductor e Intérprete de Lengua Extranjera: Inglés', '6°', 3, 'CONSECUTIVE INTERPRETATION TECHNIQUES III', '• Interpreter skills Frequent errors in consecutive interpreting Listening exercises and speed-reading exercises', 4, 12, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Traductor e Intérprete de Lengua Extranjera: Inglés', '6°', 3, 'TRANSLATION AND INTERPRETATION WORKSHOP', '• Final work', 1, 12, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Traductor e Intérprete de Lengua Extranjera: Inglés', '6°', 3, 'DEFENSA DE GRADO', '• Ejecución del perfil
• Defensa de grado', 2, 12, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Instrumento Musical: Cuerda', '4°', 1, 'NORMATIVAS DE REGULACIÓN Y CONTROL DE LA CONTAMINACIÓN ACÚSTICA', '• El sonido y sus características
• El ruido Contaminación acústica Normativas de regulación y control de la contaminación acústica', 1, 8, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Instrumento Musical: Cuerda', '4°', 1, 'PRIMEROS AUXILIOS', '• Los primeros auxilios
• Principios básicos y normas de actuación en primeros auxilios
• Reconocimiento de signos vitales y reanimación
• Material y locales de primeros auxilios
• Tipos de riesgos', 2, 8, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Instrumento Musical: Cuerda', '4°', 1, 'LENGUAJE MUSICAL INICIAL I', '• El entorno natural, urbano y social
• Aproximaciones al paisaje sonoro
• La interpretación de canciones del ámbito local, nacional, regional y global', 3, 8, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Instrumento Musical: Cuerda', '4°', 1, 'INSTRUMENTO DE ESPECIALIDAD I', '• Postura instrumental
• Desarrollo del sentido de la pulsación y ritmo
• Creación de fragmentos musicales', 4, 8, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Instrumento Musical: Cuerda', '4°', 2, 'LENGUAJE MUSICAL INICIAL II', '• Exploración de instrumentos de objetos sonoros realizando distintos modos de acción
• El ritmo, la percepción espontánea de diseños melódicos y rítmicos en el espacio
• Ritmo musical
• Lenguaje rítmico', 1, 8, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Instrumento Musical: Cuerda', '4°', 2, 'INSTRUMENTOS DE ESPECIALIDAD II', '• Recursos técnicos de cada instrumento
• Práctica', 2, 8, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Instrumento Musical: Cuerda', '4°', 2, 'PRÁCTICA CORAL', '• Vocalizaciones Nociones básicas de canto Desarrollo de competencias musicales', 3, 8, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Instrumento Musical: Cuerda', '4°', 3, 'LENGUAJE MUSICAL INICIAL III', '• Melodía
• Textura musical
• Forma
• La voz
• Articulación y dinámica', 1, 8, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Instrumento Musical: Cuerda', '4°', 3, 'INSTRUMENTO DE ESPECIALIDAD III', '• Recursos técnicos de cada instrumento
• Práctica', 2, 8, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Instrumento Musical: Cuerda', '4°', 3, 'PRÁCTICA COLECTIVA I', '• Capacidades de ensambles Práctica', 3, 8, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Instrumento Musical: Cuerda', '5°', 1, 'LENGUAJE MUSICAL BÁSICO I', '• Cualidades del sonido: altura, intensidad, duración y timbre
• Cualidades de la música: ritmo, melodía y armonía
• Elementos de la música', 1, 12, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Instrumento Musical: Cuerda', '5°', 1, 'INSTRUMENTO DE ESPECIALIDAD IV', '• Recursos técnicos (de acuerdo al instrumento de la carrera ) Recursos analíticos (de acuerdo al instrumento de la carrera ) Recursos técnicos y mecánicos (de acuerdo al instrumento de la carrera )', 2, 12, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Instrumento Musical: Cuerda', '5°', 1, 'PRÁCTICA COLECTIVA II', '• Capacidades orquestales
• Seguimiento de los gestos del director', 3, 12, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Instrumento Musical: Cuerda', '5°', 2, 'LENGUAJE MUSICAL BÁSICO II', '• Intervalos, alteraciones, escalas, textura, forma, movimiento y matices de expresión
• Pentagrama, notas y claves
• Escritura rítmica', 1, 12, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Instrumento Musical: Cuerda', '5°', 2, 'INSTRUMENTO DE ESPECIALIDAD V', '• Estudios del repertorio de distintos estilos y épocas (de acuerdo al instrumento de la carrera ) Escalas (de acuerdo al instrumento de la carrera ) Trabajo técnico (de acuerdo al instrumento de la carrera )', 2, 12, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Instrumento Musical: Cuerda', '5°', 2, 'PRÁCTICA COLECTIVA III', '• Conocimientos de repertorio universal y nacional
• Cultura orquestal', 3, 12, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Instrumento Musical: Cuerda', '5°', 3, 'LENGUAJE MUSICAL BÁSICO III', '• Figuras rítmicas
• Signos de prolongación
• Signos de expresión
• Signos de repetición', 1, 12, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Instrumento Musical: Cuerda', '5°', 3, 'INSTRUMENTO DE ESPECIALIDAD VI', '• Diferentes articulaciones (de acuerdo al instrumento de la carrera ) Interpretación de obras para el instrumento (de acuerdo al instrumento de la carrera )', 2, 12, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Instrumento Musical: Cuerda', '5°', 3, 'PRÁCTICA COLECTIVA IV', '• Repertorio', 3, 12, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Instrumento Musical: Cuerda', '5°', 3, 'CREATIVIDAD, INNOVACIÓN Y EMPRENDIMIENTO', '• Creatividad e innovación
• Emprendimiento
• Cualidades de un emprendedor
• Estudio de mercado
• Modelo de negocio
• Plan de negocio
• De la idea a la acción', 4, 12, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Instrumento Musical: Cuerda', '5°', 3, 'MODALIDADES DE GRADUACIÓN EN EL BACHILLERATO TÉCNICO HUMANÍSTICO', '• Modalidades de graduación - Proyecto de Emprendimiento Productivo - Proyecto de Innovación - Práctica Laboral Comunitaria - Proyecto Artístico (presentación y/o difusión )
• Perfil de grado', 1, 12, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Instrumento Musical: Cuerda', '6°', 1, 'LENGUAJE MUSICAL INTERMEDIO I', '• Escalas
• Intervalos
• Enarmonía Inversión de intervalos Estructuración de intervalos', 1, 12, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Instrumento Musical: Cuerda', '6°', 1, 'INSTRUMENTO DE ESPECIALIDAD VII', '• Recursos técnicos (de acuerdo al instrumento de la carrera )', 2, 12, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Instrumento Musical: Cuerda', '6°', 1, 'PRÁCTICA DE CONJUNTOS I', '• Capacidades orquestales', 3, 12, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Instrumento Musical: Cuerda', '6°', 1, 'HISTORIA DE LA MÚSICA I', '• Introducción a la historia musical
• La música en la antigüedad
• El canto gregoriano', 4, 12, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Instrumento Musical: Cuerda', '6°', 2, 'LENGUAJE MUSICAL INTERMEDIO II', '• Acordes
• Signos de repetición
• Barra de repetición Construcción de acordes Signos de expresión', 1, 12, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Instrumento Musical: Cuerda', '6°', 2, 'INSTRUMENTO DE ESPECIALIDAD VIII', '• Recursos analíticos (de acuerdo al instrumento de la carrera )', 2, 12, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Instrumento Musical: Cuerda', '6°', 2, 'PRÁCTICA DE CONJUNTOS II', '• Seguimiento de los gestos del director
• Conocimientos de repertorio universal y nacional', 3, 12, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Instrumento Musical: Cuerda', '6°', 2, 'HISTORIA DE LA MÚSICA II', '• La música en el renacimiento
• La música en el barroco musical
• La música en el clasicismo musical
• El periodo del romanticismo musical', 4, 12, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Instrumento Musical: Cuerda', '6°', 2, 'INSTRUMENTO COMPLEMENTARIO', '• Nomenclatura del instrumento Reconocimiento de las notas en el pentagrama', 1, 12, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Instrumento Musical: Cuerda', '6°', 3, 'LENGUAJE MUSICAL INTERMEDIO III', '• Entonación
• Audición
• Lectura coordinada', 1, 12, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Instrumento Musical: Cuerda', '6°', 3, 'INSTRUMENTO DE ESPECIALIDAD IX', '• Recursos técnico mecánicos (de acuerdo al instrumento de la carrera )
• Estudio del repertorio de distintas épocas (de acuerdo al instrumento de la carrera )', 2, 12, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Instrumento Musical: Cuerda', '6°', 3, 'PRÁCTICA DE CONJUNTOS III', '• Cultura orquestal
• Repertorio', 3, 12, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Instrumento Musical: Cuerda', '6°', 3, 'HISTORIA DE LA MÚSICA III', '• La "Nueva Música" y las vanguardias del s. XX
• Sociología de la música en el s. XX La música Latinoamericana La música de protesta La música boliviana', 4, 12, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Instrumento Musical: Cuerda', '6°', 3, 'DEFENSA DE GRADO', '• Ejecución de las modalidades de graduación
• Defensa de grado', 1, 12, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Instrumento Musical: Percusión', '4°', 1, 'NORMATIVAS DE REGULACIÓN Y CONTROL DE LA CONTAMINACIÓN ACÚSTICA', '• El sonido y sus características
• El ruido Contaminación acústica Normativas de regulación y control de la contaminación acústica', 1, 8, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Instrumento Musical: Percusión', '4°', 1, 'PRIMEROS AUXILIOS', '• Los primeros auxilios
• Principios básicos y normas de actuación en primeros auxilios
• Reconocimiento de signos vitales y reanimación
• Material y locales de primeros auxilios
• Tipos de riesgos', 2, 8, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Instrumento Musical: Percusión', '4°', 1, 'LENGUAJE MUSICAL INICIAL I', '• El entorno natural, urbano y social
• Aproximaciones al paisaje sonoro
• La interpretación de canciones del ámbito local, nacional, regional y global', 3, 8, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Instrumento Musical: Percusión', '4°', 1, 'INSTRUMENTO DE ESPECIALIDAD I', '• Postura instrumental
• Desarrollo del sentido de la pulsación y ritmo
• Creación de fragmentos musicales', 4, 8, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Instrumento Musical: Percusión', '4°', 2, 'LENGUAJE MUSICAL INICIAL II', '• Exploración de instrumentos de objetos sonoros realizando distintos modos de acción
• El ritmo, la percepción espontánea de diseños melódicos y rítmicos en el espacio
• Ritmo musical
• Lenguaje rítmico', 1, 8, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Instrumento Musical: Percusión', '4°', 2, 'INSTRUMENTOS DE ESPECIALIDAD II', '• Recursos técnicos de cada instrumento
• Práctica', 2, 8, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Instrumento Musical: Percusión', '4°', 2, 'PRÁCTICA CORAL', '• Vocalizaciones Nociones básicas de canto Desarrollo de competencias musicales', 3, 8, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Instrumento Musical: Percusión', '4°', 3, 'LENGUAJE MUSICAL INICIAL III', '• Melodía
• Textura musical
• Forma
• La voz
• Articulación y dinámica', 1, 8, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Instrumento Musical: Percusión', '4°', 3, 'INSTRUMENTO DE ESPECIALIDAD III', '• Recursos técnicos de cada instrumento
• Práctica', 2, 8, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Instrumento Musical: Percusión', '4°', 3, 'PRÁCTICA COLECTIVA I', '• Capacidades de ensambles Práctica', 3, 8, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Instrumento Musical: Percusión', '5°', 1, 'LENGUAJE MUSICAL BÁSICO I', '• Cualidades del sonido: altura, intensidad, duración y timbre
• Cualidades de la música: ritmo, melodía y armonía
• Elementos de la música', 1, 12, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Instrumento Musical: Percusión', '5°', 1, 'INSTRUMENTO DE ESPECIALIDAD IV', '• Recursos técnicos (de acuerdo al instrumento de la carrera ) Recursos analíticos (de acuerdo al instrumento de la carrera ) Recursos técnicos y mecánicos (de acuerdo al instrumento de la carrera )', 2, 12, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Instrumento Musical: Percusión', '5°', 1, 'PRÁCTICA COLECTIVA II', '• Capacidades orquestales
• Seguimiento de los gestos del director', 3, 12, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Instrumento Musical: Percusión', '5°', 2, 'LENGUAJE MUSICAL BÁSICO II', '• Intervalos, alteraciones, escalas, textura, forma, movimiento y matices de expresión
• Pentagrama, notas y claves
• Escritura rítmica', 1, 12, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Instrumento Musical: Percusión', '5°', 2, 'INSTRUMENTO DE ESPECIALIDAD V', '• Estudios del repertorio de distintos estilos y épocas (de acuerdo al instrumento de la carrera ) Escalas (de acuerdo al instrumento de la carrera ) Trabajo técnico (de acuerdo al instrumento de la carrera )', 2, 12, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Instrumento Musical: Percusión', '5°', 2, 'PRÁCTICA COLECTIVA III', '• Conocimientos de repertorio universal y nacional
• Cultura orquestal', 3, 12, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Instrumento Musical: Percusión', '5°', 3, 'LENGUAJE MUSICAL BÁSICO III', '• Figuras rítmicas
• Signos de prolongación
• Signos de expresión
• Signos de repetición', 1, 12, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Instrumento Musical: Percusión', '5°', 3, 'INSTRUMENTO DE ESPECIALIDAD VI', '• Diferentes articulaciones (de acuerdo al instrumento de la carrera ) Interpretación de obras para el instrumento (de acuerdo al instrumento de la carrera )', 2, 12, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Instrumento Musical: Percusión', '5°', 3, 'PRÁCTICA COLECTIVA IV', '• Repertorio', 3, 12, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Instrumento Musical: Percusión', '5°', 3, 'CREATIVIDAD, INNOVACIÓN Y EMPRENDIMIENTO', '• Creatividad e innovación
• Emprendimiento
• Cualidades de un emprendedor
• Estudio de mercado
• Modelo de negocio
• Plan de negocio
• De la idea a la acción', 4, 12, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Instrumento Musical: Percusión', '5°', 3, 'MODALIDADES DE GRADUACIÓN EN EL BACHILLERATO TÉCNICO HUMANÍSTICO', '• Modalidades de graduación - Proyecto de Emprendimiento Productivo - Proyecto de Innovación - Práctica Laboral Comunitaria - Proyecto Artístico (presentación y/o difusión )
• Perfil de grado', 1, 12, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Instrumento Musical: Percusión', '6°', 1, 'LENGUAJE MUSICAL INTERMEDIO I', '• Escalas
• Intervalos
• Enarmonía Inversión de intervalos Estructuración de intervalos', 1, 12, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Instrumento Musical: Percusión', '6°', 1, 'INSTRUMENTO DE ESPECIALIDAD VII', '• Recursos técnicos (de acuerdo al instrumento de la carrera )', 2, 12, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Instrumento Musical: Percusión', '6°', 1, 'PRÁCTICA DE CONJUNTOS I', '• Capacidades orquestales', 3, 12, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Instrumento Musical: Percusión', '6°', 1, 'HISTORIA DE LA MÚSICA I', '• Introducción a la historia musical
• La música en la antigüedad
• El canto gregoriano', 4, 12, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Instrumento Musical: Percusión', '6°', 2, 'LENGUAJE MUSICAL INTERMEDIO II', '• Acordes
• Signos de repetición
• Barra de repetición Construcción de acordes Signos de expresión', 1, 12, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Instrumento Musical: Percusión', '6°', 2, 'INSTRUMENTO DE ESPECIALIDAD VIII', '• Recursos analíticos (de acuerdo al instrumento de la carrera )', 2, 12, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Instrumento Musical: Percusión', '6°', 2, 'PRÁCTICA DE CONJUNTOS II', '• Seguimiento de los gestos del director
• Conocimientos de repertorio universal y nacional', 3, 12, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Instrumento Musical: Percusión', '6°', 2, 'HISTORIA DE LA MÚSICA II', '• La música en el renacimiento
• La música en el barroco musical
• La música en el clasicismo musical
• El periodo del romanticismo musical', 4, 12, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Instrumento Musical: Percusión', '6°', 2, 'INSTRUMENTO COMPLEMENTARIO', '• Nomenclatura del instrumento Reconocimiento de las notas en el pentagrama', 1, 12, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Instrumento Musical: Percusión', '6°', 3, 'LENGUAJE MUSICAL INTERMEDIO III', '• Entonación
• Audición
• Lectura coordinada', 1, 12, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Instrumento Musical: Percusión', '6°', 3, 'INSTRUMENTO DE ESPECIALIDAD IX', '• Recursos técnico mecánicos (de acuerdo al instrumento de la carrera )
• Estudio del repertorio de distintas épocas (de acuerdo al instrumento de la carrera )', 2, 12, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Instrumento Musical: Percusión', '6°', 3, 'PRÁCTICA DE CONJUNTOS III', '• Cultura orquestal
• Repertorio', 3, 12, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Instrumento Musical: Percusión', '6°', 3, 'HISTORIA DE LA MÚSICA III', '• La "Nueva Música" y las vanguardias del s. XX
• Sociología de la música en el s. XX La música Latinoamericana La música de protesta La música boliviana', 4, 12, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Instrumento Musical: Percusión', '6°', 3, 'DEFENSA DE GRADO', '• Ejecución de las modalidades de graduación
• Defensa de grado', 1, 12, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Instrumento Musical: Viento', '4°', 1, 'NORMATIVAS DE REGULACIÓN Y CONTROL DE LA CONTAMINACIÓN ACÚSTICA', '• El sonido y sus características
• El ruido Contaminación acústica Normativas de regulación y control de la contaminación acústica', 1, 8, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Instrumento Musical: Viento', '4°', 1, 'PRIMEROS AUXILIOS', '• Los primeros auxilios
• Principios básicos y normas de actuación en primeros auxilios
• Reconocimiento de signos vitales y reanimación
• Material y locales de primeros auxilios
• Tipos de riesgos', 2, 8, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Instrumento Musical: Viento', '4°', 1, 'LENGUAJE MUSICAL INICIAL I', '• El entorno natural, urbano y social
• Aproximaciones al paisaje sonoro
• La interpretación de canciones del ámbito local, nacional, regional y global', 3, 8, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Instrumento Musical: Viento', '4°', 1, 'INSTRUMENTO DE ESPECIALIDAD I', '• Postura instrumental
• Desarrollo del sentido de la pulsación y ritmo
• Creación de fragmentos musicales', 4, 8, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Instrumento Musical: Viento', '4°', 2, 'LENGUAJE MUSICAL INICIAL II', '• Exploración de instrumentos de objetos sonoros realizando distintos modos de acción
• El ritmo, la percepción espontánea de diseños melódicos y rítmicos en el espacio
• Ritmo musical
• Lenguaje rítmico', 1, 8, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Instrumento Musical: Viento', '4°', 2, 'INSTRUMENTOS DE ESPECIALIDAD II', '• Recursos técnicos de cada instrumento
• Práctica', 2, 8, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Instrumento Musical: Viento', '4°', 2, 'PRÁCTICA CORAL', '• Vocalizaciones Nociones básicas de canto Desarrollo de competencias musicales', 3, 8, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Instrumento Musical: Viento', '4°', 3, 'LENGUAJE MUSICAL INICIAL III', '• Melodía
• Textura musical
• Forma
• La voz
• Articulación y dinámica', 1, 8, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Instrumento Musical: Viento', '4°', 3, 'INSTRUMENTO DE ESPECIALIDAD III', '• Recursos técnicos de cada instrumento
• Práctica', 2, 8, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Instrumento Musical: Viento', '4°', 3, 'PRÁCTICA COLECTIVA I', '• Capacidades de ensambles Práctica', 3, 8, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Instrumento Musical: Viento', '5°', 1, 'LENGUAJE MUSICAL BÁSICO I', '• Cualidades del sonido: altura, intensidad, duración y timbre
• Cualidades de la música: ritmo, melodía y armonía
• Elementos de la música', 1, 12, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Instrumento Musical: Viento', '5°', 1, 'INSTRUMENTO DE ESPECIALIDAD IV', '• Recursos técnicos (de acuerdo al instrumento de la carrera ) Recursos analíticos (de acuerdo al instrumento de la carrera ) Recursos técnicos y mecánicos (de acuerdo al instrumento de la carrera )', 2, 12, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Instrumento Musical: Viento', '5°', 1, 'PRÁCTICA COLECTIVA II', '• Capacidades orquestales
• Seguimiento de los gestos del director', 3, 12, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Instrumento Musical: Viento', '5°', 2, 'LENGUAJE MUSICAL BÁSICO II', '• Intervalos, alteraciones, escalas, textura, forma, movimiento y matices de expresión
• Pentagrama, notas y claves
• Escritura rítmica', 1, 12, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Instrumento Musical: Viento', '5°', 2, 'INSTRUMENTO DE ESPECIALIDAD V', '• Estudios del repertorio de distintos estilos y épocas (de acuerdo al instrumento de la carrera ) Escalas (de acuerdo al instrumento de la carrera ) Trabajo técnico (de acuerdo al instrumento de la carrera )', 2, 12, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Instrumento Musical: Viento', '5°', 2, 'PRÁCTICA COLECTIVA III', '• Conocimientos de repertorio universal y nacional
• Cultura orquestal', 3, 12, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Instrumento Musical: Viento', '5°', 3, 'LENGUAJE MUSICAL BÁSICO III', '• Figuras rítmicas
• Signos de prolongación
• Signos de expresión
• Signos de repetición', 1, 12, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Instrumento Musical: Viento', '5°', 3, 'INSTRUMENTO DE ESPECIALIDAD VI', '• Diferentes articulaciones (de acuerdo al instrumento de la carrera ) Interpretación de obras para el instrumento (de acuerdo al instrumento de la carrera )', 2, 12, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Instrumento Musical: Viento', '5°', 3, 'PRÁCTICA COLECTIVA IV', '• Repertorio', 3, 12, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Instrumento Musical: Viento', '5°', 3, 'CREATIVIDAD, INNOVACIÓN Y EMPRENDIMIENTO', '• Creatividad e innovación
• Emprendimiento
• Cualidades de un emprendedor
• Estudio de mercado
• Modelo de negocio
• Plan de negocio
• De la idea a la acción', 4, 12, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Instrumento Musical: Viento', '5°', 3, 'MODALIDADES DE GRADUACIÓN EN EL BACHILLERATO TÉCNICO HUMANÍSTICO', '• Modalidades de graduación - Proyecto de Emprendimiento Productivo - Proyecto de Innovación - Práctica Laboral Comunitaria - Proyecto Artístico (presentación y/o difusión )
• Perfil de grado', 1, 12, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Instrumento Musical: Viento', '6°', 1, 'LENGUAJE MUSICAL INTERMEDIO I', '• Escalas
• Intervalos
• Enarmonía Inversión de intervalos Estructuración de intervalos', 1, 12, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Instrumento Musical: Viento', '6°', 1, 'INSTRUMENTO DE ESPECIALIDAD VII', '• Recursos técnicos (de acuerdo al instrumento de la carrera )', 2, 12, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Instrumento Musical: Viento', '6°', 1, 'PRÁCTICA DE CONJUNTOS I', '• Capacidades orquestales', 3, 12, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Instrumento Musical: Viento', '6°', 1, 'HISTORIA DE LA MÚSICA I', '• Introducción a la historia musical
• La música en la antigüedad
• El canto gregoriano', 4, 12, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Instrumento Musical: Viento', '6°', 2, 'LENGUAJE MUSICAL INTERMEDIO II', '• Acordes
• Signos de repetición
• Barra de repetición Construcción de acordes Signos de expresión', 1, 12, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Instrumento Musical: Viento', '6°', 2, 'INSTRUMENTO DE ESPECIALIDAD VIII', '• Recursos analíticos (de acuerdo al instrumento de la carrera )', 2, 12, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Instrumento Musical: Viento', '6°', 2, 'PRÁCTICA DE CONJUNTOS II', '• Seguimiento de los gestos del director
• Conocimientos de repertorio universal y nacional', 3, 12, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Instrumento Musical: Viento', '6°', 2, 'HISTORIA DE LA MÚSICA II', '• La música en el renacimiento
• La música en el barroco musical
• La música en el clasicismo musical
• El periodo del romanticismo musical', 4, 12, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Instrumento Musical: Viento', '6°', 2, 'INSTRUMENTO COMPLEMENTARIO', '• Nomenclatura del instrumento Reconocimiento de las notas en el pentagrama', 1, 12, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Instrumento Musical: Viento', '6°', 3, 'LENGUAJE MUSICAL INTERMEDIO III', '• Entonación
• Audición
• Lectura coordinada', 1, 12, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Instrumento Musical: Viento', '6°', 3, 'INSTRUMENTO DE ESPECIALIDAD IX', '• Recursos técnico mecánicos (de acuerdo al instrumento de la carrera )
• Estudio del repertorio de distintas épocas (de acuerdo al instrumento de la carrera )', 2, 12, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Instrumento Musical: Viento', '6°', 3, 'PRÁCTICA DE CONJUNTOS III', '• Cultura orquestal
• Repertorio', 3, 12, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Instrumento Musical: Viento', '6°', 3, 'HISTORIA DE LA MÚSICA III', '• La "Nueva Música" y las vanguardias del s. XX
• Sociología de la música en el s. XX La música Latinoamericana La música de protesta La música boliviana', 4, 12, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Instrumento Musical: Viento', '6°', 3, 'DEFENSA DE GRADO', '• Ejecución de las modalidades de graduación
• Defensa de grado', 1, 12, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Canto', '4°', 1, 'NORMATIVAS DE REGULACIÓN Y CONTROL DE LA CONTAMINACIÓN ACÚSTICA', '• El sonido y sus características
• El ruido
• Contaminación acústica
• Normativas de regulación y control de la contaminación acústica', 1, 8, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Canto', '4°', 1, 'PRIMEROS AUXILIOS', '• Los primeros auxilios Principios básicos y normas de actuación en primeros auxilios
• Reconocimiento de signos vitales y reanimación
• Material y locales de primeros auxilios
• Tipos de riesgos', 2, 8, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Canto', '4°', 1, 'LENGUAJE MUSICAL I', '• Melodía
• Textura Musical
• Forma
• La Voz
• Articulación y dinámica', 3, 8, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Canto', '4°', 1, 'APRECIACIÓN MUSICAL I', '• La música en la antigüedad
• La música en la edad media
• La música en el barroco', 4, 8, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Canto', '4°', 1, 'CORO ESPECIALIDAD I', '• Técnica de ensayo', 1, 8, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Canto', '4°', 2, 'LENGUAJE MUSICAL II', '• Cualidades del sonido: altura, intensidad, duración y timbre.
• Cualidades de la música: ritmo, melodía y armonía.
• Elementos de la música', 1, 8, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Canto', '4°', 2, 'APRECIACIÓN MUSICAL II', '• La música en el renacimiento
• La música en el periodo clásico La música en el periodo romántico', 2, 8, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Canto', '4°', 2, 'CORO ESPECIALIDAD II', '• Desarrollo de competencias musicales de grupo', 3, 8, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Canto', '4°', 3, 'LENGUAJE MUSICAL III', '• Intervalos, alteraciones, escalas, textura, forma, movimiento y matices de expresión
• Pentagrama, notas y claves
• Escritura Rítmica', 1, 8, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Canto', '4°', 3, 'APRECIACIÓN MUSICAL III', '• Historia de la música boliviana Música y canto autóctona Música y canto folklórica Música y canto criolla', 2, 8, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Canto', '4°', 3, 'INSTRUMENTO COMPLEMENTARIO I', '• Nociones básicas', 3, 8, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Canto', '4°', 3, 'CORO ESPECIALIDAD III', '• Análisis Repertorio', 4, 8, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Canto', '5°', 1, 'CANTO LÍRICO I', '• Técnica de canto lírico
• Fisiología y anatomía del aparato fonador', 1, 12, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Canto', '5°', 1, 'CORO ESPECIALIZADO IV', '• Técnica
• Práctica', 2, 12, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Canto', '5°', 1, 'IDIOMA Y FONÉTICA I', '• Fonética generales
• Práctica', 3, 12, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Canto', '5°', 1, 'ARMONÍA I', '• Enlaces ,sintaxis y movimientos armónicos I', 4, 12, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Canto', '5°', 1, 'LENGUAJE MUSICAL IV', '• Entonación
• Práctica', 1, 12, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Canto', '5°', 1, 'APRECIACIÓN MUSICAL IV', '• Conceptos de música
• Parámetros musicales y acústicos', 2, 12, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Canto', '5°', 1, 'INSTRUMENTO COMPLEMENTARIO II', '• Técnica básica I
• Lectura a primera vista', 3, 12, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Canto', '5°', 2, 'CANTO LÍRICO II', '• Vocalización
• Practica', 1, 12, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Canto', '5°', 2, 'CORO ESPECIALIZADO V', '• Desarrollo de competencias
• Práctica', 2, 12, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Canto', '5°', 2, 'IDIOMA Y FONÉTICA II', '• Fonética del italiano y del inglés
• Práctica', 3, 12, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Canto', '5°', 2, 'ARMONÍA II', '• Enlaces ,sintaxis y movimientos armónicos II', 4, 12, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Canto', '5°', 2, 'LENGUAJE MUSICAL V', '• Audición', 1, 12, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Canto', '5°', 2, 'APRECIACIÓN MUSICAL V', '• Géneros musicales
• Familia de instrumentos
• El discurso musical', 2, 12, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Canto', '5°', 2, 'INSTRUMENTO COMPLEMENTARIO III', '• Repertorio
• Presentaciones', 3, 12, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Canto', '5°', 3, 'CANTO LÍRICO III', '• Interpretación
• Repertorio', 1, 12, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Canto', '5°', 3, 'CORO ESPECIALIZADO VI', '• Análisis
• Repertorio
• Práctica', 2, 12, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Canto', '5°', 3, 'IDIOMA Y FONÉTICA III', '• Fonéticas del alemán y francés
• Reglas elementales idiomáticas y lectura de textos', 3, 12, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Canto', '5°', 3, 'ARMONÍA III', '• Armonía alterada Modulación
• Práctica', 4, 12, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Canto', '5°', 3, 'LENGUAJE MUSICAL VI', '• Lectura coordinada', 1, 12, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Canto', '5°', 3, 'CREATIVIDAD, INNOVACIÓN Y EMPRENDEDURISMO', '• Creatividad e innovación
• Emprendimiento
• Cualidades de un emprendedor
• Estudio de mercado
• Modelo de negocio
• Plan de negocio
• De la idea a la acción', 2, 12, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Canto', '5°', 3, 'MODALIDADES DE GRADUACIÓN EN EL BACHILLERATO TÉCNICO HUMANÍSTICO', '• Modalidades de graduación - Proyecto de Emprendimiento Productivo - Proyecto de Innovación - Práctica Laboral Comunitaria - Proyecto Artístico (presentación y/o difusión)
• Perfil de grado', 3, 12, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Canto', '6°', 1, 'CANTO LÍRICO IV', '• Técnicas de canto lírico
• Fisiología y anatomía del aparato fonador', 1, 12, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Canto', '6°', 1, 'EXPRESIÓN CORPORAL I', '• Dimensión corporal
• Dimensión espacial', 2, 12, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Canto', '6°', 2, 'CANTO LÍRICO V', '• Vocalización
• Interprete', 1, 12, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Canto', '6°', 2, 'EXPRESIÓN CORPORAL II', '• Dimensión temporal
• Trabajo de energía', 2, 12, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Canto', '6°', 3, 'CANTO LÍRICO VI', '• Repertorio
• Práctica', 1, 12, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Canto', '6°', 3, 'EXPRESIÓN CORPORAL III', '• Cualidades del movimiento
• Aplicación', 2, 12, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Teatro', '4°', 1, 'NORMATIVAS DE REGULACIÓN Y CONTROL DE LA CONTAMINACIÓN ACÚSTICA', '• El sonido y sus características
• El ruido
• Contaminación acústica
• Normativas de regulación y control de la contaminación acústica', 1, 8, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Teatro', '4°', 1, 'PRIMEROS AUXILIOS', '• Los primeros auxilios
• Principios básicos y normas de actuación en primeros auxilios
• Reconocimiento de signos vitales y reanimación
• Material y locales de primeros auxilios
• Tipos de riesgos', 2, 8, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Teatro', '4°', 1, 'ACTUACIÓN I', '• Los 5 elementos básicos de la actuación (juego dramático, memoria activa, emotiva y sensorial)
• Práctica', 3, 8, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Teatro', '4°', 1, 'EXPRESIÓN CORPORAL Y DANZA I', '• Acondicionamiento físico
• Conciencia corporal y espacial', 4, 8, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Teatro', '4°', 1, 'MÚSICA Y EDUCACIÓN VOCAL I', '• Trabajo de respiración (sonido, respiración y cuerdas vocales)', 1, 8, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Teatro', '4°', 2, 'ACTUACIÓN II', '• El dónde y el entorno (espacio escénico, temporalidad y la relación con el personaje)', 1, 8, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Teatro', '4°', 2, 'EXPRESIÓN CORPORAL Y DANZA II', '• Desplazamiento en el escenario
• Equilibrio y energía', 2, 8, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Teatro', '4°', 2, 'MÚSICA Y EDUCACIÓN VOCAL II', '• Proyección de voz (resonadores)', 3, 8, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Teatro', '4°', 2, 'ESTILOS Y GÉNEROS TEATRALES I', '• Tragedia y comedia (Grecia)', 4, 8, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Teatro', '4°', 2, 'HISTORIA DEL TEATRO I', '• Teatro en la edad antigua Teatro prehispánico Teatro medieval
• Teatro oriental (Japón y China)', 1, 8, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Teatro', '4°', 3, 'ACTUACIÓN III', '• El protagonista y el antagonista Construcción del personaje (fotografía teatral, secuencialización y pictorización)', 1, 8, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Teatro', '4°', 3, 'EXPRESIÓN CORPORAL Y DANZA III', '• Trabajo de piso (movimientos de exploración en el piso)', 2, 8, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Teatro', '4°', 3, 'MÚSICA Y EDUCACIÓN VOCAL III', '• Modulación
• Introducción al canto', 3, 8, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Teatro', '4°', 3, 'ESTILOS Y GÉNEROS TEATRALES II', '• Tragedia y comedia (Roma)', 4, 8, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Teatro', '4°', 3, 'HISTORIA DEL TEATRO II', '• Teatro oriental (India)
• Teatro del renacimiento
• Teatro colonial
• Siglo del oro español
• Teatro republicano', 1, 8, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Teatro', '5°', 1, 'ACTUACIÓN IV', '• Acciones y textos
• Práctica', 1, 12, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Teatro', '5°', 1, 'EXPRESIÓN CORPORAL Y DANZA IV', '• Preparación física
• Práctica', 2, 12, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Teatro', '5°', 1, 'MÚSICA Y EDUCACIÓN VOCAL IV', '• Técnicas básicas de manejo de voz
• Práctica', 3, 12, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Teatro', '5°', 1, 'ESCENOTECNIA I', '• Estructura del escenario (división del escenario) Práctica', 4, 12, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Teatro', '5°', 1, 'NARRACIÓN ORAL I', '• Tradición oral (cuentos, mitos y leyendas)', 1, 12, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Teatro', '5°', 2, 'ACTUACIÓN V', '• Transposiciones poéticas (del personaje, del objetivo y del lugar)', 1, 12, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Teatro', '5°', 2, 'EXPRESIÓN CORPORAL Y DANZA V', '• Niveles del espacio escénico y noción de composición
• Ritmo y movimiento', 2, 12, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Teatro', '5°', 2, 'MÚSICA Y EDUCACIÓN VOCAL V', '• Canto y expresión teatral (fraseo)
• Práctica', 3, 12, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Teatro', '5°', 2, 'ESCENOTECNIA II', '• Luces y sonido (manejo e instalación Práctica', 4, 12, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Teatro', '5°', 2, 'NARRACIÓN ORAL II', '• Técnicas para contar cuentos', 1, 12, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Teatro', '5°', 3, 'ACTUACIÓN VI', '• El juego teatral
• Práctica', 1, 12, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Teatro', '5°', 3, 'EXPRESIÓN CORPORAL Y DANZA VI', '• Ejercicios de caracterización corporal (movimientos armónico y dinámico)', 2, 12, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Teatro', '5°', 3, 'MÚSICA Y EDUCACIÓN VOCAL VI', '• Rítmica y percusión
• Práctica', 3, 12, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Teatro', '5°', 3, 'NARRACIÓN ORAL III', '• Cuento literario Cuenta cuentos', 4, 12, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Teatro', '5°', 3, 'GÉNEROS ALTERNATIVOS', '• Construcción y manipulación de títeres', 1, 12, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Teatro', '5°', 3, 'CREATIVIDAD, INNOVACIÓN Y EMPRENDIMIENTO', '• Creatividad e innovación
• Emprendimiento
• Cualidades de un emprendedor
• Estudio de mercado
• Modelo de negocio
• Plan de negocio
• De la idea a la acción', 2, 12, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Teatro', '5°', 3, 'MODALIDADES DE GRADUACIÓN EN EL BACHILLERATO TÉCNICO HUMANÍSTICO', '• Modalidades de graduación - Proyecto de Emprendimiento Productivo - Proyecto de Innovación - Práctica Laboral Comunitaria - Proyecto Artístico (presentación y/o difusión) Perfil de grado', 3, 12, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Teatro', '6°', 1, 'ACTUACIÓN VII', '• Análisis del texto dramático
• La improvisación', 1, 12, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Teatro', '6°', 1, 'EXPRESIÓN CORPORAL Y DANZA VII', '• Introducción a la danza clásica
• Práctica', 2, 12, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Teatro', '6°', 1, 'MÚSICA Y EDUCACIÓN VOCAL VII', '• Canto y expresión vocal
• Iniciación al solfeo', 3, 12, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Teatro', '6°', 1, 'ESTILOS Y GÉNEROS TEATRALES I', '• Entremeses
• Sátira', 4, 12, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Teatro', '6°', 1, 'ESCENOTECNIA VII', '• Maquillaje Vestuario (historia y diseño)', 1, 12, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Teatro', '6°', 2, 'ACTUACIÓN VIII', '• Creación colectiva
• Hecho teatral', 1, 12, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Teatro', '6°', 2, 'EXPRESIÓN CORPORAL Y DANZA VIII', '• Ritmo e interpretación creativa
• Práctica', 2, 12, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Teatro', '6°', 2, 'MÚSICA Y EDUCACIÓN VOCAL VIII', '• Apreciación musical
• Canto y teatralización', 3, 12, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Teatro', '6°', 2, 'ESTILOS Y GÉNEROS TEATRALES II', '• Farsa
• Comedia del arte Escuelas teatrales', 4, 12, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Teatro', '6°', 2, 'ESCENOTECNIA VIII', '• Utilería y escenografía Montaje y composición escénica', 1, 12, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Teatro', '6°', 2, 'ESCRITURA CREATIVA Y GRAMÁTICA', '• Escritura creativa
• Gramática', 2, 12, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Teatro', '6°', 3, 'ACTUACIÓN IX', '• Introducción a la puesta en escena', 1, 12, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Teatro', '6°', 3, 'EXPRESIÓN CORPORAL Y DANZA IX', '• Introducción a la danza contemporánea
• Práctica', 2, 12, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Teatro', '6°', 3, 'MÚSICA Y EDUCACIÓN VOCAL IX', '• Solfeo
• Práctica', 3, 12, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Teatro', '6°', 3, 'TALLER DE INVESTIGACIÓN DEL TEATRO BOLIVIANO', '• Teatro boliviano
• Interpretaciones teatrales', 4, 12, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Teatro', '6°', 3, 'DRAMATURGIA', '• Elementos y característica La analogía teatral Noción del drama Progresión dramática
• Diálogo', 1, 12, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Teatro', '6°', 3, 'DIRECCIÓN TEATRAL', '• Planificación y creación de espectáculos', 2, 12, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Teatro', '6°', 3, 'DEFENSA DE GRADO', '• Ejecución de las modalidades de graduación
• Defensa de grado', 3, 12, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Danza Folklórica', '4°', 1, 'NORMATIVAS DE REGULACIÓN Y CONTROL DE LA CONTAMINACIÓN ACÚSTICA', '• El sonido y sus características El ruido Contaminación acústica Normativas de Regulación y control de la contaminación acústica', 1, 8, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Danza Folklórica', '4°', 1, 'PRIMEROS AUXILIOS', '• Los primeros auxilios
• Principios básicos y normas de actuación en primeros auxilios
• Reconocimiento de signos vitales y reanimación
• Material y locales de primeros auxilios
• Tipos de riesgos', 2, 8, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Danza Folklórica', '4°', 1, 'TÉCNICA CLÁSICA I', '• Ejercicios en barra y de desplazamiento
• Secuencias y repertorio', 3, 8, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Danza Folklórica', '4°', 1, 'TÉCNICA MODERNA CONTEMPORÁNEA I', '• Elementos básicos de la danza contemporánea
• Ejercicios en piso, centro y de desplazamiento', 4, 8, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Danza Folklórica', '4°', 1, 'IMPROVISACIÓN I', '• Exploración y desarrollo
• Técnicas Individuales
• Técnicas grupales', 1, 8, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Danza Folklórica', '4°', 1, 'DANZA FOLKLÓRICA I', '• Teoría de la danza folklórica y su clasificación
• Danzas autóctonas, tradicionales y folklóricas', 2, 8, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Danza Folklórica', '4°', 2, 'TÉCNICA CLÁSICA II', '• Ejercicios en barra, centro y de desplazamiento
• Secuencias y repertorio
• Puntas básico', 1, 8, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Danza Folklórica', '4°', 2, 'TÉCNICA MODERNA CONTEMPORÁNEA II', '• Elementos básicos de la danza contemporánea
• Ejercicios en piso, centro y de desplazamiento', 2, 8, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Danza Folklórica', '4°', 2, 'IMPROVISACIÓN II', '• Exploración y desarrollo Técnicas Individuales', 3, 8, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Danza Folklórica', '4°', 2, 'DANZA FOLKLÓRICA II', '• Fiesta y rituales en la cultura amazónica y tierras bajas
• Danzas autóctonas, tradicionales y folklóricas', 4, 8, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Danza Folklórica', '4°', 3, 'TÉCNICA CLÁSICA III', '• Ejercicios en barra, centro y de desplazamiento
• Secuencias y repertorio
• Puntas', 1, 8, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Danza Folklórica', '4°', 3, 'TÉCNICA MODERNA CONTEMPORÁNEA III', '• Elementos básicos de la danza contemporánea
• Ejercicios en piso, centro y de desplazamiento', 2, 8, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Danza Folklórica', '4°', 3, 'IMPROVISACIÓN III', '• Exploración y desarrollo Técnicas Individuales Técnicas grupales', 3, 8, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Danza Folklórica', '4°', 3, 'DANZA FOLKLÓRICA III', '• Movimiento
• Ritmo
• Expresión corporal
• Espacio', 4, 8, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Danza Folklórica', '5°', 1, 'PRÁCTICA DE LA DANZA FOLKLÓRICA BOLIVIANA I', '• Ritmos y coordinación
• Expresividad del movimiento
• Análisis e Interpretación
• Actividad física', 1, 12, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Danza Folklórica', '5°', 1, 'IMPROVISACIÓN IV', '• Exploración y desarrollo
• Técnicas Individuales
• Técnicas grupales', 2, 12, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Danza Folklórica', '5°', 1, 'HISTORIA DEL ARTE', '• Arte universal Arte latinoamericano Arte boliviano', 3, 12, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Danza Folklórica', '5°', 1, 'MÚSICA I', '• Ritmo: estructura rítmica, compases simples y compuestos', 4, 12, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Danza Folklórica', '5°', 1, 'ANATOMÍA APLICADA I', '• Conocimientos teóricos del cuerpo humano en los en los sistemas que intervienen en el movimiento corporal', 1, 12, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Danza Folklórica', '5°', 2, 'PRÁCTICA DE LA DANZA FOLKLÓRICA BOLIVIANA II', '• Ritmos y coordinación
• Expresividad del movimiento
• Análisis e Interpretación
• Actividad física', 1, 12, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Danza Folklórica', '5°', 2, 'IMPROVISACIÓN V', '• Exploración y desarrollo
• Técnicas Individuales
• Técnicas grupales', 2, 12, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Danza Folklórica', '5°', 2, 'MÚSICA II', '• Melodía: alturas, intervalos y escalas', 3, 12, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Danza Folklórica', '5°', 2, 'HISTORIA DE LA DANZA I', '• Orígenes de la danza
• Danza en la antigüedad
• La edad media
• El renacimiento
• el romanticismo', 4, 12, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Danza Folklórica', '5°', 2, 'ANATOMÍA APLICADA II', '• Aplicación práctica', 1, 12, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Danza Folklórica', '5°', 3, 'PRÁCTICA DE LA DANZA FOLKLÓRICA BOLIVIANA III', '• Ritmos y coordinación
• Expresividad del movimiento
• Análisis e interpretación
• Actividad física', 1, 12, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Danza Folklórica', '5°', 3, 'IMPROVISACIÓN VI', '• Exploración y desarrollo
• Técnicas Individuales
• Técnicas grupales', 2, 12, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Danza Folklórica', '5°', 3, 'MÚSICA III', '• Armonía: tonalidades y acordes', 3, 12, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Danza Folklórica', '5°', 3, 'HISTORIA DE LA DANZA II', '• El clasicismo
• Siglo XX
• La danza moderna
• La danza contemporánea', 4, 12, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Danza Folklórica', '5°', 3, 'ANATOMÍA APLICADA III', '• Análisis de la biomecánica del movimiento que interviene en la técnica de danza', 1, 12, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Danza Folklórica', '5°', 3, 'CREATIVIDAD, INNOVACIÓN Y EMPRENDIMIENTO', '• Creatividad e innovación
• Emprendimiento
• Producción artística
• Promoción artística
• De la idea a la acción', 2, 12, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Danza Folklórica', '5°', 3, 'MODALIDADES DE GRADUACIÓN EN EL BACHILLERATO TÉCNICO HUMANÍSTICO', '• Modalidades de graduación - Proyecto de Emprendimiento Productivo - Proyecto de Innovación - Práctica Laboral Comunitaria - Proyecto Artístico
• Perfil de grado', 3, 12, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Danza Folklórica', '6°', 1, 'PRÁCTICA DE LA DANZA FOLKLÓRICA BOLIVIANA IV', '• Ritmos y coordinación
• Expresividad del movimiento Análisis e interpretación Actividad física', 1, 12, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Danza Folklórica', '6°', 1, 'IMPROVISACIÓN VII', '• Exploración y desarrollo
• Técnicas Individuales
• Técnicas grupales', 2, 12, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Danza Folklórica', '6°', 1, 'ARTE TEATRAL I', '• Interpretación teatral', 3, 12, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Danza Folklórica', '6°', 1, 'FOLKLORE I', '• Concepto
• Elementos folklóricos
• Características del folklore
• Epistemología de la folklorología
• La problemática del arte folklórico Escanea el QR para ingresar a los', 4, 12, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Danza Folklórica', '6°', 1, 'DOCUMENTOS CURRICULARES DEL SISTEMA EDUCATIVO PLURINACIONAL 2023', '• www.minedu.gob.bo @minedubol @minedubol @minedu_bol Ministerio MinEduBol informacion@minedu.gob.bo (591) 71550970 @minedu_bolivia Av. Arce No. - Teléfonos : (591 - 2) La Paz', 1, 12, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Danza Folklórica', '6°', 2, 'PRÁCTICA DE LA DANZA FOLKLÓRICA BOLIVIANA V', '• Ritmos y coordinación
• Expresividad del movimiento Análisis e interpretación Actividad física', 1, 12, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Danza Folklórica', '6°', 2, 'IMPROVISACIÓN VIII', '• Exploración y desarrollo
• Técnicas individuales
• Técnicas grupales', 2, 12, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Danza Folklórica', '6°', 2, 'ARTE TEATRAL II', '• Teatro Griego y romano
• Teatro del renacimiento', 3, 12, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Danza Folklórica', '6°', 2, 'FOLKLORE II', '• Teoría del folklore
• Etnografía
• El folklore latinoamericano
• El folklore boliviano de Educación - Bolivia', 4, 12, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Danza Folklórica', '6°', 3, 'PRÁCTICA DE LA DANZA FOLKLÓRICA BOLIVIANA VI', '• Ritmos y coordinación
• Expresividad del movimiento Análisis e interpretación Actividad física', 1, 12, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Danza Folklórica', '6°', 3, 'IMPROVISACIÓN IX', '• Exploración y desarrollo
• Técnicas individuales
• Técnicas grupales', 2, 12, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Danza Folklórica', '6°', 3, 'ARTE TEATRAL III', '• Teatro el siglo del renacimiento
• Teatro del siglo XVI, XVII y XVII
• Técnicas teatrales', 3, 12, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Danza Folklórica', '6°', 3, 'ANTROPOLOGÍA DE LA DANZA', '• Movimiento, cuerpo, sociedad y cultura
• Primeros movimientos de la antropología de la danza
• Perspectiva sistémica en la antropología de la danza', 4, 12, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)'),
  ('BTH', 'Danza Folklórica', '6°', 3, 'DEFENSA DE GRADO', '• Ejecución de las modalidades de graduación
• Defensa de grado - Oficial - 71530671 - - Casilla de correo :', 1, 12, 'Planes y Programas del Bachillerato Tecnico Humanistico 2023 (RM 1040/2022)')
) AS v(nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida,
       periodos_sugeridos, notas)
WHERE NOT EXISTS (
  SELECT 1 FROM public.cat_contenidos c
   WHERE c.nivel = v.nivel AND c.area = v.area AND c.grado = v.grado
     AND c.titulo = v.titulo);
