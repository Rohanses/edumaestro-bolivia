-- Transformación de Alimentos · Pasos 3 y 4 · limpieza y objetivos
-- Receta: docs/RUTA-CARRERA-BTH.md
--
-- Los mismos defectos de plantilla que Mecánica Automotriz y Textiles: las 37
-- carreras se generaron con el mismo molde.

-- ── Paso 3a · Momentos repetidos del área ───────────────────────────────────
delete from cat_momentos_formativos m
 where m.nivel = 'BTH' and m.area = 'Transformación de Alimentos'
   and m.contenido_id is null
   and m.ctid <> (select min(m2.ctid) from cat_momentos_formativos m2
                   where m2.nivel = m.nivel and m2.area = m.area
                     and m2.contenido_id is null
                     and m2.momento = m.momento and m2.texto = m.texto);

-- ── Paso 3b · La etiqueta del momento ───────────────────────────────────────
update cat_momentos_formativos
   set texto = texto || case when texto ~ '\.\s*$' then '' else '.' end
               || ' (' || momento || ')'
 where nivel = 'BTH' and area = 'Transformación de Alimentos'
   and texto !~ '\((Práctica|Teoría|Valoración|Producción)\)\s*\.?\s*$';

-- ── Paso 4 · Objetivo holístico ─────────────────────────────────────────────
update cat_objetivos_holisticos o set texto = v.texto,
       notas = 'Redactado por trimestre 2026-09-12 (antes: plantilla única de la carrera)'
  from (values
 ('4°', 1::smallint, 'Asumimos el cuidado de la vida y del ambiente como primer deber de la planta de alimentos, conociendo las normas de seguridad y salud ocupacional, los primeros auxilios, los derechos que la ley reconoce a toda trabajadora y la gestión ambiental del rubro, mediante la revisión y señalización del taller y la clasificación de sus residuos, para que producir alimentos no cueste la salud de quien los elabora ni el agua de nuestra comunidad.'),
 ('4°', 2::smallint, 'Fortalecemos la responsabilidad con quien va a comer lo que producimos, comprendiendo las operaciones unitarias, el balance de materia, los equipos de la planta, las Buenas Prácticas de Manufactura y el sistema HACCP, mediante el control de los puntos críticos y el registro de cada etapa del proceso, para que ningún alimento salga de nuestro taller sin garantía de ser inocuo.'),
 ('4°', 3::smallint, 'Practicamos la honestidad al informar un resultado, identificando la inocuidad alimentaria y los análisis bromatológicos y microbiológicos que la comprueban, mediante el análisis sensorial, fisicoquímico y microbiológico de muestras reales, para que el dato que respalda un alimento sea el que arrojó el análisis y no el que convenía.'),
 ('5°', 1::smallint, 'Cultivamos la exactitud y la justicia al poner precio, comprendiendo la matemática y la física aplicadas, los costos de producción, las disoluciones y las operaciones unitarias, mediante el cálculo de formulaciones, mermas y costos de elaboraciones del taller, para cobrar lo justo sin regalar nuestro trabajo ni encarecer el alimento a la familia que lo compra.'),
 ('5°', 2::smallint, 'Fortalecemos el aprecio por los cereales de nuestra tierra y el cuidado de los equipos comunes, comprendiendo la industria de cereales, la obtención de harina, los productos horneados y el vocabulario técnico en inglés de la maquinaria, mediante la molienda del grano de la región y la elaboración de pan, pastas y galletas, para dar valor aquí a lo que aquí se produce.'),
 ('5°', 3::smallint, 'Asumimos el compromiso de que no se pierda lo que la tierra da, comprendiendo la industria de frutas, hortalizas y lácteos y los métodos de conservación, mediante la elaboración de mermeladas, deshidratados, yogurt y quesos con materia prima de la zona, para que la cosecha y la leche de nuestros productores lleguen a la mesa durante todo el año.'),
 ('6°', 1::smallint, 'Practicamos el control riguroso y el trato digno en la cadena cárnica, comprendiendo la estadística aplicada, las técnicas de faeneo, los cortes y los métodos de conservación de la carne, mediante el registro estadístico del proceso y la elaboración de productos cárnicos con temperatura controlada, para responder con datos por la calidad de lo que entregamos.'),
 ('6°', 2::smallint, 'Fortalecemos la iniciativa emprendedora con lo que nuestra comunidad produce, comprendiendo la industria de azúcares, las bebidas tipo industriales y la industrialización según el contexto, mediante la elaboración de productos con la materia prima que abunda en nuestra zona y el cálculo de su costo, para que el oficio se convierta en un ingreso sin salir de nuestro lugar.'),
 ('6°', 3::smallint, 'Consolidamos la responsabilidad de responder por lo que producimos, comprendiendo el control de calidad, sus herramientas y la norma ISO 9001, mediante la medición de la variación entre lotes y la liberación de los productos terminados del taller, para cerrar el bachillerato sabiendo que un producto sólo sale cuando cumple.')
  ) as v(grado, trimestre, texto)
 where o.nivel = 'BTH' and o.area = 'Transformación de Alimentos'
   and o.grado = v.grado and o.trimestre = v.trimestre;

