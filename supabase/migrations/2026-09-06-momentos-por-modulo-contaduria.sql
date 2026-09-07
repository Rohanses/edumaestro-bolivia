-- Momentos del proceso formativo ATADOS A SU MÓDULO, en BTH · Contaduría General.
--
-- POR QUÉ. BTH no tiene ninguna secuencia didáctica, así que sus semanas se
-- arman con los momentos del ÁREA. Y un momento del área tiene que servir a los
-- 36 módulos de la carrera, así que habla en abstracto: «registramos las
-- operaciones del contenido de la semana». El maestro veía la misma práctica en
-- «Manual y plan de cuentas» que en «Tratamiento contable de los impuestos».
--
-- `cat_momentos_formativos.contenido_id` ya existía y estaba sin usar en todo
-- BTH. Con él, el momento nombra lo que se está viendo esa semana, engancha su
-- material y prepara el criterio con el que se va a evaluar. Los del área se
-- quedan como respaldo: si a un módulo le falta uno de los cuatro, ése se toma
-- de ahí (ver `secuenciasSinteticasSinCatalogo`).
--
-- ALCANCE: los 19 módulos del NÚCLEO CONTABLE (4° T2 y T3, 5° T2 y T3, 6° T2 y
-- T3). Los transversales —Primeros auxilios, Números reales, Inglés comercial,
-- Estadística— siguen con los del área, que para ellos son apropiados: no son
-- contenido de contaduría.
--
-- Cada momento sigue las reglas de redacción: primera persona del plural,
-- acción observable, material concreto y la etiqueta al final. La valoración
-- lleva las dos caras que pide la norma —el juicio ético y la metacognición—.
--
-- Idempotente: se identifica por (contenido_id, momento, texto).

