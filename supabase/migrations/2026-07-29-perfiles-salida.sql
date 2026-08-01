-- ════════════════════════════════════════════════════════════════════
-- Catálogo de PERFILES DE SALIDA (Planes y Programas 2023)
-- Fuente: Planes y Programas de Educación Secundaria Comunitaria Productiva 2023,
--         sección 1.2 «Perfil de salida de nivel» (por área).
-- `grado` NULL = perfil de salida DE NIVEL (aplica a todos los años). Más
-- adelante se pueden sumar perfiles por año (grado = '1°'..'6°') y otros niveles.
-- Idempotente. Ejecutar en el SQL Editor de Supabase.
-- ════════════════════════════════════════════════════════════════════

create table if not exists public.cat_perfiles_salida (
  id         uuid primary key default gen_random_uuid(),
  nivel      text not null,
  area       text not null,
  grado      text,                       -- NULL = de nivel; '1°'..'6°' = por año
  texto      text not null,
  fuente     text default 'Planes y Programas 2023',
  created_at timestamptz default now()
);

-- Unicidad por (nivel, área, grado) tratando NULL como '' (evita duplicados de nivel).
create unique index if not exists ux_cat_perfiles_salida
  on public.cat_perfiles_salida (nivel, area, coalesce(grado, ''));

-- Solo lectura para usuarios autenticados (igual que el resto del catálogo).
alter table public.cat_perfiles_salida enable row level security;
drop policy if exists catalogo_lectura_auth on public.cat_perfiles_salida;
create policy catalogo_lectura_auth on public.cat_perfiles_salida
  for select to authenticated using (true);

-- ── Seed: Secundaria (perfil de salida DE NIVEL, por área) ──────────────

insert into public.cat_perfiles_salida (nivel, area, grado, texto)
select 'Secundaria', 'Biología-Geografía', null, '• Asume una posición biocéntrica con respeto de interdependencia desde explicaciones científicas de los fenómenos naturales, comprendiendo los procesos biológicos, ecológicos, físicos y químicos que intervienen en el desarrollo y estructura de los seres vivos, además de los procesos que transforman el espacio geográfico con cuidado de la salud ambiental. • Aplica saberes y conocimientos a situaciones concretas, enfrentando diversos retos de la sociedad actual en la resolución de problemas cotidianos mediante la observación, indagación, experimentación y comunicación de hechos relacionados con el cuidado socioambiental, Salud Comunitaria y la transformación de recursos en equilibrio y armonía con la Madre Tierra y el Cosmos desde una visión holística e integradora.'
where not exists (select 1 from public.cat_perfiles_salida
                  where nivel='Secundaria' and area='Biología-Geografía' and grado is null);

insert into public.cat_perfiles_salida (nivel, area, grado, texto)
select 'Secundaria', 'Física', null, '• Comprende el análisis investigativo, experimental, aplicado como elemento transformador de los recursos estratégicos en los fenómenos naturales, para describirlo y cuantificarlo de forma básica mediante la Física a través del método científico, ecuaciones matemáticas y algebraicas, al mismo tiempo comprende los fenómenos Físicos, Químicos y sus diferencias en el cuidado de la Madre Tierra para el desarrollo de los sistemas de vida y su estructura en los seres vivos.'
where not exists (select 1 from public.cat_perfiles_salida
                  where nivel='Secundaria' and area='Física' and grado is null);

insert into public.cat_perfiles_salida (nivel, area, grado, texto)
select 'Secundaria', 'Química', null, '• Aplica los conocimientos de la química orgánica e inorgánica en la transformación de la materia valorando la convivencia armónica y la interdependencia mediante los procedimientos sistemáticos de manera experimental, creativa y propositiva en la preservación del medio ambiente, desarrollando un espíritu emprendedor con el uso de las tecnologías de manera sustentables que permitan responder a las necesidades y problemáticas mediante proyectos Sociocomunitarios y productivos.'
where not exists (select 1 from public.cat_perfiles_salida
                  where nivel='Secundaria' and area='Química' and grado is null);

