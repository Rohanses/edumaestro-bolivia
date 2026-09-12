-- Gastronomía · Paso 4 · objetivo holístico y de aprendizaje
-- Receta: docs/RUTA-CARRERA-BTH.md
--
-- Los mismos dos defectos de plantilla de las otras cuatro carreras: los nueve
-- holísticos eran el mismo molde con el título del módulo pegado en mayúsculas,
-- y el de aprendizaje empezaba por un VALOR —«Asumimos la responsabilidad con la
-- salud de quienes comen…»—, que es lo que le toca al holístico.

update cat_objetivos_holisticos o set texto = v.texto,
       notas = 'Redactado por trimestre 2026-09-12 (antes: plantilla única de la carrera)'
  from (values
 ('4°', 1::smallint, 'Asumimos la responsabilidad con la salud de quien come lo que preparamos, conociendo la inocuidad alimentaria, las buenas prácticas de manufactura, los primeros auxilios y la gestión ambiental de una cocina, mediante la revisión y señalización del taller, el manejo seguro del gas y la clasificación de sus residuos, para que de nuestra cocina no salga nunca un alimento que enferme a una familia.'),
 ('4°', 2::smallint, 'Fortalecemos el orden y el criterio nutricional en el trabajo de cocina, comprendiendo las herramientas informáticas aplicadas a la gastronomía junto con los macronutrientes y su función en el organismo, mediante el costeo de un menú en planilla y el cálculo del aporte nutricional de un plato, para cocinar sabiendo qué alimenta y cuánto cuesta lo que servimos.'),
 ('4°', 3::smallint, 'Practicamos el respeto por la cocina como memoria de los pueblos, identificando la historia de la gastronomía, la clasificación de los alimentos y los condimentos y hierbas de nuestra región, mediante la preparación de platos de época y el reconocimiento de nuestras especias, para que el oficio conserve los sabores que nos identifican.'),
 ('5°', 1::smallint, 'Cultivamos la precisión y la constancia que exige el oficio, comprendiendo la historia y el equipamiento de la panadería junto con los cortes, las cocciones, las salsas madres y los fondos, mediante la práctica de cortes, métodos de cocción y elaboración de salsas en el taller, para sostener con técnica lo que hoy hacemos por costumbre.'),
 ('5°', 2::smallint, 'Fortalecemos el aprecio por la repostería de nuestra tierra y el gusto por el trabajo terminado, comprendiendo las masas de panadería, batidas, fritas, quebradas y merengadas, mediante la elaboración de panes, queques, buñuelos, cuñapés y merengues, para producir con calidad lo que nuestras familias y nuestro mercado consumen a diario.'),
 ('5°', 3::smallint, 'Asumimos el compromiso con la alimentación de nuestras familias y la iniciativa para emprender, comprendiendo la necesidad energética, la alimentación equilibrada y las modalidades de graduación, mediante la elaboración de un menú semanal equilibrado y la formulación de una idea de negocio, para que cocinar bien y cocinar barato dejen de ser cosas distintas.'),
 ('6°', 1::smallint, 'Fortalecemos la identidad culinaria y el buen trato a quien atendemos, comprendiendo la gastronomía del altiplano, los valles y el oriente junto con la etiqueta, el protocolo y el servicio de comedor, mediante la preparación de platos representativos y la atención de un servicio completo, para mostrar con orgullo la cocina de nuestras regiones.'),
 ('6°', 2::smallint, 'Cultivamos la apertura al mundo sin perder lo propio, comprendiendo los fondos, salsas y menús de la gastronomía internacional junto con el inglés técnico del oficio, mediante la elaboración de salsas madres internacionales y la atención en inglés de un servicio simulado, para trabajar en el turismo de nuestra región sin depender de nadie que traduzca.'),
 ('6°', 3::smallint, 'Consolidamos el trabajo organizado en equipo, comprendiendo la organización de las empresas gastronómicas y las funciones de cocina, repostería, panadería y economato, mediante el trabajo por partidas en el taller y el control de compras y almacén, para cerrar el bachillerato sabiendo ocupar cualquier puesto de una brigada.')
  ) as v(grado, trimestre, texto)
 where o.nivel = 'BTH' and o.area = 'Gastronomía'
   and o.grado = v.grado and o.trimestre = v.trimestre;

