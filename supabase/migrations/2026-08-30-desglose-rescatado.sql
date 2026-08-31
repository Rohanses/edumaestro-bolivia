-- Desglose de los módulos que el emparejamiento por título dejó fuera.
--
-- Las migraciones de desglose sólo tocan títulos idénticos al oficial, a
-- propósito. De los 330 módulos que quedaron sin desarrollo, éstos son los que
-- sí se pueden resolver mirándolos uno por uno:
--
--   · Diferencias de puntuación: «ESTADÍSTICA APLICADA: ESTADÍGRAFOS…» contra
--     «ESTADÍSTICA APLICADA ESTADÍGRAFOS…».
--   · Títulos que el extractor fusionó: en Sistemas Informáticos y Carpintería
--     el documento pone el nombre del módulo y debajo, también en mayúsculas, el
--     del primer contenido. La gramática une dos líneas de título seguidas —lo
--     correcto para un título de dos renglones— y ahí las pega. El catálogo los
--     tiene separados y el desglose pertenece al segundo.
--
-- Los 315 restantes NO se tocan: 259 son las áreas humanísticas de CEA, que
-- salen de otro documento; el resto son los módulos emergentes y de graduación
-- —que la norma deja sin contenido a propósito— y una veintena de BTH que el
-- catálogo trae y el documento oficial no desarrolla.
--
-- Sigue sin tocar nada que ya tenga descripción.
UPDATE public.cat_contenidos AS c
   SET descripcion = v.descripcion
FROM (VALUES
  ('BTH', 'Contaduría General', '6°', 'ESTADÍSTICA APLICADA: ESTADÍGRAFOS DE TENDENCIA CENTRAL Y DE POSICIÓN', '• Ventajas y desventajas de las variables
• Media aritmética
• Moda
• Mediana
• Media armónica
• Cuartiles'),
  ('BTH', 'Textiles y Confecciones', '4°', 'OPERATIVIDAD DE MÁQUINAS INDUSTRIALES', '• Maquina recta
• Overlock, elastiquera, collareta, ojaladora
• Nomenclatura de máquinas industriales
• Enhebrado de la máquinas industriales
• Regulación y tensión de hilos'),
  ('CEA', 'Gastronomía', 'Técnico Medio I', 'REPOSTERÍA PASTELERÍA Y PANADERÍA II', '• 1. TÉCNICAS DE REPOSTERÍA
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
• 18.9. Otras preparaciones.'),
  ('CEA', 'Mecánica Automotriz', 'Técnico Medio I', 'FÍSICA QUÍMICA AUTOMOTRIZ', '• 1. INTRODUCCIÓN A LA MECÁNICA DE FLUIDOS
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
• 8.12. Rehuso de los plásticos.'),
  ('CEA', 'Mecánica Automotriz', 'Técnico Medio II', 'CHAPERIA Y SOLDADURA', '• 1. FUNDAMENTOS DE LA SOLDADURA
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
• 5.6. Acabado final con cera y pulimentos.'),
  ('BTH', 'Carpintería en Madera y Metal', '4°', 'PLANCHA LISA Y PERFILES DE METAL', '• Medidas de plancha lisa superficie y espesor
• Tipos de perfiles, angulares, tubos y rectangulares'),
  ('BTH', 'Carpintería en Madera y Metal', '5°', 'DISEÑO Y LECTURA DE PLANOS', '• Clases de escalas
• Proyectos de trabajo anual diseños de diferentes intenciones de muebles u otros.
• Croquis, plano en escala, despiece y cálculo de materiales
• Práctica de taller'),
  ('BTH', 'Carpintería en Madera y Metal', '6°', 'LECTURA DE PLANOS', '• Interpretación de escalas
• Aplicaciones'),
  ('BTH', 'Sistemas Informáticos', '4°', 'NOCIONES DE ELECTRÓNICA BÁSICA', '• Nociones básicas de electricidad y electrónica Ley de Ohm Resistencias Diodos Transistores
• Circuitos integrados
• Instrumentos básicos'),
  ('BTH', 'Sistemas Informáticos', '4°', 'PROCESADORES DE TEXTO', '• Definición del procesador de texto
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
  ('BTH', 'Sistemas Informáticos', '5°', 'INTRODUCCIÓN A APLICACIONES WEB', '• Introducción al diseño web
• Redes sociales
• El lenguaje HTML
• Atributos para las paginas
• Listas, inserción de multimedios e hiperenlaces
• Creación de tablas
• Formularios y marcos
• Hojas de estilo CSS
• Maquetación
• Lenguaje JavaScript'),
  ('BTH', 'Sistemas Informáticos', '6°', 'INTRODUCCIÓN A REDES', '• Introducción a redes'),
  ('BTH', 'Sistemas Informáticos', '6°', 'FUNDAMENTOS DE BASE DE DATOS', '• Introducción de base de datos
• Diseño de base de datos'),
  ('BTH', 'Sistemas Informáticos', '6°', 'APLICACIONES WEB', '• Fundamentos de internet Aplicación práctica del lenguaje HTML Aplicación práctica de hojas de estilo Aplicativo en el lenguaje JavaScript Maquetación')
) AS v(nivel, area, grado, titulo, descripcion)
WHERE c.nivel = v.nivel AND c.area = v.area AND c.grado = v.grado
  AND c.titulo = v.titulo
  AND coalesce(c.descripcion, '') = '';
