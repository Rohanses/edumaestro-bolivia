-- CEA tecnico · desarrollo pedagogico de las tres carreras.
--
-- Los Planes y Programas Tecnicos EPJA dan los MODULOS de 100 horas, no como
-- se trabajan en el aula. Generado por cea_desarrollo.py, donde el texto esta
-- a la vista; `notas` lo marca como redaccion de la aplicacion.
--
-- La evaluacion lleva DECIDIR, que en el PDC de Educacion Regular no lleva
-- criterio (Art. 31.4) pero en EPJA tiene 10 puntos propios (RM 0183/2024,
-- art. 13). Y la practica arranca de lo que la persona adulta YA sabe y hace,
-- que es lo que distingue la andragogia.
--
-- Idempotente: WHERE NOT EXISTS.

INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, notas)
SELECT v.nivel, v.area, v.momento, v.texto, v.notas
FROM (VALUES
  ('CEA', 'Gastronomía', 'Práctica', 'Partimos de lo que ya sabemos cocinar: cada participante cuenta cómo prepara este alimento en su casa o en su puesto de venta, y anotamos las diferencias entre esas formas de hacerlo.', 'Redaccion PDCFast 2026-08-26 para CEA tecnico: desarrollo pedagogico, no enunciado ministerial.'),
  ('CEA', 'Gastronomía', 'Práctica', 'Reconocemos los equipos y utensilios del taller, y practicamos su uso y su higiene aplicando las normas que exige un servicio de alimentación.', 'Redaccion PDCFast 2026-08-26 para CEA tecnico: desarrollo pedagogico, no enunciado ministerial.'),
  ('CEA', 'Gastronomía', 'Práctica', 'Elaboramos la preparación siguiendo la receta estándar, controlando tiempos, temperaturas y porciones, y registramos el rendimiento obtenido.', 'Redaccion PDCFast 2026-08-26 para CEA tecnico: desarrollo pedagogico, no enunciado ministerial.'),
  ('CEA', 'Gastronomía', 'Práctica', 'Visitamos un emprendimiento gastronómico de la zona para observar cómo organiza su producción, su costo y su atención al cliente.', 'Redaccion PDCFast 2026-08-26 para CEA tecnico: desarrollo pedagogico, no enunciado ministerial.'),
  ('CEA', 'Gastronomía', 'Teoría', 'Estudiamos la ficha técnica de la preparación —ingredientes, gramajes, rendimiento y costo— y la comparamos con lo que nos salió en el taller.', 'Redaccion PDCFast 2026-08-26 para CEA tecnico: desarrollo pedagogico, no enunciado ministerial.'),
  ('CEA', 'Gastronomía', 'Teoría', 'Analizamos las normas de inocuidad que corresponden a este proceso y qué riesgo concreto previene cada una.', 'Redaccion PDCFast 2026-08-26 para CEA tecnico: desarrollo pedagogico, no enunciado ministerial.'),
  ('CEA', 'Gastronomía', 'Teoría', 'Revisamos el valor nutricional de los insumos y su lugar en la alimentación de nuestras familias.', 'Redaccion PDCFast 2026-08-26 para CEA tecnico: desarrollo pedagogico, no enunciado ministerial.'),
  ('CEA', 'Gastronomía', 'Teoría', 'Calculamos el costo de producción y el precio de venta, con la merma y la mano de obra incluidas.', 'Redaccion PDCFast 2026-08-26 para CEA tecnico: desarrollo pedagogico, no enunciado ministerial.'),
  ('CEA', 'Gastronomía', 'Valoración', 'Reflexionamos sobre nuestra responsabilidad con la salud de quienes comen lo que preparamos, y nos preguntamos qué aprendimos en este módulo y cómo lo aprendimos.', 'Redaccion PDCFast 2026-08-26 para CEA tecnico: desarrollo pedagogico, no enunciado ministerial.'),
  ('CEA', 'Gastronomía', 'Valoración', 'Valoramos los saberes alimentarios que traemos de nuestras familias y revisamos qué aprendimos de ellos que no estaba en el recetario.', 'Redaccion PDCFast 2026-08-26 para CEA tecnico: desarrollo pedagogico, no enunciado ministerial.'),
  ('CEA', 'Gastronomía', 'Valoración', 'Analizamos el desperdicio del taller y nos preguntamos qué aprendimos sobre aprovechar la materia prima, que es lo que sostiene un negocio.', 'Redaccion PDCFast 2026-08-26 para CEA tecnico: desarrollo pedagogico, no enunciado ministerial.'),
  ('CEA', 'Gastronomía', 'Valoración', 'Cada participante dice qué aprendió que puede aplicar mañana mismo en su trabajo o en su emprendimiento.', 'Redaccion PDCFast 2026-08-26 para CEA tecnico: desarrollo pedagogico, no enunciado ministerial.'),
  ('CEA', 'Gastronomía', 'Producción', 'Presentamos la preparación terminada con su ficha técnica, su costo y su precio de venta.', 'Redaccion PDCFast 2026-08-26 para CEA tecnico: desarrollo pedagogico, no enunciado ministerial.'),
  ('CEA', 'Gastronomía', 'Producción', 'Elaboramos el recetario del módulo con las preparaciones trabajadas y sus recomendaciones de conservación.', 'Redaccion PDCFast 2026-08-26 para CEA tecnico: desarrollo pedagogico, no enunciado ministerial.'),
  ('CEA', 'Gastronomía', 'Producción', 'Organizamos un servicio real para la comunidad del centro, con su carta y su cálculo de insumos.', 'Redaccion PDCFast 2026-08-26 para CEA tecnico: desarrollo pedagogico, no enunciado ministerial.'),
  ('CEA', 'Gastronomía', 'Producción', 'Proponemos un producto propio con insumos de nuestra región y calculamos qué necesitamos para venderlo.', 'Redaccion PDCFast 2026-08-26 para CEA tecnico: desarrollo pedagogico, no enunciado ministerial.'),
  ('CEA', 'Mecánica Automotriz', 'Práctica', 'Partimos de la experiencia del grupo: quienes ya trabajan en talleres cuentan cómo resuelven esta falla, y comparamos esas formas de hacerlo.', 'Redaccion PDCFast 2026-08-26 para CEA tecnico: desarrollo pedagogico, no enunciado ministerial.'),
  ('CEA', 'Mecánica Automotriz', 'Práctica', 'Reconocemos las herramientas, instrumentos y equipos del módulo, y practicamos su uso y su resguardo aplicando las normas de seguridad industrial.', 'Redaccion PDCFast 2026-08-26 para CEA tecnico: desarrollo pedagogico, no enunciado ministerial.'),
  ('CEA', 'Mecánica Automotriz', 'Práctica', 'Realizamos el desmontaje y montaje de las piezas siguiendo la secuencia del manual del fabricante y registramos las medidas obtenidas.', 'Redaccion PDCFast 2026-08-26 para CEA tecnico: desarrollo pedagogico, no enunciado ministerial.'),
  ('CEA', 'Mecánica Automotriz', 'Práctica', 'Diagnosticamos una falla real de un vehículo del taller, anotando los síntomas antes de proponer una causa.', 'Redaccion PDCFast 2026-08-26 para CEA tecnico: desarrollo pedagogico, no enunciado ministerial.'),
  ('CEA', 'Mecánica Automotriz', 'Teoría', 'Estudiamos el principio de funcionamiento del sistema y las magnitudes que lo describen, con esquemas y el manual técnico.', 'Redaccion PDCFast 2026-08-26 para CEA tecnico: desarrollo pedagogico, no enunciado ministerial.'),
  ('CEA', 'Mecánica Automotriz', 'Teoría', 'Interpretamos las especificaciones del fabricante —tolerancias, torques, valores de referencia— y qué pasa cuando no se respetan.', 'Redaccion PDCFast 2026-08-26 para CEA tecnico: desarrollo pedagogico, no enunciado ministerial.'),
  ('CEA', 'Mecánica Automotriz', 'Teoría', 'Analizamos los cálculos y los principios físicos o químicos que explican lo que vemos en el taller.', 'Redaccion PDCFast 2026-08-26 para CEA tecnico: desarrollo pedagogico, no enunciado ministerial.'),
  ('CEA', 'Mecánica Automotriz', 'Teoría', 'Calculamos el costo del servicio: repuestos, insumos y horas de trabajo.', 'Redaccion PDCFast 2026-08-26 para CEA tecnico: desarrollo pedagogico, no enunciado ministerial.'),
  ('CEA', 'Mecánica Automotriz', 'Valoración', 'Reflexionamos sobre la responsabilidad del mecánico —un trabajo mal hecho pone en riesgo la vida de quien conduce— y nos preguntamos qué aprendimos en este módulo y cómo lo aprendimos.', 'Redaccion PDCFast 2026-08-26 para CEA tecnico: desarrollo pedagogico, no enunciado ministerial.'),
  ('CEA', 'Mecánica Automotriz', 'Valoración', 'Analizamos qué hacemos con los residuos del taller —aceites, refrigerantes, filtros— y revisamos qué aprendimos sobre su disposición correcta.', 'Redaccion PDCFast 2026-08-26 para CEA tecnico: desarrollo pedagogico, no enunciado ministerial.'),
  ('CEA', 'Mecánica Automotriz', 'Valoración', 'Dialogamos sobre la honestidad al informar al cliente lo que su vehículo necesita, y qué aprendimos del caso que atendimos.', 'Redaccion PDCFast 2026-08-26 para CEA tecnico: desarrollo pedagogico, no enunciado ministerial.'),
  ('CEA', 'Mecánica Automotriz', 'Valoración', 'Cada participante dice qué aprendió que puede aplicar mañana mismo en su trabajo o en su emprendimiento.', 'Redaccion PDCFast 2026-08-26 para CEA tecnico: desarrollo pedagogico, no enunciado ministerial.'),
  ('CEA', 'Mecánica Automotriz', 'Producción', 'Elaboramos el informe técnico del trabajo, con el diagnóstico, el procedimiento y las mediciones registradas.', 'Redaccion PDCFast 2026-08-26 para CEA tecnico: desarrollo pedagogico, no enunciado ministerial.'),
  ('CEA', 'Mecánica Automotriz', 'Producción', 'Ejecutamos el mantenimiento preventivo del sistema siguiendo la hoja de ruta del fabricante.', 'Redaccion PDCFast 2026-08-26 para CEA tecnico: desarrollo pedagogico, no enunciado ministerial.'),
  ('CEA', 'Mecánica Automotriz', 'Producción', 'Armamos la ficha de servicio con su costo de repuestos y mano de obra, lista para presentar a un cliente.', 'Redaccion PDCFast 2026-08-26 para CEA tecnico: desarrollo pedagogico, no enunciado ministerial.'),
  ('CEA', 'Mecánica Automotriz', 'Producción', 'Atendemos vehículos de la comunidad del centro, organizando el taller y registrando cada servicio.', 'Redaccion PDCFast 2026-08-26 para CEA tecnico: desarrollo pedagogico, no enunciado ministerial.'),
  ('CEA', 'Contaduría General', 'Práctica', 'Partimos de lo que ya manejamos: cada participante cuenta cómo lleva las cuentas de su negocio, su casa o su organización, y qué documentos guarda.', 'Redaccion PDCFast 2026-08-26 para CEA tecnico: desarrollo pedagogico, no enunciado ministerial.'),
  ('CEA', 'Contaduría General', 'Práctica', 'Recopilamos y clasificamos documentos mercantiles reales —facturas, recibos, notas— identificando sus partes y su validez.', 'Redaccion PDCFast 2026-08-26 para CEA tecnico: desarrollo pedagogico, no enunciado ministerial.'),
  ('CEA', 'Contaduría General', 'Práctica', 'Registramos las transacciones del período en los libros correspondientes, en orden cronológico.', 'Redaccion PDCFast 2026-08-26 para CEA tecnico: desarrollo pedagogico, no enunciado ministerial.'),
  ('CEA', 'Contaduría General', 'Práctica', 'Llevamos la contabilidad de una iniciativa productiva real del centro durante todo el módulo.', 'Redaccion PDCFast 2026-08-26 para CEA tecnico: desarrollo pedagogico, no enunciado ministerial.'),
  ('CEA', 'Contaduría General', 'Teoría', 'Estudiamos la normativa que regula esta operación y qué obligación concreta impone al contribuyente.', 'Redaccion PDCFast 2026-08-26 para CEA tecnico: desarrollo pedagogico, no enunciado ministerial.'),
  ('CEA', 'Contaduría General', 'Teoría', 'Analizamos el plan y manual de cuentas: qué cuenta corresponde a cada hecho económico y por qué.', 'Redaccion PDCFast 2026-08-26 para CEA tecnico: desarrollo pedagogico, no enunciado ministerial.'),
  ('CEA', 'Contaduría General', 'Teoría', 'Revisamos la ecuación contable y cómo cada transacción la mantiene en equilibrio.', 'Redaccion PDCFast 2026-08-26 para CEA tecnico: desarrollo pedagogico, no enunciado ministerial.'),
  ('CEA', 'Contaduría General', 'Teoría', 'Interpretamos los estados financieros: qué dice cada cifra sobre la salud del emprendimiento.', 'Redaccion PDCFast 2026-08-26 para CEA tecnico: desarrollo pedagogico, no enunciado ministerial.'),
  ('CEA', 'Contaduría General', 'Valoración', 'Reflexionamos sobre la honestidad en el manejo de recursos ajenos, que sostiene la confianza en este oficio, y nos preguntamos qué aprendimos en este módulo y cómo lo aprendimos.', 'Redaccion PDCFast 2026-08-26 para CEA tecnico: desarrollo pedagogico, no enunciado ministerial.'),
  ('CEA', 'Contaduría General', 'Valoración', 'Analizamos las consecuencias de un registro mal llevado para una familia o una organización, y qué aprendimos al detectar nuestros propios errores.', 'Redaccion PDCFast 2026-08-26 para CEA tecnico: desarrollo pedagogico, no enunciado ministerial.'),
  ('CEA', 'Contaduría General', 'Valoración', 'Valoramos el aporte de las iniciativas económicas comunitarias y revisamos qué aprendimos del emprendimiento que acompañamos.', 'Redaccion PDCFast 2026-08-26 para CEA tecnico: desarrollo pedagogico, no enunciado ministerial.'),
  ('CEA', 'Contaduría General', 'Valoración', 'Cada participante dice qué aprendió que puede aplicar mañana mismo en su trabajo o en su emprendimiento.', 'Redaccion PDCFast 2026-08-26 para CEA tecnico: desarrollo pedagogico, no enunciado ministerial.'),
  ('CEA', 'Contaduría General', 'Producción', 'Elaboramos los registros contables del período con su documentación de respaldo ordenada.', 'Redaccion PDCFast 2026-08-26 para CEA tecnico: desarrollo pedagogico, no enunciado ministerial.'),
  ('CEA', 'Contaduría General', 'Producción', 'Presentamos los estados financieros del ejercicio y explicamos qué revelan.', 'Redaccion PDCFast 2026-08-26 para CEA tecnico: desarrollo pedagogico, no enunciado ministerial.'),
  ('CEA', 'Contaduría General', 'Producción', 'Armamos el archivo contable de la iniciativa, listo para una revisión.', 'Redaccion PDCFast 2026-08-26 para CEA tecnico: desarrollo pedagogico, no enunciado ministerial.'),
  ('CEA', 'Contaduría General', 'Producción', 'Proponemos mejoras al manejo contable del negocio que acompañamos, fundamentando cada una.', 'Redaccion PDCFast 2026-08-26 para CEA tecnico: desarrollo pedagogico, no enunciado ministerial.')
) AS v(nivel, area, momento, texto, notas)
WHERE NOT EXISTS (
  SELECT 1 FROM public.cat_momentos_formativos t
   WHERE t.nivel = v.nivel AND t.area = v.area AND t.texto = v.texto
);

INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, notas)
SELECT v.nivel, v.area, v.dimension, v.texto, v.notas
FROM (VALUES
  ('CEA', 'Gastronomía', 'SER', 'Asume las normas de higiene y seguridad del taller como parte del oficio.', 'Redaccion PDCFast 2026-08-26 para CEA tecnico: desarrollo pedagogico, no enunciado ministerial.'),
  ('CEA', 'Gastronomía', 'SABER', 'Explica las técnicas culinarias del módulo y el efecto de cada una en el producto.', 'Redaccion PDCFast 2026-08-26 para CEA tecnico: desarrollo pedagogico, no enunciado ministerial.'),
  ('CEA', 'Gastronomía', 'SABER', 'Identifica los riesgos de inocuidad del proceso y la medida que los previene.', 'Redaccion PDCFast 2026-08-26 para CEA tecnico: desarrollo pedagogico, no enunciado ministerial.'),
  ('CEA', 'Gastronomía', 'HACER', 'Elabora las preparaciones del módulo con el rendimiento y la presentación previstos.', 'Redaccion PDCFast 2026-08-26 para CEA tecnico: desarrollo pedagogico, no enunciado ministerial.'),
  ('CEA', 'Gastronomía', 'HACER', 'Calcula costos, mermas y precio de venta de lo que produce.', 'Redaccion PDCFast 2026-08-26 para CEA tecnico: desarrollo pedagogico, no enunciado ministerial.'),
  ('CEA', 'Gastronomía', 'DECIDIR', 'Toma decisiones sobre insumos, porciones y precios pensando en la salud de quien consume y en la sostenibilidad de su emprendimiento.', 'Redaccion PDCFast 2026-08-26 para CEA tecnico: desarrollo pedagogico, no enunciado ministerial.'),
  ('CEA', 'Mecánica Automotriz', 'SER', 'Asume las normas de seguridad industrial y el cuidado de la herramienta como parte del oficio.', 'Redaccion PDCFast 2026-08-26 para CEA tecnico: desarrollo pedagogico, no enunciado ministerial.'),
  ('CEA', 'Mecánica Automotriz', 'SABER', 'Explica el funcionamiento del sistema estudiado y sus componentes.', 'Redaccion PDCFast 2026-08-26 para CEA tecnico: desarrollo pedagogico, no enunciado ministerial.'),
  ('CEA', 'Mecánica Automotriz', 'SABER', 'Interpreta las especificaciones técnicas del fabricante y sus tolerancias.', 'Redaccion PDCFast 2026-08-26 para CEA tecnico: desarrollo pedagogico, no enunciado ministerial.'),
  ('CEA', 'Mecánica Automotriz', 'HACER', 'Realiza el desmontaje, montaje y ajuste siguiendo la secuencia del manual.', 'Redaccion PDCFast 2026-08-26 para CEA tecnico: desarrollo pedagogico, no enunciado ministerial.'),
  ('CEA', 'Mecánica Automotriz', 'HACER', 'Diagnostica fallas a partir de los síntomas y las mediciones obtenidas.', 'Redaccion PDCFast 2026-08-26 para CEA tecnico: desarrollo pedagogico, no enunciado ministerial.'),
  ('CEA', 'Mecánica Automotriz', 'DECIDIR', 'Decide qué reparación corresponde y lo informa con honestidad, asumiendo que de ese trabajo depende la seguridad de quien conduce.', 'Redaccion PDCFast 2026-08-26 para CEA tecnico: desarrollo pedagogico, no enunciado ministerial.'),
  ('CEA', 'Contaduría General', 'SER', 'Maneja con honestidad y reserva la información económica que se le confía.', 'Redaccion PDCFast 2026-08-26 para CEA tecnico: desarrollo pedagogico, no enunciado ministerial.'),
  ('CEA', 'Contaduría General', 'SABER', 'Explica la normativa que regula las operaciones registradas.', 'Redaccion PDCFast 2026-08-26 para CEA tecnico: desarrollo pedagogico, no enunciado ministerial.'),
  ('CEA', 'Contaduría General', 'SABER', 'Interpreta los estados financieros y lo que revelan sobre el emprendimiento.', 'Redaccion PDCFast 2026-08-26 para CEA tecnico: desarrollo pedagogico, no enunciado ministerial.'),
  ('CEA', 'Contaduría General', 'HACER', 'Registra las transacciones del período con su documentación de respaldo.', 'Redaccion PDCFast 2026-08-26 para CEA tecnico: desarrollo pedagogico, no enunciado ministerial.'),
  ('CEA', 'Contaduría General', 'HACER', 'Elabora los estados financieros aplicando la normativa vigente.', 'Redaccion PDCFast 2026-08-26 para CEA tecnico: desarrollo pedagogico, no enunciado ministerial.'),
  ('CEA', 'Contaduría General', 'DECIDIR', 'Decide cómo organizar y presentar la información contable de una iniciativa, asumiendo la responsabilidad de que sea veraz y verificable.', 'Redaccion PDCFast 2026-08-26 para CEA tecnico: desarrollo pedagogico, no enunciado ministerial.')
) AS v(nivel, area, dimension, texto, notas)
WHERE NOT EXISTS (
  SELECT 1 FROM public.cat_criterios_evaluacion t
   WHERE t.nivel = v.nivel AND t.area = v.area AND t.texto = v.texto
);

