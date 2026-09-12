-- Mecánica Automotriz · Paso 4 · objetivo holístico y de aprendizaje
-- Receta: docs/RUTA-CARRERA-BTH.md
--
-- LOS DOS SALEN EN EL MISMO DOCUMENTO, así que no pueden decir lo mismo. Lo que
-- había era peor que impreciso:
--
--  · Los NUEVE holísticos eran la misma plantilla con el título del módulo
--    pegado en mayúsculas («…comprendiendo METROLOGÍA AUTOMOTRIZ I, aplicando
--    estos saberes en actividades prácticas, productivas y contextualizadas…»).
--    El valor era siempre «responsabilidad, respeto y complementariedad», nunca
--    el del contenido, y la práctica no nombraba ninguna práctica.
--
--  · Los NUEVE de aprendizaje empezaban por un VALOR —«Asumimos la
--    responsabilidad con la seguridad de quienes conducen»—, que es lo que le
--    toca al holístico, y remataban con el mismo «mediante el trabajo en el
--    taller con la herramienta y el equipo de protección» en los nueve. En
--    Dibujo Técnico y en Matemática Automotriz eso no es vago: es FALSO, y va
--    en un documento que la maestra firma y entrega a su dirección.
--
-- Reparto: el HOLÍSTICO lleva el valor, el saber, la práctica y el para qué
-- comunitario; el de APRENDIZAJE, la capacidad técnica, con qué contenido, con
-- qué se practica y para qué del oficio. El valor es el del contenido de cada
-- trimestre, y el «mediante» es el de ese trimestre y no el de la carrera.

-- ── Objetivo holístico (uno por grado y trimestre) ──────────────────────────
update cat_objetivos_holisticos o set texto = v.texto,
       notas = 'Redactado por trimestre 2026-09-12 (antes: plantilla única de la carrera)'
  from (values
 ('4°', 1::smallint, 'Asumimos el cuidado de la vida propia y ajena como primer deber del taller, conociendo las normas de seguridad y salud ocupacional, los primeros auxilios, las herramientas y los equipos auxiliares del taller mecánico, mediante el reconocimiento del taller, su señalización y el manejo de sus residuos, para que aprender este oficio no se pague con la salud de quien lo ejerce ni con el agua de nuestra comunidad.'),
 ('4°', 2::smallint, 'Fortalecemos la responsabilidad por el trabajo bien hecho y la protección mutua, comprendiendo la soldadura eléctrica y oxiacetilénica junto con el lenguaje normalizado del dibujo técnico, mediante la ejecución de uniones soldadas y el trazado de láminas acotadas, para que lo que unimos y lo que dibujamos sostenga con seguridad el trabajo de otras manos.'),
 ('4°', 3::smallint, 'Practicamos la honestidad al medir y al informar, identificando los sistemas de unidades y los instrumentos de medición del taller, mediante la medición repetida de piezas reales y la comparación de resultados entre compañeros, para que el dato que entregamos al cliente sea el que realmente da la pieza.'),
 ('5°', 1::smallint, 'Cultivamos el rigor y la paciencia que exige el trabajo fino, comprendiendo el micrómetro y los instrumentos de carátula junto con los sistemas de distribución, lubricación, refrigeración, alimentación y encendido del motor, mediante el desarme, la medición y el diagnóstico de motores del taller, para devolver a la comunidad vehículos que funcionan y no regresan con la misma falla.'),
 ('5°', 2::smallint, 'Asumimos el método y el orden como una forma de cuidado, comprendiendo los fundamentos de la electricidad del automóvil y los cálculos propios del motor, mediante la medición de circuitos con el multímetro y el cálculo de cilindrada y consumo sobre vehículos reales, para que una reparación eléctrica no termine en un incendio ni un cálculo apresurado en un gasto que la familia no puede cubrir.'),
 ('5°', 3::smallint, 'Fortalecemos el cuidado del ambiente y la iniciativa emprendedora, comprendiendo la mecánica de fluidos, el calor, el petróleo y los plásticos del automóvil junto con las modalidades de graduación, mediante ensayos con la prensa hidráulica, mediciones de temperatura y la formulación de una idea de negocio, para que nuestro oficio genere ingresos sin dejar su huella en el suelo y el agua del lugar donde vivimos.'),
 ('6°', 1::smallint, 'Asumimos la responsabilidad por la vida de quien conduce, comprendiendo el desgaste y la reparación del motor junto con los sistemas de dirección, frenos y suspensión, mediante la medición de compresión, la verificación de culatas y el mantenimiento del tren rodante, para que ningún vehículo salga de nuestras manos con una falla que ponga en riesgo a una familia.'),
 ('6°', 2::smallint, 'Practicamos la honradez en el diagnóstico y el orgullo por el trabajo terminado, comprendiendo el acabado de carrocería junto con los circuitos de alumbrado y el diagnóstico electrónico, mediante el pintado de piezas y la lectura de códigos de falla con el escáner, para que el cliente reciba lo que pagó y nuestros caminos tengan vehículos que se dejan ver de noche.'),
 ('6°', 3::smallint, 'Fortalecemos el compromiso con la comunidad y el uso responsable de los recursos del país, comprendiendo la inyección electrónica, el gas natural vehicular y el motor diésel, mediante la comprobación de los sistemas de alimentación y control y la verificación de equipos de GNV, para acompañar el transporte de nuestra región con un servicio técnico competente y honesto al cerrar el bachillerato.')
  ) as v(grado, trimestre, texto)
 where o.nivel = 'BTH' and o.area = 'Mecánica Automotriz'
   and o.grado = v.grado and o.trimestre = v.trimestre;

