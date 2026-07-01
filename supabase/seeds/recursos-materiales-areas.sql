-- ════════════════════════════════════════════════════════════════════
-- Banco de MATERIALES por área (cat_recursos_didacticos) — áreas que faltaban
-- ════════════════════════════════════════════════════════════════════
-- Antes solo tenían materiales: Inicial (4 campos) y Primaria (Matemática,
-- Ciencias Naturales, Comunicación y Lenguajes, Ciencias Sociales). Este seed
-- agrega materiales concretos (conos, colchonetas, instrumentos, kits de lab,
-- etc.) para el resto de áreas de Primaria y TODAS las de Secundaria, para que
-- el apartado de RECURSOS del PDC muestre lo que el docente realmente usa.
-- El autocompletado los reparte entre las semanas (fetchMaterialesArea).
-- tipo válido: texto|video|material|juego|digital|recurso_natural.
-- Idempotente: borra y recarga solo las (nivel, área) que este seed cubre.
-- ════════════════════════════════════════════════════════════════════

BEGIN;

-- Limpia solo las áreas que este seed cubre (no toca las que ya tienen materiales).
DELETE FROM public.cat_recursos_didacticos
WHERE (nivel, area) IN (
  ('Primaria','Lengua Originaria'),
  ('Primaria','Educación Física y Deportes'),
  ('Primaria','Educación Musical'),
  ('Primaria','Artes Plásticas y Visuales'),
  ('Primaria','Valores, Espiritualidades y Religiones'),
  ('Primaria','Técnica Tecnológica'),
  ('Secundaria','Comunicación y Lenguajes'),
  ('Secundaria','Lengua Originaria'),
  ('Secundaria','Lengua Extranjera'),
  ('Secundaria','Matemática'),
  ('Secundaria','Física'),
  ('Secundaria','Química'),
  ('Secundaria','Biología-Geografía'),
  ('Secundaria','Ciencias Sociales'),
  ('Secundaria','Cosmovisiones, Filosofía y Psicología'),
  ('Secundaria','Educación Física y Deportes'),
  ('Secundaria','Educación Musical'),
  ('Secundaria','Artes Plásticas y Visuales'),
  ('Secundaria','Técnica Tecnológica General')
);

