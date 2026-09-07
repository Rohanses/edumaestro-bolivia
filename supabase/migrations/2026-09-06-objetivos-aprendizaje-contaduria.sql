-- Objetivos de APRENDIZAJE de BTH · Contaduría General.
--
-- Los nueve eran una plantilla con tres huecos —el verbo del trimestre, la lista
-- de módulos y el propósito del año— y tres problemas:
--
-- 1. EL «MEDIANTE» ERA SIEMPRE EL MISMO: «mediante el registro de operaciones
--    reales y el manejo de documentos del comercio», también en 5.º T1 (Números
--    reales, Proporcionalidad, Ecuaciones) y en 6.º T1 (Informática contable,
--    Estadística). Decir que se aprende estadística manejando documentos del
--    comercio no es impreciso: es falso, y va en un documento que se firma.
--
-- 2. EL VALOR ERA SIEMPRE «LA HONESTIDAD», incluso en 4.º T1, cuyo contenido es
--    seguridad ocupacional, primeros auxilios y derecho laboral: ahí lo que se
--    juega es el cuidado de la vida, no el manejo de plata.
--
-- 3. SE PISABAN CON EL OBJETIVO HOLÍSTICO. Los dos salen en el mismo documento,
--    y tras reescribir los holísticos (migración de limpieza) ambos empezaban
--    por «Asumimos la honestidad en el manejo de recursos…». Se reparte el
--    trabajo: el HOLÍSTICO lleva el valor y el para qué comunitario —las cuatro
--    dimensiones—; el de APRENDIZAJE lleva la capacidad técnica que se adquiere
--    y con qué se adquiere.
--
-- Además se añade una SEGUNDA VARIANTE por contexto, como tienen Primaria,
-- Secundaria e Inicial: `fetchObjetivosAprendizaje` ordena por variante y el
-- maestro elige. BTH y CEA eran los únicos con una sola.
--
-- Se quita «entre otros del trimestre», que era relleno y no aparece en ninguna
-- otra área del catálogo.

-- ── Variante 1: reescritura de las nueve que ya existen ──────────────────────
UPDATE public.cat_objetivos_aprendizaje o SET texto = v.texto
  FROM (VALUES
    ('4°', 1, 'Reconocemos los riesgos del puesto de trabajo y los derechos que la ley laboral reconoce, aplicando las normas de seguridad ocupacional y las maniobras básicas de primeros auxilios en las prácticas del taller, para desempeñarnos con cuidado propio y ajeno desde el primer día del oficio.'),
    ('4°', 2, 'Describimos cómo se organiza y administra una actividad comercial y qué lugar ocupa en la economía de nuestra región, analizando negocios reales de nuestro entorno, para comprender el terreno en el que trabaja quien lleva sus cuentas.'),
    ('4°', 3, 'Identificamos los documentos mercantiles que respaldan cada transacción y las obligaciones que el Código de Comercio impone al comerciante, clasificando facturas, recibos y notas de compras reales, para respaldar documentalmente toda operación que registremos.'),
    ('5°', 1, 'Resolvemos operaciones con números reales, proporciones y expresiones algebraicas, aplicándolas a la ecuación fundamental del balance y a los primeros registros de un emprendimiento, para sostener con cálculo exacto toda la contabilidad que viene después.'),
    ('5°', 2, 'Registramos las operaciones de un emprendimiento en los libros que obliga la ley, aplicando el plan y manual de cuentas, los asientos de ajuste y el tratamiento de los impuestos vigentes, para entregar cuentas ordenadas y respaldadas al cierre del período.'),
    ('5°', 3, 'Elaboramos e interpretamos los estados financieros, el kardex de inventarios y la planilla de sueldos, atendiendo casos reales en el buró contable del curso, para informar a un emprendimiento de su situación con datos que pueda entender y usar.'),
    ('6°', 1, 'Procesamos información contable y estadística con herramientas informáticas, organizando datos económicos de nuestro contexto en tablas y estadígrafos de tendencia central, para presentar información que se lea rápido y se pueda comprobar.'),
    ('6°', 2, 'Explicamos el marco normativo que rige la contabilidad y los factores que mueven los precios de la canasta familiar, siguiendo la variación de precios en el mercado de nuestra zona, para leer la realidad económica detrás de las cifras que registramos.'),
    ('6°', 3, 'Analizamos cómo se organiza el sistema financiero nacional y qué exige constituir una entidad que administra dinero ajeno, proyectando una cooperativa de ahorro escolar y defendiendo nuestro trabajo de grado, para egresar en condiciones de aportar como técnicos a la producción del país.')
  ) AS v(grado, trimestre, texto)
 WHERE o.nivel = 'BTH' AND o.area = 'Contaduría General'
   AND o.grado = v.grado AND o.trimestre = v.trimestre AND o.variante = 1;

