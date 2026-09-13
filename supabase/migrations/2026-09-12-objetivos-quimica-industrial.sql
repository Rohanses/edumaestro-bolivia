-- Química Industrial · Paso 4 · objetivo holístico y de aprendizaje
-- Receta: docs/RUTA-CARRERA-BTH.md
--
-- El mismo defecto de plantilla de las otras cinco carreras: el holístico era un
-- molde con el título del módulo pegado en mayúsculas y el de aprendizaje
-- empezaba por un valor, que es lo que le toca al holístico.

update cat_objetivos_holisticos o set texto = v.texto,
       notas = 'Redactado por trimestre 2026-09-12 (antes: plantilla única de la carrera)'
  from (values
 ('4°', 1::smallint, 'Asumimos el cuidado de la vida y del ambiente como primer deber del laboratorio, conociendo las normas de seguridad y salud ocupacional, los primeros auxilios, los derechos que la ley reconoce a toda trabajadora y la gestión ambiental del rubro, mediante la revisión y señalización del laboratorio y la disposición responsable de sus residuos, para que aprender química no cueste la salud de quien la practica ni el agua de nuestra comunidad.'),
 ('4°', 2::smallint, 'Fortalecemos la exactitud y la honradez al informar un número, comprendiendo la proporcionalidad, los costos de producción, las mezclas, las soluciones y los procesos físicos y químicos de la industria, mediante el cálculo de formulaciones y costos y la preparación de soluciones rotuladas, para sostener con datos verificables lo que producimos y lo que cobramos.'),
 ('4°', 3::smallint, 'Practicamos el método y el cuidado de lo que es de todos, identificando los materiales y equipos del laboratorio junto con la estructura atómica, el enlace químico y la estequiometría, mediante el reconocimiento, la limpieza y el uso correcto del material y el cálculo de reacciones reales, para que el laboratorio de la unidad educativa sirva también a las promociones que vienen.'),
 ('5°', 1::smallint, 'Cultivamos el rigor de quien afirma sólo lo que puede demostrar, comprendiendo el análisis químico cualitativo, las operaciones y procesos unitarios y el vocabulario técnico en inglés de los equipos, mediante la marcha analítica de identificación de cationes y la ejecución de destilaciones y extracciones, para decir con respaldo qué contiene realmente una muestra.'),
 ('5°', 2::smallint, 'Fortalecemos el compromiso con la producción de nuestra región, comprendiendo las industrias químicas del país, la química orgánica y las herramientas informáticas del oficio, mediante el seguimiento de procesos industriales reales y la elaboración de un producto con insumos accesibles, para transformar aquí lo que hoy compramos hecho de afuera.'),
 ('5°', 3::smallint, 'Asumimos la iniciativa emprendedora y el respeto por los procesos vivos, comprendiendo la microbiología industrial, la fermentación y las modalidades de graduación, mediante el seguimiento de fermentaciones y el análisis microbiológico de alimentos del mercado local, para aprovechar con técnica lo que nuestra tierra produce y cuidar la salud de quien lo consume.'),
 ('6°', 1::smallint, 'Cultivamos la paciencia y la precisión que exige el trabajo experimental, comprendiendo los gases reales, las propiedades coligativas, el equilibrio químico e iónico, la electroquímica y la termodinámica, mediante ensayos con registro riguroso de temperatura, pH y energía, para predecir el comportamiento de un proceso antes de llevarlo al reactor.'),
 ('6°', 2::smallint, 'Practicamos la responsabilidad de quien certifica lo que otros consumen, comprendiendo el análisis gravimétrico y volumétrico, el control de calidad cuantitativo y las técnicas de investigación, mediante titulaciones y determinaciones sobre productos del mercado local, para verificar con números si un producto cumple lo que su etiqueta promete.'),
 ('6°', 3::smallint, 'Consolidamos el compromiso con el país y con su ambiente, comprendiendo la petroquímica, los derivados del gas natural y el petróleo y el tratamiento de los contaminantes orgánicos, mediante el seguimiento de la cadena petroquímica y la propuesta de tratamiento de una fuente de contaminación de nuestra zona, para cerrar el bachillerato sabiendo producir y también reparar.')
  ) as v(grado, trimestre, texto)
 where o.nivel = 'BTH' and o.area = 'Química Industrial'
   and o.grado = v.grado and o.trimestre = v.trimestre;

