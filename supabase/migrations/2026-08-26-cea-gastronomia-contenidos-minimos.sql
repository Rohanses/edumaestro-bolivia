-- Gastronomía · Técnico Básico: unidades temáticas CON sus contenidos mínimos.
--
-- La columna «Contenidos mínimos» del formato es el desglose interno de cada
-- unidad. La Guía de Trabajo no los numera (1.1, 1.2…) pero SÍ los tiene: son
-- los subtítulos que encabezan cada apartado dentro de la unidad, y en el PDF se
-- distinguen porque van en NEGRITA.
--
-- Dos trampas al extraerlos, las dos ya conocidas en este repositorio:
--
--   * El LOMO va girado y se cuela en la extracción («AVITANRETLA» es
--     «ALTERNATIVA» al revés). Se descarta lo que no viene `upright`.
--   * La guía pone en negrita también las INSTRUCCIONES al participante
--     («Respondamos en nuestros cuadernos…»), que no son contenidos. Se filtran.
--
-- Quedan 26 de 34 unidades con desglose: las otras no traen subtítulos en la
-- guía, y no se les inventa uno.
--
-- Formato de `descripcion`, una unidad por línea:
--   Unidad temática N° 1. Técnicas y cortes :: Historia de la gastronomía | …

UPDATE public.cat_contenidos AS c
   SET descripcion = v.unidades