-- ── Variante 2: la alternativa que el maestro puede elegir ───────────────────
--
-- Misma capacidad y mismo contenido, otra entrada: donde la primera parte de la
-- norma, ésta parte del caso concreto. No es un adorno: el maestro de un curso
-- con taller propio no plantea lo mismo que el de un curso que sólo tiene aula.
INSERT INTO public.cat_objetivos_aprendizaje (nivel, area, grado, trimestre, variante, texto)
SELECT 'BTH', 'Contaduría General', v.grado, v.trimestre, 2, v.texto
  FROM (VALUES
    ('4°', 1, 'Aplicamos las medidas de seguridad, higiene y primeros auxilios que corresponden a un ambiente de trabajo administrativo, revisando los riesgos reales de nuestro taller y de los negocios que visitamos, para prevenir el accidente antes de que ocurra.'),
    ('4°', 2, 'Analizamos la organización interna de un negocio de nuestra comunidad —quién decide, quién compra, quién cobra— levantando su organigrama y sus funciones, para ubicar dónde entra el trabajo contable dentro de una empresa.'),
    ('4°', 3, 'Verificamos la validez de facturas, recibos y notas de remisión reales, contrastándolas con lo que exige la normativa, para reconocer de un vistazo cuándo un documento respalda una operación y cuándo no.'),
    ('5°', 1, 'Aplicamos el cálculo proporcional y algebraico a situaciones de compra, venta y crédito de un emprendimiento, comprobando en cada caso que la ecuación del balance se mantiene en equilibrio, para no arrastrar errores al libro diario.'),
    ('5°', 2, 'Llevamos la contabilidad completa de una iniciativa productiva del curso durante el trimestre, desde el plan de cuentas hasta el balance de comprobación cuadrado, para probar en un caso propio todo el ciclo del registro.'),
    ('5°', 3, 'Cerramos el ejercicio de la iniciativa productiva del curso con sus estados financieros, su inventario valorado y su planilla, presentándolos al curso en lenguaje sencillo, para rendir cuentas de un período completo.'),
    ('6°', 1, 'Elaboramos los registros y reportes del período en planilla electrónica, comparando el resultado con el mismo trabajo hecho a mano, para medir qué gana y qué exige el manejo informático de la contabilidad.'),
    ('6°', 2, 'Comparamos los estados financieros de una empresa real con la norma que los rige, identificando qué principio sostiene cada partida, para fundamentar nuestras decisiones de registro en algo más que la costumbre.'),
    ('6°', 3, 'Constituimos en el curso una cooperativa de ahorro escolar con su estatuto, su organigrama y sus registros, sosteniendo el proyecto ante el tribunal, para cerrar el bachillerato con un trabajo que pueda funcionar fuera del aula.')
  ) AS v(grado, trimestre, texto)
 WHERE NOT EXISTS (
   SELECT 1 FROM public.cat_objetivos_aprendizaje x
    WHERE x.nivel = 'BTH' AND x.area = 'Contaduría General'
      AND x.grado = v.grado AND x.trimestre = v.trimestre AND x.variante = 2
 );