insert into public.cat_perfiles_salida (nivel, area, grado, texto)
select 'Secundaria', 'Matemática', null, '• Aplica el álgebra, la trigonometría, la estadística, la geometría analítica, nociones elementales de matemática financiera y el cálculo en la resolución de problemas del contexto con compromiso y justicia social generando ciencia y tecnología a través de la investigación y elaboración de proyectos socioproductivos orientados a la transformación de la realidad.'
where not exists (select 1 from public.cat_perfiles_salida
                  where nivel='Secundaria' and area='Matemática' and grado is null);

insert into public.cat_perfiles_salida (nivel, area, grado, texto)
select 'Secundaria', 'Técnica Tecnológica General', null, '• Desarrolla procesos de investigación, innovación y emprendimientos productivos con enfoque tecnológico, sociocomunitario y socioambiental, desde las vocaciones y potencialidades productivas territoriales. • Analiza e identifica los distintos procesos que componen la dinámica productiva del contexto, desarrollando aprendizajes que generen situaciones de producción real aplicando saberes y conocimientos locales y universales. • Plantea proyectos de emprendimiento productivo, propuesta de innovación y desarrollo de prácticas comunitarias laborales, respondiendo a las demandas, problemáticas y necesidades del contexto a partir de las potencialidades productivas locales y regionales.'
where not exists (select 1 from public.cat_perfiles_salida
                  where nivel='Secundaria' and area='Técnica Tecnológica General' and grado is null);

insert into public.cat_perfiles_salida (nivel, area, grado, texto)
select 'Secundaria', 'Comunicación y Lenguajes', null, '• Redacta y argumenta diversos textos orales y escritos empleando correctamente los signos de puntuación, reglas ortográficas y reglas de redacción con intención comunicativa clara y coherente. • Practica distintos tipos y niveles de lectura comprensiva ya sea oral o silenciosa, apoyándose en técnicas de estudio y herramientas digitales según el contexto sociocultural y las prácticas dialógicas en la comunidad.'
where not exists (select 1 from public.cat_perfiles_salida
                  where nivel='Secundaria' and area='Comunicación y Lenguajes' and grado is null);

insert into public.cat_perfiles_salida (nivel, area, grado, texto)
select 'Secundaria', 'Lengua Originaria', null, '• Construye conversaciones elementales en lengua originaria, en el marco de la comunicación dialógica y la producción de textos cortos en actividades cotidianas que afirman su identidad cultural de manera permanente.'
where not exists (select 1 from public.cat_perfiles_salida
                  where nivel='Secundaria' and area='Lengua Originaria' and grado is null);

insert into public.cat_perfiles_salida (nivel, area, grado, texto)
select 'Secundaria', 'Lengua Extranjera', null, '• Se comunica y expresa de manera oral y escrita mediante diversos tipos de textos, interpretando la intención del interlocutor, organizando y desarrollando ideas en torno a su realidad, empleando un vocabulario especializado y construcciones gramaticales variadas y pertinentes, reflexionando y evaluando lo escuchado participando de forma activa en actividades cotidianas que afirmen su identidad.'
where not exists (select 1 from public.cat_perfiles_salida
                  where nivel='Secundaria' and area='Lengua Extranjera' and grado is null);

insert into public.cat_perfiles_salida (nivel, area, grado, texto)
select 'Secundaria', 'Ciencias Sociales', null, '• Interpreta la historia universal, de Latinoamérica y de Bolivia dotándose de instrumentos metodológicos y conceptuales de las Ciencias Sociales, como la historia, la geografía, la antropología, la economía, desde un enfoque crítico, integral, descolonizador y despatriarcalizador, adquiriendo conciencia de su realidad a través de su introducción en los debates de temáticas emergentes como la destrucción del medio ambiente y la madre tierra, la necesidad de protegerla, la integración latinoamericana, las identidades bolivianas, la lucha contra la discriminación y todo tipo de violencia.'
where not exists (select 1 from public.cat_perfiles_salida
                  where nivel='Secundaria' and area='Ciencias Sociales' and grado is null);

