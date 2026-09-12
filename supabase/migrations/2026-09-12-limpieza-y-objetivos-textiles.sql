-- Textiles y Confecciones · Pasos 3 y 4 · limpieza y objetivos
-- Receta: docs/RUTA-CARRERA-BTH.md
--
-- Los mismos dos defectos que tenía Mecánica Automotriz, y por la misma razón:
-- se generaron con la misma plantilla para las 37 carreras.

-- ── Paso 3a · Momentos repetidos del área ───────────────────────────────────
-- 6 filas por momento y sólo 3 textos distintos en Práctica, Teoría y
-- Producción. Se conserva la más antigua (`min(ctid)`). Siguen haciendo falta:
-- son el respaldo de Creatividad, Modalidades de graduación y Defensa de grado.
delete from cat_momentos_formativos m
 where m.nivel = 'BTH' and m.area = 'Textiles y Confecciones'
   and m.contenido_id is null
   and m.ctid <> (select min(m2.ctid) from cat_momentos_formativos m2
                   where m2.nivel = m.nivel and m2.area = m.area
                     and m2.contenido_id is null
                     and m2.momento = m.momento and m2.texto = m.texto);

-- ── Paso 3b · La etiqueta del momento ───────────────────────────────────────
update cat_momentos_formativos
   set texto = texto || case when texto ~ '\.\s*$' then '' else '.' end
               || ' (' || momento || ')'
 where nivel = 'BTH' and area = 'Textiles y Confecciones'
   and texto !~ '\((Práctica|Teoría|Valoración|Producción)\)\s*\.?\s*$';

-- ── Paso 4 · Objetivo holístico ─────────────────────────────────────────────
-- Eran la misma plantilla de la carrera con el título del módulo pegado en
-- mayúsculas y el valor siempre igual («responsabilidad, respeto y
-- complementariedad»), dijera lo que dijera el contenido del trimestre.
update cat_objetivos_holisticos o set texto = v.texto,
       notas = 'Redactado por trimestre 2026-09-12 (antes: plantilla única de la carrera)'
  from (values
 ('4°', 1::smallint, 'Asumimos el cuidado de la vida y del ambiente como primer deber del taller, conociendo las normas de seguridad y salud ocupacional, los primeros auxilios, los derechos que la ley reconoce a toda trabajadora y la gestión ambiental del rubro textil, mediante la revisión del taller, su señalización y el manejo de sus residuos, para que la confección no cueste la salud de quien cose ni el agua de nuestra comunidad.'),
 ('4°', 2::smallint, 'Fortalecemos la responsabilidad por lo que es de todas y todos, comprendiendo las máquinas, herramientas y procesos de la industria textil junto con su vocabulario técnico en inglés, mediante el reconocimiento, el enhebrado y la regulación de las máquinas del taller, para cuidar los equipos con los que aprende todo el curso y poder leer el manual de cualquiera de ellos.'),
 ('4°', 3::smallint, 'Practicamos el respeto por los saberes textiles de nuestros pueblos y el gusto por el trabajo terminado, identificando las técnicas de costura y el tejido de prendas propias, mediante la confección de ropa de cama y el tejido de chalinas, guantes y ponchos, para entregar a nuestras familias piezas útiles y bien hechas con nuestras propias manos.'),
 ('5°', 1::smallint, 'Cultivamos la honradez al poner precio a nuestro trabajo, comprendiendo el proceso de la hilatura, la clasificación de telares y tejidos y el cálculo de costos de producción, mediante el análisis de muestras y el cálculo del costo real de una prenda, para cobrar lo justo sin regalar el trabajo propio ni encarecerlo a la familia que compra.'),
 ('5°', 2::smallint, 'Fortalecemos la creatividad con responsabilidad técnica, comprendiendo el mantenimiento de las máquinas de confección, las herramientas de ofimática y el diseño de modas con software textil, mediante la calibración de las máquinas, el diseño de figurines y la digitalización de patrones, para producir prendas propias con un taller que no se detiene.'),
 ('5°', 3::smallint, 'Asumimos el rigor y la iniciativa emprendedora, comprendiendo las técnicas de laboratorio y el análisis de fibras junto con las modalidades de graduación, mediante las pruebas de identificación de fibras y la formulación de una idea de negocio, para saber qué fibra tenemos realmente en las manos y proyectar con ella un emprendimiento propio.'),
 ('6°', 1::smallint, 'Asumimos el cuidado del agua y el manejo responsable de los productos químicos, comprendiendo el pre tratamiento del algodón y de la lana y las variables que lo controlan, mediante el descruce, el blanqueo y el lavado de fibras con registro de temperatura, tiempo y pH, para que lo que sale del taller no llegue como daño a las familias que viven río abajo.'),
 ('6°', 2::smallint, 'Fortalecemos el servicio a la comunidad y el respeto por los cuerpos reales de nuestra gente, comprendiendo el patronaje escalonado, el software textil y el proceso completo de confección a medida, mediante la toma de medidas, el escalado de patrones y el control de calidad de la prenda, para vestir a nuestra gente tal como es y no según un molde ajeno.'),
 ('6°', 3::smallint, 'Consolidamos la identidad cultural y la responsabilidad por lo que entregamos, comprendiendo los tipos de punto, las guardas y la elaboración de prendas tejidas de nuestro contexto, mediante el tejido de muestras y el armado de una prenda completa, para cerrar el bachillerato con un oficio que sostiene y comunica lo que somos.')
  ) as v(grado, trimestre, texto)
 where o.nivel = 'BTH' and o.area = 'Textiles y Confecciones'
   and o.grado = v.grado and o.trimestre = v.trimestre;