INSERT INTO public.cat_recursos_didacticos (area, nivel, tipo, titulo, descripcion) VALUES
-- ── EDUCACIÓN FÍSICA Y DEPORTES (Primaria y Secundaria) ──
('Educación Física y Deportes','Primaria','material','Conos de señalización','Para delimitar circuitos, estaciones y recorridos.'),
('Educación Física y Deportes','Primaria','material','Colchonetas','Para gimnasia, rodadas y caídas seguras.'),
('Educación Física y Deportes','Primaria','material','Balones (fútbol, básquet, vóley)','Balones deportivos según la disciplina.'),
('Educación Física y Deportes','Primaria','material','Cuerdas para saltar','Individuales y largas para saltos y coordinación.'),
('Educación Física y Deportes','Primaria','material','Aros (ulas)','Para coordinación, puntería y juegos.'),
('Educación Física y Deportes','Primaria','material','Silbato y cronómetro','Para dirigir actividades y tomar tiempos.'),
('Educación Física y Deportes','Primaria','material','Cinta métrica o flexómetro','Para medir distancias en salto y lanzamiento.'),
('Educación Física y Deportes','Primaria','material','Petos o chalecos de colores','Para diferenciar equipos.'),
('Educación Física y Deportes','Secundaria','material','Conos de señalización','Para delimitar circuitos, estaciones y recorridos.'),
('Educación Física y Deportes','Secundaria','material','Colchonetas y colchoneta de salto','Para gimnasia y amortiguar el salto alto.'),
('Educación Física y Deportes','Secundaria','material','Balones (fútbol, básquet, vóley)','Balones reglamentarios por disciplina.'),
('Educación Física y Deportes','Secundaria','material','Testigos de relevo y vallas','Para atletismo: postas y carrera con vallas.'),
('Educación Física y Deportes','Secundaria','material','Cronómetro y silbato','Para tomar tiempos y dirigir.'),
('Educación Física y Deportes','Secundaria','material','Cinta métrica o flexómetro','Para medir marcas de salto y lanzamiento.'),
('Educación Física y Deportes','Secundaria','material','Balón medicinal y pesas ligeras','Para fuerza y capacidades condicionales.'),
('Educación Física y Deportes','Secundaria','material','Red de vóley y aros de básquet','Implementación de canchas.'),
-- ── EDUCACIÓN MUSICAL (Primaria y Secundaria) ──
('Educación Musical','Primaria','material','Instrumentos de percusión (tambor, pandereta, claves)','Para ritmo y acompañamiento.'),
('Educación Musical','Primaria','material','Flauta dulce','Instrumento melódico básico del aula.'),
('Educación Musical','Primaria','material','Instrumentos autóctonos (zampoña, quena, charango)','Música originaria boliviana.'),
('Educación Musical','Primaria','material','Cascabeles, sonajas y claves','Percusión menor para ritmo.'),
('Educación Musical','Primaria','material','Reproductor de audio y parlante','Para escuchar y acompañar canciones.'),
('Educación Musical','Primaria','material','Pizarra pautada (pentagrama)','Para lectura y escritura musical.'),
('Educación Musical','Primaria','material','Cancionero','Repertorio de canciones y rondas.'),
('Educación Musical','Secundaria','material','Instrumentos autóctonos (zampoña, quena, charango)','Música originaria boliviana.'),
('Educación Musical','Secundaria','material','Instrumentos de percusión y melódicos','Tambores, teclado o metalófono, guitarra.'),
('Educación Musical','Secundaria','material','Pentagrama y partituras','Para lectura, solfeo y armonía.'),
('Educación Musical','Secundaria','material','Reproductor de audio y parlante','Audición y análisis de obras.'),
('Educación Musical','Secundaria','material','Micrófono y software de edición musical','Grabación y edición (Audacity u otro).'),
('Educación Musical','Secundaria','material','Metrónomo','Para tempo y precisión rítmica.'),
-- ── ARTES PLÁSTICAS Y VISUALES (Primaria y Secundaria) ──
('Artes Plásticas y Visuales','Primaria','material','Papel, cartulina y hojas de colores','Soporte para dibujo y manualidades.'),
('Artes Plásticas y Visuales','Primaria','material','Témperas, acuarelas y pinceles','Para pintura.'),
('Artes Plásticas y Visuales','Primaria','material','Crayones, marcadores y lápices de colores','Para dibujo y coloreado.'),
('Artes Plásticas y Visuales','Primaria','material','Arcilla o plastilina','Para modelado y escultura.'),
('Artes Plásticas y Visuales','Primaria','material','Tijeras y pegamento','Para recorte y collage.'),
('Artes Plásticas y Visuales','Primaria','material','Material reciclado','Cajas, botellas y tapas para creaciones.'),
('Artes Plásticas y Visuales','Secundaria','material','Lápices de dibujo, regla, compás y escuadras','Para dibujo técnico y artístico.'),
('Artes Plásticas y Visuales','Secundaria','material','Témperas, acrílicos y pinceles','Para pintura.'),
('Artes Plásticas y Visuales','Secundaria','material','Arcilla y herramientas de modelado','Para escultura y cerámica.'),
('Artes Plásticas y Visuales','Secundaria','material','Cartulina, cartón y papel para maquetas','Soportes y volúmenes.'),
('Artes Plásticas y Visuales','Secundaria','material','Círculo cromático y láminas de arte','Referencia de color e historia del arte.'),
('Artes Plásticas y Visuales','Secundaria','digital','Herramienta de dibujo digital','Tablet o software de diseño (GIMP, Canva).'),
-- ── TÉCNICA TECNOLÓGICA (Primaria y Secundaria) ──
('Técnica Tecnológica','Primaria','material','Computadora o tablet','Para ofimática y programación por bloques.'),
('Técnica Tecnológica','Primaria','material','Kit de robótica básico (ligas, motores, ruedas)','Para armar prototipos móviles.'),
('Técnica Tecnológica','Primaria','material','Herramientas básicas (destornillador, alicate)','Para armado y ensamble.'),
('Técnica Tecnológica','Primaria','material','Material reciclado para prototipos','Cartón, botellas y tapas.'),
('Técnica Tecnológica','Primaria','digital','Software educativo (Paint, Scratch)','Dibujo y programación por bloques.'),
('Técnica Tecnológica','Primaria','recurso_natural','Materiales de huerto (semillas, tierra, regadera)','Para producción y cuidado de plantas.'),
('Técnica Tecnológica General','Secundaria','material','Computadora con conexión a internet','Ofimática, investigación y diseño.'),
('Técnica Tecnológica General','Secundaria','material','Kit de electrónica y robótica (Arduino, protoboard, LED, cables)','Circuitos y automatización.'),
('Técnica Tecnológica General','Secundaria','material','Multímetro y herramientas','Medición eléctrica y ensamble.'),
('Técnica Tecnológica General','Secundaria','material','Materiales para emprendimiento (insumos del proyecto productivo)','Según el rubro elegido.'),
('Técnica Tecnológica General','Secundaria','digital','Software de ofimática y diseño','Hojas de cálculo, presentaciones, diseño.'),
-- ── LENGUA ORIGINARIA (Primaria y Secundaria) ──
('Lengua Originaria','Primaria','material','Tarjetas con vocabulario ilustrado','Palabras y frases en lengua originaria con imagen.'),
('Lengua Originaria','Primaria','material','Aguayo y objetos culturales','Elementos del contexto para nombrar y describir.'),
('Lengua Originaria','Primaria','material','Cancionero en lengua originaria','Canciones y rondas tradicionales.'),
('Lengua Originaria','Primaria','material','Grabaciones de hablantes','Audios para pronunciación y escucha.'),
('Lengua Originaria','Secundaria','material','Diccionario bilingüe','Consulta de vocabulario.'),
('Lengua Originaria','Secundaria','material','Textos y relatos en lengua originaria','Lectura y análisis.'),
('Lengua Originaria','Secundaria','material','Grabaciones y videos de hablantes','Escucha y producción oral.'),
-- ── COMUNICACIÓN Y LENGUAJES (Secundaria) ──
('Comunicación y Lenguajes','Secundaria','material','Diccionario y diccionario de sinónimos','Consulta léxica y ortográfica.'),
('Comunicación y Lenguajes','Secundaria','material','Textos literarios y periódicos','Lectura, análisis y producción.'),
('Comunicación y Lenguajes','Secundaria','material','Fichas de análisis literario','Guía para comentar obras.'),
('Comunicación y Lenguajes','Secundaria','material','Proyector para exposiciones','Presentaciones orales.'),
('Comunicación y Lenguajes','Secundaria','material','Grabadora o celular para oratoria','Registro y autoevaluación de la expresión oral.'),
-- ── LENGUA EXTRANJERA (Secundaria) ──
('Lengua Extranjera','Secundaria','material','Flashcards de vocabulario','Tarjetas de palabras e imágenes.'),
('Lengua Extranjera','Secundaria','material','Diccionario bilingüe','Consulta de vocabulario.'),
('Lengua Extranjera','Secundaria','video','Audios y videos en el idioma','Escucha y comprensión auditiva.'),
('Lengua Extranjera','Secundaria','material','Textos y revistas en el idioma','Lectura y comprensión.'),
('Lengua Extranjera','Secundaria','juego','Juegos de vocabulario y roles','Práctica comunicativa lúdica.'),
-- ── MATEMÁTICA (Secundaria) ──
('Matemática','Secundaria','material','Calculadora científica','Cálculo y funciones.'),
('Matemática','Secundaria','material','Juego de geometría (regla, compás, transportador, escuadras)','Construcciones geométricas.'),
('Matemática','Secundaria','material','Papel milimetrado','Gráficas de funciones y datos.'),
('Matemática','Secundaria','digital','Software de geometría dinámica (GeoGebra)','Visualización de funciones y figuras.'),
('Matemática','Secundaria','material','Material manipulable (cuerpos y figuras geométricas)','Para visualizar volúmenes y áreas.'),
-- ── FÍSICA (Secundaria) ──
('Física','Secundaria','material','Kit de laboratorio de física (dinamómetro, poleas, plano inclinado)','Experimentos de mecánica.'),
('Física','Secundaria','material','Multímetro y componentes eléctricos','Circuitos y Ley de Ohm.'),
('Física','Secundaria','material','Cronómetro, cinta métrica y balanza','Medición en experimentos.'),
('Física','Secundaria','material','Imanes y brújula','Magnetismo y campo magnético.'),
('Física','Secundaria','digital','Simuladores de física (PhET)','Laboratorios virtuales.'),
-- ── QUÍMICA (Secundaria) ──
('Química','Secundaria','material','Kit de laboratorio (tubos de ensayo, vasos de precipitado, mechero)','Experimentos de química.'),
('Química','Secundaria','material','Reactivos básicos e indicadores de pH','Reacciones y medición de acidez.'),
('Química','Secundaria','material','Tabla periódica','Consulta de elementos y propiedades.'),
('Química','Secundaria','material','Balanza y material de vidrio','Mediciones y preparación de soluciones.'),
('Química','Secundaria','digital','Simuladores y modelos moleculares','Estructura y reacciones (PhET, modelos 3D).'),
-- ── BIOLOGÍA-GEOGRAFÍA (Secundaria) ──
('Biología-Geografía','Secundaria','material','Microscopio y portaobjetos','Observación de células y microorganismos.'),
('Biología-Geografía','Secundaria','material','Láminas y modelos anatómicos','Cuerpo humano y sistemas.'),
('Biología-Geografía','Secundaria','material','Mapas y globo terráqueo','Geografía física y política.'),
('Biología-Geografía','Secundaria','material','Lupa, herbario y muestras naturales','Observación de flora y fauna.'),
('Biología-Geografía','Secundaria','material','Brújula','Orientación y geografía.'),
-- ── CIENCIAS SOCIALES (Secundaria) ──
('Ciencias Sociales','Secundaria','material','Mapas históricos y políticos','Ubicación espacial y temporal.'),
('Ciencias Sociales','Secundaria','material','Línea de tiempo','Secuenciar procesos históricos.'),
('Ciencias Sociales','Secundaria','material','Documentos y fuentes históricas','Análisis de fuentes primarias y secundarias.'),
('Ciencias Sociales','Secundaria','video','Documentales históricos','Con proyector, para análisis.'),
('Ciencias Sociales','Secundaria','material','Periódicos y revistas','Actualidad y análisis crítico.'),
-- ── COSMOVISIONES, FILOSOFÍA Y PSICOLOGÍA (Secundaria) ──
('Cosmovisiones, Filosofía y Psicología','Secundaria','material','Textos de filosofía y psicología','Lectura y discusión.'),
('Cosmovisiones, Filosofía y Psicología','Secundaria','material','Tarjetas de dilemas éticos','Debate y toma de decisiones.'),
('Cosmovisiones, Filosofía y Psicología','Secundaria','material','Material para dinámicas grupales','Trabajo cooperativo y reflexión.'),
('Cosmovisiones, Filosofía y Psicología','Secundaria','video','Documentales y videos temáticos','Con proyector, para análisis.'),
('Cosmovisiones, Filosofía y Psicología','Secundaria','material','Cuestionarios y test','Autoconocimiento y evaluación.'),
-- ── VALORES, ESPIRITUALIDADES Y RELIGIONES (Primaria) ──
('Valores, Espiritualidades y Religiones','Primaria','material','Textos de valores y convivencia','Lecturas sobre respeto, equidad y paz.'),
('Valores, Espiritualidades y Religiones','Primaria','material','Tarjetas de emociones y situaciones','Para identificar emociones y resolver conflictos.'),
('Valores, Espiritualidades y Religiones','Primaria','material','Materiales para dramatización','Representar situaciones de convivencia.'),
('Valores, Espiritualidades y Religiones','Primaria','material','Cartel de acuerdos de convivencia','Normas construidas con el grupo.'),
('Valores, Espiritualidades y Religiones','Primaria','material','Cuentos con enseñanza','Relatos para reflexionar sobre valores.'),
('Valores, Espiritualidades y Religiones','Primaria','recurso_natural','Elementos de la cosmovisión (aguayo, mesa, hojas)','Para expresar espiritualidad y reciprocidad.');

COMMIT;