insert into public.cat_perfiles_salida (nivel, area, grado, texto)
select 'Secundaria', 'Artes Plásticas y Visuales', null, '• Categoriza las bellas artes describiendo sus características en el marco de los elementos de composición y estética, clasifica las subáreas de desarrollo de las artes plásticas y visuales en la vida plena y comunitaria, manifestando creativamente las vivencias tecnológicas sociocomunitarias e ideologías de emancipación Abya Yala desde el diseño gráfico, dibujo técnico, dibujo artístico, pintura artística, artes menores, historia del arte, modelado y artes aplicadas. Además, identifica y aplica los instrumentos, recursos y materiales para el desarrollo de las diversas técnicas de expresiones artísticas, orientados a las formas de emprendimientos para contribuir en la vida comunitaria, apropiándose de la construcción histórica fortalecida en los principios intraculturales, interculturales y plurilingüísticos reivindicando las culturas vivas de las naciones pueblos indígenas originarios campesinos y afrobolivianos.'
where not exists (select 1 from public.cat_perfiles_salida
                  where nivel='Secundaria' and area='Artes Plásticas y Visuales' and grado is null);

insert into public.cat_perfiles_salida (nivel, area, grado, texto)
select 'Secundaria', 'Educación Musical', null, '• Desarrolla la expresión artística y fonética de la voz humana, aplicando habilidades psicomotoras y técnicas básicas de expresión vocal en composiciones musicales artísticas, con sentido de identidad, de principios y valores de convivencia armoniosa, de manera innovadora, creativa y original, comprendiendo las nociones básicas de la teoría musical, la historia musical, los diversos instrumentos musicales de cada contexto y región, interpretando repertorios artísticos variados y relacionados a preservación de las epistemologías ancestrales con la Madre Tierra, con pensamiento crítico reflexivo y propositivo de la expresión musical.'
where not exists (select 1 from public.cat_perfiles_salida
                  where nivel='Secundaria' and area='Educación Musical' and grado is null);

insert into public.cat_perfiles_salida (nivel, area, grado, texto)
select 'Secundaria', 'Educación Física y Deportes', null, '• Realiza actividades físicas de capacidades coordinativas, cualidades condicionales acorde a su edad, fortaleciendo habilidades y destrezas en la manipulación, control de los materiales didácticos técnico – deportivo, con conocimiento teórico - práctico de las actividades lúdico, recreativas y físico deportivas, en intervenciones individuales y de conjunto, manteniendo con prudencia prácticas de hábitos de salud comunitaria en el ejercicio físico y el deporte.'
where not exists (select 1 from public.cat_perfiles_salida
                  where nivel='Secundaria' and area='Educación Física y Deportes' and grado is null);

insert into public.cat_perfiles_salida (nivel, area, grado, texto)
select 'Secundaria', 'Cosmovisiones, Filosofía y Psicología', null, '• Construye un posicionamiento crítico y propositivo ante la realidad, que traduce en una mirada descolonizadora, despatriarcalizadora, debidamente fundamentada, superando las comprensiones antropocéntricas y eurocéntricas, para fortalecer tanto la identidad cultural (intraculturalidad) como su diálogo abierto, constructivo y respetuoso con otras comprensiones y posicionamientos globales y locales de la realidad (interculturalidad).'
where not exists (select 1 from public.cat_perfiles_salida
                  where nivel='Secundaria' and area='Cosmovisiones, Filosofía y Psicología' and grado is null);