-- ── Paso 4 · Objetivo de aprendizaje · variante 1 ───────────────────────────
-- Empezaban por un VALOR —«Asumimos el respeto por los saberes textiles…»—, que
-- es lo que le toca al holístico, y repetían el mismo «mediante» en los nueve.
update cat_objetivos_aprendizaje o set texto = v.texto,
       notas = 'Redactado por trimestre 2026-09-12 (antes: empezaba por el valor del holístico)'
  from (values
 ('4°', 1::smallint, 'Reconocemos y aplicamos las condiciones de seguridad del taller textil, estudiando la norma ISO 45001, los primeros auxilios, la Ley General del Trabajo y la gestión ambiental ISO 14001, mediante la revisión y señalización del taller y la clasificación de sus residuos, para trabajar en confección sin exponernos ni exponer a los demás.'),
 ('4°', 2::smallint, 'Operamos las máquinas industriales de confección, estudiando sus tipos, su nomenclatura, su enhebrado y su vocabulario técnico en inglés, mediante el enhebrado y la regulación de la recta, la overlock, la collareta y la ojaladora sobre muestras, para dejar una costura pareja en cualquiera de las máquinas del taller.'),
 ('4°', 3::smallint, 'Confeccionamos prendas y ropa de cama básicas, estudiando las técnicas de costura y el tejido de chalinas, guantes y ponchos, mediante el trazo, el corte y la confección de almohadas, cortinas, fundas y sábanas, para entregar productos terminados con su ficha de medidas y consumo.'),
 ('5°', 1::smallint, 'Calculamos el costo real de una prenda, estudiando el proceso de hilatura, la clasificación de telares y tejidos y la determinación de costos y punto de equilibrio, mediante el análisis de muestras y el cálculo del costo unitario en hojas de cálculo, para fijar precios que sostengan el taller.'),
 ('5°', 2::smallint, 'Mantenemos las máquinas y diseñamos prendas con apoyo digital, estudiando la calibración, las causas de fallas, el diseño de moda y el software textil, mediante la calibración de las máquinas del taller y la digitalización de un diseño propio, para producir sin paradas y con patrones que no se pierden.'),
 ('5°', 3::smallint, 'Identificamos fibras mediante análisis de laboratorio, estudiando las técnicas de laboratorio, el pipeteo, la clasificación de fibras y el análisis de combustión, mediante pruebas sobre muestras reales con registro de sus resultados, para saber con certeza qué fibra estamos comprando y vendiendo.'),
 ('6°', 1::smallint, 'Ejecutamos el pre tratamiento de fibras celulósicas y proteicas, estudiando sus procesos, sus productos auxiliares y sus variables de control, mediante el descruce, el blanqueo y el lavado con registro de temperatura, tiempo y pH, para dejar la tela lista para teñir con un resultado que se pueda repetir.'),
 ('6°', 2::smallint, 'Confeccionamos prendas a medida, estudiando el patronaje escalonado, la transformación de patrones y el proceso de armado y acabado, mediante la toma de medidas reales, el escalado en software y el control de calidad de la prenda, para entregar ropa que calce a la persona que la encargó.'),
 ('6°', 3::smallint, 'Elaboramos prendas en tejido de punto, estudiando los tipos de punto, las guardas, los cuellos y las sisas, mediante el tejido de muestras siguiendo su gráfico y el armado de una prenda completa, para salir del bachillerato con un producto propio que se pueda vender.')
  ) as v(grado, trimestre, texto)
 where o.nivel = 'BTH' and o.area = 'Textiles y Confecciones'
   and o.grado = v.grado and o.trimestre = v.trimestre and o.variante = 1;