INSERT INTO public.cat_recursos_didacticos (nivel, area, tipo, titulo, notas)
SELECT v.nivel, v.area, v.tipo, v.titulo, v.notas
FROM (VALUES
  ('CEA', 'Gastronomía', 'material', 'Utensilios de cocina: cuchillos, tablas, bowls y balanza', 'Redaccion PDCFast 2026-08-26 para CEA tecnico: desarrollo pedagogico, no enunciado ministerial.'),
  ('CEA', 'Gastronomía', 'material', 'Equipos del taller: cocina industrial, horno y refrigerador', 'Redaccion PDCFast 2026-08-26 para CEA tecnico: desarrollo pedagogico, no enunciado ministerial.'),
  ('CEA', 'Gastronomía', 'material', 'Insumos de temporada del mercado local', 'Redaccion PDCFast 2026-08-26 para CEA tecnico: desarrollo pedagogico, no enunciado ministerial.'),
  ('CEA', 'Gastronomía', 'material', 'Fichas técnicas y recetas estándar del módulo', 'Redaccion PDCFast 2026-08-26 para CEA tecnico: desarrollo pedagogico, no enunciado ministerial.'),
  ('CEA', 'Gastronomía', 'material', 'Indumentaria e higiene: mandil, gorro y guantes', 'Redaccion PDCFast 2026-08-26 para CEA tecnico: desarrollo pedagogico, no enunciado ministerial.'),
  ('CEA', 'Gastronomía', 'material', 'Planillas de costos, mermas y precio de venta', 'Redaccion PDCFast 2026-08-26 para CEA tecnico: desarrollo pedagogico, no enunciado ministerial.'),
  ('CEA', 'Mecánica Automotriz', 'material', 'Juego de herramientas de mano y llaves de torque', 'Redaccion PDCFast 2026-08-26 para CEA tecnico: desarrollo pedagogico, no enunciado ministerial.'),
  ('CEA', 'Mecánica Automotriz', 'material', 'Instrumentos de medición: calibrador, micrómetro y multímetro', 'Redaccion PDCFast 2026-08-26 para CEA tecnico: desarrollo pedagogico, no enunciado ministerial.'),
  ('CEA', 'Mecánica Automotriz', 'material', 'Vehículo o maqueta didáctica del sistema en estudio', 'Redaccion PDCFast 2026-08-26 para CEA tecnico: desarrollo pedagogico, no enunciado ministerial.'),
  ('CEA', 'Mecánica Automotriz', 'material', 'Manual de taller del fabricante', 'Redaccion PDCFast 2026-08-26 para CEA tecnico: desarrollo pedagogico, no enunciado ministerial.'),
  ('CEA', 'Mecánica Automotriz', 'material', 'Elementos de protección personal y extintor', 'Redaccion PDCFast 2026-08-26 para CEA tecnico: desarrollo pedagogico, no enunciado ministerial.'),
  ('CEA', 'Mecánica Automotriz', 'material', 'Recipientes para la disposición de aceites y residuos', 'Redaccion PDCFast 2026-08-26 para CEA tecnico: desarrollo pedagogico, no enunciado ministerial.'),
  ('CEA', 'Contaduría General', 'material', 'Documentos mercantiles: facturas, recibos y notas de remisión', 'Redaccion PDCFast 2026-08-26 para CEA tecnico: desarrollo pedagogico, no enunciado ministerial.'),
  ('CEA', 'Contaduría General', 'material', 'Libros contables: diario, mayor e inventarios', 'Redaccion PDCFast 2026-08-26 para CEA tecnico: desarrollo pedagogico, no enunciado ministerial.'),
  ('CEA', 'Contaduría General', 'material', 'Plan y manual de cuentas', 'Redaccion PDCFast 2026-08-26 para CEA tecnico: desarrollo pedagogico, no enunciado ministerial.'),
  ('CEA', 'Contaduría General', 'material', 'Calculadora y planillas de cálculo', 'Redaccion PDCFast 2026-08-26 para CEA tecnico: desarrollo pedagogico, no enunciado ministerial.'),
  ('CEA', 'Contaduría General', 'material', 'Normativa tributaria vigente', 'Redaccion PDCFast 2026-08-26 para CEA tecnico: desarrollo pedagogico, no enunciado ministerial.'),
  ('CEA', 'Contaduría General', 'material', 'Formularios de declaración impositiva', 'Redaccion PDCFast 2026-08-26 para CEA tecnico: desarrollo pedagogico, no enunciado ministerial.')
) AS v(nivel, area, tipo, titulo, notas)
WHERE NOT EXISTS (
  SELECT 1 FROM public.cat_recursos_didacticos t
   WHERE t.nivel = v.nivel AND t.area = v.area AND t.titulo = v.titulo
);