insert into public.cat_perfiles_salida (nivel, area, grado, texto)
select 'Secundaria', 'Valores, Espiritualidades y Religiones', null, '• Consolida su identidad espiritual, a partir de las manifestaciones espirituales de las Naciones y Pueblos Indígenas Originarias Campesinas y la diversidad de prácticas religiosas del contexto y del mundo, practicando principios y valores sociocomunitarios, ético y morales que le permitan propiciar el encuentro y diálogo intercultural e interreligioso en la construcción de una sociedad democrática, solidaria, despatriarcalizadora, descolonizadora, inclusiva y libre de violencia.'
where not exists (select 1 from public.cat_perfiles_salida
                  where nivel='Secundaria' and area='Valores, Espiritualidades y Religiones' and grado is null);


-- ── Seed: Primaria (por área) + Inicial (perfil integrado) ──────────────

insert into public.cat_perfiles_salida (nivel, area, grado, texto)
select 'Primaria', 'Valores, Espiritualidades y Religiones', null, '• Interactúa en las relaciones interpersonales de acuerdo con las normas, principios y valores sociocomunitarios, expresando emociones y sentimientos propios orientados a valorar las diversas prácticas espirituales y religiosas de sí mismo y de los otros rechazando prejuicios y estereotipos de violencia y discriminación.'
where not exists (select 1 from public.cat_perfiles_salida
                  where nivel='Primaria' and area='Valores, Espiritualidades y Religiones' and grado is null);

insert into public.cat_perfiles_salida (nivel, area, grado, texto)
select 'Primaria', 'Comunicación y Lenguajes', null, '• Comunica de manera oral y escrita en lengua castellana, originaria y extranjera ideas, sentimientos y pensamientos fundamentados de manera adecuada y coherente, utilizando recursos no verbales y para verbales a partir de la escucha e interpretación de la información de un texto, considerando la situación comunicativa.'
where not exists (select 1 from public.cat_perfiles_salida
                  where nivel='Primaria' and area='Comunicación y Lenguajes' and grado is null);

insert into public.cat_perfiles_salida (nivel, area, grado, texto)
select 'Primaria', 'Artes Plásticas y Visuales', null, '• Demuestra actitudes de compañerismo, respeto, solidaridad, complementariedad y serenidad al igual que conocimientos, aptitudes y destrezas artísticas: motricidad, sensibilidad, creatividad, inventiva y manejo de materiales alternativos, para el desenvolvimiento artístico-cultural e ingenio para la resolución de problemas.'
where not exists (select 1 from public.cat_perfiles_salida
                  where nivel='Primaria' and area='Artes Plásticas y Visuales' and grado is null);

insert into public.cat_perfiles_salida (nivel, area, grado, texto)
select 'Primaria', 'Educación Musical', null, '• Desarrolla capacidades perceptivas, emocionales y cognitivas, desde la imaginación, la interpretación, la creación o la recreación de diversos géneros artísticos, formas y estilos de música respetando ritmo, armonía y melodía.'
where not exists (select 1 from public.cat_perfiles_salida
                  where nivel='Primaria' and area='Educación Musical' and grado is null);

insert into public.cat_perfiles_salida (nivel, area, grado, texto)
select 'Primaria', 'Educación Física y Deportes', null, '• Valora la importancia del deporte, en diferentes disciplinas, actividades recreativas, deportivas con responsabilidad, respeto y equidad, desde la concepción del desarrollo integral de la mente y el cuerpo, estado de salud mental y emocional de carácter formativo y terapéutico, movimiento, pensamiento y sentimiento desde una visión integral holística, desde la comprensión y aplicación de movimientos espacio temporales, coordinación general, hidratación del cuerpo actividades deportivas en general.'
where not exists (select 1 from public.cat_perfiles_salida
                  where nivel='Primaria' and area='Educación Física y Deportes' and grado is null);