-- ── Paso 4 · Objetivo de aprendizaje · variante 1 ───────────────────────────
update cat_objetivos_aprendizaje o set texto = v.texto,
       notas = 'Redactado por trimestre 2026-09-12 (antes: empezaba por el valor del holístico)'
  from (values
 ('4°', 1::smallint, 'Reconocemos y aplicamos las condiciones de seguridad e higiene de una planta de alimentos, estudiando la norma ISO 45001, los primeros auxilios, la Ley General del Trabajo y la gestión ambiental ISO 14001, mediante la revisión y señalización del taller y la clasificación de sus residuos, para trabajar sin exponernos ni contaminar.'),
 ('4°', 2::smallint, 'Controlamos un proceso de transformación de principio a fin, estudiando las operaciones unitarias, el balance de materia, los equipos de la planta, las BPM y el sistema HACCP, mediante el diagrama de flujo, el balance de un lote y el monitoreo de los puntos críticos de control, para garantizar la inocuidad del producto con registros y no con palabras.'),
 ('4°', 3::smallint, 'Analizamos alimentos en laboratorio, estudiando la inocuidad, los análisis bromatológicos y los microbiológicos, mediante la evaluación sensorial, la medición de pH, Brix y densidad y el recuento de microorganismos, para dictaminar si un producto es apto con respaldo técnico.'),
 ('5°', 1::smallint, 'Calculamos formulaciones, rendimientos y costos de producción, estudiando la proporcionalidad, el sistema de unidades, los errores de medición, la química de los alimentos y las disoluciones, mediante el escalado de recetas, la preparación de soluciones y el cálculo del costo unitario, para producir con números que se sostienen.'),
 ('5°', 2::smallint, 'Elaboramos harina y productos horneados a partir del grano de nuestra región, estudiando la industria de cereales, la molienda, el gluten y los leudantes, mediante la limpieza y molienda del grano y la elaboración de pan, pastas y galletas, para transformar aquí la materia prima que aquí se produce.'),
 ('5°', 3::smallint, 'Conservamos y transformamos frutas, hortalizas y leche, estudiando sus características, los métodos de conservación y sus procesos tecnológicos, mediante la elaboración de mermeladas, deshidratados, yogurt y quesos con control de Brix, pH y temperatura, para dar salida a la producción de la zona durante todo el año.'),
 ('6°', 1::smallint, 'Elaboramos productos cárnicos con control estadístico del proceso, estudiando el faeneo, los cortes, los aditivos permitidos y los métodos de conservación de la carne, mediante el registro de temperaturas internas y el análisis de la variación entre lotes, para sostener la calidad con datos.'),
 ('6°', 2::smallint, 'Industrializamos un producto con la materia prima de nuestro contexto, estudiando la industria de azúcares, el tratamiento de agua y las bebidas tipo industriales, mediante la elaboración del producto propuesto y el cálculo de su costo, para llevar una idea de emprendimiento hasta el producto envasado.'),
 ('6°', 3::smallint, 'Aplicamos el control de calidad a los productos terminados, estudiando sus herramientas —ciclo PDCA, Pareto e Ishikawa— y la norma ISO 9001, mediante la medición de la variación entre lotes y el acta de liberación del producto, para decidir con criterio técnico qué sale del taller y qué no.')
  ) as v(grado, trimestre, texto)
 where o.nivel = 'BTH' and o.area = 'Transformación de Alimentos'
   and o.grado = v.grado and o.trimestre = v.trimestre and o.variante = 1;