-- ── Objetivo de aprendizaje · variante 1 ────────────────────────────────────
update cat_objetivos_aprendizaje o set texto = v.texto,
       notas = 'Redactado por trimestre 2026-09-12 (antes: empezaba por el valor del holístico)'
  from (values
 ('4°', 1::smallint, 'Aplicamos las condiciones de seguridad de un laboratorio químico, estudiando la norma ISO 45001, los primeros auxilios, la Ley General del Trabajo y la gestión ambiental ISO 14001, mediante la revisión y señalización del laboratorio, la clasificación de reactivos por riesgo y la disposición de sus residuos, para trabajar con químicos sin exponernos ni contaminar.'),
 ('4°', 2::smallint, 'Calculamos formulaciones y costos de producción, estudiando la proporcionalidad, el costo unitario, el punto de equilibrio, las mezclas y las soluciones, mediante la preparación de soluciones rotuladas y el costeo de un lote en hoja de cálculo, para producir con números que se sostienen.'),
 ('4°', 3::smallint, 'Operamos el material y los equipos del laboratorio, estudiando su reconocimiento, su limpieza y su función junto con la estructura atómica, el enlace químico y la estequiometría, mediante el uso correcto del material y el cálculo del rendimiento de una reacción, para ejecutar una práctica completa con criterio técnico.'),
 ('5°', 1::smallint, 'Identificamos la composición de una muestra, estudiando el análisis cualitativo, los ensayos por vía seca y húmeda, la clasificación de cationes y las operaciones unitarias, mediante la marcha analítica y la ejecución de destilaciones, extracciones y cristalizaciones, para sostener un dictamen con el procedimiento documentado.'),
 ('5°', 2::smallint, 'Seguimos y documentamos procesos de la industria química, estudiando el tratamiento de aguas, las industrias de materiales y ácidos, la química orgánica y las herramientas ofimáticas, mediante el diagrama de flujo de un proceso real y la elaboración de un producto de limpieza o abono, para llevar un proceso del papel al producto.'),
 ('5°', 3::smallint, 'Controlamos procesos microbiológicos industriales, estudiando la microbiología general, la influencia del medio y las fermentaciones alcohólica y láctica, mediante la siembra en medios de cultivo y el seguimiento de una fermentación con registro de pH, para conducir un proceso vivo y repetir su resultado.'),
 ('6°', 1::smallint, 'Explicamos y predecimos el comportamiento físico de los procesos químicos, estudiando los gases reales, las propiedades coligativas, el equilibrio químico e iónico, la electroquímica y la termodinámica, mediante ensayos de calorimetría, desplazamiento de equilibrio y armado de una celda, para fundamentar técnicamente lo que ocurre en un reactor.'),
 ('6°', 2::smallint, 'Determinamos cuantitativamente la composición de un producto, estudiando el análisis gravimétrico y volumétrico, las titulaciones óxido-reducción y las técnicas de investigación, mediante pesadas hasta masa constante y titulaciones sobre productos comerciales, para emitir un dictamen de control de calidad con respaldo.'),
 ('6°', 3::smallint, 'Explicamos la cadena de los derivados orgánicos y sus contaminantes, estudiando la petroquímica, el gas natural, los aceites, los hidratos de carbono y las proteínas, mediante la síntesis de un éster y la identificación de componentes en alimentos, para aplicar la química orgánica a la productividad de nuestra región.')
  ) as v(grado, trimestre, texto)
 where o.nivel = 'BTH' and o.area = 'Química Industrial'
   and o.grado = v.grado and o.trimestre = v.trimestre and o.variante = 1;

-- ── Objetivo de aprendizaje · variante 2 ────────────────────────────────────
insert into cat_objetivos_aprendizaje (nivel, area, grado, trimestre, variante, texto, notas)
select 'BTH', 'Química Industrial', v.grado, v.trimestre, 2, v.texto,
       'Segunda variante 2026-09-12 (entra por el caso concreto)'
  from (values
 ('4°', 1::smallint, 'Dejamos el laboratorio en condiciones de trabajar, identificando sus riesgos, su señalización, su botiquín y el estado de su ducha y lavaojos, mediante el mapa de riesgos y el inventario de reactivos clasificado por riesgo, para que funcione con las condiciones que exige un laboratorio de verdad.'),
 ('4°', 2::smallint, 'Costeamos la producción de un lote real, aplicando la proporcionalidad, el costo unitario y el punto de equilibrio, mediante una hoja de cálculo con los precios vigentes de los reactivos, para saber si lo que producimos se sostiene con los precios de nuestro mercado.'),
 ('4°', 3::smallint, 'Ponemos en orden el laboratorio de la unidad educativa, aplicando el reconocimiento, la clasificación y la limpieza del material, mediante su inventario y el instructivo de uso de cada equipo, para que la siguiente promoción reciba un laboratorio que funciona.'),
 ('5°', 1::smallint, 'Dictaminamos la composición de una muestra del entorno, aplicando la marcha analítica de cationes y los ensayos por vía seca y húmeda, mediante el análisis de agua o suelo de nuestra comunidad, para responder con evidencia a una pregunta real de nuestro contexto.'),
 ('5°', 2::smallint, 'Producimos y costeamos un producto de limpieza o un abono con insumos accesibles, aplicando lo estudiado de la industria química y la química orgánica, mediante la formulación, el rotulado y el cálculo de su costo, para ofrecer a la comunidad algo que hoy compra afuera.'),
 ('5°', 3::smallint, 'Verificamos la inocuidad de un alimento del mercado local, aplicando el análisis microbiológico y los criterios de la norma, mediante la siembra, la incubación y el recuento de sus microorganismos, para saber qué se está vendiendo realmente en nuestro barrio.'),
 ('6°', 1::smallint, 'Caracterizamos energéticamente un proceso del laboratorio, aplicando la calorimetría y los principios de la termodinámica, mediante el balance de energía y la curva de temperatura hasta el equilibrio, para saber cuánta energía cuesta realmente lo que producimos.'),
 ('6°', 2::smallint, 'Auditamos un producto comercial de nuestra zona, aplicando la gravimetría, la volumetría y las titulaciones óxido-reducción, mediante el análisis cuantitativo de lo que declara su etiqueta, para defender con números el derecho de quien lo compra.'),
 ('6°', 3::smallint, 'Sostenemos técnicamente nuestro trabajo de graduación, integrando la química orgánica, el análisis y el tratamiento de contaminantes, mediante la ejecución y la defensa de la modalidad elegida, para salir del colegio con un trabajo propio que respalde nuestro ingreso al oficio.')
  ) as v(grado, trimestre, texto)
 where not exists (
   select 1 from cat_objetivos_aprendizaje x
    where x.nivel = 'BTH' and x.area = 'Química Industrial'
      and x.grado = v.grado and x.trimestre = v.trimestre and x.variante = 2);