insert into public.cat_perfiles_salida (nivel, area, grado, texto)
select 'Primaria', 'Ciencias Naturales', null, '• Protege y preserva toda manifestación de vida, desde una convivencia equilibrada y armónica con la Madre Tierra, resolviendo problemáticas de su contexto a través de la indagación, el desarrollo de prácticas socioambientales, la comprensión de la relación de interdependencia y la toma de decisiones informadas sobre salud integral.'
where not exists (select 1 from public.cat_perfiles_salida
                  where nivel='Primaria' and area='Ciencias Naturales' and grado is null);

insert into public.cat_perfiles_salida (nivel, area, grado, texto)
select 'Primaria', 'Ciencias Sociales', null, '• Asume en su cotidianidad los principios y valores constitucionales; sustenta su posición sobre hechos y acontecimientos históricos, aspectos geográficos y relación del ser humano con la sociedad, con pensamiento crítico y argumentos teóricos, prácticos basados en su realidad experiencial, tomando decisiones razonadas que orientan el horizonte de la justicia social, el respeto y convivencia armónica entre las personas y la Madre Tierra.'
where not exists (select 1 from public.cat_perfiles_salida
                  where nivel='Primaria' and area='Ciencias Sociales' and grado is null);

insert into public.cat_perfiles_salida (nivel, area, grado, texto)
select 'Primaria', 'Matemática', null, '• Analiza y resuelve, con precisión y creatividad, problemas de la vida cotidiana, con el uso de conceptos, procedimientos y operaciones del sistema de números naturales, enteros, racionales, sistemas de medidas, geometría plana, estadística y variación. Recoge, organiza, representa y emite juicios sobre información de fenómenos y situaciones de la vida cotidiana utilizando técnicas, instrumentos básicos de la investigación, así como conceptos, procedimientos y operaciones matemáticos.'
where not exists (select 1 from public.cat_perfiles_salida
                  where nivel='Primaria' and area='Matemática' and grado is null);

insert into public.cat_perfiles_salida (nivel, area, grado, texto)
select 'Primaria', 'Técnica Tecnológica', null, '• Elabora objetos artesanales a partir de la materia prima de su contexto y describe las vocaciones productivas comunitarias e individuales de su región. Comprende las nociones básicas de la robótica empleando las TICs en procesos de indagación para resolver problemáticas, necesidades y/o demandas de la comunidad. Propone estrategias de cuidado y preservación de los recursos naturales, orientado a reducir la contaminación ambiental, para evitar sobreexplotación de los recursos naturales y la deforestación.'
where not exists (select 1 from public.cat_perfiles_salida
                  where nivel='Primaria' and area='Técnica Tecnológica' and grado is null);

insert into public.cat_perfiles_salida (nivel, area, grado, texto)
select 'Inicial', 'Nivel', null, '• Expresa sentimientos, gustos, ideas de forma gestual y oral en lengua castellana, originaria y extranjera utilizando un vocabulario adecuado e incorporando nuevas palabras, a partir de la escucha y comprensión de mensajes simples, consignas, narraciones en situaciones de la vida cotidiana. • Realiza comparaciones entre elementos del contexto según sus atributos de forma, tamaño, color, longitud, uso y cantidad en diversas situaciones de la vida diaria para identificar, ordenar, agrupar y representar. • Reconoce y expresa distintas emociones y sentimientos, estableciendo relaciones de afecto, colaboración, comprensión, que le permiten convivir armónicamente y desarrollar su identidad personal y cultural. • Explora diversos movimientos y posturas al desplazarse, estableciendo relaciones espaciales, de ubicación, coordinación, velocidad, dirección, equilibrio y lateralidad iniciando la estructuración del esquema corporal. • Realiza tareas por sí mismo de higiene personal, vestimenta, alimentación y organización propias de su edad, fortaleciendo sus habilidades motrices, socioemocionales, la expresión de sus ideas y la toma de decisión.'
where not exists (select 1 from public.cat_perfiles_salida
                  where nivel='Inicial' and area='Nivel' and grado is null);