-- ── Objetivo de aprendizaje · variante 1 (entra por la norma) ───────────────
update cat_objetivos_aprendizaje o set texto = v.texto,
       notas = 'Redactado por trimestre 2026-09-12 (antes: el mismo «mediante» en los nueve)'
  from (values
 ('4°', 1::smallint, 'Reconocemos y operamos con seguridad las herramientas y los equipos auxiliares del taller, estudiando las normas de seguridad ocupacional, los primeros auxilios y las propiedades de los materiales, mediante el recorrido y la señalización del taller y el uso guiado del taladro y el esmeril, para iniciar el oficio sin exponernos ni exponer a los demás.'),
 ('4°', 2::smallint, 'Ejecutamos uniones soldadas y representamos piezas en dibujo normalizado, estudiando los electrodos, las clases de llama y las reglas de proyección y acotado, mediante cordones de soldadura en distintas posiciones y láminas dibujadas a escala, para responder a un plano y entregar una unión confiable.'),
 ('4°', 3::smallint, 'Medimos con calibrador, micrómetro y reloj comparador, estudiando los sistemas de unidades, la precisión y el error de medición, mediante ejercicios de medición sobre piezas del taller y su verificación cruzada entre compañeros, para sostener un diagnóstico con medidas y no con suposiciones.'),
 ('5°', 1::smallint, 'Diagnosticamos los sistemas del motor a gasolina, estudiando su función, sus componentes y sus fallas más frecuentes, mediante el desarme de un motor didáctico, la medición con micrómetro y la comprobación de cada sistema, para localizar la causa de una falla antes de cambiar piezas.'),
 ('5°', 2::smallint, 'Comprobamos los sistemas de arranque, carga y encendido del automóvil, estudiando la Ley de Ohm, las magnitudes eléctricas y los circuitos, mediante mediciones de voltaje, amperaje y resistencia con el multímetro, para hallar la falla eléctrica siguiendo el circuito y no por tanteo.'),
 ('5°', 3::smallint, 'Explicamos el comportamiento físico y químico de los fluidos, el calor y los combustibles del automóvil, estudiando la hidrostática, la calorimetría, la termometría y la química del petróleo, mediante ensayos con la prensa hidráulica y mediciones de temperatura en el motor, para fundamentar técnicamente lo que ocurre dentro de un motor.'),
 ('6°', 1::smallint, 'Reparamos y verificamos el motor y los sistemas de seguridad del vehículo, estudiando el desgaste, las tolerancias de la culata y el mantenimiento de dirección, frenos y suspensión, mediante la medición de compresión, el armado con torque y la reposición de pastillas y zapatas, para entregar un vehículo que frena, dirige y suspende como indica el fabricante.'),
 ('6°', 2::smallint, 'Realizamos el acabado de carrocería y la reparación de los circuitos de alumbrado, estudiando los tipos de pintura, los circuitos en serie y en paralelo y el uso del escáner, mediante el pintado con pistola y la comprobación de circuitos con el multímetro, para devolver el vehículo con su presentación y sus luces en regla.'),
 ('6°', 3::smallint, 'Comprobamos los sistemas de inyección a gasolina y de gas natural vehicular y el funcionamiento del motor diésel, estudiando sus componentes, su control electrónico y sus ciclos de trabajo, mediante la medición de presiones y de señales de sensores con escáner y multímetro, para atender los vehículos que hoy circulan en nuestra región.')
  ) as v(grado, trimestre, texto)
 where o.nivel = 'BTH' and o.area = 'Mecánica Automotriz'
   and o.grado = v.grado and o.trimestre = v.trimestre and o.variante = 1;

