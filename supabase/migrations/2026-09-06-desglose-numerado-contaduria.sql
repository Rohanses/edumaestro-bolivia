-- El desglose de Contaduría, numerado, para que sus módulos se abran en temas.
--
-- EL PROBLEMA. El maestro de Contaduría abría la ventana de temas de un
-- trimestre y veía DOS O CUATRO opciones para cuatro semanas. Los temas estaban
-- dentro del desglose —«Libro diario», «Clases de asiento», «Balance de
-- comprobación»— pero no se ofrecían: `temasDeModulo` reconoce desgloses
-- NUMERADOS («1. …», «1.1. …») y el de Contaduría eran viñetas sueltas.
--
-- POR QUÉ SE ARREGLA AQUÍ Y NO EN EL CÓDIGO. Abrir cualquier viñeta cambiaría de
-- golpe las 32 carreras de BTH que están igual, sin revisar ninguna, y con un
-- resultado peor: «Activo», «Pasivo» y «Patrimonio» son subtemas de las reglas
-- del movimiento de cuentas, no temas de una semana. Numerando se decide qué es
-- tema y qué va debajo.
--
-- QUÉ SE RESPETA. Los enunciados son los OFICIALES, uno por uno, sin añadir ni
-- quitar ninguno. Sólo se hacen dos cosas:
--   · separar los que el PDF pegó en una misma viñeta («Introducción La factura
--     El cheque Letra de cambio» son cuatro, no uno);
--   · bajar a segundo nivel los que el propio documento subordina.
--
-- Idempotente por el WHERE: no toca lo ya numerado.