WITH recursos AS (
  SELECT titulo, id FROM public.cat_recursos_didacticos
   WHERE nivel = 'BTH' AND area = 'Contaduría General'
),
datos AS (
  SELECT * FROM (VALUES
    -- ── 4.º · Segundo trimestre ──────────────────────────────────────────
    ('ADMINISTRACIÓN COMERCIAL', 'Práctica',
     'Visitamos un negocio del barrio y levantamos su organigrama real: quién decide, quién compra, quién vende y quién cobra. (Práctica)', NULL),
    ('ADMINISTRACIÓN COMERCIAL', 'Teoría',
     'Estudiamos las etapas de la gestión —planificar, organizar, dirigir y controlar— y las ubicamos en el negocio que visitamos. (Teoría)', NULL),
    ('ADMINISTRACIÓN COMERCIAL', 'Valoración',
     'Valoramos por qué una empresa bien organizada cuida el trabajo de su gente, y evaluamos qué aprendimos al mirar un negocio por dentro. (Valoración)', NULL),
    ('ADMINISTRACIÓN COMERCIAL', 'Producción',
     'Elaboramos el manual de funciones de una iniciativa productiva del curso, con el cargo y la responsabilidad de cada uno. (Producción)', NULL),

    ('REALIDAD ECONÓMICA EN LAS SOCIEDADES', 'Práctica',
     'Recorremos la feria de nuestra zona y anotamos qué se produce, qué se trae de fuera y a qué precio se vende. (Práctica)', NULL),
    ('REALIDAD ECONÓMICA EN LAS SOCIEDADES', 'Teoría',
     'Analizamos los sectores de la economía boliviana y ubicamos en cuál entra cada actividad que anotamos en la feria. (Teoría)', NULL),
    ('REALIDAD ECONÓMICA EN LAS SOCIEDADES', 'Valoración',
     'Dialogamos sobre el aporte de la economía comunitaria al Vivir Bien, y nos preguntamos qué aprendimos de la economía de nuestro propio barrio. (Valoración)', NULL),
    ('REALIDAD ECONÓMICA EN LAS SOCIEDADES', 'Producción',
     'Presentamos un informe con los datos de la feria: qué produce nuestra comunidad y de qué depende. (Producción)', NULL),

    -- ── 4.º · Tercer trimestre ───────────────────────────────────────────
    ('DOCUMENTOS MERCANTILES', 'Práctica',
     'Recolectamos facturas, recibos y notas de remisión de compras reales de nuestras familias y separamos las válidas de las que no lo son. (Práctica)',
     'Documentos comerciales reales: facturas, recibos y notas'),
    ('DOCUMENTOS MERCANTILES', 'Teoría',
     'Identificamos las partes de cada documento —número de autorización, fecha, NIT, importe literal— y explicamos qué prueba cada una. (Teoría)',
     'Documentos comerciales reales: facturas, recibos y notas'),
    ('DOCUMENTOS MERCANTILES', 'Valoración',
     'Reflexionamos sobre por qué exigir factura protege al comprador y sostiene lo que el Estado devuelve en salud y educación, y evaluamos qué aprendimos al revisarlas. (Valoración)', NULL),
    ('DOCUMENTOS MERCANTILES', 'Producción',
     'Armamos un archivador con los documentos clasificados por tipo y fecha, listo para respaldar un registro. (Producción)',
     'Documentos comerciales reales: facturas, recibos y notas'),

    ('DERECHO DE COMERCIO', 'Práctica',
     'Leemos el acta de constitución de una asociación o cooperativa de nuestra comunidad y ubicamos quiénes la forman y qué se comprometen a hacer. (Práctica)', NULL),
    ('DERECHO DE COMERCIO', 'Teoría',
     'Revisamos qué obligaciones impone el Código de Comercio al comerciante y qué libros lo obligan a llevar. (Teoría)', NULL),
    ('DERECHO DE COMERCIO', 'Valoración',
     'Conversamos sobre lo que protege la ley cuando un negocio cumple sus registros, y nos preguntamos qué aprendimos de las reglas del comercio. (Valoración)', NULL),
    ('DERECHO DE COMERCIO', 'Producción',
     'Redactamos el borrador de constitución de la iniciativa productiva del curso, con sus socios y su objeto. (Producción)', NULL),

    -- ── 5.º · Segundo trimestre ──────────────────────────────────────────
    ('MANUAL Y PLAN DE CUENTAS', 'Práctica',
     'Tomamos las operaciones de una semana de un negocio conocido y buscamos, en el plan de cuentas, dónde entra cada una. (Práctica)',
     'Plan y manual de cuentas'),
    ('MANUAL Y PLAN DE CUENTAS', 'Teoría',
     'Recorremos el plan de cuentas y distinguimos las reales o de balance de las nominales o de resultados; explicamos por qué el activo aumenta al debe. (Teoría)',
     'Plan y manual de cuentas'),
    ('MANUAL Y PLAN DE CUENTAS', 'Valoración',
     'Valoramos que un plan de cuentas ordenado es lo que permite a otra persona entender las cuentas de un negocio, y evaluamos qué aprendimos al clasificarlas. (Valoración)', NULL),
    ('MANUAL Y PLAN DE CUENTAS', 'Producción',
     'Elaboramos el plan y manual de cuentas de la iniciativa productiva del curso, con su nomenclatura y el uso de cada cuenta. (Producción)',
     'Plan y manual de cuentas'),

    ('REGISTRO CONTABLES', 'Práctica',
     'Registramos en el libro diario las operaciones del mes con sus documentos de respaldo a la vista, en orden cronológico. (Práctica)',
     'Libros contables: diario, mayor e inventarios'),
    ('REGISTRO CONTABLES', 'Teoría',
     'Estudiamos qué libros obliga el Código de Comercio, la diferencia entre principales y auxiliares, y las clases de asiento. (Teoría)',
     'Libros contables: diario, mayor e inventarios'),
    ('REGISTRO CONTABLES', 'Valoración',
     'Reflexionamos sobre la honestidad de anotar cada operación aunque nadie mire, que es lo que sostiene la confianza en esta profesión, y evaluamos cómo aprendimos a llevar el diario. (Valoración)', NULL),
    ('REGISTRO CONTABLES', 'Producción',
     'Entregamos el libro diario y el mayor del período, con su balance de comprobación de sumas y saldos cuadrado. (Producción)',
     'Libros contables: diario, mayor e inventarios'),

    ('AJUSTE Y REGULARIZACIÓN DE CUENTAS', 'Práctica',
     'Revisamos los registros del período y buscamos lo que quedó pendiente: gastos ya usados sin anotar, cobros por hacer, mercadería sin contar. (Práctica)',
     'Libros contables: diario, mayor e inventarios'),
    ('AJUSTE Y REGULARIZACIÓN DE CUENTAS', 'Teoría',
     'Analizamos por qué se ajusta antes de cerrar: la depreciación del activo fijo, los ingresos y gastos acumulados y diferidos, y la previsión para incobrables. (Teoría)',
     'Calculadora'),
    ('AJUSTE Y REGULARIZACIÓN DE CUENTAS', 'Valoración',
     'Analizamos las consecuencias de cerrar un período sin ajustar —un dueño creyendo que ganó lo que no ganó— y evaluamos qué aprendimos al detectar nuestros propios errores. (Valoración)', NULL),
    ('AJUSTE Y REGULARIZACIÓN DE CUENTAS', 'Producción',
     'Elaboramos la hoja de trabajo de diez columnas con todos los asientos de ajuste del período. (Producción)',
     'Planilla electrónica para registros y estados financieros'),

    ('TRATAMIENTO CONTABLE DE LOS IMPUESTOS VIGENTES', 'Práctica',
     'Separamos las facturas de compra y de venta del mes y calculamos el crédito y el débito fiscal de cada una. (Práctica)',
     'Formularios de declaración impositiva'),
    ('TRATAMIENTO CONTABLE DE LOS IMPUESTOS VIGENTES', 'Teoría',
     'Estudiamos qué grava el IVA, cómo se obtiene la alícuota y qué obligación concreta impone la normativa al contribuyente. (Teoría)',
     'Normativa tributaria vigente'),
    ('TRATAMIENTO CONTABLE DE LOS IMPUESTOS VIGENTES', 'Valoración',
     'Dialogamos sobre la responsabilidad tributaria como aporte al bien común, y nos preguntamos qué aprendimos de la normativa que revisamos. (Valoración)', NULL),
    ('TRATAMIENTO CONTABLE DE LOS IMPUESTOS VIGENTES', 'Producción',
     'Llenamos el formulario de declaración del mes con los registros de compras y ventas IVA. (Producción)',
     'Formularios de declaración impositiva'),

    -- ── 5.º · Tercer trimestre ───────────────────────────────────────────
    ('ESTADOS FINANCIEROS', 'Práctica',
     'Partimos del balance de comprobación que armamos y separamos qué cuentas van al balance general y cuáles al estado de resultados. (Práctica)',
     'Planilla electrónica para registros y estados financieros'),
    ('ESTADOS FINANCIEROS', 'Teoría',
     'Interpretamos qué dice cada estado: qué tiene y qué debe la empresa, y si el período dejó ganancia o pérdida. (Teoría)',
     'Planilla electrónica para registros y estados financieros'),
    ('ESTADOS FINANCIEROS', 'Valoración',
     'Valoramos que unos estados claros permiten a una familia decidir si su negocio se sostiene, y evaluamos qué aprendimos al leer las cifras. (Valoración)', NULL),
    ('ESTADOS FINANCIEROS', 'Producción',
     'Presentamos el balance general y el estado de resultados del ejercicio y explicamos al curso qué dicen, en lenguaje sencillo. (Producción)',
     'Planilla electrónica para registros y estados financieros'),

    ('PLANILLA DE SUELDOS', 'Práctica',
     'Tomamos el caso de un trabajador con su sueldo, sus horas extra y sus faltas, y calculamos lo que debe recibir. (Práctica)',
     'Calculadora'),
    ('PLANILLA DE SUELDOS', 'Teoría',
     'Revisamos qué descuentos son de ley y cuáles son aportes del empleador, y por qué el líquido pagable no es el sueldo básico. (Teoría)',
     'Normativa tributaria vigente'),
    ('PLANILLA DE SUELDOS', 'Valoración',
     'Conversamos sobre lo que significa para una familia que su planilla esté bien hecha y a tiempo, y evaluamos qué aprendimos al calcularla. (Valoración)', NULL),
    ('PLANILLA DE SUELDOS', 'Producción',
     'Elaboramos la planilla de sueldos del mes con sus descuentos, aportes y firmas de recepción. (Producción)',
     'Planilla electrónica para registros y estados financieros'),

    ('SISTEMAS Y MÉTODOS DE INVENTARIOS', 'Práctica',
     'Contamos físicamente la mercadería de una tienda o del kiosco del colegio y la comparamos con lo que dicen sus registros. (Práctica)', NULL),
    ('SISTEMAS Y MÉTODOS DE INVENTARIOS', 'Teoría',
     'Comparamos los métodos de valuación —PEPS y promedio ponderado— sobre las mismas compras, y vemos por qué dan resultados distintos. (Teoría)',
     'Calculadora'),
    ('SISTEMAS Y MÉTODOS DE INVENTARIOS', 'Valoración',
     'Reflexionamos sobre lo que se pierde cuando un negocio no sabe lo que tiene en depósito, y evaluamos qué aprendimos al contar y comparar. (Valoración)', NULL),
    ('SISTEMAS Y MÉTODOS DE INVENTARIOS', 'Producción',
     'Elaboramos el kardex de un producto con sus entradas, salidas y saldos valorados. (Producción)',
     'Planilla electrónica para registros y estados financieros'),

    ('BURÓ DE CONTABILIDAD', 'Práctica',
     'Atendemos, por turnos, a un compañero que trae los papeles de un negocio y le preguntamos lo que hace falta para poder registrarlo. (Práctica)', NULL),
    ('BURÓ DE CONTABILIDAD', 'Teoría',
     'Estudiamos qué servicios presta un buró contable, qué cobra por ellos y de qué responde ante el cliente y ante el Estado. (Teoría)', NULL),
    ('BURÓ DE CONTABILIDAD', 'Valoración',
     'Valoramos la reserva sobre la información económica que un cliente nos confía, y evaluamos qué aprendimos al atender a otro. (Valoración)', NULL),
    ('BURÓ DE CONTABILIDAD', 'Producción',
     'Organizamos el buró contable del curso: su cartera de servicios, sus tarifas y su archivo de clientes. (Producción)', NULL),

    ('CREATIVIDAD, INNOVACIÓN Y EMPRENDIMIENTO', 'Práctica',
     'Buscamos en nuestra comunidad una necesidad que nadie está atendiendo y la anotamos con lo que nos cuenta la gente. (Práctica)', NULL),
    ('CREATIVIDAD, INNOVACIÓN Y EMPRENDIMIENTO', 'Teoría',
     'Analizamos qué hace viable una iniciativa: a quién vende, con qué costos y con qué margen se sostiene. (Teoría)',
     'Calculadora'),
    ('CREATIVIDAD, INNOVACIÓN Y EMPRENDIMIENTO', 'Valoración',
     'Dialogamos sobre emprender resolviendo algo que la comunidad necesita, y no sólo buscando ganancia, y evaluamos qué aprendimos del ejercicio. (Valoración)', NULL),
    ('CREATIVIDAD, INNOVACIÓN Y EMPRENDIMIENTO', 'Producción',
     'Presentamos el plan de nuestra iniciativa productiva con su costeo y su punto de equilibrio. (Producción)',
     'Planilla electrónica para registros y estados financieros'),

    ('MODALIDADES DE GRADUACIÓN EN EL BACHILLERATO TÉCNICO HUMANÍSTICO', 'Práctica',
     'Revisamos trabajos de graduación de promociones anteriores y anotamos qué tienen y cómo están organizados. (Práctica)', NULL),
    ('MODALIDADES DE GRADUACIÓN EN EL BACHILLERATO TÉCNICO HUMANÍSTICO', 'Teoría',
     'Comparamos las modalidades de graduación vigentes y qué exige cada una al estudiante. (Teoría)', NULL),
    ('MODALIDADES DE GRADUACIÓN EN EL BACHILLERATO TÉCNICO HUMANÍSTICO', 'Valoración',
     'Conversamos sobre lo que significa cerrar el bachillerato con un trabajo propio, y cada quien dice qué modalidad elegiría y por qué. (Valoración)', NULL),
    ('MODALIDADES DE GRADUACIÓN EN EL BACHILLERATO TÉCNICO HUMANÍSTICO', 'Producción',
     'Redactamos el perfil de nuestro trabajo de graduación: tema, modalidad y para qué sirve. (Producción)', NULL),

    -- ── 6.º · Segundo trimestre ──────────────────────────────────────────
    ('CONTABILIDAD INTERMEDIA MARCO NORMATIVO Y GENERALIDADES DE LA CONTABILIDAD', 'Práctica',
     'Revisamos los estados de una empresa real publicados y buscamos bajo qué normas están elaborados. (Práctica)', NULL),
    ('CONTABILIDAD INTERMEDIA MARCO NORMATIVO Y GENERALIDADES DE LA CONTABILIDAD', 'Teoría',
     'Estudiamos las normas de contabilidad vigentes en el país y los principios que ordenan el registro. (Teoría)',
     'Normativa tributaria vigente'),
    ('CONTABILIDAD INTERMEDIA MARCO NORMATIVO Y GENERALIDADES DE LA CONTABILIDAD', 'Valoración',
     'Valoramos que las normas existen para que las cuentas de cualquier empresa se puedan comparar y creer, y evaluamos qué aprendimos de ellas. (Valoración)', NULL),
    ('CONTABILIDAD INTERMEDIA MARCO NORMATIVO Y GENERALIDADES DE LA CONTABILIDAD', 'Producción',
     'Elaboramos un cuadro con las normas que aplican a cada operación que registramos este año. (Producción)', NULL),

    ('ECONOMÍA APLICADA', 'Práctica',
     'Seguimos durante dos semanas el precio de cinco productos de la canasta familiar en el mercado de nuestra zona. (Práctica)', NULL),
    ('ECONOMÍA APLICADA', 'Teoría',
     'Analizamos qué mueve esos precios —oferta, demanda, temporada, transporte— y cómo se mide la inflación. (Teoría)',
     'Calculadora'),
    ('ECONOMÍA APLICADA', 'Valoración',
     'Reflexionamos sobre cómo afecta la subida de precios a las familias de nuestro barrio, y evaluamos qué aprendimos al seguirlos. (Valoración)', NULL),
    ('ECONOMÍA APLICADA', 'Producción',
     'Presentamos un informe con la variación de precios que medimos y lo que explica cada cambio. (Producción)',
     'Planilla electrónica para registros y estados financieros'),

    -- ── 6.º · Tercer trimestre ───────────────────────────────────────────
    ('SISTEMA FINANCIERO NACIONAL', 'Práctica',
     'Visitamos una entidad financiera o cooperativa de nuestra zona y averiguamos qué servicios ofrece y a quién. (Práctica)', NULL),
    ('SISTEMA FINANCIERO NACIONAL', 'Teoría',
     'Estudiamos cómo está organizado el sistema financiero boliviano y qué papel cumple la autoridad que lo supervisa. (Teoría)', NULL),
    ('SISTEMA FINANCIERO NACIONAL', 'Valoración',
     'Dialogamos sobre para qué le sirve a una familia o a un productor el acceso al crédito, y evaluamos qué aprendimos de la visita. (Valoración)', NULL),
    ('SISTEMA FINANCIERO NACIONAL', 'Producción',
     'Elaboramos un cuadro comparativo de las entidades financieras de nuestra zona, con sus servicios y sus tasas. (Producción)', NULL),

    ('CONSTITUCIÓN Y ORGANIZACIÓN DE UNA ENTIDAD FINANCIERA', 'Práctica',
     'Reconstruimos, con los datos que nos dan, cómo se formó una cooperativa de ahorro y crédito de nuestra región. (Práctica)', NULL),
    ('CONSTITUCIÓN Y ORGANIZACIÓN DE UNA ENTIDAD FINANCIERA', 'Teoría',
     'Revisamos qué requisitos y qué capital exige la normativa para constituir una entidad financiera, y cómo se organiza por dentro. (Teoría)',
     'Normativa tributaria vigente'),
    ('CONSTITUCIÓN Y ORGANIZACIÓN DE UNA ENTIDAD FINANCIERA', 'Valoración',
     'Valoramos por qué se le exige tanto a quien va a administrar el dinero de otros, y evaluamos qué aprendimos de esos requisitos. (Valoración)', NULL),
    ('CONSTITUCIÓN Y ORGANIZACIÓN DE UNA ENTIDAD FINANCIERA', 'Producción',
     'Presentamos el proyecto de constitución de una cooperativa de ahorro y crédito escolar, con su estatuto y su organigrama. (Producción)', NULL),

    ('DEFENSA DE GRADO', 'Práctica',
     'Ensayamos la defensa ante los compañeros, con el tiempo cronometrado, y anotamos lo que nos preguntan. (Práctica)', NULL),
    ('DEFENSA DE GRADO', 'Teoría',
     'Revisamos qué evalúa el tribunal y cómo se sostiene una afirmación con los datos del propio trabajo. (Teoría)', NULL),
    ('DEFENSA DE GRADO', 'Valoración',
     'Conversamos sobre lo que significa responder por un trabajo propio delante de otros, y evaluamos qué aprendimos del ensayo. (Valoración)', NULL),
    ('DEFENSA DE GRADO', 'Producción',
     'Presentamos la defensa final del trabajo de graduación ante el tribunal. (Producción)', NULL)
  ) AS v(modulo, momento, texto, recurso)
)
INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, recursos_ids)
SELECT 'BTH', 'Contaduría General', d.momento, c.id, d.texto,
       CASE WHEN r.id IS NOT NULL THEN ARRAY[r.id] ELSE NULL END
  FROM datos d
  JOIN public.cat_contenidos c
    ON c.nivel = 'BTH' AND c.area = 'Contaduría General' AND c.titulo = d.modulo
  LEFT JOIN recursos r ON r.titulo = d.recurso
 WHERE NOT EXISTS (
   SELECT 1 FROM public.cat_momentos_formativos m
    WHERE m.contenido_id = c.id AND m.momento = d.momento AND m.texto = d.texto
 );