FROM (VALUES
  ('TÉCNICAS CULINARIAS E HISTORIA DE LA GASTRONOMÍA I', 'Unidad temática N° 1. Técnicas y cortes :: Historia de la gastronomía | Técnicas y cortes | Técnicas básicas de la cocina | Brigadas de cocina, equipos mayores y menores | CHEF | EJECUTIVO | El jefe de cocina. CHEF | El subjefe de cocina. (Sub-Chef) | Salsero. (Saucier) | Entremesero. (Entremetier) | Chef de cuarto frío. (Garde manger) | Parrillero | Pastelero | Ayudante | Pinche | Clasificación de tablas | Cada color con su grupo de alimentos | Cuidados y mantenimiento de la tabla de corte | Manejo de cuchillo y técnicas de corte | Mise en place | Evaluación | Cortes en verduras, hortalizas y tubérculos
Unidad temática N° 2. Clasificación de los alimentos :: Hortalizas | Tubérculos | Legumbres | Cereales - Granos - Leguminosas - Semillas | Frutas
Unidad temática N° 3. Carnes, pescados y mariscos
Unidad temática N° 4. Condimentos, especias y hierbas aromáticas
Unidad temática N° 5. Técnicas y métodos de cocción :: Técnicas y métodos de cocción | Método de cocción por medio húmedo | Cocción al seco
Unidad temática N° 6. Elaboración de fondos :: Clasificación de las salsas | Jugos, cárnicos (vacuno, aves, peces y mariscos) vegetales | Jugo de carne vacuno | Existen diferentes tipos de Roux | Mantequillas compuestas y aceites saborizantes | Mantequillas crudas con ingredientes crudos. Aquí hay algunas opciones | Derivaciones y aplicaciones | Ingredientes | Preparación
Unidad temática N° 7. Elaboración de salsas madres y derivados :: Salsa española y demi glace | Salsa bechamel y demana | Salsa por emulsión | Salsa holandesa y bernausse | Ingredientes | Salsa mayonesa | Salsa vinagreta | Mantequillas compuestas y aceites saborizados | Elaboración de ensaladas y entremeses | Ensalada Rusa | Preparación
Unidad temática N° 8. Elaboración de :: Ensalada de repollo | Preparación | Elaboraciones de guarniciones con arroz | Elaboración de guarniciones con pastas | Elaboración de guarniciones con tubérculos | Elaboración con hortalizas | Elaboración de guarniciones mixtas | Origen y características | Clasificación de menús estándar | Estructura del menú | OObbjjeettiivvoo hhoollííssttiiccoo ddeell mmóódduulloo'),
  ('INOCUIDAD, SEGURIDAD OCUPACIONAL Y MEDIO AMBIENTE', 'Unidad temática N° 1. Infraestructura adecuada :: Categorias de los restaurantes | Cocina fría, caliente y área de cocina caliente área de coctelera
Unidad temática N° 2. Normas técnicas de seguridad y :: Medio Ambiente
Unidad temática N° 3. Equipo de protección personal
Unidad temática N° 4. Soporte básico de vida y botiquín de :: Cinemática del trauma | Fases del evento traumático | Etapa de apoyo básico de vida | Escenario de acción (primera etapa) | Acercamiento (segunda etapa) | Evaluación inicial (tercera etapa) | Condiciones de alto riesgo | Evaluación secundaria | Transporte de Heridos | Aspectos legales de la atención pre Hospitalaria | Al culminar la unidad, con la ayuda de un Data
Unidad temática N° 5. Identificación de residuos sólidos,
Unidad temática N° 6. Clasificación de residuos sólidos:
Unidad temática N° 7. Reciclaje de residuos :: Reciclaje de residuos | Prácticas de reciclaje
Unidad temática N° 8. Protección del entorno :: Ley del Medio Ambiente N.° 1333, Capítulo I, Objeto de la Ley
Unidad temática N° 9. Uso eficiente de gas y eficiencia energética :: Uso eficiente de gas y eficiencia energética | Ahorro del recurso energético
Unidad temática N° 10. Introducción a la contabilidad :: La empresa según su tipo | La empresa según su tamaño | Objetivos del costo | Tipos de costo operativo | Diferencia entre costo y gasto
Unidad temática N° 11. Elementos de costos :: Clasificación por su naturaleza | Clasificación por su área | Por su relación con la producción
Unidad temática N° 12. Estudio y control de los materiales
Unidad temática N° 13. Estudio y control de sueldos y salarios :: Definición | Salario directo o indirecto
Unidad temática N° 14. Costos indirectos de producción'),
  ('TÉCNICAS CULINARIAS E HISTORIA DE LA GASTRONOMÍA II', 'Unidad temática N° 1. Cocina nacional :: Cocina nacional | Antología de la gastronomía boliviana.
Unidad temática N° 2. La gastronomía en Bolivia
Unidad temática N° 3. Utensilios de la cocina Boliviana :: Utensilios de la cocina boliviana
Unidad temática N° 4. Gastronomía de Cochabamba :: Geografía, recursos agrícolas y ganaderos | Gastronomía de las provincias de Cochabamba. | Región Metropolitana | Región Tropical | Región del Valle Región del Valle | Región Cono Sur Región Cono Sur | Región Región Andina Andina | Platos representativos ancestrales y comerciales | Elaboración y preparación | Silpancho Cochabambino | Guarnición | Preparación | Saquemos fotos del producto y reemplacemos con lo propuesto | Pique a lo Macho (Cochalo) | Ingredientes | Chicharrón de cerdo Cochabamba | Ingredientes Preparación | Laphin | Kallu | Con la ayuda del facilitador/a investigaremos qué | Cochabamba.
Unidad temática N° 5. Gastronomía de Chuquisaca :: Geografía, recursos agrícolas y ganaderos | Gastronomía de las provincias de Chuquisaca | Cochabamba.
Unidad temática N° 6. Gastronomía de Tarija :: Geografía, recursos agrícolas y ganaderos | Elaboración y preparación | Saice Tarijeño | Ingredientes | Preparación | Visitemos las ferias provinciales
Unidad temática N° 7. Trabajo de campo :: OObbjjeettiivvoo hhoollííssttiiccoo ddeell mmóódduulloo'),
  ('PROCEDIMIENTOS BÁSICOS DE REPOSTERÍA, PASTELERÍA Y PANADERIA I', 'Unidad temática N° 1. La repostería :: La Reposteria | La repostería se clasifica en dos vertientes | Manteca y aceites | Existe una clasificación de los aceites según su tipo | Harina y clasificación | Otra de la clasificación es basada en la numeración del 0 | La equivalencia entre ambas harinas será | Tabla de equivalencia | Pesos y medidas | Medidas de temperatura
Unidad temática N° 2. Masa Quebrada :: Empanadas y Rollos | Empanadas con queso | Ingredientes | Empanadas de carne | Relleno | Preparación | Rollos | Rollo de queso | Galletas con sabores | Galletas de vainilla | Maicillos | Galletas de Coco | Pencos | Cachitos | Cartuchos rellenos | Cuñapes | Tartaletas Dulces
Unidad temática N° 3. Masas batidas :: Masas batidas | Queque de naranja | Ingredientes | Queque de Aceite | Par el bañado de los queques | Queque Mármol | Brawnis | Bizcochuelos
Unidad temática N° 4. Masas fritas :: Roscas de naranja | Ingredientes | Cartuchos rellenos | Empanadas fritas de carne | Jigote | Nachos | Salsas Agria | Salsa de guacamole | Donas | Bañado de donas | Berlines | Tahua - Tahuas | Buñuelos | Pasteles con Queso
Unidad temática N° 5. Pasteles con base de masa quebrada :: Masa azucarada (receta base) | Ingredientes | Preparación | Masa Brisse (Receta base) | Masa Quebrada | Masa Sablee (Esta masa se desmenuza fácilmente en la boca) | Pie de Limón | Pie de Manzana | Masa Sabbee | Bibliografía')
) AS v(titulo, unidades)
WHERE c.nivel = 'CEA' AND c.area = 'Gastronomía' AND c.grado = 'Técnico Básico'
  AND c.titulo = v.titulo
  AND c.descripcion IS DISTINCT FROM v.unidades;