UPDATE public.cat_contenidos c SET descripcion = v.desglose
  FROM (VALUES
    -- ── 4.º ────────────────────────────────────────────────────────────────
    ('SEGURIDAD Y SALUD OCUPACIONAL', E'1. Normas de seguridad industrial; ISO 45001\n2. Normas técnicas para ambientes de trabajo\n3. Indumentaria e implementos de seguridad y bioseguridad\n3.1. Equipos de protección personal\n3.2. Protectores corporales y de extremidades\n4. Señalización de seguridad industrial\n5. Código de colores de seguridad industrial'),
    ('PRIMEROS AUXILIOS', E'1. Los primeros auxilios\n2. Principios básicos y normas de actuación en primeros auxilios\n3. Reconocimiento de signos vitales y reanimación\n4. Material y locales de primeros auxilios\n5. Tipos de riesgos'),
    ('DERECHO LABORAL', E'1. Derecho al trabajo y al empleo\n2. Ley General del Trabajo\n3. Responsabilidades y derechos del trabajador y empleador'),
    ('SISTEMAS DE GESTIÓN AMBIENTAL ISO 14001', E'1. Sistemas de gestión ambiental ISO 14001\n2. Consumo y uso responsable de los recursos naturales\n2.1. Manejo eficiente del agua\n2.2. Ahorro de energía\n2.3. Manejo de residuos sólidos y líquidos\n3. Aplicación de políticas ambientales acústicas, visuales y respiratorias\n4. Análisis de la contaminación del medioambiente\n5. Empresas que cumplen con la ISO 14001 en Bolivia'),
    ('ADMINISTRACIÓN COMERCIAL', E'1. Introducción a la administración\n2. La empresa y la responsabilidad social\n3. Proceso administrativo\n3.1. Planeación\n3.2. Organización\n3.3. Dirección\n3.4. Control'),
    ('REALIDAD ECONÓMICA EN LAS SOCIEDADES', E'1. Fundamentos de la economía plurinacional\n2. Estructura del sistema económico y factores de producción en Bolivia\n3. Tipos de sociedades según el Código de Comercio'),
    ('DERECHO DE COMERCIO', E'1. Nociones generales del derecho\n2. El comerciante, obligaciones y libros contables\n3. Los actos de comercio\n4. El registro de comercio\n5. Auxiliares del comercio y del comerciante'),
    ('DOCUMENTOS MERCANTILES', E'1. Introducción a los documentos mercantiles\n2. La factura\n3. El cheque\n4. Letra de cambio\n5. Pagaré\n6. Boleta de garantía\n7. El recibo\n8. Notas de contabilidad\n9. DUI y DUE (póliza de importación y exportación)'),

    -- ── 5.º ────────────────────────────────────────────────────────────────
    ('INTRODUCCIÓN A LA CONTABILIDAD', E'1. Comercio\n2. Comerciante\n2.1. Requisitos para ser comerciante\n2.2. Obligaciones del comerciante\n3. Documentos mercantiles\n4. Definición de contabilidad\n4.1. Campo de acción de la contabilidad\n4.2. Actividad del proceso de la contabilidad\n4.3. División de la contabilidad'),
    ('ECUACIÓN DE BALANCE', E'1. Introducción\n2. Fundamentos de la partida doble\n3. Activo\n4. Pasivo\n5. Patrimonio\n6. Variaciones en la ecuación de balance\n6.1. Hechos permutativos\n6.2. Hechos modificativos\n6.3. Hechos mixtos'),
    ('NÚMEROS REALES', E'1. Operaciones y propiedades\n2. La recta numérica\n3. Aplicaciones'),
    ('PROPORCIONALIDAD', E'1. Razones y proporciones\n2. Porcentajes\n3. Regla de tres simple\n4. Regla de tres compuesta\n5. Reparto proporcional y regla de compañía'),
    ('OPERACIONES ALGEBRAICAS', E'1. Adición y multiplicación\n2. Operaciones algebraicas\n3. Aplicaciones'),
    ('ECUACIONES LINEALES Y CUADRÁTICAS', E'1. Sistemas de ecuaciones\n2. Aplicaciones'),
    ('PROGRESIONES', E'1. Progresiones aritméticas\n2. Progresiones geométricas\n3. Aplicaciones'),
    ('LÓGICA MATEMÁTICA', E'1. Proporciones, conectivos y operaciones\n2. Tablas de verdad y tautologías\n3. Razonamiento y cuantificación'),
    ('MANUAL Y PLAN DE CUENTAS', E'1. Definición de la cuenta\n2. Definición de manual de cuentas\n3. Partes de una cuenta\n4. Reglas para el movimiento de las cuentas\n4.1. Activo\n4.2. Pasivo\n4.3. Patrimonio\n4.4. Egresos\n4.5. Ingresos\n5. Clasificación de las cuentas\n5.1. Cuentas reales o de balance\n5.2. Cuentas nominales o de resultados\n6. Nomenclatura de las cuentas'),
    ('REGISTRO CONTABLES', E'1. Libros que obliga el Código de Comercio\n1.1. Libros principales\n1.2. Libros auxiliares\n1.3. Condiciones intrínsecas y extrínsecas\n2. Libro diario\n2.1. Formato\n2.2. Asiento\n2.3. Clases de asiento\n3. Libro mayor: partes que componen el libro mayor\n4. Balance de comprobación de sumas y saldos'),
    ('AJUSTE Y REGULARIZACIÓN DE CUENTAS', E'1. Estimaciones contables y errores para los asientos de ajuste\n2. Actualización y depreciación del activo fijo\n3. Ingresos y gastos acumulados\n4. Ingresos y gastos diferidos\n5. Registro de inventarios\n6. Gastos de organización\n7. Previsión para cuentas incobrables\n8. Ajustes de gestiones anteriores y/o extraordinarias\n9. Errores en libros\n10. Hoja de trabajo de 10 y 12 columnas\n11. Práctica contable'),
    ('TRATAMIENTO CONTABLE DE LOS IMPUESTOS VIGENTES', E'1. IVA: cálculo de alícuota y llenado de formulario\n2. Registro de compras IVA\n3. Registro de ventas IVA'),
    ('ESTADOS FINANCIEROS', E'1. Estado de resultados\n1.1. Objeto e importancia\n1.2. Ventas netas\n1.3. Costo de ventas\n1.4. Gastos de operación\n1.5. Ingresos y egresos\n2. Asientos de cierre preparatorios\n3. Balance general\n3.1. Concepto e importancia\n3.2. Estructura del balance general\n3.3. Activo\n3.4. Pasivo\n3.5. Patrimonio\n4. Asientos de cierre definitivos'),
    ('SISTEMAS Y MÉTODOS DE INVENTARIOS', E'1. Definiciones\n2. Control periódico (en base a cuentas auxiliares)\n3. Control perpetuo (en base a cuenta desdoblada)\n4. Kárdex físico valorado por promedios ponderados\n5. Métodos PEPS y UEPS'),
    ('PLANILLA DE SUELDOS', E'1. Marco normativo para la elaboración de planillas\n2. Elaboración de planilla de sueldos\n3. Elaboración de planilla de cargas sociales\n4. Elaboración de planilla tributaria'),
    ('BURÓ DE CONTABILIDAD', E'1. Aplicación práctica de obligaciones del comerciante\n2. Aplicación práctica de documentos mercantiles\n3. Aplicación práctica de llenado de formularios\n4. Aplicación práctica de libros de contabilidad\n5. Aplicación práctica de preparación de estados financieros\n6. Aplicación práctica de asientos de cierre'),
    ('CREATIVIDAD, INNOVACIÓN Y EMPRENDIMIENTO', E'1. Creatividad e innovación\n2. Emprendimiento\n2.1. Cualidades de un emprendedor\n3. Estudio de mercado\n4. Modelo de negocio\n5. Plan de negocio\n6. De la idea a la acción'),
    ('MODALIDADES DE GRADUACIÓN EN EL BACHILLERATO TÉCNICO HUMANÍSTICO', E'1. Modalidades de graduación\n1.1. Proyecto de Emprendimiento Productivo\n1.2. Proyecto de Innovación\n1.3. Práctica Laboral Comunitaria\n2. Perfil de grado'),

    -- ── 6.º ────────────────────────────────────────────────────────────────
    ('INFORMÁTICA CONTABLE', E'1. Introducción a la informática\n2. Procesador de texto: Microsoft Word\n3. Sistema de contabilidad informático para Windows: módulo contable\n4. Hoja electrónica: Excel I y II\n5. Nuevos formularios electrónicos'),
    ('INTRODUCCIÓN A LA ESTADÍSTICA', E'1. Conceptos básicos\n2. División de la estadística\n3. Población y muestra\n4. Variables y su clasificación\n5. Técnicas de recolección de datos'),
    ('ORGANIZACIÓN DE DATOS', E'1. Revisión y corrección de datos\n2. Distribución de frecuencias'),
    ('ESTADÍSTICA APLICADA: ESTADÍGRAFOS DE TENDENCIA CENTRAL Y DE POSICIÓN', E'1. Ventajas y desventajas de las variables\n2. Media aritmética\n3. Moda\n4. Mediana\n5. Media armónica\n6. Cuartiles'),
    ('INGLÉS COMERCIAL', E'1. People and jobs\n2. You and your company\n3. Vocabulary of meetings\n4. Verbs and collocations\n5. Marketing vocabulary\n6. Special vocabulary\n7. Vocabulary in context'),
    ('CONTABILIDAD INTERMEDIA MARCO NORMATIVO Y GENERALIDADES DE LA CONTABILIDAD', E'1. Disposiciones técnicas vigentes en Bolivia\n2. Normas de contabilidad vigentes\n3. Estados financieros\n3.1. Balance general (estado de situación financiera)\n3.2. Estado de resultados (estado de situación económica)\n3.3. Estado de flujo de efectivo\n3.4. Estado de evolución del patrimonio neto\n3.5. Notas a los estados financieros\n4. Actividad del proceso de contabilidad\n5. Definición de contabilidad'),
    ('ECONOMÍA APLICADA', E'1. Mecánica del mercado\n2. Elección del consumidor y la demanda\n3. Producción y utilización de insumos\n4. Maximización de las ganancias en las empresas'),
    ('SISTEMA FINANCIERO NACIONAL', E'1. Sistema bancario\n1.1. Historia de la banca\n1.2. Definición de banco\n2. Sistema no bancario\n2.1. Fondos financieros privados\n2.2. Cooperativas de ahorro y crédito\n2.3. Mutuales de ahorro y préstamo para la vivienda\n2.4. Empresas auxiliares de servicios financieros\n3. Importancia de la contabilidad en las entidades financieras'),
    ('CONSTITUCIÓN Y ORGANIZACIÓN DE UNA ENTIDAD FINANCIERA', E'1. Constitución y requisitos\n1.1. Bancos\n1.2. Fondos financieros privados\n1.3. Cooperativas\n1.4. Mutuales de ahorro y préstamo\n2. Organización\n2.1. Estructura organizativa\n3. Manual de cuentas\n3.1. Nomenclatura de cuentas\n4. Patrimonio de las entidades financieras\n4.1. Bancos\n4.2. Cooperativas\n5. Ciclo contable\n5.1. Comprobantes contables\n5.2. Registro contable\n5.3. Libro diario\n5.4. Libro mayor\n5.5. Balance de comprobación de sumas y saldos\n5.6. Ajustes de operaciones\n6. Hoja de trabajo para elaborar los estados financieros\n7. Estados financieros\n8. Aspectos impositivos para las entidades financieras'),
    ('DEFENSA DE GRADO', E'1. Ejecución de las modalidades de graduación\n2. Defensa de grado')
  ) AS v(modulo, desglose)
 WHERE c.nivel = 'BTH' AND c.area = 'Contaduría General' AND c.titulo = v.modulo
   AND c.descripcion !~ '(^|\n)\s*1\.\s+\S';