-- ── Objetivo de aprendizaje · variante 2 (entra por el caso concreto) ───────
-- BTH y CEA tenían una sola variante por contexto; Primaria, Secundaria e
-- Inicial tienen dos. Contaduría ya quedó con dos, y ésta es la segunda de aquí.
insert into cat_objetivos_aprendizaje (nivel, area, grado, trimestre, variante, texto, notas)
select 'BTH', 'Mecánica Automotriz', v.grado, v.trimestre, 2, v.texto,
       'Segunda variante 2026-09-12 (entra por el caso concreto)'
  from (values
 ('4°', 1::smallint, 'Preparamos el taller para trabajar sin riesgo, identificando sus áreas, su señalización, su botiquín y el destino de sus residuos, mediante la elaboración del mapa de riesgos y del punto de acopio de aceites, para que el taller del colegio funcione con las condiciones de un taller de verdad.'),
 ('4°', 2::smallint, 'Interpretamos y producimos el plano de una pieza del taller y la reproducimos soldando, mediante el acotado de la pieza real y la ejecución de sus uniones en ángulo y a tope, para que el trabajo pueda repetirlo cualquier compañero del curso a partir del plano.'),
 ('4°', 3::smallint, 'Determinamos si una pieza está dentro de tolerancia, comparando nuestras mediciones con las especificaciones del fabricante, mediante el uso del vernier y del calibrador de láminas sobre conjuntos mecánicos, para decidir con criterio técnico si una pieza sirve, se rectifica o se cambia.'),
 ('5°', 1::smallint, 'Realizamos el mantenimiento preventivo de un motor, verificando su distribución, su lubricación y su refrigeración, mediante el cambio de aceite y filtros y la sincronización con las marcas del fabricante, para alargar la vida de los motores que sostienen el transporte de nuestra zona.'),
 ('5°', 2::smallint, 'Calculamos las magnitudes que definen el trabajo del motor, aplicando la regla de tres, el cálculo de volúmenes y el de consumo de combustible, mediante mediciones tomadas de motores y recorridos reales, para informar al cliente con datos verificables y no con estimaciones.'),
 ('5°', 3::smallint, 'Formulamos una idea de emprendimiento a partir de nuestro oficio, reconociendo las modalidades de graduación y los pasos de un plan de negocio, mediante el estudio del mercado de talleres de nuestra zona, para llegar a sexto con un proyecto propio y no con un trámite de último momento.'),
 ('6°', 1::smallint, 'Diagnosticamos el estado real de un motor y de su tren rodante, comparando cada medida con la especificación del manual, mediante la prueba de compresión, la verificación de la culata y la prueba de rebote de la suspensión, para decidir entre reparar y reemplazar con criterio y no por costumbre.'),
 ('6°', 2::smallint, 'Interpretamos los códigos de falla del automóvil y los verificamos sobre el vehículo, reconociendo la función y también los límites del escáner, mediante la lectura de códigos y su comprobación en el circuito correspondiente, para no cambiar piezas que están buenas.'),
 ('6°', 3::smallint, 'Sostenemos técnicamente nuestro trabajo de graduación, integrando lo aprendido sobre inyección, gas natural vehicular y motores diésel, mediante la ejecución y la defensa de la modalidad elegida, para salir del colegio con un trabajo propio que respalde nuestro ingreso al oficio.')
  ) as v(grado, trimestre, texto)
 where not exists (
   select 1 from cat_objetivos_aprendizaje x
    where x.nivel = 'BTH' and x.area = 'Mecánica Automotriz'
      and x.grado = v.grado and x.trimestre = v.trimestre and x.variante = 2);

-- ── Recursos duplicados (Paso 3c) ───────────────────────────────────────────
-- El mismo material escrito dos veces acababa en semanas distintas del mismo
-- PDC, porque los materiales del área se REPARTEN entre las semanas y se suman
-- a los que engancha cada momento. Se borran sólo los que no referencia ningún
-- momento: comprobado, los dos quedaron en cero usos.
delete from cat_recursos_didacticos r
 where r.nivel = 'BTH' and r.area = 'Mecánica Automotriz'
   and r.titulo in ('Instrumentos de medición: calibrador y micrómetro',
                    'Manual de taller del fabricante')
   and not exists (select 1 from cat_momentos_formativos m
                    where m.recursos_ids @> array[r.id]);