-- ── Paso 4 · Objetivo de aprendizaje · variante 2 ───────────────────────────
insert into cat_objetivos_aprendizaje (nivel, area, grado, trimestre, variante, texto, notas)
select 'BTH', 'Textiles y Confecciones', v.grado, v.trimestre, 2, v.texto,
       'Segunda variante 2026-09-12 (entra por el caso concreto)'
  from (values
 ('4°', 1::smallint, 'Preparamos el taller de confección para trabajar sin riesgo, identificando sus riesgos, su señalización, su botiquín y el destino de sus retazos y residuos, mediante la elaboración del mapa de riesgos y del punto de acopio, para que el taller del colegio funcione con las condiciones de un taller de verdad.'),
 ('4°', 2::smallint, 'Dejamos las máquinas del taller listas para producir, reconociendo sus partes, su enhebrado y su regulación, mediante la calibración de la tensión de hilos en tres telas distintas, para que la siguiente promoción reciba un taller que funciona.'),
 ('4°', 3::smallint, 'Tejemos y confeccionamos un encargo real para una familia de la comunidad, aplicando las técnicas de costura y de tejido aprendidas, mediante la toma de medidas y la elaboración de la prenda o del juego completo, para responder a un pedido concreto y no a un ejercicio.'),
 ('5°', 1::smallint, 'Cotizamos una producción de prendas para un pedido real, aplicando la proporcionalidad, el costo unitario y el punto de equilibrio, mediante una planilla de cálculo con los precios vigentes en nuestro mercado, para responder a un cliente con un número que se sostiene.'),
 ('5°', 2::smallint, 'Digitalizamos y escalamos un diseño propio, aplicando el diseño de moda y los programas de patronaje y bordado, mediante el figurín, la carta de color y el archivo del patrón, para conservar el modelo y poder repetirlo cuantas veces haga falta.'),
 ('5°', 3::smallint, 'Verificamos la composición real de las telas que se venden en nuestro mercado, aplicando el análisis de combustión y el análisis cualitativo, mediante pruebas sobre muestras compradas en el comercio local, para reconocer cuándo una etiqueta no dice la verdad.'),
 ('6°', 1::smallint, 'Controlamos un proceso completo de pre tratamiento con su planilla de variables, aplicando los cálculos del baño y el registro de temperatura, tiempo y pH, mediante el tratamiento de una partida de tela del taller, para obtener el mismo resultado cada vez que se repita el proceso.'),
 ('6°', 2::smallint, 'Atendemos un encargo de confección a medida de principio a fin, aplicando la toma de medidas, el escalado del patrón, el corte, el armado y el acabado, mediante la entrega de la prenda con su control de calidad firmado, para responder ante el cliente por nuestro propio trabajo.'),
 ('6°', 3::smallint, 'Sostenemos técnicamente nuestro trabajo de graduación, integrando el tejido de punto, las guardas de nuestra región y la elaboración de prendas de contexto, mediante la ejecución y la defensa de la modalidad elegida, para salir del colegio con un producto propio que respalde nuestro ingreso al oficio.')
  ) as v(grado, trimestre, texto)
 where not exists (
   select 1 from cat_objetivos_aprendizaje x
    where x.nivel = 'BTH' and x.area = 'Textiles y Confecciones'
      and x.grado = v.grado and x.trimestre = v.trimestre and x.variante = 2);
