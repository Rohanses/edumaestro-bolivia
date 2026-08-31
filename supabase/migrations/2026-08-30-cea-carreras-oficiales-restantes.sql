-- Las 17 carreras técnicas de CEA que faltaban, y los módulos sueltos de las 3
-- que ya estaban.
--
-- El catálogo cubría 3 carreras técnicas. Los Planes y Programas de Educación
-- Técnica EPJA 2023 desarrollan 20: faltaban Agropecuaria, Belleza Integral,
-- Construcción Civil, Electricidad, Electromecánica, Electrónica, Entrenador de
-- Prácticas Deportivas, Fruticultura, Mecánica Industrial, Medicina Tradicional,
-- Parvularia, Secretariado, Sistemas Informáticos, Tecnología de la Información
-- Digital, Textil y Confección, Turismo y Viticultura y Enología.
--
-- La norma fija 20 módulos por carrera, 5 por semestre, y eso es lo que trae el
-- documento en 19 de las 20 —la excepción es Gastronomía, donde el PDF salta del
-- módulo XII al XIV y Técnico Medio I se queda con cuatro: es un salto del
-- documento, no de la extracción, y por eso no se inventa el que falta—.
--
-- Idempotente: reejecutarlo no duplica nada. Entra también lo que les faltaba a
-- Contaduría General (tenía 19 de 20) y a Mecánica Automotriz (18 de 20).
INSERT INTO public.cat_contenidos
  (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida,
   periodos_sugeridos, notas)
SELECT v.*
FROM (VALUES
  ('CEA', 'Agropecuaria', 'Técnico Básico', 1, 'MATEMÁTICA Y ESTADÍSTICA APLICADA', '• 1. REGLA DE TRES EN LA AGRICULTURA
• 1.1. Problemas de aplicación de la regla de tres simple, inversa y compuesta en agricultura.
• 1.2. Problemas de aplicación de la regla de tres simple, inversa y compuesta en ganadería.
• 1.3. Aplicación de las reglas de tres en procesos de transformación de alimentos.
• 2. SISTEMAS DE ECUACIONES
• 2.1. Formas de las ecuaciones lineales y su uso en la agropecuaria.
• 2.2. Cálculo de raciones balanceadas usando sistemas de ecuaciones lineales.
• 2.3. Aplicación de los sistemas de ecuaciones en la producción agropecuaria.
• 3. FUNCIONES Y MODELACIÓN MATEMÁTICA CON AYUDA DE SOFTWARE, GEOGEBRA Y OTROS
• 3.1. Introducción.
• 3.2. Tipos de funciones existentes en la naturaleza.
• 3.3. Representación gráfica de modelos matemáticos mediante Software .
• 4. TRIGONOMETRÍA, Y CÁLCULO DE ÁREAS Y VOLÚMENES
• 4.1. Cálculo de áreas mediante trigonometría plana.
• 4.2. Replanteo, estacado de superficies regulares en el terreno mediante el triángulo rectángulo.
• 4.3. Cálculo de volúmenes usados en la producción agropecuaria.
• 4.4. Cálculo de áreas de instalaciones agropecuarias.
• 5. LA ESTADÍSTICA
• 5.1. Introducción a la obtención de datos para hallar.
• 5.2. Definiciones de estadística.
• 5.3. Parámetros.
• 5.4. Organización de datos.
• 5.5. Variables.
• 5.6. Tablas estadísticas.
• 5.7. Representaciones gráficas de distribución de frecuencias mediante EXCEL.
• 6. DISTRIBUCIÓN MUESTRAL Y POBLACIONAL
• 6.1. Distribución binomial.
• 6.2. Distribución normal.
• 6.3. Muestreo probabilístico.
• 6.4. Distribución de muestras.
• 7. ANÁLISIS ESTADÍSTICO
• 7.1. Definiciones.
• 7.2. Tipos de hipótesis.
• 7.3. Distribución de “T”.
• 7.4. Grados de libertad.
• 7.5. Distribución de medias.
• 7.6. Distribución de Ji cuadrado.
• 7.7. Distribución de “F”.
• 7.8. Varianza y desviación típica.
• 7.9. Propiedades de la varianza.
• 7.10. Análisis de correlación y su aplicación.
• 7.11. Análisis de regresión y su aplicación.', 1, 25, 'Planes y Programas de Educacion Tecnica EPJA 2023 (RM 1040/2022)'),
  ('CEA', 'Agropecuaria', 'Técnico Básico', 1, 'QUÍMICA APLICADA-RECURSOS RENOVABLES', '• 1. INTRODUCCIÓN A LA QUÍMICA
• 1.1. Importancia.
• 1.2. Elementos y compuestos en la naturaleza.
• 1.3. Densidad absoluta y relativa.
• 1.4. Diversas escalas de temperatura usadas en agropecuaria y conversiones.
• 2. EQUIPOS Y MATERIALES PARA LOS PROCEDIMIENTOS QUÍMICOS
• 2.1. Equipos y materiales de laboratorio.
• 2.2. Protocolos de laboratorio.
• 2.3. Técnicas de laboratorio.
• 2.4. Registro e interpretación de datos de laboratorio.
• 3. REACCIONES QUÍMICAS
• 3.1. Leyes fundamentales de la química.
• 3.2. Reacciones químicas.
• 3.3. Tipos de reacciones químicas.
• 3.4. Reacciones de oxidación -reducción.
• 3.5. Igualación de ecuaciones (método del tanteo, redox, ión electrón).
• 3.6. Ley general de los gases.
• 4. ESTEQUIOMETRÍA
• 4.1. Definición.
• 4.2. Cálculos.
• 4.3. Estequiometría de las reacciones químicas.
• 4.4. Relación peso-peso, peso volúmen, volúmen - volúmen.
• 5. SOLUCIONES
• 5.1. Definiciones.
• 5.2. Composición de una solución.
• 5.3. Tipos de solución: diluidas, concentradas y sobresaturadas usadas en agropecuaria.
• 5.4. Expresiones de las concentraciones de soluciones en unidades químicas: molaridad, modalidad y normalidad.
• 6. QUÍMICA ORGÁNICA
• 6.1. Definición e importancia.
• 6.2. Composición de los compuestos orgánicos.
• 6.3. División de los compuestos orgánicos: serie cíclica y acíclica.
• 7. BIOQUÍMICA
• 7.1. Biomoléculas y células.
• 7.2. Agentes que intervienen en el metabolismo (enzimas, vitaminas y hormonas).
• 7.3. Metabolismo de las principales biomoléculas.
• 7.4. La fotosíntesis.
• 7.5. Metabolismo de lípidos.
• 7.6. Obtención de bioles y bioabonos.
• 8. RECURSOS RENOVABLES
• 8.1. Introducción.
• 8.2. Comparación entre recursos renovables y no renovables en la agropecuaria.
• 8.3. Identificación y beneficio de los recursos renovables en Agropecuaria.
• 8.4. Manejo sostenible de los recursos renovables.
• 8.5. Aplicación práctica sobre emprendimientos con recursos renovables.', 2, 25, 'Planes y Programas de Educacion Tecnica EPJA 2023 (RM 1040/2022)'),
  ('CEA', 'Agropecuaria', 'Técnico Básico', 2, 'ANATOMÍA Y FISIOLOGÍA ANIMAL-I', '• 1. FUNCIONAMIENTO DE LOS ÓRGANOS EN LAS DIFERENTES ESPECIES ANIMALES
• 1.1. Definiciones generales.
• 1.1.1. Anatomía.
• 1.1.2. Fisiología.
• 1.1.3. Tejido.
• 1.1.4. Órgano.
• 1.1.5. Aparato.
• 1.1.6. Sistema.
• 1.2. Términos topográficos.
• 2. OSTEOLOGÍA
• 2.1. Definición e importancia.
• 2.2. Composición y clasificación de los huesos.
• 2.3. Fisiología de los huesos.
• 2.4. Ubicación de los huesos y clasificación del esqueleto.
• 2.5. Osteología de las aves.
• 2.6. Vocabulario usado en anatomía y fisiología animal.
• 2.7. Osteología de los animales domésticos.
• 3. ARTROLOGÍA
• 3.1. Clasificación de las articulaciones.
• 3.2. Estructura de las articulaciones.
• 3.3. Fisiología de las articulaciones.
• 4. MIOLOGÍA
• 4.1. Clasificación de los músculos.
• 4.2. Fisiología del tejido muscular.
• 4.3. Masas musculares de mayor importancia.
• 4.4. Ubicación y denominación de las masas musculares en el ámbito comercial.
• 5. SISTEMA NERVIOSO
• 5.1. División del sistema nervioso.
• 5.2. El cerebro, cerebelo y médula espinal.
• 5.3. Fisiología.
• 5.4. El sistema nervioso simpático y parasimpático.
• 6. SISTEMA ENDOCRINO
• 6.1. Definiciones generales.
• 6.1.1. Glándulas.
• 6.1.2. Hormonas.
• 6.2. Clasificación de las glándulas.
• 6.2.1. Glándulas exocrinas.
• 6.3. Glándulas que conforman el sistema endocrino (hipotálamo, hipófisis, glándula tiroides, glándula paratiroides, glándulas adrenales y mixtas).
• 6.4. Clasificación y función de las hormonas.', 3, 25, 'Planes y Programas de Educacion Tecnica EPJA 2023 (RM 1040/2022)'),
  ('CEA', 'Agropecuaria', 'Técnico Básico', 2, 'BOTÁNICA Y FISIOLOGÍA VEGETAL', '• 1. CÉLULA VEGETAL
• 1.1. Morfología y diferencia entre una célula vegetal y animal.
• 1.2. Funciones esenciales de la célula.
• 1.3. Mitosis y meiosis en plantas y animales.
• 2. TEJIDO VEGETAL
• 2.1. Partes del tejido.
• 2.2. Tejido meristemático.
• 2.3. Tejidos de protección.
• 2.4. Tejidos de sostén.
• 2.5. Tejidos de elaboración.
• 2.6. Tejidos de conducción.
• 3. ORGANOGRAFÍA VEGETAL
• 3.1. Estructura del cormo típico.
• 3.2. Morfología y organografía vegetal.
• 3.3. La raíz.
• 3.4. El tallo.
• 3.5. La hoja.
• 3.6. La flor.
• 3.7. El fruto.
• 3.8. La semilla.
• 3.9. Germinación.
• 4. CLASIFICACIÓN DE PLANTAS AGRÍCOLAS Y COMERCIALES
• 4.1. Taxonomía de las plantas de uso agrícola.
• 4.2. Claves taxonómicas.
• 4.3. División de las fanerógamas.
• 4.4. Jerarquías taxonómicas.
• 4.5. Estudios de los géneros y especies.
• 4.6. Introducción a la fisiología vegetal.
• 4.5.1. Cultivos anuales.
• 4.6.2. Especies frutales.
• 4.6.3. Especies forestales.
• 4.6.4. Especies forrajeras.
• 4.6.5. Registro de datos.
• 5. METABOLISMO HÍDRICO EN PLANTAS CULTIVADAS
• 5.1. Función de la raíz y la región de absorción.
• 5.2. Mecanismos de absorción de agua en la planta.
• 5.3. Factores que influyen en la absorción de agua.
• 5.4. Mecanismos de conducción de agua en las plantas.
• 5.5. Dirección del movimiento del agua.
• 5.6. Formas de pérdida de agua en las plantas.
• 5.7. Mecanismo estomático.
• 5.8. Registro de datos.
• 6. FOTOSÍNTESIS TRANSPIRACIÓN Y RESPIRACIÓN
• 6.1. Definiciones.
• 6.2. Mecanismos de la fotosíntesis.
• 6.3. Factores que influyen en la intensidad de la fotosíntesis.
• 6.4. Respiración aeróbica y anaeróbica.
• 6.5. Factores que afectan la velocidad de la respiración.
• 6.6. Registro de datos.
• 7. ASPECTOS GENERALES DE PROPAGACIÓN VEGETAL
• 7.1. Propagación sexual y asexual ventajas y desventajas.
• 7.2. Práctica.
• 7.3. Multiplicación por injerto.
• 7.4. Multiplicación por gajos o esquejes.
• 7.5. Multiplicación por acodo.
• 7.6. Reproducción por semillas.
• 7.7. Registro de datos.
• 8. HORMONAS VEGETALES
• 8.1. Definición.
• 8.2. Importancia y clasificación de las hormonas vegetales (auxinas).
• 8.3. Técnicas para estimular la germinación.
• 8.4. Técnicas para estimular el enraizamiento.
• 8.5. Técnicas para aplicar hormonas.
• 8.6. Registro de datos.
• 9. MEDIOS DE PROPAGACIÓN PARA CULTIVOS
• 9.1. Medios de propagación.
• 9.1.1. Suelo agrícola.
• 9.1.2. Turba.
• 9.1.3. La tierra de hojas o compost.
• 9.1.4. Aserrín y chala de arroz.
• 9.1.5. Mezclas.
• 9.2. Desinfección de suelos y medios.
• 9.3. Registro de datos.', 4, 25, 'Planes y Programas de Educacion Tecnica EPJA 2023 (RM 1040/2022)'),
  ('CEA', 'Agropecuaria', 'Técnico Básico', 3, 'EMERGENTE', '• 1. BOTÁNICA Y FISIOLOGÍA APLICADA A LA REGIÓN
• 2. PROTECCIÓN VEGETAL
• 3. SANIDAD ANIMAL
• 4. OTROS', 1, 25, 'Planes y Programas de Educacion Tecnica EPJA 2023 (RM 1040/2022)'),
  ('CEA', 'Agropecuaria', 'Técnico Auxiliar', 1, 'FÍSICA APLICADA-RIEGOS', '• 1. 1. MAGNITUDES APLICADAS A LA AGROPECUARIA
• 1.1. Cifras significativas.
• 1.2. Notación científica (sistema abreviado de números).
• 1.3. Unidades fundamentales en agropecuaria.
• 1.4. Conversión de unidades.
• 2. 2. VECTORES UTILIZADOS EN AGROPECUARIA
• 2.1. Magnitudes escalares y vectoriales.
• 2.2. Elementos de un vector.
• 2.3. Clases de vectores.
• 2.4. Suma y resta de vectores.
• 2.5. Métodos gráficos.
• 2.6. Métodos analíticos.
• 3. CINEMÁTICA EN AGROPECUARIA
• 3.1. Posición.
• 3.2. Velocidad.
• 3.3. Aceleración.
• 4. ESTÁTICA
• 4.1. Introducción a la Estática.
• 4.2. Equilibrio de un cuerpo.
• 4.3. Clases de equilibrio.
• 4.4. Diagrama de fuerzas.
• 4.5. Leyes de Newton para la Estática.
• 4.6. Problemas de aplicación.
• 5. HIDROSTÁTICA
• 5.1. El agua como fuente de vida y recursos escaso.
• 5.2. La hidrostática, densidad, presión.
• 5.3. Teorema de Torricelli.
• 5.4. Principio de Pascal.
• 5.5. Principio de Arquímedes.
• 5.6. Empuje hidrostático.
• 5.7. Problemas de aplicación.
• 6. HIDRODINÁMICA
• 6.1. La hidrodinámica.
• 6.2. Caudal.
• 6.3. Ecuación de continuidad.
• 6.4. Teorema de Bernoulli.
• 6.5. Problemas de aplicación.
• 7. EL SUELO COMO RESERVORIO DE AGUA
• 7.1. Importancia de la textura y estructura del suelo agrícola.
• 7.2. Densidad real.
• 7.3. Densidad aparente.
• 7.4. Porosidad del suelo.
• 7.5. Capacidad de campo de un suelo y punto de marchitez perm.
• 7.6. Humedad aprovechable.
• 7.7. Velocidad de Infiltración.
• 7.8. Relación agua -suelo - planta.
• 8. AFORAMIENTO
• 8.1. La importancia de cuantificar la cantidad de agua.
• 8.2. Métodos básicos de aforamiento.
• 8.3. Diseño y elaboración de canales.
• 9. EVAPOTRANSPIRACIÓN Y NECESIDAD DE AGUA DE CULTIVOS
• 9.1. Análisis e interpretación de datos meteorológicos.
• 9.2. Evapotranspiración y precipitación efectiva.
• 9.3. Cálculos de necesidad de agua de cultivos (diseño agronómico).
• 9.4. Generalidades de diseño hidráulico y diseño geométrico de sistemas de riego.
• 10. MÉTODOS DE RIEGO
• 10.1. El riego por surcos.
• 10.2. Generalidades del riego por surcos.
• 10.2.1. Características de los diferentes tipos de surcos.
• 10.2.2. Caudal de riego.
• 10.2.3. Operación de un sistema de riego por surcos.
• 10.2.4. Evaluación del funcionamiento de un sistema de riego por surcos.
• 11. EL RIEGO POR ASPERSIÓN
• 11.1. Generalidades del riego por aspersión.
• 11.2. Componentes de un sistema de riego por aspersión.
• 11.3. Equipo de elevación de agua.
• 11.4. Tuberías y accesorios necesarios.
• 11.5. Los aspersores.
• 11.6. La fertirrigación.
• 11.7. Ventajas y desventajas del sistema de un riego por aspersión.', 1, 25, 'Planes y Programas de Educacion Tecnica EPJA 2023 (RM 1040/2022)'),
  ('CEA', 'Agropecuaria', 'Técnico Auxiliar', 1, 'EDAFOLOGÍA Y CONSERVACIÓN DE SUELOS I', '• 1. INTRODUCCIÓN AL ESTUDIO DE SUELOS
• 1.1. Introducción.
• 1.2. Definición edafología.
• 1.3. Intemperización y edafización.
• 1.4. Factores y procesos de formación del suelo.
• 1.5. Perfil del suelo.
• 1.6. Muestreo de suelos.
• 1.7. Composición del suelo.
• 1.8. Registro de datos.
• 2. PROPIEDADES FÍSICAS DEL SUELO
• 2.1. Textura.
• 2.2. Clasificación de las partículas del suelo.
• 2.3. Clases de suelos y sus nombres texturales.
• 2.4. Densidad aparente y densidad real.
• 2.5. Porcentaje de porosidad.
• 2.6. Estructura de los suelos.
• 2.7. Clases de estructura.
• 2.8. Otras propiedades físicas; color.
• 2.9. Registro de datos.
• 3. PROPIEDADES QUÍMICAS DEL SUELO
• 3.1. Definición.
• 3.2. pH.
• 3.3. Conductividad eléctrica.
• 3.4. Coloides del suelo.
• 3.5. Bases intercambiables.
• 3.6. Capacidad de intercambio catiónico (CIC).
• 3.7. Registro de datos.
• 4. PROPIEDADES BIOLÓGICAS DE LOS SUELOS
• 4.1. Definición e importancia.
• 4.2. Microorganismos del suelo.
• 4.3. Registro de datos.
• 5. CLASIFICACIÓN DE LOS SUELOS
• 5.1. Características.
• 5.2. Clasificación taxonómica.
• 5.3. Clasificación de tierras según su uso.
• 5.4. Registro de datos.
• 6. AGUA Y AIRE DEL SUELO
• 6.1. Importancia.
• 6.2. Comportamiento del agua y aire en el suelo
• 6.3. Movimiento del agua en el suelo.
• 6.4. Clases de agua en el suelo.
• 6.5. Registro de datos.
• 7. MATERIA ORGÁNICA
• 7.1. Importancia.
• 7.2. Influencia de la materia orgánica.
• 7.3. Fuentes de materia orgánica.
• 7.4. Descomposición de la materia orgánica.
• 7.5. Relación carbono-nitrógeno.
• 7.6. Clases de abonos orgánicos.
• 7.6.1. Estiércoles.
• 7.6.2. Compost.
• 7.6.3. Abonos verdes.
• 7.6.4. Bokashi.
• 7.6.5. Vermicompost (humus de lombriz).
• 7.7. Registro de datos.', 2, 25, 'Planes y Programas de Educacion Tecnica EPJA 2023 (RM 1040/2022)'),
  ('CEA', 'Agropecuaria', 'Técnico Auxiliar', 2, 'ANATOMÍA Y FISIOLOGÍA ANIMAL-II, NUTRICIÓN', '• 1. SISTEMA CIRCULATORIO
• 1.1. Anatomía y fisiología de los órganos del sistema circulatorio.
• 2. SISTEMA RESPIRATORIO
• 2.1. Anatomía del sistema respiratorio.
• 2.2. Fisiología de la respiración.
• 2.3. Respiración en mamíferos y aves.
• 3. SISTEMA DIGESTIVO
• 3.1. Anatomía del sistema digestivo.
• 3.1.1. Órganos anexos del sistema digestivo.
• 3.2. Fisiología del sistema digestivo.
• 3.2.1. Prehensión.
• 3.2.2. Masticación.
• 3.2.3. Salivación.
• 3.2.4. Deglución.
• 3.3. Absorción intestinal.
• 3.4. Digestión.
• 3.4.1. Digestión de los animales poligástricos.
• 3.4.2. Digestión de los animales monogástrico.
• 4. SISTEMA URINARIO
• 4.1. Definición de orina.
• 4.1.1. Producción de orina en el organismo.
• 4.2. Órganos que conforman el sistema urinario y sus funciones.
• 4.2.1. Riñones.
• 4.2.2. Uréter.
• 4.2.3. Vejiga.
• 4.2.4. Uretra.
• 4.3. Sistema urinario de las aves.
• 5. EVALUACIÓN DEL ESTADO DEL DESARROLLO DE UN ANIMAL
• 5.1. Tablas de desarrollo de acorde a la especie.
• 5.2. Medidas morfológicas por raza y sistema de producción.
• 5.3. Utilización de equipos y materiales para medidas corporales.
• 5.4. Parámetros de producción según género y especie.
• 6. REGISTRO DE DATOS
• 6.1. Elaboración de planillas y hojas de registros.
• 6.2. Hojas electrónicas.
• 6.3. Procesador de textos.
• 6.4. Programas informáticos para el registro de datos.', 3, 25, 'Planes y Programas de Educacion Tecnica EPJA 2023 (RM 1040/2022)'),
  ('CEA', 'Agropecuaria', 'Técnico Auxiliar', 2, 'SEGURIDAD OCUPACIONAL Y MEDIO AMBIENTE', '• 1. EVALUACIÓN DEL ECOSISTEMA DE LA REGIÓN
• 1.1. Evaluación de la contaminación del medio ambiente.
• 1.2. Características bioclimáticas del contexto.
• 1.3. Flora y fauna.
• 1.4. Pisos ecológicos.
• 1.5. Áreas protegidas.
• 1.6. Tipos de asentamientos humanos.
• 2. ACTIVIDADES DE CONSERVACIÓN Y MITIGACIÓN DEL MEDIO AMBIENTE (SUELO-AGUA-AIRE)
• 2.1. Manejo y conservación del medio ambiente.
• 2.2. Método de protección contra los riesgos de erosión.
• 2.3. Uso adecuado de materiales, herramientas, equipos y maquinaria para la conservación y mitigación.
• 2.4. Manejo y almacenamiento de residuos y productos agropecuarios.
• 3. SITUACIONES DE RIESGO PARA LA SALUD Y LA SEGURIDAD DE LAS PERSONAS
• 3.1. Normativas (leyes y reglamentos) de salud y seguridad laboral, aplicados al manejo de animales y cultivos.
• 3.2. Protocolos y perfiles de los puestos de trabajo.
• 3.3. Manuales de operación agropecuarios.
• 3.4. Manuales de seguridad agropecuarios.
• 3.5. Fichas de verificación.
• 4. ESTRATEGIAS DE INTERVENCIÓN RELACIONADAS CON LA SALUD Y LA SEGURIDAD EN EL TRABAJO
• 4.1. Manuales, fichas, tablas de bioseguridad (vestimenta adecuada, equipos.
• 4.2. Formas de comunicación adecuada.
• 4.3. Diferentes tipos de pictogramas y señalización.
• 4.4. Ejemplos de protocolos en cartel de salud y seguridad en el trabajo.
• 5. INTERVENCIÓN EN SITUACIONES DE EMERGENCIA
• 5.1. Protocolos de comunicación.
• 5.2. Técnicas de primeros auxilios.
• 5.3. Botiquín de primeros auxilios.
• 5.4. Protocolos de comportamiento.', 4, 25, 'Planes y Programas de Educacion Tecnica EPJA 2023 (RM 1040/2022)'),
  ('CEA', 'Agropecuaria', 'Técnico Auxiliar', 3, 'EMERGENTE', '• 1. EDAFOLOGÍA Y CONSERVACIÓN DE SUELOS
• 2. PRODUCCIÓN DE CULTIVOS
• 3. ANATOMÍA Y FISIOLOGÍA ANIMAL
• 4. FISIOLOGÍA VEGETAL
• 5. RIEGOS Y DRENAJES
• 6. FLORICULTURA
• 7. FRUTICULTURA
• 8. LOMBRICULTURA
• 9. OTROS', 1, 25, 'Planes y Programas de Educacion Tecnica EPJA 2023 (RM 1040/2022)'),
  ('CEA', 'Agropecuaria', 'Técnico Medio I', 1, 'SISTEMAS COMPUTACIONALES Y REDACCIÓN TÉCNICA', '• 1. INTRODUCCIÓN A LA COMPUTACIÓN
• 1.1. Historia de la computación.
• 1.2. Situación actual de la computación.
• 1.3. Descripción del Software y Hardware.
• 1.4. División de la computación.
• 2. INTRODUCCIÓN A WINDOWS
• 2.1. Conocimiento del sistema operativo.
• 2.2. Principales operaciones.
• 3. MICROSOFT OFFICE
• 3.1. Microsoft Word.
• 3.2. Microsoft Excel.
• 3.3. Microsoft Power Point.
• 4. INTERNET
• 4.1. Introducción a Internet.
• 4.2. Navegando por la WEB.
• 4.3. Buscadores.
• 4.4. Elementos de la navegación buscando información.
• 4.5. Buscando información.
• 4.6. Directorios.
• 4.7. Creación del correo electrónico.
• 4.8. Lista de distribución.
• 4.9. Chat y mensajería.
• 5. MANEJO DE PAQUETES ESTADÍSTICOS Y GRÁFICOS
• 5.1. Introducción.
• 5.2. Paquete estadístico SPSS.
• 5.3. Paquete estadístico SYSTAT.
• 5.4. Paquete estadístico MINITAB.
• 5.5. Paquete estadístico STATGRAPHICS.
• 6. REDACCIÓN TÉCNICA
• 6.1. Introducción.
• 6.2. Métodos de investigación.
• 6.3. Informe técnico y científico.', 1, 25, 'Planes y Programas de Educacion Tecnica EPJA 2023 (RM 1040/2022)'),
  ('CEA', 'Agropecuaria', 'Técnico Medio I', 1, 'PRODUCCIÓN DE CULTIVOS Y SANIDAD VEGETAL I Y II', '• 1. INTRODUCCIÓN A LOS CULTIVOS
• 1.1. Importancia y utilización de los cultivos (Altiplano, Valle y Trópico).
• 1.2. Tendencias de producción y rendimiento mundial, nacional y regional de los principales cultivos (Altiplano, Valle y Trópico).
• 1.3. Zonificación Agroecológica de los cultivos.
• 2. PLANIFICACIÓN DE LA PRODUCCIÓN DE CULTIVOS
• 2.1. Identificación de los tipos de suelo para los cultivos.
• 2.2. Preparación del terreno.
• 2.3. Fertilización.
• 2.3.1. Fertilización química.
• 2.3.2. Fertilización orgánica.
• 3. SIEMBRA
• 3.1. Metodología de la siembra
• 3.2. Selección de variedades que se adaptan a la región y condiciones edafoclimáticas.
• 3.3. Tratamiento de semillas.
• 3.4. Siembra.
• 3.4.1. Siembra convencional.
• 3.4.2. Siembra directa.
• 3.5. Rotación de cultivos.
• 4. MANEJO AGRONÓMICO DE LOS CULTIVOS
• 4.1. Fenología de los cultivos.
• 4.2. Manejo cultural de los cultivos.
• 4.3. Evaluación de la época crítica de las malezas.
• 4.4. Control de plagas y enfermedades.
• 4.5. Manejo y uso de agroquímicos.
• 5. IDENTIFICACIÓN DE TIEMPO DE COSECHA Y POST COSECHA Y COMERCIALIZACIÓN
• 5.1. Evaluación de la madurez fisiológica.
• 5.2. Evaluación de porcentaje de humedad.
• 5.3. Cosecha.
• 5.4. Almacenamiento de la producción.
• 5.5. Comercialización y cadenas productivas.
• 6. COSTOS DE PRODUCCIÓN
• 6.1. Costos fijos.
• 6.2. Costos variables.', 2, 25, 'Planes y Programas de Educacion Tecnica EPJA 2023 (RM 1040/2022)'),
  ('CEA', 'Agropecuaria', 'Técnico Medio I', 2, 'NUTRICIÓN ANIMAL Y FORRAJES', '• 1. CLASIFICACIÓN DE LOS ALIMENTOS PARA ANIMALES
• 1.1. Alimentos concentrados.
• 1.2. Alimentos básicos o energéticos.
• 1.3. Alimentos proteicos.
• 1.4. Otros alimentos.
• 2. DETERMINACIÓN NUTRITIVA DE LOS ALIMENTOS
• 2.1. Importancia de los grupos nutritivos.
• 2.1.1. Materia seca.
• 2.1.2. Humedad, cenizas.
• 2.1.3. Proteína bruta.
• 2.1.4. Fibra bruta.
• 2.1.5. Extracto etéreo.
• 2.1.6. Extracto no nitrogenado.
• 2.2. Análisis de Weende o análisis proximal.
• 2.3. Análisis por el método de Van Soest.
• 3. DIGESTIBILIDAD DE LOS NUTRIENTES
• 3.1. Digestibilidad aparente.
• 3.2. Digestibilidad real.
• 3.3. Factores que afectan la digestibilidad.
• 3.4. Métodos para determinar la digestibilidad.
• 4. PRINCIPIOS NUTRITIVOS DE LOS ALIMENTOS
• 4.1. Características nutricionales.
• 4.2. Contenidos nutricionales.
• 4.3. Agua.
• 4.4. Proteínas.
• 4.5. Minerales.
• 4.6. Vitaminas.
• 4.7. Carbohidratos.
• 4.8. Lípidos.
• 5. ALIMENTACIÓN DE LOS ANIMALES DE PRODUCCIÓN
• 5.1. Normas de bienestar animal.
• 5.2. Aplicación de normas de bioseguridad.
• 5.3. Elaboración de alimentos balanceados.
• 5.3.1. Elaboración manual.
• 5.3.2. Elaboración automatizada.
• 5.4. Manuales de funcionamientos de equipos y herramientas.
• 6. INDICADORES ZOOTÉCNICOS DE PRODUCCIÓN ANIMAL
• 6.1. Ganancia de peso diario.
• 6.2. Velocidad de crecimiento.
• 6.3. Conversión alimenticia.
• 6.4. Ganancia media diaria.
• 6.5. Consumo efectivo de alimento.
• 6.6. Eficiencia alimentaria.
• 7. FORMULACIÓN Y PREPARACIÓN DE RACIONES
• 7.1. Método de prueba de error.
• 7.2. Método cuadrado de Pearson.
• 7.3. Método algebraico.
• 8. PRODUCCIÓN Y PRODUCTIVIDAD DE LA GRANJA
• 8.1. Tipos de formato y registro.
• 8.2. Utilización de los registros en campo.
• 8.3. Tipos de programas computarizados para cada especie.
• 8.4. Ejemplo de aplicación de programa informático.', 3, 25, 'Planes y Programas de Educacion Tecnica EPJA 2023 (RM 1040/2022)'),
  ('CEA', 'Agropecuaria', 'Técnico Medio I', 2, 'EDAFOLOGÍAY CONSERVACIÓN DE SUELOS II-RIEGO', '• 1. CLASIFICACIÓN DE LOS SUELOS
• 1.1. Características.
• 1.2. Clasificación taxonómica.
• 1.3. Clasificación de tierras según su uso.
• 1.4. Registro de datos.
• 2. AGUA Y AIRE DEL SUELO
• 2.1. Importancia.
• 2.2. Comportamiento del agua y aire en el suelo.
• 2.3. Movimiento del agua en el suelo.
• 2.4. Clases de agua en el suelo.
• 2.5. Registro de datos.
• 3. MATERIA ORGÁNICA
• 3.1. Importancia.
• 3.2. Influencia de la materia orgánica.
• 3.3. Fuentes de materia orgánica.
• 3.4. Descomposición de la materia orgánica.
• 3.5. Relación carbono-nitrógeno.
• 3.6. Clases de abonos Orgánicos.
• 3.6.1. Estiércoles.
• 3.6.2. Compost.
• 3.6.3. Abonos verdes.
• 3.6.4. Bokashi.
• 3.6.5. Vermicompost (humus de lombriz).
• 3.7. Registro de datos.
• 4. EVALUACIÓN DE SUELOS
• 4.1. Evaluación de suelos.
• 4.2. Importancia de la evaluación de suelos.
• 4.3. Métodos para realizar la evaluación de suelos.
• 4.4. Evaluación In Situ del estado aparente de los suelos.
• 4.5. Análisis de suelos.
• 4.6. Evaluación final del estado actual de los suelos de la unidad Pro.
• 5. EROSIÓN DEL SUELO
• 5.1. Definición.
• 5.2. Agentes que influyen en la erosión.
• 5.2.1. Agua, viento y temperatura.
• 5.2.2. Factores biológicos.
• 5.3. Tipos de erosión.
• 5.3.1. Erosión hídrica.
• 5.3.2. Erosión eólica.
• 5.3.3. Erosión mecánica.
• 5.4. Medidas agronómicas.
• 6. PRÁCTICAS AGRONÓMICAS CULTURALES
• 6.1. Cultivos.
• 6.2. Cultivos de cobertura y abonos verdes.
• 6.3. Rotación de cultivos.
• 6.4. Cultivo múltiple.
• 6.5. Barreras vivas.
• 6.6. Cortinas rompe vientos.
• 6.7. Cultivos en curvas de nivel.
• 6.8. Cultivos en fajas.
• 6.9. Cultivos de cobertura.
• 7. PRÁCTICAS MECÁNICAS ESTRUCTURALES
• 7.1. Canales de desviación.
• 7.2. Construcción de terrazas.
• 7.3. Control de cárcavas.
• 8. MANEJO DE BOSQUES Y BARBECHOS
• 8.1. Importancia del bosque y su relación agua-suelo-bosque.
• 8.2. Efectos negativos de los chaqueos indiscrimados (tumba y quema).
• 8.3. Habilitación de bosques para uso agrícola con medidas de conservación.
• 8.4. Recuperación adecuada de barbechos.
• 9. MEDIDAS DE MITIGACIÓN
• 9.1. Implementación de medidas de mitigación.
• 9.2. Programas ambientales.
• 9.3. Compensación de impactos ambientales.
• 10. FORMATOS DE REGISTRO DE DATOS
• 10.1. Registro histórico del lote.
• 10.2. Tipos de registros de la finca
• 10.3. Formatos para registro de impactos de degradación de suelos.
• 11. EL RIEGO LOCALIZADO
• 11.1. Generalidades del riego localizado.
• 11.2. Componentes de un sistema de riego por goteo.
• 11.3. Equipo de elevación de agua.
• 11.4. Tuberías y accesorios necesarios.
• 11.5. Los goteros.
• 11.6. Ventajas y desventajas del riego por goteo.
• 12. MANTENIMIENTO DE UN SISTEMA DE RIEGO
• 12.1. Alternativas de trabajo en caso de emergencia.
• 12.2. Equipos y maquinarias para el correcto funcionamiento de los sistemas.
• 12.3. Evaluación de la eficiencia de operación y mantenimiento.
• 12.4. Utilización de registros.
• 12.5. Métodos de registro de datos.
• 13. DRENAJE
• 13.1. Prácticas de campo.
• 14. GESTIÓN DE RIEGO
• 14.1. Normativas de gestión de riego.
• 14.2. Protección de fuentes de agua.
• 14.3. Usos y costumbres en la gestión del agua.', 4, 25, 'Planes y Programas de Educacion Tecnica EPJA 2023 (RM 1040/2022)'),
  ('CEA', 'Agropecuaria', 'Técnico Medio I', 3, 'DESARROLLO DE LA CREATIVIDAD Y MIRADA EMPRESARIAL', '• 1. LA CREATIVIDAD EN LA EDUCACIÓN
• 1.1. Creatividad y educación.
• 1.2. El desarrollo económico y el espíritu empresarial.
• 1.3. Educación y sector productivo.
• 2. EL ESPACIO ACADÉMICO DE CREATIVIDAD EMPRESARIAL
• 2.1. Características del espacio académico de creatividad empresarial.
• 2.2. Perfil ideal.
• 2.3. Características de la creatividad aplicada a la empresa.
• 2.4. Como promover la creatividad empresarial en los estudiantes.
• 3. EL ENTORNO DE LA CREATIVIDAD Y MIRADA EMPRESARIAL
• 3.1. Obstáculos para el desarrollo de la creatividad.
• 3.2. Estrategias para generar un ambiente favorable hacia la creatividad.
• 4. PROPUESTA METODOLÓGICA PARA EL DESARROLLO DE LA CREATIVIDAD Y MIRADA EMPRESARIAL
• 4.1. Presentación.
• 4.2. Propuesta para el desarrollo de la creatividad y morada empresarial.
• 4.3. Justificación.
• 4.4. Propósitos.
• 4.5. Adaptación al entorno.
• 5. CREATIVIDAD INNOVADORA
• 5.1. Pensamiento creativo.
• 5.2. Fases de la creatividad.
• 5.3. Búsqueda de nuevas ideas.
• 6. MODELOS DE INNOVACIÓN
• 6.1. Modelo de tirón de la demanda.
• 6.2. Modelo de empuje de la tecnología.
• 6.3. Modelo de negocios.
• 6.4. Innovación disruptiva.', 1, 25, 'Planes y Programas de Educacion Tecnica EPJA 2023 (RM 1040/2022)'),
  ('CEA', 'Agropecuaria', 'Técnico Medio II', 1, 'INGLÉS TÉCNICO', '• 1. PERSONAL INFORMATION AND OCCUPATIONS
• 1.1. Verb to Be.
• 1.2. Pronouns.
• 1.3. Plural - Singular.
• 2. MEASUREMENT UNITS
• 2.1. Different Types of Measurements.
• 2.2. Standard System.
• 2.3. Specific Vocabulary.
• 3. AT WORK
• 3.1. Simple Present.
• 3.2. Affirmative - Negative - Interrogative Structures.
• 3.3. Adjectives ( Comparative and superlative).
• 4. INDUSTRIAL SECURITY ( INDUSTRY - LABORATORY - WORKSHOP)
• 4.1. Specific Vocabulary.
• 4.2. Exercises and Vocabulary.
• 5. DURING THE WORK
• 5.1. Present Progresive.
• 5.2. Affirmative - Negative - Interrogative Structures.
• 5.3. Prepositions and Adverbs.
• 5.4. Translation Techniques.
• 6. MATERIALS 6.1 Types of Materials.
• 6.2. Specif Vocabulary.
• 6.3. Exercises and Activities.
• 7. WHAT DID YOU DO AT WORK YESTERDAY
• 7.1. Past Tense.
• 7.2. Affirmative - Negative - Interrogative Structures.
• 7.3. Regular and Irregular Verbs.
• 7.4. Adverbs of Time.
• 7.5. Reading Comprehension.
• 8. MACHINES AND EQUIPMENTS
• 8.1. Types of Machines and Equipments.
• 8.2. Specific information ( Equipments and Machines).
• 8.3. Maintenance and procedures.
• 8.4. Special Vocabulary.
• 8.5. Exercises and Activities.
• 9. BUILDING YOUR OWN BUSINESS
• 9.1. Future Tense.
• 9.2. Will (Afirmative - Negative - Interrogative). 9.3 Going to ( Afirmative - Negative - Interrogative)
• 9.4. Translation Techniques.
• 10. PROCESSES ( MANUALS, TECHNICAL SPECIFICATIONS) (*)
• 10.1. Technical Worksheets.
• 10.2. Technical Processes.
• 11. MODAL VERBS
• 11.1. Should - Can - May - Would - Might - Must.
• 11.2. Linking Words (Types of connectors).
• 12. TRANSLATION AND INTERPRETATION
• 12.1. Translation Techniques.
• 12.2. Literal Translation.
• 12.3. Communicative and Contextual Translation.
• 13. FOLLOWING INSTRUCTIONS
• 13.1. Present Perfect and Past Perfect.
• 13.2. Active and Pasive Voice.
• 14. CONTENTS ACCORDING TO SPECIFIC NEEDS (**)', 1, 25, 'Planes y Programas de Educacion Tecnica EPJA 2023 (RM 1040/2022)'),
  ('CEA', 'Agropecuaria', 'Técnico Medio II', 1, 'MAQUINARIA AGRÍCOLA I Y II', '• 1. MANUALES DE OPERACIÓN Y MANTENIMIENTO.
• 1.1. Lectura e Interpretación de Manuales.
• 1.2. Operación de la maquinaria.
• 1.3. Identificación de condiciones Mecánicas.
• 1.4. Aceites, lubricantes y combustibles.
• 1.5. Herramientas.
• 1.6. Registros de mantenimiento.
• 2. SELECCIÓN DE MAQUINARIAS Y EQUIPOS
• 2.1. Criterios de selección.
• 2.2. Rubros o actividades.
• 2.3. Capacidad y tamaño.
• 2.4. Características de la Eco – Región.
• 2.5. Maquinaria disponible en la zona.
• 3. PLANIFICACIÓN DE LA UTILIZACIÓN DE LA MAQUINARIA Y EQUIPO
• 3.1. Determinación del tamaño de los Implementos.
• 3.2. Rendimiento por hora y área de las máquinas.
• 3.3. Principales operaciones agropecuarias.
• 3.4. Implementos agrícolas.
• 3.5. Requerimiento de potencia por Implemento.
• 4. COSTOS OPERATIVOS DE LA MAQUINARIA AGRÍCOLA
• 4.1. Definiciones.
• 4.2. Costos fijos (depreciación, seguro, interés, resguardo).
• 4.3. Costos variables (combustibles, aceites y lubricantes, filtros, llantas y otros).
• 4.4. Evaluación de alquiler de maquinaria.
• 4.5. Costo de mantenimiento.
• 5. SISTEMAS DE OPERACIÓN Y FUNCIONAMIENTO
• 5.1. Sistemas.
• 5.1.1. Alimentación.
• 5.1.2. Lubricación.
• 5.1.3. Enfriamiento.
• 5.1.4. Transmisión.
• 5.1.5. Hidráulico.
• 6. MANTENIMIENTO GENERAL
• 6.1. Resguardo de la maquinaria y equipo.
• 6.2. Utilización de registros.
• 6.2.1. Cambio de aceite del motor.
• 6.2.2. Cambio de aceite de la caja.
• 6.2.3. Mandos finales.
• 6.2.4. Sistema hidráulico.
• 6.2.5. Cambio y limpieza de filtros.
• 6.2.6. Regulación de trocha.
• 6.2.7. Lubricación con grasa de la maquinaria y el equipo.
• 6.2.8. Recambio de agua del radiador.
• 7. LABRANZA PRIMARIA
• 7.1. Importancia del laboreo.
• 7.2. Factores que determinan la calidad de aradura.
• 7.3. Condiciones y requerimientos para la aradura.
• 7.4. Tipos de implementos para la roturación del suelo y su forma de trabajo.
• 7.5. Métodos de aradura.
• 7.6. Cálculo de requerimiento de potencia y rendimiento de trabajo.
• 8. LABRANZA SECUNDARIA.
• 8.1. Objetivos de la labranza secundaria.
• 8.2. Factores que determinan la labranza secundaria.
• 8.3. Formas de desterronar.
• 8.4. Efecto de la labranza secundaria, en las propiedades físicas del suelo.
• 8.5. Implementos para la realización de labranza secundaria.
• 9. MÁQUINAS SEMBRADORAS Y PARA APLICACIÓN DE FERTILIZANTES
• 9.1. Máquinas sembradoras.
• 9.2. Requerimientos agronómicos en el suelo para la germinación de la semilla y la implantación del cultivo.
• 9.3. Tipos de máquinas sembradoras.
• 9.4. Regulación de las sembradoras.
• 9.5. Máquinas para la aplicación de fertilizantes químicos.
• 10. LABORES DE CULTIVO
• 10.1. Objetivo de las labores en cultivo.
• 10.2. Las operaciones en las labores en cultivo.
• 10.2.1. Control de malezas: químico y mecánico.
• 10.2.2. Aporque.
• 10.2.3. Control fitosanitario.
• 11. HERRAMIENTAS E IMPLEMENTOS PARA LAS LABORES EN CULTIVO
• 11.1. Cultivadoras.
• 11.1.1. Aporcadoras.
• 11.1.2. Asperjadoras.
• 12. DETERMINACIÓN DEL VOLUMEN DE APLICACIÓN DE FITOSANITARIOS EN MÁQUINAS ASPERJADORAS
• 13. MAQUINARIA PARA LA COSECHA DE GRANO, FORRAJE Y COSECHA DE TUBÉRCULOS
• 13.1. Maquinaria para la recolección.
• 13.2. Importancia de la cosecha de granos – factores limitantes.
• 13.2.1. Máquinas cosechadoras de grano y trilladoras-venteadoras.
• 13.2.2. Las operaciones que realiza una trilladora.
• 13.2.3. Datos técnicos y regulaciones.
• 13.3. Maquinaria para la recolección de forrajes.
• 13.4. Maquinarias para cosecha de tubérculos.
• 13.4.1. Máquinas cosechadoras de papa.
• 13.4.2. Partes principales y regulaciones.
• 13.4.3. Determinación de pérdidas en tn/ha de papa, en papas cortadas y en papas no cosechadas.', 2, 25, 'Planes y Programas de Educacion Tecnica EPJA 2023 (RM 1040/2022)'),
  ('CEA', 'Agropecuaria', 'Técnico Medio II', 2, 'PRODUCCIÓN PECUARIA Y SANIDAD ANIMAL I Y II', '• 1. PRODUCCIÓN PECUARIA I Y II
• 1.1. Introducción a la avicultura.
• 1.2. Introducción básica.
• 1.3. Relación con otras ciencias.
• 1.4. Especies de aves productoras de carne, huevo y doble propósito.
• 1.5. Datos e índices zootécnicos empleados en avicultura.
• 2. SISTEMAS DE PRODUCCIÓN DE AVES
• 2.1. Sistema de producción.
• 2.2. Ventajas y desventajas de los sistemas de producción.
• 2.3. Producción doméstica y producción industrial.
• 2.4. Sistemas de alimentación en las aves y otras especies.
• 2.5. Factores a considerar para la producción avícola.
• 3. ANATOMÍA DIFERENCIADA EN LAS AVES DE CORRAL
• 3.1. Sistema inmunitario.
• 3.2. Aparato digestivo.
• 3.3. Sistema respiratorio.
• 3.4. Sistema regulador endócrino.
• 3.5. Aparato reproductor de las aves.
• 3.6. La fisiología de la producción del huevo.
• 4. INFRAESTRUCTURA Y ESPECIES EN LA PRODUCCIÓN DE AVES
• 4.1. Orientación y ubicación de las granjas.
• 4.2. Materiales empleados en las construcciones de granjas.
• 4.3. Dimensiones y alturas empleadas en las granjas.
• 4.4. Razas y líneas productoras de carne.
• 4.5. Razas y líneas productoras de huevo.
• 4.6. Producción alternativa de aves.
• 4.7. Producción de carnes y huevos orgánicos y de aves.
• 4.8. Comercialización de la Producción Alternativa.
• 5. MATERIALES Y EQUIPOS UTILIZADOS EN LA PRODUCCIÓN DE AVES
• 5.1. Materiales e insumos empleados en avicultura.
• 5.2. Cama, cortinas, círculos de recepción, desinfectantes.
• 5.3. Estufas, comederos, bebederos, ventiladores, termómetro.
• 5.4. Molinos, granulometría, mezcladoras, silos, tostadoras.
• 5.5. Importancia del agua, su almacenamiento, distribución.
• 5.6. Insumos y su almacenamiento para alimentos balanceados.
• 6. PROGRAMAS DE MANEJO SANITARIO EN PRODUCCIÓN AVÍCOLA
• 6.1. Programas de manejo de los galpones.
• 6.2. Calendario de manejo sanitario en aves.
• 6.3. Principales enfermedades de las aves.
• 6.4. Prevención y tratamiento de enfermedades en aves.
• 6.5. Bioseguridad en Avicultura.
• 7. INCUBACIÓN Y MANEJO DE EQUIPO EN AVICULTURA
• 7.1. Incubación natural e incubación artificial.
• 7.2. Las incubadoras y factores a considerar.
• 7.3. Incubación de huevos fértiles de diferentes especies.
• 7.4. Selección y conservación de huevos para incubación.
• 7.5. Procesos de incubación y nacimientos de aves.
• 7.6. Selección, sexaje, vacunación en plantas de incubación.
• 7.7. Transporte y Comercialización de pollito BB.
• 8. PROCEDIMIENTOS Y COMERCIALIZACIÓN DE LA PRODUCCIÓN AVÍCOLA
• 8.1. Mataderos de aves y normativas de buenas prácticas.
• 8.2. Procedimiento de sangrado, desplumado y eviscerado en aves.
• 8.3. Tratamiento de la carne post morten y almacenamiento.
• 8.4. Comercialización de las carnes y huevos de aves.
• 8.5. Comercialización de especies en avicultura alternativa.
• 9. PRODUCCIÓN DE ANIMALES MENORES
• 9.1. Cotornicultura.
• 9.2. Producción de patos.
• 9.3. Cunicultura y cavicultura.
• 9.4. Piscicultura.
• 9.5. Apicultura.
• 10. PRODUCCIÓN DE CERDOS
• 10.1. Introducción a la producción porcina.
• 10.2. Situación actual de la producción de cerdos en Bolivia y el mundo.
• 10.3. Sistemas de producción porcina: extensiva - semi intensiva - intensiva.
• 11. SISTEMAS DE PRODUCCIÓN PORCINA
• 11.1. Reproducción porcina.
• 11.2. Ciclos reproductivos.
• 11.3. Ciclos de producción porcina.
• 11.4. Instalaciones, alojamientos y equipos para cerdos.
• 11.5. Mejoramiento genético de porcinos.
• 11.6. Selección de reproductores.
• 12. MANEJO DE PORCINOS
• 12.1. Manejo del verraco.
• 12.2. Manejo de hembras reproductoras.
• 12.3. Nutrición y alimentación.
• 12.4. Practicas o faenas ganaderas.
• 12.5. Registros.
• 13. SANIDAD PORCINA
• 13.1. Principales enfermedades infecciosas.
• 13.2. Principales enfermedades parasitarias.
• 13.3. Principales enfermedades carenciales o nutricionales.
• 13.4. Planes sanitarios.
• 14. BOVINOTECNIA DE CARNE Y LECHE
• 14.1. Introducción a la bovinotécnia.
• 14.2. Origen y características.
• 14.3. Razas de leche, carne y doble propósito.
• 14.4. Anatomía y fisiología digestiva.
• 14.5. Anatomía y fisiología reproductiva.
• 14.6. Manejo del ganado lechero y de doble propósito.
• 14.7. Infraestructura y equipos.
• 14.7.1. Construcción de infraestructura y equipos.
• 14.7.2. Factores a tomar en cuenta en la planificación de construcción.
• 14.7.3. Características de las construcciones.
• 14.7.4. Construcciones de potreros.
• 14.7.5. Construcción de establos.
• 14.7.6. Equipos de ordeño. 14.8 Sistema de producción.
• 14.8.1. Manejo de hato bovino de leche.
• 14.8.2. Manejo de vacas secas.
• 14.8.3. Manejo de la reproducción.
• 14.8.4. Manejo de terneros.
• 14.8.5. Manejo de hato bovino de carne.
• 14.8.6. Sistema extensivo.
• 14.8.7. Sistema intensivo.
• 14.8.8. Sistema mixto.
• 14.8.9. Ventajas y desventajas de cada sistema.
• 14.9. Alimentación.
• 14.9.1. Introducción.
• 14.9.2. Alimentación de terneros y vaquillas.
• 14.9.3. Alimentación de reproductores.
• 14.9.4. Alimentación de hembras en servicio.
• 14.9.5. Alimentación de hembras en producción.
• 14.9.6. Reglas básicas para la formulación de raciones.
• 14.10. Reproducción.
• 14.10.1. Definición.
• 14.10.2. Factores que inciden en la reproducción.
• 14.10.3. Fisiología de la reproducción.
• 14.10.4. Detección del celo.
• 14.10.5. Monta natural.
• 14.10.6. Inseminación artificial.
• 14.10.7. Implantación de embriones.
• 14.11. Costos de Producción y Registros.
• 14.11.1. Costos de producción.
• 14.11.2. Registros de producción.
• 14.11.3. Registros de alimentación.
• 14.11.4. Registros de comercialización.
• 15. OVINOS, CAPRINOS Y CAMÉLIDOS
• 15.1. Introducción.
• 15.2. Origen y características.
• 15.3. Sistemas de explotación.
• 15.4. Razas.
• 15.5. Camélidos sudamericanos: razas y tipos.
• 15.6. Manejo.
• 15.7. Alimentación.
• 15.8. Sanidad.
• 15.9. Valor nutricional de la carne.
• 15.10. Valor comercial de la lana de camélidos.
• 15.11. Registros.
• 15.12. Infraestructura.
• 16. BIOSEGURIDAD
• 16.1. Normativas (leyes y reglamentos) de salud y seguridad, aplicados a la producción de porcinos.
• 16.2. Protocolos de bioseguridad.', 3, 25, 'Planes y Programas de Educacion Tecnica EPJA 2023 (RM 1040/2022)'),
  ('CEA', 'Agropecuaria', 'Técnico Medio II', 2, 'TRANSFORMACIÓN DE PRODUCTOS AGROPECUARIOS', '• 1. TECNOLOGÍA DE ALIMENTOS
• 1.1. Origen y objetivos de la tecnología de alimentos.
• 1.2. Aspectos técnicos.
• 1.3. Los alimentos.
• 1.3.1. Naturaleza de los alimentos.
• 1.3.2. Funciones de los alimentos.
• 1.3.3. Clasificación de los alimentos.
• 1.3.4. Composición de los alimentos.
• 2. MÉTODOS DE CONSERVACIÓN DE LOS ALIMENTOS
• 2.1. Métodos de conservación.
• 2.2. Clasificación de los métodos de conservación.
• 2.3. Agentes que descomponen los alimentos.
• 2.3.1. Reacciones químicas.
• 2.3.2. Enzimas.
• 2.3.3. Microorganismos aeróbicos y anaeróbicos.
• 3. BUENAS PRÁCTICAS PARA EL MANEJO DE PRODUCTOS AGROPECUARIOS
• 3.1. Higiene personal.
• 3.2. Instalaciones del establecimiento e instalaciones sanitarias.
• 3.3. Higiene en equipos y utensilios.
• 3.4. Higiene en el procesamiento.
• 3.5. Control de plagas.
• 3.6. Desinfección.
• 4. PROCESADO DE FRUTAS Y HORTALIZAS
• 4.1. Elaboración de mermeladas y confituras.
• 4.2. Jugos y néctares.
• 4.3. Productos deshidratados.
• 4.4. Pastas y salsas.
• 4.5. Productos fermentados.
• 4.6. Encurtidos de hortalizas.
• 5. PROCESOS DE TRANSFORMACIÓN (CÁRNICOS, LÁCTEOS Y CEREALES)
• 5.1. Reconocimiento y manejo de materia prima.
• 5.2. Obtención y valoración de la materia prima.
• 5.3. Clasificación y utilización de diferentes partes animales o vegetales.
• 5.4. Microbiología.
• 5.5. Materias primas, conservación y procesamiento.
• 5.6. Productos derivados.
• 5.7. Almacenamiento.
• 5.8. Transporte.
• 5.9. Cadena de frío.
• 6. PROCESAMIENTO DE BEBIDAS
• 6.1. Bebidas alcohólicas : macerados, cervezas, vinos.
• 6.2. Bebidas alcohólicas.', 4, 25, 'Planes y Programas de Educacion Tecnica EPJA 2023 (RM 1040/2022)'),
  ('CEA', 'Agropecuaria', 'Técnico Medio II', 3, 'MODALIDADES DE GRADUACIÓN', '', 1, 25, 'Planes y Programas de Educacion Tecnica EPJA 2023 (RM 1040/2022)'),
  ('CEA', 'Belleza Integral', 'Técnico Básico', 1, 'SEGURIDAD INDUSTRIAL', '• 1. HISTORIA DE LA PELUQUERÍA
• 1.1. Análisis de la historia.
• 2. EL PROFESIONAL DEL SALÓN DE BELLEZA
• 2.1. Ética social y personal.
• 2.2. Psicología del profesional del salón de belleza.
• 2.3. Cultura.
• 2.4. Pulcritud e higiene.
• 3. EL SALÓN DE BELLEZA
• 3.1. Instalación del salón de belleza.
• 3.2. Herramientas de uso profesional.
• 3.3. Herramientas y utensilios de limpieza.
• 4. HIGIENE PERSONAL Y PROFESIONAL
• 4.1. Higiene personal.
• 4.2. Higiene del profesional del salón de belleza.
• 4.3. Higiene y esterilización de herramientas profesionales.
• 4.4. Normas y procedimientos del manejo de residuos en el salón de belleza.
• 4.5. Protocolos de bioseguridad.
• 5. SALUD OCUPACIONAL
• 5.1. El derecho a la salud en el trabajo.
• 5.2. Identificación de riesgos y peligros.
• 5.3. Factores de riesgos físicos.
• 5.4. Factores de riesgos químicos.
• 5.5. Factores de riesgos biológicos.
• 5.6. Factores de riesgos psicosociales.
• 5.7. Accidentes de trabajo.
• 5.8. Enfermedades ocupacionales.
• 5.9. Medidas de protección preventiva.
• 6. SEGURIDAD LABORAL
• 6.1. Equipo de trabajo.
• 6.2. Seguridad en instalaciones con riesgo de incendio y explosión.
• 6.3. Señalética.
• 6.4. Prevención y bioseguridad.
• 7. ERGONOMÍA
• 7.1. Estudio de la ergonomía.
• 7.2. Ergonomía en los productos contemporáneos.
• 7.3. La ergonomía en el rendimiento laboral.
• 7.4. Lesiones derivadas de una falta de ergonomía.
• 7.5. Ergonomía en el salón de belleza.
• 7.6. Salud postural.', 1, 25, 'Planes y Programas de Educacion Tecnica EPJA 2023 (RM 1040/2022)'),
  ('CEA', 'Belleza Integral', 'Técnico Básico', 1, 'TRATAMIENTOS CAPILARES', '• 1. ESTRUCTURA DEL CRÁNEO
• 1.1. Definición.
• 1.2. Cabeza.
• 1.3. Clasificación de los huesos del cráneo.
• 1.4. Articulaciones.
• 1.5. Salud preventiva.
• 2. ESTRUCTURA ANATÓMICA DE LA PIEL
• 2.1. Definición.
• 2.2. Composición.
• 2.3. Película hidrolipídica.
• 2.4. Tipos de piel cabelluda.
• 2.4.1. Normal.
• 2.4.2. Seca.
• 2.4.3. Seborreica.
• 2.4.4. Mixta.
• 2.5. Enfermedades de la piel cabelluda.
• 3. TRICOLOGÍA CAPILAR.
• 3.1. Definición.
• 3.2. Composición química.
• 3.3. Partes del cabello.
• 3.4. Fases de crecimiento del cabello.
• 3.5. Tipos de cabellos.
• 3.6. Color del cabello.
• 3.7. Enfermedades capilares.
• 3.7.1. Deshidratación capilar.
• 3.7.2. Alopecia.
• 3.7.3. Alteraciones del color del cabello.
• 3.7.4. Alteraciones estructurales del cabello.
• 3.7.5. Hipertricosis.
• 4. SALUD E HIGIENE CAPILAR
• 4.1. Etimología.
• 4.2. Historia.
• 4.3. El Shampoo y sus aplicaciones.
• 4.4. El acondicionador e insumos adicionales.
• 4.5. Diagnóstico y clasificación capilar.
• 4.6. Técnicas de lavado.
• 4.7. Lavado capilar de relajamiento.
• 4.8. Tratamientos capilares.
• 4.9. Masaje capilar de relajamiento.
• 4.10. Masajes terapéuticos específicos.
• 4.11. Tratamientos a base química.
• 4.12. Tratamientos a base natural.', 2, 25, 'Planes y Programas de Educacion Tecnica EPJA 2023 (RM 1040/2022)'),
  ('CEA', 'Belleza Integral', 'Técnico Básico', 2, 'CORTES DE CABELLO (VARÓN Y DAMAS)', '• 1. VISAGISMO
• 1.1. Definición.
• 1.2. Características e importancia.
• 1.3. Medición e identificación.
• 1.4. Tipos de rostro.
• 1.5. Cronometría.
• 1.6. Soluciones y recomendaciones.
• 2. TERMINOLOGÍA DE CORTE
• 2.1. Forma.
• 2.2. Partición.
• 2.3. Distribución.
• 2.4. Proyección.
• 2.5. Línea de diseño.
• 3. TÉCNICA DE ESCULPIDO
• 3.1. Definición.
• 3.2. Técnica de corte solidos.
• 3.3. Técnica de corte estables.
• 3.4. Técnica de corte móviles.
• 3.5. Gradados contra piel.
• 3.6. Texturizado.
• 3.7. Deslizantes.', 3, 25, 'Planes y Programas de Educacion Tecnica EPJA 2023 (RM 1040/2022)'),
  ('CEA', 'Belleza Integral', 'Técnico Básico', 2, 'PEINADOS DISEÑO Y CREACIÓN', '• 1. EL CABELLO Y SU RELACIÓN CON EL PEINADO
• 1.1. Características del cabello relacionadas con el peinado.
• 1.2. Fundamentos del cambio de forma: alfa y beta queratina.
• 1.3. Principios de la transformación temporal del cabello.
• 1.4. Fases del proceso de cambio de forma temporal.
• 2. VISAGISMO PARA LA SELECCIÓN DE PEINADOS
• 2.1. Análisis morfológico facial. 2.2 Tipos de cráneo y sus correcciones.
• 2.3. Tipos de cuello y sus correcciones.
• 2.4. Análisis morfológico corporal.
• 3. TÉCNICAS PARA LA REALIZACIÓN DE PEINADOS Y ACABADO
• 3.1. Elementos que influyen en el peinado.
• 3.2. Elementos del rizo.
• 3.3. Técnicas de marcado por humedad.
• 3.4. Ondas al agua.
• 3.5. Técnicas de marcado con humedad y posterior aplicación de calor.
• 3.6. Técnicas con secador de mano.
• 3.7. Moldeados y alisados térmicos.
• 3.8. Cepillos y peines térmicos.
• 3.9. Tenacillas.
• 3.10. Planchas.
• 3.11. Técnicas asociadas al peinado. 3.12 .Cosméticos de fijación.
• 3.13. Técnicas de acabados.
• 4. TÉCNICAS PARA LA REALIZACIÓN DE RECOGIDOS: TRENZADOS, ANUDADOS Y TORCIDOS
• 4.1. Historia del trenzado.
• 4.2. Introducción.
• 4.3. Técnicas para trenzados.
• 4.4. Técnicas para anudados.
• 4.5. Técnicas para torcidos.
• 4.6. Empleo de apliques y decorados.', 4, 25, 'Planes y Programas de Educacion Tecnica EPJA 2023 (RM 1040/2022)'),
  ('CEA', 'Belleza Integral', 'Técnico Básico', 3, 'EMERGENTE', '• 1. EMPLEABILIDAD
• 2. LEY DEL TRABAJO
• 3. EXTENSIONES
• 4. OTROS', 1, 25, 'Planes y Programas de Educacion Tecnica EPJA 2023 (RM 1040/2022)'),
  ('CEA', 'Belleza Integral', 'Técnico Auxiliar', 1, 'ONDULACIONES PERMANENTES', '• 1. HISTORIA DE LA ONDULACIÓN PERMANENTE
• 1.1. Historia de la permanente.
• 1.2. Evolución de las herramientas tecnológicas.
• 1.3. Evolución de los elementos químicos de la ondulación.
• 2. EL EMBOBINADO
• 2.1. Diagnóstico capilar.
• 2.2. Técnicas de embobinado.
• 2.3. Técnica de armados.
• 2.4. Tipos de herramientas.
• 3. ONDULADO QUÍMICO
• 3.1. Principios químicos.
• 3.2. Elementos químicos.
• 3.3. Técnicas de aplicación.
• 4. CUIDADOS POST ONDULACIÓN PERMANENTE
• 4.1. Cuidados de higiene.
• 4.2. Cuidados de tratamiento.
• 4.3. Cuidados térmicos.', 1, 25, 'Planes y Programas de Educacion Tecnica EPJA 2023 (RM 1040/2022)'),
  ('CEA', 'Belleza Integral', 'Técnico Auxiliar', 1, 'ALACIADOS PERMANENTES', '• 1. HISTORIA DEL ALACIADO PERMANENTE
• 1.1. Historia del alaciado.
• 1.2. Evolución de las herramientas tecnológicas.
• 1.3. Evolución de los elementos químicos de la ondulación.
• 2. EL ALACIADO CAPILAR
• 2.1. Diagnóstico capilar.
• 2.2. Técnicas de alaciado.
• 2.3. Tipos de herramientas.
• 3. QUÍMICOS PARA EL ALACIADO
• 3.1. Principios químicos.
• 3.2. Elementos químicos.
• 3.3. Técnicas de aplicación.
• 4. CUIDADOS POST ALACIADO PERMANENTE
• 4.1. Cuidados de higiene.
• 4.2. Cuidados de tratamiento.
• 4.3. Cuidados térmicos.', 2, 25, 'Planes y Programas de Educacion Tecnica EPJA 2023 (RM 1040/2022)'),
  ('CEA', 'Belleza Integral', 'Técnico Auxiliar', 2, 'ARQUITECTURA Y DISEÑO DEL CORTE', '• 1. DISEÑO BASADO EN PRINCIPIOS.
• 1.1. Definición de diseño.
• 1.2. Metodologías del diseño.
• 1.3. Modelos de diseño.
• 1.4. Diseño conceptual.
• 1.5. Herramientas de diseño.
• 1.6. Diseño colaborativo.
• 1.7. Foro de diseño.
• 1.8. Diseño de pasarela.
• 2. PRINCIPIOS DE LA FORMA
• 2.1. Definición.
• 2.2. Líneas de diseño.
• 2.3. Movimiento.
• 2.4. Elevación.
• 2.5. Sobre dirección.
• 2.6. Control de volumen.
• 3. ARQUITECTURA DE CORTE.
• 3.1. Introducción.
• 3.2. Diseños geométricos.
• 3.3. Partición uni seccional.
• 3.4. Partición bi seccional.
• 3.5. Partición multi seccional.
• 3.6. Diseño creativo.
• 3.7. Software de Belleza.
• 4. TÉCNICA DE ESCULPIDO.
• 4.1. Transiciones.
• 4.2. Transparencias.
• 4.3. Desconectados.
• 4.4. Diseños simétricos.
• 4.5. Diseños asimétricos.', 3, 25, 'Planes y Programas de Educacion Tecnica EPJA 2023 (RM 1040/2022)'),
  ('CEA', 'Belleza Integral', 'Técnico Auxiliar', 2, 'MANICURA Y PEDICURA', '• 1. HIGIENE DE MANOS Y PIES
• 1.1. Historia de la manicura.
• 1.2. Estructura anatómica de las manos y uñas.
• 1.3. Estructura anatómica del pie.
• 1.4. Enfermedades.
• 2. MANICURE
• 2.1. Técnicas de manicura.
• 2.2. Tratamientos para afecciones de las manos.
• 2.3. Tratamientos para afecciones de la uña.
• 2.4. Tratamientos naturales.
• 3. PEDICURA
• 3.1. Técnicas de pedicura
• 3.2. Tratamientos para afecciones de los pies.
• 3.3. Tratamientos para afecciones de la uña del pie.
• 3.4. Tratamientos naturales.
• 4. DECORACIÓN DE UÑAS
• 4.1. Uñas tips.
• 4.2. Uñas acrílicas.
• 4.3. Uñas gel.
• 4.4. Encapsulados.
• 5. UÑAS EN 3D', 4, 25, 'Planes y Programas de Educacion Tecnica EPJA 2023 (RM 1040/2022)'),
  ('CEA', 'Belleza Integral', 'Técnico Auxiliar', 3, 'EMERGENTE', '• 1. COMERCIALIZACIÓN DE TEJIDO DE CABELLO
• 2. PELUCAS
• 3. RASTAS
• 4. OTROS', 1, 25, 'Planes y Programas de Educacion Tecnica EPJA 2023 (RM 1040/2022)'),
  ('CEA', 'Belleza Integral', 'Técnico Medio I', 1, 'ADMINISTRACIÓN DEL SALÓN DE BELLEZA', '• 1. GESTIÓN DEL SALÓN DE BELLEZA
• 1.1. Planificación.
• 1.2. Organización.
• 1.3. Dirección.
• 1.4. Control.
• 2. PROCESOS ECONÓMICOS
• 2.1. Ingresos.
• 2.2. Egresos.
• 2.3. Presupuestos.
• 2.4. Costos fijos.
• 2.5. Costos variables.
• 2.6. Manejo de inventario.
• 3. TALENTO HUMANO
• 3.1. Reclutamiento.
• 3.2. Selección.
• 3.3. Inducción.
• 3.4. Manual de funciones.
• 3.5. Motivación del talento humano.
• 4. ATENCIÓN AL CLIENTE
• 4.1. Técnicas de captación de clientes.
• 4.2. Proceso de atención eficiente.
• 4.3. Técnicas de cierre de venta del servicio.
• 4.4. Técnicas de atención post venta.', 1, 25, 'Planes y Programas de Educacion Tecnica EPJA 2023 (RM 1040/2022)'),
  ('CEA', 'Belleza Integral', 'Técnico Medio I', 1, 'COLORIMETRÍA I', '• 1. HISTORIA DEL COLOR
• 1.1. Prehistoria.
• 1.2. Neolítico.
• 1.3. Egipto.
• 1.4. Fenicios.
• 1.5. Visión de algunos personajes importantes de la historia sobre el color.
• 1.6. Leonardo Da Vinci.
• 1.7. Johann Geothe.
• 1.8. Isaac Newton.
• 2. PERCEPCIÓN DEL COLOR
• 2.1. El color.
• 2.2. Círculo cromático.
• 2.3. Colores primarios, secundarios y terciarios.
• 2.4. Adición del color.
• 2.5. Sustracción del color.
• 2.6. Neutralización.
• 3. ATRIBUTOS DEL COLOR
• 3.1. Alturas de tono.
• 3.2. Reflejos.
• 3.3. Leyes del color.
• 3.4. Armonía del color.
• 3.5. El pH.
• 4. QUÍMICA DEL COLOR
• 4.1. El peróxido de hidrogeno para el cabello.
• 4.2. Tintes permanentes, semi permanentes, fantasía.
• 4.3. Tipos de mezclas.
• 4.4. Diagnóstico.
• 4.5. Elección de color la tonalidad de la piel.', 2, 25, 'Planes y Programas de Educacion Tecnica EPJA 2023 (RM 1040/2022)'),
  ('CEA', 'Belleza Integral', 'Técnico Medio I', 2, 'DECOLORACIÓN Y PRE- REPIGMENTACIÓN CAPILAR', '• 1. TÉCNICAS DE DECOLORACIÓN
• 1.1. Diagnóstico.
• 1.2. Técnicas de aplicación primerizas.
• 1.3. Técnica de retoque de raíz. 1.4. Técnica de crecimiento pronunciado.
• 1.5. Técnica de tono sobre tono.
• 2. HERRAMIENTAS E INSUMOS DE LA DECOLORACIÓN
• 2.1. Insumos químicos.
• 2.2. Tipos de mezcla.
• 2.3. Herramientas y materiales.
• 2.4. Seguridad en los procedimientos.
• 3. DECOLORACIÓN CAPILAR
• 3.1. Técnicas de decoloración.
• 3.2. Cuidados post decoloración.
• 3.3. Sellado de color.
• 3.4. Cuidados post decoloración.
• 4. PRE PIGMENTACIÓN CAPILAR
• 4.1. Técnicas de pre pigmentación de canas.
• 4.2. Pre pigmentación de colores desgastados.
• 4.3. Sellado de tono deseo.
• 4.4. Cuidados post pigmentación.', 3, 25, 'Planes y Programas de Educacion Tecnica EPJA 2023 (RM 1040/2022)'),
  ('CEA', 'Belleza Integral', 'Técnico Medio I', 2, 'COLORIMETRÍA II', '• 1. TÉCNICAS DE COLORACIÓN
• 1.1. Diagnóstico.
• 1.2. Técnicas de aplicación de primerizas.
• 1.3. Técnicas de retoque de raíz.
• 1.4. Técnicas de crecimiento pronunciado.
• 1.5. Técnicas de tono sobre tono.
• 2. CON TURING (CONTORNEADO)
• 2.1. Análisis de la estructura del rostro.
• 2.2. Elección de colores contrastantes.
• 2.3. Técnicas bicolor.
• 2.4. Técnicas tricolor.
• 3. TINTES EN 3D
• 3.1. Estudio de la forma del cráneo.
• 3.2. Seccionamiento capilar.
• 3.3. Combinación de colores.
• 3.4. Creación de volumen.
• 3.5. Disminución de volumen.
• 4. TRITURACIÓN ARTÍSTICA
• 4.1. Balayage.
• 4.2. Californianos.
• 4.3. Cat eyes.
• 4.4. Paint.', 4, 25, 'Planes y Programas de Educacion Tecnica EPJA 2023 (RM 1040/2022)'),
  ('CEA', 'Belleza Integral', 'Técnico Medio I', 3, 'EMPRENDIMIENTO PRODUCTIVO', '', 1, 25, 'Planes y Programas de Educacion Tecnica EPJA 2023 (RM 1040/2022)'),
  ('CEA', 'Belleza Integral', 'Técnico Medio II', 1, 'COSMÉTICA FACIAL', '• 1. LA PIEL
• 1.1. Definición.
• 1.2. Estructura de la piel.
• 1.3. Tipos de piel.
• 1.4. Tonos de piel.
• 2. ENFERMEDADES DE LA PIEL
• 2.1. Introducción.
• 2.2. Pigmentación de la piel.
• 2.3. Dermatitis o eczemas.
• 2.4. Infecciones micóticas de la piel.
• 2.5. Lesiones en la piel por efectos solares.
• 2.6. Acné.
• 2.7. Pitiriasis, rosácea.
• 3. HERRAMIENTAS E INSUMOS DE CUIDADO FACIAL
• 3.1. Introducción.
• 3.2. Herramientas y equipos.
• 3.3. Tratamientos naturales.
• 3.4. Tratamientos Químicos
• 3.5. Cuidados y recomendaciones
• 4. CUIDADOS DE LA PIEL
• 4.1. Mascarillas terapéuticas base química.
• 4.2. Mascarillas terapéuticas base natural.
• 4.3. Cuidados post depilación.
• 4.4. Cuidados diarios.', 1, 25, 'Planes y Programas de Educacion Tecnica EPJA 2023 (RM 1040/2022)'),
  ('CEA', 'Belleza Integral', 'Técnico Medio II', 1, 'COSMETOLOGÍA Y MAQUILLAJE I', '• 1. HERRAMIENTAS E INSUMOS DE COSMIATRÍA
• 1.1. Introducción.
• 1.2. Herramientas y equipos.
• 1.3. Tratamientos naturales.
• 1.4. Tratamientos químicos.
• 1.5. Cuidados y recomendaciones.
• 2. LIMPIEZA FACIAL
• 2.1. Herramientas e insumos.
• 2.2. Técnicas de limpieza profunda de la piel.
• 2.3. Tratamientos no invasivos.
• 2.4. Tratamientos naturales.
• 3. TRATAMIENTOS FACIALES
• 3.1. Introducción.
• 3.2. Diagnóstico.
• 3.3. Reflexología facial.
• 3.4. Peeling facial.
• 3.5. Masajes faciales.
• 3.6. Yoga facial.
• 4. EPILACIÓN Y DEPILACIÓN
• 4.1. Historia de la epilación y depilación.
• 4.2. Técnicas de epilación y depilación.
• 4.3. Epilación y depilación mecánica.
• 4.4. Definición de epilación láser.', 2, 25, 'Planes y Programas de Educacion Tecnica EPJA 2023 (RM 1040/2022)'),
  ('CEA', 'Belleza Integral', 'Técnico Medio II', 2, 'COSMETOLOGÍA Y MAQUILLAJE II', '• 1. HISTORIA DE LA COSMETOLOGÍA
• 1.1. Prehistoria.
• 1.2. Grandes civilizaciones.
• 1.3. Grandes mujeres y varones de la historia y su belleza.
• 1.4. Secretos ancestrales de belleza de la mujer.
• 1.5. Herramientas e insumos.
• 2. TÉCNICAS DE MAQUILLAJE PERMANENTE
• 2.1. Elementos químicos.
• 2.2. Herramientas sintéticas.
• 2.3. Herramientas naturales.
• 2.4. Apliques y decorados.
• 2.5. Preparación de la piel.
• 2.6. Rizado y tinte de pestañas.
• 2.7. Lifting de pestañas.
• 2.8. Microblanding.
• 2.9. Laminado y tinte de cejas.
• 3. TÉCNICAS DE MAQUILLAJE
• 3.1. Técnicas de maquillaje.
• 3.1.1. Anglosajón. 3.1.2.Hindú. 3.1.3.Gótico. 3.1.4..Árabe.
• 3.2. Contouring.
• 3.3. Maquillaje de fantasía.
• 4. BODY PAINT
• 4.1. Historia del body Paint.
• 4.2. Técnicas Paint.
• 4.3. Definiciones y diseños.
• 4.4. Aerógrafos y herramientas.
• 4.5. Insumos hipoalergénicos.', 3, 25, 'Planes y Programas de Educacion Tecnica EPJA 2023 (RM 1040/2022)'),
  ('CEA', 'Belleza Integral', 'Técnico Medio II', 2, 'COSMÉTICA CORPORAL', '• 1. HERRAMIENTAS E INSUMOS
• 1.1. Introducción.
• 1.2. Herramientas y equipos.
• 1.3. Productos naturales.
• 1.4. Productos químicos.
• 1.5. Precauciones y recomendaciones.
• 2. TRATAMIENTOS QUÍMICOS, NATURALES Y CORPORALES
• 2.1. Definición.
• 2.2. Identificación de lípidos y líquidos corporales.
• 2.3. Gel reductor cálido.
• 2.4. Gel frío tonificante.
• 2.5. Drenaje linfático.
• 2.6. Electroestimulación.
• 3. TÉCNICAS DE EMBELLECIMIENTO CORPORAL
• 3.1. Definición.
• 3.2. Diagnósticos.
• 3.3. Medidas e índices corporales.
• 3.4. Técnicas modeladoras.
• 3.5. Masoterapia.
• 4. MASAJES DE RELAJACIÓN
• 4.1. Dorsales.
• 4.2. Descontracturantes
• 4.3. Reflexoterapia (masajes en los pies).
• 4.3.1. Recomendaciones.', 4, 25, 'Planes y Programas de Educacion Tecnica EPJA 2023 (RM 1040/2022)'),
  ('CEA', 'Belleza Integral', 'Técnico Medio II', 3, 'MODALIDAD DE GRADUACIÓN', '', 1, 25, 'Planes y Programas de Educacion Tecnica EPJA 2023 (RM 1040/2022)'),
  ('CEA', 'Construcción Civil', 'Técnico Básico', 1, 'MATEMÁTICA APLICADA', '• 1. MATEMÁTICA APLICADA EN LOS PROCESOS DE CONSTRUCCIÓN
• 1.1. Las matemáticas en nuestras culturas.
• 1.2. Instrumentos de medición.
• 2. SISTEMA INTERNACIONAL DE MEDIDAS
• 2.1. Sistema métrico decimal.
• 2.2. Sistema Inglés.
• 3. TIPOS DE MEDICIONES
• 3.1. Medición por longitud.
• 3.2. Medición por superficie.
• 3.3. Medición por volumen.
• 3.4. Mediciones específicas.
• 3.5. Conversión de unidades de medida.
• 4. REGLA DE TRES EN PROCESO DE CONSTRUCCIÓN
• 4.1. Regla de tres simple directa.
• 4.2. Regla de tres simple inversa.
• 4.3. Cálculo de pendientes, parábola.', 1, 25, 'Planes y Programas de Educacion Tecnica EPJA 2023 (RM 1040/2022)'),
  ('CEA', 'Construcción Civil', 'Técnico Básico', 1, 'DIBUJO TÉCNICO', '• 1. INTRODUCCIÓN AL DIBUJO
• 1.1. Instrumentos, materiales, equipos de computación.
• 1.2. Tipos de dibujo.
• 1.3. Valoración de la expresión gráfica y su aplicación.
• 1.4. Instrumentos y materiales utilizados.
• 2. CROQUIS
• 2.1. El trazado a mano alzada.
• 2.2. Ideogramas, bocetos y esquemas gráficos.
• 2.3. Croquis de relevamientos.
• 2.4. Uso y aplicación.
• 3. DIMENSIONAMIENTO Y ACOTADO
• 3.1. Escalas.
• 3.2. Ampliaciones y reducciones.
• 3.3. Acotamiento.
• 3.4. Formas de acotar: Parciales y totales.
• 4. SISTEMAS DE REPRESENTACIÓN GRÁFICA
• 4.1. Proyecciones ortogonales.
• 4.2. Proyecciones axométricas.
• 4.3. Proyecciones cónicas.
• 4.4. Tipos de perspectivas axonométricas.
• 4.4.1. Dimétrico.
• 4.4.2. Trimétrico.
• 4.4.3. Isométrica.
• 4.4.4. Ejercicios de aplicación.
• 5. INTERPRETACIÓN Y LECTURA DE PLANOS
• 5.1. Simbología.
• 5.2. Plantas, elevaciones, cortes.
• 6. DIBUJO TÉCNICO ARQUITECTÓNICO
• 6.1. Componentes del dibujo técnico arquitectónico “Planos”.
• 6.2. Planta.
• 6.3. Emplazamiento.
• 6.4. Plano de cimentación.
• 6.5. Plano de cubiertas.
• 6.6. Fachadas, elevaciones o alzados.
• 6.7. Cortes o secciones.
• 6.8. Carimbo: representación gráfica de viviendas, edificios y otros.
• 7. INTRODUCCIÓN A LA MAQUETERÍA
• 7.1. Definición de maqueta.
• 7.2. Materiales y herramientas.
• 7.3. Construcción de maquetas: Trazado, cortado y armado.
• 7.4. Composiciones volumétricas.
• 7.5. El color y la textura en la marquetería: Maquetas monocromáticas, bicromáticos y polícromaticas.', 2, 25, 'Planes y Programas de Educacion Tecnica EPJA 2023 (RM 1040/2022)'),
  ('CEA', 'Construcción Civil', 'Técnico Básico', 2, 'MATERIALES DE CONSTRUCCIÓN', '• 1. INTRODUCCIÓN
• 1.1. Reseña histórica de los materiales de construcción.
• 1.2. Definición y definiciones de los materiales de construcción.
• 1.3. Clasificación de los materiales de construcción.
• 2. MATERIALES PÉTREOS
• 2.1. Tipos de rocas.
• 2.1.1. Eruptivas.
• 2.1.2. Sedimentarias.
• 2.1.3. Metamórficas.
• 2.2. Materiales cerámicos.
• 3. AGREGADOS
• 3.1. Agregado grueso.
• 3.2. Agregado fino.
• 3.3. Procedencia.
• 3.4. Importancia en la construcción.
• 4. AGLOMERANTES
• 4.1. Cal.
• 4.2. Cemento.
• 4.3. Yeso.
• 5. MORTEROS Y HORMIGONES
• 5.1. Definición de mortero.
• 5.2. Tipos de mortero.
• 5.3. Definición de hormigones.
• 5.4. Tipos de hormigones.
• 5.5. Usos en la construcción.
• 6. MATERIALES ORGÁNICOS
• 6.1. La madera.
• 6.2. El bambú.
• 6.3. La paja.
• 7. MATERIALES CERÁMICOS
• 7.1. Ladrillos.
• 7.2. Tejas.
• 7.3. Cerámicas.
• 7.4. Revestimientos.
• 8. MATERIALES METÁLICOS - FERROSOS Y NO FERROSOS
• 8.1. Hierro.
• 8.2. Aluminio.
• 9. PVC -PLÁSTICOS Y POLÍMEROS
• 9.1. P.V.C.
• 9.2. Chapas plásticas.
• 10. TIPOS DE PINTURAS Y BARNICES
• 10.1. Definición de pinturas.
• 10.2. Clasificación de pinturas.
• 10.3. Definición de barnices.
• 10.4. Clasificación de barnices.
• 10.5. Diluyentes.
• 10.6. Secantes.
• 11. NUEVOS TIPOS DE MATERIALES
• 11.1. Propiedades.
• 11.2. Usos y aplicaciones.', 3, 25, 'Planes y Programas de Educacion Tecnica EPJA 2023 (RM 1040/2022)'),
  ('CEA', 'Construcción Civil', 'Técnico Básico', 2, 'TECNOLOGÍA EN EQUIPOS DE CONSTRUCCIÓN', '• 1. INTRODUCCIÓN
• 1.1. Importancia.
• 1.2. Definición.
• 2. CLASIFICACIÓN DE HERRAMIENTAS Y EQUIPOS DE CONSTRUCCIÓN.
• 2.1. Herramientas manuales.
• 2.2. Herramientas mecánicas.
• 2.3. Herramientas eléctricas.
• 2.4. Herramientas de medición y nivelación.
• 2.5. Herramientas de acabado (Pinturas y barnices).
• 3. CLASIFICACIÓN DE MAQUINARIA Y EQUIPO DE CONSTRUCCIÓN
• 3.1. Equipos pesados.
• 3.1.1. Equipo de movimiento de tierras.
• 3.1.2. Equipo para excavaciones.
• 3.4. Equipo para transporte.
• 3.5. Equipo para acabado de superficies.
• 3.6. Equipo para producción de agregados.
• 3.2. Equipos livianos.
• 3.2.1. Mezcladora de hormigón.
• 3.2.2. Vibradora. 3.2.3.Guinche
• 3.2.4. Partillo percutor.
• 3.2.5. Compactadora manual (Vibro apisonador).
• 3.2.6. Rodillo y plancha vibratorio.
• 3.2.7. Regla vibratoria.
• 3.2.8. Pulidora de piso.
• 3.3. Mantenimiento de maquinaria y equipo de construcción.
• 3.3.1. Mantenimiento preventivo.
• 3.3.2. Mantenimiento programado.', 4, 25, 'Planes y Programas de Educacion Tecnica EPJA 2023 (RM 1040/2022)'),
  ('CEA', 'Construcción Civil', 'Técnico Básico', 3, 'EMERGENTE', '• 1. HIGIENE Y SEGURIDAD INDUSTRIAL
• 2. PINTURA
• 3. COLOCADO DE AZULEJOS
• 4. OTROS', 1, 25, 'Planes y Programas de Educacion Tecnica EPJA 2023 (RM 1040/2022)'),
  ('CEA', 'Construcción Civil', 'Técnico Auxiliar', 1, 'MECÁNICA DE SUELOS', '• 1. INTRODUCCIÓN
• 1.1. Formación de los suelos.
• 1.2. Características de los suelos.
• 1.3. Representación gráfica de un suelo.
• 2. PROSPECCIONES DE CAMPO
• 2.1. Exploraciones del subsuelo.
• 2.2. Investigación del sitio.
• 2.3. Métodos de exploración y perforaciones en el campo.
• 2.4. Procedimiento para muestreo de suelo.
• 2.5. Muestras alteradas e inalteradas.
• 2.6. Preparación de registros de perforaciones.
• 2.7. Informe de la exploración del subsuelo.
• 3. RELACIONES GRAVIMÉTRICAS Y VOLUMÉTRICAS DE LOS SUELOS
• 3.1. Relaciones volumétricas y gravimétricas.
• 3.2. Relaciones entre peso específico, relación de vacíos, contenido de agua y densidad de los sólidos.
• 3.3. Compacidad relativa.
• 3.4. Índice de liquidez.
• 3.5. Carta de plasticidad.
• 3.6. Ejercicios de plasticidad.
• 4. RECONOCIMIENTO Y CLASIFICACIÓN DE SUELOS
• 4.1. Fases del suelo.
• 4.2. Estructura del suelo.
• 4.3. Preparación de muestras para los análisis granulométricos.
• 4.4. Análisis granulométrico método AASHTO, SUCS, y otras normas.
• 4.5. Límites de Atterberg.
• 4.6. Clasificación de suelos.
• 5. ENSAYO DE SUELOS
• 5.1. Contenido de humedad.
• 5.2. Peso especifico.
• 5.3. Análisis granulométrico.
• 5.4. Densidades en sitio.
• 5.5. Humedad óptima y densidad máxima.', 1, 25, 'Planes y Programas de Educacion Tecnica EPJA 2023 (RM 1040/2022)'),
  ('CEA', 'Construcción Civil', 'Técnico Auxiliar', 1, 'COSTOS Y PRESUPUESTOS I', '• 1. INTRODUCCIÓN
• 1.1. Generalidades.
• 1.2. Sistemas de trabajo.
• 1.3. Estudio de la documentación.
• 1.4. Pasos para efectuar un cómputo métrico.
• 2. ANÁLISIS DE PRECIOS UNITARIOS
• 2.1. Materiales de construcción.
• 2.2. Mano de obra.
• 2.3. Herramientas y equipo.
• 2.4. Rendimientos.
• 2.5. Gastos generales.
• 2.6. Utilidad.
• 2.7. Impuestos.
• 2.8. Planillas.
• 3. CÓMPUTOS MÉTRICOS
• 3.1. Identificación de un ítem.
• 3.2. Cubicación.
• 3.3. Planillas.', 2, 25, 'Planes y Programas de Educacion Tecnica EPJA 2023 (RM 1040/2022)'),
  ('CEA', 'Construcción Civil', 'Técnico Auxiliar', 2, 'PROCESOS CONSTRUCTIVOS I', '• 1. INTRODUCCIÓN
• 1.1. Generalidades.
• 1.2. Fases del Proceso Constructivo.
• 1.3. Herramientas y equipo.
• 2. SISTEMAS CONSTRUCTIVOS ESTRUCTURALES
• 2.1. Conceptualización.
• 2.2. Clasificación.
• 2.3. Sistemas constructivos estructurales.
• 2.3.1. Conceptualización.
• 2.3.2. Clasificación.
• 3. OBRAS PRELIMINARES
• 3.1. Reconocimiento del terreno.
• 3.2. Instalación de faenas.
• 4. TRAZADO Y REPLANTEO
• 4.1. Plano de ejes.
• 4.2. Replanteo manual.
• 4.3. Replanteo con equipos .
• 4.4. Trazado.
• 4.5. Materiales y herramientas.
• 5. EXCAVACIONES Y CIMENTACIONES
• 5.1. Tipos de excavaciones.
• 5.2. Cimentación corrida.
• 5.3. Cimentación aislada.
• 5.4. Cimentaciones especiales.
• 5.5. Losa de fundación.
• 5.6. Pilotes.
• 5.7. Materiales y herramientas.
• 6. SOBRECIMIENTO E IMPERMEABILIZACIÓN
• 6.1. Tipos de sobrecimiento.
• 6.2. Tipos de impermeabilización.
• 6.3. Materiales y herramientas.
• 7. CERRAMIENTOS VERTICALES
• 7.1. Definición de cerramientos.
• 7.2. Tipos de muro.
• 7.3. Tipos de aparejos.
• 7.4. Materiales y herramientas.
• 8. ESTRUCTURAS DE HORMIGÓN ARMADO
• 8.1. Zapatas.
• 8.2. Columnas.
• 8.3. Vigas.
• 8.4. Materiales y herramientas.', 3, 25, 'Planes y Programas de Educacion Tecnica EPJA 2023 (RM 1040/2022)'),
  ('CEA', 'Construcción Civil', 'Técnico Auxiliar', 2, 'TECNOLOGÍA DEL HORMIGÓN', '• 1. INTRODUCCIÓN
• 1.1. Generalidades.
• 1.2. El hormigón como material de construcción.
• 2. MATERIALES COMPONENTES DEL HORMIGÓN
• 2.1. Cementos.
• 2.2. Clasificación.
• 2.3. Cementos de la clase Pórtland.
• 2.4. Propiedades químicas, físicas y mecánicas.
• 2.5. Agua, de amasado y de curado.
• 2.6. Áridos, arena, grava, granulometría., parábola de fuller de bolomey.
• 2.7. Módulo granulométrico.
• 2.8. Aditivos, acelerantes, retardadores, plastificantes, inclusores de aire, otros.
• 3. ENSAYO DEL CEMENTO Y AGREGADOS
• 3.1. Peso específico del cemento.
• 3.2. Consistencia normal del cemento.
• 3.3. Tiempo de fraguado del cemento.
• 3.4. Granulometría.
• 3.5. Peso Específico del agregado grueso y fino.
• 3.6. Porcentaje de absorción del agregado grueso y fino.
• 3.7. Desgaste del agregado grueso.
• 4. DOSIFICACIÓN DE MEZCLAS
• 4.1. Determinación de la resistencia media.
• 4.2. Determinación de la relación agua /cemento.
• 4.3. Determinación del tamaño máximo del agregado.
• 4.4. Consistencia del hormigón.
• 4.5. Dosificación de hormigones.
• 4.6. Método A.C.I.
• 4.7. Correcciones y ensayos.
• 5. PROPIEDADES DEL HORMIGÓN
• 5.1. Propiedades del hormigón fresco.
• 5.2. Propiedades del hormigón endurecido.
• 5.3. Retracción del hormigón.
• 5.4. Características mecánicas del hormigón.
• 5.5. Durabilidad del hormigón.
• 6. ENSAYOS DEL HORMIGÓN
• 6.1. Ensayo del hormigón fresco.
• 6.2. Métodos RILEM de ensayos mecánicos.
• 6.3. Extracción y ensayo de probetas testigo.
• 6.4. Ensayos no destructivos.
• 6.5. Ensayos de control de calidad del hormigón.
• 7. PREPARACIÓN PUESTA EN OBRA Y CURADO
• 7.1. Preparación del hormigón.
• 7.2. Transporte del hormigón.
• 7.3. Empleo del hormigón preparado.
• 7.4. Puesta en obra del hormigón.
• 7.5. Juntas de hormigón.
• 7.6. Curado del hormigón.
• 8. CONTROL DE CALIDAD EN OBRA ISSO
• 8.1. Ensayos del hormigón fresco.
• 8.2. Ensayos in situ.
• 8.3. Consistencia del hormigón.
• 8.4. Obtención de núcleos.
• 9. HORMIGONES ESPECIALES
• 9.1. Hormigones lanzados.
• 9.2. Hormigones refractarios.
• 9.3. Hormigones masivos.', 4, 25, 'Planes y Programas de Educacion Tecnica EPJA 2023 (RM 1040/2022)'),
  ('CEA', 'Construcción Civil', 'Técnico Auxiliar', 3, 'EMERGENTE', '• 1. OFIMÁTICA BÁSICA
• 2. RESTAURACIONES
• 3. CIELOS FALSOS
• 4. OTROS', 1, 25, 'Planes y Programas de Educacion Tecnica EPJA 2023 (RM 1040/2022)'),
  ('CEA', 'Construcción Civil', 'Técnico Medio I', 1, 'LEGISLACIÓN EN LA CONSTRUCCIÓN', '• 1. LEGISLACIÓN EN LA CONSTRUCCIÓN
• 1.2. Introducción.
• 1.1. Generalidades.
• 2. LEGISLACIÓN LABORAL
• 2.1. Derecho público y privado.
• 2.2. Constitución Política del Estado.
• 2.3. Poderes nacionales, provinciales y municipales.
• 2.4. Leyes.
• 2.5. Decretos.
• 2.6. Ordenanzas.
• 2.7. Sociedades.
• 2.8. Contratos.
• 3. EJERCICIO PROFESIONAL
• 3.1. Responsabilidad profesional.
• 3.2. Avalúos y Peritaje.
• 4. LICITACIONES Y CONTRATACIONES
• 4.1. Normas básicas de administración.
• 4.2. Sistema de administración de bienes y servicios.
• 4.3. Licitaciones y contrataciones.
• 4.4. Normas básicas de administración.
• 5. LEGISLACIÓN SOCIAL, PENSIONES Y SEGURO
• 6. LEGISLACIÓN LABORAL
• 6.1. Definición.
• 6.2. Derecho individual del trabajo.
• 6.3. Relación laboral; empleador y trabajador.
• 6.4. Elementos fundamentales del derecho laboral.
• 6.4.1. Contrato de trabajo.
• 6.4.2. Jornada laboral.
• 6.4.3. Suspensión del contrato de trabajo.
• 6.4.4. Seguridad Industrial.
• 7. SEGURIDAD SOCIAL
• 7.1. Caja Nacional de Salud.
• 8. PRESTACIÓN DE VALORES Y PENSIONES
• 8.1. Fondos del sistema integral de pensiones.
• 8.2. Sistema integral de pensiones.
• 9. PRESTACIÓN DE INVALIDEZ.
• 10. PENSIONES POR MUERTE.
• 11. ENTIDAD ENCARGADA DE CALIFICAR.
• 12. COBERTURA DEL ENTE GESTOR DE SALUD.', 1, 25, 'Planes y Programas de Educacion Tecnica EPJA 2023 (RM 1040/2022)'),
  ('CEA', 'Construcción Civil', 'Técnico Medio I', 1, 'COSTOS Y PRESUPUESTOS II', '• 1. INTRODUCCIÓN
• 1.1. Generalidades.
• 1.2. Sistemas de trabajo.
• 2. PRESUPUESTO
• 2.1. Por comparación.
• 2.2. Por análisis de precios unitarios.
• 2.3. Planillas.
• 3. ESPECIFICACIONES TÉCNICAS
• 3.1. Identificación del ítem.
• 3.2. Descripción del ítem.
• 3.3. Procesos constructivos.
• 3.4. Unidad de cómputos.
• 4. SISTEMAS DE CONTROL
• 4.1. Diagrama de barras.
• 4.2. Gantt.
• 4.3. Pert.
• 4.4. C.P.M.
• 4.5. Ruta crítica.
• 5. SOFTWARE ESPECIALIZADO
• 5.1. Planilla electrónica ACPP).', 2, 25, 'Planes y Programas de Educacion Tecnica EPJA 2023 (RM 1040/2022)'),
  ('CEA', 'Construcción Civil', 'Técnico Medio I', 2, 'PROCESOS CONSTRUCTIVOS II', '• 1. INTRODUCCIÓN
• 1.1. Generalidades.
• 1.2. Fases del proceso constructivo.
• 1.3. Herramientas y equipos.
• 2. OBRA FINA
• 2.1. Definición.
• 2.2. Planificación.
• 3. REVOQUES Y ENLUCIDOS
• 3.1. Revoques interiores.
• 3.2. Revoques exteriores.
• 3.3. Uso y aplicaciones.
• 4. REVESTIMIENTOS DE PISOS Y MUROS
• 4.1. Tipos de revestimientos de pisos.
• 4.2. Tipos de revestimiento de muros.
• 4.3. Revestimientos especiales.
• 5. PLAFONES
• 5.1. Definición.
• 5.2. Materiales.
• 5.3. Usos y aplicaciones.
• 6. CERRAMIENTOS HORIZONTALES
• 6.1. Definición.
• 6.2. Tipos de cerramientos horizontales.
• 6.3. Losa llena de hormigón armado.
• 6.4. Losa aligerada.
• 6.5. Materiales y herramientas.
• 7. CUBIERTAS
• 7.1. Definición.
• 7.2. Tipos de cubierta.
• 7.3. Materiales y herramientas.', 3, 25, 'Planes y Programas de Educacion Tecnica EPJA 2023 (RM 1040/2022)'),
  ('CEA', 'Construcción Civil', 'Técnico Medio I', 2, 'DIBUJO DE ESPECIALIDAD', '• 1. PLANOS TÉCNICOS Y SU INTERPRETACIÓN
• 1.1. Simbología y normas.
• 1.2. Planos estructurales.
• 1.3. Planos hidrosanitarios.
• 1.4. Planos eléctricos.
• 1.5. Planos de instalaciones especiales.
• 1.6. Planos de detalles constructivos.
• 2. AUTO CAD - DIBUJO ARQUITECTÓNICO COMPUTARIZADO AUTOCAD (2D)
• 2.1. Uso de herramientas de dibujo y modificación.
• 2.2. Aplicación de comandos en un plano arquitectónico.
• 2.2.1. Plano de planta.
• 2.2.2. Plano de emplazamiento.
• 2.2.3. Plano de cimentación.
• 2.2.4. Plano de elevaciones y alzados.
• 2.2.5. Plano de cortes o secciones.
• 2.2.6. Planos de carpintería.
• 2.2.7. Plano de detalles constructivos.
• 3. CONFIGURACIÓN, ARMADO Y PLOTEADO DE PLANOS
• 3.1. Configuración del Layout.
• 3.2. Configuración de la hoja y carimbo.', 4, 25, 'Planes y Programas de Educacion Tecnica EPJA 2023 (RM 1040/2022)'),
  ('CEA', 'Construcción Civil', 'Técnico Medio I', 3, 'EMPRENDIMIENTO PRODUCTIVO', '', 1, 25, 'Planes y Programas de Educacion Tecnica EPJA 2023 (RM 1040/2022)'),
  ('CEA', 'Construcción Civil', 'Técnico Medio II', 1, 'CONSTRUCCIÓN EN MADERA Y METAL', '• 1. INTRODUCCIÓN
• 1.1. Generalidades.
• 2. LA MADERA DE CONSTRUCCIÓN Y SUS CARACTERÍSTICAS
• 2.1. Importancia.
• 2.2. La madera.
• 2.3. Partes de la madera.
• 2.4. Defectos de la madera.
• 2.5. Secado de la madera.
• 2.6. Utilidad de la madera.
• 3. ENSAMBLE POR CLAVETEADO
• 3.1. Generalidades
• 3.2. Tipos de punto y secciones de vástago
• 3.3. Espesores mínimos de penetración de clavos
• 4. ESPACIAMIENTOS MÍNIMOS CARACTERÍSTICAS Y TIPOS
• 5. ENSAMBLE POR AJUSTE
• 5.1. Generalidades.
• 5.2. Arandelas.
• 5.3. Tipos de perno y tirafondos.
• 5.4. Espaciamientos mínimos.
• 5.5. Ensambles especiales.
• 6. ENSAMBLADURAS RETICULARES DE MADERA
• 6.1. Tipos de uniones en cercha.
• 7. ENCOFRADOS, CIMBRAS Y ANDAMIOS
• 7.1. Generalidades.
• 7.2. Vigas.
• 7.3. Losas.
• 7.4. Columnas.
• 8. ACERO ESTRUCTURAL
• 8.1. Generalidades.
• 8.2. El acero como material estructural.
• 8.3. Módulo de elasticidad.
• 8.4. Módulo cortante.
• 8.5. Coeficiente de expansión térmica.
• 8.6. Perfiles.
• 8.7. Códigos de diseño estructural.
• 9. ELEMENTOS DE UNIÓN METÁLICOS, CEMENTO, PLÁSTICOS
• 9.1. Remaches y conexiones remachadas.
• 9.2. Conexiones de vigas y columnas.
• 9.3. Conexiones soldadas.
• 9.4. Electrodos.
• 9.5. Tipos de junta y soldadura.', 1, 25, 'Planes y Programas de Educacion Tecnica EPJA 2023 (RM 1040/2022)'),
  ('CEA', 'Construcción Civil', 'Técnico Medio II', 1, 'INSTALACIÓN SANITARIA', '• 1. INTRODUCCIÓN
• 1.1. Generalidades.
• 2. HERRAMIENTAS Y EQUIPO DE PLOMERÍA
• 2.1. Generalidades.
• 2.2. Tarrajas, equipo de soldar, juego de llaves
• 3. ACCESORIOS DE PLOMERÍA
• 3.1. Materiales para los accesorios.
• 3.2. Accesorios comunes para instalar tubos y cañerías.
• 3.3. Codo.
• 3.4. Codo de calle.
• 3.5. Te.
• 3.6. Cruz.
• 3.7. Adaptador.
• 3.8. Casquillo.
• 3.9. Unión.
• 3.10. Boquilla.
• 3.11. Accesorios comunes para los sistemas de plomería.
• 3.12. Accesorios hidráulicos.
• 4. SISTEMA DE AGUA
• 4.1. Sistema de agua doméstica.
• 4.2. Abastecimiento de agua potable.
• 4.3. Fuente de agua fría.
• 4.4. Abastecimiento de agua caliente.
• 4.5. Accesorios y aplicaciones.
• 5. MATERIALES DE TUBERÍA
• 5.1. Acero.
• 5.2. Cobre.
• 5.3. Plásticos.
• 5.4. PVC/CPVC:
• 5.4.1. PBT.
• 5.4.2. PEX.
• 5.4.3. Polytanks.
• 5.4.4. Aqua–cono.
• 5.4.5. Cido como PEX–AI–PEX.
• 6. DRENAJE Y FONTANERÍA
• 6.1. Propósito.
• 6.2. Fontanería de respiradero de drenaje.
• 7. AGUA MUNICIPAL Y TRATAMIENTO DE AGUAS RESIDUALES
• 7.1. Definición.
• 7.2. Tratamiento de las aguas residuales en países en vías de desarrollo.
• 8. INSTALACIONES DE PLOMERÍA
• 8.1. Agua.
• 8.2. Gas.
• 8.3. Electricidad.
• 8.4. Segunda limpieza de construcción.
• 9. MANUALES DE FONTANERÍA
• 9.1. Cálculo de trabajos y reparación de averías.
• 9.2. Materiales, elementos e instalaciones.', 2, 25, 'Planes y Programas de Educacion Tecnica EPJA 2023 (RM 1040/2022)'),
  ('CEA', 'Construcción Civil', 'Técnico Medio II', 2, 'INSTALACIONES ELÉCTRICAS Y ESPECIALES', '• 1. INTRODUCCIÓN
• 1.1. Generalidades.
• 2. INSTALACIONES ELÉCTRICAS DOMICILIARIAS- COMERCIALES
• 2.1. Luminotecnia.
• 2.2. Tipos de corriente eléctrica.
• 2.3. Sistema de distribución domiciliaria.
• 2.4. Sistema de iluminación.
• 2.5. Sistema de toma corrientes.
• 2.6. Sistema de fuerza.
• 2.7. Materiales eléctricos y métodos de instalación.
• 3. INSTALACIONES DE SISTEMAS DE BAJA TENSIÓN
• 3.1. Portero electrónico.
• 3.2. T.V. cable.
• 3.3. Teléfono.
• 3.4. Intercomunicador
• 4. INSTALACIONES DE AGUA CALIENTE
• 4.1. Sistema de instalación de agua caliente.
• 4.2. Calefón solar.
• 4.3. Calefón eléctrico.
• 4.4. Calefón a gas.
• 4.5. Materiales.
• 5. INSTALACIONES DE GAS
• 5.1. Característica y composición de los gases.
• 5.2. El gas natural: transporte, almacenamiento y distribución.
• 5.3. Sistema de distribución domiciliaria.
• 5.4. Acometida.
• 5.5. Gabinete de regulación.
• 5.6. Contadores.
• 5.7. Red de distribución.
• 5.8. Diseño de la red.
• 5.9. En perspectiva isométrica.
• 5.10. Reglamentación.
• 5.11. Guía práctica del instalador.
• 6. ACONDICIONAMIENTO AMBIENTAL
• 6.1. Ventilación.
• 6.2. Calefacción.
• 7. INSTALACIÓN DE ASCENSORES Y ESCALERAS MECÁNICAS
• 7.1. Conceptualización.', 3, 25, 'Planes y Programas de Educacion Tecnica EPJA 2023 (RM 1040/2022)'),
  ('CEA', 'Construcción Civil', 'Técnico Medio II', 2, 'DIRECCIÓN Y ADMINISTRACIÓN DE OBRAS', '• 1. BASES DE LA ADMINISTRACIÓN
• 1.1. Generalidades.
• 2. ROL PROFESIONAL
• 2.1. El técnico constructor y su rol en el desempeño laboral.
• 2.2. El supervisor de obra.
• 2.3. El director de obra.
• 2.4. El residente de obra.
• 2.5. El fiscal de obra.
• 3. FORMAS DE CONTROL Y SUPERVISIÓN DE UNA OBRA
• 3.1. Por cuenta propia.
• 3.2. Administración de obra.
• 3.3. Dirección de obra.
• 3.4. Supervisión de obra.
• 3.5. Mano de obra.
• 4. NORMAS Y DOCUMENTOS LEGALES
• 4.1. Contrato de trabajo.
• 4.2. Libro de órdenes.
• 5. SISTEMA DE CONTROL
• 5.1. Presupuesto de obra.
• 5.2. Planilla de salarios.
• 5.3. Por jornal.
• 6. POR AVANCE- TIPOS DE CONTRATOS
• 6.1. Planilla de ingreso de material.
• 6.2. Planilla de salida de material.
• 6.3. Inventario de herramientas y equipo.
• 6.4. Cronograma de avance de obra.', 4, 25, 'Planes y Programas de Educacion Tecnica EPJA 2023 (RM 1040/2022)'),
  ('CEA', 'Construcción Civil', 'Técnico Medio II', 3, 'MODALIDADES DE GRADUACIÓN', '', 1, 25, 'Planes y Programas de Educacion Tecnica EPJA 2023 (RM 1040/2022)'),
  ('CEA', 'Contaduría General', 'Técnico Básico', 1, 'MATEMÁTICA FINANCIERA I', '• 1. OPERACIONES BÁSICAS
• 1.1. Números naturales.
• 1.2. Números enteros.
• 1.3. Valor absoluto.
• 1.4. Porcentaje.
• 1.5. Exponentes.
• 1.6. Logaritmos.
• 1.7. Interés simple y compuesto.
• 2. INTERÉS SIMPLE
• 2.1. Introducción.
• 2.2. Cálculo del interés.
• 2.3. Interés simple ordinario o comercial.
• 2.4. Interés real o exacto.
• 2.5. Cálculo aproximado del tiempo.
• 2.6. Cálculo exacto del tiempo.
• 2.7. Relación entre interés ordinario e interés exacto.
• 2.8. Cálculo del valor final.
• 2.9. Cálculo del valor actual o presente.
• 2.10. Ecuaciones de valores equivalentes.
• 3. DESCUENTOS SIMPLE Y PAGOS PARCIALES
• 3.1. Introducción.
• 3.2. Cálculo de valor final, tiempo y tasa de descuento.
• 3.3. Equivalencia entre tasa de interés y tasa de descuento.
• 3.4. Pagos parciales.
• 3.5. Ventas a plazo.
• 4. INTERÉS COMPUESTO
• 4.1. Introducción.
• 4.2. Periodo de capitalización.
• 4.3. Valor final a interés compuesto.
• 4.4. Tasa nominal y tasa efectiva.
• 4.5. Tasas equivalentes.
• 4.6. Cálculo del valor presente.
• 4.7. Ecuaciones de valores equivalentes.', 1, 25, 'Planes y Programas de Educacion Tecnica EPJA 2023 (RM 1040/2022)'),
  ('CEA', 'Contaduría General', 'Técnico Básico', 1, 'CONTABILIDAD I', '• 1. INTRODUCCIÓN A LA CONTABILIDAD
• 1.1. Introducción.
• 1.2. Historia de la contabilidad.
• 1.3. Empresa.
• 1.4. Clasificación de la empresa.
• 1.5. Definición, objetivo y campo de acción.
• 1.6. División de la contabilidad.
• 1.7. Principios de Contabilidad Generalmente Aceptados (PCGAs).
• 2. ECUACIÓN DE BALANCE
• 2.1. Introducción.
• 2.2. Componentes de la ecuación de balance.
• 2.3. Ecuación fundamental de la contabilidad.
• 2.4. Sistema de partida doble.
• 2.5. Variaciones en el Activo y Pasivo.
• 2.6. Ecuación de resultado.
• 2.7. Hechos contables.
• 2.8. Aplicación práctica.
• 3. PLAN DE CUENTAS Y SU MOVIMIENTO
• 3.1. Definición de las cuentas.
• 3.2. Partes de una cuenta.
• 3.3. Clasificación de las cuentas.
• 3.4. Ley de movimiento de cuentas.
• 3.5. Nomenclatura de las cuentas.
• 4. IMPUESTOS VIGENTES
• 4.1. Introducción
• 4.2. NIT (régimen general y regímenes especiales).
• 4.3. IVA.
• 4.3.1. Libro de compras IVA.
• 4.3.2. Libro de ventas IVA.
• 4.3.3. RC-IVA.
• 4.3.4. IT.', 2, 25, 'Planes y Programas de Educacion Tecnica EPJA 2023 (RM 1040/2022)'),
  ('CEA', 'Contaduría General', 'Técnico Básico', 2, 'LEGISLACIÓN LABORAL Y SEGURIDAD SOCIAL APLICADA', '• 1. ANTECEDENTES DEL DERECHO LABORAL
• 1.1. Evolución histórica del trabajo.
• 1.2. El derecho laboral y la globalización.
• 1.3. Relación del derecho individual de trabajo.
• 1.4. Clases de trabajo.
• 1.5. Denominaciones.
• 1.6. Principios del derecho laboral.
• 1.7. Fuentes del derecho laboral.
• 2. LEY GENERAL DEL TRABAJO
• 2.1. El contrato de trabajo.
• 2.2. Las jornadas de trabajo.
• 2.3. Clases de jornada de trabajo.
• 2.4. Los descansos laborales.
• 2.5. Días hábiles y feriados.
• 2.6. La remuneración.
• 2.7. Clases de remuneración.
• 2.8. Los conflictos laborales.
• 2.9. La seguridad social.
• 2.10. Cargas y beneficios sociales.
• 3. EL CONTRATO DE TRABAJO RELACIÓN EMPLEADO-EMPLEADOR
• 3.1. Naturaleza jurídica.
• 3.2. Características del contrato de trabajo.
• 3.3. Sujetos del contrato de trabajo.
• 3.4. Requisitos para la celebración del contrato.
• 3.5. Diferencia entre contrato laboral y civil.
• 3.6. Efecto de los contratos de trabajo.
• 3.7. El Ministerio de Trabajo y trámites ante la entidad.
• 4. EL SALARIO (LA REMUNERACIÓN)
• 4.1. Antecedentes históricos denominación.
• 4.2. Clases de salario.
• 4.3. Bono de antigüedad, aguinaldo o sueldo complementario.
• 4.4. Gestión contable de las remuneraciones.
• 4.5. Planillas laborales de sueldos y salarios.
• 4.6. Formularios de presentación virtual de planillas al Ministerio de Trabajo.
• 5. LA SEGURIDAD SOCIAL
• 5.1. Seguro social obligatorio.
• 5.2. Formulario de pago.
• 5.3. Administradoras de Fondos de Pensiones.
• 5.4. Formulario de pagos, plazos y sanciones.
• 6. BENEFICIOS SOCIALES Y FINIQUITOS
• 6.1. Definición.
• 6.2. Subsidios.
• 6.3. Vacaciones anuales, duodécimas.
• 6.4. Quinquenio.
• 6.5. Indemnización.
• 6.6. Finiquitos.
• 6.7. Desahucios por retiro forzoso.
• 7. ÉTICA PROFESIONAL DE LA CARRERA
• 7.1. Códigos deontológicos nacionales e internacionales.
• 7.2. Ética profesional.
• 7.3. Principios profesionales.
• 7.4. Deberes y derechos.
• 8. VALORES SOCIOCOMUNITARIOS
• 8.1. Cuidado y respeto a la Madre Tierra.
• 8.2. Respeto a la diversidad.
• 8.3. Equidad e igualdad.
• 8.4. Políticas contra todo tipo de violencia.', 3, 25, 'Planes y Programas de Educacion Tecnica EPJA 2023 (RM 1040/2022)'),
  ('CEA', 'Contaduría General', 'Técnico Básico', 2, 'DOCUMENTOS COMERCIALES Y MERCANTILES', '• 1. DOCUMENTO MERCANTILES
• 1.1. Definición.
• 1.2. Clasificación de los documentos según su importancia.
• 1.3. Clasificación de los documentos de acuerdo a su propósito o finalidad.
• 2. LA FACTURA, CARACTERÍSTICAS
• 2.1. Contenido y características.
• 2.2. Resolución normativa de directorio.
• 2.3. Funciones que cumple la factura.
• 2.4. Datos que debe contener una factura.
• 2.5. Habilitación de factura. 2.6.Tipos de factura.
• 2.7. Sistema de facturación.
• 3. RECIBO CARACTERÍSTICAS
• 3.1. Definición y características.
• 3.2. ¿Quién extiende y firma el recibo?
• 3.3. ¿Cuántos ejemplares se emite?
• 3.4. Clases de recibos.
• 4. CHEQUE
• 4.1. Definición y características.
• 4.2. Formas de emisión del cheque.
• 4.3. Personas que intervienen en la emisión del cheque.
• 4.4. Vigencia del cheque.
• 4.5. Cobro del cheque en el banco.
• 4.6. Clases de cheques.
• 4.7. Endoso.
• 4.8. Protesto.
• 5. PAGARÉ
• 5.1. Definición y características.
• 5.2. Modalidades.
• 5.3. Personas que intervienen.
• 5.4. El aval o avalista en el pagaré.
• 5.5. El endoso.
• 5.6. Protesto.
• 6. BOLETA DE GARANTÍA
• 6.1. Definición y características.
• 6.2. Cobro.
• 6.3. Formas de emisión y garantía.
• 7. CERTIFICADOS DE DEPÓSITOS
• 7.1. Definición y características.
• 7.2. Formas de depósito y bono de prenda.
• 7.3. Calidad y crédito de la mercancía.
• 8. TARJETA DE CRÉDITO Y DÉBITO
• 8.1. Definición y características.
• 8.2. Obtención de una tarjeta de crédito.
• 8.3. Aplicaciones.
• 9. NOTAS DE DÉBITO Y CRÉDITO
• 9.1. Definición y características.
• 9.2. Notas de débito o cargo.
• 9.3. Notas de crédito o abono.
• 9.4. Uso de una nota de débito.
• 9.5. Aplicaciones prácticas.
• 10. LETRA DE CAMBIO
• 10.1. Contenido.
• 10.2. Formas de emisión.
• 10.3. Personas que intervienen.
• 10.4. Protesto.
• 11. NOTAS DE CONTABILIDAD NC.11
• 11.1. Concepto.
• 11.2. Contenido.
• 11.3. Notas de débito o cargo.
• 11.4. Notas de crédito o abono.
• 11.5. Nota de remisión.
• 11.6. Nota de vencimiento.
• 11.7. Práctica.', 4, 25, 'Planes y Programas de Educacion Tecnica EPJA 2023 (RM 1040/2022)'),
  ('CEA', 'Contaduría General', 'Técnico Básico', 3, 'INFORMÁTICA CONTABLE', '• 1. DEFINICIONES
• 1.1. Informática.
• 1.2. Computadora.
• 1.2.1. Hardware.
• 1.2.2. Software.
• 2. INTERNET
• 2.1. Navegadores
• 2.2. Buscadores.
• 2.3. Web social.
• 2.4. Archivos virtuales.
• 3. PROCESADOR DE TEXTO- MICROSOFT WORD.
• 3.1. Introducción.
• 3.2. Ventana de aplicación.
• 3.3. Creación, edición de documentos y configuración de un documento.
• 3.4. Formato. 3.5 Sangrías y tabulaciones.
• 3.6. Tablas.
• 3.7. Estilos de formato.
• 3.8. Uso de herramientas.
• 4. EXCEL INTERMEDIO
• 4.1. Formulas y funciones.
• 4.2. Manipulación de datos.
• 4.3. Seguridad.
• 4.4. Tablas dinámicas.
• 4.5. Gráficos dinámicos.
• 5. SISTEMAS CONTABLES
• 5.1. Nomenclatura de cuentas.
• 5.2. Registro de comprobantes.', 1, 25, 'Planes y Programas de Educacion Tecnica EPJA 2023 (RM 1040/2022)'),
  ('CEA', 'Contaduría General', 'Técnico Auxiliar', 1, 'MATEMÁTICA FINANCIERA II', '• 1. ANUALIDADES SIMPLES ORDINARIAS
• 1.1. Introducción.
• 1.2. Clasificación de las anualidades.
• 1.3. Anualidad vencida.
• 1.4. Valor final de una anualidad vencida.
• 1.5. Cálculo del valor final o monto de una anualidad vencida.
• 1.6. Valor actual de una anualidad vencida.
• 1.7. Cálculo de la renta de una anualidad vencida.
• 1.8. Cálculo del tiempo o plazo de una anualidad vencida.
• 1.9. Cálculo de la tasa de interés.
• 2. ANTICIPADAS
• 2.1. Introducción.
• 2.2. Valor final de una anualidad anticipada.
• 2.3. Valor actual de una anualidad anticipada.
• 2.4. Cálculo de la renta de una anualidad anticipada.
• 2.5. Cálculo del tiempo de una anualidad anticipada.
• 2.6. Cálculo del interés de una anualidad anticipada.
• 3. DIFERIDAS
• 3.1. Definición.
• 3.2. Cálculo del monto y valor actual.
• 3.3. Cálculo de la renta.
• 3.4. Cálculo del tiempo.
• 4. AMORTIZACIÓN Y FONDOS DE AMORTIZACIONES
• 4.1. Definición.
• 4.2. Cálculo del valor de la amortización.
• 4.3. Saldo insoluto.
• 4.4. Renegociación de la deuda.
• 4.5. Fondos de amortización.
• 4.6. Cálculo del valor de un fondo de amortización.
• 4.7. Cálculo de lo acumulado en el fondo y saldo insoluto.
• 4.8. Número de depósitos en un fondo de amortización.
• 5. MÉTODOS DE DEPRECIACIÓN Y AGOTAMIENTO
• 5.1. Métodos Proporcionales.
• 5.2. Métodos de reducción uniforme.
• 5.3. Métodos de interés compuesto.
• 5.4. Costo capitalizado.', 1, 25, 'Planes y Programas de Educacion Tecnica EPJA 2023 (RM 1040/2022)'),
  ('CEA', 'Contaduría General', 'Técnico Auxiliar', 1, 'CONTABILIDAD II', '• 1. AJUSTES CONTABLES
• 1.1. Definición y características.
• 1.2. Relación y aplicación de normas contables.
• 1.3. Ajustes de acuerdo a normas contables vigentes.
• 1.4. Clasificación.
• 1.5. Ingresos y gastos acumulados.
• 1.6. Ingresos y gastos diferidos.
• 1.7. Distribución de costos y gastos.
• 1.8. Previsión y provisión.
• 1.9. Inventarios.
• 1.10. Diferencia de cambio mantenimiento de valor.
• 1.11. Liquidación impositiva.
• 1.12. Aplicación práctica.
• 2. HOJA DE TRABAJO (BASE EFECTIVO Y DEVENGADO)
• 2.1. Definición y características.
• 2.2. Diseño y conformación.
• 2.3. Clasificación.
• 2.4. Aplicación práctica.
• 3. ESTADOS FINANCIEROS
• 3.1. Definición y características.
• 3.2. Clasificación.
• 3.3. Elaboración de los Estados Financieros.
• 3.4. Balance General.
• 3.5. Estados de Resultados.
• 3.6. Aplicación práctica.
• 4. CIERRE Y APERTURA DE REGISTROS CONTABLES
• 4.1. Asientos de cierre.
• 4.2. Asientos de reapertura.
• 5. BALANCE DE APERTURA Y REGISTROS CONTABLES
• 5.1. Generalidades.
• 5.2. Libros que obliga el código de comercio.
• 5.2.1. Libros principales.
• 5.2.2. Libros auxiliares.
• 5.3. Condiciones intrínsecas y extrínsecas.
• 5.4. Balance de apertura.
• 5.5. Libro diario (comprobantes diario).
• 5.5.1. Asientos.
• 5.6. Clases de asiento.
• 5.7. Libro mayor.
• 5.7.1. Mayores en T.
• 5.7.2. Mayores analíticos.
• 5.9. Balance de comprobación de sumas y saldos.
• 5.10. Aplicación práctica.
• 6. AJUSTES Y REGULARIZACIÓN DE CUENTAS
• 6.1. Introducción.
• 6.2. Actualización y depreciación del activo fijo.
• 6.3. Ingresos y gastos acumulados.
• 6.4. Ingresos y gastos diferidos.
• 6.5. Registro de inventarios.
• 6.6. Gastos de organización.
• 6.7. Previsión para cuentas incobrables.
• 6.8. Ajustes de gestiones anteriores y/o extraordinarias.
• 6.9. Errores en libros.
• 6.10. Omisión de registros.
• 6.11. Hoja de trabajo de 10 y 12 columnas.
• 6.12. Práctica contable.', 2, 25, 'Planes y Programas de Educacion Tecnica EPJA 2023 (RM 1040/2022)'),
  ('CEA', 'Contaduría General', 'Técnico Auxiliar', 2, 'ADMINISTRACIÓN GENERAL I Y MIRADA EMPRESARIAL AL DESARROLLO PRODUCTIVO', '• 1. INTRODUCCIÓN A LA ADMINISTRACIÓN
• 1.1. Naturaleza y ámbito de aplicación.
• 1.2. Definición de administración.
• 1.3. Elementos que integran una empresa.
• 2. LOS SISTEMAS ADMINISTRATIVOS Y LA ORGANIZACIÓN
• 2.1. Sistema.
• 2.2. Parámetros de los sistemas.
• 2.3. Estructura de los sistemas.
• 2.4. Características y principios.
• 2.5. Clasificación de los sistemas.
• 3. LA PLANIFICACIÓN
• 3.1. Definición.
• 3.2. Misión y visión.
• 3.3. Valores.
• 3.4. Objetivos organizacionales.
• 3.5. Políticas, metas, estrategias y procesos.
• 3.6. Presupuestos.
• 3.7. Análisis FODA.
• 3.8. Tipos de planificación.
• 3.9. Toma de decisiones.
• 4. LA ORGANIZACIÓN
• 4.1. Definición e importancia.
• 4.2. Criterios de departamentalización.
• 4.3. Sistemas de organización.
• 4.4. Organización formal e informal.
• 4.5. Autoridad y tramo de control.
• 4.6. Centralización y descentralización administrativa.
• 4.7. Organigramas.
• 4.8. Manual administrativo y flujogramas.
• 5. LA DIRECCIÓN
• 5.1. Definición e importancia.
• 5.2. Principios y características.
• 5.3. Proceso de dirección.
• 5.4. Motivación y liderazgo.
• 5.5. La comunicación.
• 6. EL CONTROL
• 6.1. Definición e importancia.
• 6.2. Características, técnicas y estándares de control.
• 6.3. Sistemas de control.
• 6.4. Requisitos previos de control.
• 7. EL PROCESO ADMINISTRATIVO
• 7.1. ¿Qué es el proceso administrativo?.
• 7.2. Características del proceso administrativo.
• 7.3. Dinámica y mecánica del proceso administrativo.
• 7.4. Elementos del proceso administrativo.
• 8. LA EMPRESA Y LA RESPONSABILIDAD SOCIAL
• 8.1. Definición de empresa.
• 8.2. Clasificación.
• 8.3. Áreas funcionales.
• 8.4. La Responsabilidad social.
• 8.5. Aspectos económicos de la Empresa (mercados).
• 8.6. Emprendimientos empresariales.
• 9. EMPRENDIMIENTO
• 9.1. Características del emprendedor.
• 9.2. Perfil del emprendedor.', 3, 25, 'Planes y Programas de Educacion Tecnica EPJA 2023 (RM 1040/2022)'),
  ('CEA', 'Contaduría General', 'Técnico Auxiliar', 2, 'SISTEMA TRIBUTARIO', '• 1. SISTEMA TRIBUTARIO
• 1.1. Clasificación.
• 1.2. Régimen general.
• 1.3. Regímenes especiales.
• 1.4. Normas fiscales con incidencia.
• 2. EL CONTRIBUYENTE
• 2.1. Derechos y obligaciones.
• 2.2. Número de identificación tributaria NIT.
• 2.3. Tipos de contribuyentes.
• 3. IMPUESTO AL VALOR AGREGADO IVA
• 3.1. Diferencia entre crédito y débito fiscal-IVA.
• 3.2. Libros compras y ventas IVA.
• 3.3. Determinación del impuesto.
• 3.4. Multas y sanciones.
• 3.5. Aplicación práctica.
• 4. IMPUESTO A LAS TRANSACCIONES IT
• 4.1. Alícuota vigente.
• 4.2. Determinación del impuesto.
• 4.3. Multas y sanciones.
• 4.4. Aplicación práctica.
• 5. IMPUESTO SOBRE LAS UTILIDADES DE LAS EMPRESAS IUE
• 5.1. Introducción.
• 5.2. Alícuota vigente.
• 5.3. Determinación del impuesto.
• 5.4. IUE- profesionales.
• 5.5. Multa y sanciones.
• 5.6. Aplicación práctica.
• 6. LEY 843 Y SUS DECRETOS REGLAMENTARIOS
• 7. LEY 1606. Y SUS DECRETOS REGLAMENTARIOS
• 8. LEY 2492 CÓDIGO TRIBUTARIO BOLIVIANO
• 9. OFICINA VIRTUAL S.I.N. SU FORMA DE USO
• 9.1. Marco normativo.
• 9.2. Uso de la oficina virtual.
• 10. PROCEDIMIENTOS TRIBUTARIOS, LLENADO DE FORMULARIOS
• 10.1. Llenado de formularios I.V.A.
• 10.2. Llenado de formulario I.T.
• 10.3. Llenado de formulario R.C. - I.V.A.
• 10.4. Llenado de formulario I.U.E.
• 10.5. Otros formularios.
• 11. AUTORIDAD IMPUGNACIÓN TRIBUTARIA 11.1 Normativa vigente. 1.2 Procedimientos de ejecución. 11.3 Resoluciones de la AIT.
• 12. FORMAS DE IMPUGNACIÓN TRIBUTARIA 12.1 Procedimientos legales y técnicos.', 4, 25, 'Planes y Programas de Educacion Tecnica EPJA 2023 (RM 1040/2022)'),
  ('CEA', 'Contaduría General', 'Técnico Auxiliar', 3, 'EMERGENTE', '• 1. SISTEMAS CONTABLES.
• 2. LEY DEL TRABAJO.
• 3. SISTEMAS DE REGISTRO DE INVENTARIOS.
• 4. IMPUESTOS VIGENTES.
• 5. BALANCE DE APERTURA Y REGISTROS CONTABLES.
• 6. AJUSTES Y REGULARIZACIÓN DE CUENTAS.
• 7. ESTADOS FINANCIEROS.
• 8. SISTEMAS Y MÉTODOS DE CONTROL DE INVENTARIOS - PLANILLA DE SUELDOS.
• 9. OTROS.', 1, 25, 'Planes y Programas de Educacion Tecnica EPJA 2023 (RM 1040/2022)'),
  ('CEA', 'Contaduría General', 'Técnico Medio I', 1, 'CONTABILIDAD DE SEGUROS', '• 1. ENTIDADES ASEGURADORAS
• 1.1. Reseña histórica.
• 1.2. Importancia económica del seguro.
• 1.3. Clasificación del seguro.
• 1.4. El contrato de seguro.
• 1.5. Póliza.
• 1.6. Prima.
• 1.7. Franquicia.
• 1.8. Indemnización.
• 1.9. Riesgo.
• 1.10. Declaración jurada.
• 1.11. Siniestro.
• 1.12. Prescripción.
• 1.13. Probabilidades y la Ley de los grandes números.
• 1.14. Distribución de Riesgo: Coaseguro y Reaseguro.
• 1.15. Estudio de los casos prácticos.
• 2. MARCO LEGAL DE LAS ENTIDADES ASEGURADORAS
• 2.1. Introducción (Ley 1883 y D.S. Reglamentario).
• 2.2. Objetivos de la Ley de entidades aseguradoras.
• 2.3. Naturaleza Jurídica de las compañías aseguradoras.
• 2.4. Superintendencia de pensiones, valores y seguros.
• 3. RAMAS DE SEGURO
• 3.1. Seguros Generales.
• 3.2. Seguros de Fianza.
• 3.3. Seguros Obligatorios.
• 3.4. Seguros de Personas.
• 3.5. Seguros de Pre-pago.
• 3.6. Servicios Previsionales.
• 4. SOCIEDADES DE SEGURO
• 4.1. Definición.
• 4.2. Contabilidad de sociedades de seguros.
• 4.3. Principios de contabilidad generalmente aceptados para los entes aseguradores.
• 4.4. Manual y nomenclatura de cuentas.
• 4.5. Tratamiento impositivo.
• 4.6. Procesos contables de los sistemas de seguros.
• 4.7. Estados financieros.', 1, 25, 'Planes y Programas de Educacion Tecnica EPJA 2023 (RM 1040/2022)'),
  ('CEA', 'Contaduría General', 'Técnico Medio I', 1, 'CONTABILIDAD III', '• 1. CAJA CHICA
• 1.1. Definición y características.
• 1.2. Control interno.
• 1.3. Naturaleza, movimiento, saldo y exposición.
• 1.4. Implantación del fondo fijo.
• 1.5. Arqueo.
• 1.6. Documentación existente.
• 1.7. Recuento del efectivo.
• 1.8. Reposición de fondos.
• 1.9. Preparación del arqueo.
• 1.10. Aplicación práctica.
• 2. CAJA MONEDA NACIONAL
• 2.1. Definición y características.
• 2.2. Control interno.
• 2.3. Naturaleza, movimiento, saldo y exposición.
• 2.4. Registro auxiliar de caja.
• 2.5. Arqueo.
• 2.6. Documentación existente.
• 2.7. Composición del efectivo.
• 2.8. Preparación del arqueo.
• 2.9. Aplicación práctica.
• 3. CAJA MONEDA EXTRANJERA
• 3.1. Definición y características.
• 3.2. Tratamiento contable de las diferencias de cambio y mantenimiento de valor.
• 3.3. Control interno.
• 3.4. Naturaleza, movimiento, saldo y exposición.
• 3.5. Aplicación práctica.
• 4. CONCILIACIÓN BANCARIA
• 4.1. Definición y características.
• 4.2. Cuenta corriente bancaria.
• 4.3. Boletas de depósito.
• 4.4. Notas de Débito y Crédito.
• 4.5. Giros Bancarios.
• 4.6. El cheque.
• 4.7. Extracto bancario.
• 4.8. Registro auxiliar de bancos.
• 4.9. Preparación de la conciliación bancaria.
• 4.10. Aplicación práctica.
• 5. CUENTAS EXIGIBLES
• 5.1. Definición y características.
• 5.2. Naturaleza, movimiento, saldo y exposición.
• 5.3. Cuentas por cobrar M/N y M/E.
• 5.4. Letras por cobrar M/N y M/E.
• 5.5. Documentos por cobrar M/N y M/E.
• 5.6. Actualización.
• 5.7. Métodos de previsión para cuentas incobrables.
• 5.8. Aplicación práctica.
• 6. MARCO NORMATIVO
• 6.1. Disposiciones técnicas vigentes en Bolivia.
• 6.2. Normas de contabilidad vigentes (NC - NIF).
• 6.3. Estados financieros.
• 6.3.1. Balance general (Estado de Situación Patrimonial).
• 6.3.2. Estado de resultados (Estado de Situación económica).
• 6.3.3. Estado de flujos de efectivo.
• 6.3.4. Estado de evolución del patrimonio neto (Estado de cambios en el patrimonio neto).
• 6.3.5. Notas a los estados financieros.
• 6.4. Actividades del proceso de contabilidad.
• 6.5. Hipótesis fundamental.
• 6.5.1. Devengado.
• 6.5.2. Empresa en marcha.
• 6.6. Ciclo de operación.
• 6.7. Importancia de los estados financieros.
• 6.8. Fecha de cierre de gestión.
• 7. ESTUDIO DE LAS CUENTAS DEL DISPONIBLE
• 8. ESTUDIO DE LAS CUENTAS EXIGIBLE
• 9. ESTUDIO DE LAS CUENTAS DE EXISTENCIAS EN ALMACENES - INVENTARIOS
• 10. ESTUDIO DE CUENTAS DEL ACTIVO FIJO (PROPIEDAD, PLANTA Y EQUIPO)
• 11. ESTUDIO DE CUENTAS DE INVERSIONES
• 12. ESTUDIO DE OTROS ACTIVOS
• 13. ESTUDIO DE CUENTAS DEL PASIVO (CORRIENTE Y NO CORRIENTE)
• 14. ESTUDIO DE CUENTAS DEL PATRIMONIO NETO', 2, 25, 'Planes y Programas de Educacion Tecnica EPJA 2023 (RM 1040/2022)'),
  ('CEA', 'Contaduría General', 'Técnico Medio I', 2, 'CONTABILIDAD DE COSTOS I', '• 1. INTRODUCCIÓN A LA CONTABILIDAD DE COSTOS
• 1.1. Importancia de la contabilidad de costos.
• 1.2. Objetivo de la contabilidad de costos.
• 1.3. Diferencia entre costos y gastos.
• 1.4. Obligaciones de los industriales.
• 1.5. Comparación de las actividades que realizan.
• 1.6. Empresas comerciales.
• 1.7. Empresas industriales.
• 1.8. Empresas de servicio.
• 1.9. Distintos tipos de clasificación de las empresas.
• 1.10. Estados de costos de producción y estados de resultados.
• 1.11. Aplicación práctica.
• 2. COSTOS INDUSTRIALES
• 2.1. Definición y características.
• 2.2. Plan de cuentas.
• 2.3. Elementos del costo de producción.
• 2.4. Determinación del costo de producción.
• 2.5. Costo directo, de conversión, producción, operación, total y unitario.
• 2.6. Determinación del precio de venta y de factura.
• 2.7. Información amplia y oportuna.
• 2.8. Ciclo de la contabilidad de costos.
• 2.9. Elaboración de hoja de costos.
• 2.10. Aplicación práctica.
• 3. ELEMENTOS DEL COSTOS DE PRODUCCIÓN
• 3.1. Materia prima.
• 3.2. Mano de obra.
• 4. MATERIALES 4.1 Clasificación.
• 4.1.1. La materia prima directa.
• 4.1.2. La materia prima indirecta.
• 5. COSTOS INDIRECTOS DE PRODUCCIÓN
• 6. COSTOS POR ÓRDENES DE TRABAJO
• 7. COSTOS POR PROCESOS
• 8. ANÁLISIS DE COSTOS', 3, 25, 'Planes y Programas de Educacion Tecnica EPJA 2023 (RM 1040/2022)'),
  ('CEA', 'Contaduría General', 'Técnico Medio I', 2, 'INGLÉS TÉCNICO', '• 1. PERSONAL INFORMATION AND OCCUPATIONS
• 1.1. Verb to be.
• 1.2. Pronouns.
• 1.3. Plural-singular.
• 2. MEASUREMENT UNITS
• 2.1. Different types of measurements.
• 2.2. Standard system.
• 2.3. Specific vocabulary.
• 3. AT WORK (SIMPLE PRESENT)
• 3.1. Simple Present.
• 3.2. Affirmative -negative -interrogative structures.
• 3.3. Adjectives (comparative and superlative).
• 4. WHAT DID YOU DO AT WORK YESTERDAY? (PASTTENSE)
• 4.1. Past tense.
• 4.2. Affirmative -negative interrogative structures.
• 4.3. Regular and Irregular Verbs.
• 4.4. Adverbs of time.
• 4.5. Reading Comprehension.
• 5. BUSINESS STRUCTURE AND COMPANY
• 5.1. Sole trader.
• 5.2. Limited company.
• 5.3. Shareholder.
• 5.4. Along product lines, geographic and matrix.
• 6. ACCOUNTING AND FINANCIAL DOCUMENTS
• 6.1. Accounting types ( tax accounting; cost accounting; managerial accounting).
• 6.2. Accounting and financial statements.
• 6.3. Market structure and competition.
• 6.4. Banking.
• 6.5. Stocks and shares.
• 7. COST ACCOUNTING
• 7.1. Costs and cost terminology.
• 7.2. Direct and Indirect costs.
• 7.3. Inventoriable costs and period costs.
• 7.4. Framework for cost management and cost accounting. 8.TECHNICAL SPECIFICATIONS, MANUALS AND PROCESSES
• 8.3. Technical worksheets.
• 8.4. Technical processes.
• 9. AUDITING AND ASSURANCE
• 9.1. Principles of Audits of historical financial information.
• 9.2. Risk Assessment.
• 9.3. Quality control.
• 9.4. International auditing practice and reporting.
• 10. COMMERCIAL SUCCESS AND INDUSTRIAL SECURITY
• 10.1. Advertising.
• 10.2. Products.
• 10.3. Marketing.
• 10.4. Market structure and competition.
• 10.5. Specific vocabulary.
• 10.6. Exercise sand vocabulary.
• 11. TRASLATION AND INTERPRETATION
• 11.1. Translation techniques.
• 11.2. Literal translation.
• 11.3. Communicative and contextual translation.', 4, 25, 'Planes y Programas de Educacion Tecnica EPJA 2023 (RM 1040/2022)'),
  ('CEA', 'Contaduría General', 'Técnico Medio I', 3, 'EMPRENDIMIENTO PRODUCTIVO', '', 1, 25, 'Planes y Programas de Educacion Tecnica EPJA 2023 (RM 1040/2022)'),
  ('CEA', 'Contaduría General', 'Técnico Medio II', 1, 'ESTADÍSTICA APLICADA', '• 1. INTRODUCCIÓN A LA ESTADÍSTICA
• 1.1. Introducción.
• 1.2. División de la estadística.
• 1.3. Población y muestra.
• 1.4. Tipos de variables y clasificación.
• 1.5. Técnicas de recolección de datos.
• 2. TABULACIÓN Y GRAFICACIÓN DE DATOS
• 2.1. Revisión y corrección de datos.
• 2.2. Distribución de frecuencias.
• 2.3. Datos de variables discretas, continuas y cualitativas.
• 2.4. Representaciones gráficas e interpretación.
• 3. MEDIDAS DE TENDENCIA CENTRAL
• 3.1. Estadígrafos de centralización.
• 3.2. Ventajas y desventajas de las variables.
• 3.3. La media aritmética, armónica y geométrica.
• 3.4. La moda.
• 3.5. La mediana y cuantías.
• 4. MEDIDAS DE DISPERSIÓN
• 4.1. Estadígrafos de dispersión.
• 4.2. Varianza, desviación estándar y coeficiente de variabilidad.
• 4.3. Componentes de la varianza: intervarianza e intravarianza.
• 4.4. Distribución de simetría o asimetría.
• 4.5. Aplicación práctica.
• 5. REGRESIONES
• 5.1. Definición de regresión.
• 5.2. Diferentes tipos de regresión.
• 5.3. Aplicación de las regresiones.
• 6. ESTADÍSTICA INFERENCIAL', 1, 25, 'Planes y Programas de Educacion Tecnica EPJA 2023 (RM 1040/2022)'),
  ('CEA', 'Contaduría General', 'Técnico Medio II', 1, 'CONTABILIDAD BANCARIA Y COOPERATIVA', '• 1. INTRODUCCIÓN AL SISTEMA FINANCIERO NACIONAL
• 1.1. Sistema financiero nacional.
• 1.2. Estructura del sistema financiero.
• 1.3. Clasificación de la banca.
• 1.4. Organización y operaciones de un banco.
• 1.5. Fondos financieros privados.
• 1.6. Empresas auxiliares de servicios financieros.
• 1.7. Importancia de la contabilidad en las entidades financieras.
• 2. AUTORIDAD DE SUPERVISIÓN DEL SISTEMA FINANCIERO (ASFI)
• 2.1. Introducción.
• 2.2. Origen.
• 2.3. Responsabilidad y estructura orgánica.
• 2.4. Dirección, supervisión y riesgo.
• 2.5. Dirección de normas y principios.
• 2.6. Dirección de asuntos jurídicos.
• 3. CONTABILIDAD BANCARIA
• 3.1. Definición.
• 3.2. Libros contables.
• 3.3. Comprobantes contables.
• 3.4. Plan y manual de cuentas.
• 3.5. Cierre de gestión y estados financieros.
• 3.6. Operaciones a plazo.
• 3.7. Valuación de activos y pasivos en moneda extranjera.
• 3.8. Valuación de activos en moneda nacional.
• 3.9. Cálculo y exposición de productos por cobrar y cargos por pagar.
• 3.10. Partidas pendientes de imputación.
• 3.11. Registro y archivo de documentos.
• 4. CONSTITUCIÓN Y ORGANIZACIÓN DE UNA ENTIDAD FINANCIERA
• 4.1. Marco legal.
• 4.2. Constitución y requisitos.
• 4.3. Licencia.
• 4.4. Capital.
• 4.5. Práctica contable.
• 5. DISPONIBILIDADES MARCO LEGAL
• 5.1. Marco legal.
• 5.2. Casos de débito y crédito.
• 5.3. Saldo.
• 5.4. Registros contables.
• 5.5. Práctica contable.
• 6. CÁMARA DE COMPENSACIÓN
• 6.1. Definición.
• 6.2. Automatización de la cámara.
• 6.3. Importancia del encaje legal.
• 6.4. Asociación de bancos.
• 6.5. Diseño, caracteres e impresión de cheques.
• 6.6. Pre marcado.
• 6.7. Requisitos.
• 6.8. Material de los cheques.
• 6.9. Legibilidad de la información.
• 6.10. Post marcado.
• 6.11. Lectura electrónica de cheques.
• 7. ADELANTOS EN CUENTAS CORRIENTES
• 7.1. Definición.
• 7.2. Dinámica.
• 7.3. Saldo.
• 7.4. Clasificación.
• 7.5. Práctica contable.
• 8. DEPÓSITOS EN CAJA DE AHORRO
• 8.1. Aplicación práctica.
• 9. OBLIGACIONES CON EL PÚBLICO A PLAZO
• 10. ENCAJE LEGAL
• 11. CARTERA DE CRÉDITOS
• 12. CARTERA VIGENTE DOCUMENTOS DESCONTADOS
• 13. PRÉSTAMOS A PLAZO FIJO
• 14. PRÉSTAMOS AMORTIZABLES
• 15. PRÉSTAMOS CON RECURSOS DEL BCB
• 16. TARJETAS DE CRÉDITO', 2, 25, 'Planes y Programas de Educacion Tecnica EPJA 2023 (RM 1040/2022)'),
  ('CEA', 'Contaduría General', 'Técnico Medio II', 2, 'CONTABILIDAD DE COSTOS II', '• 1. ESTUDIO DE MATERIALES DE IMPORTACIÓN
• 1.1. Introducción.
• 1.2. Clasificación de los materiales.
• 1.3. Establecimiento de las bases o volúmenes de producción.
• 1.4. Valuación de los inventarios.
• 1.5. Técnicas de valoración de materiales y aplicación al producto.
• 1.6. Sistemas de inventarios periódico y permanente.
• 1.7. Clasificación de los costos.
• 1.8. Aplicación práctica.
• 2. LA MANO DE OBRA
• 2.1. Definición.
• 2.2. Clasificación de la mano de obra.
• 2.3. Sueldo y salario.
• 2.4. Sueldos departamentos de producción, administración y ventas.
• 2.5. Remuneración.
• 2.6. Formas de remuneración.
• 2.7. Elaboración de planillas de sueldos y salarios, patronales e impositivas.
• 2.8. Proceso contable.
• 2.9. Determinación del costo de la mano de obra directa e indirecta.
• 2.10. Asignaciones familiares.
• 2.11. Finiquitos, quinquenios, indemnizaciones y aguinaldos.
• 2.12. Documentos según el Ministerio de Trabajo.
• 2.13. Aplicación práctica.
• 3. COSTOS INDIRECTOS DE FABRICACIÓN
• 3.1. Definición y características.
• 3.2. Clasificación de los costos indirectos.
• 3.3. Registros contables y acumulación de los cotos indirectos.
• 3.4. Prorrateo primario, secundario y final.
• 3.5. Métodos de distribución de los gastos indirectos de fábrica.
• 3.6. Proceso contable de los costos indirectos.', 3, 25, 'Planes y Programas de Educacion Tecnica EPJA 2023 (RM 1040/2022)'),
  ('CEA', 'Contaduría General', 'Técnico Medio II', 2, 'CONTABILIDAD DE SOCIEDADES', '• 1. SOCIEDADES COMERCIALES
• 1.1. Introducción.
• 1.2. Persona natural, persona jurídica.
• 1.3. Definición.
• 1.4. Formas de organización de personas y de capital.
• 1.5. Clasificación de las sociedades mercantiles
• 1.6. Contenido de instrumento constitutivo.
• 1.7. Diferencias entre empresas unipersonales, comerciales y en sociedad.
• 2. SOCIEDADES COLECTIVAS.
• 2.1. Definición.
• 2.2. Características.
• 2.3. Denominación.
• 2.4. Constitución.
• 2.5. Aporte de los socios.
• 2.6. Socios que administran.
• 2.7. Formas de aportación.
• 2.8. Distribución del resultado, utilidad y absorción de pérdidas.; Aplicación práctica.
• 3. SOCIEDAD DE RESPONSABILIDAD LIMITADA
• 3.1. Definición y características.
• 3.2. Denominación y razón social.
• 3.3. Constitución.
• 3.4. Formas de aporte de los socios.
• 3.5. Socios que administran.
• 3.6. Distribución del resultado, utilidad y absorción de pérdidas.
• 3.7. Aumento y disminución de capitales.
• 3.8. Aplicación práctica.
• 4. SOCIEDADES ANÓNIMAS
• 4.1. Definición y características.
• 4.2. Denominación y razón social.
• 4.3. Clasificación del capital en las sociedades Anónimas.
• 4.4. Clasificación de las acciones.
• 4.5. Procedimientos de organización de sociedades Anónimas.
• 4.6. Formas de constitución.
• 4.7. Aumento y disminución de capitales.
• 4.8. Admisión y retiro de socios.
• 4.9. Distribución de dividendos.
• 4.10. Emisión y retiro de socios.
• 4.11. Distribución de dividendos.
• 4.12. Emisión de acciones con prima.
• 4.13. Emisión de acciones con descuento.
• 5. SOCIEDADES EN COMANDITA
• 5.1. Definición.
• 5.2. Características.
• 5.3. Clases de socios.
• 5.4. Clases de sociedades en comandita.
• 5.5. Razón social y denominación.
• 5.6. Constitución, distribución de resultados.
• 5.7. Práctica contable.
• 6. ASOCIACIONES ACCIDENTALES O DE CUENTAS EN PARTICIPACIÓN
• 6.1. Definición.
• 6.2. Características.
• 6.3. Constitución.
• 6.4. Clases de socios.
• 6.5. Práctica contables.
• 7. TRANSFORMACIÓN Y FUSIÓN DE SOCIEDADES
• 7.1. Definición.
• 7.2. Requisitos.
• 7.3. Acuerdos.
• 7.4. Capital Social.
• 7.5. Responsabilidad anterior de los socios.
• 7.6. Clases de fusión.
• 7.7. Receso y derecho preferente de los socios.
• 7.8. Revocación o anulación del convenio.
• 7.9. Práctica contable.
• 8. DISOLUCIÓN Y LIQUIDACIÓN DE SOCIEDADES
• 8.1. Definición de disolución.
• 8.2. Requisitos.
• 8.3. Definición de liquidación.
• 8.4. Requisitos.
• 8.5. Causas de disolución.
• 8.6. Quiebra.
• 8.7. Clasificación de la quiebra.
• 8.8. Procedimientos de liquidación. 8.9 Práctica contable.
• 9. CONSOLIDACIÓN DE ESTADOS FINANCIEROS
• 9.1. Agencias y sucursales.
• 9.2. Conceptos.
• 9.3. Estados financieros.', 4, 25, 'Planes y Programas de Educacion Tecnica EPJA 2023 (RM 1040/2022)'),
  ('CEA', 'Contaduría General', 'Técnico Medio II', 3, 'MODALIDADES DE GRADUACIÓN', '', 1, 25, 'Planes y Programas de Educacion Tecnica EPJA 2023 (RM 1040/2022)'),
  ('CEA', 'Electricidad Industrial', 'Técnico Básico', 1, 'MATEMÁTICA APLICADA', '• 1. OPERACIONES ARITMÉTICAS BÁSICAS
• 2. SISTEMA INTERNACIONAL DE MEDIDAS
• 2.1. Sistema métrico decimal.
• 2.2. Sistema Inglés.
• 2.3. Conversiones.
• 3. GEOMETRÍA BÁSICA
• 3.1. Líneas.
• 3.2. Figuras geométricas.
• 4. RAZONES Y PROPORCIONES
• 4.1. Regla de tres.
• 4.2. Regla de interés (capital, tiempo y tasa de interés).
• 4.3. Porcentajes.
• 5. OPERACIONES ALGEBRAICAS
• 6. FACTORIZACIÓN
• 7. TRIGONOMETRÍA', 1, 25, 'Planes y Programas de Educacion Tecnica EPJA 2023 (RM 1040/2022)'),
  ('CEA', 'Electricidad Industrial', 'Técnico Básico', 1, 'CIRCUITOS ELÉCTRICOS Y LABORATORIO', '• 1. DEFINICIONES BÁSICOS DE ELECTRICIDAD
• 1.1. Elementos de circuitos.
• 1.2. Conexión de fuentes en serie y paralelo.
• 1.3. Conexión de resistores en serie, paralelo y mixto.
• 1.4. Transformación delta-estrella y estrella delta.
• 1.5. Ejercicios de aplicación.
• 2. LEYES BÁSICAS
• 2.1. Ley de Ohm y leyes de Kirchhoff.
• 2.2. Circuitos de una sola malla Divisor de tensión.
• 2.3. Circuitos de un par de nudos Divisor de corriente.
• 2.4. Ejercicios de aplicación.
• 3. TEOREMAS FUNDAMENTALES DE CIRCUITOS
• 3.1. Linealidad de circuitos.
• 3.2. Teorema de superposición.
• 3.3. Teorema de Millman y Fuentes Equivalentes.
• 3.4. Teorema de Thevenin y Norton.
• 3.5. Teorema de la Máxima Transferencia de Potencia.
• 3.6. Ejercicios de aplicación.
• 4. CAPACITANCIA E INDUCTANCIA
• 4.1. Características fundamentales de los capacitores e inductores.
• 4.2. Conexión de Capacitores en serie y paralelo.
• 4.3. Conexión de Inductores en serie y paralelo.
• 4.4. Potencia y energía en capacitores e inductores.
• 4.5. Ejercicios de aplicación. LABORATORIOS
• 1. INSTRUMENTOS DE MEDICIÓN Y COMPONENTES
• 1.1. El multímetro analógico y digital, el Óhmetro, resistencias en serie, paralelo y mixto. 1.2 El voltímetro, medida de voltaje AC y voltaje CC.
• 1.3. Amperímetro, Medida de corriente CC.', 2, 25, 'Planes y Programas de Educacion Tecnica EPJA 2023 (RM 1040/2022)'),
  ('CEA', 'Electricidad Industrial', 'Técnico Básico', 2, 'DIBUJO DE LA ESPECIALIDAD', '• 1. INTRODUCCIÓN
• 1.1. Fundamentos del dibujo técnico.
• 1.2. Introducción a las normas del dibujo técnico.
• 1.3. Instrumentos de dibujo.
• 1.4. Papel y normalización.
• 2. LÍNEAS Y LETRAS
• 2.1. Tipología y características.
• 2.2. Técnicas constructivas.
• 2.3. Medios y recursos.
• 2.4. Normalización.
• 3. CONSTRUCCIONES GEOMÉTRICAS Y ESCALAS EN AUTOCAD
• 3.1. Tipología - características - técnicas constructivas.
• 3.2. Medios - recursos - normalización.
• 3.3. Determinación de escalas - Reducción - Ampliación.
• 4. SIMBOLOGÍA ELECTROTÉCNICA EN AUTOCAD
• 4.1. Introducción - Normalización - Simbología.
• 4.2. Tipología - Características - Medios y Recursos.
• 4.3. Representación simbolizada en esquemas eléctricos.
• 5. ESQUEMAS DE REPRESENTACIÓN DE CIRCUITOS ELÉCTRICOS EN AUTOCAD
• 5.1. Esquema Teórico (representación física).
• 5.2. Esquema unifilar (esquema de instalación).
• 5.3. Esquema multifilar (esquema coherente).
• 6. ESQUEMAS DE INSTALACIÓN DE ELEMENTOS ELÉCTRICOS EN AUTOCAD
• 6.1. Instalaciones de acometida.
• 6.2. Instalaciones de cuadros de distribución.
• 6.3. Esquemas de circuitos eléctricos.
• 6.4. Esquemas de circuitos singulares o especiales.
• 7. PLANO DE LA INSTALACIÓN ELÉCTRICA DE UNA VIVIENDA EN AUTOCAD
• 7.1. Representación de instalación de ductos.
• 7.2. Representación de instalación de tomacorrientes.
• 7.3. Representación de instalación de iluminación.
• 7.4. Representación de instalación de tableros de distribución.
• 7.5. Representación de instalación de contadores de E.E.
• 7.6. Interpretación y lectura de planos y diagramas eléctricos.', 3, 25, 'Planes y Programas de Educacion Tecnica EPJA 2023 (RM 1040/2022)'),
  ('CEA', 'Electricidad Industrial', 'Técnico Básico', 2, 'TALLER ELECTRO MECÁNICO PRÁCTICA 1. AJUSTES', '• 1.1. Trabajos de ajuste - Operaciones propias del ajustador - El banco de ajuste.
• 1.2. Tornillos de banco - Cómo se utiliza el tornillo de banco - Limado - Limas - Prácticas de limado - Distintas operaciones de limado - Limado plano - limado de curvas - Limado de agujeros - Selección de la lima, Limpieza y cuidado de las limas.
• 1.3. Sierras mecánicas, selección de las sierras, Manejo de la sierra - Corte de tubos.
• 1.4. Máquinas de taladrados portátiles - Brocas - Fijación de la pieza y refrigeración.
• 1.5. Roscas - Machos de roscas y su empleo para hacer roscas interiores - hileras o tarrajas para el roscado de exteriores. PRÁCTICA 2. SOLDADURA
• 2.1. Definiciones generales - Unión de conductores y terminales por soldadura blanda.
• 2.2. Forma práctica de realizar las soldaduras.
• 2.3. Soldadura oxiacetilénica - Soldadura por arco eléctrico - tipos de electrodos. PRÁCTICA 3. MONTAJE DE MÁQUINAS ELÉCTRICAS
• 3.1. Definiciones generales - Herramientas de montaje.
• 3.2. Transporte de máquinas eléctricas transporte en un plano horizontal transporte en un plano inclinado transporte en un plano vertical.
• 3.3. Nivelación de máquinas eléctricas - Centrado de máquinas eléctricas - Operaciones complementarias. PRÁCTICA 4. MANTENIMIENTO DE MÁQUINAS ELÉCTRICAS
• 4.1. Normas generales para el mantenimiento de máquinas eléctricas.
• 4.2. Mantenimiento de los cojinetes lisos.
• 4.3. Mantenimiento de los cojinetes de rodadura.
• 4.4. Mantenimiento de los colectores.
• 4.5. Mantenimiento de las escobillas y porta escobillas.
• 4.6. Mantenimiento de los arrollamientos.', 4, 25, 'Planes y Programas de Educacion Tecnica EPJA 2023 (RM 1040/2022)'),
  ('CEA', 'Electricidad Industrial', 'Técnico Básico', 3, 'EMERGENTE', '• 1. DISEÑO MECÁNICO ASISTIDO POR COMPUTADORA
• 2. RESISTENCIA DE LOS MATERIALES
• 3. OTROS', 1, 25, 'Planes y Programas de Educacion Tecnica EPJA 2023 (RM 1040/2022)'),
  ('CEA', 'Electricidad Industrial', 'Técnico Auxiliar', 1, 'FÍSICA APLICADA', '• 1. ELECTROSTÁTICA
• 1.1. Átomo.
• 1.2. Carga eléctrica “q”.
• 1.3. Cuerpos conductores y no conductores. 1.4 Ley fundamental de la electrostática. 1.5 Campo eléctrico. 1.6 Intensidad E del campo eléctrico. 1.7 Potencial eléctrico “V”. 1.8 Diferencia de potencial. 1.9 Capacidad eléctrica. 1.10 Capacidad de una esfera. 1.11 Condensadores. 1.12 Asociación de condensadores.
• 2. ELECTRODINÁMICA 2.1 Corriente eléctrica - Ampere - Ohm - Volt. 2.2 Ley de Pouillet o de la resistencia de conductores. 2.3 Aparatos para medir corriente eléctrica.
• 2.4. Generador de fuerza electromotriz o Fuente de energía.
• 2.5. Caída de tensión.
• 2.6. Asociación de resistencias.
• 2.7. Leyes de Kirchhoff.
• 3. MAGNETISMO Y ELECTROMAGNETISMO
• 3.1. Polos magnéticos.
• 3.2. Campo magnético B.
• 3.3. Líneas de fuerza.
• 3.4. Leyes magnéticas.
• 3.5. Flujo magnético.
• 3.6. Ley de Biot y Savart: Aplicaciones.
• 3.7. Ley de Ampere y La Place.
• 3.8. Solenoide o Bobina.
• 3.9. Ley de circulación de Ampere.
• 3.10. Bobinas.
• 3.11. Ley de Rowland.
• 3.12. Ley de Faraday.
• 3.13. Ley de Lenz.', 1, 25, 'Planes y Programas de Educacion Tecnica EPJA 2023 (RM 1040/2022)'),
  ('CEA', 'Electricidad Industrial', 'Técnico Auxiliar', 1, 'CIRCUITOS ELÉCTRICOS II Y LABORATORIO', '• 1. CORRIENTE ALTERNA 1.1 Generación de corriente alterna Voltajes sinusoidales - valores máximos, medios y eficaces de funciones periódicas.
• 1.2. Respuestas de elementos R,L,C .a la corriente sinusoidal.
• 1.3. Respuesta de un circuito RL y RC serie a la corriente sinusoidal.
• 1.4. Respuesta de un circuito RLC en serie a la corriente sinusoidal.
• 1.5. Potencia y energía eléctrica.
• 2. ANÁLISIS DE CIRCUITOS SINUSOIDALES EN ESTADO ESTACIONARIO 2.1 Factores y diagramas vectoriales. 2.2 Impedancia y admitancia. 2.3 Serie y paralelo, división de la tensión y la corriente en el dominio de la frecuencia. 2.4 Resonancia serie paralelo. 2.5 Método de las corrientes de malla. 2.6 Método de las tensiones de nodo. 2.7 Métodos de superposición y reciprocidad. 2.9 Ejercicios de aplicación. LABORATORIOS
• 1. CIRCUITOS SERIE-PARALELO
• 1.1. Circuitos Serie - Circuito Paralelo - Circuito Serie - Paralelo.
• 2. CORRIENTES DE MALLA Y TENSIONES DE NODO.
• 2.1. Corrientes de Malla - Tensiones de Nodo.
• 3. TEOREMA DE THEVENÍNY NORTHON
• 3.1. Teorema de Thevenín - Teorema de Northon.
• 3.2. Potencia y factor de potencia 3.3 Potencia en régimen permanente.
• 4. TEOREMA DE RECIPROCIDAD Y SUPERPOSICIÓN
• 4.1. Teorema de Reciprocidad - Teorema de Superposición.
• 5. RESONANCIA
• 5.1. Resonancia y comportamiento de corriente vs frecuencia (osciloscopio y generador de frecuencia).
• 6. POTENCIA Y MEJORAMIENTO DE FACTOR DE POTENCIA
• 6.1. Medición de potencia - Circuito para mejorar factor de potencia.
• 7. CIRCUITOS POLIFÁSICOS 7.1 Voltajes trifásicos - Diagramas vectoriales de sistemas trifásicos. 7.2 Secuencia de fases - Sistemas en Estrella y Delta. 7.3 Carga equilibrada conectada en delta. 7.4 Carga equilibrada conectada en estrella. Equivalente monofásico.
• 7.5. Carga desequilibrada en delta y en estrella con y sin neutro físico.
• 7.6. Potencia en cargas trifásicas equilibradas. Método de dos wattímetros.
• 7.7. Potencia en cargas trifásicas desequilibradas.
• 8. CIRCUITOS ACOPLADOS 8.1 Inductancia mutua y auto inductancia. 8.2 Coeficiente de acoplamiento. 8.3 Análisis de bobinas acopladas. 8.4 Regla del punto. 8.5 Circuitos equivalentes conductivamente acoplados.', 2, 25, 'Planes y Programas de Educacion Tecnica EPJA 2023 (RM 1040/2022)'),
  ('CEA', 'Electricidad Industrial', 'Técnico Auxiliar', 2, 'INSTALACIONES ELÉCTRICAS I Y TALLER', '• 1. DEFINICIONES GENERALES DE ELECTRICIDAD
• 1.1. Generación de electricidad - Transporte - distribución en Bolivia.
• 2. CONDUCTORES, AISLANTES Y MATERIALES ELÉCTRICOS
• 2.1. Conductores y aislantes - Numeración de conductores AWG, CM y MCM.
• 2.2. Conductores para instalaciones en baja tensión.
• 2.3. Tipos de aislantes y sus propiedades.
• 2.4. Materiales en instalaciones eléctricas y su selección.
• 3. POTENCIA ELÉCTRICA
• 3.1. Determinación de parámetros en instalaciones eléctricas.
• 3.2. Definición de potencia monofásica y trifásica.
• 3.3. Potencia eléctrica en instalaciones de iluminación.
• 3.4. Potencia de electrodomésticos.
• 3.5. Potencia de tomacorrientes y fuerza.
• 3.6. Potencia Instalada, demanda, máxima demanda.
• 3.7. Factores de utilización, bajo norma.
• 3.8. Caídas de tensión admisible en circuitos de iluminación.
• 4. DIMENSIONAMIENTO DE CONDUCTORES
• 4.1. Criterios para el dimensionamiento de conductores, por capacidad de conducción y por caída de tensión.
• 4.2. Definiciones de acometida, alimentador principal y circuitos secundarios.
• 4.3. Aplicaciones (analíticas y por tablas).
• 5. INSTALACIÓN DE CONDUCTORES
• 5.1. Conductores sobre aisladores (vistas).
• 5.2. Conductores aislados en tubos protectores (empotrados).
• 6. CONEXIÓN DE PUESTAS A TIERRA
• 6.1. Definición de puesta a tierra.
• 6.2. Importancia de puesta a tierra.
• 6.3. Métodos de conexión de puesta a tierra.
• 6.4. Mejoramiento del sistema de puesta a tierra.
• 6.5. Medición de la resistencia a tierra.
• 7. DISPOSITIVOS DE PROTECCIÓN
• 7.1. Fusibles, características y aplicaciones.
• 7.2. Disyuntores de B.T. y características nominales.
• 8. INSTALACIONES COMPLEMENTARIAS
• 8.1. Instalación de antenas (TV, radio, etc.).
• 8.2. Instalación de sistemas de intercomunicación.
• 8.3. Instalación de teléfonos.
• 8.4. Instalación de música ambiental y videos.
• 8.5. Instalaciones con fines especiales.
• 9. PLANOS ELÉCTRICOS
• 9.1. Requerimiento para la presentación de planos de instalaciones residenciales.
• 9.2. Elaboración de planos eléctricos.
• 9.3. Memoria descriptiva.
• 9.4. Presupuesto de material y mano de obra. PRÁCTICA 1. HERRAMIENTAS Y NORMAS DE INSTALACIONES ELÉCTRICAS
• 1.1. Alicate de fuerza, punta, corte y otros, - Pelador y cinta cableadora.
• 1.2. Destornillador estrella, plano y de uso especial, herramientas especiales.
• 1.3. Normas utilizadas en instalaciones eléctricas domiciliarias.
• 1.4. Tipos de diagramas de representación de circuitos eléctricos, simbología. PRÁCTICA 2. EMPALMES - CONEXIONES Y DOBLADO DE TUBOS PVC
• 2.1. Técnicas de trabajo de empalmes - Tipos de empalme y terminales.
• 2.2. Técnicas de trabajo con tubos PVC - Tipos de doblado, boquilla y copa. PRÁCTICA 3. CIRCUITOS DE ILUMINACIÓN CONTROLADOS POR INTERRUPTORES - CONMUTADORES
• 3.1. Circuitos de iluminación incandescente controlados por interruptor simple - dobles - triples.
• 3.2. Circuitos de iluminación incandescente controlados por conmutador de 3 vías - 4 vías. PRÁCTICA 4. CIRCUITOS DE ILUMINACIÓN FLUORESCENTE - LED - CIRCUITOS ESPECIALES
• 4.1. Circuitos de iluminación fluorescente controlados por interruptor - conmutadores.
• 4.2. Circuitos de iluminación con telemando.
• 4.3. Circuitos de iluminación con automático de escalera. PRÁCTICA 5. TOMACORRIENTES - CIRCUITOS DE FUERZA
• 5.1. Circuito de tomacorrientes simple con y sin tierra.
• 5.2. Circuito de tomacorrientes combinado con iluminación.
• 5.3. Circuitos de fuerza - ducha - cocina - calefon y otros. PRÁCTICA 6. CIRCUITOS DE COMUNICACIÓN - SENSORES
• 6.1. Instalación circuitos de llamada - porteros eléctricos - video cámaras.
• 6.2. Instalación de sensores de movimiento - humo - sensores magnéticos - fotoceldas. PRÁCTICA 7. CIRCUITOS DERIVADOS CON DISPOSITIVOS DE PROTECCIÓN
• 7.1. Tablero de distribución principal y secundaria.
• 7.2. Tablero de protección en espacios especiales. PRÁCTICA 8. MEDIDORES DE ENERGÍA
• 8.1. Instalación de un solo tablero de medición.
• 8.2. Instalación de dos y tres medidores (cajas de derivación).
• 8.3. Instalación de más de tres medidores. PRACTICA 9. IMPLEMENTACIÓN DEL PLANO ELÉCTRICO
• 9.1. Confiabilidad, seguridad, etc.
• 9.2. Implementación del proyecto de instalaciones eléctricas.', 3, 25, 'Planes y Programas de Educacion Tecnica EPJA 2023 (RM 1040/2022)'),
  ('CEA', 'Electricidad Industrial', 'Técnico Auxiliar', 2, 'MÁQUINAS ELÉCTRICAS I LABORATORIO - TALLER', '• 1. CARACTERÍSTICAS CONSTRUCTIVAS DE LAS MÁQUINAS DE C.C. 1.1 Definición de generador eléctrico y motor eléctrico en C.C. 1.2 Partes de una máquina de corriente continua. LABORATORIOS
• 1. CARACTERÍSTICA EN VACÍO - EXTERNA DEL GENERADOR EXCITACIÓN INDEPENDIENTE
• 1.1. Principio de funcionamiento del generador excitación independiente.
• 1.2. - Partes y descripción del entrenador en laboratorio.
• 1.3. Curva característica en vacío.
• 1.4. Característica externa.
• 2. ECUACIONES DE F.E.M. Y TORQUE.
• 2.1. F.E.M de un conductor - FEM de una espira - FEM inducida entre escobillas.
• 2.2. Torque de una espira - torque de una bobina - Torque en el eje del motor.
• 2.3. Circuito equivalente de una máquina de C.C.
• 3. BOBINADOS EN MÁQUINAS DE C.C.
• 3.1. Definición de un devanado - Tipos de bobinados.
• 3.2. Definición y cálculo de los pasos de un devanado.
• 3.3. Diagrama panorámico. 3.4 Cálculo para el cambio de tensión y velocidad.
• 4. GENERADORES DE CORRIENTE CONTINUA 4.1 Introducción a los generadores de C.C. 4.2 Características eléctricas de los generadores - Vacío - Carga - Externa - Regulación - Corto circuito. 4.3 Conexión en paralelo de generadores de C.C.
• 5. MOTORES DE CORRIENTE CONTINUA 5.1 Introducción a los motores de C.C. 5.2 Métodos y características de arranque según el tipo de conexión. 5.3 Cálculo de la resistencia de arranque por el método por unidad. 5.4 Métodos de regulación de velocidad en motores de C.C. 5.5 Métodos de inversión de giro en motores de C.C.
• 6. MOTORES ESPECIALES 6.1 Principio de funcionamiento de los motores paso a paso.
• 6.2. Clasificación de los motores paso a paso.
• 6.3. Control de velocidad y giro en motores paso a paso.
• 6.4. Principio de funcionamiento de los motores Brushless.
• 6.5. Métodos de control para motores Brushless.
• 6.6. Importancia de los motores C.C. no tradicionales en control industrial. LABORATORIO 7. VARIACIÓN DE VELOCIDAD DE MOTORES CORRIENTE CONTINUA', 4, 25, 'Planes y Programas de Educacion Tecnica EPJA 2023 (RM 1040/2022)'),
  ('CEA', 'Electricidad Industrial', 'Técnico Auxiliar', 3, 'EMERGENTE', '• 1. CONTROL DE CALIDAD
• 2. AUTOMATISMO DE CONTROLADORES
• 3. OTROS', 1, 25, 'Planes y Programas de Educacion Tecnica EPJA 2023 (RM 1040/2022)'),
  ('CEA', 'Electricidad Industrial', 'Técnico Medio I', 1, 'INGLÉS TÉCNICO', '• 1. PERSONAL INFORMATION AND OCCUPATIONS
• 1.1. Verb to Be.
• 1.2. Pronouns. 1.3 . Plural - Singular.
• 2. MEASUREMENT UNITS
• 2.1. Different Types of Measurements.
• 2.2. Standard System.
• 2.3. Specific Vocabulary.
• 3. AT WORK (SIMPLE PRESENT)
• 3.1. Simple Present .
• 3.2. Affirmative - Negative - Interrogative Structures.
• 3.3. Adjectives (Comparative and superlative).
• 4. INDUSTRIAL SECURITY
• 4.1. Specific Vocabulary.
• 4.2. Exercises and Vocabulary.
• 5. MATERIALS 5.1 Types of Materials.
• 5.2. Specif Vocabulary.
• 5.3. Exercises and Activities.
• 6. MACHINES AND EQUIPMENTS (MAINTENANCE)
• 6.1. Types of Machines and Equipment’s.
• 6.2. Specific information (Equipment’s and Machines).
• 6.3. Maintenance and procedures.
• 6.4. Special Vocabulary.
• 6.5. Exercises and Activities.
• 7. TECHNICAL SPECIFICATIONS, MANUALS AND PROCESSES
• 7.1. Technical Worksheets.
• 7.2. Technical Processes.', 1, 25, 'Planes y Programas de Educacion Tecnica EPJA 2023 (RM 1040/2022)'),
  ('CEA', 'Electricidad Industrial', 'Técnico Medio I', 1, 'ELECTRÓNICA ANALÓGICA Y DIGITAL', '• 1. COMPONENTES PASIVOS Y APLICACIONES
• 1.1. Generalidades - Resistores. Características, códigos y aplicaciones.
• 1.2. Resistencias que varían con las magnitudes físicas.
• 1.3. Condensadores. Características, códigos y aplicaciones.
• 1.4. Bobinas y transformadores de alta frecuencia. Características, códigos y aplicaciones.
• 2. DIODOS SEMICONDUCTORES Y APLICACIONES
• 2.1. Generalidades - Teoría de los semiconductores. Estructura y propiedades.
• 2.2. Diodos semiconductores - Diodos de función especial.
• 3. TRANSISTORES BIPOLARES
• 3.1. Teoría del transistor bipolar, estructura y propiedades.
• 3.2. Tipos de transistores - Transistores de función especial.
• 3.3. Polarización del transistor.
• 3.4. El Transistor como: interruptor, amplificador.
• 3.5. Circuitos de polarización del transistor .
• 4. TRANSISTORES DE EFECTO DE CAMPO JFET
• 4.1. Teoría del transistor de efecto de campo, estructura y propiedades.
• 4.2. Polarizaciones del transistor de efecto de campo.
• 4.3. Usos y aplicaciones de los transistores de efecto de campo.
• 5. OTROS SEMICONDUCTORES
• 5.1. Tiristores y Triac’s.
• 5.2. Usos y aplicaciones de los tiristores y triacs.
• 5.3. Componentes semiconductores especiales.
• 6. TECNOLOGÍA DE LOS CIRCUITOS INTEGRADOS (IC’S)
• 6.1. Los circuitos integrados, estructura y propiedades.', 2, 25, 'Planes y Programas de Educacion Tecnica EPJA 2023 (RM 1040/2022)'),
  ('CEA', 'Electricidad Industrial', 'Técnico Medio I', 2, 'INSTALACIONES ELECTRICAS II Y LABORATORIO', '• 1. FUNDAMENTOS DE LAS INSTALACIONES INDUSTRIALES
• 1.1. Definiciones y características de las instalaciones industriales.
• 1.2. Materiales, accesorios y canalización (características técnicas).
• 1.3. Características técnicas de ejecución en instalaciones industriales. PRÁCTICA 1. UTILIZACIÓN DE HERRAMIENTAS ESPECIALES
• 1.1. Dobladores de tubo MT.
• 1.2. Uso de herramientas prensa terminales de conductores.
• 2. DIMENSIONAMIENTO DE LOS CIRCUITOS INDUSTRIALES
• 2.1. Determinación de la potencia instalada y demanda máxima.
• 2.2. Cálculo de las corrientes nominales y de protección.
• 2.3. Métodos de cálculo de las secciones de los alimentadores.
• 2.4. Selección de los elementos de control y protección.
• 2.5. Ejercicios de aplicación. PRÁCTICA 2. ESTUDIO PRÁCTICO Y PREPARACIÓN PREVIA DE MATERIALES, ACCESORIOS EN INSTALACIONES INDUSTRIALES
• 2.1. Trabajos previos de preparación de conductores y electroductos.
• 2.2. Estudio práctico de resistores, motores, y capacitores.
• 2.3. Estudio práctico de elementos de mando y protección. PRÁCTICA 3. MONTAJE DEL TABLERO DE PROTECCIÓN Y MEDICIÓN PARA MEDIDORES DE ENERGÍA
• 3.1. Requerimiento de materiales para el tablero de medidores con alimentación trifásica 380V según norma boliviana.
• 3.2. Armado del tablero de protección y medición según norma.
• 3.3. Cableado del tablero de protección y medición.
• 3.4. Prueba del tablero de protección y medición (continuidad y con carga).
• 4. DIMENSIONAMIENTO E INSTALACIÓN DE CAPACITORES PARA EL MEJORAMIENTO DEL FACTOR DE POTENCIA
• 4.1. Definición del factor de potencia.
• 4.2. Cálculo de la potencia reactiva de compensación.
• 4.3. Selección e instalación del banco de capacitores.
• 4.4. Ejercicios de aplicación.
• 5. TIPOS DE INSTALACIÓN INDUSTRIAL
• 5.1. Descripción general de los puestos de transformación y equipos de medición.
• 5.2. Tipos de puestos de transformación.
• 5.3. Requerimientos mínimos de un puesto de transformación. PRÁCTICA 5. IMPLEMENTACIÓN DE TABLEROS DE CONTROL, PROTECCIÓN Y MEDICIÓN
• 5.1. Tableros principales de medición y protección industrial.
• 5.2. Tableros secundarios de protección industrial.
• 5.3. Tableros de control y automatización industrial.
• 5.4. Pruebas y ajuste de circuitos de instalación industrial.
• 6. SISTEMAS DE PUESTA A TIERRA
• 6.1. Tipos de sistemas de puesta a tierra.
• 6.2. Medición y mejoramiento de las puestas a tierra.
• 6.3. Puesta a tierra en puestos de transformación para instalaciones industriales. PRÁCTICA 6. PUESTA A TIERRA
• 6.1. Medición de la resistividad del terreno con y sin puesta a tierra.
• 6.2. Requerimiento de material según sistema de puesta a tierra.
• 6.3. Armado de una puesta a tierra básico.
• 6.4. Prueba de la puesta a tierra.
• 6.5. Soldadura.
• 7. SISTEMAS DE EMERGENCIA DE ENERGÍA ELÉCTRICA
• 7.1. Tipos de sistemas de emergencia.
• 7.2. Ubicación y dimensionamiento.
• 7.3. Instalación de los sistemas de emergencia. PRÁCTICA 7. TABLERO DE CONTROL DE SISTEMA DE EMERGENCIA
• 7.1. Requerimiento de material.
• 7.2. Sistema de emergencia para hospitales.
• 7.3. Sistema de emergencia para bancos.
• 7.4. Sistemas de energías especiales.
• 7.5. Prueba de tablero de control.
• 8. PROYECTO DE INSTALACIÓN INDUSTRIAL
• 8.1. Disposición de las cargas.
• 8.2. Dimensionamiento de los circuitos alimentadores y derivados.
• 8.3. Dimensionamiento de los circuitos de control y protección.
• 8.4. Dimensionamiento del puesto de transformación.
• 8.5. Memoria técnica.
• 8.6. Diseño de plano eléctrico industrial. PRÁCTICA 8. IDENTIFICACIÓN E INSTALACIÓN DE MOTORES ELÉCTRICOS
• 8.1. Tipos de conexión e instalación.
• 8.2. Instalación de motores de cc.
• 8.3. Instalación de motores monofásicos.
• 8.4. Instalación de motores trifásicos.
• 8.5. Instalación de motores especiales.', 3, 25, 'Planes y Programas de Educacion Tecnica EPJA 2023 (RM 1040/2022)'),
  ('CEA', 'Electricidad Industrial', 'Técnico Medio I', 2, 'MÁQUINAS ELÉCTRICAS II LABORATORIO Y TALLER', '• 1. CARACTERÍSTICAS CONSTRUCTIVAS DE LOS MOTORES MONOFÁSICOS
• 1.1. Definición de los motores monofásicos - Partes de los motores monofásicos.
• 2. ECUACIONES DE FUNCIONAMIENTO DE LOS MOTORES MONOFÁSICOS 2.1 F.E.M de un conductor - F.E.M de una espira - Circuito equivalente de un motor monofásico.
• 3. BOBINADOS DE MOTORES MONOFÁSICOS 3.1 Definición de un devanado - Tipos de devanados - Cálculo de un devanado - Diagrama panorámico - Cálculo para el cambio de tensión y velocidad.
• 4. MOTOR MONOFÁSICO DE FASE PARTIDA - MOTOR MONOFÁSICO CON CONDENSADOR - MOTOR PASO A PASO - MOTOR BUSLES 4.1 Definición de un motor monofásico de fase partida. 4.2 Principio de funcionamiento - Par motor - Circuito de funcionamiento. LABORATORIOS
• 1. ENSAYO DE MOTOR DE FASE PARTIDA Ensayo 1. Característica de vacío - con carga.
• 2. ENSAYO DE MOTOR CON CONDENSADOR Ensayo 2. Característica de vacío - con carga. PRÁCTICA 1. DIAGNÓSTICO Y DETECCIÓN DE FALLAS EN MOTORES MONOFÁSICOS.
• 1.1. Técnicas y metodologías de detección de fallas eléctricas y mecánicas, invasivas y no invasivas.
• 1.2. Localización de contactos a masa.
• 1.3. Localización de corto circuitos en devanados.
• 1.4. Localización de continuidad eléctrica.
• 1.5. Detección de desgastes mecánicos. PRÁCTICA 2. TÉCNICAS DE REBOBINADO DE MOTORES MONOFÁSICOS
• 2.1. Obtención de datos técnicos para el rebobinado.
• 2.2. Medición de números de conductor para bobinados.
• 2.3. Extracción de devanados de trabajo.
• 2.4. Extracción de devanados de arranque.
• 2.5. Preparación de moldes para rebobinado.
• 2.6. Preparación de materiales aislantes.', 4, 25, 'Planes y Programas de Educacion Tecnica EPJA 2023 (RM 1040/2022)'),
  ('CEA', 'Electricidad Industrial', 'Técnico Medio I', 3, 'EMPRENDIMIENTO PRODUCTIVO', '', 1, 25, 'Planes y Programas de Educacion Tecnica EPJA 2023 (RM 1040/2022)'),
  ('CEA', 'Electricidad Industrial', 'Técnico Medio II', 1, 'SEGURIDAD OCUPACIONAL Y MEDIO AMBIENTE', '• 1. SEGURIDAD OCUPACIONAL
• 1.1. Introducción
• 1.2. Salud ocupacional, higiene y seguridad industrial.
• 1.3. Impacto ambiental - Riesgos ocupacionales típicos.
• 1.4. Accidente de trabajo - Causas del accidente de trabajo.
• 1.5. Tipos de accidente - Consecuencias del accidente.
• 1.6. Primeros auxilios - Maniobra de Heimlich y RCP.
• 1.7. Prevención y control de accidentes.
• 2. RIESGOS ELÉCTRICOS Y FUEGO
• 2.1. Funcionamiento mecánico y eléctrico del corazón.
• 2.2. Fibrilación ventricular del corazón por shock eléctrico.
• 2.3. Influencia del valor de la corriente eléctrica sobre el cuerpo humano.
• 2.4. Factores que afectan a la gravedad de la descarga.
• 2.5. Prevención y control de accidentes eléctricos.
• 2.6. Accidentes por incendios.
• 2.7. Causas, prevención y control de accidentes por fuego.
• 2.8. Uso de Extintores.
• 3. HIGIENE OCUPACIONAL
• 3.1. Fundamentos de la Higiene.
• 3.2. Riesgos Físicos - Químicos - Biológicos - Ergonómicos y Psicosociales.
• 3. MEDIDAS GENERALES DE PREVENCIÓN Y CONTROL DE RIESGOS
• 3.1. Normativas vigentes.
• 3.2. Prevención de riesgos durante el proyecto.
• 3.3. ¿Investigación, registro y análisis de accidentes - Análisis 5 por qué?.
• 3.4. Mantenimiento preventivo
• 3.5. Sistema de ventilación.
• 3.6. Señalización y resguardo.
• 3.7. Educación - Orden y Limpieza - Metodología 5S.
• 3.8. Medios de protección personal.
• 3.9. Servicio médico y cursos sobre primeros auxilios.
• 4. ¿QUÉ ES EL MEDIO AMBIENTE Y PROBLEMAS AMBIENTALES?
• 4.1. Cómo cuidar el medio ambiente - Capa de Ozono.
• 4.2. Deslizamientos - Incendios forestales - Inundaciones - Erosiones - Degradaciones.
• 5. SANEAMIENTO AMBIENTAL Y LA BASURA
• 5.1. ¿Qué es saneamiento ambiental?.
• 5.2. Limpieza e higiene personal.
• 5.3. Residuos, reciclaje y reutilización.
• 5.4. Residuos orgánicos - inorgánicos.', 1, 25, 'Planes y Programas de Educacion Tecnica EPJA 2023 (RM 1040/2022)'),
  ('CEA', 'Electricidad Industrial', 'Técnico Medio II', 1, 'ELECTRÓNICA DE POTENCIA', '• 1. CONMUTADORES ELECTRÓNICOS DE POTENCIA
• 1.1. Generalidades - Relés. Propiedades y características funcionales.
• 1.2. Diodos de potencia. Propiedades y características funcionales.
• 1.3. Tipos de conmutadores - El SRC (tiristor). Propiedades y características funcionales.
• 1.4. Triacs y Diacs. Propiedades y características funcionales.
• 1.5. El transistor bipolar en régimen de conmutación.
• 1.6. El transistor MOSFET en régimen de conmutación.
• 1.7. IGBTs. Propiedades y características funcionales.
• 1.8. Prácticas de aplicación.
• 2. REGULADORES E INTERRUPTORES DE CORRIENTE CONTINÚA Y ALTERNA
• 2.1. Introducción y definiciones - . Interruptores estáticos de corriente alterna.
• 2.2. Reguladores estáticos de corriente alterna - Interruptores de corriente continua con tiristores.
• 2.3. Circuitos de bloqueo - Reguladores de corriente continua con tiristores.
• 2.4. Prácticas de aplicación.
• 3. RECTIFICADORES NO CONTROLADOS
• 3.1. Introducción a los circuitos rectificadores - Tipos de rectificadores.
• 3.2. Rectificadores monofásicos de media onda y onda completa.
• 3.3. Rectificadores trifásicos - Efectos de la conmutación en rectificadores polifásicos.
• 3.4. Calidad de la tensión DC a la salida: diseño de filtros.
• 3.5. Prácticas de aplicación.
• 4. RECTIFICADORES CONTROLADOS
• 4.1. Introducción - Rectificadores controlados monofásicos de media onda.
• 4.2. Rectificadores controlados monofásicos de onda completa.
• 4.3. Límites de inversión: fallo de conmutación y ángulo de margen.
• 4.4. Circuitos de disparo - Rectificadores controlados trifásicos - Prácticas de aplicación.
• 5. INVERSORES DC/AC
• 5.1. Generalidades - Principio de funcionamiento y diseño.
• 5.2. Diferentes técnicas de inversión - Control de inversores y estabilización - Prácticas de aplicación.
• 6. CONVERSORES DC/DC
• 6.1. Generalidades - El convertidor reductor. Principios de funcionamiento y diseño.
• 6.2. El convertidor elevador. Principios de funcionamiento y diseño.
• 6.3. Convertidores reductor-elevador y elevador-reductor.
• 6.4. Topologías en puente completo, semi puente y push-pull.
• 6.5. Control de convertidores DC/DC. La técnica de modulación por anchura de pulsos (PWM).
• 6.6. Prácticas de aplicación.
• 7. MANTENIMIENTO Y CONTROL DE SISTEMAS ELECTRÓNICOS
• 7.1. Uso y manejo de manuales de Servio guías de mantenimiento y catálogos.
• 7.2. Manejo del generador de funciones - Manejo del osciloscopio.
• 7.3. Sistemas de transmisión de señales - Sistemas de recepción de señales.
• 7.4. Sistemas que controlan servomecanismos .
• 7.5. Análisis y seguimiento de etapas (RF, AF, AVR, AMP, …)
• 7.6. Métodos y técnicas de diagnóstico y reparación.
• 7.7. Prácticas aplicadas a métodos y técnicas.', 2, 25, 'Planes y Programas de Educacion Tecnica EPJA 2023 (RM 1040/2022)'),
  ('CEA', 'Electricidad Industrial', 'Técnico Medio II', 2, 'AUTOMATISMO ELÉCTRICO', '• 1. FUNDAMENTOS DE AUTOMATISMOS ELÉCTRICOS
• 1.1. La automatización, concepto, desarrollo y áreas de aplicación.
• 1.2. Normas eléctricas.
• 1.3. Símbolos eléctricos.
• 1.4. Estructura de un automatismo.
• 1.5. Procesos continuos.
• 2. IDENTIFICACIÓN Y CARACTERÍSTICAS DE COMPONENTES
• 2.1. El Contactor, partes, principio de funcionamiento, representación y selección.
• 2.2. Elementos de maniobra, clasificación, tipos, características y selección.
• 2.3. Dispositivos de mando y señalización, clasificación, representación y selección.
• 2.4. Dispositivos de protección, clasificación, tipos, representación y dimensionamiento.
• 2.5. Relés, clasificación, representación y selección.
• 2.6. Otros componentes eléctricos.
• 3. SENSORES Y TRANSDUCTORES 3.1 Definición generales. 3.2 Sensores de contacto. 3.3 Sensores de aproximación. 3.4 Acondicionamiento de señales. LABORATORIOS
• 1. EL CONTACTOR
• 1.1. Demostrar las partes de un contactor de CA.
• 1.2. Ensayo del contactor de CA.
• 1.3. Demostrar las partes de un contactor de CC.
• 1.4. Ensayo del contactor de CC.
• 2. ELEMENTOS DE MANIOBRA
• 2.1. Ensayo de los pulsadores.
• 2.2. Ensayo de los elementos de protección de corto circuito.
• 2.3. Ensayo de los elementos de protección contra sobre corrientes.
• 2.4. Los elementos de señalización.
• 3. LÓGICA SECUENCIAL
• 3.1. Explicar las características de los entrenadores de control secuencial de motores.
• 3.2. Demostrar el Algebra de Boole (AND-OR-NAND-NOR).
• 3.3. Circuito de control - circuito de fuerza.
• 3.4. Ensayo de un motor trifásico.', 3, 25, 'Planes y Programas de Educacion Tecnica EPJA 2023 (RM 1040/2022)'),
  ('CEA', 'Electricidad Industrial', 'Técnico Medio II', 2, 'ENERGÍAS ALTERNATIVAS', '• 1. INTRODUCCIÓN A LA ENERGÍA SOLAR.
• 1.1. Energía solar.
• 1.2. Modelo matemático aplicado.
• 1.3. Disponibilidad del recurso sol.
• 2. LOS MÓDULOS FOTOVOLTAICOS
• 2.1. Efecto fotovoltaico.
• 2.2. La celda solar fotovoltaica circuito equivalente y ecuación característica.
• 2.3. El módulo fotovoltaico circuito equivalente y ecuación característica.
• 2.4. Factor de forma y rendimiento de los módulos fotovoltaicos.
• 2.5. Tipos de celdas solares, estructuras y materiales.
• 3. EL ACUMULADOR DE ENERGÍA Y EL REGULADOR DE CARGA
• 3.1. Los acumuladores de plomo y ácido sulfúrico.
• 3.2. Los acumuladores de ion de litio.
• 3.3. El regulador de carga.
• 4. EL INVERSOR DC/AC
• 4.1. El balasto electrónico.
• 4.2. El inversor de potencia.
• 5. BOMBAS DE AGUA EN SISTEMAS FOTOVOLTAICOS
• 5.1. Características de las bombas f.
• 5.2. Tipos de bombas fvs.
• 6. INSTALACIONES FOTOVOLTAICAS.
• 6.1. Generador fotovoltaico.
• 6.2. Elementos de una instalación fotovoltaica. LABORATORIO
• 1. Medición de la radiación solar.
• 2. Pruebas de los módulos fotovoltaicos.
• 3. Prueba de los reguladores de carga y acumuladores de energía.
• 4. Pruebas de los inversores DC/AC.
• 5. Prueba de bombas de agua para sistemas fotovoltaicos.', 4, 25, 'Planes y Programas de Educacion Tecnica EPJA 2023 (RM 1040/2022)'),
  ('CEA', 'Electricidad Industrial', 'Técnico Medio II', 3, 'MODALIDADES DE GRADUACIÓN', '', 1, 25, 'Planes y Programas de Educacion Tecnica EPJA 2023 (RM 1040/2022)'),
  ('CEA', 'Electromecánica', 'Técnico Básico', 1, 'MATEMÁTICA APLICADA I', '• 1. ÁLGEBRA Y LÓGICA FUNCIONAL
• 1.1. Factorización de funciones.
• 1.2. Exponenciación.
• 1.3. Radicación.
• 1.4. Álgebra booleana.
• 1.5. Circuitos lógicos.
• 1.6. Sistemas numéricos.
• 1.7. Circuitos digitales.
• 2. SISTEMAS LINEALES
• 2.1. Ecuaciones lineales.
• 2.2. Sistemas cuadráticos.
• 2.3. Resolución de sistemas lineales.
• 3. TRIGONOMETRÍA
• 3.1. Definiciones e introducción.
• 3.2. Clasificación de los triángulos.
• 3.3. Funciones trigonométricas.
• 3.4. Resolución de triángulos.
• 3.5. Ejercicios de aplicación .
• 4. DETERMINANTES
• 4.1. Cálculo de determinantes.
• 4.2. Desarrollo por cofactores.
• 4.3. Matriz adjunta.
• 4.4. Determinantes por reducción.
• 4.5. Determinantes y sistemas.
• 5. NÚMEROS COMPLEJOS
• 5.1. Sistemas de números complejos.
• 5.2. Operaciones con números complejos.
• 5.3. Representación gráfica de números complejos.', 1, 25, 'Planes y Programas de Educacion Tecnica EPJA 2023 (RM 1040/2022)'),
  ('CEA', 'Electromecánica', 'Técnico Básico', 1, 'FÍSICA APLICADA I', '• 1. MAGNITUDES Y UNIDADES
• 1.1. Generalidades.
• 1.2. Notación científica.
• 1.3. Magnitudes, unidades básicas y derivadas.
• 1.4. Múltiplos y submúltiplos.
• 1.5. Conversión de unidades.
• 1.6. Análisis dimensional.
• 1.7. Problemas de aplicación.
• 2. VECTORES
• 2.1. Sistemas coordenados.
• 2.2. Magnitudes vectoriales y escalares.
• 2.3. Tipos y propiedades de los vectores.
• 2.4. Componentes de un vector y vectores unitarios.
• 2.5. Suma y resta de vectores.
• 2.6. Producto de un vector por un escalar.
• 2.7. Producto escalar.
• 2.8. Producto vectorial.
• 2.9. Problemas de aplicación.
• 3. CINEMÁTICA
• 3.1. Generalidades.
• 3.2. Posición, velocidad y rapidez.
• 3.3. Velocidad y rapidez instantánea.
• 3.4. Movimiento rectilíneo uniforme.
• 3.5. Movimiento uniformemente variado.
• 3.6. Caída libre.
• 3.7. Movimiento parabólico.
• 3.8. Movimiento circular.
• 3.9. Fuerzas en vigas y cables.
• 3.10. Problemas de aplicación.
• 4. TRABAJO, ENERGÍA Y POTENCIA 4.1 Trabajo. 4.2 Potencia. 4.3 Energía, energía potencial y cinética. 4.4 Conservación de la energía. 4.5 Otras formas de energía. 4.6 Problemas de aplicación.', 2, 25, 'Planes y Programas de Educacion Tecnica EPJA 2023 (RM 1040/2022)'),
  ('CEA', 'Electromecánica', 'Técnico Básico', 2, 'DIBUJO TÉCNICO', '• 1. NORMAS DE DIBUJO TÉCNICO
• 1.1. El dibujo técnico.
• 1.2. Instrumentos de dibujo y su uso.
• 1.3. Formatos de hojas de dibujo y carimbo para rotulaciones.
• 1.4. Tipos de dibujo, líneas y escritura.
• 1.5. Representaciones gráficas.
• 2. ESCALAS Y ACOTACIONES
• 2.1. Escalas.
• 2.2. Tipos de escalas.
• 2.3. Acotación.
• 2.4. Acotación según planos de referencia y piezas simétricas.
• 2.5. Acotación de ángulos aristas oblicuas.
• 2.6. Acotación de círculos y radios.
• 2.7. Construcción de cuerpos geométricos.
• 3. PROYECCIONES
• 3.1. Representación en perspectiva.
• 3.2. Proyección oblicua.
• 3.3. Proyección isométrica.
• 3.4. Proyección ortogonal.
• 3.5. Representación de cuerpos en sus tres vistas.
• 3.6. Proyección de vistas auxiliares.
• 4. CORTES
• 4.1. Definición de secciones o cortes.
• 4.2. Tipos de cortes: total, medio y parcial.
• 4.3. Cortes longitudinales, transversales y especiales.
• 4.4. Prácticas de aplicación.
• 5. ROSCAS
• 5.1. Terminología de roscas.
• 5.2. Tipos de roscas.
• 5.3. Representación de roscas exteriores, interiores y su acotación.
• 5.4. Pernos, tuercas y arandelas.
• 5.5. Unión de pernos como dibujo de conjunto.
• 6. INTRODUCCIÓN AL CAD
• 6.1. Área de trabajo y configuraciones del CAD.
• 6.2. Herramientas de dibujo.
• 6.3. Herramientas de modificación.
• 6.4. Dibujo en 2D.
• 6.5. Dibujo en 3D.
• 6.6. Aplicaciones de dibujo y ploteado.', 3, 25, 'Planes y Programas de Educacion Tecnica EPJA 2023 (RM 1040/2022)'),
  ('CEA', 'Electromecánica', 'Técnico Básico', 2, 'TECNOLOGÍA Y TALLER MECÁNICO I', '• 1. CONDICIONES DE TRABAJO
• 1.1. El taller.
• 1.2. Almacenes.
• 1.3. Iluminación.
• 1.4. Temperatura ambiente.
• 1.5. Implementos de trabajo y seguridad.
• 2. INSTRUMENTOS DE MEDICIÓN MECÁNICA
• 2.1. Introducción a la medición.
• 2.2. El vernier.
• 2.3. El micrómetro.
• 3. MECÁNICA DE BANCO
• 3.1. Introducción.
• 3.2. Tornillo de banco y prensas.
• 3.3. Operaciones de trabajo.
• 3.4. Descripción características y usos.
• 3.5. Tipos de ajustes.
• 4. HERRAMIENTAS MANUALES Y INSTRUMENTOS DE TRAZADO
• 4.1. Limas, martillos y destornilladores.
• 4.2. Alicates, cinceles y llaves.
• 4.3. Sierras, rasquetas y escariadores.
• 4.4. Clases de trazado: plano y trazado al aire.
• 4.5. Instrumentos de trazado, reglas, escuadras, gramiles, niveles.
• 4.6. Herramientas de trazado, mármol, paralelas, prismas, granetes.
• 5. ACEROS PARA EL MECANIZADO
• 5.1. Generalidades .
• 5.2. Composición de los aceros.
• 5.3. Clasificación de los aceros.
• 5.4. Identificación de los aceros.
• 6. EL TALADRO
• 6.1. Definición.
• 6.2. Clases de máquinas de taladrar.
• 6.3. Clases de perforaciones.
• 6.4. La broca y su clasificación.
• 6.5. Refrigerantes.
• 6.6. Técnicas para el taladrado.
• 7. AFILADO DE HERRAMIENTAS DE CORTE
• 7.1. Afilado de la cuchilla.
• 7.2. Afilado de brocas.
• 8. VELOCIDAD, FUERZA Y POTENCIA DE CORTE
• 8.1. Velocidad de corte.
• 8.2. Ángulo de corte y filo de las herramientas.
• 8.3. Influencia del tratamiento térmico y refrigeración.
• 8.4. Valores prácticos de la velocidad de corte.
• 9. MÁQUINAS, HERRAMIENTAS
• 9.1. Introducción.
• 9.2. Aplicación y usos.
• 10. EL TORNO MECÁNICO
• 10.1. Introducción.
• 10.2. Clasificación de los tornos.
• 10.3. Descripción del torno.
• 10.4. Principio de funcionamiento.
• 10.5. El bastidor.
• 10.6. El cabezal fijo.
• 10.7. El cabezal móvil.
• 10.8. Carros; longitudinal, transversal, superior.
• 10.9. Caja de avances y pasos de roscas.
• 11. MECANIZADO DE PIEZA EN MÁQUINAS HERRAMIENTAS
• 11.1. Cilindrado.
• 11.2. Refrentado.
• 11.3. Tronzado.
• 11.4. Ranurado.
• 11.5. Roscado interior.
• 11.6. Roscado exterior.
• 11.7. Taladrado.
• 11.8. Mandrinado.
• 11.9. Escariado.
• 11.10. Moleteado.
• 12. LA LIMADORA
• 12.1. Generalidades.
• 12.2. Elementos principales que la constituyen.
• 12.3. Principio de funcionamiento.
• 12.4. Técnicas de operaciones.
• 12.5. Normas de seguridad industrial.
• 13. MANTENIMIENTO EN MÁQUINAS HERRAMIENTAS
• 13.1. Introducción.
• 13.2. Mantenimiento preventivo.
• 13.3. Mantenimiento correctivo.', 4, 25, 'Planes y Programas de Educacion Tecnica EPJA 2023 (RM 1040/2022)'),
  ('CEA', 'Electromecánica', 'Técnico Básico', 3, 'EMERGENTE', '• 1. MECÁNICA DE VEHÍCULOS ELÉCTRICOS
• 2. MECÁNICA DE VEHÍCULOS HÍBRIDOS
• 3. OTROS', 1, 25, 'Planes y Programas de Educacion Tecnica EPJA 2023 (RM 1040/2022)'),
  ('CEA', 'Electromecánica', 'Técnico Auxiliar', 1, 'TRATAMIENTOS TÉRMICOS', '• 1. CARACTERÍSTICAS DE LOS MATERIALES METÁLICOS
• 1.1. Introducción.
• 1.2. Estructura de los metales.
• 1.3. Propiedades generales de los metales.
• 1.4. Materiales férreos.
• 1.5. Metales y aleaciones no férreas.
• 1.6. Diagrama de tiempo, temperatura y transformación.
• 2. CONFORMADO DE METALES
• 2.1. Generalidades.
• 2.2. Fundición.
• 2.3. Flexión.
• 2.4. Forja o estampación en caliente.
• 2.5. Prensado.
• 2.6. Trefilado.
• 2.7. Extrusión.
• 2.8. Laminado.
• 2.9. Estampación.
• 2.10. Troquelado.
• 2.11. Embutición.
• 3. ENSAYOS Y TRATAMIENTOS DE MATERIALES
• 3.1. Introducción.
• 3.2. Ensayos de materiales.
• 3.3. Tratamientos de materiales.
• 3.4. Tratamientos térmicos de los aceros.
• 3.5. Temple.
• 3.6. Revenido.
• 3.7. Recocido.
• 3.8. Normalizado.
• 3.9. Tratamientos mecánicos.
• 4. TRATAMIENTOS TERMOQUÍMICOS
• 4.1. Introducción.
• 4.2. Cementación.
• 4.3. Nitruración.
• 4.4. Cianuración.
• 4.5. Carbonitruración.
• 4.6. Sulfinización.
• 5. RECUBRIMIENTO O TRATAMIENTOS ELECTROLÍTICOS
• 5.1. Introducción.
• 5.2. Cromado.
• 5.3. Niquelado.
• 5.4. Cincado.
• 5.5. Cobreado.
• 6. FUNDICIÓN DE METALES
• 6.1. Introducción.
• 6.2. Materiales e insumos para la fundición de metales.
• 6.3. Elaboración de moldes para fundición.
• 6.4. Técnicas de fundición.', 1, 25, 'Planes y Programas de Educacion Tecnica EPJA 2023 (RM 1040/2022)'),
  ('CEA', 'Electromecánica', 'Técnico Auxiliar', 1, 'MATEMÁTICA APLICADA II', '• 1. FUNCIONES
• 1.1. Definición.
• 1.2. Sistema cartesiano rectangular.
• 1.3. Tipos de funciones.
• 1.4. Funciones inversas.
• 1.5. Ejercicios de aplicación.
• 2. LÍMITES
• 2.1. Definición de límite.
• 2.2. Teorema de límites.
• 2.3. Límites al infinito.
• 2.4. Aplicación de límites.
• 2.5. Ejercicios de aplicación.
• 3. DERIVADAS
• 3.1. Definición de derivada.
• 3.2. Tabla de derivadas.
• 3.3. Derivadas de funciones.
• 3.4. Derivadas de orden superior.
• 3.5. Derivación implícita.
• 3.6. Ejercicios de aplicación.
• 4. INTEGRALES
• 4.1. Definición de la integral.
• 4.2. Tabla y propiedades de la integral.
• 4.3. Métodos de integración.
• 4.4. Aplicación de integrales.
• 4.5. Ejercicios de aplicación.', 2, 25, 'Planes y Programas de Educacion Tecnica EPJA 2023 (RM 1040/2022)'),
  ('CEA', 'Electromecánica', 'Técnico Auxiliar', 2, 'FÍSICA APLICADA II', '• 1. ELECTROSTÁTICA
• 1.1. Carga eléctrica.
• 1.2. Ley de Coulomb.
• 1.3. Campo eléctrico y fuerzas eléctricas.
• 1.4. Líneas de campo eléctrico.
• 1.5. Carga y flujo eléctrico.
• 1.6. Ley de Gauss.
• 1.7. Conductores, capacitancia y Dieléctricos.
• 2. CORRIENTE ELÉCTRICA, DIFERENCIA DE POTENCIAL 2.1 Diferencia de potencial eléctrico.
• 2.2. Flujo de cargas eléctricas.
• 2.3. Ley de Ohm.
• 2.4. Circuitos serie, y paralelo.
• 3. CAMPO MAGNÉTICO Y FUERZAS MAGNÉTICAS
• 3.1. Campo magnético B.
• 3.2. Fuerzas magnéticas sobre una carga.
• 3.3. Flujo magnético.
• 3.4. Ley de Biot - Savart.
• 3.5. Ley de Ampere.
• 3.6. Materiales ferromagnéticos.
• 3.7. Solenoides y toroides.
• 4. INDUCCIÓN ELECTROMAGNÉTICA
• 4.1. Ley de inducción de Faraday.
• 4.2. Ley de Lenz.
• 4.3. FEM en movimiento o cinética.
• 4.4. Campos eléctricos inducidos.', 3, 25, 'Planes y Programas de Educacion Tecnica EPJA 2023 (RM 1040/2022)'),
  ('CEA', 'Electromecánica', 'Técnico Auxiliar', 2, 'CIRCUITOS ELÉCTRICOS I', '• 1. COMPONENTES PASIVOS
• 1.1. Resistores.
• 1.2. Condensadores.
• 1.3. Bobinas.
• 2. CORRIENTE VOLTAJE Y RESISTENCIA
• 2.1. El voltaje.
• 2.2. Fuente fija de energía eléctrica.
• 2.3. Potencia.
• 2.4. Energía.
• 3. INSTRUMENTOS DE MEDICIÓN Y MAGNITUDES ELÉCTRICAS
• 3.1. Generalidades.
• 3.2. Instrumentos de medición voltímetro analógico/digital.
• 3.3. Amperímetro, capacímetro.
• 3.4. Ohmímetro.
• 3.5. Osciloscopio y generadores de funciones.
• 4. ANÁLISIS DE CIRCUITOS ELÉCTRICOS
• 4.1. Circuito básico y definiciones.
• 4.2. Ley de Ohm.
• 4.3. Conexión de resistencias: serie, paralelo, mixto.
• 4.4. Transformaciones delta estrella.
• 4.5. Cálculo de la corriente, tensión.
• 5. ANÁLISIS DE CIRCUITO DE CORRIENTE CC LEYES Y PROCEDIMIENTOS DE APLICACIÓN
• 5.1. 1ra y 2da Ley de Kirchooff.
• 5.2. Principio de reciprocidad.
• 5.3. Análisis de corrientes de rama.
• 5.4. Análisis de malla.
• 5.5. Análisis de proporcionalidad.
• 5.6. Análisis de nodo.
• 5.7. Teorema de Thevenin.
• 5.8. Teorema de Norton.
• 6. FORMAS DE ONDA SENOIDAL ALTERNATIVA
• 6.1. Introducción.
• 6.2. La onda senoidal.
• 6.3. La relación de fase.
• 6.4. Valor promedio.
• 6.5. Valor efectivo.', 4, 25, 'Planes y Programas de Educacion Tecnica EPJA 2023 (RM 1040/2022)'),
  ('CEA', 'Electromecánica', 'Técnico Auxiliar', 3, 'EMERGENTE', '• 1. SISTEMAS DE TRANSMISIÓN
• 2. SISTEMAS DE FRENOS
• 3. OTROS', 1, 25, 'Planes y Programas de Educacion Tecnica EPJA 2023 (RM 1040/2022)'),
  ('CEA', 'Electromecánica', 'Técnico Medio I', 1, 'TECNOLOGÍA Y TALLER MECÁNICO II', '• 1. MÁQUINAS FRESADORAS
• 1.1. Generalidades.
• 1.2. Principio de funcionamiento.
• 1.3. Partes de la fresadora.
• 1.4. Clasificación.
• 1.5. Fresadora horizontal.
• 1.6. Fresadora vertical.
• 1.7. Fresadora universal.
• 1.8. Fresadoras especiales.
• 2. HERRAMIENTAS Y ACCESORIOS DE LA FRESADORA
• 2.1. Herramientas de cortes la fresa.
• 2.2. Tipos de fresas.
• 2.3. Materiales de las fresas.
• 2.4. Juego de engranajes.
• 2.5. Juego de discos.
• 2.6. Juego de fresolines.
• 2.7. Cabezal divisor.
• 3. OPERACIONES BÁSICAS DE MECANIZADO EN LA FRESADORA
• 3.1. Generalidades.
• 3.2. Montaje de piezas, fresa y accesorios.
• 3.3. Preparación de la fresadora.
• 3.4. Procedimientos de fresado.
• 3.5. Trabajo o acción de las fresas.
• 3.6. Planeado.
• 3.7. Biselados.
• 3.8. Ranurado.
• 4. CÁLCULO Y TALLADO DE ENGRANAJES RECTOS
• 4.1. Generalidades.
• 4.2. Cálculos para el torneado.
• 4.3. Cálculos para el fresado.
• 4.4. Construcciones.
• 4.5. Verificación.
• 5. CÁLCULO Y CONSTRUCCIÓN DE ENGRANAJES HELICOIDALES
• 5.1. Generalidades.
• 5.2. Cálculos para el torneado.
• 5.3. Cálculos para el fresado.
• 5.4. Construcciones.
• 5.5. Verificación.', 1, 25, 'Planes y Programas de Educacion Tecnica EPJA 2023 (RM 1040/2022)'),
  ('CEA', 'Electromecánica', 'Técnico Medio I', 1, 'TERMODINÁMICA', '• 1. INTRODUCCIÓN Y ANÁLISIS DE LA TERMODINÁMICA
• 1.1. Definición.
• 1.2. Sustancia de trabajo.
• 1.3. Sistema cerrado y abierto.
• 1.4. Sustancia pura.
• 1.5. Fases.
• 1.6. Sistema de unidades
• 1.7. Volumen especifico, densidad y densidad relativa.
• 1.8. Presión.
• 1.9. Peso específico.
• 1.10. Temperatura.
• 1.11. Escalas de temperatura.
• 2. DEFINICIONES DE ENERGÍA
• 2.1. Introducción.
• 2.2. Relación entre la materia y la energía.
• 2.3. Energía Potencial Gravitacional.
• 2.4. Energía Cinética.
• 2.5. Energía Interna.
• 2.6. Trabajo.
• 2.7. Calor.
• 3. RELACIONES DE ENERGÍA
• 3.1. Capacidad calorífica.
• 3.2. Calor específico.
• 3.3. Calor específico y volumen constante.
• 3.4. Calor específico y presión constante.
• 3.5. Relación de calor específico de gases ideales.
• 3.6. Calor latente.
• 3.7. Entalpia.
• 3.8. Entropía.
• 4. LEYES DE LA TERMODINÁMICA
• 4.1. Introducción.
• 4.2. La ley cero de la termodinámica.
• 4.3. Primera ley de la termodinámica.
• 4.4. Segunda ley de la termodinámica.
• 4.5. Tercera ley de la termodinámica.
• 5. GASES IDEALES
• 5.1. Introducción.
• 5.2. Ley de Boyle.
• 5.3. Ley de Charles-Gay Lussac.
• 5.4. Ecuación de estado.
• 6. ANÁLISIS DE PROCESOS TERMODINÁMICOS
• 6.1. Proceso a volumen vonstante- Isocórico.
• 6.2. Proceso a presión constante- Isobárico.
• 6.3. Proceso a temperatura constante- Isotérmico.
• 6.4. Proceso A entropía constante- Isoentrópico.
• 6.5. Proceso Politrópico.
• 7. ANÁLISIS DE CICLOS REVERSIBLES
• 7.1. Introducción.
• 7.2. Ciclo De Carnot.
• 7.3. Ciclo Otto.
• 7.4. Ciclo Diésel.
• 7.5. Ciclo Stirling.
• 7.6. Ciclo Ericsson.
• 7.7. Ciclo De Refrigeración.', 2, 25, 'Planes y Programas de Educacion Tecnica EPJA 2023 (RM 1040/2022)'),
  ('CEA', 'Electromecánica', 'Técnico Medio I', 2, 'CIRCUITOS ELÉCTRICOS II', '• 1. CORRIENTE ALTERNA
• 1.1. Generación de corriente alterna.
• 1.2. Funciones periódicas.
• 1.3. La función senoidal en C.A.
• 2. ANÁLISIS DE CIRCUITOS
• 2.1. Circuito resistivo.
• 2.2. Circuito inductivo.
• 2.3. Circuito capacitivo.
• 2.4. Circuito en serie.
• 2.5. Circuito en paralelo.
• 2.6. Resolución de problemas.
• 3. IMPEDANCIA COMPLEJA
• 3.1. Números complejos.
• 3.2. Paso de forma polar a binómico.
• 3.3. Paso de forma binómica a polar.
• 3.4. Gráficos fasoriales.
• 4. POTENCIA ELÉCTRICA
• 4.1. Potencia activa.
• 4.2. Potencia reactiva.
• 4.3. Potencia aparente.
• 4.4. Factor de potencia, triángulos de potencia.
• 5. TEOREMAS FUNDAMENTALES
• 5.1. Leyes de Kirchhoff.
• 5.2. Método de corrientes de malla.
• 5.3. Método de tensiones de nudos.
• 5.4. Método de superposición.
• 5.5. Método de Thevenin y Northon.
• 5.6. Ejercicios de aplicación.
• 6. CIRCUITO POLIFÁSICO.
• 6.1. Sistema bifásico.
• 6.2. Sistema trifásico.
• 6.3. Sistema en triangulo y en estrella.
• 6.4. Fasores de las tensiones.
• 6.5. Cargas equilibradas y conectadas en triángulo.
• 6.6. Cargas equilibradas y conectadas en estrella.
• 6.7. Equivalencia de las conexiones estrella- triángulo.', 3, 25, 'Planes y Programas de Educacion Tecnica EPJA 2023 (RM 1040/2022)'),
  ('CEA', 'Electromecánica', 'Técnico Medio I', 2, 'SOLDADURA I', '• 1. LA SOLDADURA OXIACETILÉNICA
• 1.1. Generalidades.
• 1.2. Definición.
• 1.3. Soldabilidad y coeficiente de soldabilidad.
• 1.4. Reglas básicas de seguridad.
• 1.5. Equipos de protección personal.
• 2. EQUIPOS Y ACCESORIOS
• 2.1. Botellones de oxígeno y acetileno.
• 2.2. Generadores de acetileno: clasificación.
• 2.3. Partes, elementos y accesorios de un generador de acetileno.
• 2.4. Conductores de gases (flexibles y rígidos). 2.5 Manorreductores: función y clasificación.
• 2.6. Válvulas de seguridad y alivio.
• 2.7. Normas de seguridad y mantenimiento en equipos de de soldadura OAW.
• 3. MANEJO Y REGULACIÓN DEL SOPLETE OXIACETILÉNICO
• 3.1. Principio de trabajo.
• 3.2. Clasificación:
• 3.2.1. Soplete de alta presión.
• 3.2.2. Soplete de baja presión.
• 3.2.3. Otros tipos de soplete.
• 3.2.4. Selección del soplete.
• 3.3. Procedimientos de encendido y regulación de la llama.
• 3.3.1. Instrucciones.
• 3.3.2. Llama oxidante, neutra y carburante.
• 3.3.3. Características térmicas y químicas de la llama.
• 3.3.4. Reglaje de la llama según el tipo y número de boquilla.
• 3.3.5. Regulación y control de la llama en generadores de acero.
• 3.4. Cuidado y mantenimiento del soplete y boquillas.
• 4. TÉCNICAS EN LA SOLDADURA OXIACETILÉNICA
• 4.1. Factores que condicionan la correcta ejecución.
• 4.1.1. Características del metal a soldar.
• 4.1.2. Selección e identificación del material de aportación.
• 4.1.3. Calentamiento y fusión de piezas y del metal de aporte.
• 4.2. Preparación de bordes: A tope, solape, borde, esquina y tipo T.
• 4.3. Fijación de las piezas por medios mecánicos.
• 5. POSICIONES DE SOLDADURA EN PROCESO OAW
• 5.1. Soldadura plana 1G, 1F.
• 5.2. Soldadura horizontal 2G, 2F.
• 5.3. Soldadura vertical ascendente y descendente 3G y 3F.
• 5.4. Soldadura bajo techo o sobre cabeza 4G,4F.
• 5.5. Soldadura de tubos 1G R, 5G y 6G.
• 6. SOLDADURA EN MATERIALES NO FERROSOS
• 6.1. Soldadura de bronce.
• 6.2. Soldadura de aluminio.
• 6.3. Soldadura de cobre.
• 6.4. Técnicas y métodos de unión.
• 6.5. Emanación de gases tóxicos.
• 7. INTRODUCCIÓN DE LA SOLDADURA ELÉCTRICA 7.1 Generalidades.
• 7.2. Definición.
• 7.3. Corriente eléctrica.
• 7.4. Voltaje eléctrico.
• 7.5. Resistencia eléctrica.
• 7.6. Potencia eléctrica.
• 7.7. Corriente continua y alterna.
• 7.8. Instalación del circuito y funcionamiento.
• 7.9. Reglas básicas de seguridad.
• 8. MÁQUINAS ELÉCTRICAS DE SOLDAR
• 8.1. Introducción.
• 8.2. Fuentes de corriente y voltaje.
• 8.3. Voltaje máximo y nominal.
• 8.4. Máquinas de corriente continua y alerna.
• 8.5. Componentes de una máquina de soldar eléctrica.
• 8.6. Funcionamiento de una máquina de soldar eléctrica.
• 8.7. Ciclo de trabajo.
• 9. LA SOLDADURA POR ARCO ELÉCTRICO
• 9.1. Introducción.
• 9.2. Soldadura por arco eléctrico manual con electrodo.
• 9.3. Generación del arco eléctrico.
• 9.4. Protección de la zona del arco eléctrico.
• 9.5. Higiene y seguridad industrial en la soldadura.
• 10. ELECTRODOS
• 10.1. Definición y partes.
• 10.2. Electrodos revestidos y funciones del revestimiento.
• 10.3. Clasificación y codificación según norma aws.
• 10.4. Cálculo del amperaje.
• 10.5. Cálculo de la resistencia del electrodo.
• 10.6. Interpretación de catálogos.
• 10.7. Selección y aplicación correcta del electrodo.
• 11. TÉCNICAS Y NORMAS SOBRE POSICIONES
• 11.1. Posición plano horizontal (1-G).
• 11.2. Posición cornisa (2-G).
• 11.3. Posición vertical ascendente y Descendente (3-G).
• 11.4. Posición Sobre Cabeza (4 – G).
• 11.5. Soldadura de tubo (5 – G).
• 12. SIMBOLOGÍA DE LA SOLDADURA
• 12.1. Definición.
• 12.2. Importancia.
• 12.3. Simbología normalizada aws.
• 12.4. Simbología básica del cordón de soldadura.
• 12.5. Símbolos de uniones: a tope, a solape, en ángulo, en traslap.
• 12.6. Dimensiones en la simbología.', 4, 25, 'Planes y Programas de Educacion Tecnica EPJA 2023 (RM 1040/2022)'),
  ('CEA', 'Electromecánica', 'Técnico Medio I', 3, 'EMPRENDIMIENTO PRODUCTIVO', '', 1, 25, 'Planes y Programas de Educacion Tecnica EPJA 2023 (RM 1040/2022)'),
  ('CEA', 'Electromecánica', 'Técnico Medio II', 1, 'SOLDADURA II', '• 1. SOLDADURA MIG-MAG
• 1.1. Descripción del proceso.
• 1.2. Características del proceso.
• 1.3. Equipo de soldar MIG MAG.
• 1.4. Tipos de alambres de aporte.
• 1.5. Proceso de soldadura con alambre tubular.
• 1.6. Proceso y aplicación de la soldadura.
• 2. SOLDADURA TIG (ARCO DE TUNGSTENO CON GAS)
• 2.1. Descripción del proceso.
• 2.2. Características del proceso.
• 2.3. Equipo de soldar TIG.
• 2.4. Material de aporte.
• 2.5. Proceso y aplicación de la soldadura.
• 3. SOLDADURA POR ARCO SUMERGIDO
• 3.1. Descripción del proceso.
• 3.2. Características del proceso.
• 3.3. Equipo de soldar por arco sumergido.
• 3.4. Material de aporte y protección.
• 3.5. Proceso y aplicación de la soldadura.
• 4. SIMBOLOGÍA DE SOLDADURAS ESPECIALES
• 4.1. Normas de soldadura.
• 4.2. Normas, códigos y especificaciones en soldadura
• 5. EL ACERO FUNDIDO Y SU SOLDABILIDAD
• 5.1. El acero fundido.
• 5.2. La soldadura de los aceros fundidos.
• 5.3. Acero fundido al 13% de manganeso.
• 6. EL HIERRO FUNDIDO Y SU SOLDABILIDAD
• 6.1. Generalidades.
• 6.2. Clasificación de las fundiciones.
• 6.3. Características de las fundiciones.
• 6.4. Soldabilidad de los diferentes tipos de fierro fundido.
• 7. SOLDABILIDAD DE LOS METALES NO FERROSOS
• 7.1. El aluminio y su soldabilidad.
• 7.2. El cobre y su soldabilidad.
• 7.3. Soldabilidad de los aceros inoxidables.', 1, 25, 'Planes y Programas de Educacion Tecnica EPJA 2023 (RM 1040/2022)'),
  ('CEA', 'Electromecánica', 'Técnico Medio II', 1, 'MÁQUINAS ELÉCTRICAS I', '• 1. FORMA CONSTRUCTIVA DE TRANSFORMADORES
• 1.1. Introducción a los principios de las máquinas eléctricas.
• 1.2. Tipos de transformadores.
• 1.3. Principio de funcionamiento.
• 1.4. Tipos de núcleos.
• 2. TALLER DE BOBINADO DEL TRANSFORMADOR
• 2.1. Sección del núcleo.
• 2.2. Determinación de la potencia.
• 2.3. Determinación del número de espiras.
• 2.4. Selección del alambre.
• 2.5. Acabado de un transformador.
• 2.6. El autotransformador.
• 2.7. Ensayo de verificación del nuevo arrollamiento.
• 2.8. Costo de la reparación.
• 3. ENSAYO DE CONEXIÓN DE TRANSFORMADORES
• 3.1. Transformadores monofásicos en paralelo.
• 3.2. Conexiones estrella-delta, delta- estrella.
• 3.3. Ensayo en vacío.
• 3.4. Ensayo con carga.
• 3.5. Ensayo en cortocircuito.
• 4. MOTORES ELÉCTRICOS DE INDUCCIÓN DE CORRIENTE ALTERNA
• 4.1. Introducción.
• 4.2. Clasificación de las máquinas eléctricas de corriente alterna rotativas.
• 4.4. Aplicación del motor de inducción.
• 5. MOTOR MONOFÁSICO DE INDUCCIÓN
• 5.1. Generalidades.
• 5.2. Principio de funcionamiento.
• 5.3. Motor de fase partida.
• 5.4. Motor con capacitor.
• 5.5. Motor de polos sombreados.
• 5.6. Conexiones.
• 6. TALLER DE BOBINADO DEL MOTOR MONOFÁSICO DE INDUCCIÓN CORRIENTE ALTERNA
• 6.1. Cálculo de bobinado para motores eléctricos de inducción CA.
• 6.2. Cambio de características del motor monofásico.
• 6.3. Identificación y localización de averías.
• 6.4. Registro de recepción de la máquina.
• 6.5. Extracción del antiguo arrollamiento.
• 6.6. Aislamiento de las ranuras.
• 6.7. Confección de las nuevas bobinas.
• 6.8. Colocación de las bobinas en las ranuras.
• 6.9. Conexión de los devanados.
• 6.10. Atado del bobinado.
• 6.11. Verificación eléctrica del nuevo arrollamiento.
• 6.12. Barnizado, escurrido y secado.
• 6.13. Costos del bobinado.
• 7. CARACTERÍSTICAS CONSTRUCTIVAS DE LAS MÁQUINAS DE CORRIENTE CONTINUA
• 7.1. Clasificación de las máquinas de corriente continua.
• 7.2. Estator.
• 7.3. Rotor y colector.
• 7.4. Principio de funcionamiento.
• 7.5. Características de funcionamiento.
• 7.6. Regulación de velocidad.
• 8. TALLER DE BOBINADO DEL MOTOR UNIVERSAL
• 8.1. Parte de un motor universal.
• 8.2. Inversión y regulación de velocidad de un motor universal.
• 8.3. Bobinado de armadura.
• 8.4. Condiciones de bobinado de inducidos de cc.
• 8.5. Toma de datos.
• 8.6. Diagnóstico y desmontaje de fallas del motor.
• 8.7. Extracción del arrollamiento antiguo.
• 8.8. Limpieza y aislamiento del rotor.
• 8.9. Dibujo de esquemas eléctricos.
• 8.10. Ejecución del nuevo bobinado.
• 8.11. Verificación eléctrica del nuevo arrollamiento.
• 8.12. Costo del bobinado.', 2, 25, 'Planes y Programas de Educacion Tecnica EPJA 2023 (RM 1040/2022)'),
  ('CEA', 'Electromecánica', 'Técnico Medio II', 2, 'INSTALACIONES ELÉCTRICAS DOMICILIARIAS', '• 1. DEFINICIONES GENERALES DE ELECTRICIDAD Y NORMA BOLIVIANA NB-777
• 1.1. Generación de electricidad - Transporte - distribución en Bolivia.
• 1.2. Niveles de consumo.
• 2. CONDUCTORES, AISLANTES Y MATERIALES ELÉCTRICOS
• 2.1. Conductores y aislantes - Numeración de conductores AWG, CM y MCM.
• 2.2. Conductores para instalaciones de baja tensión.
• 2.3. Tipos de aislantes y sus propiedades.
• 2.4. Materiales en instalaciones eléctricas y su selección.
• 3. POTENCIA ELÉCTRICA
• 3.1. Determinación de parámetros en instalaciones eléctricas.
• 3.2. Definición de potencia monofásica y trifásica.
• 3.3. Potencia eléctrica en instalaciones de iluminación.
• 3.4. Potencia de electrodomésticos.
• 3.5. Potencia de tomacorrientes y fuerza.
• 3.6. Potencia instalada, demanda, máxima demanda.
• 3.7. Factores de utilización, bajo norma.
• 3.8. Caídas de tensión admisible.
• 4. DIMENSIONAMIENTO DE CONDUCTORES
• 4.1. Criterios para el dimensionamiento de conductores, por capacidad de conducción y por caída de tensión.
• 4.2. Definiciones de acometida, alimentador principal y circuitos secundarios.
• 4.3. Aplicaciones (analíticas y por tablas).
• 5. INSTALACIÓN DE CONDUCTORES
• 5.1. Conductores sobre aisladores (vistas).
• 5.2. Conductores aislados en tubos protectores (empotrados).
• 6. DISPOSITIVOS DE PROTECCIÓN.
• 6.1. Fusibles, características y aplicaciones.
• 6.2. Disyuntores de B.T. y características nominales.
• 6.3. Interruptores diferenciales, características y aplicaciones.
• 7. INSTALACIONES COMPLEMENTARIAS
• 7.1. Instalación de antenas (TV, radio, etc.).
• 7.2. Instalación de sistemas de intercomunicación.
• 7.3. Instalación de teléfonos.
• 7.4. Instalación de música ambiental y vídeos.
• 7.5. Instalaciones con fines especiales.
• 8. PLANOS ELÉCTRICOS
• 8.1. Requerimiento para la presentación de planos de instalaciones residenciales.
• 8.2. Elaboración de planos eléctricos.
• 8.3. Memoria descriptiva.
• 8.4. Presupuesto de material y mano de obra.
• 9. LUMINOTECNIA
• 9.1. Definiciones luminotécnicos.
• 9.2. Tipos de lámparas y luminarias.
• 9.3. Medición de variables luminotécnicos(flujo luminoso).
• 9.4. Sistemas de iluminación.
• 9.5. Calculo de iluminación interior y exterior.
• 10. HERRAMIENTAS Y NORMAS DE INSTALACIONES ELÉCTRICAS
• 10.1. Alicate de fuerza, punta, corte y otros. Pelador y cinta cableadora.
• 10.2. Destornillador estrella, plano y de uso especial, herramientas especiales..
• 10.3. Normas utilizadas en instalaciones eléctricas domiciliarias
• 10.4. Tipos de diagramas de representación de circuitos eléctricos, simbología.
• 11. EMPALMES - CONEXIONES Y DOBLADO DE TUBOS PVC
• 11.1. Técnicas de trabajo de empalmes Tipos de empalme y terminales.
• 11.2. Técnicas de trabajo con tubos PVC Tipos de doblado, boquilla y copa.
• 12. CIRCUITOS DE ILUMINACIÓN CONTROLADOS POR INTERRUPTORES - CONMUTADORES
• 12.1. Circuitos de iluminación incandescente controlados por interruptor simple - dobles - triples.
• 12.2. Circuitos de iluminación incandescente controlados por conmutador de 3 vías - 4 vías.
• 13. CIRCUITOS DE ILUMINACIÓN FLUORESCENTE - LED - CIRCUITOS ESPECIALES
• 13.1. Circuitos de iluminación fluorescente controlados por interruptor - conmutadores.
• 13.2. Circuitos de iluminación con telemando.
• 13.3. Circuitos de iluminación con automático de escalera.
• 14. TOMACORRIENTES - CIRCUITOS DE FUERZA
• 14.1. Circuito de tomacorrientes simple con y sin tierra.
• 14.2. Circuito de tomacorrientes combinado con iluminación.
• 14.3. Circuitos de fuerza - ducha - cocina - calefón y otros.
• 15. CIRCUITOS DE COMUNICACIÓN - SENSORES
• 15.1. Instalación circuitos de llamada - porteros eléctricos - vídeo cámaras.
• 15.2. Instalación de sensores de movimiento - humo - sensores magnéticos - fotoceldas.
• 16. CIRCUITOS DERIVADOS CON DISPOSITIVOS DE PROTECCIÓN
• 16.1. Tablero de distribución principal y secundaria.
• 16.2. Tablero de protección en espacios especiales.
• 17. MEDIDORES DE ENERGÍA
• 17.1. Instalación de un solo tablero de medición.
• 17.2. Instalación de dos y tres medidores (cajas de derivación).
• 17.3. Instalación de más de tres medidores.
• 18. IMPLEMENTACIÓN DEL PLANO ELÉCTRICO
• 18.1. Confiabilidad, seguridad, etc.
• 18.2. Implementación del proyecto de instalaciones eléctricas.
• 19. DOMÓTICA
• 19.1. Introducción a la Domótica e Inmótica.
• 19.2. La casa con tecnología-El hogar digital. Diseño y prescripción de proyectos domóticos e inmóticos. Ahorro de energía.', 3, 25, 'Planes y Programas de Educacion Tecnica EPJA 2023 (RM 1040/2022)'),
  ('CEA', 'Electromecánica', 'Técnico Medio II', 2, 'ELECTRÓNICA I', '• 1. SEMICONDUCTORES Y DIODOS
• 1.1. Introducción a semiconductores.
• 1.2. Polarización del diodo directo- inverso.
• 1.3. Rectificación media onda, y onda completa.
• 1.4. Tipos de diodos: LED, Zener, Fotodiodos.
• 2. TRANSISTOR BIPOLAR (BJT)
• 2.1. Polarización del transistor emisor común, colector común.
• 2.2. Amplificación de señales, conmutadora y reguladora.
• 2.3. Respuesta de frecuencia de los transistores.
• 3. FUENTE DE ALIMENTACIÓN VARIABLES
• 3.1. Introducción a las fuentes de alimentación.
• 3.2. Tipos de fuentes de alimentación.
• 3.3. Estabilizadores de voltaje.
• 4. AMPLIFICADOR OPERACIONAL
• 4.1. Características del amplificador operacional.
• 4.2. Amplificador Inversor.
• 4.3. Amplificador no inversor.
• 4.4. Sumadores - Restadores.
• 4.5. Aplicación de los amplificadores operacionales.
• 5. C.I. 555 Y MODOS DE OPERACIÓN
• 5.1. Temporizadores 555.
• 5.2. Diseño de Astables - Monoastables.
• 5.3. XR2206 y XR8038.
• 6. COMPONENTES ESPECIALES
• 6.1. LDR.
• 6.2. Termistores PTC y NTC.
• 6.3. Fotodiodos.
• 6.4. Fototransistores.
• 7. TEORÍA DE OPERACIÓN DE LOS TIRISTORES
• 7.1. UJT y SCR.
• 7.2. DIAC y TRIAC.', 4, 25, 'Planes y Programas de Educacion Tecnica EPJA 2023 (RM 1040/2022)'),
  ('CEA', 'Electromecánica', 'Técnico Medio II', 3, 'MODALIDADES DE GRADUACIÓN', '', 1, 25, 'Planes y Programas de Educacion Tecnica EPJA 2023 (RM 1040/2022)'),
  ('CEA', 'Electrónica', 'Técnico Básico', 1, 'ÁLGEBRA - DISEÑO Y ELABORACIÓN DE PLACAS IMPRESAS', '• 1. ÁLGEBRA SUPERIOR
• 1.1. Operaciones fundamentales con números.
• 1.2. Operaciones fundamentales con expresiones algebraicas.
• 1.3. Propiedades de los números.
• 1.4. Productos especiales.
• 1.5. Factorización.
• 1.6. Fracciones.
• 1.7. Exponentes.
• 1.8. Radicales.
• 2. ÁLGEBRA LINEAL
• 2.1. Sistemas de ecuaciones lineales.
• 2.2. Matrices, operaciones, matriz inversa.
• 2.3. Determinantes, operaciones con determinantes.
• 3. DISEÑO Y FABRICACIÓN DE PLACA IMPRESA
• 3.1. Técnica para el diseño de placas impresas.
• 3.1.1. Diseño manual.
• 3.1.2. Puntos de soldadura.
• 3.1.3. Dibujo de circuitos impresos.
• 3.1.4. Recomendaciones para el diseño de circuitos impresos.
• 3.2. Materiales para el quemado de placas impresas.
• 3.2.1. Precauciones.
• 3.3. Elaboración de circuitos impresos.
• 3.3.1. Diseño.
• 3.3.2. Quemado.
• 3.3.3. Perforado.
• 3.3.4. Ensamblado.', 1, 25, 'Planes y Programas de Educacion Tecnica EPJA 2023 (RM 1040/2022)'),
  ('CEA', 'Electrónica', 'Técnico Básico', 1, 'INSTRUMENTOS Y COMPONENTES', '• 1. METROLOGÍA
• 1.1. Definiciones fundamentales.
• 1.2. Sistema Internacional de medidas (SI).
• 2. INSTRUMENTOS BÁSICOS DE MEDICIÓN
• 2.1. El multímetro Analógico/Digital.
• 2.2. Óhmetro.
• 2.3. Voltímetro AC/DC.
• 2.4. Amperímetro AC/DC.
• 2.5. Capacímetro.
• 2.6. El osciloscopio.
• 2.7. Medición de amplitud.
• 2.8. Medición de frecuencia.
• 2.9. Otros Instrumentos de medición.
• 3. COMPONENTES PASIVOS
• 3.1. Resistencia.
• 3.2. Definición.
• 3.3. Código de colores.
• 3.4. Tipos de resistencias fijas.
• 3.5. Tipos de resistencias variables.
• 3.6. Termistores.
• 3.7. Varistores.
• 3.8. Foto resistencias.
• 3.9. Capacitor.
• 3.10. Tipos de capacitores.
• 3.11. Inductores.
• 3.12. Tipos de Inductores.
• 3.13. Relés y transformadores.
• 3.14. Construcción de bobinas y transformadores.
• 4. COMPONENTES ACTIVOS
• 4.1. Los semiconductores.
• 4.2. Diodos semiconductores.
• 4.3. Diodos luminiscentes.
• 4.4. Diodos especiales.
• 4.5. El transistor.
• 4.6. Los circuitos integrados.
• 4.7. Tipos de chips.
• 4.8. Otros dispositivos de estado sólido.
• 5. EL OSCILOSCOPIO Y GENERADOR DE FUNCIONES
• 5.1. Introducción.
• 5.2. Manejo del osciloscopio y generador de funciones.
• 5.3. Descripción de las partes del osciloscopio y generador de funciones.', 2, 25, 'Planes y Programas de Educacion Tecnica EPJA 2023 (RM 1040/2022)'),
  ('CEA', 'Electrónica', 'Técnico Básico', 2, 'ELECTRÓNICA ANALÓGICA', '• 1. MATERIALES SEMICONDUCTORES
• 2. EL DIODO SEMICONDUCTOR
• 2.1. Polarización directa e inversa.
• 2.2. Rectificadores.
• 2.3. Media onda onda completa con filtros.
• 2.4. Mutiplicadores de tensión.
• 3. EL TRANSISTOR BIPOLAR (BJT)
• 3.1. Polarización.
• 3.1.1. Emisor común.
• 3.1.2. Colector común.
• 3.2. Amplificador de baja señal.
• 3.2.1. Emisor común.
• 3.2.2. Colector común.
• 3.3. Repuesta en frecuencia.
• 3.4. Amplificadores multietapa.
• 4. EL TRANSISTOR DE EFECTO DE CAMPO. AULA/LABORATORIO
• 4.1. Polarización.
• 4.2. Amplificador de baja señal.
• 4.3. Fuente común.
• 4.4. Configuración Darlington.
• 5. AMPLIFICADORES DE POTENCIA. AULA/LABORATORIO
• 5.1. Clase A.
• 5.2. Clase B-AB.
• 5.3. Amplificadores complementarios.
• 5.4. Amplificadores cuasicomplementarios.
• 5.5. Configuración Darlington.', 3, 25, 'Planes y Programas de Educacion Tecnica EPJA 2023 (RM 1040/2022)'),
  ('CEA', 'Electrónica', 'Técnico Básico', 2, 'ANÁLISIS DE CIRCUITO DE CORRIENTE CONTINUA', '• 1. DEFINICIONES Y UNIDADES
• 1.1. La corriente.
• 1.2. El voltaje.
• 1.3. Fuentes fijas de energía eléctrica.
• 1.4. Ley de Ohm.
• 1.5. Potencia.
• 1.6. Energía.
• 2. CIRCUITOS SERIE, PARALELO Y MIXTO
• 2.1. Elementos en serie.
• 2.2. Ley de voltajes de Kirchhoff.
• 2.3. Divisor de tensión.
• 2.4. Elementos en paralelo.
• 2.5. La ley de corrientes de Kirchhoff.
• 2.6. Divisor de corriente.
• 2.7. Transformación delta-estrella.
• 2.8. Resistencia interna de la fuente de alimentación.
• 3. MÉTODOS DE ANÁLISIS DE CIRCUITOS
• 3.1. Conversiones de fuentes.
• 3.2. Métodos de mallas – supermalla.
• 3.3. Métodos de nodos – supernodo.
• 4. TEOREMAS DE REDES
• 4.1. Introducción.
• 4.2. Teorema de superposición.
• 4.3. Transformación de fuentes.
• 4.4. Teorema de Thevenin.
• 4.5. Teorema de Norton.
• 4.6. Análisis por computadora.
• 4.7. Máxima Transferencia de Potencia.
• 5. ANÁLISIS EN RÉGIMEN TRANSITORIO
• 5.1. Circuitos RC.
• 5.2. Circuitos RL.
• 5.3. Formas de ondas.
• 5.4. Respuestas exponenciales.', 4, 25, 'Planes y Programas de Educacion Tecnica EPJA 2023 (RM 1040/2022)'),
  ('CEA', 'Electrónica', 'Técnico Básico', 3, 'EMERGENTE', '• 1. PROYECTOS TECNOLÓGICOS ANALÓGICOS
• 2. CIRCUITOS SERIE Y PARALELO, FUNCIÓN DE RESISTORES VARIABLES Y ESPECIALES
• 3. PROYECTOS DE CARGA Y DESCARGA DEL CAPACITOR
• 4. CIRCUITOS DE POLARIZACIÓN DIRECTA E INVERSA DEL DIODO
• 5. CIRCUITOS DE CONMUTACIÓN DEL TRANSISTOR
• 6. ELECTRÓNICA DE POTENCIAS
• 7. OTROS', 1, 25, 'Planes y Programas de Educacion Tecnica EPJA 2023 (RM 1040/2022)'),
  ('CEA', 'Electrónica', 'Técnico Auxiliar', 1, 'CÁLCULO - ANÁLISIS Y REPARACIÓN DE FUENTES LINEALES Y CONMUTADAS', '• 1. LÍMITES Y DERIVADAS
• 1.1. Límite de una función en un punto.
• 1.2. Límites laterales.
• 1.3. Límites en el infinito.
• 1.4. Indeterminaciones.
• 1.5. Asíntotas.
• 1.6. Continuidad.
• 1.7. Discontinuidades.
• 1.8. La derivada.
• 1.9. Reglas de potencias y sumas.
• 1.10. Reglas de productos y cocientes.
• 1.11. Funciones trigonométricas.
• 1.12. Regia de la cadena.
• 1.13. Diferenciación implícita.
• 1.14. Derivadas de funciones inversas.
• 1.15. Funciones exponenciales.
• 2. INTEGRALES
• 2.1. Introducción y propiedades.
• 2.2. Procedimientos de integración.
• 2.3. Integración de funciones racionales.
• 2.4. Integración de funciones trigonométricas.
• 2.5. Integración de funciones irracionales.
• 2.6. Integral definida aplicaciones geométricas y mecánicas de la integral definida.
• 2.7. Integrales impropias introducción al cálculo integral.
• 3. ECUACIONES DIFERENCIALES ORDINARIAS
• 3.1. Definiciones y terminología.
• 3.2. Las ecuaciones diferenciales como modelos matemáticos.
• 3.3. Ecuaciones de primer orden (métodos de solución).
• 3.4. Aplicaciones.
• 3.5. Ecuaciones de segundo orden (métodos de solución).
• 3.6. Aplicaciones.
• 4. LA TRANSFORMADA DE LAPLACE.
• 4.1. Definición de la transformada de Laplace.
• 4.2. Transformada inversa.
• 4.3. Teoremas de traslación y derivadas de una transformada.
• 4.4. Transformadas de derivadas, integrales y funciones periódicas.
• 4.5. Aplicaciones.
• 5. ANÁLISIS Y REPARACIÓN DE FUENTES LINEALES Y CONMUTADAS
• 5.1. Introducción a fuentes lineales.
• 5.2. Introducción a fuentes conmutadas. 5.2.1 Principios fundamentales de funcionamiento. 5.2.2 Diferencia entre fuente lineal y fuente conmutada.
• 6. DIAGRAMA EN BLOQUES. 6.1 Descripción de una fuente conmutada. 6.2 Descripción de una fuente lineal.
• 7. FALLAS MÁS COMUNES.
• 8. MANTENIMIENTO PREVENTIVO Y CORRECTIVO DE FUENTES.', 1, 25, 'Planes y Programas de Educacion Tecnica EPJA 2023 (RM 1040/2022)'),
  ('CEA', 'Electrónica', 'Técnico Auxiliar', 1, 'ANÁLISIS DE CIRCUITOS DE CORRIENTE ALTERNA', '• 1. ANÁLISIS FASORIAL EN CORRIENTE ALTERNA
• 1.1. Introducción.
• 1.2. La onda senoidal.
• 1.3. Formato general para el voltaje.
• 1.4. Relaciones de fase.
• 1.5. Valor promedio.
• 1.6. Valor efectivo.
• 1.7. Respuesta de los elementos básicos R, L y C en función del tiempo
• 1.8. Respuesta de los elementos básicos R, L y C en función de la frecuencia.
• 1.9. Potencia promedio y factor de potencia.
• 1.10. Fasores y resolución de problemas.
• 2. MÉTODOS DE ANÁLISIS DE CIRCUITOS ALTERNA
• 2.1. Fuentes de voltaje y corriente.
• 2.2. Ley de voltajes de Kirchhoff.
• 2.3. La ley de corrientes de Kirchhoff.
• 2.4. Las redes mixtas.
• 2.5. Conversiones de fuentes.
• 2.6. Análisis de corriente de rama.
• 2.7. Análisis de nodo.
• 2.8. Teorema de superposición.
• 2.9. Teorema de Thevenin.
• 2.10. Teorema de Norton.
• 2.11. Teorema de la máxima transferencia de potencia.
• 3. POTENCIA COMPLEJA
• 3.1. Potencia aparente.
• 3.2. Potencia real.
• 3.3. Triángulo de potencia.
• 3.4. Corrección del factor de potencia.
• 3.5. Watímetros y medidores de potencias.
• 4. CIRCUITOS RESONANTES
• 4.1. Resonancia, filtros y decibeles.
• 4.2. Introducción.
• 4.3. Circuito resonante.
• 4.4. Circuito resonante en serie.
• 4.5. Circuito resonante en paralelo.
• 4.6. Filtros.
• 4.7. Filtros pasa bajos.
• 4.8. Filtros pasa altos.', 2, 25, 'Planes y Programas de Educacion Tecnica EPJA 2023 (RM 1040/2022)'),
  ('CEA', 'Electrónica', 'Técnico Auxiliar', 2, 'ALGORITMO Y ESTRUCTURAS', '• 1. ALGORITMOS
• 1.1. Definición de algoritmo.
• 1.2. Tipos de algoritmos.
• 1.3. Pseudocódigo.
• 1.4. Diagramas de flujo.
• 1.5. Estructuras básicas de programación.
• 2. LENGUAJES DE PROGRAMACIÓN
• 2.1. Introducción al lenguaje de programación.
• 2.2. Comandos principales.
• 2.3. Librerías de uso general y específico.
• 2.4. Definición de programación estructurada.
• 2.5. Definición de programación orientada a objetos
• 2.6. Herencia y polimorfismo.
• 3. ESTRUCTURAS SECUENCIALES
• 3.1. Definición de estructura secuencial.
• 3.2. Ejercicios de aplicación.
• 4. ESTRUCTURAS CONDICIONALES
• 4.1. Definición de estructura condicional.
• 4.2. Ejercicios de aplicación.
• 5. ESTRUCTURAS REPETITIVAS
• 5.1. Definición de estructura repetitiva.
• 5.2. Ejercicios de aplicación.
• 6. ARREGLOS
• 6.1. Introducción a la estructura de datos.
• 6.2. Arrays unidimensionales (vectores).
• 6.3. Arrays bidimensionales (matrices).', 3, 25, 'Planes y Programas de Educacion Tecnica EPJA 2023 (RM 1040/2022)'),
  ('CEA', 'Electrónica', 'Técnico Auxiliar', 2, 'ELECTRÓNICA DIGITAL', '• 1. SISTEMAS DE NUMERACIÓN, OPERACIONES Y CÓDIGOS
• 1.1. Sistemas numéricos.
• 1.1.1. Sistema decimal.
• 1.1.2. Sistema binario.
• 1.1.3. Sistema hexadecimal.
• 1.1.4. Sistema octal.
• 1.1.5. Conversión entre sistemas de numeración.
• 1.2. Operaciones aritméticas y lógicas.
• 1.2.1. Suma, resta y negación.
• 1.2.2. Funciones lógicas AND, OR, NOT, XOR.
• 1.3. Códigos.
• 1.3.1. Binario natural.
• 1.3.2. Gray.
• 1.3.3. BCD.
• 1.3.4. Exceso de 3.
• 1.3.5. Johnson.
• 1.3.6. Ascii.
• 2. COMPUERTAS LÓGICAS
• 2.1. Familia TTL, CMOS. 2.3. Códigos.
• 2.2. Niveles lógicos.
• 2.3. Compuertas OR, AND Y NOT.
• 2.4. Compuertas NAND.
• 2.5. Compuerta NOR.
• 2.6. Compuerta XOR.
• 3. ÁLGEBRA DE BOOLE Y SIMPLIFICACIÓN LÓGICA
• 3.1. Funciones del álgebra de BOOLE.
• 3.1.1. Maxtérminos y Mintérminos.
• 3.2. Leyes y reglas del álgebra de BOOLE.
• 3.3. Tablas de verdad.
• 3.3.1. Diagrama de tiempos.
• 3.4. Métodos de simplificación.
• 3.4.1. Karnaugh.
• 3.4.2. Quine Mccluskey.
• 4. CIRCUITOS COMBINACIONALES
• 4.1. Definición.
• 4.2. Codificadores.
• 4.3. Decodificadores.
• 4.4. Multiplexor.
• 4.5. Demultiplexor.
• 4.6. Semisumadores y sumador completo.
• 4.7. Comparadores.
• 4.8. Flip flop.
• 4.9. Contadores.
• 5. INTRODUCCIÓN A CIRCUITOS SECUENCIALES
• 5.1. Circuitos Match con compuertas NAND.
• 5.2. Realización de Match con compuertas NOR.
• 5.3. Circuitos con señales de reloj y flip-flops sincronizados.
• 5.4. Implementación de flip-flop S-R sincronizados por reloj.
• 5.5. Realización de circuitos flip-flop J-K sincronizados por reloj.
• 5.6. Construcción de un circuito flip- flop D sincronizado por reloj
• 6. TEMPORIZADOR 555
• 6.1. El integrado LM555, sus modos de operación y las funciones de sus terminales.
• 6.2. Diseño e implementación de circuitos monoestables y astables.
• 6.3. Aplicaciones del LM555.', 4, 25, 'Planes y Programas de Educacion Tecnica EPJA 2023 (RM 1040/2022)'),
  ('CEA', 'Electrónica', 'Técnico Auxiliar', 3, 'EMERGENTE', '• 1. CIRCUITOS DE APLICACIÓN CON LOS TIRISTORES
• 2. ARQUITECTURA Y MANTENIMIENTO DE COMPUTADORAS
• 3. APLICACIONES PRÁCTICAS DE LOS RELÉS ELECTROMAGNÉTICOS
• 4. HARDWARE DE UN ORDENADOR
• 5. SOFTWARE DE UN ORDENADOR
• 6. DOMÓTICA
• 7. OTROS', 1, 25, 'Planes y Programas de Educacion Tecnica EPJA 2023 (RM 1040/2022)'),
  ('CEA', 'Electrónica', 'Técnico Medio I', 1, 'FÍSICA-FUNDAMENTO TEÓRICO DE SISTEMAS DE AUDIO Y VÍDEO', '• 1. ELECTROSTÁTICA
• 1.1. Introducción a las cargas puntuales.
• 1.2. Ley de Coulomb.
• 1.3. Principio de superposición. Fuerza y campo eléctrico.
• 1.4. Intensidad y potencial eléctrico.
• 1.5. Teorema de GAUSS. Propiedades.
• 1.6. Capacitancia.
• 1.7. Tipos de condensadores.
• 1.8. Materiales dieléctricos.
• 1.9. Aplicaciones.
• 2. ELECTROMAGNETISMO
• 2.1. Campo magnético producido por una corriente que circula por un conductor. Bobina.
• 2.2. Primera ley del electromagnetismo. Ley de Ampere.
• 2.3. Campo magnético en el interior de un conductor cilíndrico macizo, cilíndrico hueco y Toroide.
• 2.4. Autoinductancia e inductancia mutua.
• 2.5. Ley de Faraday, Aplicaciones.
• 2.6. Principio de funcionamiento de los transformadores.
• 2.7. Principio de funcionamiento de los galvanómetros.
• 2.8. Principio de funcionamiento de los generadores de corriente.
• 2.9. Aplicaciones.
• 3. RADIACIÓN ELECTROMAGNÉTICA
• 3.1. Ecuaciones de MAXWELL en forma diferencial e integral.
• 3.2. Fuerza magnetomotriz alrededor de un condensador.
• 3.3. Ondas electromagnéticas.
• 3.4. Propagación de ondas electromagnéticas.
• 3.5. Pulsos de ondas, ondas viajeras.
• 3.6. Ecuación de onda lineal, velocidad de ondas en cuerdas.
• 3.7. Función de onda.
• 3.8. Reflexión y transmisión de ondas.
• 3.9. Interferencia de ondas.
• 3.10. Ondas esféricas, planas, sonoras, estacionarias.
• 3.11. Principio de funcionamiento de las cavidades resonantes y guías de onda
• 4. FUNDAMENTO TEÓRICO DE SISTEMAS DE AUDIO Y VÍDEO.
• 4.1. Introducción a la radio recepción.
• 4.1.1. Propagación electromagnética.
• 4.1.2. Modos de propagación.
• 4.1.3. Mecanismo de propagación de las ondas radioeléctricas.
• 4.1.4. Tipos de modulación analógicas.
• 4.1.5. Modulación en frecuencia.
• 5. DIAGRAMA EN BLOQUES DE UN RECEPTOR DE RADIO A.M.
• 5.1. Receptor superheterodino.
• 5.2. Amplificador de radio frecuencia. 5.3 Sintonizador de frecuencia.
• 5.4. Oscilador local.
• 5.5. Frecuencia imagen.
• 5.6. Detector de audio frecuencia.
• 5.7. Pre amplificador.
• 5.8. Amplificador de salida.
• 5.9. Control automático de ganancia.
• 5.10. Fuente de alimentación.
• 6. INTRODUCCIÓN AL SISTEMA DE TELEVISIÓN
• 7. SECCIONES QUE CONFORMAN UN TV MONOCROMÁTICO
• 7.1. Sintonizador.
• 7.2. CAG.
• 7.3. CAF.
• 7.4. FI.
• 7.5. Detector de vídeo.
• 7.6. Pre amplificador de vídeo.
• 7.7. Amplificador de vídeo.
• 7.8. Sección de sonido.
• 7.9. Módulo de sincronismo.
• 7.10. Sección vertical.
• 7.11. Sección horizontal.
• 7.12. Tubos de rayos catódicos y bobinas de deflexión.', 1, 25, 'Planes y Programas de Educacion Tecnica EPJA 2023 (RM 1040/2022)'),
  ('CEA', 'Electrónica', 'Técnico Medio I', 1, 'REPARACIÓN DE EQUIPOS DE AUDIO Y VIDEO (TV TRC Y DE ÚLTIMA GENERACIÓN)', '• 1. RADIO RECEPTOR DE FM
• 1.1. Transmisor de FM.
• 1.2. Diagrama en bloques del receptor de FM.
• 1.3. Etapas del receptor de FM.
• 2. DIAGNÓSTICO DE FALLAS.
• 2.1. Receptor sin señal.
• 2.2. Funcionamiento ruidoso.
• 2.3. Oscilación en el receptor.
• 2.4. Recepción débil e intermitente.
• 2.5. Distorsión en la recepción.
• 2.6. Ausencia de sonido.
• 2.7. Bajo volumen.
• 3. TÉCNICAS DE REPARACIÓN
• 3.1. Comprobación sistemática.
• 3.2. Verificación mediante osciloscopio.
• 3.3. Medición mediante multitester.
• 3.4. Uso del inyector.
• 3.5. Desmontaje.
• 3.6. Mantenimiento y limpieza.
• 4. ESTRUCTURA DE UN TV LCD O LED
• 4.1. Diagrama en bloques.
• 4.2. Pantalla didáctica de Leds.
• 4.3. Direccionamiento y control.
• 4.4. Pantallas OLED – AMOLED- Electroluminiscentes.
• 5. ANÁLISIS DE LA FUENTE DE ALIMENTACIÓN CONMUTADA
• 5.1. Fuente de stand by.
• 5.2. Factor de corrección (PFC).
• 5.3. Protecciones OVP – OCP.
• 5.4. Circuito de control.
• 5.5. Reparación de fuentes.
• 6. MAIN BOARD
• 6.1. Circuito de control.
• 6.2. Circuito de audio y vídeo.
• 6.3. Circuito LVDS.
• 6.4. Adaptaciones de tarjetas.
• 7. ETAPA DE RETROALIMENTACIÓN BACKLIGHT
• 7.1. Circuito conversor.
• 7.2. Conversor DC – DC STEP - UP.
• 7.3. Conversor Driver Led.
• 7.4. Protecciones OCP - OVP.
• 7.5. Reposición de LEDs.
• 8. TARJETA DE INTERFACE ( T - CON)
• 8.1. Interfaz.
• 8.2. Voltajes de trabajo de T – CON.
• 8.3. Barras de LED.
• 8.4. Voltajes de trabajo.', 2, 25, 'Planes y Programas de Educacion Tecnica EPJA 2023 (RM 1040/2022)'),
  ('CEA', 'Electrónica', 'Técnico Medio I', 2, 'SISTEMAS CAD - PROGRAMACIÓN', '• 1. SIMULACIÓN DE CIRCUITOS ELECTRÓNICOS
• 2. DISEÑO DE PCB MEDIANTE SOFTWARE
• 2.1. Simulación con software.
• 2.2. Serigrafía del circuito impreso.
• 2.3. Revelado con ultravioleta.
• 2.4. Quemado de placas.
• 3. CONSTRUCCIÓN DE PCB
• 4. TÉCNICAS DE SOLDADURA
• 5. MONTAJE Y CONSTRUCCIÓN DE CIRCUITOS ELECTRÓNICOS
• 6. ORCAD, WORBENCH
• 7. LIVEWARE Y PCB WIZARD
• 8. SOFTWARE DE SIMULACIÓN DE CIRCUITOS DIGITALES
• 9. PROTEUS
• 10. Aplicaciones en S.O. ANDROID
• 11. PROGRAMACIÓN
• 11.1. Fases en el proceso de programación.
• 11.1.1. Análisis.
• 11.1.2. Diseño.
• 11.1.3. Codificación.
• 11.1.4. Compilación y ejecución.
• 11.1.5. Depuración.
• 11.1.6. Verificación y documentación.
• 12. DISEÑO DEL ALGORITMO
• 12.1. Ingreso de datos.
• 12.2. Procesamiento de datos.
• 12.3. Visualización de resultados.
• 13. FUNDAMENTOS DE PROGRAMACIÓN
• 13.1. Programas.
• 13.2. Órdenes a la máquina.
• 13.3. Constantes y variables.
• 13.4. Expresiones.
• 13.5. Diagramas de flujo.
• 14. OPERADORES
• 14.1. Operadores de relación.
• 14.2. Operadores lógicos.
• 14.3. Otras funciones internas.
• 15. LENGUAJE DE PROGRAMACIÓN
• 15.1. Lenguaje C.
• 15.2. Lenguaje C++.', 3, 25, 'Planes y Programas de Educacion Tecnica EPJA 2023 (RM 1040/2022)'),
  ('CEA', 'Electrónica', 'Técnico Medio I', 2, 'INGLÉS BÁSICO - ROBÓTICA', '• 1. PERSONAL INFORMATION AND OCCUPATIONS
• 1.1. Verb to Be.
• 1.2. Pronouns.
• 1.3. Specific Vocabulary.
• 2. AT WORK (SIMPLE PRESENT).
• 3. STANDARD SYSTEM CLASSROOM - WORKSHOP
• 3.1. Simple Present CLASSROOM - WORKSHOP.
• 3.2. Affirmative - Negative - Interrogative Structures CLASSROOM.
• 3.3. Adjectives ( Comparative and superlative) CLASSROOM.
• 4. INDUSTRIAL SECURITY
• 4.1. Specific Vocabulary CLASSROOM.
• 4.2. Exercises and Vocabulary CLASSROOM.
• 5. DURING THE WORK (PRESENT PROGRESIVE)
• 5.1. Present Progresive CLASSROOM - WORKSHOP.
• 5.2. Affirmative - Negative - Interrogative Structures CLASSROOM.
• 5.3. Prepositions and Adverbs CLASSROOM.
• 5.4. Translation Techniques CLASSROOM.
• 6. MATERIALS 6.1 Types of Materials CLASSROOM - WORKSHOP.
• 6.2. Adverbs of Time CLASSROOM.
• 6.3. Specif Vocabulary CLASSROOM.
• 6.4. Exercises and Activities CLASSROOM.
• 7. WHAT DID YOU DO AT WORK YESTERDAY? ( PAST TENSE)
• 7.1. Past Tense.
• 7.2. Affirmative - Negative - Interrogative Structures CLASSROOM.
• 7.3. Regular and Irregular Verbs CLASSROOM.
• 7.5. Reading Comprehension.
• 8. ROBÓTICA
• 8.1. ¿Qué es arduino?.
• 8.2. Programando arduino.
• 8.3. Salidas digitales.
• 8.4. Salidas analógicas.
• 8.5. Entradas digitales.
• 8.6. Entradas analógicas.
• 8.7. Comunicación Arduino-PC serial.
• 8.8. Proyectos básicos con arduino.
• 8.9. Proyectos simples de robótica.', 4, 25, 'Planes y Programas de Educacion Tecnica EPJA 2023 (RM 1040/2022)'),
  ('CEA', 'Electrónica', 'Técnico Medio I', 3, 'EMPRENDIMIENTOS PRODUCTIVOS', '', 1, 25, 'Planes y Programas de Educacion Tecnica EPJA 2023 (RM 1040/2022)'),
  ('CEA', 'Electrónica', 'Técnico Medio II', 1, 'SEGURIDAD INDUSTRIAL Y MEDIO AMBIENTE', '• 1. DEFINICIONES DE HIGIENE Y SEGURIDAD INDUSTRIAL
• 1.1. Definiciones de higiene y seguridad industrial.
• 1.2. Desarrollo histórico de seguridad industrial.
• 1.3. Generalidades sobre la seguridad de la empresa.
• 1.4. Programa de las 5’s.
• 2. NORMATIVAS DE SEGURIDAD INDUSTRIAL Y LABORAL
• 2.1. Legislación sobre la seguridad e higiene.
• 2.2. Normas OHSAS.
• 2.3. Definición de riesgos de trabajo.
• 2.4. Accidentes de trabajo.
• 2.5. Factores: humanos y técnicos.
• 2.6. Elementos del accidente.
• 3. SEGURIDAD E HIGIENE DE LAS OPERACIONES
• 3.1. Riesgos mecánicos, químicos.
• 3.2. Riesgos del manejo de materiales y sustancias.
• 3.3. Protección de los ojos y cara.
• 3.4. Protección de los dedos, las manos y los brazos.
• 3.5. Riesgos eléctricos, operaciones en altura.
• 3.6. Verificación de equipos electrónicos e instalaciones eléctricas.
• 3.7. Verificación de instalaciones de montaje y mantenimiento electrónico.
• 3.8. Indumentaria de protección según el área de trabajo.
• 3.9. Riesgos industriales para la salud.
• 4. MEDIO AMBIENTE
• 4.1. Control del ambiente y ecosistema.
• 4.2. Ruido, iluminación y vibración.
• 4.3. Tres R’s aplicadas a electrónica.
• 4.4. Medicina ocupacional, enfermedades de trabajo.
• 4.5. Ergonomía.
• 5. PROGRAMA DE HIGIENE Y SEGURIDAD
• 5.1. Planificación de la seguridad.
• 5.2. Pérdidas por los accidentes y enfermedades.
• 5.3. Desarrollo de un plan de seguridad e higiene.
• 5.4. Definición de términos.
• 5.5. Sistema de verificación de riesgos. 5.6 Sistema de capacitación. 5.7 Diagnóstico.
• 6. MÁQUINAS ELÉCTRICAS
• 6.1. Definiciones generales de máquinas eléctricas.
• 6.2. Fundamentos de electromagnetismo.
• 6.3. Normalización y construcción de máquinas eléctricas.
• 6.4. Tipos de protección y de servicio.
• 7. MOTORES DE CORRIENTE CONTINUA
• 7.1. Tipos de motores de corriente continua.
• 7.2. Motores de corriente continua.
• 7.3. Generadores de corriente continua.
• 7.4. Motores universales.
• 7.5. Motores eléctricos monofásicos.
• 7.6. Motores eléctricos trifásicos.
• 7.7. Generadores de corriente alterna.
• 8. MOTORES ELÉCTRICOS DE CORRIENTE ALTERNA
• 8.1. Transformadores monofásicos.
• 8.2. Transformadores trifásicos.
• 8.3. Transformadores especiales.', 1, 25, 'Planes y Programas de Educacion Tecnica EPJA 2023 (RM 1040/2022)'),
  ('CEA', 'Electrónica', 'Técnico Medio II', 1, 'INSTALACIONES ELÉCTRICAS', '• 1. SIMBOLOGÍA ELÉCTRICA.
• 1.1. Definición.
• 1.2. Descripción de los símbolos eléctricos.
• 1.3. Interpretación y lectura de planos eléctricos.
• 2. SISTEMAS DE BAJA, MEDIA Y ALTA TENSIÓN
• 2.1. Generación de energía eléctrica.
• 2.2. Alta tensión (AT).
• 2.3. Media tensión (MT).
• 2.4. Baja tensión (BT).
• 2.5. Instalaciones eléctricas monofásicas.
• 2.6. Instalaciones eléctricas trifásicas.
• 2.7. Sistemas de aterramiento.
• 3. NORMA BOLIVIANA NB-777
• 3.1. Clasificación de las instalaciones eléctricas.
• 3.2. Niveles de consumo eléctrico.
• 3.3. Determinación de los niveles de consumo.
• 3.4. Circuitos eléctricos derivados.
• 3.5. Cálculo de cargas eléctricas.
• 4. DISEÑO DE INSTALACIONES ELÉCTRICAS DOMICILIARIAS, COMERCIALES E INDUSTRIALES
• 4.1. Cálculo de conductores.
• 4.2. Cálculo de la acometida principal.
• 4.3. Caídas de tensión permisibles.
• 4.4. Cálculos de corrientes de cortocircuito.
• 4.5. Normas vigentes para el cableado eléctrico.
• 4.6. Prácticas.
• 5. INSTALACIONES ELÉCTRICAS AUXILIARES Y ESPECIALES
• 5.1. Definición de las instalaciones especiales.
• 5.2. Circuitos de fuerza.
• 5.3. Circuitos de señalización y alarma.
• 5.4. Prácticas.
• 6. SISTEMAS DE PROTECCIÓN ELÉCTRICOS
• 6.1. Sistemas de protección eléctricos.
• 6.2. Protección contra contactos eléctricos.
• 6.3. Prácticas.', 2, 25, 'Planes y Programas de Educacion Tecnica EPJA 2023 (RM 1040/2022)'),
  ('CEA', 'Electrónica', 'Técnico Medio II', 2, 'ELECTRÓNICA INDUSTRIAL', '• 1. CONMUTADORES ELECTRÓNICOS DE POTENCIA
• 1.1. Diodos de potencia.
• 1.2. Transistores de potencia bipolar.
• 1.3. Características de conmutación.
• 1.4. Transistores de potencia MOSFET.
• 1.5. Características de conmutación.
• 1.6. El IGBT.
• 1.7. Características de conmutación.
• 1.8. Relay.
• 2. TIRISTORES
• 2.1. Operación básica del SCR.
• 2.2. Características del SCR.
• 2.3. Control del SCR.
• 2.4. Bloqueo de un SCR.
• 2.5. Teoría y operación de los DIACs Y TRIACs.
• 2.6. Características y valores nominales del TRIAC.
• 2.7. Métodos de disparo para los TRIACs.
• 2.8. Bloqueo de los TRIACs.
• 3. RECTIFICADORES NO CONTROLADOS
• 3.1. Tipos de rectificadores.
• 3.2. Rectificadores monofásicos de media onda y onda completa.
• 3.3. Rectificadores trifásicos.
• 3.4. Efectos de la conmutación en rectificadores polifásicos.
• 3.5. Calidad de la tensión DC a la salida: diseño de filtros.
• 4. RECTIFICADORES CONTROLADOS
• 4.1. Rectificadores controlados monofásicos de media onda.
• 4.2. Rectificadores controlados monofásicos de onda completa.
• 4.3. Límites de inversión; fallo de conmutación y ángulo de margen.
• 4.4. Circuitos de disparo.
• 4.5. Rectificadores de controladores trifásicos.
• 5. CONVERTIDORES AC/DC Y DC/ AC CONMUTADOS POR LA RED RECTIFICADORES
• 5.1. Rectificación trifásica.
• 5.2. Potencia aparente y reactiva.
• 5.3. Funcionamiento como rectificador y como inversor.
• 5.4. Conducción continua y discontinua.
• 5.5. Caída de tensión influencia en el funcionamiento como inversor.
• 5.6. Conexiones monofásicas y trifásicas.
• 5.7. Generación de armónicos y distorsión por conmutación.
• 6. CONVERTIDORES AC/DC Y DC/ AC CON CONMUTACIÓN FORZADA INVERSORES
• 6.1. Inversor desde fuente de tensión (VSI).
• 6.2. Inversor trifásico no controlado.
• 6.3. Control de tensión a la salida de un inversor.
• 6.4. Control por fase.
• 6.5. Modulación de amplitud de pulsos (PAM).
• 6.6. Filtrado de armónicos.
• 6.7. Modulación de ancho de pulso (PWM).
• 6.8. Alimentación ininterrumpida.
• 6.9. Sistemas eléctricos de potencia.
• 7. CONVERTIDORES DC/DC, FUENTES CONMUTADAS
• 7.1. Convertidor DC/DC generalizado.
• 7.2. Fuentes conmutadas.
• 7.3. Chopper reductor (buck), chopper elevador (boost), chopper elevador- reductor (buck-boost).
• 7.4. Fundamentos y cálculo de filtros.
• 7.5. Conducción discontinua, otros circuitos básicos.
• 7.6. Convertidores DC/DC con aislación galvánica: flyback y forward.
• 7.7. Convertidores tipo puente simétrico: push pull.
• 7.8. Cálculo de fuentes conmutadas.
• 8. CONVERTIDORES CONTROLADOS AC/AC
• 8.1. Clasificación.
• 8.2. Convertidor AC/AC monofásico con carga resistiva.
• 8.3. Carga resistiva – inductiva.
• 8.4. Inductancia controlada por tiristores.
• 8.5. Cicloconvertidores.
• 8.6. HVDC.
• 8.7. Controladores bidireccionales monofásicos.
• 8.8. Controladores trifásicos de media onda y onda completa.
• 9. VARIADORES DE FRECUENCIA
• 9.1. Principio de funcionamiento.
• 9.2. Etapas del variador de frecuencia.
• 9.3. Programación y parametrización del variador de frecuencia.', 3, 25, 'Planes y Programas de Educacion Tecnica EPJA 2023 (RM 1040/2022)'),
  ('CEA', 'Electrónica', 'Técnico Medio II', 2, 'SISTEMAS LÓGICOS PROGRAMABLES', '• 1. CONTROLADORES LÓGICOS PROGRAMABLES
• 1.1. ¿Qué es y para qué sirve un PLC?.
• 1.2. Antecedentes históricos.
• 1.3. Campo de aplicación .
• 1.4. Ventajas e inconvenientes de los PLC.
• 1.5. Estructura de los PLC.
• 1.6. ¿Cómo funciona internamente un PLC, y toma las distintas decisiones y acciones?.
• 2. MANEJO, INSTALACIÓN Y CONEXIONADO
• 2.1. Puesta en marcha.
• 2.2. Programación.
• 2.3. Conexionado de entradas y salidas.
• 2.4. Instalación, puesta a punto y mantenimiento.
• 3. INTRODUCCIÓN A LA PROGRAMACIÓN
• 3.1. Instrucciones y programas.
• 3.2. Ejecución de programas. 3.3. Lenguajes de programación típicos.
• 3.4. Asignaciones de programas.
• 3.5. Consideraciones previas sobre la programación Ladder.
• 3.6. Usando memorias.
• 3.7. Usando timers.
• 3.8. Usando contadores.
• 3.9. Formas de representación de las fases operativas de la máquina.', 4, 25, 'Planes y Programas de Educacion Tecnica EPJA 2023 (RM 1040/2022)'),
  ('CEA', 'Electrónica', 'Técnico Medio II', 3, 'MODALIDADES DE GRADUACIÓN', '', 1, 25, 'Planes y Programas de Educacion Tecnica EPJA 2023 (RM 1040/2022)'),
  ('CEA', 'Entrenador de Prácticas Deportivas', 'Técnico Básico', 1, 'ANATOMÍA SALUD Y PREVENCIÓN EN LA ACTIVIDAD DEPORTIVA', '• 1. HISTORIA DEL DEPORTE
• 2. ANATOMÍA
• 2.1. Sistema osteo mio-articular.
• 2.2. Esqueleto axial.
• 2.3. Esqueleto perpendicular.
• 3. FISIOLOGÍA
• 3.1. Contracciones musculares.
• 3.2. El sistema nervioso.
• 3.3. Adaptación cardiovascular al ejercicio físico.
• 3.4. La respiración durante el ejercicio.
• 3.5. Capacidades físicas.
• 3.5.1. Velocidad.
• 3.5.2. Fuerza.
• 3.5.3. Resistencia.
• 3.5.4. Flexibilidad.
• 3.5.5. Coordinación.
• 3.6. Entrenamiento deportivo.
• 3.7. Energía y actividad física.
• 4. PSICOLOGÍA
• 4.1. Personalidad y práctica deportiva.
• 4.2. Los estados mentales de la persona.
• 4.3. Ética del deporte.
• 4.4. Trabajo en equipo.
• 4.5. Juego limpio.
• 4.6. Actitud del deportista.
• 4.7. Higiene personal.
• 4.8. El ejercicio físico y la salud.
• 4.9. Salud física y mental.
• 4.10. Nutrición y deportes.
• 5. OSTEOLOGÍA
• 5.1. Generalidades.
• 5.2. Composición química.
• 5.3. Constitución de los huesos.
• 5.4. Médula ósea.
• 5.5. Tejido esponjoso.
• 5.6. Tejido compacto.
• 5.7. Periostio endostio.
• 5.8. Huesos de la cabeza.
• 5.9. Hueso de la columna vertebral
• 5.10. Huesos miembros torácicos
• 5.11. Huesos del miembro pélvico.', 1, 25, 'Planes y Programas de Educacion Tecnica EPJA 2023 (RM 1040/2022)'),
  ('CEA', 'Entrenador de Prácticas Deportivas', 'Técnico Básico', 1, 'ENTRENAMIENTO DE DISCIPLINAS DEPORTIVAS', '• 1. ANTECEDENTES DE FUTSAL
• 1.1. Antecedentes de Basquetbol.
• 1.2. Antecedentes del Voleibol.
• 1.3. Detección de habilidades deportivas.
• 1.4. Juegos de iniciación deportiva.
• 1.5. Principios del entrenamiento deportivo.
• 1.6. Métodos del entrenamiento.
• 1.7. Periodización del entrenamiento.
• 1.8. El entrenamiento con diferentes poblaciones etéreas.
• 2. FUNDAMENTOS GENERALES DE LA TEORÍA DEL ENTRENAMIENTO
• 2.1. Definición de entrenamiento y rendimiento deportivo.
• 2.2. La estructura y la evolución del sistema del entrenamiento deportivo.
• 2.3. Objetivos y dirección del entrenamiento deportivo.
• 2.4. Los principios metodológicos del entrenamiento deportivo.
• 2.5. Los componentes del entrenamiento.
• 2.6. Historia del Voleibol Internacional y Nacional.
• 2.7. Volumen de entrenamiento.
• 2.8. Intensidad de entrenamiento.
• 2.9. Escalas de intensidades Intensidad parcial - Intensidad total.
• 2.10. Densidad de entrenamiento.
• 2.11. La frecuencia de entrenamiento.
• 3. MÉTODOS DEL ENTRENAMIENTO DEPORTIVO
• 3.1. Continuos invariables.
• 3.2. Continuos variables.
• 3.3. Discontinuos a intervalos.
• 3.4. Discontinuos a repeticiones.
• 3.5. Aspectos de la preparación del deportista.
• 3.6. Tareas de cada componente de la preparación del deportista.
• 3.7. La preparación física en el proceso de la preparación del deportista.
• 3.8. La preparación técnico-táctica en el proceso de la preparación del deportista.
• 3.9. La preparación psicológica en el proceso de la preparación del deportista.
• 3.10. La preparación teórica dentro de la preparación del deportista.
• 4. LAS CAPACIDADES FÍSICO CONDICIONALES
• 4.1. La resistencia (tipos de desarrollo).
• 4.2. La fuerza (tipos de desarrollo).
• 4.3. La velocidad (tipos de desarrollo).
• 4.4. La flexibilidad (tipos de mantenimiento).
• 5. LA PLANIFICACIÓN DEL ENTRENAMIENTO DEPORTIVO
• 5.1. La periodización del entrenamiento deportivo (período preparatorio periodo competitivo periodo transitorio).
• 5.1.1. Generalidades de la periodización.
• 5.1.2. Formas básicas y tipos de planes de entrenamiento.
• 5.1.3. Planes de entrenamiento individual.
• 5.1.4. Plan plurianual, temporada, macrociclo, mesociclo, microciclo y sesión.
• 5.1.5. Fase de la preparación básica.
• 5.1.6. Fase de la realización máxima de las posibilidades deportivas.
• 5.1.7. Fase de mantenimiento deportivo.
• 5.1.8. Plan escrito.
• 5.1.9. Plan gráfico', 2, 25, 'Planes y Programas de Educacion Tecnica EPJA 2023 (RM 1040/2022)'),
  ('CEA', 'Entrenador de Prácticas Deportivas', 'Técnico Básico', 2, 'METODOLOGÍA DEL ENTRENAMIENTO DEPORTIVO ESTIMULACIÓN MOTRIZ', '• 1. FUNDAMENTOS DEL ENTRENAMIENTO FÍSICO.
• 1.1. Capacidades condicionales.
• 1.2. Capacidades coordinativas.
• 1.3. Fundamentos del entrenamiento técnico.
• 1.4. Baloncesto.
• 1.5. Básico: pase, dribling, lanzamiento.
• 1.6. Complejo: entradas, rebotes, fintas.
• 1.7. Fútbol.
• 1.8. Básico: pase, regate, remate.
• 1.9. Complejo: recepción, fintas, desplazamiento.
• 1.10. Voleibol.
• 1.11. Básico: digitación, antebrazo, saque.
• 1.12. Complejo: remate, bloqueo.
• 1.13. Fundamentos del entrenamiento táctico.
• 1.14. Sistemas ofensivos.
• 1.15. Sistemas defensivos.
• 2. TRANSICIONES
• 2.1. Fundamentos psicológicos deportivos.
• 2.2. Psicología individual.
• 2.3. Psicología colectiva.
• 2.4. Fundamentos alimenticios nutricionales deportivos.
• 2.5. Macro nutrientes.
• 3. MICRO NUTRIENTES
• 4. HIDRATACIÓN', 3, 25, 'Planes y Programas de Educacion Tecnica EPJA 2023 (RM 1040/2022)'),
  ('CEA', 'Entrenador de Prácticas Deportivas', 'Técnico Básico', 2, 'REGLAMENTO DEL FÚTBOL', '• 1. HISTORIA DEL FÚTBOL
• 1.1. Historia del fútbol Internacional.
• 1.2. Historia del futbol Nacional.
• 1.3. Primeras reglas del juego.
• 1.4. La iniciación al fútbol
• 2. MÉTODOS TRADICIONALES DE ENSEÑANZA
• 2.1. Método Coerver.
• 2.2. Método integrado español.
• 2.3. Método de la periodización táctica.
• 3. LOS FUNDAMENTOS TÉCNICOS DEL FÚTBOL
• 3.1. Conducción.
• 3.2. Pases.
• 3.3. Golpeos.
• 3.4. Recepción.
• 3.5. Fintas.
• 3.6. Regates.
• 3.7. Cabeceo.
• 3.8. Interceptación.
• 3.9. Entradas.
• 3.10. Remates.
• 3.11. Porteros.
• 3.12. Técnica individual.
• 3.13. Técnica colectiva.
• 4. INTERPRETACIÓN DEL REGLAMENTO ACTUAL DEL FÚTBOL
• 4.1. Reglas del 1 al 17.
• 4.2. Análisis en situaciones reales de juego.', 4, 25, 'Planes y Programas de Educacion Tecnica EPJA 2023 (RM 1040/2022)'),
  ('CEA', 'Entrenador de Prácticas Deportivas', 'Técnico Básico', 3, 'EMERGENTE', '• 1. ESTIMULACIÓN MOTRIZ
• 2. GESTIÓN DEPORTIVA Y ORGANIZACIÓN DE EVENTOS
• 3. OTROS', 1, 25, 'Planes y Programas de Educacion Tecnica EPJA 2023 (RM 1040/2022)'),
  ('CEA', 'Entrenador de Prácticas Deportivas', 'Técnico Auxiliar', 1, 'NORMATIVA DEPORTIVA', '• 1. CONSTITUCIÓN POLÍTICA DEL ESTADO
• 2. LEY N° 804 DE 11 DE MAYO DE 2016, LEY GENERAL DEL DEPORTE
• 3. LEY DE EJECUCIÓN PENAL N° 2298
• 4. NORMATIVA INTERNACIONAL DE LA PRÁCTICA DEPORTIVA EN CONTEXTO DE ENCIERRO
• 5. REGLAMENTO DE FÚTBOL DE SALÓN
• 6. REGLAMENTO DE VOLEIBOL
• 7. OTROS REGLAMENTOS Y NORMAS
• 8. RESPETO A LAS NORMAS GENERALES', 1, 25, 'Planes y Programas de Educacion Tecnica EPJA 2023 (RM 1040/2022)'),
  ('CEA', 'Entrenador de Prácticas Deportivas', 'Técnico Auxiliar', 1, 'TÉCNICA Y TÁCTICA BÁSICA DE BALONCESTO', '• 1. TÉCNICAS
• 1.1. Técnica individual.
• 1.2. Técnica ofensiva.
• 2. HISTORIA DEL BALONCESTO
• 2.1. Investigación de la llegada del baloncesto a Sud América.
• 2.2. Como se introduce el baloncesto a las Unidades Educativas.
• 3. PREPARACIÓN ÓCULO PODAL Y ÓCULO MANUAL
• 3.1. Ejercicios con y sin balón.
• 3.2. Desplazamientos individual y grupal.
• 3.3. Posturas.
• 3.4. Ubicación.
• 4. PREPARACIÓN INICIAL
• 4.1. Manejo y dominio del balón.
• 4.2. Pases.
• 4.3. Lanzamientos.
• 4.4. Rebotes ofensivos y defensivos.
• 5. PREPARACIÓN INTEGRAL
• 5.1. Psicológica.
• 5.2. Fisiológica.
• 6. PREPARACIÓN FÍSICA, TÉCNICA Y TÁCTICA
• 6.1. Sicomotora.
• 6.2. Individual y grupal.
• 7. ESQUEMAS TÉCNICOS Y TÁCTICOS
• 7.1. Driles.
• 7.2. Defensivos.
• 7.3. Ofensivos.
• 7.4. Transición.
• 8. ELABORACIÓN DE PLANILLAS
• 8.1. Llenado.
• 8.2. Control de los cronómetros.
• 8.3. Paletas.
• 9. REGLAMENTO DE MINI BALONCESTO
• 9.1. Lectura e interpretación.
• 9.2. Manejo de manos.
• 9.3. Técnica defensiva.
• 9.4. Técnica colectiva.
• 9.5. Técnica ofensiva.
• 9.6. Técnica defensiva.', 2, 25, 'Planes y Programas de Educacion Tecnica EPJA 2023 (RM 1040/2022)'),
  ('CEA', 'Entrenador de Prácticas Deportivas', 'Técnico Auxiliar', 2, 'TÉCNICA Y TÁCTICA BÁSICA DE VOLEIBOL FORMATIVO COMPETITIVO Y ENTRENAMIENTO', '• 1. TÉCNICAS
• 1.1. Técnica individual.
• 1.2. Técnica ofensiva.
• 1.3. Técnica defensiva.
• 1.4. Técnica colectiva.
• 2. ESTRUCTURA DEL VOLEIBOL
• 2.1. Organigrama de la FIVB, FBV, asociaciones departamentales y municipales.
• 2.2. La iniciación al voleibol.
• 2.3. Iniciación al Juego.
• 2.4. Iniciación a la Técnica.
• 2.5. El mini voleibol.
• 2.6. Fases del mini voleibol.
• 2.7. Reglamentación del mini voleibol.
• 3. PROCESO EDUCATIVO DE LOS FUNDAMENTOS TÉCNICOS DEL VOLEIBOL
• 3.1. Digitación.
• 3.2. Antebrazo.
• 3.3. Saques.
• 3.4. Remates.
• 3.5. Bloqueo.
• 4. SISTEMAS DE JUEGO
• 4.1. Sistema 3-3; sistema 4-2; sistema 6-2; sistema 6-6; sistema 5-1.
• 4.2. Recepción del saque con: 5, 4, 3 y 2 jugadores.
• 5. LA REGLAMENTACIÓN EN EL VOLEIBOL
• 5.1. Dimensiones del campo de juego, altura de la red, peso del balón y distribución en un encuentro deportivo.
• 5.2. Responsabilidades de los jueces: primer, segundo árbitro, jueces de línea y anotador.
• 5.3. Orientaciones básicas del reglamento.
• 5.4. Señalización e Interpretación.', 3, 25, 'Planes y Programas de Educacion Tecnica EPJA 2023 (RM 1040/2022)'),
  ('CEA', 'Entrenador de Prácticas Deportivas', 'Técnico Auxiliar', 2, 'TÉCNICA Y TÁCTICA BÁSICA DE FÚTBOL DE SALÓN', '• 1. TÉCNICA INDIVIDUAL
• 2. TÉCNICA OFENSIVA
• 3. TÉCNICA DEFENSIVA
• 4. TÉCNICA COLECTIVA
• 5. TÉCNICA OFENSIVA
• 6. TÉCNICA DEFENSIVA', 4, 25, 'Planes y Programas de Educacion Tecnica EPJA 2023 (RM 1040/2022)'),
  ('CEA', 'Entrenador de Prácticas Deportivas', 'Técnico Auxiliar', 3, 'MÓDULO EMERGENTE', '• 1. FISIOLOGÍA DEL EJERCICIO 2. BIOQUÍMICA Y DIETÉTICA, NUTRICIÓN
• 3. OTROS', 1, 25, 'Planes y Programas de Educacion Tecnica EPJA 2023 (RM 1040/2022)'),
  ('CEA', 'Entrenador de Prácticas Deportivas', 'Técnico Medio I', 1, 'RECREACIÓN Y USO ADECUADO DEL TIEMPO LIBRE', '• 1. DEFINICIÓN Y CARACTERÍSTICAS
• 1.1. Juegos cooperativos.
• 1.2. Juegos de oposición.
• 1.3. Juegos de persecución.
• 1.4. Juegos tradicionales.
• 1.5. Juegos iniciación deportiva.
• 1.6. Juegos de aula abierta y de campamento.
• 1.7. Definiciones de ocio y tiempo libre.
• 1.8. Utilización adecuada del tiempo libre.
• 2. LAS ACTIVIDADES MASIVAS
• 2.1. Actividades masivas en el mundo.
• 2.2. Actividades masivas en Bolivia.
• 3. PROTOCOLO Y CEREMONIA DEPORTIVA
• 3.1. Características y objetivas del protocolo y ceremonia deportivo: Bases legales, reglamentos y normativas, creación de comités, imagen e identificación.
• 3.2. Protocolo y ceremonia antes del evento: planificación del trabajo, preparación del proyecto y programación, acreditaciones.
• 3.3. Protocolo y ceremonia en el evento: recepción, alojamiento, transporte, actos oficiales, ceremonia de inauguración o apertura, ordenación de las banderas.
• 3.4. Himnos, desarrollo de la competición, entrega de premios.
• 3.5. Protocolo y ceremonia después del evento: desmantelación, agradecimiento, memoria y evaluación.
• 3.6. Protocolo olímpico: Aspectos esenciales, la carta olímpica, el lema olímpico, la bandera olímpica y la antorcha olímpica.
• 4. ESTRUCTURA ASOCIATIVA DEL DEPORTE DESDE LO INTERNACIONAL HASTA LO NACIONAL
• 4.1. Comité Olímpico Internacional.
• 4.2. Federaciones Internacionales - Comité Olímpico Nacional.
• 4.3. Federaciones Nacionales.
• 4.4. Asociaciones Departamentales.
• 4.5. Asociaciones Municipales.
• 4.6. Clubes deportivos.
• 4.7. Deportistas.
• 5. ESTRUCTURA DEL DEPORTE PROFESIONAL
• 5.1. Las ligas profesionales.
• 5.2. Deportistas profesionales.
• 6. ORGANIZACIÓN DE ENCUENTROS DEPORTIVOS
• 6.1. Esquema de convocatoria deportiva.
• 6.2. Esquema de reglamento deportivo.
• 6.3. Campeonatos por puntos, todos contra todos: Aspectos prácticos, sistema de ruedas.
• 6.4. Tablas de control, Métodos y Sistemas de desempate: partidos suplementarios, ganador de entre los dos, gol diferencia, gol average, mayor tantos a favor.
• 6.5. La organización de grandes eventos deportivos.
• 7. CAMPEONATOS INTERNOS
• 7.1. Sistema olímpico.
• 7.2. Campeonatos por series o zonas: distribución o agrupaciones y clasificación.
• 7.3. Campeonatos relámpagos.
• 7.4. Cálculo de tiempo.
• 7.5. Torneos por eliminación: procedimientos y cálculo por simple eliminación, doble eliminación, rehabilitación y BagnallWild.
• 7.6. Torneos por extensión: escalera, pirámide, chimenea y telaraña.
• 8. NORMATIVA DEPORTIVA
• 8.1. Ley del Deporte - Reglamento a la Ley del Deporte - Anexos al Reglamento a la Ley del Deporte.', 1, 25, 'Planes y Programas de Educacion Tecnica EPJA 2023 (RM 1040/2022)'),
  ('CEA', 'Entrenador de Prácticas Deportivas', 'Técnico Medio I', 1, 'REGLAMENTO DEL FÚTBOL DE SALÓN', '• 1. REGLAS DE FÚTBOL SALA 1: TERRENO DE JUEGO
• 2. NORMAS DEL FÚTBOL SALA 2: BALÓN
• 2.1. Reglamento de fútbol sala 3: Número jugadores/as.
• 2.2. Reglas del fútbol sala 4: equipación.
• 3. NORMAS DEL FÚTBOL SALA 5: SUSTITUCIÓN JUGADORES/AS
• 4. REGLAS DEL FÚTBOL SALA 6: TIEMPO DE JUEGO EN EL PARTIDO', 2, 25, 'Planes y Programas de Educacion Tecnica EPJA 2023 (RM 1040/2022)'),
  ('CEA', 'Entrenador de Prácticas Deportivas', 'Técnico Medio I', 2, 'REGLAMENTO Y ARBITRAJE DEPORTIVO EN LAS DISCIPLINAS DE CONJUNTO', '• 1. NORMATIVA Y REGLAMENTOS DE LOS DEPORTES MASIVOS: FÚTBOL, BÁSQUETBOL, FÚTBOL DE SALÓN, VOLEIBOL
• 2. ARBITRAJE DEPORTIVO
• 3. TÉCNICA Y TÁCTICA DEL ARBITRAJE
• 4. PSICOLOGÍA DEL ARBITRAJE
• 5. APLICACIÓN DE LAS REGLAS DEPORTIVAS
• 6. Dominio del campo de juego y práctica de campo.
• 7. Reglas actuales en disciplinas de conjunto.', 3, 25, 'Planes y Programas de Educacion Tecnica EPJA 2023 (RM 1040/2022)'),
  ('CEA', 'Entrenador de Prácticas Deportivas', 'Técnico Medio I', 2, 'PLANILLAJE Y CONTROL DE PARTIDOS DE VOLEIBOL', '• 1. PLANILLAJE Y CONTROL DE PARTIDOS DEL VOLEIBOL
• 2. REGISTROS DEPORTIVOS Y PLANILLAJE', 4, 25, 'Planes y Programas de Educacion Tecnica EPJA 2023 (RM 1040/2022)'),
  ('CEA', 'Entrenador de Prácticas Deportivas', 'Técnico Medio I', 3, 'EMPRENDIMIENTO PRODUCTIVO', '• 10. Emprendimientos Deportivos: escuelas, arbitrajes, entrenadores y otros.
• 11. Gestión deportiva.', 1, 25, 'Planes y Programas de Educacion Tecnica EPJA 2023 (RM 1040/2022)'),
  ('CEA', 'Entrenador de Prácticas Deportivas', 'Técnico Medio II', 1, 'PSICOLOGÍA DEPORTIVA', '• 1. PSICOLOGÍA EVOLUTIVA
• 1.1. Estudio de la psicología evolutiva.
• 1.2. Teoría de la psicología evolutiva.
• 1.3. Herencia y ambiente.
• 1.4. Periodos del desarrollo humano.
• 2. LA PSICOLOGÍA DEL DEPORTE Y EL EJERCICIO FÍSICO
• 2.1. Introducción a la psicología del deporte y el ejercicio físico.
• 2.2. La personalidad de los deportistas y su evaluación.
• 2.3. La motivación, la motivación de logro y la competitividad.
• 2.4. Habilidades psicológicas básicas y emergentes.
• 2.5. Básicas (Control del estrés, motivación, atención, autoconfianza, trabajo en equipo).
• 2.6. Emergentes (Tolerancia al dolor, la fatiga, frustración, la monotonía percepción del esfuerzo, el ritmo, la fatiga).
• 3. COMPRENSIÓN DEL ENTORNO Y DEL DEPORTE
• 3.1. Rol del psicólogo del deporte.
• 3.2. Agresividad y conducta deportiva.
• 3.3. El auto control.
• 3.4. Activación y conducta deportiva.
• 3.5. Cohesión y liderazgo.
• 3.6. Sensibilidad interpersonal.
• 3.7. Iniciativa y optimismo.
• 3.8. Flexibilidad.
• 4. PREPARACIÓN PSICOLÓGICA DE LOS DEPORTISTAS
• 4.1. Observación sistemática y psicológica en el entrenamiento y la competencia.
• 4.2. Físico, técnico, táctico, estratégico y psicológico.
• 4.3. Técnicas e instrumentos de evaluación de la psicología deportiva.
• 4.4. Condicionamiento físico.
• 4.5. Pruebas de aptitud física.', 1, 25, 'Planes y Programas de Educacion Tecnica EPJA 2023 (RM 1040/2022)'),
  ('CEA', 'Entrenador de Prácticas Deportivas', 'Técnico Medio II', 1, 'FÚTBOL COMPETITIVO Y ENTRENAMIENTO', '• 1. EL FÚTBOL EN NUESTRO MEDIO
• 1.1. El fútbol en las Unidades Educativas.
• 1.2. El fútbol en las escuelas deportivas.
• 1.3. El fútbol amateur.
• 1.4. El fútbol profesional.
• 2. PREPARACIÓN FÍSICA
• 2.1. Preparación física general.
• 2.2. Preparación física especial.
• 2.3. Preparación física por edades.
• 2.4. Preparación técnica.
• 2.5. Aprendizaje de la técnica deportiva.
• 2.6. Perfeccionamiento de la técnica deportiva.
• 2.7. Mantenimiento de la técnica deportiva.
• 2.8. Mantenimiento de la técnica a las características físicas.
• 3. PREPARACIÓN TÁCTICA
• 3.1. Táctica ofensiva individual.
• 3.2. Táctica ofensiva colectiva.
• 3.3. Táctica defensiva individual.
• 3.4. Táctica defensiva colectiva.
• 3.5. Sistemas de juego.
• 4. ACCIONES TÁCTICAS POR POSICIONES
• 4.1. Acciones técnicas y tácticas del arquero.
• 4.2. Acciones técnicas y tácticas de defensores.
• 4.3. Acciones técnicas y tácticas de medios.
• 4.4. Acciones técnicas y tácticas de delanteros.
• 5. PREPARACIÓN PSICOLÓGICA
• 5.1. Predisposición anímica para afrontar el entrenamiento.
• 5.2. Manejo psicológico antes y después de la competencia.
• 5.3. Manejo del éxito y del fracaso.
• 5.4. Reglas de juego arbitraje (iniciación).
• 5.5. Clínicas de arbitraje.', 2, 25, 'Planes y Programas de Educacion Tecnica EPJA 2023 (RM 1040/2022)'),
  ('CEA', 'Entrenador de Prácticas Deportivas', 'Técnico Medio II', 2, 'REGLAMENTO DEL BALONCESTO', '• 1. HISTORIA DEL BÁSQUETBOL
• 1.1. Reglas del básquetbol.
• 1.2. Antecedentes a la historia del básquetbol.
• 1.3. Hitos en la historia del básquetbol.
• 1.3.1. Internacionalización.
• 1.4. Historia del básquetbol en Bolivia.
• 1.5. Básquetbol moderno.
• 1.6. Actualidad del baloncesto.
• 1.7. FAQ sobre las reglas básicas e historia del básquetbol.', 3, 25, 'Planes y Programas de Educacion Tecnica EPJA 2023 (RM 1040/2022)'),
  ('CEA', 'Entrenador de Prácticas Deportivas', 'Técnico Medio II', 2, 'PLANIFICACIÓN Y ENTRENAMIENTO DEPORTIVO COMUNITARIO', '• 1. DEFINICIÓN DE ENTRENAMIENTO Y RENDIMIENTO DEPORTIVO
• 1.1. La estructura y la evolución del sistema del entrenamiento deportivo.
• 1.2. Objetivos y dirección del entrenamiento deportivo.
• 1.3. Los principios metodológicos del entrenamiento deportivo.
• 2. LOS COMPONENTES DEL ENTRENAMIENTO
• 2.1. Volumen de entrenamiento.
• 2.2. Intensidad de entrenamiento.
• 2.3. Escalas de Intensidades Intensidad parcial - Intensidad total.
• 2.4. Densidad de entrenamiento.
• 2.5. La frecuencia de entrenamiento.
• 3. MÉTODOS DEL ENTRENAMIENTO DEPORTIVO
• 3.1. Continuos invariables.
• 3.2. Continuos variables.
• 3.3. Discontinuos a intervalos.
• 3.4. Discontinuos a repeticiones.
• 3.5. Aspectos de la preparación del deportista.
• 3.6. Tareas de cada componente en la preparación del deportista.
• 3.7. La preparación física en el proceso de la preparación del deportista.
• 3.8. La preparación técnico-táctica en el proceso de la preparación del deportista.
• 3.9. La preparación psicológica en el proceso de la preparación del deportista.
• 3.10. La preparación teórica dentro de la preparación del deportista.
• 4. LAS CAPACIDADES FÍSICO - CONDICIONALES
• 4.1. La resistencia (tipos de desarrollo).
• 4.2. La fuerza (tipos de desarrollo).
• 4.3. La velocidad (tipos de desarrollo).
• 4.4. La flexibilidad (tipos de mantenimiento).
• 5. LA PLANIFICACIÓN DEL ENTRENAMIENTO DEPORTIVO
• 5.1. La periodización del entrenamiento deportivo (período preparatorio, periodo competitivo, periodo transitorio).
• 5.2. Generalidades de la periodización.
• 5.3. Formas básicas y tipos de planes de entrenamiento.
• 5.4. Planes de entrenamiento individual.
• 5.5. Plan plurianual, temporada, macrociclo, mesociclo, microciclo y sesión.
• 5.6. Fase de la preparación básica.
• 5.7. Fase de la realización máxima de las posibilidades deportivas.
• 5.8. Fase de mantenimiento deportivo.
• 5.9. Plan escrito.
• 5.10. Plan gráfico.
• 6. TÉCNICA Y TÁCTICA DEPORTIVA
• 6.1. Características y esencia de la técnica y táctica deportiva.
• 6.2. Psicología de la actividad deportiva y gimnástica.
• 6.3. Construcción y regulación del entrenamiento deportivo.
• 6.4. Fuerza y resistencia.
• 7. ORGANIZACIÓN DE ACTIVIDADES Y COMPETENCIAS DEPORTIVAS
• 7.1. La competencia deportiva.
• 7.2. Fundamentos, características y prácticas.
• 7.3. Convocatorias, reglamentos y ejecución de una competencia.
• 7.4. Comité técnico, mesas de control y arbitraje.', 4, 25, 'Planes y Programas de Educacion Tecnica EPJA 2023 (RM 1040/2022)'),
  ('CEA', 'Entrenador de Prácticas Deportivas', 'Técnico Medio II', 3, 'MODALIDADES DE GRADUACIÓN', '', 1, 25, 'Planes y Programas de Educacion Tecnica EPJA 2023 (RM 1040/2022)'),
  ('CEA', 'Fruticultura', 'Técnico Básico', 1, 'REPRODUCCIÓN Y PROPAGACIÓN DE PLANTINES FRUTÍCOLAS', '• 1. MÉTODOS DE REPRODUCCIÓN EN PLANTAS FRUTALES
• 1.1. La reproducción sexual.
• 1.2. La reproducción vegetativa.
• 2. TIPOS DE INJERTOS
• 2.1. El injerto de aproximación.
• 2.2. El injerto de yema.
• 2.3. El injerto de púa.
• 3. HERRAMIENTAS DE TRABAJO
• 3.1. Los cuchillos y navajas.
• 3.2. Cintas, nylon y cera de injertar.
• 3.3. La Máquina de injertar.
• 4. CUIDADOS CULTURALES
• 4.1. El riego.
• 4.2. El deshierbe.
• 4.3. La sanidad vegetal.
• 4.4. La fertilización.
• 5. PROPAGACIÓN VEGETATIVA O ASEXUAL
• 5.1. Propagación del duraznero y manzano.
• 5.2. Qué es la estaca o esqueje?.
• 5.3. Planta donadora, madre o materia base.
• 5.4. Establecimiento de huertos madre.
• 5.5. Ventajas de propagación por estacas.
• 5.6. Tiempos de permanencia de plantas madres.
• 6. ESTACAS O ESQUEJE
• 6.1. Estacas de tallo.
• 6.2. Colecta y selección de las estacas o material.
• 6.3. Épocas de estaquillado.
• 6.4. Preparación de los esquejes para el estaquillado.
• 6.5. Estacas y su tratamiento con enraizadores.
• 6.6. Preparado de soluciones enraizadores.
• 6.7. Práctica el enraizamiento y siembra de estacas.
• 6.8. Cuidados de las estacas durante el enraizamiento.
• 6.9. Endurecimiento, trasplante y cuidados.
• 7. INJERTO DE LOS PLANTINES DE MANZANO Y DURAZNO
• 7.1. Épocas adecuadas para realizar el injerto.
• 7.2. Procedimiento para realizar el Injerto tipo T o escudete.
• 7.3. Procedimiento para realizar el injerto de astilla.
• 7.4. Procedimiento injerto inglés.
• 7.5. Cuidado de plantines injertados.', 1, 25, 'Planes y Programas de Educacion Tecnica EPJA 2023 (RM 1040/2022)'),
  ('CEA', 'Fruticultura', 'Técnico Básico', 1, 'ESTABLECIMIENTO DE HUERTOS Y BIOHUERTOS FRUTALES', '• 1. UBICACIÓN DEL HUERTO
• 1.1. Características de un huerto y un biohuerto.
• 1.2. La topografía.
• 1.3. El acceso.
• 1.4. El tipo de suelo.
• 1.5. Las formas de protección.
• 2. ELECCIÓN DE PLANTA FRUTAL
• 2.1. Desarrollo de la planta frutal en un huerto tradicional y biohuerto.
• 2.2. El vigor vegetativo.
• 2.3. La especie óptima.
• 2.4. El valor comercial.
• 3. ESTABLECIMIENTO DEL FRUTAL
• 3.1. El preparado de las parcelas frutales.
• 3.2. La marcación.
• 3.3. El ahoyado.
• 3.4. La plantación.
• 4. LABORES CULTURALES
• 4.1. Monitoreo y refallos.
• 4.2. El deshierbe y aporcado.
• 4.3. Las podas.
• 4.4. Los riegos.
• 4.5. La sanidad vegetal.', 2, 25, 'Planes y Programas de Educacion Tecnica EPJA 2023 (RM 1040/2022)'),
  ('CEA', 'Fruticultura', 'Técnico Básico', 2, 'ELABORACIÓN DE ABONOS ORGÁNICOS', '• 1. ABONOS ORGÁNICOS
• 1.1. ¿Qué es un abono orgánico?.
• 1.2. Tipos de abono orgánicos.
• 1.3. ¿Qué es una compost?.
• 1.4. Ventajas del abono compost.
• 1.5. Medidas que debemos tomar en la elaboración y manipulación del abono.
• 2. ELABORACIÓN DE BIOL FERTILIZANTE ORGÁNICO
• 2.1. Definición.
• 2.2. Beneficios del Biol.
• 2.3. Materiales para la preparación.
• 2.4. Preparación del Biol.
• 2.5. Forma de aplicación del Biol.
• 2.6. Tiempo de fermentación épocas de aplicación dosis.
• 3. ELABORACIÓN DE COMPOST
• 3.1. Definición.
• 3.2. Técnicas para la elaboración y manejo del compost.
• 3.3. Factores que intervienen en el proceso de compostaje.
• 3.4. Materiales
• 3.5. Pasos para su preparación.
• 3.6. Volteo Aplicaciones Beneficios.', 3, 25, 'Planes y Programas de Educacion Tecnica EPJA 2023 (RM 1040/2022)'),
  ('CEA', 'Fruticultura', 'Técnico Básico', 2, 'GESTIÓN DE RIESGOS Y AGROCLIMATOLOGÍA', '• 1. INDICADORES NATURALES Y SABERES ANCESTRALES
• 1.1. Los fitoindicadores.
• 1.2. Los zooindicadores.
• 1.3. Los astroindicadores.
• 1.4. La observación al suelo.
• 2. CLIMA ACTUAL E IMPORTANCIA DE LA BIODIVERSIDAD
• 2.1. El valor de la biodiversidad.
• 2.2. La biodiversidad en Bolivia.
• 2.3. La amenaza del cambio climático a la biodiversidad.
• 3. ACCIONES FRENTE AL CAMBIO CLIMÁTICO
• 3.1. Las estrategias y las políticas.
• 3.2. Las investigaciones e innovaciones.
• 3.3. Planes y proyectos en gestión de riesgos y adaptaciones.
• 4. ESTUDIO DE LA RADIACIÓN SOLAR
• 4.1. La radiación solar en el tope de la atmósfera.
• 4.2. Las propiedades espectrales de las plantas.
• 4.3. La eficiencia de la fotosíntesis.
• 5. EVAPORACIÓN Y EVAPOTRANSPIRACIÓN
• 5.1. La interpretación física del proceso de la evaporación.
• 5.2. Los factores que afectan.
• 5.3. Los métodos de estimación de la evapotranspiración real.
• 5.4. La estimación de la evapotranspiración potencial (métodos).
• 6. INTERRELACIÓN CLIMA Y PRODUCCIÓN AGRÍCOLA
• 6.1. Las relaciones en condiciones agua controlado.
• 6.2. El cálculo de producción de la biomasa neta.
• 6.3. El índice de cosecha.', 4, 25, 'Planes y Programas de Educacion Tecnica EPJA 2023 (RM 1040/2022)'),
  ('CEA', 'Fruticultura', 'Técnico Básico', 3, 'EMERGENTE', '• 1. VIVERO FRUTAL
• 2. CULTIVO DEL BANANO Y PLÁTANO
• 3. TIPOS DE FRUTOS
• 4. PRODUCCIÓN ECOLÓGICA DE FRUTALES EN TU REGIÓN
• 5. OTROS', 1, 25, 'Planes y Programas de Educacion Tecnica EPJA 2023 (RM 1040/2022)'),
  ('CEA', 'Fruticultura', 'Técnico Auxiliar', 1, 'HIDROLOGÍA Y RIEGO', '• 1. CUENCAS HIDROGRÁFICAS
• 1.1. Las fuentes de agua.
• 1.2. Los ríos y lagunas.
• 1.3. Las aguas subterráneas (pozos).
• 1.4. La importancia de una buena calidad del agua.
• 2. CARACTERÍSTICAS DEL AGUA
• 2.1. Las propiedades físicas.
• 2.2. Las propiedades químicas.
• 2.3. El agua dulce.
• 3. SISTEMAS DE RIEGO
• 3.1. Importancia del Agua para Plantas y Cultivos.
• 3.2. El riego por inundación.
• 3.3. El riego por aspersión.
• 3.4. El riego por goteo.
• 4. COSECHA DE AGUA DE LLUVIA
• 4.1. La importancia del agua de lluvia.
• 4.2. Los atajados y tajamares.
• 4.3. Las represas para riego.
• 4.4. La cosecha de agua en recipientes de reserva.', 1, 25, 'Planes y Programas de Educacion Tecnica EPJA 2023 (RM 1040/2022)'),
  ('CEA', 'Fruticultura', 'Técnico Auxiliar', 1, 'NUTRICIÓN/FERTILIZACIÓN FRUTÍCOLA', '• 1. NUTRICIÓN
• 2. ABSORCIÓN DE NUTRIENTES
• 3. EL SUELO Y SUSTRATO
• 4. DIAGNÓSTICO NUTRICIONAL
• 5. NUTRICIÓN NITROGENADA
• 5.1. Metabolismo del nitrógeno.
• 5.2. Reducción de nitratos.
• 5.3. Nitrógeno de reserva.
• 5.4. Nutrición con amoniaco y nitrato.
• 5.5. Fertilización nitrogenada en frutales de pepita.
• 6. FÓSFORO, POTASIO, MAGNESIO Y AZUFRE
• 6.1. Fósforo en el suelo.
• 6.2. Fósforo en las plantas.
• 6.3. Fertilización fosforado.
• 6.4. Potasio en el suelo.
• 6.5. Potasio en la planta.
• 6.6. Fertilización potásica.
• 6.7. Magnesio en el suelo.
• 6.8. Magnesio en la planta.
• 6.9. Fertilización magnesio.
• 6.10. Azufre en el suelo.
• 6.11. Azufre en la planta.
• 6.12. Fertilización con azufre.
• 7. MICRO NUTRIENTES
• 8. FERTILIZANTES
• 8.1. Fertilizantes químicos.
• 8.2. Fertilización foliar.
• 8.3. Fertiriego.
• 9. NUTRICIÓN Y CALIDAD DE LA FRUTA DE PEPITA Y CAROZO
• 9.1. ¿Qué es calidad?.
• 9.2. Función del calcio.
• 9.3. Absorción y trasporte de calcio.
• 9.4. Prácticas culturales en la nutrición.
• 9.5. Función del nitrógeno y la calidad en la fruta.', 2, 25, 'Planes y Programas de Educacion Tecnica EPJA 2023 (RM 1040/2022)'),
  ('CEA', 'Fruticultura', 'Técnico Auxiliar', 2, 'MANEJO DEL HUERTO FRUTÍCOLA Y CONTROL PLAGAS Y ENFERMEDADES MAP-MIP', '• 1. MANEJO INTEGRADO DE PLAGAS
• 1.1. La definición MIP.
• 1.2. El procedimiento.
• 1.3. Las técnicas preventivas.
• 2. TÉCNICAS DEL MANEJO INTEGRADO DE PLAGAS EN EL CONTROL DE PLAGAS AGRÍCOLAS
• 2.1. El control biológico.
• 2.2. El control microbiológico.
• 2.3. El control cultural.
• 3. MANEJO AGROECOLÓGICO DE PLAGAS Y ENFERMEDADES
• 4. USO Y MANEJO DE PRODUCTOS FITOSANITARIOS
• 5. FERTILIZACIÓN ORGÁNICA
• 5.1. Requerimiento nutricional de la planta.
• 5.2. Abonado de fondo.
• 5.3. Abonado de mantenimiento.
• 6. DIFERENTES FORMAS DE CONTROL COMUNITARIO
• 6.1. El control cultural, mecánico y físico.
• 6.2. El control etológico (trampas).
• 6.3. El control legal.
• 6.4. El control autocida.
• 6.5. Control genético.
• 7. CONTROL QUÍMICO
• 7.1. El balance de ventajas y desventajas de la química aplicada.
• 7.2. Las recomendaciones.
• 8. CONTROL CON PRODUCTOS NATURALES Y BIOLÓGICOS
• 8.1. Las bio-pesticidas.
• 8.2. El caldo bordelés.
• 8.3. El bio-sulfocal.', 3, 25, 'Planes y Programas de Educacion Tecnica EPJA 2023 (RM 1040/2022)'),
  ('CEA', 'Fruticultura', 'Técnico Auxiliar', 2, 'FRUTAS CULTIVADAS EN BOLIVIA', '• 1. DETALLE DE LAS FRUTAS CULTIVADAS EN BOLIVIA
• 1.1. Frutas introducidas.
• 1.2. Frutas nativas.
• 2. CARACTERÍSTICAS Y NECESIDADES AGROECOLÓGICAS PARA LA FRUTICULTURA
• 2.1. Agroecología del cultivo.
• 2.2. Clima.
• 2.3. Altitud.
• 2.4. Precipitación.
• 2.5. Temperatura.
• 2.6. Horas de frio.
• 2.7. Heladas.
• 2.8. Suelo.
• 2.9. Riegos.
• 2.10. Plagas y enfermedades.
• 3. IDENTIFICACIÓN DE LOS SUELOS PARA LA FRUTICULTURA
• 3.1. Aspectos generales.
• 3.2. Aspectos climatológicos.
• 3.3. Aspectos fisiográficos del terreno.
• 3.4. Perfil del suelo.
• 4. ZONA AGROECOLÓGICA
• 4.1. Características generales de las especies.
• 4.2. Características, generales del fruto.
• 4.3. Condiciones agroecológicas para el cultivo.
• 4.4. Preparación del terreno.
• 4.5. Propiedades físico, químicas.
• 4.6. Requerimiento de clima y suelo para el cultivo.
• 4.7. Aspectos agroclimáticos del cultivo.
• 4.8. Cosecha y post cosecha.
• 4.9. Usos y aplicaciones periodo de floración periodo de producción.', 4, 25, 'Planes y Programas de Educacion Tecnica EPJA 2023 (RM 1040/2022)'),
  ('CEA', 'Fruticultura', 'Técnico Auxiliar', 3, 'EMERGENTE', '• 1. HUERTO DE MANZANA Y DURAZNO
• 2. CULTIVO DE CÍTRICOS
• 3. CULTIVO DE VARIEDADES DE MANZANO
• 4. NORMAS BOLIVIANAS DE USO DE SUELOS
• 5. PRODUCCIÓN ORGÁNICA PARA BOLIVIA
• 6. CULTIVO DE LA PAPAYA
• 7. PRÁCTICAS COMUNITARIAS DEL USO SOSTENIBLE DE LOS SUELOS
• 8. OTROS', 1, 25, 'Planes y Programas de Educacion Tecnica EPJA 2023 (RM 1040/2022)'),
  ('CEA', 'Fruticultura', 'Técnico Medio I', 1, 'BOTÁNICA Y FISIOLOGÍA FRUTÍCOLA', '• 1. BOTÁNICA Y FISIOLOGÍA FRUTAL
• 2. PRODUCTIVIDAD FOTOSINTÉTICA
• 3. HORMONAS, REGULADORES DE CRECIMIENTO Y DESARROLLO DE LOS ÁRBOLES
• 4. CONTROL DEL DESARROLLO Y FUNCIONES DE LOS MACRO Y MICRONUTRIENTES
• 5. FISIOLOGÍA DEL RECESO INVERNAL
• 6. CUAJE Y ABSCISIÓN DE FRUTOS
• 7. CRECIMIENTO Y DESARROLLO DE FRUTOS
• 7.1. Estructura del fruto.
• 7.2. Desprendimiento de yemas.
• 7.3. Polinización y cuaja.
• 7.4. Formación de la yema floral y floración.
• 7.5. La fecundación.
• 7.6. Esterilidad.
• 8. FISIOLOGÍA DE LAS PLANTAS EN CONDICIONES DE ESTRÉS
• 9. CRECIMIENTO Y FISIOLOGÍA DE LA RAÍZ
• 9.1. Tipos de raíz.
• 9.2. Funciones de la raíz.
• 9.3. Absorción.
• 9.4. Estructura secundaria.
• 9.5. Almacenamiento.
• 9.6. Fijación.
• 9.7. Respiración.
• 10. EL TALLO
• 10.1. Funciones del tallo.
• 10.2. El tronco.
• 10.3. Las ramas.
• 11. LAS HOJAS
• 11.1. Función.
• 11.2. Fotosíntesis.
• 11.3. Transpiración.
• 11.4. Partes de las hojas.
• 11.5. Estructura interna de las hojas.
• 12. LA FLOR
• 12.1. Partes de la flor.
• 12.2. El pedúnculo.
• 12.3. El cáliz.
• 12.4. La corona.
• 12.5. El androceo.
• 12.6. El gineceo.
• 12.7. Sexo de las flores y su clasificación de los árboles por el sexo de sus flores.
• 13. EL DESARROLLO DEL ÁRBOL', 1, 25, 'Planes y Programas de Educacion Tecnica EPJA 2023 (RM 1040/2022)'),
  ('CEA', 'Fruticultura', 'Técnico Medio I', 1, 'TECNOLOGÍAS APROPIADAS MÁQUINAS Y EQUIPOS PARA LA PRODUCCIÓN FRUTÍCOLA', '• 1. EQUIPOS Y MÁQUINAS
• 1.1. Las herramientas de trabajo manual.
• 1.2. Los equipos mecanizados.
• 1.3. Adaptaciones tecnológicas.
• 2. SISTEMAS DE FUNCIONAMIENTO
• 2.1. Sistemas de alimentación, lubricación, enfriamiento eléctrico.
• 2.2. Sistemas de transmisión.
• 2.3. Prácticas demostrativas.
• 3. MANTENIMIENTO DE MÁQUINAS
• 3.1. Cambios de aceite y líquido hidráulico.
• 3.2. Clases de lubricación.
• 3.3. Regulación de aire.
• 4. IMPLEMENTOS AGRÍCOLAS
• 4.1. La importancia de la mecanización.
• 4.2. Tipos de arados, rastras, subsoladores, niveladores.
• 4.3. La regulación de arados.
• 4.4. El mantenimiento y reparación de implementos.
• 5. MÁQUINAS Y EQUIPOS DE APOYO
• 5.1. Las fumigadoras.
• 5.2. Las bombas de agua.
• 5.3. Las motosierras.
• 5.4. Las desbrozadoras.
• 5.5. Las sembradoras.
• 5.6. Las cultivadoras.', 2, 25, 'Planes y Programas de Educacion Tecnica EPJA 2023 (RM 1040/2022)'),
  ('CEA', 'Fruticultura', 'Técnico Medio I', 2, 'CONSIDERACIONES EN LA PLANTACIÓN DE FRUTALES', '• 1. FACTORES A CONSIDERAR EN LA TOMA DE DECISIONES
• 1.1. Mercado y canales de venta.
• 1.2. Suelo.
• 1.3. Agua y riego.
• 1.4. Tipo de manejo.
• 1.5. Aspectos logísticos.
• 1.6. Material Vegetal.
• 1.7. Ejemplos y ejercicios prácticos.
• 2. EJECUCIÓN DE LA PLANTACIÓN
• 2.1. Diseño de la plantación.
• 2.2. Marqueo.
• 2.3. Preparación de la planta.
• 2.4. Plantación.
• 2.5. Cuidados inmediatos.
• 2.6. Cuidados posteriores.
• 2.7. Setos y cortavientos.
• 2.8. Ejercicio práctico.
• 3. SISTEMAS DE CONDUCCIÓN DEL ÁRBOL
• 3.1. Plantaciones mixtas y extensivas.
• 3.1.1. Podas de formación.
• 3.1.2. Podas de mantenimiento.
• 3.2. Plantaciones intensivas.
• 3.2.1. Podas de formación.
• 3.2.2. Podas de mantenimiento.
• 3.3. Materiales de asistencia a la formación.
• 4. PLAGAS INVERNANTES Y ENFERMEDADES
• 4.1. Formas invernantes de plagas y enfermedades en:
• 4.1.1. Frutales de pepita.
• 4.1.2. Frutales de hueso.
• 4.1.3. Frutos secos.
• 4.1.4. Cítricos.
• 4.2. Técnicas de monitoreo.
• 4.3. Técnicas de lucha.
• 4.4. Visita a plantaciones y/o ejercicios prácticos.', 3, 25, 'Planes y Programas de Educacion Tecnica EPJA 2023 (RM 1040/2022)'),
  ('CEA', 'Fruticultura', 'Técnico Medio I', 2, 'TRANSFORMACIÓN DE FRUTAS I', '• 1. INTRODUCCIÓN
• 1.1. El origen de la tecnología de alimentos.
• 1.2. Los aspectos técnicos.
• 1.3. La ciencia de los alimentos.
• 2. MÉTODOS DE CONSERVACIÓN DE LOS ALIMENTOS
• 2.1. Los métodos físicos.
• 2.2. Los métodos químicos.
• 2.3. Los métodos biológicos.
• 3. AGENTES QUE DESCOMPONEN LOS ALIMENTOS
• 3.1. Las reacciones químicas.
• 3.2. Las enzimas.
• 3.3. Los microorganismos aeróbicos y anaeróbicos.
• 4. PRÁCTICAS DE MANEJO DE FRUTAS
• 4.1. La higiene personal.
• 4.2. Establecimientos e instalaciones sanitarias.
• 4.3. La limpieza de equipos y utensilios.
• 4.4. La desinfección de frutas.
• 4.5. El procesamiento de frutas.
• 5. PROCESADO DE FRUTAS
• 5.1. La elaboración de mermeladas y confituras
• 5.2. Los jugos y néctares.
• 5.3. Los productos deshidratados.
• 5.4. Las pastas y salsas.
• 5.5. Productos fermentados.', 4, 25, 'Planes y Programas de Educacion Tecnica EPJA 2023 (RM 1040/2022)'),
  ('CEA', 'Fruticultura', 'Técnico Medio I', 3, 'EMPRENDIMIENTO PRODUCTIVO', '', 1, 25, 'Planes y Programas de Educacion Tecnica EPJA 2023 (RM 1040/2022)'),
  ('CEA', 'Fruticultura', 'Técnico Medio II', 1, 'COSECHA Y POSTCOSECHA - EMPAQUE, CONSERVACIÓN Y TRANSPORTE DE FRUTALES', '• 1. COSECHA DE LA FRUTA
• 1.1. Principios fisiológicos de maduración de la fruta.
• 1.2. Madurez de la cosecha.
• 1.3. Madurez comercial.
• 1.4. Uso y manejo de equipos y herramientas de cosecha.
• 2. TÉCNICAS DE COSECHA, ACOPIO Y CONSERVACIÓN
• 2.1. Técnica de cosecha.
• 2.2. Técnica de acopio.
• 2.3. Técnica de conservación.
• 3. COSECHA Y POST COSECHA DE MANZANO Y DURAZNO
• 3.1. Cosecha.
• 3.2. Clases de madurez.
• 3.3. Clases de fruto por maduración.
• 3.4. Índices de cosecha.
• 3.5. Materiales y herramientas para la cosecha.
• 4. POSTCOSECHA
• 4.1. Importancia del procesamiento.
• 4.2. Normas de calidad.
• 4.3. Control de calidad.
• 4.4. Etapas de procesamiento.
• 4.5. Conservación.
• 5. EMPAQUE PARA FRUTAS
• 5.1. Empaque de manzana.
• 5.2. Empaque para durazno.
• 6. MANEJO DE LA COSECHA
• 6.1. Manejo adecuado de manzana.
• 6.2. Manejo adecuado de durazno.
• 6.3. Manejo de desprendimiento.
• 6.4. Manejo inadecuado.
• 7. HIGIENE Y MANIPULACIÓN DE MANZANA Y DURAZNO
• 8. MADUREZ DE LA COSECHA
• 8.1. Madurez fisiológica.
• 8.2. Madurez comercial.
• 9. TRANSPORTE', 1, 25, 'Planes y Programas de Educacion Tecnica EPJA 2023 (RM 1040/2022)'),
  ('CEA', 'Fruticultura', 'Técnico Medio II', 1, 'PRODUCCIÓN ECOLÓGICA DE FRUTALES', '• 1. CULTIVO DE FRUTALES DE PEPITA Y CAROZO
• 1.1. Características botánicas.
• 1.2. Las variedades.
• 1.3. Los cuidados en el vivero.
• 1.4. Labores culturales.
• 1.5. La cosecha y postcosecha.
• 1.6. La botánica.
• 1.7. Las variedades.
• 1.8. El manejo.
• 1.9. Sanidad vegetal.
• 1.10. Comercialización.
• 2. CULTIVO DE CÍTRICOS
• 2.1. Cultivo del limonero y naranja.
• 2.2. Características botánicas.
• 2.3. Condiciones agronómicas.
• 2.4. Manejo del cultivo.
• 2.5. La botánica.
• 2.6. Las variedades.
• 2.7. El manejo.
• 2.8. Sanidad vegetal.
• 2.9. Cosecha y comercialización.
• 3. CULTIVO DEL BANANO Y PLÁTANO
• 3.1. Generalidades.
• 3.2. El origen.
• 3.3. Las variedades.
• 3.4. Los cormos.
• 3.5. Suelo y métodos de propagación.
• 3.6. La preparación del terreno.
• 3.7. El sistema de plantación.
• 3.8. El manejo.
• 3.9. Sanidad vegetal.
• 3.10. Cosecha y comercialización.
• 4. CULTIVO DE LA PAPAYA
• 4.1. Características botánicas.
• 4.2. El origen.
• 4.3. Las variedades.
• 4.4. El ciclo vegetativo.
• 4.5. Propagación.
• 4.6. Las formas sexuales.
• 4.7. La siembra de la semilla.
• 4.8. Plantación.
• 4.9. Manejo del cultivo.
• 4.10. El deshierbe.
• 4.11. La fertilización.
• 4.12. El riego.
• 4.13. El control sanitario.
• 4.14. Cosecha y postcosecha.
• 4.15. El recojo de la fruta.
• 4.16. El encajonado y comercialización.', 2, 25, 'Planes y Programas de Educacion Tecnica EPJA 2023 (RM 1040/2022)'),
  ('CEA', 'Fruticultura', 'Técnico Medio II', 2, 'MERCADOTECNIA FRUTÍCOLA', '• 1. CONSUMIDOR Y SUS NECESIDADES.
• 1.1. La venta directa.
• 1.2. La venta indirecta.
• 1.2.1. Puesto de venta tradicional.
• 1.2.2. Puesto de venta fijo.
• 1.2.3. Puesto de venta móvil o venta abundante en las calles.
• 1.2.4. Mercados zonales o comunitarios.
• 2. REGLAMENTACIONES GOBIERNOS AUTÓNOMOS MUNICIPALES
• 2.1. Normas Municipales.
• 2.2. Requisitos.
• 2.3. Permisos.
• 2.4. Atribuciones de los GAM.
• 2.5. Consecuencias ante el incumplimiento.
• 3. EXHIBICIÓN Y CONDICIONES DE LOS PRODUCTOS
• 3.1. Exhibición y exposición de los productos.
• 3.2. Expendio.
• 3.3. Protocolo de atención al cliente.
• 4. ORGANIZACIÓN Y DISTRIBUCIÓN MERCADO INTERNO
• 4.1. Centros de acopio y distribución.
• 4.2. Venta a intermediarios informales.
• 4.3. Venta a intermediarios formales.
• 4.4. Venta a hoteles y restaurantes.
• 4.5. Venta en domicilios u hogares.
• 5. ESTRATEGIAS PARA LA MAXIMIZACIÓN DE VENTAS', 3, 25, 'Planes y Programas de Educacion Tecnica EPJA 2023 (RM 1040/2022)'),
  ('CEA', 'Fruticultura', 'Técnico Medio II', 2, 'EMPRENDIMIENTO COMUNITARIO FRUTÍCOLA', '• 1. ORGANIZACIONES ECONÓMICA PRODUCTIVAS
• 1.1. Las cooperativas agropecuarias.
• 1.2. Las asociaciones productivas.
• 1.3. Las microempresas.
• 2. METODOLOGÍA DE INVESTIGACIÓN
• 2.1. Métodos generales.
• 2.2. Métodos de recolección de datos.
• 2.3. Tipos de investigación.
• 2.3.1. Proyecto de investigación.
• 2.3.2. Objeto de estudio.
• 2.3.3. Planteamiento del problema.
• 2.3.4. Justificación.
• 2.3.5. Objetivos.
• 2.3.6. Hipótesis y diseño de la investigación.
• 2.4. Proceso de la investigación.
• 2.4.1. Método científico.
• 2.4.2. Revisión documental.
• 2.4.3. Recogida de datos.
• 2.4.4. Informe final.
• 3. ELABORACIÓN DE PROYECTOS PRODUCTIVOS
• 3.1. Diagnóstico de vocaciones y potencialidades.
• 3.2. Análisis de la demanda.
• 3.3. Los objetivos del proyecto.
• 3.4. Las metas del proyecto.
• 3.5. Las estrategias de gestión.
• 3.6. El cronograma de actividades.
• 3.7. El presupuesto.
• 4. GESTIÓN DE PROYECTOS DE EMPRENDIMIENTO
• 4.1. La identificación de fuentes de financiamiento.
• 4.2. La captación y/o gestión de fondos.
• 4.3. La organización operativa.
• 4.4. La administración de fondos.
• 5. EMPRENDIMIENTOS
• 5.1. El emprendedor y su negocio.
• 5.2. Particularidades del emprendedor.
• 5.3. Organización y producción.
• 5.4. Mercado y mercadeo.
• 5.5. Registro contable e inversiones.
• 5.6. Inversiones, costos y financiamiento de mi negocio.
• 5.7. Análisis de costos y planificación.
• 5.8. El producto.
• 5.9. Precio.
• 5.10. El punto de equilibrio y las metas de producción.
• 5.11. Proyecciones e indicadores económicos.
• 5.12. Plan de negocios.
• 5.11. Toma de decisiones.
• 5.12. Fuentes de financiación y redes de contactos.
• 5.13. La publicidad.
• 5.14. La distribución.
• 6. LEGISLACIÓN LABORAL Y SOCIAL
• 6.1. En materia de trabajo.
• 6.2. En Materia de seguridad social a corto plazo.
• 6.3. En Materia de seguridad social a largo plazo.
• 6.4. Normas no aplicables en materia laboral en el sector público.
• 6.5. Clasificación de los derechos laborales del trabajador.
• 6.6. Beneficios sociales.
• 6.7. Derechos sociales.', 4, 25, 'Planes y Programas de Educacion Tecnica EPJA 2023 (RM 1040/2022)'),
  ('CEA', 'Fruticultura', 'Técnico Medio II', 3, 'MODALIDADES DE GRADUACIÓN', '', 1, 25, 'Planes y Programas de Educacion Tecnica EPJA 2023 (RM 1040/2022)'),
  ('CEA', 'Gastronomía', 'Técnico Básico', 1, 'TÉCNICAS CULINARIAS E HISTORIA DE LA GASTRONOMÍA I', '• 1. TÉCNICAS Y CORTES
• 1.1. Técnicas básicas de cocina.
• 1.2. Brigada de cocina, equipos mayores y menores.
• 1.2.1. Clasificación de tablas
• 1.3. Manejo de cuchillo y técnicas de corte
• 1.4. Mise en place.
• 1.5. Cortes en verduras, hortalizas y tubérculos.
• 2. CLASIFICACIÓN DE LOS ALIMENTOS
• 2.1. Hortalizas.
• 2.2. Tubérculos.
• 2.3. Legumbres.
• 2.4. Cereales.
• 2.5. Frutas.
• 3. CARNES, PESCADOS Y MARISCOS
• 4. CONDIMENTOS, ESPECIAS Y HIERBAS AROMÁTICAS
• 4.1. Origen y procedencia.
• 4.2. Clasificación de los condimentos, especias y hiervas.
• 4.3. Características de los condimentos, especias y hiervas.
• 4.4. Aplicación en la elaboración del producto.
• 5. TÉCNICAS Y MÉTODOS DE COCCIÓN
• 5.1. Métodos.
• 5.1.1. Expansión y su técnica.
• 5.1.2. Concentración y su técnica.
• 5.1.3. Mixto y sus técnicas.
• 5.2. Técnicas de conservación de alimentos y sus técnicas.
• 5.2.1. Tipos de salsas.
• 5.2.2. Historia y origen de las Salsas.
• 5.2.3. Clasificación.
• 5.2.4. Jugos: Cárnicos (vacuno, aves, peces y mariscos) y vegetales.
• 5.2.5. Roux y medios espesante.
• 5.2.6. Salsas por reducción.
• 5.2.7. Salsas por espesada
• 5.2.8. Salsas por emulsión.
• 5.2.9. Mantequillas compuestas y aceites saborizados.
• 5.2.10. Derivaciones y aplicaciones.
• 6. ELABORACIÓN DE FONDOS
• 6.1. Fondo oscuro.
• 6.2. Fondo claro.
• 6.3. Fondo de fumet.
• 7. ELABORACIÓN DE SALSAS MADRES Y DERIVADAS
• 7.1. Salsas por espesado.
• 7.2. Salsa española y demiglace
• 7.3. Salsa bechamel y demana.
• 7.4. Salsas por emulsión
• 7.5. Salsa holandesa y Bernaisse.
• 7.6. Salsa mayonesa.
• 7.7. Salsa vinagreta.
• 7.8. Mantequillas compuestas y aceites saborizados.
• 8. ELABORACIÓN DE GUARNICIONES SIMPLES Y COMPUESTAS
• 8.1. Elaboración de ensaladas y entremeses.
• 8.2. Elaboración de guarniciones con arroz.
• 8.3. Elaboración de guarniciones con pastas.
• 8.4. Elaboración de guarniciones con tubérculos.
• 8.5. Elaboración de guarniciones con hortalizas.
• 8.6. Elaboración de guarniciones mixtas.
• 9. ELABORACIÓN DE MENÚS
• 9.1. Origen y características.
• 9.2. Clasificación de menús estándar.
• 9.3. Estructura de menú.', 1, 25, 'Planes y Programas de Educacion Tecnica EPJA 2023 (RM 1040/2022)'),
  ('CEA', 'Gastronomía', 'Técnico Básico', 1, 'INOCUIDAD ALIMENTARIA, SEGURIDAD OCUPACIONAL Y MEDIO AMBIENTE', '• 1. INFRAESTRUCTURA ADECUADA
• 1.1. Instalación y montaje de restaurantes.
• 1.2. Cocina fría, caliente y área de cocina caliente área de coctelería.
• 1.3. Área de pastelería - área de panadería.
• 1.4. Instalaciones y diseño de salón.
• 1.5. Área de recepción.
• 1.6. Área de bar y coctelería.
• 1.7. Área de salón.
• 2. NORMAS TÉCNICAS DE SEGURIDAD Y MEDIO AMBIENTE
• 2.1. Cocinas, planchas, freidor.
• 2.2. Cámaras frigoríficas, horno.
• 2.3. Refrigeradores.
• 2.4. Utensilios y herramientas.
• 2.5. Extintores y formas de sofocar incendios.
• 2.6. Uso de extintor.
• 3. EQUIPOS DE PROTECCIÓN PERSONAL
• 3.1. Clasificación de equipos de protección personal.
• 3.2. Protección de vías respiratorias.
• 3.3. Protección de brazos y manos.
• 3.4. Protección de piernas y pies.
• 3.5. Ropa protectora.
• 3.6. Ventajas y limitaciones de los EPPS.
• 4. SOPORTE BÁSICO DE VIDA Y BOTIQUÍN DE PRIMEROS AUXILIOS
• 4.1. Ciclo de eventos adversos(desastres).
• 4.2. Cinemática del trauma.
• 4.3. Etapas del soporte básico de vida.
• 4.4. Escenario de acción (primera etapa).
• 4.5. Acercamiento (segunda etapa).
• 4.6. Evaluación inicial (tercera etapa).
• 4.7. Condiciones de alto riesgo.
• 4.8. Evaluación secundaria.
• 4.9. Transporte de heridos.
• 4.10. Aspectos legales de la atención pre Hospitalaria.
• 4.11. Botiquín de primeros auxilios.
• 5. IDENTIFICACIÓN DE RESIDUOS SÓLIDOS, LÍQUIDOS Y GASEOSOS
• 5.1. Generación de Residuos.
• 5.2. Fuentes de generación.
• 5.3. Actividades generadoras de residuos.
• 6. CLASIFICACIÓN DE RESIDUOS SÓLIDOS: PLÁSTICO, VIDRIO, PAPEL, ORGÁNICOS
• 6.1. Tipo de residuos generados.
• 6.1.1. Plástico.
• 6.1.2. Vidrio.
• 6.1.3. Papel.
• 6.1.4. Orgánicos.
• 6.2. Cantidad de residuos generados.
• 7. RECICLAJE DE RESIDUOS
• 7.1. Objetivos de reciclaje.
• 7.2. Beneficios del reciclaje.
• 7.3. Gestión del reciclaje.
• 7.4. Prácticas de reciclaje.
• 8. PROTECCIÓN DEL ENTORNO
• 8.1. Gestión ambiental.
• 8.2. Ley del Medio Ambiente N° 1333.
• 8.3. Aspectos ambientales.
• 8.4. Actividades y factores susceptibles de degradar el medio ambiente.
• 8.5. Evaluación de impactos ambientales.
• 9. USO EFICIENTE DE GAS Y EFICIENCIA ENERGÉTICA
• 9.1. La eficiencia energética.
• 9.2. Ahorro y eficiencia energética en hornos.
• 9.3. Ahorro y eficiencia energética en iluminación.
• 9.4. Ahorro y eficiencia energética en equipos eléctricos.
• 9.5. Ahorro y eficiencia energética en climatización de instalaciones.
• 10. INTRODUCCIÓN A LA CONTABILIDAD
• 10.1. Antecedentes históricos.
• 10.2. La empresa.
• 10.3. La de contabilidad.
• 10.4. Objetivos e importancia.
• 10.5. Principios de contabilidad.
• 10.6. Definición de costos.
• 10.7. Costo de desplazamiento o/y de sustitución.
• 10.8. Costo incurrido.
• 10.9. Costo de operación.
• 10.10. Definición de contabilidad de costo.
• 10.11. Objetivo de la contabilidad de costos.
• 10.12. Diferencia entre costo y gasto.
• 11. ELEMENTOS DE COSTOS
• 11.1. Definición.
• 11.2. Materia prima y/o material directo.
• 11.3. Sueldo y salarios.
• 11.4. Costos indirectos de producción.
• 11.5. Clasificación de los costos.
• 12. ESTUDIO Y CONTROL DE LOS MATERIALES
• 12.1. Materiales directos.
• 12.2. Materiales indirectos.
• 12.3. Registro y control de materiales.
• 12.4. Departamento de contabilidad.
• 12.5. Consumo y salidas de materiales.
• 12.6. Métodos de control de materiales utilizados en la producción y el inventario.
• 12.7. Costo comercial.
• 13. ESTUDIO Y CONTROL DE SUELDOS Y SALARIOS
• 13.1. Definición.
• 13.2. Salario directo e indirecto.
• 13.3. Determinación del jornal.
• 13.4. Sistema de salarios.
• 13.5. Control de tiempo.
• 13.6. Boleta de trabajo.
• 13.7. Planilla de sueldos y salarios.
• 13.8. Registro contable.
• 13.9. Cargas sociales o responsabilidad social.
• 14. COSTOS INDIRECTOS DE PRODUCCIÓN.
• 14.1. Definición.
• 14.2. Características.
• 14.3. Clasificación.
• 14.4. Departamentalización.
• 14.5. Prorrateo de costos indirectos.', 2, 25, 'Planes y Programas de Educacion Tecnica EPJA 2023 (RM 1040/2022)'),
  ('CEA', 'Gastronomía', 'Técnico Básico', 2, 'TÉCNICAS CULINARIAS E HISTORIA DE LA GASTRONOMÍA II REGIÓN DEL ALTIPLANO-REGIÓN DE LOS VALLES-REGIÓN DEL ORIENTE', '• 1. COCINA NACIONAL
• 1.1. Antología de la gastronomía boliviana.
• 1.2. Época antigua.
• 1.3. Época media.
• 1.4. Época contemporánea.
• 2. LA GASTRONOMÍA EN BOLIVIA
• 2.1. Antes del coloniaje.
• 2.2. En el coloniaje.
• 2.3. Después del coloniaje.
• 2.4. La cocina actual en Bolivia.
• 3. UTENSILIOS DE LA COCINA BOLIVIANA
• 3.1. Tiempo antiguo o ancestral.
• 3.2. En la colonia.
• 3.3. Tiempos modernos.
• 4. GASTRONOMÍA DE COCHABAMBA
• 4.1. Geografía, recursos agrícolas y ganaderos.
• 4.2. Gastronomía de las provincias de Cochabamba.
• 4.3. Historia, origen, características y clasificación de sus platos típicos.
• 4.4. Platos representativos ancestrales y comerciales.
• 4.5. Elaboración y preparación.
• 4.6. Visita a ferias provinciales.
• 5. GASTRONOMÍA DE CHUQUISACA
• 5.1. Geografía, recursos agrícolas y ganaderos.
• 5.2. Gastronomía de las provincias de Chuquisaca.
• 5.3. Historia, origen, características y clasificación de sus platos típicos.
• 5.4. Platos representativos ancestrales y comerciales.
• 5.5. Elaboración y preparación.
• 5.6. Visita a ferias provinciales.
• 6. GASTRONOMÍA DE TARIJA
• 6.1. Geografía, recursos agrícolas y ganaderos.
• 6.2. Gastronomía de las provincias de Tarija zona de los valles y chaco.
• 6.3. Historia, origen, características y clasificación de sus platos típicos.
• 6.4. Platos representativos ancestrales y comerciales.
• 6.5. Elaboración y preparación.
• 6.6. Visita a ferias provinciales.
• 7. TRABAJO DE CAMPO
• 7.1. Visita a centros gastronómicos.
• 7.2. Participación en eventos gastronómicos nacionales.', 3, 25, 'Planes y Programas de Educacion Tecnica EPJA 2023 (RM 1040/2022)'),
  ('CEA', 'Gastronomía', 'Técnico Básico', 2, 'PROCEDIMIENTOS BÁSICOS DE REPOSTERÍA Y PASTELERÍA', '• 1. LA REPOSTERÍA
• 1.1. Historia de la Repostería.
• 1.2. Insumos de Repostería.
• 1.3. Mantecas y aceites.
• 1.4. Harina y clasificación.
• 1.5. Higiene y seguridad alimentaria.
• 1.6. Bromatología.
• 1.7. Vocabulario Técnica.
• 1.8. Tabla de equivalencia.
• 1.9. Pesos y medidas.
• 2. MASAS QUEBRADAS
• 2.1. Empanadas y rollos.
• 2.2. Galletas integrales.
• 2.3. Galletas con sabores.
• 2.4. Galletas rellenas.
• 2.5. Galletas bicolores.
• 2.6. Alfajores.
• 2.7. Cachitos.
• 2.8. Cuñapes.
• 2.9. Tartaletas dulces.
• 3. MASAS BATIDAS
• 3.1. Queque básico.
• 3.2. Queque mármol.
• 3.3. Queque de frutas.
• 3.4. Muffis.
• 3.5. Bizcochuelos.
• 3.6. Yemitas.
• 4. MASAS FRITAS
• 4.1. Donas.
• 4.2. Berlinés.
• 4.3. Tawa – tawas.
• 4.4. Buñuelos.
• 4.5. Pastel de api.
• 4.6. Gaznates.
• 5. PASTELES EN BASE A MASA QUEBRADA
• 5.1. Pie de limón.
• 5.2. Pie de manzana.
• 5.3. Pie de requesón.
• 5.4. Pie de frutas.
• 5.5. Pie de membrillo.
• 5.6. Alfajores especiales.
• 5.7. Tartaletas.', 4, 25, 'Planes y Programas de Educacion Tecnica EPJA 2023 (RM 1040/2022)'),
  ('CEA', 'Gastronomía', 'Técnico Básico', 3, 'PROCEDIMIENTOS BÁSICOS DE PANADERIA', '• 1. LA PANADERÍA
• 1.1. Historia.
• 1.2. Tipos de Leudantes.
• 1.3. Tipología de Harinas.
• 1.4. Azúcares.
• 1.5. Materia grasa.
• 1.6. Leudantes.
• 1.7. Masa madre.
• 1.8. Procesos de elaboración.
• 2. PAN BÁSICO
• 2.1. Pan de Sarnita.
• 2.2. Pan de Cauquita.
• 2.3. Pan de Cachito.
• 3. PANES INTEGRALES Y DE CEREALES
• 3.1. Pan de Quinua.
• 3.2. Pan de Soya.
• 3.3. Pan de Maíz.
• 3.4. Pan de Avena.
• 3.4.1. Pan de Arroz.
• 3.4.2. Panes regionales.
• 4. PANES DULCES
• 4.1. Pan de Coco.
• 4.2. Pan de Chocolate.
• 4.3. Pan de Canela.
• 4.4. Biscocho.
• 4.5. Pan de Leche.
• 4.6. Panetones.
• 5. PAN DE BUFFET
• 5.1. Pan de Ajo.
• 5.2. Pan de Cebolla.
• 5.3. Pan de Romero.
• 5.4. Pan de Aceituna.
• 5.5. Pan de Verduras.
• 6. PAN CON RELLENO
• 6.1. Quesos.
• 6.2. Carnes.
• 6.3. Jamón.
• 6.4. Llawcha.
• 6.5. Jawitas.', 1, 25, 'Planes y Programas de Educacion Tecnica EPJA 2023 (RM 1040/2022)'),
  ('CEA', 'Gastronomía', 'Técnico Auxiliar', 1, 'NUTRICIÓN Y DIETÉTICA I', '• 1. ALIMENTACIÓN Y NUTRICIÓN
• 1.1. Alimentación.
• 1.2. Nutrición.
• 1.3. Hábitos alimentarios.
• 1.4. Clasificación de los alimentos.
• 2. EL METABOLISMO Y EL PROCESO DIGESTIVO
• 2.1. Fases del metabolismo.
• 2.2. Estructura del aparato digestivo.
• 2.3. Proceso de la digestión .
• 2.4. Enzimas digestivas.
• 2.5. Metabolismo celular.
• 3. EL AGUA
• 3.1. Ciclo y estados del agua.
• 3.2. Función del agua en el organismo.
• 3.3. Necesidad diaria.
• 3.4. Aplicación del agua dentro la cocina.
• 4. MACRONUTRIENTES
• 4.1. Carbohidratos.
• 4.2. Grasas.
• 4.3. Proteínas.
• 4.4. Funciones dentro el organismo.
• 4.5. Necesidad diaria.
• 4.6. Aplicación de los macronutrientes dentro la cocina.
• 5. MICRONUTRIENTES
• 5.1. Vitaminas, origen.
• 5.2. Clasificación de las vitaminas.
• 5.3. Función que realizan en el organismo.
• 5.4. Alimentos ricos en vitaminas.
• 5.5. Necesidad diaria de vitaminas.
• 5.6. Minerales.
• 5.7. Función de los minerales en el organismo.
• 5.8. Necesidad diaria de los minerales.
• 5.9. Alimentos ricos en minerales.
• 5.10. Aplicación de los micronutrientes en la cocina.
• 6. CEREALES, LEGUMINOSAS, TUBÉRCULOS, VERDURAS, FRUTAS
• 6.1. Origen y procedencia.
• 6.2. Composición nutricional.
• 6.3. Clasificación y característica.
• 6.4. Digestibilidad
• 6.5. Aplicación culinaria.
• 7. LECHE Y DERIVADOS
• 7.1. Composición nutricional.
• 7.2. Clasificación y características.
• 7.3. Digestibilidad .
• 7.4. Aplicación culinaria.
• 8. CARNES ROJAS, ROSADAS, OSCURAS, BLANCAS
• 8.1. Composición nutricional.
• 8.2. Clasificación y categorías.
• 8.3. Necesidad diaria.
• 8.4. Proceso digestivo. .
• 8.5. Almacenaje.
• 8.6. Aplicación culinaria.
• 9. NECESIDAD DE ENERGÍA
• 9.1. Cálculo de peso corporal.
• 9.2. Necesidad de energía diario.
• 9.3. Cálculo de energía completa.
• 9.4. Distribución de energía .
• 10. ELABORACIÓN DE MENÚ SEMANAL
• 10.1. Componentes del menú.
• 10.2. Normas para elaborar menú.
• 10.3. Secuencia de platos.
• 11. DISTRIBUCIÓN DE ENERGÍA EN EL MENÚ
• 11.1. Tabla de alimentos.
• 11.2. Gramaje de alimentos que intervienen en un menú.
• 11.3. Comparación de necesidades energéticas y nutrimentos.
• 11.4. Aplicación del menú en la cocina.', 1, 25, 'Planes y Programas de Educacion Tecnica EPJA 2023 (RM 1040/2022)'),
  ('CEA', 'Gastronomía', 'Técnico Auxiliar', 1, 'NUTRICIÓN Y DIETÉTICA II (COCINA VEGETARIANA)', '• 1. COCINA VEGETARIANA
• 1.1. Propiedades y uso de los diferentes insumos vegetarianos.
• 1.2. Clasificación.
• 1.3. Elaboración y preparaciones.
• 1.4. Limpieza, desinfección, conservación y métodos de cocción.
• 2. ELABORACIÓN DEL GLUTEN Y ELABORACIÓN CON CARNE DE SOYA
• 2.1. Guisos.
• 2.2. Asados.
• 2.3. Sopa.
• 3. LECHES VEGETALES
• 3.1. Leche de soja.
• 3.1.1. Elaboración de tofú.
• 3.2. Leche de coco.
• 3.3. Leche de arroz.
• 3.4. Leche de Almendras.
• 4. ENSALADAS
• 5. LICUADOS
• 6. POSTRES
• 7. DESAYUNOS
• 8. REPOSTERÍA VEGETARIANA
• 8.1. Tartas.
• 8.2. Galletas.
• 8.3. Flanes.
• 9. GERMINADOS
• 9.1. Alfalfa.
• 9.2. Alverja.
• 9.3. Quinua.', 2, 25, 'Planes y Programas de Educacion Tecnica EPJA 2023 (RM 1040/2022)'),
  ('CEA', 'Gastronomía', 'Técnico Auxiliar', 2, 'SERVICIO DE COMEDOR ETIQUETA Y PROTOCOLO', '• 1. ETIQUETA SOCIAL
• 1.1. Normas básicas de educación y responsabilidad.
• 1.2. Puntualidad en el trabajo como en la vida social.
• 1.3. Puntualidad para el invitado como para el anfitrión.
• 2. IMAGEN PERSONAL
• 2.1. Cómo vestir para cada ocasión.
• 2.2. Cómo hablar y saludar.
• 2.3. Cómo presentarse a sí mismo.
• 2.4. Cuándo utilizar, la palabra tú o usted.
• 3. RELACIONES PÚBLICAS
• 3.1. Comunicación con las personas.
• 3.2. Comunicación verbal dentro y fuera de la empresa.
• 3.3. Comunicación oral, como hablar un público.
• 3.4. Comunicación gestual y mímica.
• 3.5. Comunicación escrita.
• 4. ETIQUETA EN LA MESA
• 4.1. El correcto uso de los cubiertos.
• 4.2. El correcto uso de la cristalería.
• 4.3. El correcto uso de las servilletas.
• 5. DOCUMENTOS DE SERVICIO
• 5.1. Comanda.
• 5.2. Control interno.
• 5.3. Hoja de traspaso.
• 5.4. Nota de remisión.
• 5.5. Nota de devolución.
• 5.6. Hoja recapitulativa de ventas.
• 5.7. Tabla de sueldo del personal de servicio por puntos.
• 5.8. Tabla de sueldo del personal de servicio por porcentaje.
• 6. MENÚ 6.1 El menú: Composición y elaboración del menú. 6.2 La carta: Clásica y moderna. 6.3 Tipos de menú.
• 7. PLANIFICACIÓN DE SALONES 7.1 Armado de salones. 7.2 Organización de horarios en salones.
• 8. CEREMONIAL ETIQUETA Y PROTOCOLO
• 8.1. La ceremonia, etiqueta y protocolo.
• 8.2. Características.
• 8.3. Reglas ceremoniales.', 3, 25, 'Planes y Programas de Educacion Tecnica EPJA 2023 (RM 1040/2022)'),
  ('CEA', 'Gastronomía', 'Técnico Auxiliar', 2, 'COCINA INTERNACIONAL BÁSICA', '• 1. COCINA SUD AMERICANA
• 1.1. Geografía y países componentes.
• 1.2. Recursos agrícolas y ganaderos.
• 1.3. Características de la gastronomía europea.
• 1.4. Platos representativos y comerciales.
• 2. COCINA CENTROAMERICANA
• 2.1. Geografía y países componentes.
• 2.2. Recursos agrícolas y ganaderos.
• 2.3. Características de la gastronomía europea.
• 2.4. Platos representativos y comerciales.', 4, 25, 'Planes y Programas de Educacion Tecnica EPJA 2023 (RM 1040/2022)'),
  ('CEA', 'Gastronomía', 'Técnico Auxiliar', 3, 'ORGANIZACIÓN Y GESTIÓN DE ALIMENTOS Y BEBIDAS', '• 1. ORGANIZACIÓN Y FUNCIONES DEL PERSONAL DEL RESTAURANTE (DE SALA)
• 1.1. Organigrama del área de restaurante (sala).
• 1.2. Funciones del personal del restaurante (sala).
• 1.2.1. Funciones del jefe de sala/ maitre.
• 1.2.2. Funciones del segundo maitre.
• 1.2.3. Funciones del feje de sector.
• 1.2.4. Funciones del jefe de rango.
• 1.2.5. Funciones del sumiller.
• 1.2.6. Funciones del camarero de mesa.
• 1.2.7. Funciones del camarero de barra.
• 1.2.8. Funciones del encargado de caja.
• 2. DOCUMENTOS DEL ÁREA DE RESTAURANTE (SALA).
• 2.1. Organización y funciones en cocina
• 2.1.1. Organigrama del área de cocina.
• 2.2. Funciones del personal del área de cocina.
• 2.2.1. Funciones del chef ejecutivo.
• 2.2.2. Funciones del chef operativo o de cocina.
• 2.2.3. Funciones del sous chef.
• 2.2.4. Funciones del chef de partida.
• 2.2.5. Funciones del garde manger.
• 2.2.6. Funciones del cocinero
• 2.2.7. Funciones del entremetier.
• 2.2.8. Funciones del poissonnier.
• 2.2.9. Funciones del rotisseur.
• 2.2.10. Funciones del sausier.
• 2.2.11. Funciones del ayudante de cocina.
• 2.2.12. Funciones del personal de limpieza.
• 2.3. Documentos del área de cocina.
• 3. ORGANIZACIÓN Y FUNCIONES EN BAR
• 3.1. Organigrama del área de bar.
• 3.2. Funciones del personal de bar
• 3.2.1. Funciones del jefe de bar o bar tender.
• 3.2.2. Funciones del ayudante de barra.
• 3.2.3. Funciones de los coperos.
• 3.3. Documentos del bar.
• 4. ORGANIZACIÓN Y FUNCIONES EN REPOSTERÍA Y PASTELERÍA
• 4.1. Organigrama de la repostería y pastelería.
• 4.2. Funciones del personal de repostería y pastelería.
• 4.2.1. Funciones del chef repostero o pastelero.
• 4.2.2. Funciones del patissier o pastelero.
• 4.2.3. Funciones del ayudante de pastelería.
• 5. ORGANIZACIÓN Y FUNCIONES EN PANADERÍA
• 5.1. Organigrama de la panadería.
• 5.2. Funciones del personal del área de panadería.
• 5.2.1. Funciones del jefe de producción.
• 5.2.2. Funciones del panadero.
• 5.2.3. Funciones del ayudante de panadería.
• 6. ORGANIZACIÓN Y FUNCIONES DEL PERSONAL DE ECONOMATO (COMPRAS Y ALMACENES)
• 6.1. Organigrama del área de economato.
• 6.2. Funciones del personal de economato.
• 6.3. Organización del área de economato y almacenes.
• 7. DOCUMENTACIÓN DE ÁREAS DE COMPRAS, ALMACENAMIENTO Y PRODUCCIÓN
• 7.1. Sistema de control de compras.
• 7.2. Registros de compras.
• 7.3. Registros de almacenamiento.
• 7.4. Registros de producción.', 1, 25, 'Planes y Programas de Educacion Tecnica EPJA 2023 (RM 1040/2022)'),
  ('CEA', 'Gastronomía', 'Técnico Medio I', 1, 'REPOSTERÍA, PASTELERÍA Y PANADERÍA II', '• 1. TÉCNICAS DE REPOSTERÍA
• 1.1. Almibares.
• 1.2. Elaboración.
• 2. MERENGUES
• 2.1. Elaboración.
• 3. NATILLAS
• 3.1. Elaboración.
• 4. GANACHE
• 4.1. Elaboración.
• 5. SALSAS Y COULIS
• 5.1. Elaboración.
• 6. PASTA CHOUX
• 6.1. Elaboración.
• 7. MASAS QUEBRADAS
• 7.1. Elaboración.
• 8. HOJALDRE
• 8.1. Elaboración.
• 9. MASAS BATIDAS LIVIANAS
• 9.1. Elaboración.
• 9.2. Derivados.
• 10. MASAS BATIDAS DE ESTRUCTURA CREMOSA
• 10.1. Elaboración.
• 10.2. Derivados.
• 11. MASAS PESADAS
• 11.1. Elaboración.
• 11.2. Derivados.
• 12. OTRAS MASAS BATIDAS
• 12.1. Elaboración.
• 12.2. Derivados.
• 13. OTRAS MASAS BATIDAS ESPECIALES
• 13.1. Elaboración.
• 13.2. Clasificación.
• 14. MERENGUES Y MASAS MERENGADAS
• 14.1. Origen e historia.
• 14.2. Clases de merengues (italiano, francés, asiático y suizo).
• 14.3. Tipos de masas merengadas.
• 15. PANADERÍA II
• 15.1. Origen de la panadería.
• 15.2. Materias primas.
• 15.2.1. Tipos y clasificación de harinas
• 15.2.2. Azúcar
• 15.2.3. Materias grasas
• 15.2.4. Lácteos 15.2.5.Leudantes
• 16. MASAS FERMENTADAS
• 16.1. Origen y técnicas.
• 16.2. Tipos de fermentos.
• 16.3. Clasificación de las masas fermentadas.
• 17. PIZZAS MASAS Y RELLENOS
• 17.1. Mozarela.
• 17.2. Hawaiana.
• 17.3. Napolitana.
• 17.4. Vegetariana.
• 17.5. Carnívora.
• 18. PANES REPRESENTATIVOS INTERNACIONALES
• 18.1. Origen, técnicas de proceso y preparación del pan de Estados Unidos.
• 18.2. Origen, técnicas de proceso y preparación del pan de Irlanda.
• 18.3. Origen, técnicas de proceso y preparación del pan de Italia.
• 18.4. Origen, técnicas de proceso y preparación del pan de Austria.
• 18.5. Origen, técnicas de proceso y preparación de Brasil.
• 18.6. Origen, técnicas de proceso y preparación del pan de Francia.
• 18.7. Origen, técnicas de proceso y preparación del pan de España.
• 18.8. Origen, técnicas de proceso y preparación del pan de Inglaterra.
• 18.9. Otras preparaciones.', 1, 25, 'Planes y Programas de Educacion Tecnica EPJA 2023 (RM 1040/2022)'),
  ('CEA', 'Gastronomía', 'Técnico Medio I', 1, 'GASTRONOMÍA NACIONAL II (OCCIDENTAL Y ORIENTAL)', '• 1. GASTRONOMÍA DEL DEPARTAMENTO DE LA PAZ
• 1.1. Geografía, recursos agrícolas y ganaderos.
• 1.2. Gastronomía de las provincias de La Paz.
• 1.3. Historia, origen, características y clasificación de sus platos típicos.
• 1.4. Platos representativos: ancestrales y comerciales.
• 1.5. Elaboración y preparación.
• 1.6. Visita a ferias provinciales.
• 2. GASTRONOMÍA DEL DEPARTAMENTO DE ORURO
• 2.1. Geografía, recursos agrícolas y ganaderos.
• 2.2. Gastronomía de las provincias de Oruro.
• 2.3. Historia, origen, características y clasificación de sus platos típicos.
• 2.4. Platos representativos: ancestrales y comerciales.
• 2.5. Elaboración y preparación.
• 2.6. Visita a ferias provinciales
• 3. GASTRONOMÍA DEL DEPARTAMENTO DE POTOSÍ
• 3.1. Geografía, recursos agrícolas y ganaderos.
• 3.2. Gastronomía de las provincias de Potosí.
• 3.3. Historia, origen, características y clasificación de sus platos típicos.
• 3.4. Platos representativos: ancestrales y comerciales.
• 3.5. Elaboración y preparación.
• 3.6. Visita a ferias provinciales.
• 4. TRABAJO DE CAMPO
• 4.1. Visita a centros gastronómicos.
• 4.2. Participación en eventos gastronómicos del departamento.
• 4.3. Práctica de cultivo de hierbas y hortalizas.
• 5. SANTA CRUZ
• 5.1. Geografía, recursos agrícolas y ganaderos.
• 5.2. Gastronomía de las provincias de Santa Cruz.
• 5.3. Historia, origen, características y clasificación de sus platos típicos.
• 5.4. Platos representativos: ancestrales y comerciales.
• 5.5. Elaboración y preparación.
• 5.6. Visita a ferias provinciales.
• 6. BENI
• 6.1. Geografía, recursos agrícolas y ganaderos.
• 6.2. Gastronomía de las provincias de Beni: zona de los llanos y amazonia.
• 6.3. Historia, origen, características y clasificación de sus platos típicos.
• 6.4. Platos representativos: ancestrales y comerciales.
• 6.5. Elaboración y preparación.
• 6.6. Visita a ferias provinciales.
• 7. PANDO
• 7.1. Geografía, recursos agrícolas y ganaderos.
• 7.2. Gastronomía de las provincias de Pando: zona de los llanos y amazonia.
• 7.3. Historia, origen, características y clasificación de sus platos típicos.
• 7.4. Platos representativos: ancestrales y comerciales.
• 7.5. Elaboración y preparación.
• 7.6. Visita a ferias provinciales.
• 8. TRABAJO DE CAMPO
• 8.1. Visita a centros gastronómicos.
• 8.2. Participación en eventos gastronómicos del departamento.
• 8.3. Revalorización de platos de antaño de Bolivia.', 2, 25, 'Planes y Programas de Educacion Tecnica EPJA 2023 (RM 1040/2022)'),
  ('CEA', 'Gastronomía', 'Técnico Medio I', 2, 'BAR Y COCTELERÍA', '• 1. INTRODUCCIÓN A BAR Y COCTELERIA
• 1.1. Origen.
• 1.2. Clasificación y generalización.
• 1.3. Bar familiar.
• 1.4. Bar profesional.
• 2. TIPOS DE BAR Y SERVICIOS QUE OFRECEN
• 2.1. Utensilios, su uso y cuidado.
• 2.2. La coctelera o shaker.
• 2.3. Usos de la coctelera.
• 2.4. Cristalería en el bar copas, vasos y otros.
• 3. EQUIPOS, SU UBICACIÓN Y MANTENIMIENTO
• 3.1. Mobiliario del bar.
• 3.2. Bebidas aperitivas y alcoholes o aguardientes.
• 3.3. Aperitivas.
• 3.4. Licores.
• 3.5. Aguardientes.
• 3.6. Licores y bebidas típicas regionales.
• 4. EL BARTENDER PERFIL Y CARACTERÍSTICAS
• 4.1. El trabajo del bar tender.
• 4.2. El perfil del bar tender.
• 5. EL CÓCTEL PROPIEDADES, TIPOS Y CLASIFICACIÓN
• 5.1. Origen.
• 5.2. Propiedades de los cocteles.
• 5.3. Cocteles aperitivos.
• 5.4. Cocteles refrescantes.
• 5.5. Cocteles digestivos.
• 5.6. Cocteles nutritivos.', 3, 25, 'Planes y Programas de Educacion Tecnica EPJA 2023 (RM 1040/2022)'),
  ('CEA', 'Gastronomía', 'Técnico Medio I', 2, 'EMPRENDIMIENTO PRODUCTIVO', '• 1. MERCADO Y GENERACIÓN DE IDEAS
• 1.1. Viabilidad del producto.
• 1.2. Generación de idea.
• 2. ESTUDIO DE MERCADO
• 2.1. Planificación.
• 2.2. Muestreo.
• 2.3. Trabajo de campo.
• 2.4. Análisis y tabulación de resultados.
• 3. COSTOS Y PRESUPUESTOS
• 3.1. Identificación de costos fijos.
• 3.2. Identificación de costos variables.
• 3.3. Determinación de punto de equilibrio.
• 3.4. Análisis costo y beneficio.
• 4. EDUCACIÓN EMPRENDEDORA
• 4.1. Idea de negocios.
• 4.2. El espíritu emprendedor.
• 4.3. Emprendimiento.
• 4.4. Emprendimiento en Bolivia.
• 5. PYME Y GESTIÓN DE NEGOCIOS.
• 6. ESTRUCTURA DE PLAN DE NEGOCIOS.', 4, 25, 'Planes y Programas de Educacion Tecnica EPJA 2023 (RM 1040/2022)'),
  ('CEA', 'Gastronomía', 'Técnico Medio II', 1, 'COCINA INTERNACIONAL II', '• 1. COCINA EUROPEA Y MEDITARRANEA
• 1.1. Geografía y países componentes.
• 1.2. Recursos agrícolas y ganaderos.
• 1.3. Características de la gastronomía europea.
• 1.4. Platos representativos y comerciales
• 2. GASTRONOMÍA FRANCESA
• 2.1. Geografía y países componentes.
• 2.2. Recursos agrícolas y ganaderos.
• 2.3. Características de la gastronomía francesa y su clasificación por regiones.
• 2.4. Origen e historia de los platos típicos.
• 2.5. Platos representativos.
• 3. GASTRONOMÍA ITALIANA
• 3.1. Geografía y países componentes.
• 3.2. Recursos agrícolas y ganaderos.
• 3.3. Características de la gastronomía italiana y su clasificación por regiones.
• 3.4. Origen e historia de los platos típicos.
• 3.5. Platos representativos.
• 4. GASTRONOMÍA ESPAÑOLA
• 4.1. Geografía y países componentes.
• 4.2. Recursos agrícolas y ganaderos.
• 4.3. Características de la gastronomía española y su clasificación por regiones.
• 4.4. Origen e historia de los platos típicos
• 4.5. Platos representativos.
• 5. COCINA ASIÁTICA
• 5.1. Geografía y países componentes.
• 5.2. Características de la gastronomía europea.
• 5.3. Platos representativos y comerciales.
• 6. GASTRONOMÍA MEDITERRANEA
• 6.1. Geografía y países componentes.
• 6.2. Recursos agrícolas y ganaderos.
• 6.3. Características de la gastronomía Mediterránea y su clasificación por.
• 7. REGIONES
• 7.1. Origen e historia de los platos típicos
• 7.2. Platos representativos y comerciales
• 8. GASTRONOMÍA DE OTRAS COCINAS EUROPEAS
• 8.1. Gastronomía de Alemania, Irlanda, Portugal, Suiza y Países bajos.
• 8.2. Características de la gastronomía.
• 8.3. Platos representativos.
• 9. COCINA LATINO AMERICANA
• 9.1. Geografía y países componentes.
• 9.2. Recursos agrícolas y ganaderos.
• 9.3. Características de la gastronomía, latinoamericana.
• 9.4. Platos representativos y comerciales.
• 10. COCINA CENTROAMERICANA
• 10.1. Geografía y países componentes.
• 10.2. Recursos agrícolas y ganaderos.
• 10.3. Características de la gastronomía americana.
• 10.4. Platos representativos y comerciales.', 1, 25, 'Planes y Programas de Educacion Tecnica EPJA 2023 (RM 1040/2022)'),
  ('CEA', 'Gastronomía', 'Técnico Medio II', 1, 'CHOCOLATERÍA Y DECORADO DE TORTAS - POSTRES', '• 1. PREPARACIÓN DE BAÑOS Y COBERTURAS
• 1.1. Uso de espátulas, peinetas y otros.
• 1.2. Técnicas de decoración básica.
• 2. USO DE CREMAS
• 2.1. Uso de Jaleas.
• 2.2. Manejo de chocolate.
• 2.3. Decoración con uso de mangas y boquillas y otros.
• 3. POSTRES
• 3.1. Flanes.
• 4. MOUSSES Y BABAROAS
• 4.1. Papaya.
• 4.2. Moka.
• 4.3. Mango.
• 4.4. Chocolate.
• 4.5. Frutilla.
• 4.6. Babaroa de Coco al Ron.
• 4.7. Babaroa de Durazno.
• 4.8. Babaroa bicolor.
• 4.9. Suspiro Limeño.
• 5. GELATINAS
• 5.1. Yogurt.
• 5.2. Arlequín.
• 5.3. Áspic de frutas.
• 5.4. Gelatina de Tres Leches.
• 5.5. Gelatina de coco.
• 5.6. Gelatina artística.
• 6. HELADOS Y TORTAS HELADA
• 6.1. Helado de fruta.
• 6.2. Helado de especies.
• 6.3. Torta Helada de Café.
• 6.4. Charlotte.
• 6.5. Tiramisú.
• 6.6. Bomba helada.
• 7. TARTAS
• 7.1. Tarta de frutilla.
• 7.2. Tarta de Yogurt.
• 7.3. Tarta de pinna.
• 7.4. Chesse cake Oreo.
• 7.5. Chesse cake de frutilla
• 7.6. Chesse cake de Maracuyá.
• 8. RELLENOS BAÑOS Y CUBIERTAS BÁSICOS
• 8.1. Dulces de frutas.
• 8.2. Mermeladas
• 8.3. Crema pastelera y otros.
• 8.4. Crema de Leche.
• 8.5. Combinación de cremas vegetales, animales.
• 8.6. Jaleas.
• 8.7. Cobertura de chocolate.
• 8.8. Ganash y otros.
• 8.9. Queso crema.
• 8.10. Crema y praliné
• 8.11. Crema Moka.
• 8.12. Cubierta Espejo.
• 8.13. Cubierta de Chocolate.
• 8.14. Cubierta Fondant clásico.
• 8.15. Baño de Gelatina y otros.
• 9. DECORACIÓN DE TORTAS
• 9.1. La decoración, insumos y materiales.
• 9.2. Uso de mangas y boquillas.
• 9.3. Líneas horizontales.
• 9.4. Bordes laterales
• 9.5. Decoraciones en glasé.
• 9.6. Flores.
• 9.7. Hojas.
• 9.8. Muñecas.
• 9.9. Figuras variadas.
• 9.10. Decoraciones con pasta goma.', 2, 25, 'Planes y Programas de Educacion Tecnica EPJA 2023 (RM 1040/2022)'),
  ('CEA', 'Gastronomía', 'Técnico Medio II', 2, 'GARNISH', '• 1. EL GARNISH
• 1.1. El arte del Mukimono (Garnish).
• 1.2. Historia del Ikebana y su influencia en el Mukimono.
• 2. DIBUJO TÉCNICO Y PERSPECTIVAS
• 2.1. Herramientas de garnish.
• 2.2. Alto y bajo relieve.
• 2.3. Superficies cóncavas y convexas
• 2.4. Perspectivas en vista 3D.
• 2.5. Conservación de tallados.
• 3. GARNISH COMESTIBLE
• 3.1. Decoración con hortalizas, frutas y otros.
• 3.2. Armado de figuras y diseños.
• 3.3. Conservación de tallados.
• 4. TALLADO EN VEGETALES Y CARVING FRUIT
• 4.1. Técnicas básicas en el tallado.
• 4.2. Tallado de frutas y vegetales respetando el diseño.
• 4.3. Montado
• 4.4. Conservación de tallados.
• 5. ESCULTURA EN MANTEQUILLA
• 5.1. Herramientas para el tallado en mantequilla.
• 5.2. Utensilios que se emplea en el tallado.
• 5.3. Conservación de la escultura
• 6. ESCULTURA EN CHOCOLATE
• 6.1. Técnicas básicas en chocolate.
• 6.2. Herramientas para el tallado en chocolate.
• 6.3. Tallado de chocolate respetando el diseño.
• 6.4. Montado.
• 6.5. Conservación de la escultura.
• 7. MONTAJE DECORATIVOS Y CENTROS DE MESA
• 7.1. Presentación y exposición.
• 7.2. Conocer el lugar de presentación para realizar el montaje.
• 7.3. Cuidar el transporte para el traslado de los tallados.', 3, 25, 'Planes y Programas de Educacion Tecnica EPJA 2023 (RM 1040/2022)'),
  ('CEA', 'Gastronomía', 'Técnico Medio II', 2, 'INFORMÁTICA APLICADA A LA GASTRONOMÍA', '• 1. OFIMÁTICA APLICADA
• 1.1. Procesadores de texto.
• 1.2. Formatos de menús.
• 1.3. Formatos de comandas.
• 2. MICROSOFF EXCEL APLICADO A LA GASTRONOMÍA
• 2.1. Fórmulas.
• 2.2. Elementos de una formula.
• 2.3. Operadores aritméticos
• 2.4. Prioridad de los operadores.
• 2.5. Fórmulas con funciones.
• 2.6. Elaboración de ingredientes y cantidades con Excel.
• 2.7. Elaboración de los gastos por mes con Excel.
• 2.8. Otros documentos con Excel.
• 3. GRÁFICOS E IMÁGENES EN LA ELABORACIÓN DE MENÚS
• 3.1. Edición de gráficos utilizando aplicaciones.
• 3.1.1. Publisher.
• 3.1.2. Paint.
• 3.1.3. Corel Draw.
• 3.1.4. Photoshop
• 3.1.5. Otros
• 4. FORMATO Y VISTA E IMPRESIÓN DE UNA PUBLICACIÓN
• 4.1. Formato y estilo de una publicación.
• 4.1.1. Márgenes Orientación Tamaño.
• 4.1.2. Encabezado y pie de página.
• 4.1.3. Bordes.
• 4.1.4. Modificación de bordes.
• 5. USO DE APLICACIONES AUDIO VISUALES Y DE EDICIÓN
• 5.1. Edición de fotografías e imágenes.
• 5.2. Edición de videos.
• 6. USO DE PLATAFORMAS VIRTUALES
• 6.1. Herramientas de almacenamiento en la nube.
• 6.2. Herramientas de mensajería.
• 6.3. Herramientas de trabajo colaborativo.
• 6.4. Herramientas para video conferencias.', 4, 25, 'Planes y Programas de Educacion Tecnica EPJA 2023 (RM 1040/2022)'),
  ('CEA', 'Gastronomía', 'Técnico Medio II', 3, 'MODALIDADES DE GRADUACIÓN', '', 1, 25, 'Planes y Programas de Educacion Tecnica EPJA 2023 (RM 1040/2022)'),
  ('CEA', 'Mecánica Automotriz', 'Técnico Básico', 1, 'SEGURIDAD OCUPACIONAL Y MEDIO AMBIENTE', '• 1. INTRODUCCIÓN Y NORMAS NB - OHSA 18001
• 1.1. Definición y generalidades.
• 1.2. Higiene industrial.
• 1.3. Seguridad Industrial.
• 1.4. Características.
• 1.5. Finalidad.
• 2. EPP’S (EQUIPOS DE PROTECCIÓN PERSONAL)
• 2.1. Características y tipos.
• 2.2. Áreas de empleo.
• 2.3. EPP’s
• 2.3.1. Protectores visuales.
• 2.3.2. Protectores auditivos.
• 2.3.3. Protectores faciales.
• 2.3.4. Protectores de cabeza.
• 2.3.5. Protectores de extremidades superiores.
• 2.3.6. Protectores de extremidades inferiores.
• 2.3.7. Otros tipos de protección.
• 3. ÍCONOS DE SEGURIDAD INDUSTRIAL
• 3.1. Íconos de señales de información.
• 3.2. Íconos de señales de prohibición.
• 3.3. Íconos de señales de prevención.
• 3.4. Íconos de señales de salvamento.
• 3.5. Íconos de señales especiales radiactivos etc.
• 4. PRIMEROS AUXILIOS
• 4.1. Principios básicos y normas de actuación en primeros auxilios.
• 4.2. Reconocimiento de signos vitales y reanimación.
• 4.3. Obstrucción de la vía aérea.
• 4.4. Métodos de traslado y hemorragias.
• 4.5. Lesiones en partes blandas, heridas y contusiones.
• 4.6. Lesiones traumatológicas y quemaduras.
• 4.7. Lesiones térmicas, eléctricas, oculares.
• 4.8. Intoxicación.
• 4.9. Material y locales de primeros auxilios.', 1, 25, 'Planes y Programas de Educacion Tecnica EPJA 2023 (RM 1040/2022)'),
  ('CEA', 'Mecánica Automotriz', 'Técnico Básico', 1, 'METROLOGÍA AUTOMOTRIZ', '• 1. FUNDAMENTOS DE LA METROLOGÍA
• 1.1. Definiciones e introducción.
• 1.2. Tipos de metrología.
• 1.2.1. Aspectos de la ley 1333.
• 1.3. Medidas, mediciones y técnicas para medir.
• 2. SISTEMAS DE UNIDADES
• 2.1. Definición y clasificación de unidades.
• 2.2. Sistemas de unidades.
• 2.3. Tabla de equivalencias y conversiones.
• 3. INSTRUMENTOS DE MEDICIÓN Y COMPROBACIÓN (NOMENCLATURA, CLASIFICACIÓN, TIPOS, MANEJO E INTERPRETACIÓN)
• 3.1. Definición de precisión, exactitud y errores de medición.
• 3.2. Calibrador vernier.
• 3.3. Tornillo micrómetro.
• 3.4. Reloj comparador y alesómetro
• 3.5. Calibrador de láminas.
• 3.6. Plastigage Hilo plástico de tolerancias
• 3.7. Tacómetro.
• 3.8. Manómetros.
• 3.9. Compresímetro
• 3.10. Vacuómetro.
• 3.11. Multitester.
• 3.12. Otros instrumentos.
• 4. MÁQUINAS Y HERRAMIENTAS
• 4.1. Definición de taller de ajuste; áreas de trabajo.
• 4.2. Clasificación y características.
• 4.3. Herramientas manuales.
• 4.4. Herramientas eléctricas.
• 4.5. Maquinas automotrices.
• 4.6. La prensa Descripción, características, clasificación y usos.', 2, 25, 'Planes y Programas de Educacion Tecnica EPJA 2023 (RM 1040/2022)'),
  ('CEA', 'Mecánica Automotriz', 'Técnico Básico', 2, 'MOTORES A GASOLINA I', '• 1. EL AUTÓMOVIL
• 1.1. Definición y generalidades.
• 1.2. Desarrollo y evolución.
• 1.3. Partes componentes.
• 1.4. Clasificación.
• 2. EL MOTOR
• 2.1. Función y definición.
• 2.2. Constitución y principios de funcionamiento.
• 2.3. Ciclo de funcionamiento.
• 2.4. Motor de dos tiempos.
• 2.5. Motor de cuatro tiempos.
• 2.6. Clasificación de motores.
• 2.7. Diagramas de trabajo y de mando (teórico y práctico).
• 3. COMPONENTES DEL MOTOR
• 3.1. Bloque de cilindros.
• 3.1.1. Características y clasificación.
• 3.1.2. Cilindros y clases.
• 3.1.3. Averías y y mantenimiento.
• 3.1.4. Cigüeñal, émbolo y biela.
• 3.1.5. Cigüeñal, constitución y partes.
• 3.1.6. Émbolo, anillas, constitución y partes.
• 3.1.7. Biela, constitución y partes.
• 3.1.8. Cojinetes, función y clasificación.
• 3.1.9. Volante de inercia.
• 3.1.10. Amortiguadores de vibraciones.
• 3.1.11. Averías y mantenimiento.
• 3.2. La culata.
• 3.2.1. Función e importancia.
• 3.2.2. Partes componentes.
• 3.2.3. Juntas de culatas.
• 3.2.4. Cámaras de combustión.
• 3.2.5. Colectores de admisión y escape.
• 3.2.6. Averías y mantenimiento
• 3.2.7. Árbol de levas.
• 3.2.8. Botadores.
• 3.2.9. Varillas de empuje.
• 3.2.10. Balancines.
• 3.2.11. Válvulas, resortes, platos y seguros.
• 3.2.12. Asientos de válvula.
• 3.2.13. Guiadores de válvula.
• 3.3. Tapa de Carter.
• 3.3.1. Función e importancia.
• 3.3.2. Material de construcción.
• 3.3.3. Averías y cuidados.', 3, 25, 'Planes y Programas de Educacion Tecnica EPJA 2023 (RM 1040/2022)'),
  ('CEA', 'Mecánica Automotriz', 'Técnico Básico', 2, 'MOTORES A GASOLINA II', '• 1. SISTEMA DE DISTRIBUCIÓN
• 1.1. Clasificación y tipos.
• 1.2. Componentes y sus partes.
• 1.3. Comprobación y diagnóstico.
• 2. SISTEMA DE LUBRICACIÓN
• 2.1. Clasificación y tipos.
• 2.2. Componentes y sus partes.
• 2.3. Comprobación y diagnóstico.
• 3. SISTEMA DE REFRIGERACIÓN
• 3.1. Clasificación y tipos.
• 3.2. Componentes y sus partes.
• 3.3. Comprobación y diagnóstico.
• 4. SISTEMA DE ALIMENTACIÓN
• 4.1. Clasificación y tipos.
• 4.2. Componentes y sus partes.
• 4.3. Comprobación y diagnóstico.
• 5. SISTEMA DE ENCENDIDO
• 5.1. Clasificación y tipos.
• 5.2. Componentes y sus partes.
• 5.3. Comprobación y diagnóstico.
• 6. SISTEMA DE ESCAPE CLASIFICACIÓN Y TIPOS
• 6.1. Clasificación y tipos.
• 6.2. Componentes y sus partes.
• 6.3. Comprobación y diagnóstico.', 4, 25, 'Planes y Programas de Educacion Tecnica EPJA 2023 (RM 1040/2022)'),
  ('CEA', 'Mecánica Automotriz', 'Técnico Básico', 3, 'MÓDULO EMERGENTE', '• 1. MECÁNICA DE MOTOS
• 2. DIBUJO ASISTIDO POR COMPUTADORA (CAD)
• 3. SOLDADURA
• 4. TRANSMISIONES II
• 5. ENERGÍAS ALTERNATIVAS
• 6. INGLÉS TÉCNICO
• 7. OTROS', 1, 25, 'Planes y Programas de Educacion Tecnica EPJA 2023 (RM 1040/2022)'),
  ('CEA', 'Mecánica Automotriz', 'Técnico Auxiliar', 1, 'MATEMÁTICA AUTOMOTRIZ', '• 1. UNIDADES EN LA TÉCNICA
• 1.1. Unidades “SI”, longitud, superficie, Volumen, pulgadas.
• 1.2. Unidad de tiempo y unidad de ángulo.
• 1.3. Masa, fuerza, peso, presión y trabajo.
• 2. CÁLCULO DE LONGITUDES
• 2.1. Escalas, división de longitudes.
• 2.2. Longitudes extendidas.
• 2.3. Longitudes de muelles.
• 3. CÁLCULO DE SUPERFICIES
• 3.1. Superficies rectangulares.
• 3.2. Superficies redondas.
• 3.3. Superficies compuestas.
• 4. CÁLCULO DE VOLUMEN
• 4.1. Cuerpos de espesor uniforme, cuerpos puntiagudos.
• 4.2. Cuerpos truncados, cuerpos esféricos, cuerpos anulares.
• 4.3. Cuerpos compuestos.
• 5. OPERACIONES ALGEBRAICAS
• 5.1. Reglas fundamentales de las operaciones algebraicas.
• 5.2. Transposición de fórmulas.
• 6. CÁLCULO EN EL MOTOR.
• 6.1. Cálculo de la cilindrada.
• 6.2. Cálculo de la cámara de compresión.
• 6.3. Cálculo de la compresión y par motor.
• 6.4. Cálculo de potencia.
• 6.5. Cálculo térmico.
• 6.6. Consumo.
• 6.7. Consumo de combustible.
• 6.8. Poder calorífico.', 1, 25, 'Planes y Programas de Educacion Tecnica EPJA 2023 (RM 1040/2022)'),
  ('CEA', 'Mecánica Automotriz', 'Técnico Auxiliar', 1, 'ELECTRICIDAD AUTOMOTRIZ I', '• 1. FUNDAMENTOS DE ELECTRICIDAD
• 1.1. Composición de las substancias.
• 1.2. Electrones libres.
• 1.3. Definición de electricidad
• 1.4. Electricidad estática y electricidad dinámica.
• 1.5. Corriente eléctrica.
• 1.6. Acciones causadas por la corriente eléctrica.
• 1.7. Aislantes, conductores y semiconductores.
• 1.8. Cables conductores.
• 1.9. Tabla del número y sección de los conductores según la intensidad.
• 1.10. Empalme y unión soldada de cables conductores.
• 1.11. Los fusibles, tipos.
• 2. MAGNITUDES ELÉCTRICAS E INSTRUMENTOS DE MEDICIÓN
• 2.1. Amperaje, unidades de medida y sub múltiplos.
• 2.2. Voltaje, unidades de medida y sub múltiplos.
• 2.3. Resistencia eléctrica unidades de medida y sub múltiplos.
• 2.4. Ley de Ohm.
• 2.5. Ley de Coulombio.
• 2.6. Ley de Kirchoff.
• 2.7. Ley de Potencia eléctrica.
• 2.8. Uso del multímetro analógico y digital.
• 3. TEORÍA BÁSICA DE CIRCUITOS ELÉCTRICOS
• 3.1. Definición de circuito eléctrico.
• 3.2. Carga y consumidores.
• 3.3. Caída de tensión o voltaje.
• 3.4. Circuitos eléctricos automotrices.
• 3.5. Cargas conectadas en serie, prácticas en laboratorio.
• 3.6. Cargas conectadas en paralelo, prácticas en laboratorio.
• 3.7. Conexiones mixtas de cargas o consumidores, prácticas en laboratorio.
• 3.8. Potencia eléctrica y trabajo.
• 4. APLICACIONES DE LA CORRIENTE ELÉCTRICA
• 4.1. Acción generadora de calor de la corriente eléctrica.
• 4.2. Acción magnética de la corriente eléctrica.
• 4.2.1. Naturaleza del magnetismo.
• 4.2.2. Corriente eléctrica y magnetismo.
• 4.2.3. Regla de ampere del tornillo de rosca derecha.
• 4.2.4. Fuerza electromagnética.
• 4.2.5. Regla de Fleming de la mano derecha.
• 4.2.6. Inductancia.
• 4.2.7. Prácticas con bobinas.
• 4.2.8. Práctica con solenoides electromagnéticos.
• 4.2.9. Práctica con motores eléctricos.
• 4.3. Acción química de la corriente eléctrica.
• 5. BATERÍA DE AUTOMÓVIL
• 5.1. Definición de batería.
• 5.2. Partes de la batería.
• 5.3. Construcción de la batería de automóvil.
• 5.4. Tipos de baterías utilizados en móviles.
• 5.4.1. Batería de celdas húmedas.
• 5.4.2. Batería de calcio.
• 5.4.3. Batería VRLA.
• 5.4.4. Batería de ion de litio.
• 5.4.5. Batería de ciclo profundo.
• 5.5. Funcionamiento de la batería.
• 5.6. Probador de batería.
• 5.7. Densímetro.
• 5.8. Mantenimiento de la bateria.', 2, 25, 'Planes y Programas de Educacion Tecnica EPJA 2023 (RM 1040/2022)'),
  ('CEA', 'Mecánica Automotriz', 'Técnico Auxiliar', 2, 'INYECCIÓN A GASOLINA Y GNV', '• 1. INTRODUCCIÓN A LA INYECCIÓN DE GASOLINA
• 1.1. Evolución de la inyección a gasolina.
• 1.2. Ventajas de la inyección a gasolina.
• 1.3. Clasificación.
• 1.4. Cuidados y precauciones de un sistema de inyección a gasolina.
• 2. SISTEMA DE INDUCCIÓN DE AIRE
• 2.1. Filtro de aire.
• 2.2. Sensor de temperatura de aire.
• 2.3. L-Jetronic; D-Jetronic.
• 2.4. Control de ralenti
• 2.5. Válvula de distribuidor de aire adicional.
• 3. SISTEMA DE ALIMENTACIÓN
• 3.1. Depósito de combustible.
• 3.2. Bombas de combustible.
• 3.3. Filtros de combustible.
• 3.4. Inyector de arranque en frío.
• 3.5. Inyectores de trabajo constante.
• 3.6. Regulador de presión.
• 3.7. Amortiguador de pulsaciones.
• 4. SISTEMA DE CONTROL ELECTRÓNICO
• 4.1. Unidad de control electrónico.
• 4.2. Sensores.
• 4.3. Acuadores.
• 4.4. Diagnóstico.
• 5. SISTEMAS DE ALIMENTACIÓN DE GAS NATURAL PARA USO VEHICULAR
• 5.1. Generalidades.
• 5.2. Clasificación.
• 5.3. Características del gas natural.
• 5.4. Utilización en motores de combustión interna.
• 5.5. Características de uso.
• 5.6. Funcionamiento del sistema en carburadores y sistemas de inyección.
• 5.7. Componentes del sistema GNV.', 3, 25, 'Planes y Programas de Educacion Tecnica EPJA 2023 (RM 1040/2022)'),
  ('CEA', 'Mecánica Automotriz', 'Técnico Auxiliar', 2, 'REPARACIÓN DE MOTORES', '• 1. COMPROBACIÓN DEL DESGASTE Y AVERÍAS DEL MOTOR
• 1.1. Características de los motores gastados.
• 1.2. Medición de la compresión, diagnóstico de consumo de aceite.
• 1.3. Diagnóstico con analizador de gases.
• 2. VERIFICACIÓN Y REPARACIÓN DEL BLOQUE DE CILINDROS
• 2.1. Definición.
• 2.2. Tolerancias.
• 2.3. Normas de sobremedidas.
• 2.4. Verificación de cilindros.
• 2.5. Verificación y reparación del tren alternativo (eje cigüeñal, biela, pistones).
• 3. VERIFICACIÓN Y REPARACIÓN DE CULATAS
• 3.1. Definición.
• 3.2. Tolerancias.
• 3.3. Verificación y reparación de válvulas, asientos y guías de válvulas.
• 3.4. Verificación y reparación del árbol de levas.
• 4. REEMPLAZO Y ARMADO DE PIEZAS DEL MOTOR
• 4.1. Utilización de instrumentos de medidas.
• 4.2. Reemplazo de piezas fijas y móviles del motor.
• 4.3. Montaje de piezas fijas y móvles del motor.
• 4.4. Cigüeñal, biela, émbolos y aros.
• 4.5. Culata y válvulas.
• 4.6. Ensamblado y torques.
• 5. SINCRONIZACIÓN DE LA DISTRIBUCIÓN.
• 6. REGULACIÓN DE VÁLVULAS
• 7. PUESTA A PUNTO DE IGNICIÓN Y VERIFICACIONES FINALES', 4, 25, 'Planes y Programas de Educacion Tecnica EPJA 2023 (RM 1040/2022)'),
  ('CEA', 'Mecánica Automotriz', 'Técnico Auxiliar', 3, 'DESARROLLO DE LA CREATIVIDAD Y MIRADA EMPRESARIAL', '• 1. EMPRENDIMIENTO
• 1.1. Idea y estrategia de un emprendimiento “el qué”.
• 1.2. Plan estratégico del emprendimiento “el como”.
• 1.3. El equipo ganador del emprendimiento “con quién”.
• 1.4. Financiamiento y generación de recursos “con qué”.
• 2. LA EMPRESA Y SUS OBLIGACIONES
• 2.1. Fundamentos de una empresa.
• 2.2. Registro de comercio.
• 2.3. Impuestos tributarios.
• 3. PLAN DE NEGOCIO
• 3.1. Observación de la demanda y oferta del mercado laboral.
• 3.2. Recopilación de datos del parque automotor.
• 3.3. Estadística de centros de mantenimiento automotor.', 1, 25, 'Planes y Programas de Educacion Tecnica EPJA 2023 (RM 1040/2022)'),
  ('CEA', 'Mecánica Automotriz', 'Técnico Medio I', 1, 'FÍSICA-QUÍMICA AUTOMOTRIZ', '• 1. INTRODUCCIÓN A LA MECÁNICA DE FLUIDOS
• 1.1. Definición e importancia de la hidrostática.
• 1.2. Definiciones, fórmulas y unidades relacionadas a la densidad, peso específico.
• 1.3. Definiciones fórmulas y unidades relacionadas a la presión.
• 1.4. Principio de Pascal y sus aplicaciones (la prensa hidráulica).
• 1.5. Empuje y principio de Arquímedes.
• 2. HIDRODINÁMICA
• 2.1. Definiciones, fórmulas y unidades relacionadas al flujo y caudal.
• 2.2. Ecuaciones de continuidad de Bernoulli, Torricelli y sus aplicaciones.
• 3. CALORIMETRÍA
• 3.1. Definiciones e introducción.
• 3.2. Calor específico.
• 3.3. Mediciones de calor.
• 3.4. Principio fundamental de la calorimetría.
• 3.5. Equivalente mecánico de calor.
• 3.6. Propagación de calor.
• 3.7. Cambios de estado.
• 3.8. Calor latente de combustión, emisiones industriales.
• 4. TERMOMETRÍA
• 4.1. Definiciones e introducción.
• 4.2. Temperaturas y energías.
• 4.3. Escalas y mediciones de temperatura.
• 4.4. Dilatación de los cuerpos.
• 4.5. Variación de la densidad en función a la temperatura.
• 4.6. Relaciones entre los coeficientes de dilatación.
• 5. QUÍMICA
• 5.1. Química orgánica
• 5.2. Propiedades.
• 5.3. Compuestos orgánicos.
• 5.4. Isomería.
• 5.5. Síntesis orgánica.
• 5.6. Funciones químicas.
• 5.7. Alcanos, alquenos, alquinos, ácidos, aldehídos, cetonas y funciones nitrogenadas.
• 5.8. Petróleo, estado natural, propiedades, derivados del petróleo.
• 5.9. Gases tóxicos gas: CH4,CFC5, sus efectos en el medio ambiente.
• 6. HIDROCARBUROS
• 6.1. Introducción.
• 6.2. Alcanos y ciclo alcanos: nomenclatura.
• 6.3. Alcohol, éteres, ácidos orgánicos, aldehídos, cetonas, hidrocarburos. Nitrogenados: nomenclatura y derivados.
• 6.4. Ventajas y desventajas de los hidrocarburos dentro el marco medioambiental.
• 7. PETRÓLEO
• 7.1. Estado natural.
• 7.2. Propiedades.
• 7.3. Destilación del petróleo.
• 7.4. Ventajas y desventajas del petróleo.
• 7.5. Energía – Industria.
• 8. PLÁSTICOS
• 8.1. Clasificación.
• 8.2. Materiales termoplásticos.
• 8.3. Materiales termofraguantes.
• 8.4. Plásticos de celulosa.
• 8.5. Plásticos de caseína.
• 8.6. Plásticos de urea.
• 8.7. Plásticos de fenol-formaldehido.
• 8.8. Resinas Clasificación.
• 8.9. Resinas acrílicas.
• 8.10. Polietileno y poli estireno.
• 8.11. Reciclaje de plásticos.
• 8.12. Rehuso de los plásticos.', 1, 25, 'Planes y Programas de Educacion Tecnica EPJA 2023 (RM 1040/2022)'),
  ('CEA', 'Mecánica Automotriz', 'Técnico Medio I', 1, 'ELECTRICIDAD AUTOMOTRIZ II', '• 1. SISTEMA DE ARRANQUE
• 1.1. Función del sistema de arranque.
• 1.2. Circuitos de arranque.
• 1.3. Principio de funcionamiento del motor eléctrico de corriente contínua.
• 1.4. Constitución del motor de arranque. Descripción de partes.
• 1.5. Funcionamiento.
• 1.6. Montaje y desmontaje.
• 1.7. Pruebas en vacío.
• 1.8. Pruebas internas.
• 1.9. Mecanismos de transmisión
• 1.9.1. Por rueda libre.
• 1.9.2. Por pieza polar deslizante.
• 1.9.3. Otros tipos.
• 1.10. Sistemas de conexión de Campos Serie–Paralelo.
• 1.11. Relevadores.
• 1.12. Solenoide. Constitución.
• 1.13. Medición de la corriente de arranque.
• 1.14. Medición de corriente en los arrollamientos de atracción y retención.
• 1.15. Mantenimiento.
• 1.16. Cuadro de diagnóstico de averías y soluciones.
• 1.17. Circuitos de arranque en vehículos con transmisión automática.
• 2. SISTEMAS DE CARGA
• 2.1. El alternador.
• 2.2. Principio de generación de corriente.
• 2.3. Corriente alterna monofásica.
• 2.4. Corriente alterna trifásica.
• 2.5. Constitución.
• 2.6. Inducido o estator.
• 2.7. Inductor o rotor.
• 2.8. Puente rectificador.
• 2.9. Materiales semiconductores– Diodos.
• 2.9.1. Rectificación de media onda.
• 2.9.2. Rectificación de onda completa.
• 2.9.3. Tipos de alternadores.
• 2.9.4. Reparación del alternador.
• 2.9.5. Desarmado.
• 2.9.6. Limpieza de partes.
• 2.9.7. Pruebas eléctricas.
• 2.9.8. Pruebas del rotor y estator.
• 2.9.9. Pruebas de funcionamiento.
• 2.9.10. Instalación y mantenimiento.
• 2.9.11. Comprobación del alternador.
• 3. REGULACIÓN
• 3.1. Necesidad de los reguladores.
• 3.2. Función.
• 3.3. Reguladores electromagnéticos de una y dos unidades.
• 3.4. Aplicación electrónica a los reguladores.
• 3.5. Reguladores electrónicos.
• 3.5.1. Externos.
• 3.5.2. Incorporados.
• 3.6. Asistencia de regulación de tensión controlada por computadora.
• 3.7. Diagnóstico de averías y mantenimiento.
• 4. SISTEMA DE LUCES DEL VEHÍCULO
• 4.1. Introducción al sistema de alumbrado.
• 4.2. Circuitos de protección y potencia. Centro de distribución de potencia.
• 4.3. Centro de distribución de potencia.
• 4.4. Iluminaciones interiores.
• 4.5. Luces principales.
• 4.6. Regulación de los faros.
• 4.7. Diagramas.
• 5. INSTALACIÓN DE CIRCUITOS.
• 5.1. Circuitos con relevador.
• 5.2. Circuitos de panel de instrumentos.
• 5.3. Circuitos de aparcamiento.', 2, 25, 'Planes y Programas de Educacion Tecnica EPJA 2023 (RM 1040/2022)'),
  ('CEA', 'Mecánica Automotriz', 'Técnico Medio I', 2, 'ELECTRÓNICA AUTOMOTRIZ', '• 1. FUNDAMENTOS DE LA ELECTRÓNICA DEL AUTOMÓVIL
• 1.1. Resistencias.
• 1.2. Fotoresistencias.
• 1.3. Condensadores.
• 1.4. Potenciómetros.
• 1.5. Termistores.
• 1.6. Led.
• 1.7. Transformadores.
• 1.8. Baterías.
• 1.9. Bobinas.
• 1.10. Reóstatos.
• 1.11. Relé.
• 1.12. Circuitos 555
• 1.13. Circuitos integrados.
• 2. COMPONENTES SEMICONDUCTORES
• 2.1. Diodos.
• 2.2. Diodos Zenner.
• 2.3. Tiristores.
• 2.4. Transistores.
• 2.5. Transistor Mosffet.
• 3. EXPERIMENTACIONES
• 3.1. Circuitos.
• 3.2. Circuitos en placa.', 3, 25, 'Planes y Programas de Educacion Tecnica EPJA 2023 (RM 1040/2022)'),
  ('CEA', 'Mecánica Automotriz', 'Técnico Medio I', 2, 'SISTEMA DE DIRECCIÓN Y DE FRENOS', '• 1. SISTEMA DE FRENOS
• 1.1. Finalidad del sistema.
• 1.2. Tipos de frenos.
• 1.3. Partes componentes.
• 1.4. Frenos hidráulicos.
• 1.5. Circuito de frenado
• 1.5.1. Cilindros de freno.
• 1.5.2. Cilindro principal.
• 1.5.3. Cilindros receptores.
• 1.6. Clases de frenos sobre las ruedas.
• 1.7. Líquido de frenos.
• 1.8. Circuito con servofreno (mastervac).
• 1.9. Circuito con hidrovac.
• 1.10. Compensador de frenado.
• 1.11. Frenos neumáticos.
• 1.12. Frenos ABS.
• 2. SISTEMA DE SUSPENSIÓN
• 2.1. Introducción.
• 2.2. Clasificación.
• 2.3. Muelles o resortes utilizados en la suspensión.
• 2.4. Muelles de goma.
• 2.5. Suspensión neumática.
• 2.6. Suspensión hidroneumática.
• 2.7. Amortiguadores.
• 2.8. Barra estabilizadora.
• 2.9. Suspensión independiente.
• 2.10. Diagnóstico de fallas, mantenimiento y reparación.
• 2.11. Suspensión controlada electrónicamente.
• 2.12. Acceso y borrado de códigos.
• 3. SISTEMA DE DIRECCIÓN
• 3.1. Introducción.
• 3.2. Finalidad.
• 3.3. Mecanismo de dirección.
• 3.4. Tipos de mecanismo de dirección.
• 3.5. Sistema de varillaje.
• 3.6. Sistema de dirección asistida.
• 3.7. Geometría de la dirección.
• 3.8. Equipos de ajuste de la dirección.
• 3.9. Dirección controlada electrónicamente.', 4, 25, 'Planes y Programas de Educacion Tecnica EPJA 2023 (RM 1040/2022)'),
  ('CEA', 'Mecánica Automotriz', 'Técnico Medio I', 3, 'EMERGENTE', '• 1. CHAPERÍA Y PINTURA
• 2. MAQUINARIA AGRÍCOLA Y PESADA
• 3. OTROS', 1, 25, 'Planes y Programas de Educacion Tecnica EPJA 2023 (RM 1040/2022)'),
  ('CEA', 'Mecánica Automotriz', 'Técnico Medio II', 1, 'DIBUJO TÉCNICO AUTOMOTRIZ', '• 1. INTRODUCCIÓN
• 1.1. Planteamiento del programa, definición de Dibujo Técnico.
• 1.2. Características del Dibujo Técnico.
• 1.3. Normas internacionales del Dibujo Técnico.
• 1.4. Tamaño de hojas según normas DIN.
• 1.5. Manejo de instrumentos de dibujo, construcciones geométricas.
• 1.6. Caligrafía normalizada.
• 2. ESCALAS DE DIBUJO
• 2.1. Clases de escalas: natural, de ampliación y reducción.
• 2.2. Determinación de escalas.
• 2.3. Alcalímetro y su uso.
• 3. DIMENSIONAMIENTO, SIGNOS Y ESPECIFICACIONES EN EL ACOTADO
• 3.1. Clases de cotas.
• 3.2. Acotación de aristas rectas y oblicuas.
• 4. PROYECCIÓN DIÉDRICA Y ORTOGONAL
• 4.1. Teoría de la proyección, los cuatro cuadrantes de Monje. (Giros y abatimientos).
• 4.2. Proyección de un cuerpo norma americana.
• 4.3. Proyección de un cuerpo norma europea.
• 4.4. Proyecciones cónicas y cilíndricas.
• 4.5. Representación de cuerpos tridimensionales en un plano, en el Sistema Internacional.
• 5. VISTAS AUXILIARES
• 5.1. Representación de vistas auxiliares en la proyección ortogonal.
• 5.2. Representación de su verdadera forma y medida.
• 5.3. Líneas de proyección.
• 5.4. Vistas auxiliares simples.
• 5.5. Vistas auxiliares dobles.
• 6. PROYECCIONES AXONOMÉTRICAS Y OBLICUAS
• 6.1. Proyección Simétrica.
• 6.2. Proyección Trimétrica.
• 6.3. Proyección Isométrica.
• 6.4. Proyecciones Oblicuas.
• 7. REPRESENTACIÓN DE CORTES, SECCIONES Y ROTURAS
• 7.1. Representación del corte.
• 7.2. Representaciones especiales de secciones.
• 7.3. Trazado de cortes: total, medio y parcial.
• 7.4. Achurado y acotado de las diferentes secciones.
• 7.5. Simbología y restricciones.', 1, 25, 'Planes y Programas de Educacion Tecnica EPJA 2023 (RM 1040/2022)'),
  ('CEA', 'Mecánica Automotriz', 'Técnico Medio II', 1, 'CHAPERÍA Y SOLDADURA', '• 1. FUNDAMENTOS DE LA SOLDADURA
• 1.1. Principios de la soldadura.
• 1.2. Descripción y clasificación de electrodos.
• 1.3. Revestimiento y preparación de los materiales.
• 1.4. Normas de seguridad.
• 2. TIPOS DE SOLDADURA
• 2.1. Soldadura por arco eléctrico.
• 2.2. Soldadura MIG MAG.
• 2.3. Soldadura TIC.
• 2.4. Soldadura por puntos.
• 2.5. Soldadura oxiacetilénica.
• 3. ENSAYOS Y PROBETAS
• 3.1. Tipos de posiciones 1G, 2G, 3,G Y 4G.
• 3.2. Tipos de uniones 1F, 2F, 3F Y 4F.
• 4. MANTENIMIENTO Y RECONSTRUCCIÓN DE CARROCERÍAS.
• 4.1. Detalle de construcción de la carrocería.
• 4.2. Estructura de la carrocería.
• 4.3. Moldura y dispositivos de sujeción.
• 4.4. Control de deformación de carrocerías.
• 4.5. Equipo hidráulico y herramientas especiales.
• 5. MANTENIMIENTO Y RECONSTRUCCIÓN DE LA PINTURA.
• 5.1. Fases de chaperia.
• 5.2. Abrasivos.
• 5.3. Herramientas manual y eléctrica para lijar.
• 5.4. Tipos de masillas y fibras.
• 5.5. Tipos de pinturas.
• 5.6. Acabado final con cera y pulimentos.', 2, 25, 'Planes y Programas de Educacion Tecnica EPJA 2023 (RM 1040/2022)'),
  ('CEA', 'Mecánica Automotriz', 'Técnico Medio II', 2, 'MOTOR DIESEL', '• 1. PRINCIPIO DE TRABAJO DE LOS MOTORES DIESEL.
• 1.1. Historia y evolución.
• 1.2. Aplicación del motor diesel.
• 1.3. Principios de operación del motor.
• 1.4. Eficiencias del motor diesel.
• 2. CICLOS DE TRABAJO DEL MOTOR A DIESEL.
• 2.1. El motor de 2 tiempos.
• 2.2. Descripción del diagrama Teórico - Práctico.
• 2.3. El motor de 4 tiempos.
• 2.4. Descripción del diagrama Teórico - Práctico.
• 2.5. Diferencia entre los ciclos.
• 2.6. Características técnicas del ciclo.
• 3. COMPARACIÓN DE UN MOTOR OTTO Y DIESEL
• 3.1. Relación volumétrica.
• 3.2. Combustibles.
• 3.3. Encendido.
• 3.4. Relación de compresión.
• 3.5. Proceso de combustión.
• 3.6. Formación de la mezcla.
• 3.7. Temperatura - Presión en el cilindro.
• 4. CÁLCULO APLICADO AL MOTOR DIESEL
• 4.1. Relación de compresión.
• 4.2. Volumen del cilindro.
• 4.3. Volumen de la cámara.
• 4.4. Distribución valvular.
• 4.5. Potencia.
• 4.6. Torque.
• 4.7. Velocidad del motor.
• 5. DIAGNÓSTICO Y PROCESOS DE REPARACIÓN DEL MOTOR
• 5.1. Pruebas mecánicas al motor.
• 5.1.1. Pruebas de compresión.
• 5.1.2. Pruebas de hermeticidad.
• 5.1.3. Pruebas de vacío.
• 5.2. Desmontaje del motor.
• 5.3. Pruebas y diagnóstico magnitudinal de los componentes del motor.', 3, 25, 'Planes y Programas de Educacion Tecnica EPJA 2023 (RM 1040/2022)'),
  ('CEA', 'Mecánica Automotriz', 'Técnico Medio II', 2, 'DIAGNÓSTICO ELECTRÓNICO AUTOMOTRIZ', '• 1. EQUIPO DE DIAGNÓSTICO ELECTRÓNICO
• 1.1. Osciloscopio.
• 1.2. Escáner.
• 1.3. Analizador de gases.
• 1.4. Multímetro.
• 2. VERIFICACIÓN DE LOS SENSORES ACTUADORES Y ECU
• 2.1. Unidad de control electrónico.
• 2.2. Sensores.
• 2.3. Acuadores.
• 2.4. Diagnóstico.
• 3. INTERPRETACIÓN DE SEÑALES Y CÓDIGOS DE FALLA
• 3.1. Señales analógicas.
• 3.2. Señales digitales.
• 4. ESTUDIO DEL SISTEMA DE DIAGNÓSTICO OBD1 Y OBD2
• 5. TIPOS DE PROTOCOLOS DE OBD2', 4, 25, 'Planes y Programas de Educacion Tecnica EPJA 2023 (RM 1040/2022)'),
  ('CEA', 'Mecánica Automotriz', 'Técnico Medio II', 3, 'MODALIDADES DE GRADUACIÓN', '', 1, 25, 'Planes y Programas de Educacion Tecnica EPJA 2023 (RM 1040/2022)'),
  ('CEA', 'Mecánica Industrial', 'Técnico Básico', 1, 'MATEMÁTICA APLICADA A LA MECÁNICA', '• 1. UNIDADES DE MEDIDA EN UNA ECUACIÓN MATEMÁTICA
• 1.1. Conjunto de números.
• 1.2. Fracciones.
• 2. SISTEMA DE UNIDADES Y CONVERSIONES 2.1.Factores de conversión, Regla de tres simple. 2.2.Tanto por ciento.
• 3. TRIGONOMETRÍA APLICADA
• 3.1. Polígonos.
• 3.2. Ángulos y triángulos.
• 3.3. Cálculo de áreas y perímetros de figuras planas.
• 3.4. Cálculo de volúmenes.', 1, 25, 'Planes y Programas de Educacion Tecnica EPJA 2023 (RM 1040/2022)'),
  ('CEA', 'Mecánica Industrial', 'Técnico Básico', 1, 'SEGURIDAD INDUSTRIAL', '• 1. SALUD Y SEGURIDAD INDUSTRIAL 1.1.Definición.
• 1.2. Actos inseguros y condiciones inseguras
• 1.2.1. Condiciones de seguridad.
• 1.2.2. Condiciones de higiene.
• 1.2.3. Condiciones ergonómicas.
• 1.2.4. Condiciones psicosociales.
• 1.3. Accidentes e infecciones
• 1.3.1. Accidentes por cortes en la piel con herramientas y equipos.
• 1.3.2. Accidentes por temperaturas elevadas.
• 1.3.3. Accidentes por no utilizar equipos de protección.
• 1.3.4. Accidentes por alta tensión eléctrica .
• 1.3.5. Accidentes por fatiga y falla mecánica.
• 1.3.6. Contaminación ambiental.
• 1.3.7. Incendios.
• 1.3.8. Infecciones por químico.
• 1.4. Señalización
• 1.4.1. De prevención.
• 1.4.2. De acción.
• 1.4.3. De precaución.
• 1.4.4. De prohibición.
• 1.5. Equipos de seguridad 1.5.1.EPP.
• 1.5.2. Organización del taller.', 2, 25, 'Planes y Programas de Educacion Tecnica EPJA 2023 (RM 1040/2022)'),
  ('CEA', 'Mecánica Industrial', 'Técnico Básico', 2, 'DIBUJO TÉCNICO', '• 1. NORMALIZACIÓN EN DIBUJO TÉCNICO
• 1.1. Normalización.
• 1.2. Normas internacionales ISO.
• 1.3. Normas Alemanas DIN.
• 1.4. Importancia de los croquis.
• 1.5. Materiales e instrumentos de dibujo.
• 1.6. Representación normalizada del dibujo según ISO – DIN.
• 1.7. Dimensiones de los formatos de dibujo.
• 1.8. Plegado de hojas de dibujo.
• 1.9. Cajetines.
• 1.10. Tipos de líneas y características.
• 1.11. Letras normalizadas para el rotulado.
• 1.12. Sistemas de representación en Normas ISO americanas y DIN europeas.
• 1.13. Proyección ortogonal.
• 2. DIMENSIONAMIENTO Y ESCALAS
• 2.1. Dimensiones a escala.
• 2.2. Dimensiones para líneas interrumpidas.
• 2.3. Dimensiones para tipo de líneas.
• 2.4. Representación ortogonal de vistas múltiples.
• 2.5. Plano de proyección.
• 3. PROYECCIONES AXONOMETRÍAS.
• 3.1. Introducción a la proyección axonometría.
• 3.2. Dimétrica, trimétrica, isométrica.
• 3.3. Dibujo constructivo en proyección isométrica.
• 3.4. Dibujo constructivo en proyección oblicua.
• 3.5. Técnicas de trazado. 4 ACOTACIÓN, ANOTACIONES Y SIMBOLOGÍAS.
• 4.1. Acotación en piezas u objetos.
• 4.2. Líneas de cota.
• 4.3. Líneas auxiliares de cota.
• 4.4. Elementos de limitación.
• 4.5. Valores o cifras de cota con o sin símbolos adicionales.
• 4.6. Altura y posición de las cifras de cota. 5 SISTEMA DE ACOTACIONES
• 5.1. Acotación en serie.
• 5.2. Acotación en Paralelo.
• 5.3. Acotación Combinada o mixta.
• 5.4. Acotación de un radio.
• 5.5. Acotación de un circulo.
• 5.6. Acotación en pieza esférica.', 3, 25, 'Planes y Programas de Educacion Tecnica EPJA 2023 (RM 1040/2022)'),
  ('CEA', 'Mecánica Industrial', 'Técnico Básico', 2, 'TECNOLOGÍA Y TALLER- MECÁNICA DE BANCO I', '• 1. AJUSTE Y ORGANIZACIÓN DEL BANCO DE TRABAJO
• 1.1. Generalidades.
• 1.2. Tornillos de banco y prensas.
• 1.3. Operaciones de trabajo.
• 1.4. Descripción, características, clasificación y usos.
• 1.5. Tipos de ajustes.
• 1.6. Normas de seguridad y mantenimiento.
• 1.7. Identificación práctica del banco de trabajo y sus componentes.
• 1.8. Montaje y desmontaje de los tornillos de banco y prensa.
• 1.9. Orden y limpieza del banco de trabajo según normas SySO.
• 2. HERRAMIENTAS MANUALES Y SU APLICACIÓN EN TRABAJOS
• 2.1. Limas, martillos, destornilladores, licates, cinceles y corta fríos, llaves, sierras, rasquetas y escariadores.
• 2.2. Limado de piezas de diferentes formas y técnicas.
• 2.3. Aserrado de piezas.
• 2.4. Trabajos con cortafríos.
• 2.5. Uso correcto de martillos y combos.
• 2.6. Aplicación y manejo correcto de herramientas de sujeción.
• 2.7. Aplicación y manejo correcto de llaves.
• 2.8. Trabajos con escariadores.
• 2.9. Trabajos con rasqueteado.
• 3. INSTRUMENTOS, HERRAMIENTAS Y TRAZADO DE PIEZAS
• 3.1. Definición de trazado.
• 3.2. Clases de trazado: plano y trazado al aire.
• 3.3. Instrumentos de trazado: reglas, escuadras, gramiles, niveles.
• 3.4. Herramientas de trazado: mármol, paralelas, prismas, rayadores y granetes.
• 3.5. Operaciones de trazado.
• 4. EL TALADRO Y SUS OPERACIONES
• 4.1. Definición.
• 4.2. Clases de máquinas de taladrar.
• 4.3. Clases de perforaciones.
• 4.4. La broca y su clasificación.
• 4.5. Refrigerantes.
• 4.6. Procesos del taladrados.
• 4.7. Normas de seguridad y de trabajo.
• 4.8. Selección de velocidad para diferentes diámetros de broca.
• 4.9. Afilado de broca.
• 5. ELEMENTOS DE UNIÓN
• 5.1. Generalidades.
• 5.2. Tornillos.
• 5.3. Pernos y tuercas.
• 5.4. Roblonado y remachado.
• 5.5. Herramientas para roblonar y remachar.
• 5.6. Operaciones de trabajo.
• 5.7. Normas de seguridad y trabajo.
• 6. ROSCADO MANUAL Y SU PRÁCTICA
• 6.1. Generalidades.
• 6.2. Normalizaciones.
• 6.3. Machos y tarrajas.
• 6.4. Tablas de roscar.
• 6.5. Técnicas de roscado.
• 6.6. Mantenimiento y conservación de las herramientas.
• 6.7. Operaciones de roscado manual.
• 7. AFILADO DE HERRAMIENTAS EN MÁQUINAS ESMERILES
• 7.1. Generalidades.
• 7.2. Elementos principales que la constituyen.
• 7.3. Clasificación.
• 7.4. Elementos abrasivos.
• 7.5. Seguridad y prevención de accidente.
• 7.6. Uso correcto de elementos de protección.
• 7.7. Técnicas de amolado.
• 7.8. Afilado de brocas y cuchillas.
• 7.9. Selección y montaje de piedras de esmeril según el material.
• 8. AJUSTE DE PIEZAS CON MÁQUINAS AMOLADORAS
• 8.1. Uso correcto de elementos de protección.
• 8.2. Técnicas de amolado.
• 8.3. Corte de piezas con amoladora.
• 8.4. Ajuste de piezas con amoladora.
• 8.5. Selección y montaje.', 4, 25, 'Planes y Programas de Educacion Tecnica EPJA 2023 (RM 1040/2022)'),
  ('CEA', 'Mecánica Industrial', 'Técnico Básico', 3, 'EMERGENTE', '• 1. HERRAMIENTAS PARA LA SOLDADURA
• 2. METROLOGÍA APLICADA
• 3. ELECTROTECNIA INDUSTRIAL
• 4. OTROS', 1, 25, 'Planes y Programas de Educacion Tecnica EPJA 2023 (RM 1040/2022)'),
  ('CEA', 'Mecánica Industrial', 'Técnico Auxiliar', 1, 'TECNOLOGÍA DE LOS MATERIALES', '• 1. PROPIEDADES DE LOS MATERIALES
• 1.1. Clasificación de los materiales.
• 1.2. Propiedades Físicas.
• 1.3. Propiedades Químicas, Corrosión, Causas y Protección.
• 1.4. Metales Puros y su Estructura Interna.
• 1.5. Metales con Aleaciones y su Estructura Interna.
• 1.6. Comportamiento de la Estructura interna de los materiales metálicos a fuerzas externas.
• 2. MATERIALES METÁLICOS Y ALEACIONES
• 2.1. Clasificación de los Metales.
• 2.2. El Mineral de Hierro.
• 2.3. El Alto Horno.
• 2.4. Obtención del Hierro en Bruto o Arrabio.
• 2.5. Aplicaciones Industriales de los Materiales Metálicos.
• 3. PRODUCCIÓN DE MATERIALES METÁLICOS FERROSOS
• 3.1. Definiciones.
• 3.2. Del Arrabio al Acero y a la Fundición.
• 3.3. El Elemento Hierro: Características.', 1, 25, 'Planes y Programas de Educacion Tecnica EPJA 2023 (RM 1040/2022)'),
  ('CEA', 'Mecánica Industrial', 'Técnico Auxiliar', 1, 'ELECTRICIDAD', '• 1. PRINCIPIOS DE ELECTRICIDAD
• 1.1. Definicion de electricidad.
• 1.2. Carga eléctrica.
• 1.3. Intensidad de campo eléctrico.
• 1.4. Potencial eléctrico.
• 1.5. Diferencia potencial.
• 1.6. Intensidad de corriente.
• 1.7. Generadores de corriente.
• 2. CORRIENTE ELÉCTRICA
• 2.1. Propiedades eléctricas de la materia.
• 2.2. Conductores y aislantes.
• 2.3. Corriente eléctrica.
• 2.4. Tipos de corriente eléctrica.
• 2.5. Resistividad y conductividad.
• 2.6. Resistencia y conductancia.
• 2.7. Ley de Ohm.
• 2.8. Circuitos eléctricos básicos.
• 2.9. Potencia y energía eléctrica.
• 2.10. Efecto Joule.
• 2.11. Caída de tensión y sección de una línea.
• 3. TEOREMAS DE CIRCUITOS
• 3.1. Acoplamiento de circuitos en serie.
• 3.2. Acampamiento de circuitos en paralelo.
• 3.3. Acoplamiento de circuitos mixtos.
• 3.4. Acoplamientos en estrella y triangulo.
• 4. PLANOS ELÉCTRICOS 4.1 Simbología, componentes y estructura del Circuito Eléctrico. 4.2 Tipos de Planos Eléctricos.
• 4.3. Interpretación de planos eléctricos.
• 4.4. Aplicaciones Prácticas con circuitos de máquinas herramientas.', 2, 25, 'Planes y Programas de Educacion Tecnica EPJA 2023 (RM 1040/2022)'),
  ('CEA', 'Mecánica Industrial', 'Técnico Auxiliar', 2, 'METROLOGÍA', '• 1. LA METROLOGÍA
• 1.1. Definición.
• 1.2. Clasificación.
• 1.3. Patrón de medida.
• 1.4. Sistema de medición.
• 1.5. Medidas ancestrales.
• 2. INSTRUMENTOS DE MEDIDAS
• 2.1. Definición.
• 2.2. Cinta métrica.
• 2.3. El calibrador.
• 2.4. Escalimetros.
• 2.5. Regla graduada.
• 2.6. El micrómetro.
• 2.7. Las galgas.
• 3. MANEJO DEL CALIBRADOR
• 3.1. Definición.
• 3.2. Historia.
• 3.3. Tipos de calibradores.
• 3.4. Partes del calibrador.
• 3.5. Procedimiento de medición.
• 4. MANEJO DEL MICRÓMETRO 4.1 Conceptualización. 4.2 Tipos. 4.3 Prácticas de mediciones.
• 5. RELOJES COMPARADORES
• 6. TOLERANCIAS Y TEORÍA DE ERRORES', 3, 25, 'Planes y Programas de Educacion Tecnica EPJA 2023 (RM 1040/2022)'),
  ('CEA', 'Mecánica Industrial', 'Técnico Auxiliar', 2, 'TECNOLOGÍA Y TALLER – BANCO II', '• 1. FUNDAMENTOS DE LA SOLDADURA DE ARCO ELÉCTRICO CON ELECTRODO REVESTIDO.
• 2. PRÁCTICAS DE LA SOLDADURA CON DIVERSAS POSICIONES DEL PROCESO SMAW.
• 2.1. 1G.
• 2.2. 2G.
• 2.3. 3G.
• 2.4. 4G
• 2.5. 1F.
• 2.6. 2F.
• 2.7. 3F.
• 2.8. 4F.
• 3. PREPARACIÓN DE LA SOLDADURA
• 3.1. En “V”, “X”, “Y.
• 4. DEFINICIÓN Y CLASIFICACIÓN DE SOLDADURA
• 4.1. Soldadura blanda.
• 4.2. Soldadura fuerte.
• 4.3. Soldadura por presión.
• 4.4. Soldadura por resistencia.
• 4.5. Soldadura inerte.
• 5. SOLDADURA DE ARCO ELÉCTRICO
• 5.1. Máquina de soldar.
• 5.2. Amperaje, voltaje, regulación de máquina de soldar.
• 6. ELECTRODOS
• 6.1. Nomenclatura y movimientos.
• 6.2. Tipos de uniones en soldadura eléctrica.
• 6.3. A tope, traslapé, en T, esquineras, borde.
• 7. CONTROL DE CALIDAD
• 7.1. En la soldadura, en la unión, en el acabado.
• 8. SALUD Y SEGURIDAD EN EL TRABAJO.
• 8.1. Equipos de seguridad industrial, prevención de salud en rayos, gases tóxicos, uso de extinguidores.', 4, 25, 'Planes y Programas de Educacion Tecnica EPJA 2023 (RM 1040/2022)'),
  ('CEA', 'Mecánica Industrial', 'Técnico Auxiliar', 3, 'EMERGENTE', '• 1. INGLÉS TÉCNICO
• 2. CERRAJERÍA Y LÁMINAS METÁLICAS
• 3. HIDRÁULICA NEUMÁTICA
• 4. OTROS', 1, 25, 'Planes y Programas de Educacion Tecnica EPJA 2023 (RM 1040/2022)'),
  ('CEA', 'Mecánica Industrial', 'Técnico Medio I', 1, 'LEGISLACIÓN LABORAL', '• 1. INTRODUCCIÓN
• 1.1. Derecho laboral.
• 1.2. Antecedentes.
• 1.3. Ley General del Trabajo.
• 2. EL CONTRATO DE TRABAJO
• 2.1. Tipos de contratos.
• 2.2. La relación empleado – empleador.
• 2.3. La remuneración.
• 3. LA SEGURIDAD SOCIAL
• 3.1. Riesgos laborales.
• 3.2. Pensiones y jubilaciones.
• 4. BENEFICIOS SOCIALES Y FINIQUITO
• 4.1. Los beneficios sociales.
• 4.2. Jubilación.
• 4.3. Finiquito.
• 4.4. Aguinaldo.
• 5. REQUISITOS LEGALES PARA APERTURA DE UNA MICRO EMPRESA', 1, 25, 'Planes y Programas de Educacion Tecnica EPJA 2023 (RM 1040/2022)'),
  ('CEA', 'Mecánica Industrial', 'Técnico Medio I', 1, 'TECNOLOGÍA Y TALLER TORNERÍA I', '• 1. EL TORNO PARALELO
• 1.1. Reconocimiento del torno como máquina herramienta.
• 1.2. Maquinado en el torno, manejo y accionamiento del torno.
• 1.3. Clasificación: Torno paralelo, vertical, tornos semiautomáticos, automáticos, a control numérico.
• 1.4. Partes del torno paralelo.
• 1.5. Arquitectura externa e interna del torno: cinemática y transmisiones.
• 1.6. Mantenimiento y normas de seguridad.
• 1.7. Montaje y desmontaje de los elementos del torno.
• 1.8. Verificación y nivelación práctica de los tornos del taller.
• 1.9. Lubricación de las diferentes partes del torno.
• 2. ACCESORIOS DEL TORNO
• 2.1. Generalidades e importancia.
• 2.2. Reconocimiento de los accesorios o aditamentos: platos, bridas, lunetas, boquillas, mandriles, contra puntos, barra tractora, porta cuchillas, porta herramientas.
• 2.3. Manejo y montaje de los accesorios del torno.
• 2.4. Aplicación práctica de los accesorios en el torno.
• 2.5. Normas de seguridad y mantenimiento.
• 3. HERRAMIENTAS DE CORTE
• 3.1. Normas de seguridad y mantenimiento.
• 3.2. Principio de la operación de corte.
• 3.3. Principio de trabajo y reconocimiento de las diferentes tipos de cuchilla.
• 3.4. Clasificación de las cuchillas exteriores e interiores.
• 3.5. Geometría del filo cortante y afilado de cuchillas de distintas formas.
• 3.6. Técnicas de afilado, plantillas, interpretación de tablas y afilado cuchillas y brocas.
• 3.7. Refrigerantes y temperaturas de trabajo.
• 3.8. Reconocimiento de herramientas de sujeción de porta - cuchillas.
• 3.9. Construcción de porta - cuchillas interiores.
• 3.10. Construcción de porta - cuchillas exteriores.
• 4. MONTAJE DE PIEZAS
• 4.1. Generalidades.
• 4.2. Montaje al aire.
• 4.3. Montaje de piezas en el plato independiente.
• 4.4. Montaje entre plato y contra punto.
• 4.5. Montaje entre puntos.
• 4.6. Montaje con lunetas móvil y fija: torneado de piezas largas.
• 4.7. Técnicas de centrado.
• 4.8. Normas de seguridad y mantenimiento.', 2, 25, 'Planes y Programas de Educacion Tecnica EPJA 2023 (RM 1040/2022)'),
  ('CEA', 'Mecánica Industrial', 'Técnico Medio I', 2, 'DIBUJO MECÁNICO EN CAD', '• 1. FUNDAMENTOS DEL CAD
• 1.1. Ventajas de un software CAD.
• 1.2. Programas de modelados en CAD.
• 1.3. Instalación de programa de diseño CAD.
• 1.4. Preparación del equipo computacional.
• 1.5. El entorno del CAD.
• 1.6. Descripción de los menús, barras de herramientas y comandos básicos de CAD.
• 2. COMANDOS PARA EL CROQUIZADO
• 2.1. Fases del proceso.
• 2.1.1. Comandos y herramientas básicos del programa CAD.
• 2.1.2. Croquizado básico.
• 2.1.2. Comandos de dibujo.
• 2.1.3. Comandos de edición de entidades.
• 2.1.4. Comando de cotas.
• 2.1.5. Creación e inserción de capas.
• 2.1.6. Líneas guías de croquis.
• 2.1.7. Vistas de los objetos.
• 3. MODELADO BÁSICO DE PIEZAS
• 3.1. Terminología.
• 3.2. Selección del perfil más apropiado.
• 3.3. Selección del plano de croquis.
• 3.4. Detalles de la pieza.
• 3.5. Operación de croquizado 2D al modelado 3D.
• 3.6. Operación de extrusión.
• 3.7. Croquizado en una cara plana.
• 3.8. Operación de corte.
• 3.9. Operaciones de taladrado.
• 3.10. Opciones de visualización.
• 3.11. Redondeo.
• 3.12. Chaflanes.
• 3.13. Operaciones de revoluciones.
• 3.14. Operaciones de vaciado.
• 3.15. Nervios.
• 3.16. Operaciones de roscado interior.
• 3.17. Operaciones matriciales.
• 3.18. Opciones de visualización.', 3, 25, 'Planes y Programas de Educacion Tecnica EPJA 2023 (RM 1040/2022)'),
  ('CEA', 'Mecánica Industrial', 'Técnico Medio I', 2, 'SOLDADURA OXIACETILENICA', '• 1.1. Generalidades.
• 1.2. Definición.
• 1.3. Soldabilidad y coeficiente de soldabilidad.
• 1.4. Reglas básicas de seguridad.
• 1.5. Equipos de protección personal y seguridad industrial.
• 2. GASES E INSTALACIONES
• 2.1. El Oxígeno, el acetileno y otros gases.
• 2.2. Propiedades y características.
• 2.3. Obtención de oxigeno industrial.
• 2.4. Obtención del acetileno industrial.
• 2.5. Instalaciones de soldadura.
• 2.5.1. Instalaciones fijas.
• 2.5.2. Instalaciones móviles.
• 2.6. Aplicación práctica en instalaciones de soldadura.
• 3. EQUIPOS Y ACCESORIOS
• 3.1. Botellones de oxígeno y acetileno.
• 3.2. Generadores de acetileno: clasificación.
• 3.3. Partes, elementos y accesorios que compone un generador de acetileno.
• 3.4. Conductores de gases (flexibles y rígidos).
• 3.5. Manorreductores: función y clasificación.
• 3.6. Válvulas de seguridad y alivio.
• 3.7. Normas de seguridad y mantenimiento en equipos de soldadura OAW.
• 3.8. Aplicación de normas de seguridad en el taller.
• 3.9. Informe técnico, hoja de procesos y planos.
• 4. MANEJO Y REGULACIÓN DEL SOPLETE OXIACETILÉNICO
• 4.1. Principio de trabajo.
• 4.2. Clasificación:
• 4.2.1. Soplete de alta presión.
• 4.2.2. Soplete de baja presión.
• 4.2.3. Otros tipos de soplete.
• 4.2.4. Selección del soplete
• 4.2.5. Identificación y selección de boquillas en función del trabajo.
• 4.3. Procedimientos de encendido y regulación de la llama.
• 4.3.1. Instrucciones.
• 4.3.2. Llama oxidante, neutra y carburante.
• 4.3.3. Características térmicas y químicas de la llama.
• 4.3.4. Reglaje de la llama según el tipo y número de boquilla.
• 4.3.5. Regulación y Control de la Llama en Generadores de Acetileno.
• 4.4. Cuidado y Mantenimiento del Soplete y Boquillas.
• 5. TÉCNICAS DE LA SOLDADURA OXIACETILÉNICA EN CHAPAS DE ACERO DULCE
• 5.1. Factores que Condicionan la Correcta Ejecución.
• 5.1.1. Características del Metal a Soldar.
• 5.1.2. Selección e Identificación del Material de Aportación.
• 5.1.3. Calentamiento y Fusión de Piezas y del Metal de Aporte.
• 5.2. Preparación de Bordes.
• 5.2.1. A Tope, Solape, Borde, Esquina y Tipo T.
• 5.3. Fijación de las Piezas por Medios Mecánicos.
• 5.4. Deformaciones y su prevención.
• 6. PROCESOS DE OXICORTE
• 6.1. Definición.
• 6.2. Proceso de Oxicorte.
• 6.3. Selección de la Boquilla y Soplete de Corte.
• 6.4. Clasificación y Partes del Soplete de Oxicorte.
• 6.5. Encendido y Regulación de la llama.
• 6.6. Altura de la Llama y Calentamiento Adecuado.
• 6.7. Defectos del oxicorte.
• 6.8. Características técnicas, ventajas y desventajas.
• 6.9. Corte semiautomático.
• 6.10. Práctica de oxicorte en aceros.
• 6.11. Informe técnico, hoja de procesos y planos.
• 7. SOLDADURA EN MATERIALES NO FERROSOS
• 7.1. Soldadura de bronce.
• 7.2. Soldadura de aluminio.
• 7.3. Soldadura de cobre.
• 7.4. Técnicas y métodos de unión.
• 7.5. Emanación de gases tóxicos.
• 7.6. Soldadura de pastillas de plaquitas de carburo.', 4, 25, 'Planes y Programas de Educacion Tecnica EPJA 2023 (RM 1040/2022)'),
  ('CEA', 'Mecánica Industrial', 'Técnico Medio I', 3, 'EMPRENDIMIENTO PRODUCTIVO', '', 1, 25, 'Planes y Programas de Educacion Tecnica EPJA 2023 (RM 1040/2022)'),
  ('CEA', 'Mecánica Industrial', 'Técnico Medio II', 1, 'TRATAMIENTO TÉRMICO Y FUNDICIÓN', '• 1. DEFINICIÓN
• 1.2. Etapas.
• 1.2.1. Calentamiento.
• 1.2.1.1. Punto crítico inferior.
• 1.2.1.2. Punto crítico superior.
• 1.2.2. Permanencia.
• 1.2.3. Enfriamiento.
• 1.3. Tipos de tratamientos térmicos.
• 1.4. Trabajos de aplicación práctica.
• 2. HORNOS, INSTRUMENTOS Y ELEMENTOS DE TRABAJO
• 2.1. Hornos de tratamiento térmico.
• 2.1.1. Clasificación de hornos de tratamiento térmico: Eléctricos, de combustión y especiales.
• 2.1.2. Partes. Características. Técnicas de uso.
• 2.2. Pirómetros.
• 2.2.1. Definición. Importancia. Aplicación.
• 2.2.2. Clasificación. Termoeléctricos. De radiación. Digitales.
• 2.2.3. Constitución y funcionamiento.
• 2.3. Elementos de trabajo.
• 2.3.1. Definición e importancia.
• 2.3.2. Tipos y características: Tenazas. Ganchos. Cucharas.
• 2.4. Medios de enfriamiento.
• 2.4.1. Importancia.
• 2.4.2. Clases: Baños de agua. De aceite. De sales y plomo fundido. Aire. Sustancias sólidas en polvo. Enfriamiento en horno.
• 2.5. Velocidades de enfriamiento.
• 2.6. Condiciones para el enfriamiento.
• 3. EL NORMALIZADO Y EL RECOCIDO
• 3.1. Definición y objetivo.
• 3.2. Clases de normalizado y recocido.
• 3.3. Aplicaciones.
• 3.4. Etapas.
• 3.4.1. Calentamiento. Temperaturas según % de C.
• 3.4.2. Permanencia. Criterios de tiempo de calentamiento.
• 3.4.3. Enfriamiento. Medios de enfriamiento.
• 3.5. Lectura e interpretación de diagramas tiempo de fluencia.
• 3.6. Trabajos de aplicación práctica.
• 4. EL TEMPLE Y REVENIDO
• 4.1. Definición y objetivo.
• 4.2. Clases de temple y revenido.
• 4.3. Aplicaciones.
• 4.4. Etapas.
• 4.4.1. Calentamiento. Temperaturas según % de C.
• 4.4.2. Permanencia. Criterios de tiempo de calentamiento.
• 4.4.3. Enfriamiento. Medios de enfriamiento.
• 4.5. Temple y revenido de materiales ligeros.
• 4.6. Lectura e interpretación de diagramas tiempo de fluencia.
• 4.7. Trabajos de aplicación práctica.
• 5. FUNDAMENTOS DE LA FUNDICIÓN
• 5.1. Esquema típico de una planta de fundición.
• 5.2. Situación de la industria de la fundición.
• 5.3. Clasificación los procesos de fundición.
• 5.4. Sistema de cotización de piezas vaciadas.
• 5.5. Elementos, herramientas y accesorios.
• 6. ARENAS Y MOLDEO
• 6.1. Propiedades de las arenas de fundición.
• 6.2. Tipos de arena.
• 6.2.1. Arena en verde.
• 62.2. Arenas aglutinadas químicamente.
• 6.3. Aditivos y pinturas usadas con las arenas de moldeo.
• 6.4. Técnicas de moldeo.
• 6.5. Defectos por falta de control de las arenas.
• 7. DISEÑO DE PIEZAS Y MODELOS
• 7.1. Tipos de modelos.
• 7.2. Líneas de partición de los moldes.
• 7.3. Materiales para hacer los modelos.
• 7.4. Herramientas y accesorios para el diseño.
• 8. TÉCNICAS DE MOLDEO Y COLADA EN ALUMINIO
• 8.1. Técnicas para moldear piezas complejas.
• 8.2. Prototipos rápidos.
• 8.3. Técnicas de colada.
• 8.4. Proceso para preparar el moldeo para la colada.', 1, 25, 'Planes y Programas de Educacion Tecnica EPJA 2023 (RM 1040/2022)'),
  ('CEA', 'Mecánica Industrial', 'Técnico Medio II', 1, 'ESTRUCTURAS METÁLICAS ELEMENTOS Y MECANISMOS', '• 1. EL ACERO ESTRUCTURAL.
• 2. DISEÑO DE UN DINTEL.
• 3. EJERCICIOS DE APLICACIÓN
• 4. MOMENTOS FLECTORES
• 5. ESFUERZOS CORTANTES
• 6. PROCESO DE DISEÑO DE VIGAS LAMINADAS DE ACERO
• 7. ELECTRODOS EN ESTRUCTURAS METÁLICAS
• 7.1. Generalidades.
• 7.2. Norma soldadura estructural.
• 7.3. Ventajas y desventajas.
• 7.4. Tipos de uniones con soldadura: Surcos y filetes.
• 7.5. Diseño de uniones soldadas:
• 7.6. Detalles en uniones.
• 8. PLACAS BASE
• 8.1. Tipos de placas base para tipos de columnas.
• 8.2. Tipos de columnas.
• 8.3. Diseño de espesores de placa.
• 8.4. Uniones columna placa base.
• 8.5. Cimentaciones.
• 8.6. Simulaciones y cálculos en software.
• 9. CÁLCULO DE CERCHAS PARA TINGLADOS
• 9.1. Diseño en perfiles de acero.
• 9.2. Proporción de una cercha.
• 9.3. Cerchas o armaduras cubiertas.
• 9.4. Definición y características
• 10. PLACAS BASE Y CIMENTACIONES
• 10.1. Aplicaciones en software.
• 11. UNIONES SOLDADAS DE VIGAS
• 11.1. La sección más económica.
• 11.2. Representación de perfiles y cerchas.', 2, 25, 'Planes y Programas de Educacion Tecnica EPJA 2023 (RM 1040/2022)'),
  ('CEA', 'Mecánica Industrial', 'Técnico Medio II', 2, 'TECNOLOGÍA Y TALLER TORNERÍA II', '• 1. OPERACIONES DEL TORNO Y TORNEADO
• 1.1. Generalidades.
• 1.2. Clases de torneado: cilindrado, refrenado, tronzado, ranurado, moleteado, perforado, torneado de formas, torneado cónico, excéntrico, roscado en el torno.
• 1.3. Técnicas y proceso de traba.
• 1.4. Selección y cálculo de velocidades de corte.
• 1.5. Factores para el cálculo de velocidad, tiempo y avance.
• 1.6. Interpretación de tablas.
• 1.7. Cálculo de potencia y tiempo principal en el torneado.
• 1.8. Problemas de aplicación.
• 1.9. Aplicación de técnicas de montaje y centrado de piezas y en el torno herramientas.
• 1.10. Cilindrado en el torno de piezas cortas.
• 1.11. Refrentado en el torno de piezas.
• 1.12. Cilindrado y refrentado con avance automático.
• 1.13. Cilindrado de piezas: plato y contrapunto.
• 1.14. Cilindrado de piezas entre puntos.
• 1.15. Cilindrado de piezas largas con luneta móvil y fija.
• 1.16. Cilindrado interior de piezas.
• 1.17. Refrentado interior de piezas.
• 1.18. Tronzado y ranurado de piezas en el torno.
• 1.19. Moleteado de piezas en el torno.
• 1.20. Construcción de piezas con torneado de forma y esferas en el torno.
• 2. AJUSTE Y AJUSTADO EN EL TORNO
• 2.1. Introducción al ajustaje.
• 2.2. Instrumentos de ajuste.
• 2.3. Clases de ajuste y tolerancia.
• 2.4. Ajuste interior.
• 2.5. Ajuste exterior.
• 2.6. Uso correcto de instrumentos de precisión.
• 2.7. Normas de uso y de conservación.
• 2.8. Normas de producción más limpia.
• 3. TORNEADO CÓNICO Y CONSTRUCCIÓN DE PIEZAS
• 3.1. Definiciones fundamentales.
• 3.2. Nomenclatura.
• 3.3. Cálculo de conicidades para diferentes métodos de torneado cónico.
• 3.4. Especificaciones e interpretación de conos normalizados. conos morse y conos ISO.
• 3.5. Medición y verificación con calibres y conos, uso de instrumentos.
• 3.6. Clases de torneado cónico.
• 3.7. Torneado cónico con desplazamiento del carro superior.
• 3.8. Torneado cónico con desalineado de la contrapunta.
• 3.9. Torneado cónico con desalineado de la contrapunta.
• 3.10. Mecanizado de conos morse y conos ISO en el torno.
• 4. MONTAJE, NIVELACIÓN Y VERIFICACIÓN DEL TORNO
• 4.1. Montaje del torno.
• 4.2. Anclajes.
• 4.3. Nivelación de la bancada del torno: longitudinal, transversal.
• 4.4. Verificación del torno.
• 4.5. Técnicas de verificación: barra patrón y uso del reloj comparador.', 3, 25, 'Planes y Programas de Educacion Tecnica EPJA 2023 (RM 1040/2022)'),
  ('CEA', 'Mecánica Industrial', 'Técnico Medio II', 2, 'SOLDADURAS ESPECIALES', '• 1. SOLDADURA CON ELECTRODO DE HIERRO FUNDIDO
• 1.1. Características del hierro fundido.
• 1.2. Características del electrodo.
• 1.3. Procedimiento para soldar hierro fundido.
• 1.4. Prácticas de soldadura con hierro fundido.
• 2. SOLDADURA CON ELECTRODO DE ALUMINIO
• 2.1. Características del electrodo de aluminio.
• 2.2. Procedimiento para soldar piezas de aluminio.
• 2.3. Características del aluminio.
• 2.4. Prácticas de soldadura con aluminio.
• 3. SOLDADURA CON ELECTRODO DE ACERO INOXIDABLE
• 3.1. Características del acero inoxidable.
• 3.2. Características del electrodo de acero inoxidable.
• 3.3. Procedimiento para soldar piezas de acero inoxidable.
• 3.4. Prácticas de soldadura con piezas de acero inoxidable.
• 4. SOLDADURA POR ARCO METÁLICO CON GAS (MIG-MAG)
• 4.1. Definición y características.
• 4.2. Equipo MIG - MAG.
• 4.3. Descripción del proceso.
• 5.2. Equipo TIG.
• 4.4. Gases de protección.
• 4.5. Materiales de aporte según AWS.
• 4.6. Técnicas de los procesos de soldadura MIG-MAG.
• 4.7. Uniones con el proceso de soldadura MIG-MAG.
• 5. SOLDADURA POR ARCO TUNGSTENO CON GAS (TIG)
• 5.1. Definición y características.
• 5.2. Descripción del proceso.
• 5.3. Gases de protección.
• 5.4. Materiales de aporte según AWS
• 5.5. Técnicas de los procesos de soldadura TIG.
• 5.6. Uniones con el proceso de soldadura TIG.', 4, 25, 'Planes y Programas de Educacion Tecnica EPJA 2023 (RM 1040/2022)'),
  ('CEA', 'Mecánica Industrial', 'Técnico Medio II', 3, 'MODALIDADES DE GRADUACIÓN', '', 1, 25, 'Planes y Programas de Educacion Tecnica EPJA 2023 (RM 1040/2022)'),
  ('CEA', 'Medicina Tradicional', 'Técnico Básico', 1, 'PRINCIPIOS Y FUNDAMENTOS DE LA MEDICINA TRADICIONAL ANCESTRAL BOLIVIANA', '• 1. CONTEXTUALIZACIÓN DE LOS CONOCIMIENTOS Y SABERES ANCESTRALES EN MEDICINA TRADICIONAL
• 1.1. Epistemología del Sur.
• 1.2. Conocimiento científico natural emergente.
• 1.3. Sentido común de la ciencia natural.
• 1.4. El dato histórico.
• 1.5. La salud en Tiwanaku.
• 1.6. La salud en el Incario.
• 1.7. Salud y enfermedad en el desarrollo de la medicina tradicional.
• 2. RITUALES ANCESTRALES EN SALUD INTERCULTURAL
• 2.1. La armonía con la Madre Tierra.
• 2.2. Calendario ritual agrícola y las festividades urbanas.
• 2.3. “Pensamiento” y “Sentimiento” en la Comprensión del Cuerpo Humano.', 1, 25, 'Planes y Programas de Educacion Tecnica EPJA 2023 (RM 1040/2022)'),
  ('CEA', 'Medicina Tradicional', 'Técnico Básico', 1, 'SISTEMAS BIOCOGNITIVOS TRADICIONALES DE PLANTAS MEDICINALES Y CONSERVACIÓN EN AMBIENTES NATURALES.', '• 1. INTRODUCCIÓN A SISTEMAS BIOCOGNITIVOS TRADICIONALES DE PLANTAS MEDICINALES
• 1.1. Caracterización de sistemas biocognitivos tradicionales de plantas medicinales.
• 1.2. Importancia de la dinámica funcional del sistema biocognitivo tradicional de plantas medicinales en el bienestar corporal-ambiental y la conservación.
• 1.3. Tipos de sistemas biocognitivos tradicionales de plantas medicinales en Bolivia.
• 2. APROVECHAMIENTO Y CONSERVACIÓN DE PLANTAS MEDICINALES EN AMBIENTES NATURALES.
• 2.1. Uso sostenible de las plantas medicinales nativas.
• 2. Recolección de plantas medicinales.
• 2.3. Dinámica, conservación, conocimiento y uso de la vegetación medicinal.
• 2.4. Especies de plantas medicinales nativas y sus propiedades.
• 2.5. Conservación, diversidad, conocimiento y uso de plantas medicinales nativas.
• 2.6. Repoblamiento de las plantas medicinales originarias o nativas.
• 2.7. Amenazas en la conservación de Plantas Medicinales Nativas.', 2, 25, 'Planes y Programas de Educacion Tecnica EPJA 2023 (RM 1040/2022)'),
  ('CEA', 'Medicina Tradicional', 'Técnico Básico', 2, 'ELEMENTOS MEDICINALES - CULTIVO, MANEJO Y PROCESAMIENTO DE PLANTAS MEDICINALES I', '• 1. LOS ELEMENTOS NATURALES EN LA MEDICINA TRADICIONAL
• 1.1. Fundamentos básicos sobre elementos naturales medicinales.
• 1.2. Importancia de las propiedades esenciales de los elementos medicinales.
• 1.3. Los elementos agua, tierra y aire en la cosmovisión andina – amazónica – chaqueña.
• 1.4. Recursos animales, vegetales, hongos, algas, microorganismos y minerales de la naturaleza en la medicina tradicional.
• 2. MANEJO Y PROCESAMIENTO DE PLANTAS MEDICINALES
• 2.1. Recolección, secado y almacenamiento de plantas medicinales.
• 2.2. Obtención de plantas medicinales en mercados.
• 2.3. Etapa de procesamiento primario de la materia prima.
• 2.4. Tratamiento de la materia prima según diferentes partes de la planta.
• 3. CULTIVO DE PLANTAS MEDICINALES I
• 3.1. Aspectos básicos del cultivo de plantas medicinales.
• 3.2. Los agroecosistemas de plantas medicinales como alternativas diversificadas y sostenibles.
• 3.3. Modelos de sistemas agroecológicos de plantas medicinales:
• 3.3.1. Huertos familiares agroecológicos.
• 3.3.2. Sistemas agroforestales.
• 3.4. Beneficios de los cultivos agroecológicos de plantas medicinales en la salud humana y la conservación.', 3, 25, 'Planes y Programas de Educacion Tecnica EPJA 2023 (RM 1040/2022)'),
  ('CEA', 'Medicina Tradicional', 'Técnico Básico', 2, 'ANATOMÍA, FISIOLOGÍA, BOTÁNICA DE PLANTAS MEDICINALES', '• 1. ESTRUCTURA CELULAR
• 2. MORFOLOGÍA Y ANATOMÍA DE ÓRGANOS VEGETALES
• 3. REPRODUCCIÓN VEGETAL
• 4. FUNCIONAMIENTO CELULAR
• 5. RELACIONES HÍDRICAS
• 6. NUTRICIÓN EN PLANTAS
• 7. FOTOSÍNTESIS
• 8. DESARROLLO EN LAS PLANTAS
• 9. BOTÁNICA TAXONÓMICA (PROCESO DE IDENTIFICACIÓN)
• 10. NOMENCLATURA BOTÁNICA
• 11. SISTEMÁTICA TAXONÓMICA DE LAS PLANTAS MEDICINALES', 4, 25, 'Planes y Programas de Educacion Tecnica EPJA 2023 (RM 1040/2022)'),
  ('CEA', 'Medicina Tradicional', 'Técnico Básico', 3, 'EMERGENTE', '• 1. CARACTERIZACIÓN Y COLECTA DE PLANTAS MEDICINALES POR REGIONES GEOGRÁFICAS (ELABORACIÓN DE HERBARIOS)
• 2. RECUPERACIÓN Y REPOBLACIÓN DE PLANTAS NATIVAS
• 3. RECUPERACIÓN Y RESIGNIFICACIÓN DE SABERES ANCESTRALES DE LA MEDICINA TRADICIONAL
• 4. IMPLEMENTACIÓN DE HUERTOS FAMILIARES AGROECOLÓGICOS
• 5. OTROS', 1, 25, 'Planes y Programas de Educacion Tecnica EPJA 2023 (RM 1040/2022)'),
  ('CEA', 'Medicina Tradicional', 'Técnico Auxiliar', 1, 'SALUD Y ENFERMEDAD DESDE LA COSMOVISIÓN DE LAS NACIONES Y PUEBLOS INDÍGENAS SALUD FAMILIAR COMUNITARIA INTERCULTURAL I', '• 1. SALUD Y ENFERMEDAD DESDE LA COSMOVISIÓN DE LAS NACIONES Y PUEBLOS INDÍGENAS ORIGINARIOS CAMPESINOS (NPIOC)
• 1.1. Estrategias de curación y/o sanación.
• 1.2. Los derechos de la Madre Tierra en relación a la salud de la comunidad.
• 1.3. Las Técnicas Curativas en el NPIOC.
• 2. SALUD FAMILIAR COMUNITARIA INTERCULTURAL I
• 2. 1. Los cuatro pilares.
• 2.1.1. Interculturalidad.
• 2.1.2. Integralidad.
• 2.1.3. Participación comunitaria.
• 2.1.4. Movilización social.
• 2.2. Identificación de las prestaciones de medicina tradicional incorporadas al SUS.
• 2.3. Modelos de Articulación de la Medicina Tradicional según carrera.', 1, 25, 'Planes y Programas de Educacion Tecnica EPJA 2023 (RM 1040/2022)'),
  ('CEA', 'Medicina Tradicional', 'Técnico Auxiliar', 1, 'SIGNOS Y SÍNTOMAS DE TRASTORNOS Y AFECCIONES - PREPARADOS MEDICINALES EN MEDICINA TRADICIONAL I', '• 1. SIGNOS Y SÍNTOMAS EN EL DESEQUILIBRIO CORPORAL I
• 1.1. Bases de anatomía humana en medicina tradicional.
• 1.2. Bases fundamentales de signos y síntomas de desequilibrio corporal.
• 1.3. Caracterización de desequilibrios corporales: orgánicos, emocionales, sociales, espacio-ambientes, religioso- sociales.
• 1.4. Factores que afectan el equilibrio corporal.
• 1.5. La enfermedad como desequilibrio corporal.
• 1.6. Clasificación de signos y síntomas de enfermedades.
• 1.7. La Limpia en la Medicina Tradicional.
• 1.8. Nociones Generales en Primeros Auxilios.
• 1.9. Kit de Medicina Tradicional.
• 2. TRASTORNOS Y AFECCIONES EN MEDICINA TRADICIONAL I
• 2.1. Los síndromes culturales.
• 2.2. Características de los trastornos y afecciones.
• 2.3. Tipificación de trastornos fisiológicos, nutricionales y mentales reconocidos en la medicina tradicional.
• 2.4. Factores que inciden en los trastornos fisiológicos, nutricionales y mentales reconocidos en la medicina tradicional.
• 2.5. Principales trastornos y afecciones en la medicina tradicional I (primer grupo de prestaciones de la medicina tradicional para el SUS).
• 3. PREPARADOS MEDICINALES Y FORMAS DE ADMINISTRACIÓN
• 3.1. Los Recursos Curativos en la Medicina Tradicional (vegetal, animal y mineral).
• 3.2. Características para la elaboración de los preparados medicinales.
• 3.2.1. Infraestructura básica.
• 3.2.2. Materiales e insumos.
• 3.2.3. Recomendaciones.
• 3.3. Formas de administración.
• 3.3.1. De administración oral.
• 3.3.2. De administración tópica en la mucosa oral.
• 3.3.3. De administración por vía inhalatoria.
• 3.4. Dosificación y efectos secundarios.
• 3.5. Precauciones.', 2, 25, 'Planes y Programas de Educacion Tecnica EPJA 2023 (RM 1040/2022)'),
  ('CEA', 'Medicina Tradicional', 'Técnico Auxiliar', 2, 'ETNOBOTÁNICA Y DISTRIBUCIÓN BIOGEOGRÁFICA DE LAS PLANTAS MEDICINALES EN BOLIVIA', '• 1. ETNOBOTÁNICA EN PLANTAS MEDICINALES
• 1.1. Botánica de plantas medicinales.
• 1.2. Plantas medicinales nativas e introducidas o exóticas.
• 1.3. Usos medicinales tradicionales de plantas en comunidades indígenas.
• 1.4. Técnicas de entrevistas para la recopilación de información de uso tradicional medicinal.
• 1.5. Procesamiento de plantas para herbarios y certificación del nombre científico.
• 2. DISTRIBUCIÓN BIOGEOGRÁFICA DE LAS PLANTAS MEDICINALES EN BOLIVIA
• 2. 1. Clasificación biogeográfica de las plantas medicinales: bioclimas.
• 2.2. Características determinantes para la clasificación de las Regiones Biogeográficas de Bolivia: Pisos Ecológicos.
• 2.3. Regiones biogeográficas de Bolivia. 2.3.1.. Región Amazónica. 2.3.2.. Región Brasileño-Paranaense.
• 2.3.3. Región Chaqueña.
• 2.3.4. Región Andina Tropical.
• 2.4. Factores ambientales determinantes de la distribución de las plantas medicinales.
• 2.5. Distribución ecológica de las plantas medicinales.
• 2.6. Dinámica de la vegetación medicinal.
• 2.7. Clasificación estructural de la vegetación: herbácea, leñosa.
• 2.8. Caracterización de la vegetación.', 3, 25, 'Planes y Programas de Educacion Tecnica EPJA 2023 (RM 1040/2022)'),
  ('CEA', 'Medicina Tradicional', 'Técnico Auxiliar', 2, 'CULTIVO DE PLANTAS MEDICINALES II', '• 1. LOS AGROECOSISTEMAS DE PLANTAS MEDICINALES COMO ALTERNATIVA DE PRODUCCIÓN SOSTENIBLE
• 2. BASES AGROECOLÓGICAS PARA EL MANEJO INTEGRAL HOLÍSTICO DE AGROECOSISTEMAS DE PLANTAS MEDICINALES
• 2.1. Manejo de la cubierta vegetativa.
• 2.2. Manejo de la fertilidad del suelo.
• 2.3. Manejo de mecanismos del reciclado de nutrientes.
• 2.4. Manejo de las poblaciones de plagas.
• 3. Agricultura familiar agroecológica en Bolivia.', 4, 25, 'Planes y Programas de Educacion Tecnica EPJA 2023 (RM 1040/2022)'),
  ('CEA', 'Medicina Tradicional', 'Técnico Auxiliar', 3, 'EMERGENTE', '• 1. PRÁCTICAS COMUNITARIAS PARA LA ELABORACIÓN DE PREPARADOS MEDICINALES Y SU APLICACIÓN EN TERAPIAS TRADICIONALES
• 2. LENGUA INDÍGENA ORIGINARIA EN LA MEDICINA TRADICIONAL.
• 3. RELACIONES HUMANAS EN SALUD INTERCULTURAL
• 4. PRÁCTICAS PARA LA ELABORACIÓN DE ABONOS ORGÁNICOS Y CONTROLADORES BIOLÓGICOS DE PLAGAS
• 5. OTROS', 1, 25, 'Planes y Programas de Educacion Tecnica EPJA 2023 (RM 1040/2022)'),
  ('CEA', 'Medicina Tradicional', 'Técnico Medio I', 1, 'BUENAS PRÁCTICAS PARA LA ELABORACIÓN DE PRODUCTOS NATURALES TRADICIONALES- SALUD FAMILIAR COMUNITARIA INTERCULTURAL II', '• 1. SALUD FAMILIAR COMUNITARIA INTERCULTURAL II
• 1.1. Herramientas de implementación de la Política SAFCI.
• 1.2. Educación para la vida.
• 1.3. Reorientación de los servicios.
• 1.4. Alianzas estratégicas.
• 1.5. Cartera de Servicios de Medicina Tradicional Ancestral Boliviana.
• 2. BUENAS PRÁCTICAS PARA LA ELABORACIÓN DE PRODUCTOS NATURALES TRADICIONALES
• 2.1. Los Recursos curativos vegetales.
• 2.2. Productos Naturales Tradicionales.
• 2.3. Buenas prácticas de elaboración.
• 2.4. Buenas prácticas de manufactura.
• 2.5. Gestión, control, aseguramiento y garantía de la calidad.', 1, 25, 'Planes y Programas de Educacion Tecnica EPJA 2023 (RM 1040/2022)'),
  ('CEA', 'Medicina Tradicional', 'Técnico Medio I', 1, 'PRODUCTOS MEDICINALES, PREPARADOS MAGISTRALES, ADMINISTRACIÓN Y EFECTOS TERAPÉUTICOS', '• 1. PREPARADOS MEDICINALES MAGISTRALES Y FORMAS DE ADMINISTRACIÓN
• 1.1. Plantas medicinales nativas e introducidas en el uso para los preparados magistrales.
• 1.2. Carácter de las plantas: Cálidas, Templadas y Frías.
• 1.3. Combinación de plantas medicinales según carácter, para diferentes trastornos.
• 1.4. Preparados: mates, jarabes, cremas, cataplasmas, cocido, vahos, vaporizaciones y otros.
• 2. PRODUCTOS MEDICINALES Y EFECTO TERAPEÚTICO
• 2.1. Elaboración de productos naturales en diferentes presentaciones.
• 2.2. Componentes activos.
• 2.3. Características generales, distribución en la naturaleza, estructura química, procedimientos generales de extracción, caracterización y dosificación.
• 2.4. Vías de administración.
• 2.5. Tipos de efecto terapéutico.
• 2.6. Dosificación y efectos secundarios.
• 2.7. Contraindicaciones y Precauciones.', 2, 25, 'Planes y Programas de Educacion Tecnica EPJA 2023 (RM 1040/2022)'),
  ('CEA', 'Medicina Tradicional', 'Técnico Medio I', 2, 'HERRAMIENTAS PARA EL REGISTRO DE SABERES ANCESTRALES Y CONOCIMIENTOS TRADICIONALES DE ETNOBIOLOGÍA', '• 1. METODOLOGÍA DE REGISTRO DEL CONOCIMIENTO ANCESTRAL
• 2. REGISTRO ESCRITO DEL CONOCIMIENTO ANCESTRAL
• 3. REGISTRO ORAL DEL CONOCIMIENTO ANCESTRAL
• 4. REGISTRO AUDIOVISUAL DEL CONOCIMIENTO ANCESTRAL', 3, 25, 'Planes y Programas de Educacion Tecnica EPJA 2023 (RM 1040/2022)'),
  ('CEA', 'Medicina Tradicional', 'Técnico Medio I', 2, 'ALIMENTACIÓN ANCESTRAL, TÉCNICAS TERAPÉUTICAS TRADICIONALES Y NATURALES CON LOS ELEMENTOS DE LA MEDICINA TRADICIONAL PRIMERA PARTE', '• 1. ALIMENTACIÓN ANCESTRAL PARA LA PREVENCIÓN DE TRASTORNOS Y AFECCIONES
• 1.1. ¿Qué es la alimentación?.
• 1.2. Alimentos ancestrales (Tipos de alimentos ancestrales).
• 1.3. Importancia de la alimentación para la prevención de afecciones.
• 1.4. Alimentación ancestral para diferentes afecciones o trastornos.
• 1.5. Resignificación de los alimentos ancestrales.
• 2. TÉCNICAS TERAPÉUTICAS TRADICIONALES Y NATURALES CON LOS ELEMENTOS DE LA MEDICINA TRADICIONAL PRIMERA PARTE
• 2.1. Diagnostico básico tradicional medicinal para implementar terapias tradicionales.
• 2.2. Estrategias terapéuticas naturales tradicionales para tratar y prevenir las afecciones fisiológicas orgánicas, nutricionales y mentales (psicológicas).
• 2.3. Tratamientos terapéuticos tradicionales con el elemento aire.
• 2.3.1. Ejercicios respiratorios según las afecciones a tratar.
• 2.4. Tratamientos terapéuticos con el elemento sol.
• 2.4.1. Tipos de baños de sol y baños de luz según las afecciones a tratar.
• 2.5. Tratamientos terapéuticos tradicionales con el elemento tierra.
• 2.5.1. Cataplasmas de barro, aplicaciones externas, internas y baños de barro.', 4, 25, 'Planes y Programas de Educacion Tecnica EPJA 2023 (RM 1040/2022)'),
  ('CEA', 'Medicina Tradicional', 'Técnico Medio I', 3, 'EMPRENDIMIENTO PRODUCTIVO', '• 1. ELABORACIÓN DE PRODUCTOS NATURALES EN BASE A PLANTAS MEDICINALES EN LABORATORIOS ARTESANALES MUNICIPALES, COMUNITARIOS O PARTICULARES
• 2. REGISTRO DE SABERES ANCESTRALES Y CONOCIMIENTOS TRADICIONALES REINSCRIPCIÓN Y NOTIFICACIÓN DE MODIFICACIÓN)', 1, 25, 'Planes y Programas de Educacion Tecnica EPJA 2023 (RM 1040/2022)'),
  ('CEA', 'Medicina Tradicional', 'Técnico Medio II', 1, 'GESTIÓN EN MEDICINA TRADICIONAL, MARCO NORMATIVO Y ARTICULACIÓN CON LA MEDICINA ACADÉMICA', '• 1. MARCO NORMATIVO EN SALUD ASOCIADO A MEDICINA TRADICIONAL
• 1.1. Instituciones constitucionales en medicina tradicional e interculturalidad.
• 1.2. Política de Salud Familiar Comunitaria Intercultural.
• 1.3. Sistema Único de Salud Intercultural.
• 1.4. Normas Específicas de Medicina Tradicional Ancestral Boliviana.
• 1.5. Medicina Tradicional en las GAD, GAM y GAIOC.
• 2. FUNDAMENTOS, HERRAMIENTAS Y MECANISMOS DE GESTIÓN EN MEDICINA TRADICIONAL
• 2.1. Marco Normativo para la Operativización de la Medicina Tradicional en el SUS.
• 2.2. Programa de Articulación Complementaria de la Medicina Tradicional.
• 2.3. Cartera de Servicios en primer y segundo nivel de atención.
• 3. ARTICULACIÓN DE LA MEDICINA TRADICIONAL Y LA MEDICINA ACADÉMICA
• 3.1. Norma nacional de caracterización de establecimiento de salud.
• 3.2. Herramientas de seguimiento y articulación de la medicina tradicional.', 1, 25, 'Planes y Programas de Educacion Tecnica EPJA 2023 (RM 1040/2022)'),
  ('CEA', 'Medicina Tradicional', 'Técnico Medio II', 1, 'SIGNOS Y SÍNTOMAS DE TRASTORNOS Y AFECCIONES EN MEDICINA TRADICIONAL II', '• 1. SIGNOS Y SÍNTOMAS EN EL DESEQUILIBRIO CORPORAL II
• 1.1. Técnicas básicas de identificación de signos y síntomas de desequilibrio corporal de la medicina tradicional.
• 1.2. Recursos terapéuticos de la medicina tradicional para tratamientos de desequilibrio corporal: orgánicos, espirituales, sociales y míticos.
• 1.3. Estrategias de prevención de la medicina tradicional de los signos y síntomas de enfermedades con plantas medicinales.
• 2. TRASTORNOS Y AFECCIONES EN MEDICINA TRADICIONAL II
• 2.1. Principales trastornos y afecciones en la medicina tradicional II (segundo grupo de prestaciones de la medicina tradicional para el SUS).
• 2.2. Las afecciones mentales (psíquicas: ansiedad, depresión, etc.) y sus repercusiones sobre la salud.
• 2.3. Sistemas de organización etnomédica y carreras reconocidas en el ámbito de la medicina tradicional para el tratamiento de trastornos y afecciones.', 2, 25, 'Planes y Programas de Educacion Tecnica EPJA 2023 (RM 1040/2022)'),
  ('CEA', 'Medicina Tradicional', 'Técnico Medio II', 2, 'ALIMENTACIÓN ANCESTRAL Y TÉCNICAS TERAPÉUTICAS TRADICIONALES NATURALES CON LOS ELEMENTOS DE LA MEDICINA TRADICIONAL SEGUNDA PARTE', '• 1. TÉCNICAS TERAPÉUTICAS TRADICIONALES CON LOS ELEMENTOS DE LA MEDICINA TRADICIONAL
• 1.1. Tratamientos terapéuticos tradicionales con el elemento agua.
• 1.1.1. Hidroterapias termales según las afecciones a tratar: frotaciones, baños, compresas, envolturas, chorros o afusiones, lavados de sangre.
• 1.2. Terapias biocognitivas, bioenergéticas, biomagnética para afecciones específicas.
• 1.3. Consideraciones sobre riesgos por la mala práctica de usos terapéuticos.
• 2. ALIMENTACIÓN ANCESTRAL COMO TERAPIA PARA TRASTORNOS Y AFECCIONES
• 2.1. La alimentación como base del tratamiento de afecciones (Relación entre alimentos y afecciones o dolencias).
• 2.2. Incidencia de afecciones principales en Bolivia (ej. presión alta – región andina, zonas bajas - malaria).
• 2.3. Alternativas alimentarias ancestrales para el tratamiento de afecciones.
• 2.4. Formas de preparación de alimentos ancestrales.', 3, 25, 'Planes y Programas de Educacion Tecnica EPJA 2023 (RM 1040/2022)'),
  ('CEA', 'Medicina Tradicional', 'Técnico Medio II', 2, 'HERRAMIENTAS Y MECANISMOS DE GESTIÓN EN MEDICINA TRADICIONAL', '• 1. PROCEDIMIENTOS DE REGISTRO DE PRODUCTOS NATURALES TRADICIONALES ARTESANALES
• 1.1. Requisitos para la inscripción o reinscripción de Producto Natural Tradicional.
• 1.2. Requisitos para la calificación de Producto Natural Tradicional.
• 1.3. Procedimiento para el registro y calificación de producto natural tradicional.
• 1.4. Parámetros para el control de calidad de producto natural tradicional artesanal.
• 2. ELABORACIÓN DE FICHA TÉCNICA DEL PRODUCTO Y FICHA TÉCNICA BOTÁNICA DEL MATERIAL VEGETAL
• 3. IMPLEMENTACIÓN Y MANEJO DE LABORATORIOS TRADICIONALES ARTESANALES.
• 3.1. Adecuación de laboratorios artesanales.
• 3.2. Buenas prácticas de manufactura y almacenamiento.
• 3.3. Requisitos para el Registro de Laboratorios Artesanales.
• 3.4. Procedimientos para el registro de laboratorios artesanales (inscripción, reinscripción y notificación de modificación).
• 4. REGISTRO ÚNICO DE MEDICINA TRADICIONAL ANCESTRAL BOLIVIANA
• 4.1. Cuaderno de Registro de Servicios de Medicina Tradicional.
• 4.2. Formulario de Referencia y Contrareferencia.
• 4.3. Formulario mensual de reporte de prestaciones de Medicina Tradicional.
• 4.4. Informes y registros de atención.', 4, 25, 'Planes y Programas de Educacion Tecnica EPJA 2023 (RM 1040/2022)'),
  ('CEA', 'Medicina Tradicional', 'Técnico Medio II', 3, 'MODALIDADES DE GRADUACIÓN', '', 1, 25, 'Planes y Programas de Educacion Tecnica EPJA 2023 (RM 1040/2022)'),
  ('CEA', 'Parvularia', 'Técnico Básico', 1, 'CUIDADOS DEL NIÑO EN SUS PRIMEROS AÑOS DE VIDA BASES BIOLÓGICAS DEL DESARROLLO PRE – PERI –POST NATAL', '• 1. DESARROLLO PRENATAL
• 1.1. La fecundación, etapas del embarazo.
• 1.2. Etapa embrionaria.
• 1.3. Etapa fetal.
• 1.4. La maternidad y sus cuidados.
• 1.5. Malformaciones congénitas.
• 1.6. El aborto y consecuencias.
• 2. PARTO Y SUS INCIDENCIAS EN EL RECIÉN NACIDO
• 2.1. Tipos de parto.
• 2.1.1. Natural.
• 2.1.2. Cesárea.
• 2.1.3. Acuático.
• 2.1.4. Inducido y otros.
• 2.2. Test de Apgar y su importancia.
• 3. CUIDADOS DEL RECIÉN NACIDO
• 3.1. Cuidado e higiene del cordón umbilical.
• 3.2. El baño.
• 3.3. Alimentación – lactancia.
• 3.4. Cambio de pañal.
• 3.5. Aspectos básicos del sueño.
• 3.6. Importancia de los lazos afectivos para favorecer al apego y posterior desarrollo.
• 3.7. Importancia de los sonidos y colores para estimulación inicial.', 1, 25, 'Planes y Programas de Educacion Tecnica EPJA 2023 (RM 1040/2022)'),
  ('CEA', 'Parvularia', 'Técnico Básico', 1, 'TEORÍAS DEL APRENDIZAJE I FUNDAMENTOS PEDAGÓGICOS DE LA EDUCACIÓN PARVULARIA', '• 1. INTRODUCCIÓN DE LA EDUCACIÓN PARVULARIA
• 1.1. Definición del párvulo.
• 1.2. Características y tipos de centros infantiles.
• 1.3. Funciones del educador (a) parvularia.
• 1.4. Características del/la educadora Parvularia.
• 2. TEORÍAS DEL DESARROLLO DEL APRENDIZAJE
• 2.1. Teoría Piaget.
• 2.2. Sigmund Freud.
• 2.3. Erick Erickson.
• 2.4. Vygotsky.
• 2.5. Otras teorías.
• 3. PRINCIPALES REPRESENTANTES PEDAGÓGICOS EN LA EDUCACIÓN INFANTIL
• 3.1. Historia del nivel inicial y los precursores de la educación Parvularia.
• 3.2. Robert Owen.
• 3.3. Friederich Froebel.
• 3.4. Rosa y Carolina Agassi.
• 3.5. María Montessori.
• 3.6. Ovide Decroly y otros.
• 4. EL JUEGO Y EL APRENDIZAJE
• 4.1. El juego y la educación infantil.
• 4.2. Importancia del juego.
• 4.3. Tipos de juego.
• 4.4. Exploración e imitación en el aprendizaje temprano.', 2, 25, 'Planes y Programas de Educacion Tecnica EPJA 2023 (RM 1040/2022)'),
  ('CEA', 'Parvularia', 'Técnico Básico', 2, 'ÁREAS DEL APRENDIZAJE INFANTIL I PSICOLOGÍA DEL DESARROLLO EVOLUTIVO DE 0 – 2 AÑOS', '• 1. BASES DEL DESARROLLO HUMANO
• 1.1. Psicología evolutiva.
• 1.2. Etapas de la psicología evolutiva. 1.3. Factores incidentes en el desarrollo.
• 1.3.1. Socio-ambientales.
• 1.3.2. Bio-hereditarios y otros.
• 2. ÁREAS DEL DESARROLLO HUMANO
• 2.1. Área social afectiva.
• 2.2. Área del lenguaje.
• 2.3. Área cognitiva.
• 2.4. Área motriz.', 3, 25, 'Planes y Programas de Educacion Tecnica EPJA 2023 (RM 1040/2022)'),
  ('CEA', 'Parvularia', 'Técnico Básico', 2, 'PSICOMOTRICIDAD', '• 1. PSICOMOTRICIDAD
• 1.1. Definición.
• 1.2. Áreas de la psicomotricidad: esquema corporal, lateralidad, estructuración espacial, tiempo y ritmo, equilibrio, motricidad gruesa y motricidad fina.
• 1.3. Importancia del desarrollo psicomotor en los primeros años de vida.
• 2. MOTRICIDAD
• 2.1. Motricidad fina.
• 2.2. Motricidad gruesa.
• 2.3. Actividades para estimular el área de la motricidad.
• 2.4. Importancia de la motricidad fina en la etapa de aprestamiento.
• 2.5. Técnicas grafo plásticas para el desarrollo de la motricidad fina.
• 3. ETAPAS DEL DESARROLLO PSICOMOTOR
• 3.1. Leyes del desarrollo psicomotor.
• 3.2. Desarrollo psicomotor en el primer año de vida.
• 3.3. Desarrollo psicomotor de 1 a 5 años.
• 3.4. Evaluación psicomotriz.
• 3.5. Trastornos del desarrollo psicomotor.', 4, 25, 'Planes y Programas de Educacion Tecnica EPJA 2023 (RM 1040/2022)'),
  ('CEA', 'Parvularia', 'Técnico Básico', 3, 'EMERGENTE', '• 1. ARTE Y EXPRESIÓN CORPORAL.
• 2. ARTES CORPORALES, ESCÉNICAS Y EXPRESIÓN CREATIVA.
• 3. SENSIBILIZACIÓN Y CUIDADO DE LA MADRE TIERRA EN NIÑOS DE 0 A 6 AÑOS.
• 4. IDIOMA ORIGINARIO.
• 5. OTROS', 1, 25, 'Planes y Programas de Educacion Tecnica EPJA 2023 (RM 1040/2022)'),
  ('CEA', 'Parvularia', 'Técnico Auxiliar', 1, 'RAZONAMIENTO VERBAL TALLER DE LENGUAJE Y EXPRESIÓN ORAL', '• 1. DIDÁCTICA DE LA LITERATURA INFANTIL
• 1.1. Características de la literatura infantil.
• 1.2. Importancia de la lectura en los primeros años de vida.
• 1.3. Aspectos didácticos para incentivar la lectura.
• 2. PRODUCCIÓN DE TEXTOS INFANTILES
• 2.1. El cuento.
• 2.2. Partes del cuento.
• 2.3. Elementos del cuento.
• 2.4. Importancia del cuento en la infancia.
• 2.5. Redacción y elaboración de cuentos infantiles.
• 3. ORIENTACIONES SOBRE LAS MODALIDADES DE TITULACIÓN
• 3.1. Emprendimiento productivo.
• 3.2. Innovación tecnológica.
• 3.3. Práctica laboral comunitaria.
• 3.4. Saberes y conocimientos ancestrales.', 1, 25, 'Planes y Programas de Educacion Tecnica EPJA 2023 (RM 1040/2022)'),
  ('CEA', 'Parvularia', 'Técnico Auxiliar', 1, 'ÁREAS DEL APRENDIZAJE INFANTIL II PSICOLOGÍA DEL DESARROLLO EVOLUTIVO 2 – 4 AÑOS', '• 1. DESARROLLO PSICOSOCIAL
• 1.1. Definiciones del desarrollo psicosocial.
• 1.2. Emociones, temperamento, conducta.
• 1.3. Primeros signos de la emoción: llanto y sonrisa.
• 1.4. Etapas del desarrollo psicosocial según Erickson durante la primera infancia.
• 2. DESARROLLO PSICOSEXUAL SEGÚN SIGMUND FREUD
• 2.1. Desarrollo psicosexual según Sigmund Freud.
• 2.2. Complejo de Electra.
• 2.3. Complejo de Edipo.
• 3. DESARROLLO FÍSICO MOTOR
• 3.1. Patrones del crecimiento: peso, talla, nutrición, etc.
• 3.2. Reflejos neonatales.
• 3.3. Desarrollo cognitivo.
• 4. ESTADIOS DEL DESARROLLO (PIAGET)
• 4.1. Desarrollo sensorial: visual, auditiva, táctil, y gustativa.
• 4.2. Aspectos perceptivos, motrices, cognitivos, lingüísticos y sociales.', 2, 25, 'Planes y Programas de Educacion Tecnica EPJA 2023 (RM 1040/2022)'),
  ('CEA', 'Parvularia', 'Técnico Auxiliar', 2, 'CRECIMIENTO DEL NIÑO HASTA LOS 6 AÑOS I ESTIMULACIÓN TEMPRANA, TÉCNICAS Y ESTRATEGIAS DE 0 – 2 AÑOS', '• 1. ESTIMULACIÓN TEMPRANA DE 0 A 2 AÑOS
• 1.1. Definición y objetivos.
• 1.2. Áreas del desarrollo.
• 1.2.1. Área motriz (motricidad fina adaptativa y motricidad gruesa).
• 1.2.2. Área audición – lenguaje.
• 1.2.3. Área cognitiva.
• 1.2.4. Área personal - social.
• 2. ESTIMULACIÓN TEMPRANA DE 0 A 2 AÑOS
• 2.1. Estimulación motriz de 0 a 2 años.
• 2.2. Estimulación cognitiva de 0 a 2 años.
• 2.3. Estimulación del habla y el lenguaje de 0 a 2 años.
• 2.4. Estimulación socio afectiva de 0 a 2 años.
• 2.5. Estimulación integral del desarrollo infantil de 0 a 2 años.', 3, 25, 'Planes y Programas de Educacion Tecnica EPJA 2023 (RM 1040/2022)'),
  ('CEA', 'Parvularia', 'Técnico Auxiliar', 2, 'TEORÍAS DEL APRENDIZAJE II DIDÁCTICA DE LA EDUCACIÓN PARVULARIA', '• 1. INTRODUCCIÓN A LA DIDÁCTICA
• 1.1. Definiciones de didáctica.
• 1.2. Principios didácticos.
• 1.3. Elementos didácticos.
• 2. PRINCIPALES ESTRATEGIAS DIDÁCTICAS
• 2.1. Estrategias de organización.
• 2.2. Estrategias de planificación.
• 2.3. Estrategias de evaluación.
• 2.4. Técnicas y procedimientos didácticos y otros.
• 3. PRINCIPALES MÉTODOS DIDÁCTICOS
• 3.1. Montessori.
• 3.2. Glen Doman (bit lectura, bit enciclopédico, bit matemático).
• 3.3. Waldorf.
• 3.4. Regletas Cuisinaire.', 4, 25, 'Planes y Programas de Educacion Tecnica EPJA 2023 (RM 1040/2022)'),
  ('CEA', 'Parvularia', 'Técnico Auxiliar', 3, 'EMERGENTE', '• 1. ELABORACIÓN Y CONSTRUCCIÓN DE MATERIALES DIDÁCTICOS
• 2. MISCELÁNEA DE RECURSOS EDUCATIVOS: TÉCNICAS DE APLICACIÓN GRAFO PLÁSTICA
• 3. MANUALIDADES
• 4. DIDÁCTICA DE LA LECTO ESCRITURA
• 5. INICIACIÓN AL RAZONAMIENTO LÓGICO MATEMÁTICO
• 6. NEURO CIENCIAS Y NEURO DIDÁCTICA
• 7. OTROS', 1, 25, 'Planes y Programas de Educacion Tecnica EPJA 2023 (RM 1040/2022)'),
  ('CEA', 'Parvularia', 'Técnico Medio I', 1, 'EL NIÑOS COMO SUJETO DE DERECHOS I EDUCACIÓN INCLUSIVA', '• 1. LA INCLUSIÓN EN EL ÁMBITO EDUCATIVO
• 1.1. Educación Inclusiva según la Ley 070 y Ley 223.
• 1.2. Definiciones de inclusión, integración y segregación.
• 2. EDUCACIÓN ESPECIAL
• 2.1. Definición de discapacidad según la Ley Nº 223, Ley General para personas con Discapacidad.
• 3. NECESIDADES EDUCATIVAS ESPECIALES
• 3.1. Definición.
• 3.2. Clasificación.
• 3.2.1. Permanentes:
• 3.2.1.1. Tipos de discapacidad.
• Físico.
• Motor.
• Intelectual / Mental-Psíquico.
• Sensorial: auditivo-visual.
• 3.2.2. Transitorios
• Dificultades del aprendizaje.
• Dislalia, dislexia, discalculia y otros.
• Trastornos y alteraciones de la conducta.
• Atención dispersa TDHA.
• 4. ADAPTACIONES CURRICULARES
• 4.1. Definición y su importancia.
• 4.2. Clasificación de las adaptaciones curriculares.', 1, 25, 'Planes y Programas de Educacion Tecnica EPJA 2023 (RM 1040/2022)'),
  ('CEA', 'Parvularia', 'Técnico Medio I', 1, 'ÁREAS DEL APRENDIZAJE INFANTIL III PSICOLOGÍA DEL DESARROLLO EVOLUTIVO DE 4 – 6 AÑOS', '• 1. ASPECTOS COMUNICATIVOS, SOCIALES Y AFECTIVOS
• 1.1. Evolución del lenguaje.
• 1.1.1. Fonética.
• 1.1.2. Fonológico.
• 1.1.3. Semántico.
• 1.1.4. Morfológico.
• 1.1.5. Sintáctico.
• 1.1.6. Pragmático.
• 1.2. Signos de alteraciones en el lenguaje.
• 2. HABILIDADES SOCIALES
• 2.1. Aspectos perceptivos, sensoriales, cognitivos, lingüísticos y sociales.
• 2.2. Desarrollo de la personalidad.
• 2.3. Desarrollo emocional.
• 2.4. Adquisición de hábitos en torno a la autonomía, la curiosidad, la observación, la experimentación, la imitación, la aceptación de normas y de límites.', 2, 25, 'Planes y Programas de Educacion Tecnica EPJA 2023 (RM 1040/2022)'),
  ('CEA', 'Parvularia', 'Técnico Medio I', 2, 'CRECIMIENTO DEL NIÑO HASTA LOS 6 AÑOS II ESTIMULACIÓN TEMPRANA TÉCNICAS Y ESTRATEGIAS DE 2 A 4 AÑOS', '• 1. ESTIMULACIÓN TEMPRANA DE 2 A 4 AÑOS
• 1.1. Definición y objetivos.
• 1.2. Áreas del desarrollo.
• 1.3. Área motriz: (motricidad fina y motricidad gruesa).
• 1.3.1. Área lenguaje.
• 1.3.2. Área cognitiva.
• 1.3.3. Área personal - social.
• 2. ESTIMULACIÓN TEMPRANA DE 2 A 4 AÑOS
• 2.1. Estimulación motriz de 2 a 4 años.
• 2.2. Estimulación cognitiva de 2 a 4 años.
• 2.3. Estimulación del lenguaje de 2 a 4 años.
• 2.4. Estimulación socioafectiva de 2 a 4 años.
• 2.5. Rabietas.
• 2.6. Disciplina.
• 2.7. Normas y reglas.
• 2.8. Actividades.', 3, 25, 'Planes y Programas de Educacion Tecnica EPJA 2023 (RM 1040/2022)'),
  ('CEA', 'Parvularia', 'Técnico Medio I', 2, 'TEORÍAS DEL APRENDIZAJE II BASES FUNDAMENTALES DEL CURRICULUM DE INICIAL', '• 1. BASES Y FINES DEL SISTEMA EDUCATIVO
• 1.1. Estructura del sistema educativo.
• 1.2. Lineamientos de educación inicial en familia comunitaria escolarizada y no escolarizada.
• 2. CURRÍCULO EN EDUCACIÓN INICIAL EN FAMILIA COMUNITARIA NO ESCOLARIZADA
• 2.1. Componente del desarrollo psicomotriz.
• 2.2. Componente del desarrollo socioafectivo.
• 2.3. Componente del desarrollo espiritual.
• 2.4. Componente del desarrollo cognitivo – lingüístico.
• 2.5. Estrategias metodológicas de planificación no escolarizada.
• 3. CURRÍCULO EN EDUCACIÓN INICIAL EN FAMILIA COMUNITARIA ESCOLARIZADA
• 3.1. Campos y áreas de educación inicial.
• 3.2. Comunidad y sociedad.
• 3.3. Cosmos y pensamiento.
• 3.4. Ciencia tecnología y producción.
• 3.5. Vida tierra y territorio.
• 3.6. Estrategias metodológicas de planificación escolarizada.
• 3.7. La planificación en educación parvularia.
• 3.7.1. Mensual.
• 3.7.2. Semanal.
• 3.7.3. Diaria.', 4, 25, 'Planes y Programas de Educacion Tecnica EPJA 2023 (RM 1040/2022)'),
  ('CEA', 'Parvularia', 'Técnico Medio I', 3, 'EMPRENDIMIENTO PRODUCTIVO', '', 1, 25, 'Planes y Programas de Educacion Tecnica EPJA 2023 (RM 1040/2022)'),
  ('CEA', 'Parvularia', 'Técnico Medio II', 1, 'EL NIÑO COMO SUJETO DE DERECHOS II LEYES Y NORMATIVAS BASE FUNDAMENTAL DE LA ATENCIÓN INTEGRAL AL NIÑO', '• 1. CONSTITUCIÓN POLÍTICA DEL ESTADO
• 1.1. Bases fundamentales del Estado, derecho, deberes y garantías.
• 1.2. Ley 548, Código Niño, Niña y Adolescente.
• 1.3. Disposiciones generales: derechos garantías, deberes y protección de las niñas, niños y adolescentes.
• 1.4. Derechos y deberes.
• 1.5. Sistema plurinacional de protección integral de la niña, niño y adolescente (SIPPROINNA): políticas, programas, medidas, entidades de atención y sanciones.
• 2. LEY 045, LEY CONTRA EL RACISMO Y TODA FORMA DE DISCRIMINACIÓN
• 2.1. Objetivos de la ley 045.
• 2.2. Definiciones Art. 5 ley 045.
• 2.3. Prevención y educación Art. 6 ley 045.
• 2.4. Delitos contra la dignidad del ser humano.', 1, 25, 'Planes y Programas de Educacion Tecnica EPJA 2023 (RM 1040/2022)'),
  ('CEA', 'Parvularia', 'Técnico Medio II', 1, 'ÁREAS DEL APRENDIZAJE INFANTIL IV EVALUACIÓN E INTERVENCIÓN EN EL DESARROLLO', '• 1. ANAMNESIS
• 1.1. Importancia de la anamnesis.
• 1.2. Aspectos básicos para el llenado.
• 1.3. Importancia de la información fidedigna.
• 1.4. La familia como fuente de información.
• 2. ESCALA ABREVIADA DEL DESARROLLO DE NELSON ORTIZ P.
• 2.1. Evaluación de motricidad gruesa.
• 2.2. Evaluación de motricidad fina adaptativa.
• 2.3. Evaluación de audición y lenguaje
• 2.4. Evaluación área personal y social.
• 2.5. Parámetros normativos para la evaluación del desarrollo de niños menores de 60 meses.
• 2.6. Preparación/Elaboración de materiales.
• 2.7. Aspectos para la elaboración de informes.', 2, 25, 'Planes y Programas de Educacion Tecnica EPJA 2023 (RM 1040/2022)'),
  ('CEA', 'Parvularia', 'Técnico Medio II', 2, 'CRECIMIENTO DEL NIÑO HASTA LOS 6 AÑOS III ESTIMULACIÓN TEMPRANA TÉCNICAS Y ESTRATEGIAS', '• 1. ESTIMULACIÓN TEMPRANA DE 4 A 6 AÑOS
• 1.1. Definición y objetivos.
• 1.2. Áreas del desarrollo.
• 1.2.1. Área motriz (motricidad fina a y motricidad gruesa).
• 1.2.2. Área lenguaje.
• 1.2.3. Área cognitiva.
• 1.2.4. Área personal - social.
• 2. ESTIMULACIÓN TEMPRANA DE 4 A 6 AÑOS
• 2.1. Estimulación motriz de4 a 6 años.
• 2.2. Estimulación cognitiva de 4 a 6 años.
• 2.3. Estimulación del el lenguaje de 4 a 6 años.
• 2.4. Estimulación socioafectiva de 4 a 6 años.
• 2.5. Estimulación integral del desarrollo infantil de 4 a 6 años.', 3, 25, 'Planes y Programas de Educacion Tecnica EPJA 2023 (RM 1040/2022)'),
  ('CEA', 'Parvularia', 'Técnico Medio II', 2, 'SALUD INFANTIL, PRIMEROS AUXILIOS Y NUTRICIÓN', '• 1. ATENCIÓN INTEGRAL DE ENFERMEDADES PREVALENTES EN LA INFANCIA
• 1.1. Control del niño sano (peso, talla y vacunas).
• 1.2. Enfermedades diarreicas agudas.
• 1.3. Enfermedades respiratorias agudas.
• 1.4. Fiebre – uso del termómetro.
• 1.5. Dolor de oído.
• 1.6. Cólicos.
• 1.7. Infecciones bacterianas y virales.
• 2. DEFINICIONES INICIALES SOBRE PRIMEROS AUXILIOS
• 2.1. Los primeros auxilios y su importancia.
• 2.2. Emergencia y Urgencia.
• 2.3. Definición de asepsia – antisepsia.
• 2.4. Botiquín de primeros auxilios.
• 3. REACCIONES INMEDIATAS A ACCIDENTES COMUNES
• 3.1. Fiebre.
• 3.2. Hemorragias.
• 3.3. Quemaduras.
• 3.4. Fracturas.
• 3.5. Luxaciones.
• 3.6. Esguinces.
• 3.7. Cuerpos extraños.
• 3.8. Atragantamientos, obstrucciones de vía aérea por cuerpo extraño.
• 3.9. Maniobra HEIMLICH.
• 3.10. Transporte de heridos.
• 4. NUTRICIÓN
• 4.1. Detección y prevención de deficiencias nutricionales.
• 4.2. Salud y nutrición.
• 4.3. Higiene y manipulación de Alimentos.
• 4.4. Anemias.
• 4.5. Estreñimiento.
• 46. Parásitosis.
• 4.7. Alergias e intolerancias.
• 5. ALIMENTACIÓN DEL NIÑO PÁRVULO
• 5.1. Tipo de alimentos.
• 5.2. Alimentación complementaria.
• 5.3. Alimentación de 1 a 2 años.
• 5.4. Alimentación de 2 a 6 años.', 4, 25, 'Planes y Programas de Educacion Tecnica EPJA 2023 (RM 1040/2022)'),
  ('CEA', 'Parvularia', 'Técnico Medio II', 3, 'MODALIDAD DE GRADUACIÓN', '', 1, 25, 'Planes y Programas de Educacion Tecnica EPJA 2023 (RM 1040/2022)'),
  ('CEA', 'Secretariado Ejecutivo', 'Técnico Básico', 1, 'GESTIÓN SECRETARIAL I - A', '• 1. PERFIL SECRETARIAL
• 1.1. ¿Qué es el secretariado?.
• 1.1.1. Cualidades del perfil secretarial.
• 1.2. Principios de carácter general.
• 1.2.1. Dignidad.
• 1.2.2. Integridad.
• 1.2.3. Código deontológico Secretarial.
• 1.3. Cuidado del aspecto personal.
• 1.3.1. Imagen personal.
• 1.3.2. El vestuario.
• 1.3.3. Los modales.
• 1.3.4. Actitudes.
• 2. FORMACIÓN PROFESIONAL
• 2.1. Funciones básicas secretarial.
• 2.2. Formación de la(el) secretaria(o).
• 2.2.1. Conocimientos tecnológicos.
• 2.2.2. Conocimientos de diversas áreas.
• 2.3. Desarrollo de capacidades.
• 2.3.1. Iniciativa y capacidad de trabajo.
• 2.3.2. Capacidad de trabajo en equipo.
• 2.3.3. Capacidad de trabajo bajo presión.
• 2.3.4. Capacidad de adaptación.
• 2.3.5. Capacidad de toma de decisiones.
• 2.3.6. Disponibilidad de tiempo.
• 2.4. Las relaciones sociales.
• 2.4.1. El entorno laboral con el público interno, externo y mixto.
• 3. LA ORGANIZACIÓN DEL TRABAJO
• 3.1. Organización de la jornada laboral.
• 3.1.1. Cómo organizarse al inicio de jornada.
• 3.1.2. Cómo organizarse al final de la jornada.
• 3.1.3. Los recordatorios: diarios, semanales y mensuales, calendarios y otros.
• 3.2. Organización de las visitas.
• 3.2.1. Tipos de visitantes.
• 3.2.2. La relación con las visitas.
• 3.2.3. Concertar una entrevista.
• 3.2.4. Cancelación de una cita.
• 4. SERVICIOS DE COMUNICACIÓN
• 4.1. La comunicación telefónica.
• 4.1.1. Importancia de la comunicación telefónica.
• 4.1.2. Cualidades de la voz telefónica.
• 4.1.3. El uso correcto del teléfono.
• 4.1.4. Cómo atender las llamadas.
• 4.1.5. Transferir una llamada.
• 4.1.6. Clasificación de llamadas.
• 4.1.7. Etiqueta del teléfono fijo y celular.
• 4.2. La comunicación por redes sociales.
• 4.2.1. WhatsApp.
• 4.2.2. Redes internas.
• 4.2.3. Otras redes.
• 5. CALIGRAFÍA PALMER
• 5.1. Postura del cuerpo, manos y dedos.
• 5.2. Ejercicios musculares.
• 5.3. Ejercicios de letras minúsculas y mayúsculas.
• 5.3.1. Aplicación práctica.', 1, 25, 'Planes y Programas de Educacion Tecnica EPJA 2023 (RM 1040/2022)'),
  ('CEA', 'Secretariado Ejecutivo', 'Técnico Básico', 1, 'GRAMÁTICA NORMATIVA', '• 1. NOCIONES GENERALES DE GRAMÁTICA
• 1.1. Gramática normativa.
• 2. LENGUAJE Y COMUNICACIÓN
• 2.1. Definición de lenguaje y comunicación.
• 2.2. Elementos de la comunicación.
• 2.3. Formas de comunicación.
• 3. COMPOSICIÓN Y REDACCIÓN
• 3.1. La composición y sus elementos.
• 3.2. La redacción y sus elementos. 3.3 Narración y descripción.
• 4. EL PÁRRAFO
• 4.1. Construcción del párrafo.
• 4.1.1. Frases y oraciones.
• 4.2. Los conectores y su función en la construcción del párrafo.
• 4.2.1. Adición.
• 4.2.2. Comparación.
• 4.2.3. Contrastivos.
• 4.2.4. Implicación.
• 4.2.5. Temporalidad.
• 4.2.6. La preposición.
• 4.2.7. La conjunción.
• 4.3. Los signos de puntuación para la construcción del párrafo.
• 4.4. Concordancia en la construcción del párrafo.
• 5. CLASIFICACIÓN DE LAS PALABRAS POR SU SEMEJANZA
• 5.1. Palabras sinónimas, antónimas, parónimas y homónimas.
• 5.2. Ortografía de las palabras parónimas (homófonas).
• 6. PRÁCTICAS DE RECUPERACIÓN ORTOGRÁFICA
• 6.1. Acentuación tópica, diacrítica y separativa o disolvente.
• 6.2. Recuperación y fijación de los fonemas en función a la frecuencia de errores.
• 6.2.1. B y V.
• 6.2.2. G y J.
• 6.2.3. Escritura literal de los adjetivos numerales.
• 6.2.4. C, S y Z.
• 6.2.5. H, R, RR y X.
• 6.2.6. Uso correcto de las letras mayúsculas.
• 7. PALABRAS QUE SE ESCRIBEN UNIDAS O SEPARADAS SEGÚN SU SIGNIFICADO
• 7.1. Palabras que siempre se escriben unidas.
• 7.2. Palabras que siempre se escriben separadas.
• 7.3. Palabras que se escriben unidas y separadas.', 2, 25, 'Planes y Programas de Educacion Tecnica EPJA 2023 (RM 1040/2022)'),
  ('CEA', 'Secretariado Ejecutivo', 'Técnico Básico', 2, 'DOCUMENTOS MERCANTILES Y DERECHO LABORAL', '• 1. DOCUMENTOS MERCANTILES
• 1.1. Nociones generales.
• 1.2. Requisitos legales.
• 1.3. Aspectos formales.
• 1.4. Cheques.
• 1.4.1. Definición.
• 1.4.2. Clasificación.
• 1.4.3. Llenado.
• 1.5. Documentos de Crédito.
• 1.5.1. Vale.
• 1.5.2. Pagaré.
• 1.5.3. Carta de crédito.
• 1.5.4. Tarjetas de crédito.
• 1.5.5. Letra de cambio.
• 1.5.6. Fianza bancaría.
• 1.6. Recibos y facturas.
• 1.6.1. Definición.
• 1.6.2. Clasificación.
• 1.6.3. Elaboración y/o llenado.
• 2. DERECHO LABORAL
• 2.1. Constitución Política del Estado.
• 2.2. Ley General del Trabajo.
• 2.2.1. Disposiciones generales.
• 2.2.1.1. Días hábiles para el trabajo.
• 2.2.1.2. Trabajo doméstico.
• 2.2.1.3. Jornada laboral.
• 2.2.1.4. Descansos anuales.
• 2.2.2. Inamovilidad funcional.
• 2.2.3. Desahucio.
• 2.2.4. Indemnización.
• 2.2.5. Practica finiquito.
• 2.3. Seguridad Social.
• 2.3.1. Seguridad social a corto plazo. 2.3.2 Seguridad social a largo plazo.
• 2.4. Contrato de trabajo.
• 2.4.1. Tipos de contratos laborales.
• 2.4.2. Partes del contrato.', 3, 25, 'Planes y Programas de Educacion Tecnica EPJA 2023 (RM 1040/2022)'),
  ('CEA', 'Secretariado Ejecutivo', 'Técnico Básico', 2, 'RELACIONES HUMANAS', '• 1. INTRODUCCIÓN
• 1.1. Las Relaciones Humanas.
• 1.1.1. Antecedentes.
• 1.1.2. Definición.
• 1.1.3. Importancia.
• 2. LA COMUNICACIÓN
• 2.1. Definición.
• 2.2. Importancia de la comunicación.
• 2.3. El proceso de la comunicación.
• 2.3.1. Elementos del proceso de la comunicación.
• 2.3.2. Esquema del proceso de la comunicación.
• 2.4. La retroalimentación (feedback).
• 3. LAS RELACIONES INTRAPERSONALES
• 3.1. Inteligencia emocional.
• 3.1.1. Componentes básicos.
• 3.1.1.1. Autoconciencia.
• 3.1.1.2. Automotivación.
• 3.1.1.3. Comunicación efectiva.
• 3.2. Autoestima.
• 3.2.1. Necesidades personales.
• 3.2.1.1. Fisiológicas.
• 3.2.1.2. De afiliación.
• 3.2.1.3. De reconocimiento y autoreconocimiento.
• 3.3. Taller de aplicación y autoestima.
• 4. LAS RELACIONES INTERPERSONALES
• 4.1. Definición.
• 4.2. Habilidades para establecer relaciones interpersonales efectivas.
• 4.2.1. Atención y escucha.
• 4.2.2. Respeto.
• 4.2.3. Concreción o especificación.
• 4.2.4. Empatía.
• 4.2.5. Autenticidad.
• 4.2.6. Inmediatez.
• 4.2.7. Asertividad.
• 4.2.8. Confrontación.
• 4.3. Cualidades personales para lograr actitudes positivas del entorno.
• 4.4. Taller de aplicación.
• 5. ESTRATEGIAS DE RELACIONES HUMANAS
• 5.1. Descripción de las estrategias de relaciones humanas: Aplicación de la Regla de oro, Cultivar la empatía, Cultivar el trato humano positivo, comprender y aceptar las diferencias individuales, evitar crear sentimientos de inferioridad y tolerancia.', 4, 25, 'Planes y Programas de Educacion Tecnica EPJA 2023 (RM 1040/2022)'),
  ('CEA', 'Secretariado Ejecutivo', 'Técnico Básico', 3, 'EMERGENTE', '• 1. MATEMÁTICA FINANCIERA
• 2. SOCIEDADES EN EL ENTORNO
• 3. OTROS', 1, 25, 'Planes y Programas de Educacion Tecnica EPJA 2023 (RM 1040/2022)'),
  ('CEA', 'Secretariado Ejecutivo', 'Técnico Auxiliar', 1, 'REDACCIÓN Y CORRESPONDENCIA I - A', '• 1. REDACCIÓN Y CORRESPONDENCIA
• 1.1. Definición.
• 1.2. Objetivos de la redacción: informar e influir.
• 1.3. Características vitales y complementarias de la redacción.
• 2. COMUNICACIONES BREVES
• 2.1. Citación.
• 2.2. Avisos y tarjetas.
• 2.3. Comunicados.
• 2.4. Convocatorias.
• 3. LA CARTA
• 3.1. Definición.
• 3.2. Objetivos e importancia.
• 3.2.1. Estructura de la carta.
• 3.2.2. Estilos de la carta.
• 4. LOS ESTILOS DE CARTAS O CORRESPONDENCIAS
• 4.1. Familiar.
• 4.2. Comercial.
• 4.3. Oficial. 4.4 Diplomática.
• 5. EL SOBRE
• 5.1. Clases de sobres.
• 5.1.1. Sobres oficio, carta, americano, con ventana, esquela y manila.
• 5.2. Rotulado del sobre.
• 5.3. Doblado e inserción de la carta en el sobre.', 1, 25, 'Planes y Programas de Educacion Tecnica EPJA 2023 (RM 1040/2022)'),
  ('CEA', 'Secretariado Ejecutivo', 'Técnico Auxiliar', 1, 'OFIMÁTICA I - A', '• 1. INTRODUCCIÓN A LA INFORMÁTICA
• 1.1. Definición de informática.
• 1.2. Partes de una computadora.
• 1.3. Nociones conceptuales (Hardware y Software).
• 1.4. Noción básica encendida y apagada del ordenador y/o Computadora.
• 1.5. Aplicación practica.
• 1.6. Comunicación sincrónica y asincrónica.
• 1.6.1. Teletrabajo.
• 1.6.2. Correo electrónico.
• 1.6.3. Plataformas y video conferencias.
• 2. WINDOWS
• 2.1. Generalidades: el escritorio, los procesadores de pantalla, íconos, ventanas, menús, uso y manejo del menú inicio.
• 3. WORD
• 3.1. Introducción.
• 3.2. Herramientas de escritura y formatos de párrafo.
• 3.3. Columnas, sobres, cartas y tablas.
• 3.4. Elementos gráficos y objetos.
• 3.5. Aplicación práctica.', 2, 25, 'Planes y Programas de Educacion Tecnica EPJA 2023 (RM 1040/2022)'),
  ('CEA', 'Secretariado Ejecutivo', 'Técnico Auxiliar', 2, 'GESTIÓN SECRETARIAL I - B', '• 1. IMAGEN PERSONAL Y PROYECCIÓN PROFESIONAL
• 1.1. Fortalecimiento de la personalidad.
• 1.2. Proyección de la imagen personal en las redes sociales.
• 1.3. Actualización profesional.
• 1.4. Salud física, emocional y mental.
• 2. OPORTUNIDAD DE UNA FUENTE DE TRABAJO SECRETARIAL
• 2.1. Cómo acceder al mercado laboral.
• 2.2. Las oficinas u organismos estatales de empleo.
• 2.3. La Prensa.
• 2.4. Visita directa a las organizaciones u empresas.
• 2.5. Visitas a la página web.
• 2.6. Bolsas de trabajo. gob.
• 2.7. Colegios profesionales.
• 2.8. Publicaciones oficiales.
• 2.9. Aplicación práctica.
• 3. ASPECTOS A CONSIDERAR PARA ACCEDER AL MERCADO LABORAL
• 3.1. Carta de solicitud de trabajo.
• 3.1.1. Taller de aplicación práctica.
• 3.2. La Hoja de Vida.
• 3.2.1. Taller de aplicación práctica.
• 3.3. La entrevista personal.
• 3.3.1. Como prepararse para la entrevista.
• 3.3.2. Respuestas para preguntas de la entrevista.
• 3.3.3. Prácticas psicotécnicas.
• 3.3.4. Taller de aplicación práctica.
• 4. EL PRIMER TRABAJO
• 4.1. Relaciones en el trabajo.
• 4.1.1. Clases de relaciones en el entorno laboral (nivel directivo, compañeros de trabajo).
• 4.1.2. Pautas para relacionarse positivamente.
• 4.1.3. Seguir instrucciones – manual de funciones.
• 5. ORATORIA Y LIDERAZGO
• 5.1. Generalidades.
• 5.2. Clases de oratoria.
• 5.3. El miedo: orgánico y falta de preparación.
• 5.4. El discurso y sus partes.
• 5.5. Taller de aplicación.
• 5.6. Cualidades de un buen lider.', 3, 25, 'Planes y Programas de Educacion Tecnica EPJA 2023 (RM 1040/2022)'),
  ('CEA', 'Secretariado Ejecutivo', 'Técnico Auxiliar', 2, 'MECANOGRAFÍA COMPUTARIZADA', '• 1. GENERALIDADES
• 1.1. Introducción a la mecanografía computarizada.
• 1.2. Partes principales del teclado.
• 2. INDICACIONES PRELIMINARES
• 2.1. Postura correcta del cuerpo.
• 2.2. Distribución del teclado.
• 2.3. Ejercicios de ubicación de teclas.
• 3. TÉCNICAS DE DIGITACIÓN
• 3.1. Ortografía y gramática.
• 3.2. División imaginaria del teclado.
• 3.3. Digitación alfabética y signos de puntuación.
• 3.4. Digitación numérica.
• 4. EJERCICIOS DE EXACTITUD Y PRECISIÓN
• 4.1. Transcripción de palabras al tacto. Transcripción de párrafos al tacto.', 4, 25, 'Planes y Programas de Educacion Tecnica EPJA 2023 (RM 1040/2022)'),
  ('CEA', 'Secretariado Ejecutivo', 'Técnico Auxiliar', 3, 'EMERGENTE', '• 1. LEGISLACIÓN COMERCIAL
• 2. MECANOGRAFÍA COMPUTARIZADA
• 3. OTROS', 1, 25, 'Planes y Programas de Educacion Tecnica EPJA 2023 (RM 1040/2022)'),
  ('CEA', 'Secretariado Ejecutivo', 'Técnico Medio I', 1, 'RELACIONES PÚBLICAS Y ORGANIZACIÓN DE EVENTOS', '• 1. RELACIONES PÚBLICAS
• 1.1. Evolución.
• 1.2. Definición.
• 1.3. Importancia.
• 1.4. El público y formación de Opinión Pública.
• 2. LAS RELACIONES PÚBLICAS EN EL ESPACIO LABORAL
• 2.1. Consideraciones generales.
• 2.2. Relaciones Públicas internas.
• 2.2.1. Con el personal (nivel directivo, ejecutivos, compañeros de trabajo, personal de servicio).
• 2.3. Relaciones Públicas externas.
• 2.3.1. Con los beneficiarios.
• 2.3.2. Con el Estado.
• 2.3.3. Con los proveedores.
• 2.3.4. Con los de servicio público.
• 3. RECURSOS COMUNICACIONALES EN RELACIONES PÚBLICAS
• 3.1. Definición e importancia.
• 3.2. Clasificación.
• 3.3. Impresos.
• 3.4. Plegables.
• 3.5. No plegables.
• 3.6. No impresos.
• 3.7. Conferencia de Prensa.
• 3.8. Ferias y exposiciones.
• 3.9. Aplicación práctica.
• 4. ETIQUETA Y PROTOCOLO
• 4.1. Definición.
• 4.2. Clasificación.
• 4.3. Acontecimientos sociales.
• 4.4. Imagen personal e indumentaria.
• 4.5. Arte de la mesa.
• 4.6. Aplicación práctica.', 1, 25, 'Planes y Programas de Educacion Tecnica EPJA 2023 (RM 1040/2022)'),
  ('CEA', 'Secretariado Ejecutivo', 'Técnico Medio I', 1, 'REDACCIÓN Y CORRESPONDENCIA I - B', '• 1. REDACCIÓN DE COMUNICACIONES INTERNAS
• 1.1. Memorando o carta interna.
• 1.1.1. Con formato impreso.
• 1.1.2. Sin formato impreso.
• 1.2. La circular.
• 1.3. Instructivos.
• 1.4. Órdenes de Servicio.
• 1.5. Práctica.
• 2. LA CARTA COMERCIAL
• 2.1. Definición.
• 2.2. Planeamiento de una carta.
• 3. REDACCIÓN DE CARTAS COMERCIALES
• 3.1. Consultas y solicitudes.
• 3.2. Respuesta a consultas (Cotizaciones).
• 3.3. Pedido.
• 3.4. Respuesta a pedidos (Envíos).
• 3.5. Reclamos.
• 3.6. Respuesta a reclamos.
• 3.7. Transcripción de documentos.
• 4. REDACCIÓN DE CARTAS DE CRÉDITO
• 4.1. Solicitudes.
• 4.1.1. Financieras.
• 4.1.2. Comerciales.
• 4.2. Respuesta a solicitudes de crédito.
• 4.3. Redacción Cobranza simple.
• 4.4. Transcripción de documentos.', 2, 25, 'Planes y Programas de Educacion Tecnica EPJA 2023 (RM 1040/2022)'),
  ('CEA', 'Secretariado Ejecutivo', 'Técnico Medio I', 2, 'OFIMÁTICA I - B', '• 1. APLICACIÓN DE WORD
• 1.1. Transcripción de documentos en redacción y correspondencia.
• 2. MICROSOFT EXCEL
• 2.1. Definiciones generales, hoja electrónica, cursos, columnas, filas, celdas bloque o rango.
• 2.2. La pantalla del Excel.
• 2.3. Creación de una hoja de trabajo.
• 2.4. Formatos.
• 2.5. Generación de Fórmulas.
• 2.6. Creación de gráficos.
• 2.7. Impresión de hojas electrónicas.
• 3. POWER POINT
• 3.1. Generalidades.
• 3.2. Práctica.', 3, 25, 'Planes y Programas de Educacion Tecnica EPJA 2023 (RM 1040/2022)'),
  ('CEA', 'Secretariado Ejecutivo', 'Técnico Medio I', 2, 'CONTABILIDAD I', '• 1. GENERALIDADES DE LA CONTABILIDAD
• 1.1. Introducción.
• 1.2. La empresa.
• 1.3. Definición.
• 1.4. Información financiera.
• 1.5. Objetivo e importancia.
• 1.6. Campos de aplicación.
• 1.7. Principios de contabilidad.
• 2. REGISTRO Y OBLIGACIONES DEL COMERCIANTE
• 2.1. Requisitos para la apertura de un negocio.
• 2.2. Padrón Municipal.
• 2.3. SEPREC (servicio Plurinacional de registro de comercio).
• 2.4. Inscripción a las entidades de seguridad social.
• 2.5. Obligación de llevar Libros de Contabilidad.
• 3. TRANSACCIONES COMERCIALES
• 3.1. Cuenta.
• 3.2. Partida doble.
• 3.3. Debe y Haber.
• 3.4. Cuentas de activo, pasivo, capital, ingresos y egresos.
• 4. CATÁLOGO DE CUENTAS Y SU MOVIMIENTO
• 4.1. Estructura de catálogo de cuentas.
• 4.2. Clases de cuentas.
• 4.3. Plan de cuentas.
• 5. CICLO CONTABLE
• 5.1. Introducción.
• 5.2. Etapas.
• 5.2.1. Balance inicial.
• 5.2.2. Libro Diario.
• 5.2.3. Libro Mayor.', 4, 25, 'Planes y Programas de Educacion Tecnica EPJA 2023 (RM 1040/2022)'),
  ('CEA', 'Secretariado Ejecutivo', 'Técnico Medio I', 3, 'EMPRENDIMIENTO PRODUCTIVO', '', 1, 25, 'Planes y Programas de Educacion Tecnica EPJA 2023 (RM 1040/2022)'),
  ('CEA', 'Secretariado Ejecutivo', 'Técnico Medio II', 1, 'ADMINISTRACIÓN ORGANIZACIONAL', '• 1. GENERALIDADES DE LA ADMINISTRACIÓN
• 1.1. Aspectos diferentes y dependientes de la organización.
• 1.1.1. Aspecto económico.
• 1.1.2. Aspecto jurídico.
• 1.1.3. Aspecto técnico.
• 1.1.4. Aspecto social.
• 1.2. Importancia de las organizaciones.
• 2. LA ADMINISTRACIÓN LOGRAR QUE LAS ORGANIZACIONES SEAN EFICIENTES Y EFICACES
• 2.1. Eficacia y eficiencia.
• 3. ESTRUCTURA ORGANIZACIONAL
• 3.1. Importancia.
• 3.2. Posición de los Administradores en la estructura organizacional.
• 3.2.1. Administradores de nivel primario.
• 3.2.2. Administradores de nivel medio.
• 3.2.3. Administradores de alto nivel
• 3.3. Habilidades que deben desarrollar los administradores.
• 4. PROCESO O FUNCIONES ADMINISTRATIVAS
• 4.1. Proceso de Planeación.
• 4.2. Proceso de Organización.
• 4.3. Proceso de Dirección.
• 4.4. Proceso de control.
• 4.5. Práctica de identificación de alguna organización o empresa del entorno.', 1, 25, 'Planes y Programas de Educacion Tecnica EPJA 2023 (RM 1040/2022)'),
  ('CEA', 'Secretariado Ejecutivo', 'Técnico Medio II', 1, 'ARCHIVISTA FISICA Y DIGITAL', '• 1. EL ARCHIVO
• 1.1. Definición y generalidades.
• 1.2. Objetivos e importancia.
• 1.3. Terminología básica.
• 1.4. Recursos básicos de archivo.
• 2. TEORÍA ARCHIVÍSTICA
• 2.1. El origen del archivo.
• 2.2. Etapas del archivo.
• 2.3. Teoría del valor documental.
• 2.4. Ciclo vital de los documentos.
• 3. SISTEMAS DE ARCHIVO
• 3.1. Básicos.
• 3.1.1. Alfabético.
• 3.1.2. Numérico.
• 3.2. Derivados.
• 3.2.1. Sistema Cronológico.
• 3.2.2. Sistema Geográfico.
• 3.2.3. Sistema Temático o por Asunto.
• 3.2.4. Sistema Alfa-numérico.
• 4. GESTIÓN DOCUMENTAL
• 4.1. Definición.
• 4.2. Procedimiento para archivar.
• 4.2.1. Producción.
• 4.2.2. Recepción. 4.2.3 Distribución – hoja de ruta.
• 4.2.4. Organización.
• 4.2.5. Consulta.
• 4.2.6. Disposición final de los documentos.
• 5. ARCHIVO DIGITAL
• 5.1. Definición.
• 5.2. Características de los documentos digitales.
• 5.3. Tipos de archivos de documentos digitales.
• 5.4. Formatos de los documentos digitales.', 2, 25, 'Planes y Programas de Educacion Tecnica EPJA 2023 (RM 1040/2022)'),
  ('CEA', 'Secretariado Ejecutivo', 'Técnico Medio II', 2, 'INGLÉS TÉCNICO', '• 1. GREETINGS, PERSONAL PRESENTATITON
• 2. THE GREETING
• 2.1. Expressions to greet each other.
• 2.2. Expressions to say goodbye.
• 3. LEARNING TO RELATE TO PEOPLE
• 3.1. Introducing oneself.
• 3.2. Question to meet another person: name, place where they live, origin, age, profession.
• 3.3. Questions to know directions.
• 4. THE NUMBERS
• 4.1. Applied in the time, dates, prices, anniversaries, age, addresses, phone numbers and other.
• 5. THE SOCIAL ENVIRONMENT
• 5.1. The family.
• 5.2. The friends.
• 5.3. Coworkers.
• 6. DISTINGUISH BETWEEN BRITISH AND AMERICAN ENGLISH.
• 7. REQUESTS
• 7.1. Present Continuous tense.
• 7.2. Request letters.
• 7.3. Sending a written letter or an e-mail.
• 7.4. Response letters.
• 7.5. Company advertising.', 3, 25, 'Planes y Programas de Educacion Tecnica EPJA 2023 (RM 1040/2022)'),
  ('CEA', 'Secretariado Ejecutivo', 'Técnico Medio II', 2, 'IDIOMA ORIGINARIO', '• 1. CARACTERÍSTICAS DEL IDIOMA ORIGINARIO DE LA REGIÓN
• 1.1. Las vocales y las consonantes.
• 1.2. Fonética del idioma originario.
• 1.3. Formación de palabras.
• 1.4. Verbos más comunes.
• 2. EL SALUDO
• 2.1. Expresiones para saludarse.
• 2.2. Expresiones para despedirse.
• 3. APRENDIENDO A RELACIONARSE CON LAS PERSONAS
• 3.1. Presentándose uno(a) mismo(a).
• 3.2. Pregunta para conocer a otra persona: nombre, lugar donde vive, procedencia, edad, profesión.
• 3.3. Preguntas para saber direcciones.
• 4. LOS NÚMEROS
• 4.1. Aplicados en la hora, fechas, precios, aniversarios, edad, direcciones, teléfonos y otros.
• 5. EL ENTORNO SOCIAL
• 5.1. Los amigos.
• 5.2. Compañeros de trabajo.
• 6. EL CUERPO HUMANO
• 6.1. Las partes del cuerpo.
• 6.2. Dolencias.
• 6.3. Medicinas naturales.
• 7. LA VESTIMENTA
• 7.1. Tipos de vestimenta.
• 7.2. Los colores.
• 8. EL TIEMPO
• 8.1. Los días de la semana.
• 8.2. Los meses del año.
• 9. DIÁLOGOS
• 9.1. En la casa.
• 9.2. En el mercado.
• 9.3. En el centro de salud.
• 9.4. En la oficina.', 4, 25, 'Planes y Programas de Educacion Tecnica EPJA 2023 (RM 1040/2022)'),
  ('CEA', 'Secretariado Ejecutivo', 'Técnico Medio II', 3, 'MODALIDADES DE GRADUACIÓN', '', 1, 25, 'Planes y Programas de Educacion Tecnica EPJA 2023 (RM 1040/2022)'),
  ('CEA', 'Sistemas Informáticos', 'Técnico Básico', 1, 'TALLER DE SISTEMAS OPERATIVOS I', '• 1. INTRODUCCIÓN A LOS SISTEMAS OPERATIVOS
• 1.1. Historia.
• 1.2. Estructura y servicios básicos del sistema operativo.
• 1.3. Recursos administrados por los sistemas operativos.
• 1.4. Tipos de sistemas operativos.
• 1.5. Procesos.
• 1.6. Estados de un proceso.
• 1.7. Procesos ligeros e hilos.
• 2. MÁQUINAS VIRTUALES
• 2.1. Introducción.
• 2.2. Ventajas y desventajas de las máquinas virtuales.
• 2.3. Software para máquinas virtuales.
• 2.4. Máquinas virtuales - hipervisor tipo 1 y 2.
• 3. ADMINISTRACIÓN DE RECURSOS
• 3.1. Administración del procesador.
• 3.2. Procesadores.
• 3.3. Administración de la memoria.
• 4. ADMINISTRACIÓN PLATAFORMA WINDOWS
• 4.1. Características del sistema operativo.
• 4.2. Gestión del sistema operativo.', 1, 25, 'Planes y Programas de Educacion Tecnica EPJA 2023 (RM 1040/2022)'),
  ('CEA', 'Sistemas Informáticos', 'Técnico Básico', 1, 'MATEMÁTICA PARA LA INFORMÁTICA', '• 1. DEFINICIONES Y APLICACIONES DE MATEMÁTICAS EN COMPUTACIÓN
• 1.1. Matemática en computación.
• 2. SISTEMAS DE NUMERACIÓN
• 2.1. Sistemas de numeración binario.
• 2.2. Sistema octal.
• 2.3. Sistema decimal.
• 2.4. Sistema Hexadecimal.
• 2.5. Conversión de un sistema a otro.
• 2.6. Operaciones en diferentes, sistemas de numeración.
• 3. LÓGICA MATEMÁTICA
• 3.1. Proposiciones.
• 3.2. Tabla de verdad.
• 3.3. Ejercicios de aplicación.
• 4. SUCESIONES Y SERIES NUMÉRICAS
• 4.1. Gráfica de una sucesión.
• 4.2. Clasificación.
• 4.3. Progresión aritmética y geométrica.
• 4.4. Límite de una sucesión.
• 5. ÁLGEBRA BOOLEANA
• 5.1. Compuertas y funciones lógicas.
• 5.2. Axiomas teoremas y propiedades.
• 6. TEORÍA DE CONJUNTOS
• 7. RELACIONES Y FUNCIONES', 2, 25, 'Planes y Programas de Educacion Tecnica EPJA 2023 (RM 1040/2022)'),
  ('CEA', 'Sistemas Informáticos', 'Técnico Básico', 2, 'PROGRAMACIÓN I-A', '• 1. DISEÑO DE ALGORITMOS
• 1.1. Características de los algoritmos.
• 1.2. Representación de algoritmos.
• 1.2.1. Diagrama de flujo.
• 1.3. Datos.
• 1.3.1. Constante, variable y expresiones.
• 1.3.2. Operadores aritméticos.
• 1.3.3. Operadores relacionales y lógicos.
• 2. LENGUAJE DE PROGRAMACIÓN
• 2.1. Fases de la programación.
• 2.2. Descripción de menús de la herramienta de programación.
• 2.2.1. Estructura general de un programa.
• 2.2.2. Codificación y ejecución de un programa mínimo.
• 2.2.3. Proceso de compilación.
• 2.2.4. Almacenamiento y recuperación de código fuente.
• 3. ESTRUCTURAS BÁSICAS DE PROGRAMACIÓN
• 3.1. Estructuras secuenciales.
• 3.2. Estructuras condicionales.
• 3.2.1. Tipos de condiciones.
• 3.3. Estructuras repetitivas.', 3, 25, 'Planes y Programas de Educacion Tecnica EPJA 2023 (RM 1040/2022)'),
  ('CEA', 'Sistemas Informáticos', 'Técnico Básico', 2, 'HARDWARE DE COMPUTADORAS I', '• 1. EVOLUCIÓN Y GENERACIÓN DE COMPUTADORAS
• 1.1. Evolución de computadoras.
• 1.2. Generación de computadoras.
• 2. PARTES DE UNA COMPUTADORA
• 2.1. Procesadores.
• 2.2. Tarjeta madre.
• 2.3. Tarjeta de video.
• 2.4. Memoria Ram.
• 2.5. Discos Duros.
• 2.6. Refrigeración.
• 2.7. Case.
• 2.8. Conexiones.
• 2.9. Accesorios.
• 3. INSTALACIÓN DE SISTEMAS OPERATIVOS
• 3.1. Configuración del Bios.
• 3.2. Instalación del sistema operativo.
• 3.3. Configuración e instalación de controladores.
• 3.4. Instalación de software de aplicación.
• 3.5. Instalación de antivirus.
• 4. INTERNET DE LAS COSAS IOT
• 4.1. Sistemas ciberfísicos (CPS) en la visión Industria 4.0.
• 4.2. Internet de las cosas y sistemas ciberfísicos.
• 4.3. Ecosistema de dispositivos.
• 4.4. Plataformas IoT y su arquitectura.
• 4.5. Digital Twins.
• 4.6. Indoor & outdoor Geolocation (Real Time Geospatial).
• 4.7. Sistemas de Seguridad inteligentes.
• 4.8. Seguridad en las plataformas IoT e IIoT.
• 4.9. Wearables at work.
• 4.10. Implementación de una API para interactuar con una plataforma.', 4, 25, 'Planes y Programas de Educacion Tecnica EPJA 2023 (RM 1040/2022)'),
  ('CEA', 'Sistemas Informáticos', 'Técnico Básico', 3, 'EMERGENTE', '• 1. GESTOR DE CONTENIDOS
• 2. MERCADOTECNIA
• 3. NORMAS ISO
• 4. SISTEMAS DIGITALES
• 5. PROGRAMACIÓN
• 6. OTROS', 1, 25, 'Planes y Programas de Educacion Tecnica EPJA 2023 (RM 1040/2022)'),
  ('CEA', 'Sistemas Informáticos', 'Técnico Auxiliar', 1, 'TALLER DE SISTEMAS OPERATIVOS II', '• 1. ADMINISTRACIÓN PLATAFORMA LINUX
• 1.1. Tipos de sistemas operativos libres.
• 1.2. Sistema de archivos.
• 1.3. Administración de Linux.
• 1.4. Instalación de Linux.
• 1.5. Manejo de Linux Modo gráfico.
• 1.6. Manejo de Linux en modo consola.
• 1.7. Comandos Avanzados.
• 1.8. Redirección, pipes y agregación.
• 1.9. Programación en shell.
• 1.10. Variables.
• 1.11. Comandos shell.
• 2. CONTENEDORES
• 2.1. Arquitectura de los contenedores.
• 2.2. Probando Imágenes y su funcionalidad en un contenedor.
• 2.3. Docker, instalación y comandos para gestión de imágenes.
• 3. UTILITARIOS
• 3.1. Compresores-Antivirus.', 1, 25, 'Planes y Programas de Educacion Tecnica EPJA 2023 (RM 1040/2022)'),
  ('CEA', 'Sistemas Informáticos', 'Técnico Auxiliar', 1, 'OFIMÁTICA Y TECNOLOGÍA MULTIMEDIA I', '• 1. PROCESADOR DE TEXTO AVANZADO
• 1.1. Configuración de páginas.
• 1.2. Saltos de sección.
• 1.3. Numeración de páginas.
• 1.4. Creación y modificación de estilos.
• 1.5. Numeración de títulos y subtítulos.
• 1.6. Generación de tablas de contenidos.
• 1.7. Casos prácticos.
• 2. HOJA DE CÁLCULO AVANZADO
• 2.1. Funciones.
• 2.2. Validación de datos.
• 2.3. Inserción de tablas.
• 2.4. Grabar macros.
• 2.5. Filtros avanzados.
• 2.6. Listas de datos.
• 2.7. Gráficos.
• 2.8. Casos prácticos.
• 3. PRESENTACIONES
• 3.1. Insertar transiciones.
• 3.2. Insertar animaciones.
• 3.3. Insertar vídeo a diapositivas.
• 3.4. Insertar sonido a diapositivas.
• 3.5. Casos prácticos.', 2, 25, 'Planes y Programas de Educacion Tecnica EPJA 2023 (RM 1040/2022)'),
  ('CEA', 'Sistemas Informáticos', 'Técnico Auxiliar', 2, 'PROGRAMACIÓN I-B', '• 1. PROGRAMACIÓN MODULAR
• 1.1. Características de la programación modular.
• 1.2. Acoplamiento y cohesión.
• 1.3. Procedimientos.
• 1.4. Funciones.
• 1.5. Módulo principal.
• 1.6. Paso de parámetros.
• 1.6.1. Paso de parámetro por valor.
• 1.6.2. Paso de parámetro por referencia.
• 1.7. Ámbito de las variables.
• 1.7.1. Variable global.
• 1.7.2. Variable local.
• 1.7.3. Variable estática.
• 2. ARREGLOS UNIDIMENSIONALES Y BIDIMENSIONALES
• 2.1. Arreglos unidimensionales
• 2.1.1. Representación gráfica
• 2.1.2. Operaciones básicas en vectores
• 2.1.3. Problemas de aplicación
• 3. MANEJO DE CADENAS
• 3.1. Funciones para el manejo de cadena.
• 4. PROGRAMACIÓN ORIENTADA A OBJETOS
• 5. ESTRUCTURA ITERATIVA
• 5.1. El bucle while.
• 5.2. El bucle for.
• 5.3. El bucle do while.', 3, 25, 'Planes y Programas de Educacion Tecnica EPJA 2023 (RM 1040/2022)'),
  ('CEA', 'Sistemas Informáticos', 'Técnico Auxiliar', 2, 'HARDWARE DE COMPUTADORAS II', '• 1. SOFTWARE DE COMPUTADORAS
• 1.1. Multimedias.
• 1.2. Utilitarios.
• 1.3. Imagen de sistemas.
• 1.4. Puntos de restauración (backup).
• 2. MANTENIMIENTO PREVENTIVO
• 2.1. Introducción al mantenimiento preventivo.
• 2.2. Diagnóstico Preliminar.
• 2.3. Planificación.
• 2.4. Programas de diagnóstico.
• 3. MANTENIMIENTO CORRECTIVO
• 3.1. Introducción al mantenimiento correctivo.
• 3.2. Mantenimiento en CPU de escritorio.
• 3.3. Mantenimiento de laptop.
• 3.4. Mantenimiento de impresoras.
• 4. PRINCIPIOS DE ELECTRÓNICA
• 4.1. Múltiplo y submúltiplos.
• 4.2. Tipos de señales.
• 4.3. Corriente directa, continua y alterna.
• 4.3.1. Mediciones analógicas y digitales.
• 4.4. Símbolos y componentes.
• 4.4.1. Interruptor.
• 4.4.2. Transformador.
• 4.4.3. Diodo LED.
• 4.4.4. Diodo semiconductor.
• 4.4.5. Diodo Zener.
• 4.4.6. Resistencias o resistores.
• 4.4.7. Código de colores para resistencias.
• 4.4.8. Condensador o capacitor electrolítico.
• 4.4.9. Transistores.
• 4.5. Herramientas fundamentales.
• 4.6. Circuitos de corriente continua.
• 4.7. Aplicación de circuitos básicos.', 4, 25, 'Planes y Programas de Educacion Tecnica EPJA 2023 (RM 1040/2022)'),
  ('CEA', 'Sistemas Informáticos', 'Técnico Auxiliar', 3, 'EMERGENTE', '• 1. CONTABILIDAD BÁSICA
• 2. TEORÍA DE COMPUTADORAS
• 3. SISTEMAS CONTABLES
• 4. FORMACIÓN DEL ESPÍRITU EMPRENDEDOR
• 5. LIDERAZGO SOCIOCOMUNITARIO
• 6. OTROS', 1, 25, 'Planes y Programas de Educacion Tecnica EPJA 2023 (RM 1040/2022)'),
  ('CEA', 'Sistemas Informáticos', 'Técnico Medio I', 1, 'INGLÉS TÉCNICO', '• 1. DEFINICIONES Y EXPRESIONES BÁSICAS DE INFORMÁTICA EN INGLÉS
• 1.1. Partes de las computadoras.
• 1.2. Uso de voz pasiva en textos técnicos: computer system configurations.
• 1.3. Objetos y cualidades, adjetivos: how INTERNET infrastructure works.
• 1.4. Acciones en el pasado, tiempos verbales:
• 2. VOCABULARIO ESENCIAL EN PROGRAMACIÓN Y DESARROLLO DE SOFTWARE
• 2.1. Términos programación.
• 2.2. Ejercicio de traducción.
• 3. VOCABULARIO ESENCIAL EN INTERNET Y APLICACIONES
• 3.1. Glosario de términos.
• 3.2. Ejercicio de traducción.
• 4. PERSONAL INFORMATION AND OCCUPATIONS
• 4.1. Verb to Be.
• 4.2. Pronouns.
• 4.3. Plural - Singular.
• 5. MEASUREMENT UNITS
• 5.1. Different Types of Measurements.
• 5.2. Standard System.
• 5.3. Specific Vocabulary.
• 6. AT WORK (SIMPLE PRESENT)
• 6.1. Simple Present.
• 6.2. Affirmative - Negative - Interrogative Structures.
• 6.3. Adjectives (Comparative and superlative).
• 7. INDUSTRIAL SECURITY (INDUSTRY - LABORATORY - WORKSHOP)
• 7.1. Specific Vocabulary.
• 7.2. Exercises and Vocabulary.
• 8. DURING THE WORK (PRESENT PROGRESIVE)
• 8.1. Present Progresive.', 1, 25, 'Planes y Programas de Educacion Tecnica EPJA 2023 (RM 1040/2022)'),
  ('CEA', 'Sistemas Informáticos', 'Técnico Medio I', 1, 'DISEÑO Y PROGRAMACIÓN WEB I-A', '• 1. INTRODUCCIÓN A DISEÑO WEB
• 1.1. Importancia del diseño web.
• 1.2. Define los elementos.
• 1.3. El arte de construir un sitio web.
• 1.4. Lenguajes para la web.
• 1.5. Herramientas de programación.T
• 2. HTML (LENGUAJE DE MARCAS DE HIPERTEXTO)
• 2.1. Estructura de un documento de HTML.
• 2.2. Etiquetas de texto.
• 2.3. Listas.
• 2.4. Enlaces.
• 2.5. Imágenes.
• 2.6. Tablas.
• 2.7. Formularios.
• 3. CSS-HOJA DE ESTILOS
• 3.1. Sintaxis CSS3.
• 3.2. Selectores simples. Clases – Id – tags.
• 3.3. Propiedades de forma.
• 3.4. Propiedades de color.
• 3.5. Herencias en CSS.
• 3.6. Diseño Responsivo.', 2, 25, 'Planes y Programas de Educacion Tecnica EPJA 2023 (RM 1040/2022)'),
  ('CEA', 'Sistemas Informáticos', 'Técnico Medio I', 2, 'PROGRAMACIÓN I-C', '• 1. PROGRAMACIÓN ORIENTADA A OBJETOS
• 1.1. Sobrecarga de funciones.
• 1.2. Definición de generalización y especialización.
• 1.3. Representación mediante diagramas UML.
• 1.4. Herencia Simple.
• 1.5. Clases abstractas.
• 1.6. Interface.
• 1.7. Relaciones entre clases.
• 1.7.1. Asociación.
• 1.7.2. Agregación.
• 1.7.3. Composición.
• 1.8. Casos prácticos.
• 2. PILAS Y COLAS
• 2.1. Definición de pila.
• 2.1.2. Pila implementada con arrays.
• 2.1.3. Pila implementada como una lista enlazada.
• 2.2. Definición de Cola.
• 2.2.1. Colas implementadas con arrays.
• 2.2.2. Cola con una lista enlazada
• 2.3. Casos prácticos.', 3, 25, 'Planes y Programas de Educacion Tecnica EPJA 2023 (RM 1040/2022)'),
  ('CEA', 'Sistemas Informáticos', 'Técnico Medio I', 2, 'OFIMÁTICA Y TECNOLOGÍA MULTIMEDIA II', '• 1. EDICIÓN DE AUDIO
• 1.1. Descripción del entorno de trabajo.
• 1.2. Abrir e importar archivos.
• 1.3. Selección de audio y cortes.
• 1.4. Insertar silencio.
• 1.5. Trabajar con multipista.
• 1.6. Efectos.
• 1.7. Exportar proyecto.
• 2. EDICIÓN DE VIDEO
• 2.1. Descripción del entorno de trabajo.
• 2.2. Importar medios.
• 2.3. Técnicas básicas de edición.
• 2.4. Copiar eventos.
• 2.5. División de eventos.
• 3. TRATAMIENTOS DE IMÁGENES VECTORIALES
• 3.1. Tratamiento de imágenes vectoriales.
• 3.1.1. Edición de imágenes.
• 3.1.2. Creación de imágenes.
• 3.1.3. Creación de un arte.
• 3.2. Tratamiento de imágenes matriciales.
• 3.2.1. Edición de imágenes.
• 3.2.2. Creación de imágenes.
• 3.2.3. Creación de un arte.
• 4. PRODUCCIÓN MULTIMEDIA
• 4.1. Agregación de imagen.
• 4.2. Agregación de video.
• 4.3. Agregación de audio.
• 4.4. Agregación de efectos.', 4, 25, 'Planes y Programas de Educacion Tecnica EPJA 2023 (RM 1040/2022)'),
  ('CEA', 'Sistemas Informáticos', 'Técnico Medio I', 3, 'EMPRENDIMIENTO PRODUCTIVO', '', 1, 25, 'Planes y Programas de Educacion Tecnica EPJA 2023 (RM 1040/2022)'),
  ('CEA', 'Sistemas Informáticos', 'Técnico Medio II', 1, 'REDES DE COMPUTADORAS I', '• 1. 1. TIPOS DE REDES Y TOPOLOGÍA
• 1.1. Tipos: MAN, WLAN, LAN y WAN.
• 1.2. Topologías de red: Estrella, Bus, Token Ring e híbridas.
• 2. MEDIOS DE TRANSMISIÓN Y DISPOSITIVOS
• 2.1. Cable UTP.
• 2.2. Fibra óptica.
• 2.3. Espectro electromagnético.
• 2.4. Especificación Técnica (control de ancho de banda).
• 2.5. Tarjetas de red.
• 2.6. Repetidores.
• 2.7. Switch, Routers, Brouters, Firewall.
• 2.8. Acces Point.
• 2.9. Interfaces.
• 2.10. Protocolos y estándares.
• 2.11. Mecanismos de detección y corrección de errores.
• 3. MODELO DE REFERENCIA OSI
• 3.1. Capas del modelo OSI.
• 4. MODELO TCP/IP
• 4.1. Características.
• 4.2. Capas del modelo TCP/IP.
• 4.3. Funcionamiento.
• 5. DIRECCIONAMIENTO IP Y SUBREDES
• 5.1. Estructura básica.
• 5.2. Clases de IP (A, B, C, D, F).
• 6. SERVICIOS EN TCP/IP
• 6.1. Modelo cliente servidor y modelo peer to peer
• 6.2. Sistema de nombres (dns).
• 6.3. Protocolo de web (http, html).
• 6.4. Acceso remoto (telnet, ssh).
• 6.5. Transferencia y acceso de archivos (ftp).
• 7. CABLEADO ESTRUCTURADO
• 7.1. Normas o protocolos de comunicación.
• 8. REDES INALÁMBRICAS', 1, 25, 'Planes y Programas de Educacion Tecnica EPJA 2023 (RM 1040/2022)'),
  ('CEA', 'Sistemas Informáticos', 'Técnico Medio II', 1, 'DISEÑO Y PROGRAMACIÓN WEB I-B', '• 1. PROGRAMACIÓN DE PÁGINAS WEB CON JAVASCRIPT.
• 2. DESARROLLO DE APLICACIONES WEB (LENGUAJE DE PROGRAMACIÓN Y BASE DE DATOS).
• 3. DISEÑO DE PÁGINAS Y SITIOS WEB.
• 4. ADMINISTRACIÓN DE SITIOS WEB.
• 5. PUBLICACIÓN Y PROMOCIÓN.
• 6. LENGUAJE JAVASCRIPT
• 6.1. Variables, operaciones.
• 6.2. Funciones.
• 6.3. Objetos y objetos globales.
• 6.4. Eventos.
• 6.5. Estructuras de Control.
• 6.6. Document Object Model (DOM).
• 6.7. JSON (Java Script Object Notation).
• 6.8. Integración JavaScript con HTML.
• 7. PUBLICACIÓN DE SITIOS
• 7.1. Diseño y construcción de un Sitio Web.
• 7.2. Alojamiento de un Sitio Web (Web Hosting).
• 7.3. FTP y SSH.
• 7.4. Gestores para administrar sitios.', 2, 25, 'Planes y Programas de Educacion Tecnica EPJA 2023 (RM 1040/2022)'),
  ('CEA', 'Sistemas Informáticos', 'Técnico Medio II', 2, 'BASE DE DATOS I', '• 1. INTRODUCCIÓN A LA BASE DE DATOS
• 1.1. ¿Qué es una base de datos?.
• 1.2. Aplicaciones de una base de datos.
• 1.3. Diferencia una base de datos de los archivos tradicionales.
• 1.4. Funciones de un sistema gestor de base de datos.
• 2. MODELOS ENTIDAD – RELACIÓN
• 2.1. Modelo entidad – relación (E-R).
• 2.2. Correspondencia de cardinalidades.
• 2.3. Roles.
• 2.4. Claves.
• 2.5. Diagrama entidad relación.
• 3. NORMALIZACIÓN
• 3.1. Diseño de base de datos.
• 3.2. Grados de normalización.
• 3.3. Dificultades en el diseño de bases de datos relacionales.
• 3.4. Forma normal de Boyce - Codd.
• 4. SOFTWARE(S) PARA BASE DE DATOS
• 4.1. Entorno Operativo.
• 4.2. Sentencias básicas.
• 4.3. Filtrar y ordenar datos.
• 4.4. Funciones.', 3, 25, 'Planes y Programas de Educacion Tecnica EPJA 2023 (RM 1040/2022)'),
  ('CEA', 'Sistemas Informáticos', 'Técnico Medio II', 2, 'PROGRAMACIÓN MÓVIL I', '• 1. TECNOLOGÍAS MÓVILES: CARACTERÍSTICAS Y LIMITACIONES.
• 1.1. Características de los dispositivos móviles.
• 1.2. Tipos de dispositivos móviles.
• 1.3. Tecnología de comunicación móvil.
• 1.4. Limitaciones de los dispositivos móviles.
• 1.5. Sistemas operativos móviles.
• 1.5.1. Android.
• 1.5.2. IOS.
• 1.5.3. Windows Phone.
• 1.5.4. BlackBerry OS.
• 1.5.5. Firefox OS.
• 1.2. Harmony OS.
• 1.3. Lenguajes de programación para dispositivos móviles. 1.3.1. Desarrollo nativo.
• 1.3.1. Desarrollo multiplataforma compilado a nativo.
• 1.3.2. Desarrollo multiplataforma basado en HTML5.
• 2. COMPONENTES PARA EL DESARROLLO DE APLICACIONES
• 2.1. Texto.
• 2.2. Etiqueta.
• 3. DESARROLLO DE APLICACIÓN
• 3.1. Arquitectura de desarrollo MVC y MVP.
• 3.2. Controles avanzados.
• 3.3. Widgets de escritorio.
• 4. APLICACIÓN PRÁCTICA CON MICROCONTROLADORES (ARDUINO, ESP8266, REDBOARD, ENTRE OTROS)
• 4.1. Desarrollo de aplicaciones en arduino.
• 4.2. Manejo básico-avanzado de entradas y salidas digitales.', 4, 25, 'Planes y Programas de Educacion Tecnica EPJA 2023 (RM 1040/2022)'),
  ('CEA', 'Sistemas Informáticos', 'Técnico Medio II', 3, 'MODALIDADES DE GRADUACIÓN', '', 1, 25, 'Planes y Programas de Educacion Tecnica EPJA 2023 (RM 1040/2022)'),
  ('CEA', 'Tecnología de la Información Digital', 'Técnico Básico', 1, 'INTRODUCCIÓN A LA INFORMÁTICA', '• 1. INTRODUCCIÓN A LA INFORMÁTICA
• 1.1. Conociendo la historia y generación de la computadora.
• 1.2. Estructura de la computadora.
• 1.3. Conociendo el sistema operativo de Windows y su uso.
• 2. EL ENTORNO DEL SISTEMA OPERATI
• 2.1. El escritorio y sus elementos.
• 2.2. Las ventanas.
• 3. OPERACIONES CON CARPETAS Y CON ARCHIVOS
• 3.1. El explorador de Windows Carpetas.
• 3.2. Las unidades y medios de almacenamientos.
• 3.3. Archivos, crear, copiar.
• 3.4. Cambiar nombre al archivo.
• 3.5. Eliminar archivos.
• 3.6. Imprimir un archivo.
• 3.7. La papelera de reciclaje.', 1, 25, 'Planes y Programas de Educacion Tecnica EPJA 2023 (RM 1040/2022)'),
  ('CEA', 'Tecnología de la Información Digital', 'Técnico Básico', 1, 'PROCESADORES DE TEXTO', '• 1. EL PROCESADOR DE TEXTOS MICROSOFT WORD
• 1.1. Cambiar fuente tamaño, color y efecto.
• 1.2. Autoformas y formas de relleno.
• 1.3. Insertar imágenes prediseñadas.
• 1.4. Resaltar texto de fondo.
• 2. DISEÑAR TEXTOS (CARTA, OFICIOS, CURRÍCULOS Y OTROS.)
• 2.1. Columnas y letras capitales.
• 2.2. Numeración y viñetas.
• 2.3. Tabla.
• 2.4. Tabulaciones bordes y sangrías.
• 2.5. Interlineado y espaciado.
• 3. HERRAMIENTAS DE APOYO
• 3.1. Barra de estado.
• 3.2. El corrector ortográfico.
• 4. CONFIGURACION DE PAGINA
• 4.1. Configuración de páginas.
• 4.2. Escribir en el encabezado o pie de página.
• 4.3. Numerar páginas.
• 4.4. Imprimir documentos.', 2, 25, 'Planes y Programas de Educacion Tecnica EPJA 2023 (RM 1040/2022)'),
  ('CEA', 'Tecnología de la Información Digital', 'Técnico Básico', 2, 'HOJAS DE CÁLCULO', '• 1. HACIENDO CÁLCULOS CON EXCEL
• 1.1. Barra de título.
• 1.2. Botón office.
• 1.3. Barra de herramientas de acceso rápido.
• 2. BARRA DE FÓRMULAS
• 2.1. Columnas.
• 2.2. Filas.
• 2.3. Celdas.
• 2.4. Zoom.
• 2.5. Trabajando con rangos.
• 2.6. Ingresando datos.
• 3. TRANSFORMAR LOS DATOS
• 3.1. Cambiar los bordes del rango.
• 3.2. Sumar de manera automática.
• 3.3. Aplicaciones de suma, resta, multiplicación y división.
• 3.4. Ordenando nombres.
• 3.5. Ordenando cifras.
• 3.6. Guardar archivos.
• 4. APLICAR FORMATO
• 4.1. Teclado numérico.
• 4.2. Las fórmulas en la hoja de cálculo.
• 4.3. Decimales.
• 4.4. Generar series.
• 4.5. Los gráficos en la hoja de cálculo.
• 4.6. Filtros.
• 4.7. Tablas dinámicas.
• 4.8. Funciones.', 3, 25, 'Planes y Programas de Educacion Tecnica EPJA 2023 (RM 1040/2022)'),
  ('CEA', 'Tecnología de la Información Digital', 'Técnico Básico', 2, 'HOJA DE PRESENTACIÓN', '• 1. EL ENTORNO DEL DISEÑADOR DE PRESENTACIONES
• 1.1. El diseñador de presentaciones.
• 1.2. Ingresar a Power Point.
• 1.3. Las barras de herramientas de acceso rápido y fichas.
• 1.4. Las vistas del diseñador.
• 2. DISEÑAR PRESENTACIONES
• 2.1. Crear una presentación.
• 2.2. Regla y cuadrícula del diseñador de presentaciones.
• 2.3. Insertar textos a una diapositiva.
• 2.4. Dar formato al texto.
• 2.5. Insertar imágenes a una diapositiva.
• 2.6. Serigrafía.
• 3. CONFIGURAR LA PLANTILLA DE DISEÑOS
• 3.1. Aplicar un fondo de color en una diapositiva.
• 3.2. Insertar y eliminar una diapositiva.
• 3.3. Aplicar efectos de relleno.
• 3.4. La plantilla de diseño.
• 3.5. Insertar imágenes prediseñadas.
• 3.6. Insertar textos artísticos.
• 4. CONFIGURACIÓN DE EFECTOS DE LA DIAPOSITIVA
• 4.1. Personalizar la animación de la diapositiva.
• 4.2. Los efectos de transición entre diapositivas.
• 4.3. Insertar un sonido.
• 4.4. Grabar una narración.
• 4.5. Recursos para la presentación.', 4, 25, 'Planes y Programas de Educacion Tecnica EPJA 2023 (RM 1040/2022)'),
  ('CEA', 'Tecnología de la Información Digital', 'Técnico Básico', 3, 'EMERGENTE', '• 1. COMUNICACIÓN Y LENGUAJE
• 2. INGLÉS
• 3. DACTILOGRAFÍA
• 4. OTROS', 1, 25, 'Planes y Programas de Educacion Tecnica EPJA 2023 (RM 1040/2022)'),
  ('CEA', 'Tecnología de la Información Digital', 'Técnico Auxiliar', 1, 'ENSAMBLAJE COMPUTACIONAL', '• 1. ENSAMBLAJE, CONFIGURACIÓN Y MANTENIMIENTO DE COMPUTADORAS
• 2. DEFINICIONES BÁSICOS
• 3. INSTALACIÓN DE SOFTWARE
• 4. INSTALACIÓN DE PROGRAMAS Y DRIVERS
• 5. LIMPIEZA Y MANTENIMIENTO CORRECTIVO', 1, 25, 'Planes y Programas de Educacion Tecnica EPJA 2023 (RM 1040/2022)'),
  ('CEA', 'Tecnología de la Información Digital', 'Técnico Auxiliar', 1, 'DISEÑO GRÁFICO I', '• 1. DIBUJO VECTORIAL
• 2. TRANSFORMACIONES Y MODIFICACIONES
• 3. TEXTO Y DIAGRAMACIÓN
• 4. DISEÑO DE LOGOTIPOS
• 5. DISEÑO DE ÍCONOS
• 6. DISEÑO INFOGRÁFICO
• 7. DISEÑO DE BANNERS', 2, 25, 'Planes y Programas de Educacion Tecnica EPJA 2023 (RM 1040/2022)'),
  ('CEA', 'Tecnología de la Información Digital', 'Técnico Auxiliar', 2, 'HOJA DE CÁLCULOS II', '• 1. OPCIONES AVANZADAS DE EDICIÓN
• 2. USO DE FILTROS
• 3. FUNCIONES ESTADÍSTICAS
• 4. FUNCIONES MATEMÁTICAS Y TRIGONOMÉTRICAS
• 5. FUNCIÓN LÓGICA
• 6. FUNCIONES DE BÚSQUEDA Y REFERENCIA
• 7. FUNCIONES DE FECHA Y HORA
• 8. FUNCIONES DE BASE DE DATOS
• 9. TABLAS Y GRÁFICOS DINÁMICOS
• 10. BASES DE DATOS
• 11. REPRESENTACIÓN GRÁFICA
• 12. PROTECCIÓN DE DATOS', 3, 25, 'Planes y Programas de Educacion Tecnica EPJA 2023 (RM 1040/2022)'),
  ('CEA', 'Tecnología de la Información Digital', 'Técnico Auxiliar', 2, 'INTERNET', '• 1. CONOCIENDO Y PROFUNDIZANDO INTERNET
• 2. PROFUNDIZANDO INTERNET
• 2.1. Buscadores.
• 2.2. Páginas web.
• 2.3. Aplicaciones web.
• 3. EL CORREO ELECTRÓNICO
• 3.1. Plataformas educativas virtuales.', 4, 25, 'Planes y Programas de Educacion Tecnica EPJA 2023 (RM 1040/2022)'),
  ('CEA', 'Tecnología de la Información Digital', 'Técnico Auxiliar', 3, 'EMERGENTE', '• 1. CONTABILIDAD BÁSICA Y DE COSTOS
• 2. ALGORITMOS
• 3. SERIGRAFÍA
• 4. OTROS', 1, 25, 'Planes y Programas de Educacion Tecnica EPJA 2023 (RM 1040/2022)'),
  ('CEA', 'Tecnología de la Información Digital', 'Técnico Medio I', 1, 'MANTENIMIENTO DE COMPUTADORAS', '• 1. MANTENIMIENTO PREVENTIVO
• 1.1. Introducción al mantenimiento preventivo.
• 1.2. Diagnóstico Preliminar.
• 1.3. Planificación.
• 1.4. Programas de diagnóstico.
• 2. MANTENIMIENTO CORRECTIVO
• 2.1. Introducción al mantenimiento correctivo.
• 2.2. Mantenimiento en CPU de escritorio.
• 2.3. Mantenimiento de laptop.
• 2.4. Mantenimiento de impresoras.', 1, 25, 'Planes y Programas de Educacion Tecnica EPJA 2023 (RM 1040/2022)'),
  ('CEA', 'Tecnología de la Información Digital', 'Técnico Medio I', 1, 'DISEÑO GRÁFICO II', '• 1. EDICIÓN FOTOGRÁFICA
• 1.1. Introducción a programas de edición.
• 2. USO DE LA BARRA DE HERRAMIENTAS
• 3. TIPOS DE SELECCIÓN
• 4. MANEJO DE CAPAS
• 5. MANIPULACIÓN DE IMÁGENES
• 6. CREACIÓN DE UNA COMPOSICIÓN
• 7. USO DE FILTROS
• 8. USO DE ESTILOS', 2, 25, 'Planes y Programas de Educacion Tecnica EPJA 2023 (RM 1040/2022)'),
  ('CEA', 'Tecnología de la Información Digital', 'Técnico Medio I', 2, 'HOJA DE CÁLCULOS AVANZADO', '• 1. MACROS
• 2. APLICACIÓN DE TABLAS DINÁMICAS
• 3. FILTROS AVANZADOS', 3, 25, 'Planes y Programas de Educacion Tecnica EPJA 2023 (RM 1040/2022)'),
  ('CEA', 'Tecnología de la Información Digital', 'Técnico Medio I', 2, 'INTERNET Y TIC', '• 1. INTRODUCCIÓN AL INTERNET
• 2. SERVICIO DE USOS HABITUAL
• 3. SERVICIOS AVANZADOS
• 4. PROGRAMAS DE INTERCAMBIO P2P
• 5. UNIDAD TEMÁTICA II
• 6. DEFINICIONES DE SEGURIDAD
• 7. CORREO ELECTRÓNICO AVANZADO
• 8. COMERCIO ELECTRÓNICO
• 10. REDES SOCIALES
• 11. APLICACIONES GUBERNAMENTALES Y NO GUBERNAMENTALES
• 12. PAGO DE SERVICIOS ONLINE', 4, 25, 'Planes y Programas de Educacion Tecnica EPJA 2023 (RM 1040/2022)'),
  ('CEA', 'Tecnología de la Información Digital', 'Técnico Medio I', 3, 'EMPRENDIMIENTO PRODUCTIVO', '', 1, 25, 'Planes y Programas de Educacion Tecnica EPJA 2023 (RM 1040/2022)'),
  ('CEA', 'Tecnología de la Información Digital', 'Técnico Medio II', 1, 'EDICIÓN DE AUDIO', '• 1. UNIDADES DE MEDIDA PARA EL AUDIO
• 2. INTERFAZ GRÁFICA
• 3. ESPACIO DE TRABAJO
• 4. PANELES
• 5. BARRA DE MENÚ
• 6. BARRA DE HERRAMIENTAS
• 7. BARRA DE ESTADO
• 8. PERSONALIZACIÓN DEL ESPACIO DE TRABAJO
• 9. PREFERENCIAS
• 10. MÉTODO DE TRABAJO FORMA DE ONDA
• 11. MÉTODO DE TRABAJO MULTIPISTA
• 12. MANIPULACIÓN DE ARCHIVOS DE AUDIO
• 12.1. Importación.
• 12.2. Grabación.
• 12.3. Reproducción.
• 12.4. Edición.
• 12.5. Sonido envolvente.', 1, 25, 'Planes y Programas de Educacion Tecnica EPJA 2023 (RM 1040/2022)'),
  ('CEA', 'Tecnología de la Información Digital', 'Técnico Medio II', 1, 'EDICIÓN DE VIDEO', '• 1. REQUISITOS DEL SISTEMA
• 1.1. Asistencia.
• 1.2. Instalación del software.
• 1.3. Descripción general.
• 1.4. Ventana principal.
• 1.5. Barra de herramientas.
• 1.6. Visualización del tiempo.
• 2. BARRA DE MARCADORES
• 2.1. Barra de comandos.
• 2.2. Lista de pistas.
• 2.3. Escala de tiempo (vista de pista).
• 2.4. Creación de proyectos.
• 2.5. Área de anclaje de ventanas y anclaje de ventanas flotantes.
• 3. MOVIMIENTO DE EVENTOS A LO LARGO DE LA ESCALA DE TIEMPO
• 3.1. Uso de la escala de tiempo (vista de pista).
• 3.2. Técnicas básicas de edición.
• 3.3. Renderizado de un proyecto.', 2, 25, 'Planes y Programas de Educacion Tecnica EPJA 2023 (RM 1040/2022)'),
  ('CEA', 'Tecnología de la Información Digital', 'Técnico Medio II', 2, 'GESTORES DE CONTENIDO', '• 1. INTRODUCCIÓN AL CMS
• 1.1. Definición.
• 1.2. Ventajas y desventajas.
• 1.3. Principales funciones.
• 1.4. Características y tipos.
• 1.5. Diferencias entre CMS, LMS y LCMS.
• 2. GESTOR DE CONTENIDOS
• 2.1. Instalar gestor de contenidos.
• 2.2. Administración de la web.
• 2.3. Configuración básica.
• 3. APLICACIÓN EN EMPRENDIMIENTOS
• 3.1. Elaboración de sitios web.
• 3.2. Implementación en el emprendimiento productivos.', 3, 25, 'Planes y Programas de Educacion Tecnica EPJA 2023 (RM 1040/2022)'),
  ('CEA', 'Tecnología de la Información Digital', 'Técnico Medio II', 2, 'INSTALACIÓN BÁSICA Y CONFIGURACIÓN DE REDES', '• 1. INTRODUCCIÓN
• 1.1. Reseña Histórica.
• 1.2. Clasificación de las redes de datos
• 1.3. Topologías de Red
• 1.4. Formas de transmisión.
• 2. CABLEADO ESTRUCTURADO
• 2.1. Introducción.
• 2.2. Componentes de un cableado estructurado.
• 2.3. Cables: Norma A, Norma B.
• 2.4. Estándares de red.
• 3. PROTOCOLOS
• 3.1. Modelo de capa OSI y TCP/ IP.
• 3.2. Numeración MAC en Dispositivos.
• 4. REDES LAN E INALÁMBRICAS
• 4.1. Instalación y configuración de una red LAN. WLAN.
• 4.2. Dispositivos para una red inalámbrica.
• 4.3. Tarjetas inalámbricas: entrada PCI y USB.
• 4.4. Router inalámbrico.
• 4.5. Configuración de router inalámbricos.', 4, 25, 'Planes y Programas de Educacion Tecnica EPJA 2023 (RM 1040/2022)'),
  ('CEA', 'Tecnología de la Información Digital', 'Técnico Medio II', 3, 'MODALIDADES DE GRADUACIÓN', '', 1, 25, 'Planes y Programas de Educacion Tecnica EPJA 2023 (RM 1040/2022)'),
  ('CEA', 'Textil y Confección', 'Técnico Básico', 1, 'MATEMÁTICA APLICADA', '• 1. OPERACIONES ARITMÉTICAS BÁSICAS
• 2. SISTEMA MÉTRICO DECIMAL
• 3. REDUCCIÓN MÉTRICA EN ESCALA
• 4. GEOMETRÍA BÁSICA
• 5. FIGURAS GEOMÉTRICAS
• 6. PRESUPUESTOS
• 7. LENGUAJE TÉCNICO', 1, 25, 'Planes y Programas de Educacion Tecnica EPJA 2023 (RM 1040/2022)'),
  ('CEA', 'Textil y Confección', 'Técnico Básico', 1, 'BASES GENERALES DE LA TEXTIL Y CONFECCIÓN', '• 1. INTRODUCCIÓN A LA TEXTIL Y CONFECCIÓN
• 2. SEGURIDAD INDUSTRIAL
• 3. OPERATIVIDAD DE MÁQUINAS
• 4. PUNTOS BÁSICOS
• 5. MANTENIMIENTO PREVENTIVO DE LAS MÁQUINAS', 2, 25, 'Planes y Programas de Educacion Tecnica EPJA 2023 (RM 1040/2022)'),
  ('CEA', 'Textil y Confección', 'Técnico Básico', 2, 'PATRONAJE BÁSICO DE PRENDAS', '• 1. TOMA DE MEDIDAS
• 2. PATRONAJE BÁSICO DE FALDAS
• 3. PATRONAJE BÁSICO DE BLUSAS
• 4. PATRONAJE DE VESTIDOS', 3, 25, 'Planes y Programas de Educacion Tecnica EPJA 2023 (RM 1040/2022)'),
  ('CEA', 'Textil y Confección', 'Técnico Básico', 2, 'CONFECCIÓN DE BLUSAS, CAMISAS Y FALDAS', '• 1. TOMA DE MEDIDAS
• 2. TRAZADO DEL MOLDE BÁSICO DE LA BLUSA
• 3. ENSAMBLADO Y CONFECCIÓN DE LA BLUSA BASE
• 4. BLUSA CON DIFERENTES TIPOS DE PINZAS
• 5. TRANSFORMACIÓN DE BLUSAS
• 6. TRAZADO DEL MOLDE BÁSICO DE LA CAMISA
• 7. ENSAMBLADO Y CONFECCIÓN DE LA CAMISA
• 8. TRANSFORMACIÓN DE LA CAMISA
• 9. TOMA DE MEDIDAS DE LA FALDA
• 10. TRAZADO DEL MOLDE BASE DE LA FALDA
• 11. ENSAMBLADO Y CONFECCIÓN DE LA FALDA BASE
• 12. TIPOS DE FALDAS:
• 12.1. Falda Clásica o tubo.
• 12.2. Falda medio circular.
• 12.3. Circular y doble circular.
• 12.4. Falda Plisada o tableada.
• 12.5. Transformación de faldas.', 4, 25, 'Planes y Programas de Educacion Tecnica EPJA 2023 (RM 1040/2022)'),
  ('CEA', 'Textil y Confección', 'Técnico Básico', 3, 'EMERGENTE', '• 1. MANTENIMIENTO Y REPARACIÓN DE MÁQUINAS
• 2. SASTRERÍA
• 3. ANÁLISIS DE FIBRA Y MATERIALES
• 4. ESTAMPADO Y CONTROL DE CALIDAD
• 5. OTROS', 1, 25, 'Planes y Programas de Educacion Tecnica EPJA 2023 (RM 1040/2022)'),
  ('CEA', 'Textil y Confección', 'Técnico Auxiliar', 1, 'TÉCNICAS DE ENSAMBLADO', '• 1. TIPOS DE CUELLOS
• 2. TIPOS DE BOLSILLOS
• 3. TIPOS DE MANGAS
• 4. TIPOS DE OJALES
• 5. TÉCNICAS DE COSTURA DEL ELÁSTICO
• 6. RELACIONES HUMANAS
• 7. ORATORIA Y LIDERAZGO', 1, 25, 'Planes y Programas de Educacion Tecnica EPJA 2023 (RM 1040/2022)'),
  ('CEA', 'Textil y Confección', 'Técnico Auxiliar', 1, 'CONFECCIÓN Y TRANSFORMACIÓN DE ROPA DE DORMIR', '• 1. PATRONAJE, TRANSFORMACIÓN Y CONFECCIÓN
• 2. PIJAMA DE VARÓN
• 3. PIJAMA DE MUJER
• 4. CAMISÓN Y BEYBIDOL
• 5. LENCERÍA
• 6. BATA', 2, 25, 'Planes y Programas de Educacion Tecnica EPJA 2023 (RM 1040/2022)'),
  ('CEA', 'Textil y Confección', 'Técnico Auxiliar', 2, 'CONFECCIÓN Y TRANSFORMACIÓN DE PANTALONES', '• 1. MEDIDAS ANATÓMICAS
• 2. TRAZO Y TRANSFORMACIÓN DEL PATRÓN BASE
• 3. TIPOS DE PANTALÓN
• 4. TÉCNICAS DEL TIZADO Y CORTE
• 5. PROCESO DE CONFECCIÓN DEL PANTALÓN', 3, 25, 'Planes y Programas de Educacion Tecnica EPJA 2023 (RM 1040/2022)'),
  ('CEA', 'Textil y Confección', 'Técnico Auxiliar', 2, 'CONFECCIÓN DE UNIFORMES ESCOLARES', '• 1. SELECCIÓN DEL MODELO Y MATERIAL
• 2. TOMA DE MEDIDAS
• 3. PATRONAJE DEL MOLDE BÁSICO
• 4. GUARDAPOLVO, MANDIL ESCOLAR Y JAMPER
• 5. PROCESO DE CORTADO Y CONFECCIÓN DE LA PRENDA', 4, 25, 'Planes y Programas de Educacion Tecnica EPJA 2023 (RM 1040/2022)'),
  ('CEA', 'Textil y Confección', 'Técnico Auxiliar', 3, 'EMERGENTE', '• 1. PRENDAS DE ALTA COSTURA
• 2. SEGURIDAD INDUSTRIAL
• 3. BORDADO ARTESANAL
• 4. OTROS', 1, 25, 'Planes y Programas de Educacion Tecnica EPJA 2023 (RM 1040/2022)'),
  ('CEA', 'Textil y Confección', 'Técnico Medio I', 1, 'CONTABILIDAD BÁSICA', '• 1. CÁLCULO DE COSTOS
• 1.1. Costos fijos.
• 1.2. Costos variables.
• 1.3. Costo de producción.
• 1.4. Costos de venta.
• 2. PUNTO DE EQUILIBRIO PRODUCTIVO.
• 2.1. Porcentaje de utilidad.', 1, 25, 'Planes y Programas de Educacion Tecnica EPJA 2023 (RM 1040/2022)'),
  ('CEA', 'Textil y Confección', 'Técnico Medio I', 1, 'CONFECCIÓN Y TRANSFORMACIÓN DE ROPA INFANTIL', '• 1. TABLA DE MEDIDAS ESTÁNDARES
• 2. TRAZADO Y CONFECCIÓN DEL VESTIDO BÁSICO DE NIÑA
• 3. CAMISA DE NIÑO
• 4. PANTALÓN DE NIÑO', 2, 25, 'Planes y Programas de Educacion Tecnica EPJA 2023 (RM 1040/2022)'),
  ('CEA', 'Textil y Confección', 'Técnico Medio I', 2, 'CONFECCIÓN Y TRANSFORMACIÓN DE VESTIDOS', '• 1. ELECCIÓN DEL MODELO
• 2. TRAZADO, TRANSFORMACIÓN DEL PATRÓN BASE
• 3. CONFECCIÓN DEL VESTIDO
• 4. VESTIDO CASUAL
• 5. VESTIDO DE FIESTA
• 6. VESTIDO CON CORSET
• 7. VESTIDO CORTE PRINCESA
• 8. VESTIDO CORTE SIRENA', 3, 25, 'Planes y Programas de Educacion Tecnica EPJA 2023 (RM 1040/2022)'),
  ('CEA', 'Textil y Confección', 'Técnico Medio I', 2, 'ROPA DEPORTIVA', '• 1. TABLA DE MEDIDA UNIVERSAL
• 2. TRAZO BÁSICO Y TRANSFORMACIÓN DE LA POLERA
• 3. CONFECCIÓN DE LA POLERA
• 4. TRAZO BÁSICO Y TRANSFORMACIÓN DE LA CHAQUETA DEPORTIVA
• 5. CONFECCIÓN DE LA CHAQUETA DEPORTIVA
• 6. TRAZO BÁSICO Y TRANSFORMACIÓN DEL BUZO DEPORTIVO
• 7. CONFECCIÓN DEL BUZO DEPORTIVO', 4, 25, 'Planes y Programas de Educacion Tecnica EPJA 2023 (RM 1040/2022)'),
  ('CEA', 'Textil y Confección', 'Técnico Medio I', 3, 'EMPRENDIMIENTO PRODUCTIVO', '', 1, 25, 'Planes y Programas de Educacion Tecnica EPJA 2023 (RM 1040/2022)'),
  ('CEA', 'Textil y Confección', 'Técnico Medio II', 1, 'TRAJE DE DOS PIEZAS', '• 1. PATRONAJE Y TRANSFORMACIÓN DEL BLEYSER
• 2. CONFECCIÓN DEL BLEYSER
• 3. PATRONAJE Y TRANSFORMACIÓN DEL VESTIDO
• 4. CONFECCIÓN DEL VESTIDO
• 5. PATRONAJE Y TRANSFORMACIÓN DEL PANTALÓN
• 6. CONFECCIÓN DEL PANTALÓN', 1, 25, 'Planes y Programas de Educacion Tecnica EPJA 2023 (RM 1040/2022)'),
  ('CEA', 'Textil y Confección', 'Técnico Medio II', 1, 'CONFECCIÓN DE ALTA COSTURA FEMENINA', '• 1. ELECCIÓN DEL MODELO DE VESTIDOS
• 2. TOMA DE MEDIDAS
• 3. TRANSFORMACIÓN DEL VESTIDO DE 15 Y DE NOVIA
• 4. CONFECCIÓN DE LOS VESTIDOS
• 5. TÉCNICAS DE APLIQUE Y PEDRERÍA', 2, 25, 'Planes y Programas de Educacion Tecnica EPJA 2023 (RM 1040/2022)'),
  ('CEA', 'Textil y Confección', 'Técnico Medio II', 2, 'ROPA DE TRABAJO INDUSTRIAL', '• 1. TABLA DE MEDIDAS ESTÁNDARES
• 2. PATRONAJE Y TRANSFORMACIÓN DE DIFERENTES UNIFORMES DE TRABAJO
• 3. CONFECCIÓN DE OVEROLES
• 4. CONFECCIÓN DE CHALECOS
• 5. CONFECCIÓN DE FILIPINAS
• 6. CONFECCIÓN DE MANDILES', 3, 25, 'Planes y Programas de Educacion Tecnica EPJA 2023 (RM 1040/2022)'),
  ('CEA', 'Textil y Confección', 'Técnico Medio II', 2, 'CONFECCIÓN Y TRANSFORMACIÓN DE ABRIGOS', '• 1. ELECCIÓN DEL MODELO Y MATERIALES
• 2. TOMA DE MEDIDAS
• 3. TRANSFORMACIÓN DEL MOLDE BASE
• 4. CONFECCIÓN DE LA PRENDA', 4, 25, 'Planes y Programas de Educacion Tecnica EPJA 2023 (RM 1040/2022)'),
  ('CEA', 'Textil y Confección', 'Técnico Medio II', 3, 'MODALIDADES DE GRADUACIÓN', '', 1, 25, 'Planes y Programas de Educacion Tecnica EPJA 2023 (RM 1040/2022)'),
  ('CEA', 'Turismo', 'Técnico Básico', 1, 'PRINCIPIOS BÁSICOS DEL TURISMO I', '• 1. HISTORIA DEL TURISMO
• 1.1. Origen y evolución del turismo.
• 1.2. Edad Antigua.
• 1.3. Grecia origen y viajes.
• 1.4. Roma.
• 1.5. Edad media.
• 1.6. Edad moderna.
• 1.7. Viajes en el nuevo mundo.
• 2. TURISMO Y SU CARÁCTER MULTIDISCIPLINARIO
• 2.1. Introducción al turismo.
• 2.2. Multidisciplinariedad del turismo.
• 3. PRODUCTO TURÍSTICO
• 3.1. Atractivos turísticos.
• 3.2. Actividades turísticas.
• 3.3. Planta turística.
• 3.4. Infraestructuras turísticas.
• 3.5. Imagen.
• 4. SISTEMA TURÍSTICO
• 4.1. Tipos de turismo.
• 4.2. Demanda turística.
• 4.3. Turismo interno.
• 4.4. Turismo receptivo.', 1, 25, 'Planes y Programas de Educacion Tecnica EPJA 2023 (RM 1040/2022)'),
  ('CEA', 'Turismo', 'Técnico Básico', 1, 'COMUNICACIÓN APLICADA AL TURISMO', '• 1. COMUNICACIÓN APLICADA AL TURISMO
• 1.1. Comunicación y expresión.
• 1.2. Comunicación, cultura y sociedad.
• 1.3. Tecnología y comunicación.
• 1.4. Comunicación e información.', 2, 25, 'Planes y Programas de Educacion Tecnica EPJA 2023 (RM 1040/2022)'),
  ('CEA', 'Turismo', 'Técnico Básico', 2, 'INGLÉS I', '• 1. MEETING PEOPLE
• 1.1. Verb to be.
• 1.2. Modal verbs Should/shouldn’t.
• 1.3. Countries, nationalities and food.
• 1.4. Cardinal and ordinal numbers.
• 1.5. International signs.
• 1.6. Dialogue: meeting people.
• 2. AT THE AIRPORT
• 2.1. Simple present tense.
• 2.2. Information questions.
• 2.3. An advertisement.
• 2.4. Information on an airline ticket.
• 2.5. Arriving and departing.
• 2.6. Dialogue: at the airport.
• 3. TIMETABLES AND SCHUDULES
• 3.1. Frequency adverbs and time expressions.
• 3.2. Possessive adjectives and prepositions of time.
• 3.3. Time and time differences.
• 3.4. Arrival and departure.
• 3.5. Airline timetable.
• 3.6. Dialogue: Two colleagues discussing about their job schedules.
• 4. AT THE HOTEL
• 4.1. There is/There are / some and any.
• 4.2. Singular and plural nouns.
• 4.3. Countable and uncountable nouns.
• 4.4. Hotels and hotel rooms.
• 4.5. Acomodation.
• 4.6. Dialogue at the hotel.', 3, 25, 'Planes y Programas de Educacion Tecnica EPJA 2023 (RM 1040/2022)'),
  ('CEA', 'Turismo', 'Técnico Básico', 2, 'LENGUA ORIGINARIA', '• 1. CARACTERÍSTICAS DE LA LENGUA ORIGINARIA
• 1.1. Las vocales y las consonantes.
• 1.2. Fonética del idioma originario.
• 1.3. Formación de palabras.
• 1.4. Verbos más comunes.
• 2. APRENDIENDO A RELACIONARSE CON LAS PERSONAS
• 2.1. Presentándose uno(a) mismo(a).
• 2.2. Pregunta para conocer a otra persona: nombre, lugar donde vive, procedencia,
• 2.3. Preguntas para saber direcciones.
• 3. PRINCIPIOS DIDÁCTICOS EN LA ENSEÑANZA DE LA LENGUA ORIGINARIA
• 3.1. Culturales.
• 3.1.1. Tradiciones y costumbres (danzas, descripción de ropa tradicional y textiles).
• 4. EL ENTORNO SOCIAL
• 4.1. La vestimenta.
• 4.2. El tiempo.
• 4.3. Lugares públicos.
• 4.4. Ocupaciones y profesiones.
• 5. EL ENTORNO LABORAL
• 5.1. Atención y servicio al cliente.
• 5.2. Preguntando sobre las personas.
• 5.3. Procedencia.
• 5.4. Pertenencia: posesivos. 5.5 Atención telefónica.
• 6. DIÁLOGOS
• 6.1. En la casa.
• 6.2. En el mercado.
• 6.3. En el centro de salud.
• 6.4. En la oficina.
• 7. PRODUCCIÓN DE LA REGIÓN
• 7.1. Flora y fauna.
• 7.2. Alimentación.
• 7.3. Tradiciones de la región.
• 8. PALABRAS Y FRASES DE USO COMÚN
• 8.1. Palabras y frases positivas y negativas.
• 8.2. Palabras referidas al entorno turístico.', 4, 25, 'Planes y Programas de Educacion Tecnica EPJA 2023 (RM 1040/2022)'),
  ('CEA', 'Turismo', 'Técnico Básico', 3, 'EMERGENTE', '• 1. GUÍA TURÍSTICA
• 2. GESTIÓN TURÍSTICA
• 3. PRINCIPIOS DE HOTELERÍA
• 4. OTROS', 1, 25, 'Planes y Programas de Educacion Tecnica EPJA 2023 (RM 1040/2022)'),
  ('CEA', 'Turismo', 'Técnico Auxiliar', 1, 'PRINCIPIOS BÁSICOS DEL TURISMO II', '• 1. OFERTA TURÍSTICA
• 1.1. Definición de atractivo turístico.
• 1.2. Recurso turístico.
• 1.3. Patrimonio turístico.
• 1.4. Categorización.
• 1.5. Jerarquización.
• 2. ATRACTIVOS TURÍSTICOS SEGÚN LA CATEGORIZACIÓN
• 2.1. Categorización de los recursos turísticos.
• 2.2. Tipos y subtipos de recursos turísticos.
• 2.3. Procedimientos para la categorización.
• 2.4. Ficha de registro del recurso didáctico.
• 3. INVENTARIACIÓN Y JERARQUIZACIÓN DE ATRACTIVOS TURÍSTICOS
• 3.1. Recopilación de la información.
• 3.2. Niveles de jerarquía.
• 3.3. Proceso de evaluación.
• 3.4. Elaboración de la ficha de inventario.
• 3.5. Tabla de equivalencias.
• 3.6. Procedimientos para jerarquizar.
• 3.7. Fichas de jerarquización del recursos.', 1, 25, 'Planes y Programas de Educacion Tecnica EPJA 2023 (RM 1040/2022)'),
  ('CEA', 'Turismo', 'Técnico Auxiliar', 1, 'GEOGRAFÍA TURÍSTICA I', '• 1. INTRODUCCIÓN A LA GEOGRAFÍA
• 1.1. ¿Qué es geografía?.
• 1.2. División geográfica.
• 1.2.1. Geografía física.
• 1.2.2. Geografía Humana.
• 1.3. La tierra, continentes y océanos.
• 1.3.1. Islas.
• 1.3.2. Penínsulas.
• 1.4. Relieve terrestre.
• 1.5. Clima.
• 2. GEOGRAFÍA TURÍSTICA
• 2.1. Introducción.
• 2.2. Localización de las actividades turísticas.
• 2.2.1. Factores espaciales.
• 2.2.2. Factores ambientales.
• 2.2.3. Factores culturales y medio ambiente.
• 2.3. Factores dinámicos.
• 3. GEOGRAFÍA DE BOLIVIA
• 3.1. Fronteras.
• 3.2. Nacimiento de Bolivia.
• 3.3. Departamentos.
• 3.4. Áreas geográficas.
• 3.5. Cuencas.
• 3.6. Cordilleras.
• 3.7. Ríos, lagos y manantiales turísticos.', 2, 25, 'Planes y Programas de Educacion Tecnica EPJA 2023 (RM 1040/2022)'),
  ('CEA', 'Turismo', 'Técnico Auxiliar', 2, 'INGLÉS II', '• 1. AT THE RESTAURANT
• 1.1. Present continuous tense.
• 1.2. Compounds with SOME and ANY.
• 1.3. Both… and, either… or, neither…nor.
• 1.4. Foods and drinks.
• 1.5. Vocabulary in the restaurant.
• 1.6. Dialogue in the restaurant.
• 2. TRAVEL DOCUMENTS
• 2.1. Past tense of BE (was/were).
• 2.2. How much/ How many.
• 2.3. Boarding pass.
• 2.4. Filling in a form.
• 2.5. A departure card.
• 2.6. Formal and Informal letters.
• 3. TRAVELING PLACES
• 3.1. Regular and irregular verbs.
• 3.2. Simple past tense and adverbs of time.
• 3.3. Conjuctions.
• 3.4. Describing traveling places in Bolivia.
• 3.5. Hotel guests
• 3.6. Dialogue colleagues discuss a very full business trip', 3, 25, 'Planes y Programas de Educacion Tecnica EPJA 2023 (RM 1040/2022)'),
  ('CEA', 'Turismo', 'Técnico Auxiliar', 2, 'TECNOLOGÍA DE LA INFORMACIÓN APLICADA AL TURISMO', '• 1. MICROSOFT OFFICE
• 1.1. Uso de las TICs en el turismo.
• 1.2. Manejo de texto (Word).
• 1.3. Manejo de hojas de cálculo (Excel).
• 1.4. Manejo de diapositivas (power point).
• 1.5. Internet.
• 2. PHOTOSHOP
• 2.1. Estructura del programa.
• 2.2. Utilización de marcadores.
• 2.3. Manejo de montajes.
• 2.4. Manejo de efectos.
• 3. PREMIER
• 3.1. Estructura del programa.
• 3.2. Utilización de marcadores o seleccionadores.
• 3.3. Manejo de capas y colores.
• 3.4. Manejo de efectos.
• 4. ILUSTRATOR
• 4.1. Estructura del programa.
• 4.2. Formatos de imagen.
• 4.3. Manejo de efectos.', 4, 25, 'Planes y Programas de Educacion Tecnica EPJA 2023 (RM 1040/2022)'),
  ('CEA', 'Turismo', 'Técnico Auxiliar', 3, 'SEGURIDAD TURÍSTICA Y PRIMEROS AUXILIOS', '• 1. SEGURIDAD TURÍSTICA
• 1.1. Introducción de seguridad turística.
• 1.2. Importancia y proyección de la seguridad turística.
• 1.3. La seguridad turística en el marco de la OMT.
• 1.4. Aspectos de la seguridad valorables por los turistas.
• 1.5. La seguridad en los destinos derivada de los fenómenos naturales.
• 1.6. La acción de los gobiernos para fomentar la seguridad turística.
• 2. GESTIÓN DE RIESGOS DE LA ACTIVIDAD TURÍSTICA
• 2.1. Riesgo.
• 2.2. Amenaza.
• 2.3. Vulnerabilidad.
• 2.4. Geografía, clima y condiciones.
• 2.5. Plan de prevención y manejo de riesgos.
• 2.6. Identificación y caracterización de los peligros y amenazas.
• 2.7. Pautas para abandonar lugares con riesgo.
• 3. PROTOCOLO DE SEGURIDAD
• 3.1. Prevención y evaluación de riesgos en actividades turísticas.
• 3.2. Medidas de protección pasiva y activa.
• 3.3. Acciones preventivas.
• 3.4. Seguridad en programas turísticos.
• 3.5. Trato de personas con discapacidades.
• 4. EL GUÍA DE TURISMO Y LOS RIESGOS DE SU PROFESIÓN
• 4.1. Preparación.
• 4.2. Alimentación e hidratación.
• 4.3. Grupo humano.
• 5. PRIMEROS AUXILIOS
• 5.1. Introducción a primeros auxilios.
• 5.2. Elementos de un botiquín.
• 5.3. Tipos de accidentes y como auxiliarlos.
• 5.4. Normas de actuación.
• 6. PAS (PROTEGER, AVISAR Y SOCORRER)
• 7. EVALUACIÓN SECUNDARIA
• 7.1. VOS (ver, oír y sentir).
• 7.2. RCP (Respiración cardiopulmonar).
• 8. CONDICIONES DE ALTO RIESGO
• 8.1. Los huesos y articulaciones.
• 8.2. Contusiones.
• 8.3. Heridas.
• 8.4. Luxaciones.
• 8.5. Fracturas.', 1, 25, 'Planes y Programas de Educacion Tecnica EPJA 2023 (RM 1040/2022)'),
  ('CEA', 'Turismo', 'Técnico Medio I', 1, 'PATRIMONIO CULTURAL Y NATURAL DE BOLIVIA I', '• 1. HISTORIA DE BOLIVIA
• 1.1. Bolivia prehispánica.
• 1.2. Régimen Colonial.
• 1.3. La República.
• 1.4. Estado Plurinacional de Bolivia.
• 2. CARACTERÍSTICAS DEL PATRIMONIO CULTURAL TANGIBLE E INTANGIBLE
• 2.1. Definición de patrimonio turístico cultural.
• 2.2. Características de la cultura.
• 2.3. Elementos componentes de la cultura.
• 2.4. Dimensiones del patrimonio cultural.
• 2.5. Expresiones culturales de los pueblos de Bolivia.
• 2.6. Legislación del patrimonio cultural.
• 2.7. Patrimonio nacional.
• 2.8. Patrimonio cultural y natural.
• 2.9. Patrimonio cultural tangible.
• 2.10. Patrimonio cultural intangible.
• 3. ETNOGRAFÍA Y FOLKLORE
• 3.1. Introducción y Definiciones de Folklore.
• 3.2. Orígenes del hecho folklórico.
• 3.3. Bailes, danzas y ritos ceremoniales de Bolivia.
• 3.4. Danzas, bailes y ritos ceremoniales de los Andes.
• 3.5. Danzas, bailes y ritos ceremoniales de los Valles.
• 3.6. Danzas, bailes y ritos ceremoniales del Oriente.
• 4. TRADICIONES Y SABERES LOCALES
• 4.1. Características generales.
• 4.2. Lectura literal, alegórica, simbólica.
• 4.3. Mitos y leyendas de Bolivia.
• 4.4. Mitos y leyendas de los andes.
• 4.5. Mitos y leyendas de los valles.
• 4.6. Mitos y leyendas del oriente.', 1, 25, 'Planes y Programas de Educacion Tecnica EPJA 2023 (RM 1040/2022)'),
  ('CEA', 'Turismo', 'Técnico Medio I', 1, 'GEOGRAFÍA TURÍSTICA II', '• 1. DESTINOS TURÍSTICOS
• 1.1. Salar de Uyuni.
• 1.2. Potosí.
• 1.3. Sucre.
• 1.4. Toro Toro.
• 1.5. Lago Titicaca.
• 1.6. Tiwanaku.
• 1.7. Madidi.
• 1.8. Oruro.
• 1.8.1. Carnaval.
• 1.9. Trópico de Cochabamba.
• 1.10. El Chaco.
• 1.11. Misiones.
• 1.12. Pantanal.
• 1.13. Amazonía.
• 2. SISTEMAS DE INFORMACIÓN GEOGRÁFICA
• 2.1. Google Earth.
• 2.2. Producción cartografía turística.
• 3. EL MEDIO AMBIENTE
• 3.1. El hombre y el impacto sobre la naturaleza.
• 3.2. La contaminación atmosférica.
• 3.3. Principales contaminantes atmosféricos.
• 3.4. Principales contaminantes del agua.
• 3.5. Principales contaminantes del suelo.', 2, 25, 'Planes y Programas de Educacion Tecnica EPJA 2023 (RM 1040/2022)'),
  ('CEA', 'Turismo', 'Técnico Medio I', 2, 'INGLÉS III', '• 1. TRAVEL AND TOURISM
• 1.1. Imperatives.
• 1.2. Adjetives for jobs skills.
• 1.3. Describing job routines.
• 1.4. Tourism industry and categories.
• 1.5. An e-mail.
• 1.6. Dialogue exchanging information in a travel agency.
• 2. TOURISM ORGANIZATION
• 2.1. Future with BE GOING TO.
• 2.2. Future with WILL.
• 2.3. Aspects of tourism.
• 2.4. Types of tourism organizations.
• 2.5. Filling in an online travel search form.
• 2.6. Dialogue asking for information in order to market holidays Effectively.
• 3. PROMOTION AND MARKETING
• 3.1. Comparatives of adjectives.
• 3.2. Superlatives of adjectives.
• 3.3. Marketing terms.
• 3.4. E-marketing strategies.
• 3.5. information from a radio promotion.
• 3.6. Dialogue in a company.', 3, 25, 'Planes y Programas de Educacion Tecnica EPJA 2023 (RM 1040/2022)'),
  ('CEA', 'Turismo', 'Técnico Medio I', 2, 'DISEÑO DE PRODUCTOS TURÍSTICOS I', '• 1. INTRODUCCIÓN AL TURISMO
• 1.1. Turismo.
• 1.2. Sistema turístico.
• 1.3. Productos turísticos.
• 1.4. Tipos de productos turísticos.
• 2. PRODUCTOS TURÍSTICOS
• 2.1. Definición del producto.
• 2.2. Elementos de un producto turístico.
• 2.3. Clasificación de los productos turísticos.
• 2.3.1. Productos turísticos naturales.
• 2.3.2. Productos turísticos culturales.
• 2.3.3. Productos turísticos de aventura.
• 3. ELEMENTOS DE UN PRODUCTO TURÍSTICO
• 3.1. Atractivos turísticos.
• 3.2. Accesibilidad.
• 3.3. Facilidades.
• 3.4. Imagen.
• 3.5. Costo y precio.
• 4. DISEÑO DE PRODUCTOS TURÍSTICOS
• 4.1. Identificación del potencial turístico.
• 4.2. Definición de la situación actual.
• 4.3. Análisis FODA.
• 4.4. Determinación de programas.
• 4.5. Nombre del producto.
• 4.6. Objetivos.
• 4.7. Problema.
• 4.8. Oferta.
• 4.9. Demanda.
• 4.10. La superestructura.
• 4.11. Paquetes turísticos.
• 4.12. Definición de costos y precio.
• 4.13. Comercialización.
• 5. PLAN DE NEGOCIOS
• 5.1. Descripción del producto turístico.
• 5.2. Estudio de mercado.
• 5.3. Estudio de inversión.
• 5.4. Estudio de ingresos y egresos.', 4, 25, 'Planes y Programas de Educacion Tecnica EPJA 2023 (RM 1040/2022)'),
  ('CEA', 'Turismo', 'Técnico Medio I', 3, 'EMPRENDIMIENTO PRODUCTIVO', '• 1. MERCADO Y GENERACIÓN DE IDEAS
• 1.1. Viabilidad del producto.
• 1.2. Generación de idea.
• 2. ESTUDIO DE MERCADO
• 2.1. Planificación.
• 2.2. Muestreo.
• 2.3. Trabajo de campo.
• 2.4. Análisis y tabulación de resultados.
• 3. COSTOS Y PRESUPUESTOS
• 3.1. Identificación de costos fijos.
• 3.2. Identificación de costos variables.
• 3.3. Determinación de punto de equilibrio.
• 3.4. Análisis costo y beneficio.
• 4. EDUCACIÓN EMPRENDEDORA
• 4.1. Idea de negocios.
• 4.2. El espíritu emprendedor.
• 4.3. Emprendimiento.
• 4.4. Emprendimiento en Bolivia.
• 5. PYME Y GESTIÓN DE NEGOCIOS.
• 6. ESTRUCTURA DE PLAN DE NEGOCIOS.', 1, 25, 'Planes y Programas de Educacion Tecnica EPJA 2023 (RM 1040/2022)'),
  ('CEA', 'Turismo', 'Técnico Medio II', 1, 'DESARROLLO DE LA CREATIVIDAD Y MIRADA EMPRESARIAL', '• 1. ANÁLISIS ECONÓMICO
• 1.1. Micro y macro economía.
• 1.2. Estudio de mercados de la especialidad.
• 1.3. Análisis de complejos y unidades productivas.
• 1.4. Planificación a corto, mediano y largo plazo.
• 2. PROCEDIMIENTO PARA EL DISEÑO DE PRODUCTOS TURÍSTICOS
• 2.1. Preparación inicial.
• 2.2. Determinación de las oportunidades existentes para el desarrollo de nuevos productos turísticos.
• 2.3. Estructuración del producto turístico.
• 2.4. Proceso de prestación del producto turístico.
• 2.5. Proceso de comercialización.
• 2.6. Análisis de la viabilidad económica y medioambiental.
• 2.7. Implementación.
• 2.8. Evaluación y retroalimentación del proceso de diseño y desarrollo del producto.
• 3. CREATIVIDAD INNOVADORA
• 3.1. Pensamiento creativo.
• 3.2. Fases de la creatividad.
• 3.3. Búsqueda de nuevas ideas.
• 3.4. Genios de la creatividad.
• 3.5. Técnicas de creatividad.
• 3.6. Gestión creativa de conflictos.
• 3.7. Equipo y conducta creativa.
• 4. GESTIÓN DE EMPRESAS TURÍSTICAS
• 4.1. Gestión de recursos humanos en el sector turístico.
• 4.2. Gestión medioambiental en la empresa turística.
• 4.3. Gestión de la pyme turística.
• 4.4. Creatividad para la gestión de empresas.
• 4.5. Creación y organización de empresas.
• 4.5.1. Mapas mentales.
• 4.5.2. Empresas exitosas, características.
• 4.5.3. Reuniones efectivas.
• 5. ARTICULACIÓN EMPRESARIAL Y CONGLOMERADO,
• 5.1. Ventajas y desventajas.', 1, 25, 'Planes y Programas de Educacion Tecnica EPJA 2023 (RM 1040/2022)'),
  ('CEA', 'Turismo', 'Técnico Medio II', 1, 'PATRIMONIO CULTURAL Y NATURAL DE BOLIVIA II', '• 1. ASPECTOS GENERALES DEL PATRIMONIO NATURAL Y PAISAJÍSTICO
• 1.1. Introducción.
• 1.2. Definición de patrimonio natural.
• 1.3. Características patrimonio natural de Bolivia.
• 1.4. Normas del patrimonio natural.
• 2. ÁREAS PROTEGIDAS DE BOLIVIA
• 2.1. Marco conceptual básico.
• 2.2. SERNAP.
• 2.3. Clasificación de las áreas protegidas.
• 2.4. Descripción de cada área protegida.
• 3. PLAN DE MANEJO DE ÁREAS PROTEGIDAS DE BOLIVIA
• 3.1. Zonificación del área.
• 3.2. Determinación de capacidad de carga.
• 3.3. Diseño de programas y proyectos.
• 4. DESARROLLO DEL TURISMO SUSTENTABLE Y SOSTENIBLE
• 4.1. Económico.
• 4.2. Sociocultural.
• 4.3. Medioambiental.
• 5. PILARES DE LA SOSTENIBILIDAD TURÍSTICA
• 5.1. Cambio climático.
• 5.2. Destrucción de ecosistemas.
• 6. POLÍTICAS DE TURISMO SOSTENIBLE EN BOLIVIA
• 6.1. Agenda 2030.
• 6.2. Turismo Sostenible y comunidades locales.
• 6.3. Turismo comunitario.', 2, 25, 'Planes y Programas de Educacion Tecnica EPJA 2023 (RM 1040/2022)'),
  ('CEA', 'Turismo', 'Técnico Medio II', 2, 'DISEÑO DE PRODUCTOS TURÍSTICOS II', '• 1. DISEÑO DE PRODUCTOS TURÍSTICOS
• 1.1. Identificación del potencial turístico.
• 1.2. Definición de la situación actual.
• 1.3. Análisis FODA.
• 1.4. Determinación de programas.
• 1.5. Nombre del producto.
• 1.6. Objetivos.
• 1.7. Problema.
• 1.8. Oferta.
• 1.8.1. Demanda.
• 1.8.2. La superestructura.
• 1.9. Paquetes turísticos.
• 1.10. Definición de costos y precio.
• 1.11. Comercialización.
• 2. PLAN DE NEGOCIOS
• 2.1. Descripción del producto turístico.
• 2.2. Estudio de mercado.
• 2.3. Estudio de inversión.
• 2.4. Estudio de ingresos y egresos.
• 3. ESTRATEGIAS DE CRECIMIENTO
• 3.1. Dirigir la estrategia de crecimiento de una empresa
• 3.2. Dirigir procesos de transformación en empresas y proyectos
• 3.3. Validar si tu producto/servicio encaja en el mercado
• 3.4. Aprender sobre los modelos para atraer más clientes', 3, 25, 'Planes y Programas de Educacion Tecnica EPJA 2023 (RM 1040/2022)'),
  ('CEA', 'Turismo', 'Técnico Medio II', 2, 'MERCADOTÉCNICA TURÍSTICA', '• 1. DEFINICIÓN Y FUNDAMENTOS DE MARKETING
• 2. PLANIFICACIÓN COMERCIAL
• 3. LA SEGMENTACIÓN DE MERCADOS Y POSICIONAMIENTO
• 4. EL COMPORTAMIENTO DEL CONSUMIDOR
• 5. EL PRODUCTO
• 6. PRECIO', 4, 25, 'Planes y Programas de Educacion Tecnica EPJA 2023 (RM 1040/2022)'),
  ('CEA', 'Turismo', 'Técnico Medio II', 3, 'MODALIDADES DE GRADUACIÓN', '', 1, 25, 'Planes y Programas de Educacion Tecnica EPJA 2023 (RM 1040/2022)'),
  ('CEA', 'Viticultura y Enología', 'Técnico Básico', 1, 'MATEMÁTICA APLICADA', '• 1. EXPRESIONES ALGEBRAICAS
• 1.1. Teoría de exponentes.
• 1.2. Potenciación.
• 1.3. Operaciones algebraicas.
• 1.4. Productos notables.
• 1.5. Notación factorial.
• 2. SISTEMAS DE ECUACIONES LINEALES
• 2.1. Forma general de ecuaciones lineales.
• 2.2. Resolución de sistemas de ecuaciones lineales.
• 2.3. Problemas de aplicación.
• 3. FUNCIONES
• 3.1. Tipos de funciones.
• 3.2. Representación gráfica.
• 3.3. Funciones inversas.
• 3.4. Operaciones entre funciones.
• 3.5. Problemas de aplicación.
• 4. CÁLCULO DE MEDIDAS MÁS UTILIZADOS EN LA VITIVINICULTURA
• 4.1. Unidades de medida (masa, volumen y superficies).
• 4.2. Unidades de medición.
• 4.3. Notación científica (sistema abreviado de números).
• 4.4. Prefijos y símbolos mas utilizados.
• 4.5. Conversión de unidades más útiles.
• 4.6. Ejercicios prácticos de aplicación.
• 5. REGLA DE TRES
• 5.1. Introducción.
• 5.2. Regla de tres simple - directa e inversa.
• 5.3. Regla de tres compuesta.
• 5.4. Regla de tres compuesta directa .
• 5.5. Regla de tres compuestas inversas
• 5.6. Regla de tres compuesta mixta
• 5.7. Porcentajes.
• 5.8. Ejercicios de aplicación regla simple y compuesta.
• 6. GEOMETRÍA ANALÍTICA
• 6.1. Definiciones básicos.
• 6.2. Sistema de coordenadas cartesianas.
• 6.3. Distancia entre dos puntos.
• 6.4. Punto de división de un segmento dado.
• 6.5. La recta, ecuaciones y pendiente.
• 6.6. Paralelismo y perpendicularidad.
• 6.7. Distancia de un punto a una recta.
• 6.8. Composición De Fuerzas.
• 6.9. Momento De Una Fuerza.
• 6.10. Resolución de ejercicios aplicados.
• 7. TRIGONOMETRÍA
• 7.1. Definición y elementos.
• 7.2. Teorema de senos, cosenos y tangentes.
• 7.3. Resolución de triángulos rectángulos.
• 7.4. Resolución de triángulos oblicuángulos.
• 7.5. Teorema de Pitágoras.
• 7.6. Ejercicios prácticos de aplicación.
• 8. CÁLCULO DE VECTORES
• 8.1. Introducción a los vectores. 8.2. Magnitudes escalares y vectoriales.
• 8.3. Elementos de un vector.
• 8.4. Clases de vectores.
• 8.5. Suma y resta de vectores.
• 8.6. Métodos gráficos.
• 8.7. Método Analítico.
• 8.8. Fórmulas Trigonométricas.
• 8.9. Ejercicios de aplicación.
• 9. CÁLCULO DEL MOVIMIENTO DE FLUIDOS
• 9.1. Definición de hidrodinámica.
• 9.2. Líneas de corriente.
• 9.3. Tubo de corriente.
• 9.4. Ecuación de continuidad.
• 9.5. Caudal.
• 9.6. Teorema de Bernoulli.
• 9.7. Problemas de aplicación.', 1, 25, 'Planes y Programas de Educacion Tecnica EPJA 2023 (RM 1040/2022)'),
  ('CEA', 'Viticultura y Enología', 'Técnico Básico', 1, 'QUÍMICA APLICADA', '• 1. DEFINICIONES FUNDAMENTALES EN VITICULTURA Y ENOLOGÍA
• 1.1. Importancia de la química para la vida.
• 1.2. Materia y energía. Masa, densidad.
• 1.3. Factores de conversión de unidades utilizadas en Viticultura y Enología.
• 1.4. Temperatura y escalas de temperatura.
• 1.5. Ejercicios de aplicación.
• 2. ESTRUCTURA DE ÁTOMOS Y MOLÉCULAS EN VITICULTURA Y ENOLOGÍA
• 2.1. Los elementos, compuestos y la tabla periódica.
• 2.2. Los átomos, número atómico y peso atómico.
• 2.3. Molécula y peso molecular.
• 2.4. Mol y Volumen Molar.
• 2.5. Ejercicios de aplicación.
• 3. QUÍMICA INORGÁNICA
• 3.1. Formación de ácidos y bases.
• 3.2. Compuestos ternarios, ácidos, radicales y sales.
• 3.3. Los ácidos y bases utilizados en viticultura y enología.
• 3.4. Escalas de pH, soluciones valoradas e indicadores.
• 3.5. Reacciones químicas.
• 3.6. Balance de las reacciones químicas y estequiometría.
• 4. QUÍMICA ORGÁNICA
• 4.1. Compuestos orgánicos y su importancia en enología.
• 4.2. Clasificación de los compuestos orgánicos.
• 4.3. Alcoholes, azúcares, cetonas, aldehídos y ácidos carboxílicos.
• 5. COMPOSICIÓN QUÍMICA DE LA BAYA
• 5.1. Composición del escobajo.
• 5.2. Composición de la semilla.
• 5.3. Composición del hollejo.
• 5.4. Composición de la pulpa.
• 6. COMPOSICIÓN QUÍMICA DEL MOSTO DE UVA
• 6.1. Introducción.
• 6.2. Azúcares presentes en la baya.
• 6.3. Sustancias aromáticas.
• 6.4. Ácidos orgánicos.
• 6.5. Compuestos fenólicos.
• 6.6. Sales y minerales presentes en la baya.', 2, 25, 'Planes y Programas de Educacion Tecnica EPJA 2023 (RM 1040/2022)'),
  ('CEA', 'Viticultura y Enología', 'Técnico Básico', 2, 'BOTÁNICA Y FISIOLOGÍA VITÍCOLA', '• 1. BOTÁNICA
• 1.1. Definiciones generales.
• 1.2. Citología.
• 1.3. Partes de una célula vegetal.
• 1.4. Mitosis y Meiosis.
• 1.5. Anatomía de las plantas de vid.
• 1.6. Tejido meristemático y parenquimático.
• 1.7. Tejido Epidérmico.
• 1.8. Tejido de Sostén y tejido de conducción.
• 2. MORFOLOGÍA EXTERNA DE LAS PLANTAS Y DE LA VID
• 2.1. La Raíz y sus partes.
• 2.2. El tallo y sus partes.
• 2.3. La hoja y su partes.
• 2.4. La flor y sus partes.
• 2.5. El fruto y sus partes.
• 2.6. Clasificación morfológica en práctica.
• 3. BOTÁNICA SISTEMÁTICA
• 3.1. Generalidades.
• 3.2. Clasificación de las plantas.
• 3.3. Grado de afinidad de las plantas.
• 3.4. División de los reinos.
• 3.5. Clasificación.
• 3.6. Reino vegetal, monocotiledónes y dicotiledóneas.
• 4. LA FISIOLOGÍA VITÍCOLA
• 4.1. La Fisiología.
• 4.2. Relación de la Fisiología Vitícola con otras ciencias.
• 4.3. Factores hereditarios y ambientales que afectan la fisiología de la vid.
• 4.4. Interrelaciones de factores bióticos en la Fisiología de la vid.
• 5. FUNCIÓN DEL AGUA EN LAS PLANTAS DE VID
• 5.1. Introducción.
• 5.2. Absorción del agua en las plantas de vid.
• 5.3. El agua en el suelo.
• 5.4. Raíces, sistemas radicales.
• 5.5. Mecanismos de absorción.
• 5.6. Conducción del agua en la planta de vid.
• 5.7. Pérdida de agua en las plantas.
• 5.8. Mecanismos de apertura y cierres de estomas de la transpiración.
• 5.9. Perdida de agua de forma líquida y vapor.
• 5.10. Determinación del potencial hídrico y osmótico y medición de la transpiración.
• 6. FISIOLOGÍA DE LA NUTRICIÓN VITÍCOLA
• 6.1. Fotosíntesis.
• 6.2. Factores ambientales que afectan las actividades fotosintéticas.
• 6.3. Proceso fotosintético en los cloroplastos.
• 6.4. Estimación y cuantificación de estomas.
• 6.5. Medición del área foliar.
• 6.6. Elementos esenciales.
• 6.7. Fuentes alternativas de nutrientes.
• 6.8. Factores que afectan la velocidad de absorción.
• 6.9. Transporte de nutrientes desde la raíz hasta las hojas.
• 6.10. Aplicación foliar de nutrientes en plantas Identificación de deficiencias de nutrientes.
• 7. CRECIMIENTO Y DESARROLLO DE LA PLANTA DE VID
• 7.1. Ciclo fisiológico de crecimiento y desarrollo de brotes.
• 7.2. Reguladores de crecimiento (auxinas, giberelinas, citoquininas, ácido abscísico).
• 7.3. Interacción hormonal a nivel celular.
• 7.4. Otros reguladores de crecimiento.
• 7.5. Desarrollo de la inflorescencia.
• 7.6. Periodo de floración.
• 7.7. Problemas de polinización y fecundación.
• 7.8. Crecimiento acumulado del fruto.
• 7.9. Fase herbácea de la baya.
• 7.10. Fase de maduración de la baya.
• 7.11. Desordenes del racimo y de la uva.
• 7.12. Aplicación de compensadores de frío.
• 7.13. Aplicación de reguladores de crecimiento en plantas de vid.
• 8. SÍNTESIS Y EVOLUCIÓN DE LOS PRINCIPALES COMPUESTOS DE LA UVA
• 8.1. Síntesis de sustancias orgánicas en las hojas de la vid.
• 8.2. Correlación entre la superficie foliar de la vid y su rendimiento.
• 8.3. Síntesis y evolución de los azucares.
• 8.4. Síntesis y evolución de los ácidos.
• 8.5. Respiración del racimo.
• 8.6. Síntesis y evolución de los polisacáridos.
• 8.7. Síntesis y evolución de los compuestos fenólicos.
• 8.8. Síntesis y evolución de las sustancias aromáticas.', 3, 25, 'Planes y Programas de Educacion Tecnica EPJA 2023 (RM 1040/2022)'),
  ('CEA', 'Viticultura y Enología', 'Técnico Básico', 2, 'VITICULTURA I', '• 1. ORGANOGRAFÍA DE LA VID
• 1.1. Introducción.
• 1.2. Zonas de la planta.
• 1.3. Zona radicular.
• 1.4. Zona aérea.
• 2. FENOLOGÍA DE LA VID
• 2.1. Fenología de la vid.
• 2.2. Fases Fenológicas.
• 2.3. Descripción Fenológica.
• 2.4. Clasificación Botánica de la vid.
• 2.5. Variedades de vid.
• 3. CICLOS VEGETATIVOS Y REPRODUCTIVOS
• 3.1. Ciclo vegetativo anual.
• 3.2. Ciclo reproductor. Iniciación floral.
• 3.3. Iniciación floral.
• 3.4. Floración, cuajado y corrimiento.
• 3.5. Desarrollo de las bayas.
• 4. AMPELOGRAFÍA DE LA VID
• 4.1. Origen y evolución de la vid.
• 4.2. Sistemática de la vid y características de sus principales especies.
• 4.3. Erosión genética de la vid.
• 4.4. Características ampelográficas.
• 4.5. Características ampelográficas varietales.
• 4.6. Morfología de la vid.
• 4.7. Principales características varietales de variedades de mesa.
• 4.8. Principales características de variedades de vino.
• 4.9. Clasificación ampelográfica e Identificación varietal.
• 5. PODA DE LA VID
• 5.1. Definiciones generales.
• 5.2. Importancia de la poda en el viñedo.
• 5.3. Elementos de la poda.
• 5.4. Poda de invierno.
• 5.5. Poda de verano.
• 5.6. Elementos principales de la poda, tronco, brazos cargadores y pitones.', 4, 25, 'Planes y Programas de Educacion Tecnica EPJA 2023 (RM 1040/2022)'),
  ('CEA', 'Viticultura y Enología', 'Técnico Básico', 3, 'EMERGENTE', '• 1. ENOTURISMO
• 2. GASTRONOMÍA HOTELERA
• 3. CONTROL DE CALIDAD
• 4. OTROS Política del Estado Plurinacional, de Planificación del Desarrollo. de las Naciones Unidas. (2016). AGROPECUARIA (1998), Instituto Nacional Tecnológico e Inseminación Artificial en L. (1991). Endocrinología Veterinaria Restrepo, G. (2007). Biotecnologías www.repository.lasalle.edu.co/bitstream/handle/10185/5640/T14.09%20C275f.pdf?...1 germanholguin. www.contextoganadero.com BELLEZA INTEGRAL Mourelle Mosqueira, Rosa Meijide Hidrotermales y Estética del (traducido al español). (2009). (traducido al español). (2009). Fowler (traducido al español). (2009) Santo. Proyecto Comunitario Santo. (2013).Propuesta Curricular: (2015) Malla Curricular Belleza CONSTRUCCIÓN CIVIL Superior, Serie Schauwnn (1980). Introducción al Algebra Juan, Algebra. (1992). curso práctico C.E.; Miertschin, S.L. (1994). Algebra Cálculo y Geometría E., Svensen, Carl L. (1971).Dibujo W. ; ZEMANSKY Mark W. (1966). CONTADURÍA GENERAL M., M. (2006). Introducción a la metodología Sampieri, R. (2003). Metodología E. (2005). Metodología de la E. (2006). Metodología de la investigación. y Warley, J. (2002). Tesis, Tesinas, A y Ochoa, R. (2010). Manual de (2009). Metodología de la Investigación: Editorial Trillas https://metodologiainvest.files.wordpress.com/.../folleto-de-disec3b1o-experimental-2... ELECTRICIDAD INDUSTRIAL para electrotecnia, Deutsche, Rosso, (2003) El dibujo en ingeniería. de: ELECTROPAZ, EDESER, CRE, ETC. (1994)Cálculo y geometría analítica (1998) El Cálculo, Ed. Harla, Spivak, (1992). Calculus, Ed. Reverte (1998) Análisis Matemático I ELECTROMECÁNICA “Primeros Auxilios” Centro de de señalización Álvarez, Eduardo Huayta C (2008) Young Fredman (2004) “Física Goñi, (2000) “Física General”, Lima (1975). Química General. R. Leonardo G. (2015) Cómo General Anton, (1994). Cálculo y Geometría (1999) “Circuitos eléctricos”, Ed. Pearson- Robert L., (2002)“Análisis de circuitos”, C., (2000) “Circuitos Eléctricos”, ELECTRÓNICA (2012), Electrónica Analógica, Ingeniería A., Francisco J., (1997)“Introducción (2002), Código de Seguridad Guerrero S., Instalaciones eléctricas José Luis, (2010) Instalaciones JR, (1995).Ecuaciones diferenciales, H. Charles. Geometría Analítica. Cálculo, ecuaciones diferenciales” Transformadas de Laplace” JR. & Jack E. Kemmerly., (2000). ENTRENADOR DE PRÁCTICAS DEPORTIVAS María José. (2003). Adecuaciones José. (2004). Técnicas del Atletism. Internacional de Atletismo TOMO I Y II. Cuba Educativas. CAMPOS Granell, (2003). “Anatomía del Aparato Locomotor Edi. Panamerican 1993 Anatomía Humana. Editorial Atlas de Anatomía Humana. FRUTICULTURA Nacional de Cafeteros de Colombia. (2004). Fruticultura. Madrid, ES: 10227888&p00) (2010). Fruticultura (2a. ed.). Madrid, & Sons, (1993). Fruticultura. Ciencia García y A.M. Castillo González. (2007)Desarrollo 142 p. Melchor y R. Muñoz Pérez. (1996) S.C. F. Leal, D. Batista. (1992.) Manual de América C.A. 1469 p. (2018) Consejo de Desarrollo La (Código 10646804&p00).plementaria y Humanístico, Universidad Central colaboración de Artemisa Martínez, (2003). Manual de Fruticultura; una GASTRONOMÍA (s.f.). Técnicas culinarias. Blume. P. (s.f.). Técnicas Culinarias. F. G. (2011). Seguridad Alimentaria. G. (2011). Seguridad Higiene y Gestión Rossells, (2009), Sima, La gastronomía Daniela, (2010), Gobierno municipal Reyes Yolanda, (2009), UMSA, Viajes Paredes Candia, (1981), Librería Editorial Suarez Saavedra, (2012), 1ra Edición. de Aguirre Acha, (2016), Don MECÁNICA AUTOMOTRIZ Esteban José Domínguez Soriano Gesellschaft (1988); Manual de Manual de Entrenamiento Embrague, Manual de Entrenamiento Alineamiento W. y otros, (2017) Mecánica (1995), Motores de Combustión Martínez E., (1998), Seguridad y Protección Pedro (1996) Matemáticas 1, 2,3 (1997) Matemática Ediciones Santillana MECÁNICA INDUSTRIAL Geometría y Trigonometría (última Hollger, Matemática Aplicada para y Velasco JR., Introducción a las Castro; Cáculo I, Editorial Algebra Lineal, Mc. Graw Hill dibujo técnico de ingeniería, Ed. Edminister, Mc Graw Hill, (2006). y Svoboda, Alfa Omega, Edición S. J. Oldras, Reverte, Edición 2002. MEDICINA TRADICIONAL de Salud y Deportes, Viceministerio en Salud (2012 – 2016). La de Salud y Deportes. Manual para de Salud y Deportes. Listado Básico de Salud y Deportes. Reglamento Mundial de la Salud. Estrategia la Luz, L. 2005. Cultivo de plantas & Toledo V.M.(2010). La Revolución al campesino. Consejo latinoamericano Estatal de Medicamentos y Tecnologías Boletín Informativo N° 01/2019. J., Talón M. (2013). Fundamentos M.C. (2014). Curanderos, Especializaciones 16: 129-164. PARVULARIA S.; (2005); “Educación psicomotriz, Pilar; (2001); “La psicomotricidad M. Camerino, O.; (1996); “La educación Dennison / Gail Dennison; (1997); de Educación (2001), Guía de Expresión J.; (1998); “Teoría y Práctica del Color”; Hidalgo Martinez; (2011); “Viaje (1996); “Estimulación del (2004); “La investigación SECRETARIADO EJECUTIVO Sampieri, R. (2003). Metodología E. (2005). Metodología de la E. (2006). Metodología de la investigación. y Warley, J. (2002). Tesis, Tesinas, A y Ochoa, R. (2010). Manual de (2009). Metodología de la Investigación: (2010). Bioestadística aplicada. México SISTEMAS INFORMÁTICOS María Luisa (2011)- 1ra. Edición. DesignThinking para la innovación - 3ra. Edición. Coaching Aguilar, joyanes. Computación en TECNOLOGÍA DE LA INFORMACIÓN F. (1983). A course in intermediate J. (1997). Design and technology E. H. (2001). Norman Glendinning, D. B. (1996). English Grammar in Steps M. (2009). Engineering, technical A. W. (2016). Marjorie Fuchs Margaret I. E. (2000). Focus on grammar B. (1996). Azar Basic English Grammar Lazo (1999). Algebra Moderna, La Rojo (1996). Algebra I, Ed. 18ava. Rojo (2007). Algebra Lineal, Ed. TEXTIL Y CONFECCIÓN J. G. (1993). Algebra. Lima Perú: E.I.R.L. H. (1991). Geometría Analitica Schaum. & Edward J. F. (1995) Física Volumen & Roger A. &Freedman. (2009). Fisica A. Serway, Jhon W. Jewett. . (2009) Dueñas J. (2002). Física. Lima-Perú. Nemer J. C. (2014) Química General L. & Rosemberg – Lawrence M. Epstein. (1971-2017). Química. México: MC M. F. & Rousseau R. W. (2004).Principios TURISMO Sampieri, R. (2003). Metodología E. (2005). Metodología de la E. (2006). Metodología de la investigación. y Warley, J. (2002). Tesis, Tesinas, A y Ochoa, R. (2010). Manual de (2009). Metodología de la Investigación: (2010). Bioestadística aplicada. México VITICULTURA Y ENOLOGÍA (2011). Secretaria de economía, S., Medianero D. (2018). Manual A, Caballero D. (2017). Administración R. y Berasategi L. (2010). Guía para (2007) Manual de oratoria. las Naciones Unidas contra la droga nacional de minorías. (2017). Desarrollo Den Van. (1996). Extensión Agraria. (1970). Extensión Agrícola. Editorial. J. et. All. (1975). Extensión Agrícola el QR para ingresar a los CURRICULARES PLURINACIONAL 2023 Av. Arce No.', 1, 25, 'Planes y Programas de Educacion Tecnica EPJA 2023 (RM 1040/2022)'),
  ('CEA', 'Viticultura y Enología', 'Técnico Auxiliar', 1, 'MICROBIOLOGÍA VITIVINICOLA', '• 1. INTRODUCCÍON A LA MICROBIOLOGÍA
• 1.1. Historia de la microbiología.
• 1.2. Definición, morfología y estructura de los microorganismos.
• 1.3. Células procariotas y eucariotas.
• 1.4. Estructura celular.
• 2. PARTES Y USOS DEL MICROSCOPIO.
• 2.1. Generalidades.
• 2.2. Partes de un microscopio óptico.
• 2.3. Sistema óptico.
• 2.4. Sistema mecánico.
• 2.5. Mantenimiento y precauciones.
• 3. CARACTERÍSTICAS Y CLASIFICACIÓN DE LOS MICROORGANISMOS
• 3.1. Nomenclatura y clasificación de los microorganismos.
• 3.2. Características y clasificación de Bacterias.
• 3.3. Características y clasificación de Hongos.
• 3.4. Características y clasificación de Protozoos.
• 3.5. Características y clasificación de algas.
• 3.6. Características y clasificación de Virus
• 3.7. Microbiología vitícola.
• 3.8. Desarrollo actual de la microbiología.
• 4. MICROBIOLOGÍA ENOLÓGICA
• 4.1. Grupos microbianos de importancia en enología.
• 4.2. Identificación y diferenciación de levaduras y bacterias en enología.
• 4.3. Alteraciones del vino de origen microbiano.
• 5. LEVADURAS DE VINIFICACIÓN 5.1 Características. 5.2 Clasificación de las levaduras para vinificación y su aplicación.
• 5.3. Metabolismo de las levaduras.
• 5.4. Desarrollo de las levaduras
• 6. LAS BACTERIAS LÁCTICAS
• 6.1. Características.
• 6.2. Taxonomía e identificación.
• 6.3. Metabolismo de las bacterias.
• 6.4. Desarrollo de las bacterias.
• 7. LAS BACTERIAS ACÉTICAS
• 7.1. Características principales.
• 7.2. Metabolismo de las bacterias acéticas.
• 7.3. Evolución de las bacterias acéticas.', 1, 25, 'Planes y Programas de Educacion Tecnica EPJA 2023 (RM 1040/2022)'),
  ('CEA', 'Viticultura y Enología', 'Técnico Auxiliar', 1, 'ENOLOGÍA BÁSICA I', '• 1. DEFINICIONES GENERALES DE ENOLOGÍA
• 1.1. Introducción.
• 1.2. Desarrollo de la enología Bolivia.
• 1.3. Definiciones de calidad y tipo de vinos.
• 1.4. Esquematizacion del proceso de elaboracion de vinos.
• 1.5. Composición del vino.
• 2. MADURACIÓN DE LA UVA
• 2.1. Evolución de los compuestos de la uva.
• 2.2. Controles de la evolución de la madurez.
• 2.3. Determinación del momento de la vendimia.
• 2.4. Sobre-maduración de la uva y las añadas.
• 2.5. Transporte de la uva de la viña y recepción en la bodega.
• 2.6. Características organolépticas en diferentes periodos de la maduración.
• 3. TRATAMIENTOS MECÁNICOS APLICADOS A LA VENDIMIA - UVA.
• 3.1. Definiciones previos, tratamiento mecánico, tratamiento químico.
• 3.2. Valoración y selección de uva.
• 3.3. Despalillado y estrujado de la Uva.
• 3.4. Escurrido y prensado.
• 3.5. Desfangado.
• 4. FENÓMENOS PREFERMENTATIVOS
• 4.1. Mejoras y corrección de Vendimias.
• 4.2. Transformaciones enzimáticas.
• 4.3. Maceraciones.
• 4.4. Factores de oxidación en vendimias y vinos.
• 4.5. Transformaciones microbianas, levaduras y bacterias.
• 5. EL ANHÍDRIDO SULFUROSO Y OTROS INSUMOS COMPLEMENTARIOS
• 5.1. Propiedades del Anhídrido sulfuroso.
• 5.2. Sulfitado de la vendimia.
• 5.3. Estados del anhídrido sulfuroso en los vinos.
• 5.4. Dosis de aplicación.
• 5.5. Modos de empleo.
• 5.6. Compuestos complementarios.
• 6. VINIFICACIONES TRADICIONALES EN BLANCO, TINTO Y ROSADO
• 6.1. Técnicas de elaboración de distintos tipos de vinos.
• 6.2. Elaboración de vinos base para singanis.
• 6.3. Factores a tomar en cuenta en la vinificación.', 2, 25, 'Planes y Programas de Educacion Tecnica EPJA 2023 (RM 1040/2022)'),
  ('CEA', 'Viticultura y Enología', 'Técnico Auxiliar', 2, 'EDAFOLOGÍA VITÍCOLA I', '• 1. INTRODUCCIÓN A LA EDAFOLOGÍA.
• 1.1. Generalidades.
• 1.2. Descripción del suelo agrícola.
• 1.3. El perfil del suelo.
• 1.4. Nomenclatura de los horizontes del suelo.
• 1.5. Principales horizontes.
• 1.6. Letras subfijo, prefijo, más usuales.
• 1.7. Descripción de horizontes del suelo.
• 1.8. La Materia Orgánica del suelo.
• 1.9. Descripción de calicatas del suelo.
• 2. MATERIA ORGANICA DEL SUELO
• 2.1. Definiciones.
• 2.2. Principales agregados.
• 2.3. Propiedades de la materia orgánica.
• 2.4. Distribución de la materia orgánica en el suelo.
• 2.5. Ventajas de su aplicación al suelo.
• 2.6. Rotación de cultivos.
• 2.7. Abonos verdes.
• 2.8. Transporte de nutrientes desde la raíz hasta las hojas.
• 3. PROPIEDADES FÍSICAS DEL SUELO
• 3.1. Apreciación de la textura del suelo.
• 3.2. Métodos para determinar la textura en laboratorio.
• 3.3. Clases texturales.
• 3.4. Clases de tamaño de partículas de las familias texturales.
• 3.5. Densidad y porosidad del suelo.
• 3.6. Porosidad.
• 3.7. Consistencia del suelo.
• 3.8. Color del suelo.
• 4. LA ESTRUCTURA DEL SUELO.
• 4.1. Clasificación de la estructura del suelo.
• 4.2. Tipos y clase de estructura del suelo.
• 4.3. Factores que influyen en la estructura de los suelos naturales.
• 4.4. Factores que influyen en la estabilidad o inestabilidad estructural de los suelos.', 3, 25, 'Planes y Programas de Educacion Tecnica EPJA 2023 (RM 1040/2022)'),
  ('CEA', 'Viticultura y Enología', 'Técnico Auxiliar', 2, 'VITICULTURA II', '• 1. SISTEMAS DE PODA DE PRODUCCIÓN Y SUS PRINCIPALES EFECTOS
• 1.1. Sistema Guyot.
• 1.2. Poda de Cordón.
• 1.3. Otros sistemas.
• 2. INFLUENCIA DE LA PODA SOBRE LA PRODUCTIVIDAD Y CALIDAD DE UVA
• 2.1. Poda en cultivares para uva de mesa.
• 2.2. Poda en vides para vino.
• 2.3. Tipos de poda.
• 2.4. Número de yemas en la poda y determinación de carga.
• 2.5. Operaciones en verde.
• 3. SISTEMAS DE CONDUCCIÓN
• 3.1. Antecedentes y tendencias actuales.
• 3.2. Definiciones y caracterización del sistema de conducción.
• 3.3. Diferentes sistemas de conducción.
• 3.4. Sistemas de conducción con apoyo y sin apoyo.
• 4. MULTIPLICACIÓN DE LA VID
• 4.1. Aspectos generales de la multiplicación de la vid.
• 4.2. Reproducción sexual o por semilla.
• 4.3. Multiplicación asexual o vegetativa.
• 5. IMPLANTACIÓN DEL CULTIVO DE LA VID Y PORTAINJERTOS
• 5.1. Características principales en la implantación del cultivo.
• 5.2. Labores profundas.
• 5.3. Labores superficiales.
• 5.4. Trasado, orientación y elección del portainjerto.
• 5.5. Relación de los portainjertos más utilizados.
• 5.6. Factores que condicionan la elección del portainjerto.
• 6. PODAS Y SISTEMAS DE CONDUCCIÓN EN DIFERENTES VARIEDADES
• 6.1. Principios generales de formación de las plantas y sistemas de conducción.
• 6.2. Formas de conducción y superficie foliar.
• 6.3. Ventajas y desventajas de los diferentes sistemas de conducción.
• 6.4. Determinación de la carga y elección de sarmientos.
• 6.5. Épocas de poda.
• 7. MAQUINARIA VITICOLA
• 7.1. Importancia de la maquinaria vitícola.
• 7.2. Evolución de la maquinaria vitícola.
• 7.3. Tecnología de la maquinaria vitícola.', 4, 25, 'Planes y Programas de Educacion Tecnica EPJA 2023 (RM 1040/2022)'),
  ('CEA', 'Viticultura y Enología', 'Técnico Auxiliar', 3, 'INGLÉS TÉCNICO', '• 1. INFORMACIÓN PERSONAL
• 1.1. Nice to meet you.
• 1.2. Five W´s and one H.
• 1.3. Subject pronouns and To Be verb.
• 1.4. Simple Present time.
• 2. LOS ARTÍCULOS Y LOS CUANTIFICADORES
• 2.1. The definite article.
• 2.2. Use de word “The”.
• 2.3. The indefinite article.
• 2.4. Use of “a” and “an”.
• 2.5. Quantifiers.
• 3. OCUPACIONES - EL TÉCNICO VITICULTOR Y EL TÉCNICO ENÓLOGO
• 3.1. Jobs.
• 3.2. Viticulture and Viticulture technician.
• 3.3. Oenology and oenology technician.
• 4. LA VID Y EL VINO
• 4.1. The vine.
• 4.2. Vine parts.
• 4.3. Viticultural Machinery.
• 4.4. The wine.
• 4.5. Winemaking - Process Flowchart.
• 4.6. Equipment for wine industry.
• 5. PREPOSICIONES Y CONECTORES GRAMATICALES
• 5.1. Prepositions.
• 5.2. Grammar connectors.
• 6. MATERIALES DE LABORATORIO Y HOJAS DE ESPECIFICACIONES
• 6.1. Lab materials.
• 6.2. Datsheets.
• 7. ANÁLISIS SENSORIAL O CATA DE VINOS
• 7.1. The sensory analisys.
• 7.2. Wine tasting methodology.
• 7.3. Visual phase.
• 7.4. Olfactory phase.
• 7.5. Gustatory pase.
• 8. UNIDADES DE MEDIDA
• 8.1. Different types o measurements.
• 8.2. Estándar system.
• 8.3. Specific vocabulary. BIBLIOGRAFÍA 7 de febrero de 2009. (2021). Plan de Desarrollo Económico 17 alianzas para lograr los objetivos. (2016). Reproducción Animal. Animales, México, D. F., México: Edit. y Reproducción. México, D. reproductivas aplicables el-trio-cla Faílde, Antonio Freire Magariños, Bienestar. Manicura Y Pedicura. Maquillaje. Peluquería. de Transformación Educativa” (PCTE). Peinados y Cosmetología (CEA Integral. Lineal, México: Limusa de teoría y problemas, Lima Perú: con Aplicaciones Técnicas, México: Analítica, México: Limusa. Técnico, Barcelona: Gustavo Física general, Madrid: Aguilar. de la investigación científica. de la investigación. México: Mc investigación científica. Lima: &Baptista. México: McGraw Hill. Monografías e Informes. Buenos redacción científica. Guadalajara. tesis, tesinas, monografías. GTZ 1ra Edición,. (Tomo I), Editorial Limusa, México. S.A., Barcelona. multiservicios Educativos CEMSE “Física Mecánica” Editorial Catacora. Universitaria Vol I – Vol II”, Pears – Perú. Ed. Mc-Graw Hill, Tercera Edición Resolver Problemas en Química Analítica (Tomo I), Editorial Limusa, Prentice Hall, Segunda Edición. Editorial Prentice Hall, Cuarta Editorial Alfaomega, Quinta edición. Electrónica UMSA Primera a la electrónica de medida”, Industrial del sector eléctrico. Editorial para proyectos y obras, Eléctricas, Ingeniería Eléctrica UMSA 5 Ed., MCGRAW-HILL. 1995 LEITHOLD, Editorial Hispano Americano. 1977 Facultad de Ingeniería UMSA. Facultad de Ingeniería UMSA. Análisis de Circuitos en Ingeniería, curriculares: apuntes de atención Paidotribo, Barcelona España. Amateur 2018 – 2019 Reglamento José. (2004). Técnicas del Atletismo, Miembro Inferior” Edi. Masson Médica Panamericana. Barcelona 2ª edición. Masson S.A. Barcelona (1997). Fruticultura tropical. Mundi-Prensa. Retrieved from http://www.ebrary.com ES: Mundi-Prensa. Retrieved from y Arte. Inc. 451 p. floral en frutales. Universidad Fundación Sánchez .Como podar fruticultura. Principios y manejo Guanábana y otras anonáceas de de Venezuela (CDCH-UCV). 294 Paloma Celis ; fotografía Olivia guía paso a paso. (634.9 LES EJ. I S B N. de calidad alimentaria. Síntesis. en Potosí y Charcas autónomo, Cocina Tradicional por los sabores y saberes de Popular, La comida popular Historia de la Gastronomía en Bosco, La cocina en Bolivia (2008), Sistemas de Transmisión la Técnica del Automóvil, editorial Transeje y Transmisión Volumen de Ruedas y Neumáticos Automotriz Motor de Automóviles, Interna, Lima- Peru, Editorial IICA. a Personas Empresas y Vehículos, Editorial Hoguera, Impreso en Santa Impreso en Industrias Offset edición), Cultural, ISBN: 968439214-1 la Técnica Mecánica, Editorial GTZ matemáticas, Mc Graw Hill. UMSA–La Paz Continental, México Circuitos eléctricos, (2000). Circuitos Eléctricos, Problemas de Circuitos Eléctricos. de Medicina Tradicional e Interculturalidad. Paz- Bolivia. Segunda Edición. 2013. Registro Sanitario de Producto de Plantas Medicinales de Uso para el Registro Único de Medicina de la OMS sobre medicinas tradicionales medicinales, su producción agroecológica. Agroecológica de América de Ciencias Sociales. Editorial en Salud (AGEMED). (2019). La Paz, Bolivia. de fisiología vegetal. 2da. Ed. y Afecciones que Rigen expresión corporal y dinámica en la escuela, una práctica física en la enseñanza primaria”; “Brain Gym” – “Aprendizaje de todo y Creatividad Escénica – Ed. Parragón. Ediciones Barcelona a la aventura”; Oruro – Bolivia. lenguajes oral en educaciñon infantil”. – acción, conocer y cambiar la práctica de la investigación. México: investigación científica. Lima: &Baptista. México: McGraw Hill. Monografías e Informes. Buenos redacción científica. Guadalajara. tesis, tesinas, monografías. D.F., México: Editorial Trillas Aprendizaje autónomo, Universidad estratégica. Editorial Empresa con DesignThinking. Editorial Nextyou la nube. Editorial Alfaomega scientific English Oxford English for electrical english for professionals. Bonner , Grammar Express Intermediate a basic course for reference an Paz-Bolivia. Editorial SOLPA LTDA Buenos Aires. Editorial El ateneo. 2da. España. Editorial McGraw Hill México: Mc Graw Hill. I, Mecánica. México. Editorial Universitaria. México: Autor Editor. Fisica Para Ciencias e Ingeniería. Tomo II. Oruro-Bolivia: Latinas (1999) Química General. Chile: graw - Hill. Séptima Edición Elementales de los Procesos de la investigación. México: Mc investigación científica. Lima: &Baptista. México: McGraw Hill. Monografías e informes. Buenos redacción científica. Guadalajara. tesis, tesinas, monografías. D.F., México: Editorial Trillas OS-EXPERIMENTAL guías empresariales. de diseños de proyectos de desarrollo de proyectos, escuela la elaboración de proyectos. País y el Delito. (2019). Educación del liderazgo. Estados Unidos Editorial Acribia. Zaragoza, España. Imprenta Universitaria. Tarija, Dinámica del Desarrollo Rural. Editorial DEL SISTEMA www.minedu.gob.bo @minedubol @minedubol @minedu_bol Ministerio de Educación MinEduBol informacion@minedu.gob.bo (591) 71550970 - 71530671 @minedu_bolivia - Teléfonos : (591 - 2) La Paz - Bolivia', 1, 25, 'Planes y Programas de Educacion Tecnica EPJA 2023 (RM 1040/2022)'),
  ('CEA', 'Viticultura y Enología', 'Técnico Medio I', 1, 'ENOLOGÍA BÁSICA II', '• 1. VINIFICACIONES TRADICIONALES EN BLANCO, TINTO Y ROSADO
• 1.1. Técnicas de elaboración de distintos tipos de vinos
• 1.2. Elaboración de vinos base para singanis
• 1.3. Factores a tomar en cuenta en la vinificación
• 2. LA BODEGA
• 2.1. La Bodega.
• 2.2. Orientación y ubicación de la Bodega.
• 2.3. Locales de una Bodega.
• 2.4. Drenajes.
• 2.5. Diferentes materiales de construcción vasijas vinarias.
• 3. LIMPIEZA Y DESINFECCIÓN DE LAS BODEGAS
• 3.1. Definiciones básicos de limpieza y desinfección.
• 3.2. Productos de limpieza y desinfección.
• 3.3. Dosificación y aplicación de los productos de limpieza y desinfección.
• 3.4. Contaminaciones cruzadas.
• 4. OPERACIONES GENERALES EN LAS DIFERENTES VINIFICACIONES
• 4.1. Encubado.
• 4.2. Mejoras y correcciones de vendimias.
• 4.3. Siembra de lavaduras, enzimas y nutrientes.
• 4.4. Tratamientos y fenómenos prefermentativos.
• 4.5. Remontajes y bazuqueo.
• 5. LA FERMENTACIÓN ALCOHOLICA F. A.
• 5.1. Ecuación química y estequiometría de la fermentación alcohólica.
• 5.2. Aspectos técnicos de la fermentación alcohólica.
• 5.3. Metabolismo de las levaduras.
• 5.4. Vigilancia de la Fermentación Alcohólica.
• 5.5. Levaduras beneficiosas y de contaminación.
• 6. PROCESOS DE ELABORACIÓN DE VINOS
• 6.1. Esquematización de los procesos de vinificación.
• 6.2. Técnica de vinificación en Tinto.
• 6.3. Técnica de vinificación en Blanco.
• 6.4. Elaboración de vinos Rosados.
• 6.5. Elaboración de vinos Dulces.
• 6.6. Legislación de los vinos.
• 7. PROCESO DE ELABORACIÓN DE VINO BASE Y DESTILACIÓN DE SINGANI
• 7.1. Elaboración de vino base para destilación.
• 7.2. Controles y dosificación de conservantes.
• 7.3. Los efectos de los orujos y borras en el destilado.
• 7.4. Legislación del singani.
• 7.5. Proceso de destilación.
• 7.6. Controles en el proceso de destilación.
• 7.7. Procesos y mejores realizadas al singani.', 1, 25, 'Planes y Programas de Educacion Tecnica EPJA 2023 (RM 1040/2022)'),
  ('CEA', 'Viticultura y Enología', 'Técnico Medio I', 1, 'INSUMOS Y MAQUINARIA ENOLÓGICA', '• 1. LOS INSUMOS ENOLÓGICOS
• 1.1. Definiciones importantes.
• 1.2. Determinación de los insumos en la calidad final del vino.
• 1.3. El costo de los insumos en relación al producto final.
• 1.4. La importancia de la aplicación correcta del insumo y cálculo de dosis.
• 1.5. Conservación y almacenamiento.
• 2. APLICACIÓN DE INSUMOS EN EL PROCESO DE VINIFICACIÓN
• 2.1. Corrección de vendimias defectuosas.
• 2.2. Insumos usados en la etapa de molienda. Conservantes - Antioxidantes.
• 2.3. Insumos de encubado. Levaduras – Nutrientes.
• 2.4. Intervenciones durante la Fermentación Alcohólica.
• 2.5. Insumos y control de la fermentación maloláctica.
• 2.6. Insumos de estabilización y conservación del vino.
• 3. INSUMOS DE CLARIFICACIÓN Y FILTRACIÓN
• 3.1. Aspectos a conocer de la limpidez del vino.
• 3.2. Tipos de clarificante: orgánicos (proteicos), minerales, químicos.
• 3.3. Ensayos de manejo y aplicación de clarificantes.
• 3.4. Formas y tipos de filtración.
• 3.5. Mecanismo de la clarificación y mecanismos de filtración.
• 4. MAQUINARIA Y EQUIPOS EN EL PROCESO DE VINIFICACIÓN
• 4.1. Mecanismo de funcionamiento de las moledoras - despalilladoras.
• 4.2. Tipos de Bombas (centrifugas, bombas pistón, etc.)
• 4.3. Tipos de prensas.
• 4.4. Tanques de fermentación.
• 4.5. Depósitos de vinificación en general.
• 4.6. Filtros para vinos.
• 4.7. Equipos adicionales en la vinificación.
• 4.8. Automatización de procesos.
• 5. EMBOTELLADO Y ACONDICIONAMIENTO DEL VINO
• 5.1. Generalidades.
• 5.2. Equipos de lavado y enjuagado.
• 5.3. Equipos de llenado.
• 5.4. Equipos de taponado y encapsulado.
• 5.5. Etiquetado y empaquetado de botellas.
• 5.6. Características del vidrio y clasificación de botellas.
• 5.7. Alternativas al vidrio.', 2, 25, 'Planes y Programas de Educacion Tecnica EPJA 2023 (RM 1040/2022)'),
  ('CEA', 'Viticultura y Enología', 'Técnico Medio I', 2, 'EDAFOLOGÍA VITICOLA II', '• 1. PROPIEDADES FÍSICO-QUÍMICAS DE LOS SUELOS
• 1.1. Intercambio de cationes.
• 1.2. pH del suelo.
• 1.3. Conductividad eléctrica.
• 1.4. Salinidad – sodio y carbonatos.
• 2. PREPARACIÓN DE SUELOS PARA IMPLEMENTAR UN VIÑEDO
• 2.1. Clasificación de los suelos.
• 2.2. Suelos de Valles.
• 2.3. Suelos Subtropicales.
• 2.4. Suelos Tropicales.
• 2.5. Desfonde o Subsolado.
• 2.6. Correcciones de deficiencias nutricionales.
• 2.7. Correcciones de materia orgánica.
• 2.8. Correcciones del Ph.
• 2.9. Trazado.
• 2.10. Hoyado.
• 3. LABORES CULTURALES DE UN SUELO VITÍCOLA
• 3.1. Labranza cero o cobertura vegetal.
• 3.2. Labranza tradicional.
• 3.3. Labranza mecánica.
• 3.4. Fertilización en base a deficiencias nutricionales.
• 3.5. Aplicación de enmiendas agrícolas.
• 3.6. Manejo integrado de los suelos.
• 4. COMPONENTES DE UN SISTEMA DE RIEGO
• 4.1. Introducción.
• 4.2. Equipo de presurización.
• 4.3. Equipo de seguridad.
• 4.4. Filtros.
• 4.5. Equipos de fertilización .
• 4.6. Control de Presión y Flujo.
• 4.7. Tuberías.
• 4.8. Accesorios de conexión.
• 5. DOSIS DE RIEGO
• 5.1. Factores que inciden en el cálculo de la dosis de riego.
• 5.2. Dosis máxima de riego.
• 5.3. Dosis practica de riego.
• 5.4. Láminas de riego.
• 5.5. Lamina de reposición.
• 5.6. Ejemplos de aplicación.
• 5.7. Eficiencia total de un sistema de riego.
• 5.8. Coeficiente de uniformidad de riego.
• 6. DEMANDA DE AGUA PARA RIEGO
• 6.1. Análisis de la evapotranspiración.
• 6.2. Métodos para estimar la evapotranspiración potencial.
• 6.3. Métodos para estimar la ETP, basados en datos meteorológicos.
• 6.4. Método de Blaney Criddle.
• 6.5. Evapotranspiración del cultivo.
• 6.6. Precipitación efectiva.
• 6.7. Demanda neta y bruta de riego.
• 6.8. Ejercicios de aplicación
• 7. MÉTODO DE RIEGO POR GOTEO
• 7.1. Ventajas del riego por goteo
• 7.2. Componentes del sistema de goteo.
• 7.3. Tipos de emisores.
• 7.4. Necesidades de riego en el goteo lamina neta máxima.
• 7.5. Frecuencia de riego.
• 7.6. Lamina neta de aplicación.
• 7.7. Eficiencia de riego.
• 7.8. Lamina bruta de riego.
• 7.9. Tiempo de riego.
• 7.10. Capacidad del sistema.
• 7.11. Coeficiente de uniformidad en el riego por goteo.
• 7.12. Laterales de riego.
• 7.13. Equipos de pre filtrado, selección de filtro.
• 7.14. Aplicadores de fertilizantes.
• 7.15. Unidad de bombeo.
• 7.16. Ejemplos de aplicación.', 3, 25, 'Planes y Programas de Educacion Tecnica EPJA 2023 (RM 1040/2022)'),
  ('CEA', 'Viticultura y Enología', 'Técnico Medio I', 2, 'MANEJO DE VIÑEDOS', '• 1. PRODUCCIÓN DE PLANTINES
• 1.1. Producción de plantines francos en campo.
• 1.2. Producción de plantines francos en invernadero.
• 1.3. Producción de plantines injertados en campo.
• 1.4. Producción de plantines injertados en invernadero.
• 2. MANEJO DE IMPLANTACIÓN DE VIÑAS
• 2.1. Manejo del suelo para la implantación de viñedos.
• 2.2. Métodos de trazado de viñedos.
• 2.3. Enmiendas a utilizar para la implantación de viñedos.
• 2.4. Actividades de armado de estructura del viñedo.
• 3. LABORES CULTURALES DEL VIÑEDO
• 3.1. Desmalezado.
• 3.2. Riego.
• 3.3. Manejo de plantines en crecimiento.
• 3.4. Manejo de viñedos en producción.
• 3.5. Manejo del control fitosanitario.
• 3.6. Tratamiento fitosanitario en cada ciclo de la vid.
• 3.7. Fertilización de invierno, verano y foliar.
• 4. COSECHA DE UVA
• 4.1. Medición de la madurez.
• 4.2. Cosecha de uva de mesa y vinificación.
• 4.3. Cosecha de uva para almacenaje en frío.
• 5. CLIMATOLOGÍA - ELEMENTOS POSITIVOS Y ADVERSOS PARA LA VID
• 5.1. Horas frío en viticultura.
• 5.2. Cálculo de horas frío.
• 5.3. Tratamientos para el letargo.
• 5.4. Adversidades climáticas de la vid.
• 5.5. Heladas de primavera.
• 5.6. Granizo.
• 5.7. Otras adversidades en la viticultura.
• 6. PLANTACIÓN DEL VIÑEDO.
• 6.1. Principales labores de plantación.
• 6.2. Preparación de terreno.
• 6.3. Acondicionamiento del terreno.
• 6.4. Orientación, Trazado, Sistemas de conducción.
• 6.5. Plantación.
• 7. MONITOREO Y CONTROL DE PLAGAS Y ENFERMEDADES
• 7.1. Monitoreo de plagas.
• 7.2. Colecta de síntomas de enfermedades.
• 7.3. Muestreo de suelo con Nematodos y Filoxera.
• 7.4. Métodos de desinfección de suelos.', 4, 25, 'Planes y Programas de Educacion Tecnica EPJA 2023 (RM 1040/2022)'),
  ('CEA', 'Viticultura y Enología', 'Técnico Medio I', 3, 'DESARROLLO DE LA CREATIVIDAD Y EMPRENDIMIENTOS PRODUCTIVOS', '• 1. CREATIVIDAD E INNOVACION PARA EL EMPRENDIMIENDO
• 1.1. Pensamiento creativo y criterios de innovación.
• 1.2. Fases de la creatividad.
• 1.3. Tendencias actuales y búsqueda de nuevas ideas.
• 1.4. Técnicas de la creatividad.
• 2. EL SIGNIFICADO DE EMPRENDER
• 2.1. Introducción.
• 2.2. Emprender.
• 2.3. La decisión de emprender.
• 2.4. El emprendedor nace o se hace.
• 2.5. Diferencia entre empresario y emprendedor.
• 2.6. Identificación de perfiles emprendedores.
• 2.7. El espíritu emprendedor.
• 2.8. Prácticas de aplicación.
• 2.9. Los tipos de emprendedores.
• 2.10. Clasificación del emprendedor según sus habilidades.
• 3. HABILIDADES EMPRENDEDORAS.
• 3.1. El sistema educativo y el emprendimiento.
• 3.2. Habilidades emprendedoras.
• 3.3. Habilidades sociales.
• 3.4. Trabajo en equipo.
• 3.5. Habilidades de dirección.
• 3.6. Aplicación práctica de los contenidos.
• 4. METODOLOGÍA PARA GENERAR UN EMPRENDIMIENTO
• 4.1. La idea de negocio.
• 4.2. Modelo de negocio CANVAS.
• 4.3. Segmento de clientes o grupo objetivos.
• 4.4. Propuesta de valor.
• 4.5. Fuentes de ingreso y recursos clave.
• 4.6. Estructura de costos.
• 4.7. Las etapas de emprender.
• 4.8. Formulación o nacimiento del emprendimiento STARTUP.
• 4.9. Puesta en marcha o incubación.
• 4.10. Normativa general.
• 5. COSTOS DE PRODUCCIÓN
• 5.1. Tipos de costos.
• 5.2. Clasificación de los costos.
• 5.3. En función del objetivo del costo.
• 5.4. Costos directos.
• 5.5. Costos indirectos.
• 5.6. En función del nivel de actividad.
• 5.7. Costos fijos.
• 5.8. Costos variables.
• 5.9. Método del punto de equilibrio. y Social 2021 – 2025. La Paz, Bolivia. Pacto Mundial-Red Española. Managua, Nicaragua. McGraw Hill Interamericana. F., México: Edit. McGraw Hill. a la producción bovina en Colombia. Francisco Maraver Eyzaguirre, CEA: Espíritu Santo. Batallas, departamento – “Espíritu Santo”). Batallas – La función-de-la-piel Ingeniería Limusa Gili. Buenos Aires: Córdo Graw Hill. Aires. Argentina: Ed. Bi México: Ediciones de l La Paz. Bolivia. Reyes, P. (2010). Bioestadística México. La Paz Bolivia 6º Ed. La Paz – B education. General, Ed. Watalo México. edición. edición Tomo 1 Ediciones de la Universidad interconexión eléctrica, , Seguridad Ed paraninfo, 1 NB- 777 Instalaciones Ed Primera. El Cálculo diferencial, 5 CHUNGARA V, “Ecuaciones diferenciales, Tomo Quinta edición, MC Graw a la diversidad.: Novedades Educativas. actualizado de la especialidad. Paidotribo, Barcelona España. Barcelona Guzman, López, Le Vay D. (2011) “Anatomía y Fisiología 4ta Edición. 324 p. Autónoma frutales caducifolios. de la producción. valor comercial. p. Ortega , Nayelly 1 ULEAM B02557 Cruceña Bolivia boliviana. Bolivia desde: la época prehispanica de Frenado reverte; colección GTZ BOSCH, 7 Volumen 12 La Paz- Bolivia, Imprenta Rodrigo México, Editorial Trillas Cruz – Bolivia Color s.r.l. Lineamientos Estratégicos Natural Tradicional Artesanal. AGEMED. Tradicional. AGEMED. (2019) Tradicional Ancestral Boliviana. (2014-2023). Ginebra; Revista Cubana Plantas Latina. Rescatar la Naturaleza, asegurar ILSA. Bogotá, Colombia. Pp.166-202. Lista plurinacional de productos naturales McGraw-Hill. Interamericana. España. Aún Hoy En EL Área Andina Centro de grupo”; Gráfica Nelly; Lima-Perú. preventiva y educativa”; Ed. Aljibe. Ed. INDE; Barcelona – España. el cerebro”; Robín Book; Barcelona Segundo ciclo, La Paz – Bolivia Páginas – España. Lowenfield; “El niño educativa”; Impresión Imágenes Mc Graw Hill. Aires. Argen Biblos México: Ed la noche La Paz. Boli Iberoamericana, AC. Activa and mechanical Engineers . Addison practice. . Addison Wesley. España: C.V. Editores. Laserana Químicos. México. Ediciones Limusa Graw Hill. Aires. Argen Biblos México: Ed la noche La Paz. Boli sostenible. Perú. de ingeniería y ciencias de Monterrey. de Vasco. para la justicia - Ética profesional. Bolivia. IICA. San José, Costa Rica. - Oficial - - Casilla de correo :', 1, 25, 'Planes y Programas de Educacion Tecnica EPJA 2023 (RM 1040/2022)'),
  ('CEA', 'Viticultura y Enología', 'Técnico Medio II', 1, 'ELABORACIÓN DE PRODUCTOS DERIVADOS DE LA UVA', '• 1. ELABORACIÓN DE MERMELADAS, DULCES Y JALEAS DE FRUTAS
• 1.1. Introducción.
• 1.2. Elaboración de mermeladas.
• 1.3. Elaboración de jalea de uva.
• 1.4. Proceso de elaboración de jalea de uva – diagrama de flujo.
• 1.5. Consideraciones para la elaboración de jalea de uva.
• 1.6. Posibles defectos.
• 2. ELABORACIÓN DE JUGO Y NÉCTAR DE FRUTAS
• 2.1. Generalidades.
• 2.2. Elaboración de jugo de uva - Diagrama de flujo.
• 2.3. Especificaciones del jugo de uva.
• 2.4. Elaboración de néctar de frutas.
• 2.5. Consideraciones medioambientales en la producción de jugo de frutas.
• 3. PASAS DE UVA Y OTRAS FRUTAS DESHIDRATADAS
• 3.1. Introducción.
• 3.2. Proceso de deshidratación.
• 3.3. Equipos usados para la deshidratación.
• 3.4. Proceso de elaboración de pasas de uva.
• 4. CONSERVAS
• 4.1. Introducción.
• 4.2. Conservas de frutas.
• 4.3. Materia prima e insumos para la elaboración de conservas de uva.
• 4.4. Elaboración de conservas.
• 5. VINAGRES, LICORES Y MISTELAS
• 5.1. Elaboración de vinagres.
• 5.2. Características del vino para la fabricación de vinagres.
• 5.3. Elaboración de licores.
• 5.4. Materia prima y procedimiento de elaboración de licores.
• 5.5. Elaboración de mistelas.', 1, 25, 'Planes y Programas de Educacion Tecnica EPJA 2023 (RM 1040/2022)'),
  ('CEA', 'Viticultura y Enología', 'Técnico Medio II', 1, 'MANEJO INTEGRADO DE PLAGAS Y ENFERMEDADES', '• 1. ENFERMEDADES DEL CULTIVO DE LA VID
• 1.1. Introducción a la fitopatología.
• 1.2. Mildiu.
• 1.3. Oídio.
• 1.4. Antracnosis.
• 1.5. Enfermedades de madera.
• 1.6. Enfermedades de raíz.
• 1.7. Enfermedades por bacterias y virus.
• 1.8. Enfermedades fisiológicas.
• 2. PLAGAS DE LA VID
• 2.1. Introducción a la entomología.
• 2.2. Cochinillas de la vid.
• 2.3. Moscas de la fruta.
• 2.4. Polillas de racimos.
• 2.5. Los trips de la vid.
• 2.6. Los pulgones de la vid.
• 2.7. Ácaros de la vid.
• 2.8. Taladros de la vid.
• 2.9. Otras plagas de la vid.
• 3. USO DE PLAGUICIDAS EN LA PRODUCCIÓN DE VID
• 3.1. Introducción.
• 3.2. Clasificación de los plaguicidas.
• 3.3. Determinación de toxicidad de un producto.
• 4. MÉTODOS DE CONTROL
• 4.1. Introducción.
• 4.2. Clasificación de los métodos de control.
• 4.3. Método de control legal.
• 4.4. Método de control mecánico.
• 4.5. Método de control físico.
• 4.6. Método de control cultural.
• 4.7. Método de control por resistencia de la planta.
• 4.8. Método de control por comportamiento o etológico.
• 4.9. Método de control biológico.
• 4.10. Método de control químicos.
• 5. MANEJO DE MALEZAS
• 5.1. Clasificación de las malezas.
• 5.2. Diseminación de las malas hierbas.
• 5.3. Métodos de control de malezas.
• 6. MAQUINARIA FITOSANITARIA
• 6.1. Consideraciones previas.
• 6.2. Pulverizadores.
• 6.3. Nebulizadores.
• 6.4. Humectadores.
• 6.5. Espolvoreadores.', 2, 25, 'Planes y Programas de Educacion Tecnica EPJA 2023 (RM 1040/2022)'),
  ('CEA', 'Viticultura y Enología', 'Técnico Medio II', 2, 'CALIDAD, SEGURIDAD LABORAL Y MEDIO AMBIENTE', '• 1. CALIDAD
• 1.1. El cliente y la calidad.
• 1.2. Características y requisitos de la calidad.
• 2. LEGISLACIÓN LABORAL
• 2.1. Legislación laboral en Bolivia.
• 2.2. Contratos de trabajo.
• 2.3. Duración de las jornadas de trabajo y descansos.
• 2.4. Remuneraciones y primas anuales.
• 3. SEGURIDAD EN LA INDUSTRIA VITIVINICOLA
• 3.1. Introducción.
• 3.2. Visión general y efectos sobre el trabajo.
• 3.3. Tipos de Riesgo.
• 4. TÉCNICAS DE PREVENCIÓN DE ACCIDENTES
• 4.1. Importancia de la seguridad y la salud ocupacional.
• 4.2. Medidas de prevención de accidentes.
• 5. INDUMENTARIA Y EQUIPOS DE PROTECCIÓN
• 5.1. Equipos de protección.
• 5.2. Protección para cabeza, ojos y oídos.
• 5.3. Protección para el sistema respiratorio.
• 5.4. Protección para las manos y pies.
• 6. CONTAMINACIÓN Y SU IMPACTO SOBRE EL MEDIO AMBIENTE
• 6.1. Medio ambiente y biodiversidad.
• 6.2. Sistema climático.
• 6.3. El cambio climático y sus consecuencias sobre el desarrollo local.
• 7. CLASIFICACIÓN DE RESIDUOS, RECICLAJE Y REÚSO EN VITIVINICULTURA
• 7.1. Introducción.
• 7.2. Reciclaje.
• 7.3. Clasificación de reciclaje.
• 7.4. Reúso.
• 7.5. Trabajo final de aplicación.', 3, 25, 'Planes y Programas de Educacion Tecnica EPJA 2023 (RM 1040/2022)'),
  ('CEA', 'Viticultura y Enología', 'Técnico Medio II', 2, 'PRODUCCIÓN ORGÁNICA', '• 1. AGRICULTURA ORGÁNICA
• 1.1. Que es la agricultura orgánica.
• 1.2. Producto orgánico, ecológico y biológico.
• 1.3. La agricultura orgánica en Bolivia.
• 1.4. Enfoques de la agricultura orgánica versus agricultura tradicional.
• 1.5. Peligros de la agricultura moderna.
• 2. PRINCIPALES PROBLEMAS DE LA AGRICULTURA MODERNA
• 2.1. El uso de los suelos por encima de su aptitud natural.
• 2.2. Problemas de plagas y enfermedades.
• 2.3. Importancia de los abonos orgánicos.
• 3. ABONOS ORGÁNICOS
• 3.1. Tipos de abonos orgánicos. 3.2 Valor nutricional de los estiércoles.
• 4. MANEJO ORGÁNICO PARA LA PRODUCCIÓN DE UVA
• 4.1. Manejo productivo del viñedo orgánico.
• 4.2. Manejo de suelos.
• 4.3. Manejo de plagas y enfermedades.
• 4.4. Cubiertas vegetales y abonos verdes.
• 5. ELABORACIÓN DE BIOABONOS A PARTIR DE RESIDUOS VITÍCOLAS
• 5.1. Residuos vitícolas.
• 5.2. Procesos de elaboración de bioabonos.
• 5.3. Insumos y maquinaria para la elaboración de bioabonos.
• 5.4. Características fisicoquímicas y microbiológicas de los bioabonos.
• 5.5. Elaboración de bioabonos.
• 6. BUENAS PRÁCTICAS EN LA INDUSTRIA VITIVINICOLA
• 6.1. Buenas prácticas agrícolas y de manufactura en la viticultura.
• 6.2. Buenas prácticas de manufactura en enología.', 4, 25, 'Planes y Programas de Educacion Tecnica EPJA 2023 (RM 1040/2022)'),
  ('CEA', 'Viticultura y Enología', 'Técnico Medio II', 3, 'MODALIDADES DE GRADUACIÓN', '• Medellin, Colombia, Edit. Maria Isabel Carretero León. de La Paz. Paz. aplicada. México D.F., De Alcalá De Henares,. Industrial y salud. eléctricas en baja tensión Ed., MCGRAW-HILL. UMSA. Hill Buenos Aires Campos Ozolín y Markov (1995) Atletismo. Santos; (2012) “Elizondo Anatomía Humana” Edi. Paidotribo hasta nuestros días. (2005), Manual del automóvil, ed. de Medicina Tradicional e (2013). Disponible en: http://apps. Medicinales 10: (3-4). la soberanía alimentaria y tradicionales artesanales 651 pp. Oeste Suramericano. Scripta – España. 1 – 18. y su arte”. SRL. La Paz – Bolivia. Wiley S. A. México Viena.', 1, 25, 'Planes y Programas de Educacion Tecnica EPJA 2023 (RM 1040/2022)')
) AS v(nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida,
       periodos_sugeridos, notas)
WHERE NOT EXISTS (
  SELECT 1 FROM public.cat_contenidos c
   WHERE c.nivel = v.nivel AND c.area = v.area AND c.grado = v.grado
     AND c.titulo = v.titulo);