-- ── Paso 4 · Objetivo de aprendizaje · variante 2 ───────────────────────────
insert into cat_objetivos_aprendizaje (nivel, area, grado, trimestre, variante, texto, notas)
select 'BTH', 'Transformación de Alimentos', v.grado, v.trimestre, 2, v.texto,
       'Segunda variante 2026-09-12 (entra por el caso concreto)'
  from (values
 ('4°', 1::smallint, 'Dejamos el taller de alimentos en condiciones de trabajar, identificando sus riesgos, su señalización, su botiquín y el destino de sus residuos, mediante la elaboración del mapa de riesgos y del punto de acopio, para que funcione con las condiciones que exige una planta de verdad.'),
 ('4°', 2::smallint, 'Documentamos un proceso completo del taller con su plan HACCP, aplicando el diagrama de flujo, el balance de materia y la vigilancia de los puntos críticos, mediante la planilla de monitoreo de una elaboración real, para que otro pueda repetir el proceso con el mismo resultado.'),
 ('4°', 3::smallint, 'Dictaminamos la aptitud de un alimento del mercado local, aplicando el análisis sensorial, el fisicoquímico y el microbiológico, mediante las pruebas de laboratorio sobre muestras compradas en el comercio de la zona, para saber qué se está vendiendo realmente en nuestro barrio.'),
 ('5°', 1::smallint, 'Cotizamos una producción para un pedido real, aplicando el escalado de la formulación, el cálculo de mermas y la determinación del costo unitario, mediante una planilla con los precios vigentes en nuestro mercado, para responder a un cliente con un precio que cubre y no regala.'),
 ('5°', 2::smallint, 'Producimos un lote de harina y su producto horneado con grano de la zona, aplicando la limpieza, la molienda, el tamizado y la formulación, mediante el proceso completo desde el grano hasta el pan envasado, para demostrar que la cadena se puede cerrar en nuestra comunidad.'),
 ('5°', 3::smallint, 'Aprovechamos un excedente real de cosecha o de leche de nuestra zona, aplicando el método de conservación que corresponda, mediante la elaboración del producto con su control de proceso y su rotulado, para evitar que se pierda lo que costó producir.'),
 ('6°', 1::smallint, 'Verificamos si un proceso del taller está bajo control, aplicando la distribución de frecuencias y las representaciones gráficas a los datos de varios lotes, mediante el histograma del control de temperatura o de peso, para decidir con evidencia si hay que corregir el proceso.'),
 ('6°', 2::smallint, 'Llevamos una idea de emprendimiento hasta el producto envasado, aplicando la industrialización adaptada a los equipos que el taller realmente tiene, mediante la elaboración, el costeo y la propuesta de venta, para salir con algo que se puede ofrecer de verdad.'),
 ('6°', 3::smallint, 'Sostenemos técnicamente nuestro trabajo de graduación, integrando el control de calidad y las normas estudiadas, mediante la ejecución y la defensa de la modalidad elegida, para salir del colegio con un producto propio que respalde nuestro ingreso al oficio.')
  ) as v(grado, trimestre, texto)
 where not exists (
   select 1 from cat_objetivos_aprendizaje x
    where x.nivel = 'BTH' and x.area = 'Transformación de Alimentos'
      and x.grado = v.grado and x.trimestre = v.trimestre and x.variante = 2);