-- ── Objetivo de aprendizaje · variante 1 ────────────────────────────────────
update cat_objetivos_aprendizaje o set texto = v.texto,
       notas = 'Redactado por trimestre 2026-09-12 (antes: empezaba por el valor del holístico)'
  from (values
 ('4°', 1::smallint, 'Aplicamos las condiciones de inocuidad y seguridad de una cocina, estudiando la norma ISO 45001, las buenas prácticas de manufactura, los primeros auxilios y la gestión ambiental ISO 14001, mediante la revisión del taller, la verificación de sus instalaciones de gas y la clasificación de sus residuos, para trabajar sin riesgo para nosotros ni para quien come.'),
 ('4°', 2::smallint, 'Costeamos y documentamos nuestras preparaciones, estudiando la ofimática aplicada a la gastronomía y los macronutrientes y su necesidad diaria, mediante la planilla de costeo de un menú y el cálculo del aporte nutricional de un plato, para saber qué aporta y cuánto cuesta cada cosa que servimos.'),
 ('4°', 3::smallint, 'Aplicamos las técnicas culinarias básicas, estudiando la historia de la gastronomía, su terminología, la clasificación de los alimentos y el uso de condimentos y hierbas, mediante la preparación de platos y el reconocimiento de las especias de nuestra región, para fundamentar lo que hacemos en la cocina.'),
 ('5°', 1::smallint, 'Ejecutamos cortes, cocciones, salsas y fondos, estudiando la clasificación de cortes, los métodos de cocción y las salsas madres y derivadas, mediante la práctica con cuchillo y tabla y la elaboración de fondos y salsas en el taller, para resolver con técnica cualquier preparación de una carta.'),
 ('5°', 2::smallint, 'Elaboramos productos de panadería, pastelería y repostería, estudiando las masas base, batidas, fritas, quebradas y merengadas, mediante la producción de panes, queques, repostería nacional y merengues con su ficha de formulación, para sostener una producción diaria con calidad pareja.'),
 ('5°', 3::smallint, 'Elaboramos menús equilibrados y costeados, estudiando la necesidad energética, la alimentación equilibrada y las normas para elaborar menús, mediante el cálculo de necesidades de un grupo familiar y la construcción de un menú semanal, para responder a lo que cada persona necesita y no a lo que siempre se cocinó.'),
 ('6°', 1::smallint, 'Preparamos y servimos platos de la gastronomía nacional, estudiando las cocinas del altiplano, los valles y el oriente junto con la etiqueta, el montaje de mesas y los documentos de servicio, mediante la elaboración de platos representativos y la atención de un servicio completo, para trabajar en un comedor de principio a fin.'),
 ('6°', 2::smallint, 'Ejecutamos preparaciones de la gastronomía internacional y atendemos en inglés, estudiando los fondos gourmet, las salsas madres internacionales, los menús estándar y el vocabulario técnico del oficio, mediante la elaboración de salsas y guarniciones y la toma de un pedido en inglés, para atender al turismo que llega a nuestra región.'),
 ('6°', 3::smallint, 'Organizamos el trabajo de una unidad gastronómica, estudiando los organigramas y funciones de restaurante, cocina, repostería, panadería y economato, mediante el trabajo por partidas en el taller y el registro de compras y almacén, para ocupar con criterio cualquier puesto de la brigada.')
  ) as v(grado, trimestre, texto)
 where o.nivel = 'BTH' and o.area = 'Gastronomía'
   and o.grado = v.grado and o.trimestre = v.trimestre and o.variante = 1;

-- ── Objetivo de aprendizaje · variante 2 ────────────────────────────────────
insert into cat_objetivos_aprendizaje (nivel, area, grado, trimestre, variante, texto, notas)
select 'BTH', 'Gastronomía', v.grado, v.trimestre, 2, v.texto,
       'Segunda variante 2026-09-12 (entra por el caso concreto)'
  from (values
 ('4°', 1::smallint, 'Dejamos la cocina del taller en condiciones de trabajar, identificando sus riesgos, su señalización, su botiquín y el estado de sus instalaciones de gas, mediante el mapa de riesgos y la lista de verificación de buenas prácticas, para que funcione con las condiciones que exige una cocina de verdad.'),
 ('4°', 2::smallint, 'Armamos la planilla de costeo del taller, aplicando las fórmulas de la hoja de cálculo a los precios reales del mercado, mediante el costeo completo de un menú con su valor nutricional, para saber al instante si un plato deja ganancia cuando sube un insumo.'),
 ('4°', 3::smallint, 'Recuperamos un plato tradicional de nuestra comunidad, aplicando la terminología culinaria y el reconocimiento de sus condimentos, mediante la entrevista a quien lo cocina y su preparación en el taller, para dejarlo escrito antes de que se pierda.'),
 ('5°', 1::smallint, 'Resolvemos un servicio completo con sus salsas y guarniciones, aplicando los cortes, los métodos de cocción y los fondos aprendidos, mediante el montaje de un plato principal con su ficha de rendimiento, para responder a un pedido con tiempos de cocina real.'),
 ('5°', 2::smallint, 'Producimos y vendemos un lote de repostería nacional, aplicando las masas y los procesos estudiados, mediante la elaboración, el envasado y el costeo del producto, para probar si nuestro emprendimiento se sostiene con los precios de nuestro mercado.'),
 ('5°', 3::smallint, 'Diseñamos el menú semanal de un comedor real de nuestra comunidad, aplicando el cálculo de necesidades energéticas y las normas de elaboración de menús, mediante el gramaje y el costeo por porción, para alimentar mejor sin gastar más.'),
 ('6°', 1::smallint, 'Atendemos un evento completo en el comedor del taller, aplicando el montaje de mesas, el protocolo y los documentos de servicio, mediante la organización por funciones y la atención a invitados reales, para responder ante un cliente y no ante un ejercicio.'),
 ('6°', 2::smallint, 'Preparamos la carta de un restaurante para atención bilingüe, aplicando la redacción de menús internacionales y el vocabulario técnico en inglés, mediante la traducción de la carta y el ensayo de la atención, para que un visitante extranjero pueda pedir sin dificultad.'),
 ('6°', 3::smallint, 'Sostenemos técnicamente nuestro trabajo de graduación, integrando la organización de la brigada y el control de compras y almacén, mediante la ejecución y la defensa de la modalidad elegida, para salir del colegio con un trabajo propio que respalde nuestro ingreso al oficio.')
  ) as v(grado, trimestre, texto)
 where not exists (
   select 1 from cat_objetivos_aprendizaje x
    where x.nivel = 'BTH' and x.area = 'Gastronomía'
      and x.grado = v.grado and x.trimestre = v.trimestre and x.variante = 2);
