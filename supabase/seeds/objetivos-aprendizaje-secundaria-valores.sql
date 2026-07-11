-- ════════════════════════════════════════════════════════════════════
-- OBJETIVOS DE APRENDIZAJE — Secundaria · Valores, Espiritualidades y Religiones
-- 18 contextos (6 grados × 3 trim) × 2 variantes = 36 filas.
-- ════════════════════════════════════════════════════════════════════
-- CÓMO SE GENERÓ: cada objetivo se redactó desde los ejes y títulos de los
-- contenidos del contexto (seeds ampliacion-secundaria-valoresespiritualidades*),
-- siguiendo el estilo de la tabla: variante 1 "Desarrollamos … mediante … para …"
-- (proceso + finalidad) y variante 2 "Practicamos/Analizamos … , gerundio"
-- (aplicación). Ejes tomados del catálogo canónico de la tabla.
--
-- Idempotente sin índice único: INSERT ... WHERE NOT EXISTS por (nivel, area,
-- grado, trimestre, variante). No pisa lo ya sembrado o editado por el admin.
-- ════════════════════════════════════════════════════════════════════

INSERT INTO public.cat_objetivos_aprendizaje (nivel, area, grado, trimestre, num_pdc, texto, variante, ejes, notas)
SELECT 'Secundaria', 'Valores, Espiritualidades y Religiones', '1°', 1, 1, 'Desarrollamos el respeto por la identidad espiritual mediante el estudio de las dimensiones del ser humano, el encuentro con las deidades de las Tierras Altas y Bajas, las religiones monoteístas y el carácter sagrado de la Madre Tierra, para convivir con la diversidad religiosa de nuestros pueblos.', 1, ARRAY['Educación intracultural, intercultural y plurilingüe','Educación para la convivencia con valores sociocomunitarios'], 'Borrador derivado del catálogo (ejes y contenidos del contexto) — revisar.'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_objetivos_aprendizaje
  WHERE nivel='Secundaria' AND area='Valores, Espiritualidades y Religiones' AND grado='1°' AND trimestre=1 AND variante=1);

INSERT INTO public.cat_objetivos_aprendizaje (nivel, area, grado, trimestre, num_pdc, texto, variante, ejes, notas)
SELECT 'Secundaria', 'Valores, Espiritualidades y Religiones', '1°', 1, 1, 'Reconocemos las expresiones de la espiritualidad y los lugares sagrados de las Tierras Altas y Bajas, valorando la diversidad religiosa y la identidad espiritual del ser humano sin discriminación.', 2, ARRAY['Educación intracultural, intercultural y plurilingüe','Educación para la convivencia con valores sociocomunitarios'], 'Borrador derivado del catálogo (ejes y contenidos del contexto) — revisar.'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_objetivos_aprendizaje
  WHERE nivel='Secundaria' AND area='Valores, Espiritualidades y Religiones' AND grado='1°' AND trimestre=1 AND variante=2);

INSERT INTO public.cat_objetivos_aprendizaje (nivel, area, grado, trimestre, num_pdc, texto, variante, ejes, notas)
SELECT 'Secundaria', 'Valores, Espiritualidades y Religiones', '1°', 2, 1, 'Fortalecemos los valores sociocomunitarios mediante los principios de convivencia de nuestros pueblos, la reciprocidad del ayni, los valores de las Tierras Altas y Bajas y las virtudes frente a los antivalores, para resolver los conflictos de forma pacífica en la comunidad.', 1, ARRAY['Educación para la convivencia con valores sociocomunitarios','Educación intracultural, intercultural y plurilingüe'], 'Borrador derivado del catálogo (ejes y contenidos del contexto) — revisar.'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_objetivos_aprendizaje
  WHERE nivel='Secundaria' AND area='Valores, Espiritualidades y Religiones' AND grado='1°' AND trimestre=2 AND variante=1);

INSERT INTO public.cat_objetivos_aprendizaje (nivel, area, grado, trimestre, num_pdc, texto, variante, ejes, notas)
SELECT 'Secundaria', 'Valores, Espiritualidades y Religiones', '1°', 2, 1, 'Practicamos la reciprocidad y las virtudes del respeto, la honestidad y la humildad, asumiendo el diálogo interreligioso y la resolución pacífica de conflictos en la familia, la escuela y la comunidad.', 2, ARRAY['Educación para la convivencia con valores sociocomunitarios','Educación intracultural, intercultural y plurilingüe'], 'Borrador derivado del catálogo (ejes y contenidos del contexto) — revisar.'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_objetivos_aprendizaje
  WHERE nivel='Secundaria' AND area='Valores, Espiritualidades y Religiones' AND grado='1°' AND trimestre=2 AND variante=2);

INSERT INTO public.cat_objetivos_aprendizaje (nivel, area, grado, trimestre, num_pdc, texto, variante, ejes, notas)
SELECT 'Secundaria', 'Valores, Espiritualidades y Religiones', '1°', 3, 1, 'Desarrollamos la responsabilidad frente a la tecnología mediante el análisis de los beneficios y riesgos de las TIC, el cuidado de la información personal, las noticias falsas y la prevención de la violencia digital, para proteger nuestra integridad en las redes sociales.', 1, ARRAY['Educación para la convivencia con valores sociocomunitarios','Educación comunitaria'], 'Borrador derivado del catálogo (ejes y contenidos del contexto) — revisar.'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_objetivos_aprendizaje
  WHERE nivel='Secundaria' AND area='Valores, Espiritualidades y Religiones' AND grado='1°' AND trimestre=3 AND variante=1);

INSERT INTO public.cat_objetivos_aprendizaje (nivel, area, grado, trimestre, num_pdc, texto, variante, ejes, notas)
SELECT 'Secundaria', 'Valores, Espiritualidades y Religiones', '1°', 3, 1, 'Aplicamos habilidades sociales y de resiliencia frente a la adversidad, reconociendo nuestras emociones y la reconciliación, y descubriendo nuestra vocación al servicio de la comunidad.', 2, ARRAY['Educación para la convivencia con valores sociocomunitarios','Educación comunitaria'], 'Borrador derivado del catálogo (ejes y contenidos del contexto) — revisar.'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_objetivos_aprendizaje
  WHERE nivel='Secundaria' AND area='Valores, Espiritualidades y Religiones' AND grado='1°' AND trimestre=3 AND variante=2);

INSERT INTO public.cat_objetivos_aprendizaje (nivel, area, grado, trimestre, num_pdc, texto, variante, ejes, notas)
SELECT 'Secundaria', 'Valores, Espiritualidades y Religiones', '2°', 1, 1, 'Promovemos una vida libre de violencia mediante la prevención de la violencia física, psicológica y sexual, la equidad de género y el fortalecimiento de la autoestima, para afrontar situaciones de riesgo con respeto por uno mismo y por los demás.', 1, ARRAY['Educación para la convivencia con valores sociocomunitarios','Educación en convivencia con la naturaleza y salud comunitaria'], 'Borrador derivado del catálogo (ejes y contenidos del contexto) — revisar.'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_objetivos_aprendizaje
  WHERE nivel='Secundaria' AND area='Valores, Espiritualidades y Religiones' AND grado='2°' AND trimestre=1 AND variante=1);

INSERT INTO public.cat_objetivos_aprendizaje (nivel, area, grado, trimestre, num_pdc, texto, variante, ejes, notas)
SELECT 'Secundaria', 'Valores, Espiritualidades y Religiones', '2°', 1, 1, 'Analizamos los factores que atentan contra la vida comunitaria y la Madre Tierra, como el individualismo, el consumismo y el ecocidio, valorando la meditación, la oración y las ritualidades como diálogo con lo divino.', 2, ARRAY['Educación para la convivencia con valores sociocomunitarios','Educación en convivencia con la naturaleza y salud comunitaria'], 'Borrador derivado del catálogo (ejes y contenidos del contexto) — revisar.'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_objetivos_aprendizaje
  WHERE nivel='Secundaria' AND area='Valores, Espiritualidades y Religiones' AND grado='2°' AND trimestre=1 AND variante=2);

INSERT INTO public.cat_objetivos_aprendizaje (nivel, area, grado, trimestre, num_pdc, texto, variante, ejes, notas)
SELECT 'Secundaria', 'Valores, Espiritualidades y Religiones', '2°', 2, 1, 'Fortalecemos la identidad cultural mediante el sentido comunitario del chacha-warmi y el wila masi, la interculturalidad y la laicidad, y el respeto a las abuelas y abuelos, para valorar a los sabios responsables de las ritualidades en la comunidad.', 1, ARRAY['Educación intracultural, intercultural y plurilingüe','Educación para la convivencia con valores sociocomunitarios'], 'Borrador derivado del catálogo (ejes y contenidos del contexto) — revisar.'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_objetivos_aprendizaje
  WHERE nivel='Secundaria' AND area='Valores, Espiritualidades y Religiones' AND grado='2°' AND trimestre=2 AND variante=1);

INSERT INTO public.cat_objetivos_aprendizaje (nivel, area, grado, trimestre, num_pdc, texto, variante, ejes, notas)
SELECT 'Secundaria', 'Valores, Espiritualidades y Religiones', '2°', 2, 1, 'Reconocemos el papel de los yatiris, amautas, chamanes y kallawayas y de las autoridades religiosas del contexto, asumiendo nuestra identidad religiosa, espiritual y cultural con respeto.', 2, ARRAY['Educación intracultural, intercultural y plurilingüe','Educación para la convivencia con valores sociocomunitarios'], 'Borrador derivado del catálogo (ejes y contenidos del contexto) — revisar.'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_objetivos_aprendizaje
  WHERE nivel='Secundaria' AND area='Valores, Espiritualidades y Religiones' AND grado='2°' AND trimestre=2 AND variante=2);

INSERT INTO public.cat_objetivos_aprendizaje (nivel, area, grado, trimestre, num_pdc, texto, variante, ejes, notas)
SELECT 'Secundaria', 'Valores, Espiritualidades y Religiones', '2°', 3, 1, 'Fortalecemos el respeto por la espiritualidad mediante el sincretismo religioso, las ceremonias del nacimiento y la muerte, la Pachamama y las advocaciones marianas y el sentido cíclico de los tres mundos, para valorar el encuentro de Todos Santos en la comunidad.', 1, ARRAY['Educación intracultural, intercultural y plurilingüe','Educación comunitaria'], 'Borrador derivado del catálogo (ejes y contenidos del contexto) — revisar.'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_objetivos_aprendizaje
  WHERE nivel='Secundaria' AND area='Valores, Espiritualidades y Religiones' AND grado='2°' AND trimestre=3 AND variante=1);

INSERT INTO public.cat_objetivos_aprendizaje (nivel, area, grado, trimestre, num_pdc, texto, variante, ejes, notas)
SELECT 'Secundaria', 'Valores, Espiritualidades y Religiones', '2°', 3, 1, 'Comprendemos el sentido cíclico de la vida y la muerte en las NyPIOCs, elaborando nuestro proyecto de vida a partir del autoconocimiento y la vocación al servicio.', 2, ARRAY['Educación intracultural, intercultural y plurilingüe','Educación comunitaria'], 'Borrador derivado del catálogo (ejes y contenidos del contexto) — revisar.'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_objetivos_aprendizaje
  WHERE nivel='Secundaria' AND area='Valores, Espiritualidades y Religiones' AND grado='2°' AND trimestre=3 AND variante=2);

INSERT INTO public.cat_objetivos_aprendizaje (nivel, area, grado, trimestre, num_pdc, texto, variante, ejes, notas)
SELECT 'Secundaria', 'Valores, Espiritualidades y Religiones', '3°', 1, 1, 'Reconocemos los signos y símbolos religioso-culturales mediante la Chakana, el calendario cósmico agrícola andino y el calendario litúrgico cristiano, la espiritualidad de tierras altas y bajas y la mitología indígena, para valorar nuestra identidad cultural.', 1, ARRAY['Educación intracultural, intercultural y plurilingüe','Educación en convivencia con la naturaleza y salud comunitaria'], 'Borrador derivado del catálogo (ejes y contenidos del contexto) — revisar.'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_objetivos_aprendizaje
  WHERE nivel='Secundaria' AND area='Valores, Espiritualidades y Religiones' AND grado='3°' AND trimestre=1 AND variante=1);

INSERT INTO public.cat_objetivos_aprendizaje (nivel, area, grado, trimestre, num_pdc, texto, variante, ejes, notas)
SELECT 'Secundaria', 'Valores, Espiritualidades y Religiones', '3°', 1, 1, 'Interpretamos los principios del ser humano Munay, Yachay y Llamkʼay y los lugares sagrados Uywiri, Ajayus y Jichi, conociendo la concepción del ser humano desde las NyPIOCs.', 2, ARRAY['Educación intracultural, intercultural y plurilingüe','Educación en convivencia con la naturaleza y salud comunitaria'], 'Borrador derivado del catálogo (ejes y contenidos del contexto) — revisar.'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_objetivos_aprendizaje
  WHERE nivel='Secundaria' AND area='Valores, Espiritualidades y Religiones' AND grado='3°' AND trimestre=1 AND variante=2);

INSERT INTO public.cat_objetivos_aprendizaje (nivel, area, grado, trimestre, num_pdc, texto, variante, ejes, notas)
SELECT 'Secundaria', 'Valores, Espiritualidades y Religiones', '3°', 2, 1, 'Desarrollamos los valores para el desarrollo integral mediante las maneras del Ser, Saber, Hacer y Decidir, las dimensiones internas y externas y las inteligencias múltiples, para descubrir nuestros dones y vocación al servicio de la comunidad.', 1, ARRAY['Educación para la convivencia con valores sociocomunitarios','Educación comunitaria'], 'Borrador derivado del catálogo (ejes y contenidos del contexto) — revisar.'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_objetivos_aprendizaje
  WHERE nivel='Secundaria' AND area='Valores, Espiritualidades y Religiones' AND grado='3°' AND trimestre=2 AND variante=1);

INSERT INTO public.cat_objetivos_aprendizaje (nivel, area, grado, trimestre, num_pdc, texto, variante, ejes, notas)
SELECT 'Secundaria', 'Valores, Espiritualidades y Religiones', '3°', 2, 1, 'Analizamos la sexualidad y sus dimensiones desde las NyPIOCs y las religiones, asumiendo decisiones responsables para nuestro desarrollo integral.', 2, ARRAY['Educación para la convivencia con valores sociocomunitarios','Educación comunitaria'], 'Borrador derivado del catálogo (ejes y contenidos del contexto) — revisar.'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_objetivos_aprendizaje
  WHERE nivel='Secundaria' AND area='Valores, Espiritualidades y Religiones' AND grado='3°' AND trimestre=2 AND variante=2);

INSERT INTO public.cat_objetivos_aprendizaje (nivel, area, grado, trimestre, num_pdc, texto, variante, ejes, notas)
SELECT 'Secundaria', 'Valores, Espiritualidades y Religiones', '3°', 3, 1, 'Fortalecemos los valores familiares mediante la comunicación asertiva, la resolución de conflictos y la cultura de paz, la despatriarcalización y la equidad de género, para convivir con derechos y deberes en la comunidad.', 1, ARRAY['Educación para la convivencia con valores sociocomunitarios','Educación comunitaria'], 'Borrador derivado del catálogo (ejes y contenidos del contexto) — revisar.'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_objetivos_aprendizaje
  WHERE nivel='Secundaria' AND area='Valores, Espiritualidades y Religiones' AND grado='3°' AND trimestre=3 AND variante=1);

INSERT INTO public.cat_objetivos_aprendizaje (nivel, area, grado, trimestre, num_pdc, texto, variante, ejes, notas)
SELECT 'Secundaria', 'Valores, Espiritualidades y Religiones', '3°', 3, 1, 'Aplicamos las nociones de ética y moral y la clasificación de los valores, asumiendo la transparencia, la honradez y el cuidado de la biodiversidad.', 2, ARRAY['Educación para la convivencia con valores sociocomunitarios','Educación comunitaria'], 'Borrador derivado del catálogo (ejes y contenidos del contexto) — revisar.'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_objetivos_aprendizaje
  WHERE nivel='Secundaria' AND area='Valores, Espiritualidades y Religiones' AND grado='3°' AND trimestre=3 AND variante=2);

INSERT INTO public.cat_objetivos_aprendizaje (nivel, area, grado, trimestre, num_pdc, texto, variante, ejes, notas)
SELECT 'Secundaria', 'Valores, Espiritualidades y Religiones', '4°', 1, 1, 'Asumimos los derechos humanos y la dignidad de las personas mediante el análisis de los estereotipos que generan discriminación y racismo, las Leyes 045, 348, 223 y 548 y los paradigmas del Vivir Bien, para promover la inclusión social.', 1, ARRAY['Educación para la convivencia con valores sociocomunitarios','Educación inclusiva'], 'Borrador derivado del catálogo (ejes y contenidos del contexto) — revisar.'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_objetivos_aprendizaje
  WHERE nivel='Secundaria' AND area='Valores, Espiritualidades y Religiones' AND grado='4°' AND trimestre=1 AND variante=1);

INSERT INTO public.cat_objetivos_aprendizaje (nivel, area, grado, trimestre, num_pdc, texto, variante, ejes, notas)
SELECT 'Secundaria', 'Valores, Espiritualidades y Religiones', '4°', 1, 1, 'Practicamos el respeto y el cuidado de la casa común, reconociendo el derecho a la vida, la libertad y la salud y la seguridad informática en las redes sociales.', 2, ARRAY['Educación para la convivencia con valores sociocomunitarios','Educación inclusiva'], 'Borrador derivado del catálogo (ejes y contenidos del contexto) — revisar.'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_objetivos_aprendizaje
  WHERE nivel='Secundaria' AND area='Valores, Espiritualidades y Religiones' AND grado='4°' AND trimestre=1 AND variante=2);

INSERT INTO public.cat_objetivos_aprendizaje (nivel, area, grado, trimestre, num_pdc, texto, variante, ejes, notas)
SELECT 'Secundaria', 'Valores, Espiritualidades y Religiones', '4°', 2, 1, 'Cultivamos la vocación al servicio mediante la interculturalidad, la diversidad y pluralidad de las NyPIOCs, la preservación de las tradiciones y la reciprocidad con la Pachamama, para fortalecer el compromiso con nuestro proyecto de vida.', 1, ARRAY['Educación intracultural, intercultural y plurilingüe','Educación comunitaria'], 'Borrador derivado del catálogo (ejes y contenidos del contexto) — revisar.'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_objetivos_aprendizaje
  WHERE nivel='Secundaria' AND area='Valores, Espiritualidades y Religiones' AND grado='4°' AND trimestre=2 AND variante=1);

INSERT INTO public.cat_objetivos_aprendizaje (nivel, area, grado, trimestre, num_pdc, texto, variante, ejes, notas)
SELECT 'Secundaria', 'Valores, Espiritualidades y Religiones', '4°', 2, 1, 'Analizamos el diálogo interreligioso para la paz y las cosmovisiones sobre el origen del universo y el creacionismo, valorando los elementos comunes de las tradiciones sobre la creación.', 2, ARRAY['Educación intracultural, intercultural y plurilingüe','Educación comunitaria'], 'Borrador derivado del catálogo (ejes y contenidos del contexto) — revisar.'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_objetivos_aprendizaje
  WHERE nivel='Secundaria' AND area='Valores, Espiritualidades y Religiones' AND grado='4°' AND trimestre=2 AND variante=2);

INSERT INTO public.cat_objetivos_aprendizaje (nivel, area, grado, trimestre, num_pdc, texto, variante, ejes, notas)
SELECT 'Secundaria', 'Valores, Espiritualidades y Religiones', '4°', 3, 1, 'Fortalecemos el respeto por la diversidad de creencias mediante el estudio del carácter religioso del ser humano, la clasificación de las religiones del mundo y la relación entre ciencia y religión, para dialogar con las tradiciones del Lejano Oriente.', 1, ARRAY['Educación para la convivencia con valores sociocomunitarios','Educación intracultural, intercultural y plurilingüe'], 'Borrador derivado del catálogo (ejes y contenidos del contexto) — revisar.'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_objetivos_aprendizaje
  WHERE nivel='Secundaria' AND area='Valores, Espiritualidades y Religiones' AND grado='4°' AND trimestre=3 AND variante=1);

INSERT INTO public.cat_objetivos_aprendizaje (nivel, area, grado, trimestre, num_pdc, texto, variante, ejes, notas)
SELECT 'Secundaria', 'Valores, Espiritualidades y Religiones', '4°', 3, 1, 'Comprendemos las prácticas religiosas del confucianismo, el taoísmo y el sintoísmo, reconociendo la búsqueda de la trascendencia y el Ser Supremo en las religiones.', 2, ARRAY['Educación para la convivencia con valores sociocomunitarios','Educación intracultural, intercultural y plurilingüe'], 'Borrador derivado del catálogo (ejes y contenidos del contexto) — revisar.'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_objetivos_aprendizaje
  WHERE nivel='Secundaria' AND area='Valores, Espiritualidades y Religiones' AND grado='4°' AND trimestre=3 AND variante=2);

INSERT INTO public.cat_objetivos_aprendizaje (nivel, area, grado, trimestre, num_pdc, texto, variante, ejes, notas)
SELECT 'Secundaria', 'Valores, Espiritualidades y Religiones', '5°', 1, 1, 'Valoramos el respeto por la diversidad religiosa mediante el estudio del hinduismo y el budismo, con su doctrina y libros sagrados, y del judaísmo y el islam, con su Dios único y sus pilares, para convivir con las grandes religiones de la humanidad.', 1, ARRAY['Educación intracultural, intercultural y plurilingüe','Educación para la convivencia con valores sociocomunitarios'], 'Borrador derivado del catálogo (ejes y contenidos del contexto) — revisar.'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_objetivos_aprendizaje
  WHERE nivel='Secundaria' AND area='Valores, Espiritualidades y Religiones' AND grado='5°' AND trimestre=1 AND variante=1);

INSERT INTO public.cat_objetivos_aprendizaje (nivel, area, grado, trimestre, num_pdc, texto, variante, ejes, notas)
SELECT 'Secundaria', 'Valores, Espiritualidades y Religiones', '5°', 1, 1, 'Comprendemos la doctrina, los ritos y las tradiciones del hinduismo, el budismo, el judaísmo y el islam, reconociendo el respeto a la vida y los valores compartidos por las religiones.', 2, ARRAY['Educación intracultural, intercultural y plurilingüe','Educación para la convivencia con valores sociocomunitarios'], 'Borrador derivado del catálogo (ejes y contenidos del contexto) — revisar.'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_objetivos_aprendizaje
  WHERE nivel='Secundaria' AND area='Valores, Espiritualidades y Religiones' AND grado='5°' AND trimestre=1 AND variante=2);

INSERT INTO public.cat_objetivos_aprendizaje (nivel, area, grado, trimestre, num_pdc, texto, variante, ejes, notas)
SELECT 'Secundaria', 'Valores, Espiritualidades y Religiones', '5°', 2, 1, 'Reconocemos el aporte del cristianismo mediante la vida de Jesús en los evangelios, las primeras comunidades cristianas, la Reforma Protestante y la Contrarreforma, para valorar el ecumenismo y los valores cristianos en la comunidad.', 1, ARRAY['Educación intracultural, intercultural y plurilingüe','Educación para la convivencia con valores sociocomunitarios'], 'Borrador derivado del catálogo (ejes y contenidos del contexto) — revisar.'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_objetivos_aprendizaje
  WHERE nivel='Secundaria' AND area='Valores, Espiritualidades y Religiones' AND grado='5°' AND trimestre=2 AND variante=1);

INSERT INTO public.cat_objetivos_aprendizaje (nivel, area, grado, trimestre, num_pdc, texto, variante, ejes, notas)
SELECT 'Secundaria', 'Valores, Espiritualidades y Religiones', '5°', 2, 1, 'Analizamos las misiones y reducciones en la colonia y el carácter femenino y maternal de la Pachamama, comprendiendo la espiritualidad y la teología cristiana en su historia.', 2, ARRAY['Educación intracultural, intercultural y plurilingüe','Educación para la convivencia con valores sociocomunitarios'], 'Borrador derivado del catálogo (ejes y contenidos del contexto) — revisar.'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_objetivos_aprendizaje
  WHERE nivel='Secundaria' AND area='Valores, Espiritualidades y Religiones' AND grado='5°' AND trimestre=2 AND variante=2);

INSERT INTO public.cat_objetivos_aprendizaje (nivel, area, grado, trimestre, num_pdc, texto, variante, ejes, notas)
SELECT 'Secundaria', 'Valores, Espiritualidades y Religiones', '5°', 3, 1, 'Fortalecemos la religiosidad y la interculturalidad en Bolivia mediante la religiosidad popular, las advocaciones marianas y las congregaciones cristianas, para construir el diálogo interreligioso y una cultura de paz.', 1, ARRAY['Educación comunitaria','Educación para la convivencia con valores sociocomunitarios'], 'Borrador derivado del catálogo (ejes y contenidos del contexto) — revisar.'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_objetivos_aprendizaje
  WHERE nivel='Secundaria' AND area='Valores, Espiritualidades y Religiones' AND grado='5°' AND trimestre=3 AND variante=1);

INSERT INTO public.cat_objetivos_aprendizaje (nivel, area, grado, trimestre, num_pdc, texto, variante, ejes, notas)
SELECT 'Secundaria', 'Valores, Espiritualidades y Religiones', '5°', 3, 1, 'Descubrimos nuestra misión personal y la vocación como don al servicio de la comunidad, desarrollando nuestros talentos, capacidades y proyecto de vida.', 2, ARRAY['Educación comunitaria','Educación para la convivencia con valores sociocomunitarios'], 'Borrador derivado del catálogo (ejes y contenidos del contexto) — revisar.'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_objetivos_aprendizaje
  WHERE nivel='Secundaria' AND area='Valores, Espiritualidades y Religiones' AND grado='5°' AND trimestre=3 AND variante=2);

INSERT INTO public.cat_objetivos_aprendizaje (nivel, area, grado, trimestre, num_pdc, texto, variante, ejes, notas)
SELECT 'Secundaria', 'Valores, Espiritualidades y Religiones', '6°', 1, 1, 'Reconocemos las cosmovisiones del Abya Yala mediante la religiosidad inca, la cosmogonía maya y azteca, la evangelización colonial y el sincretismo, para valorar la defensa de los pueblos indígenas y la teología de la liberación.', 1, ARRAY['Educación intracultural, intercultural y plurilingüe','Educación para la convivencia con valores sociocomunitarios'], 'Borrador derivado del catálogo (ejes y contenidos del contexto) — revisar.'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_objetivos_aprendizaje
  WHERE nivel='Secundaria' AND area='Valores, Espiritualidades y Religiones' AND grado='6°' AND trimestre=1 AND variante=1);

INSERT INTO public.cat_objetivos_aprendizaje (nivel, area, grado, trimestre, num_pdc, texto, variante, ejes, notas)
SELECT 'Secundaria', 'Valores, Espiritualidades y Religiones', '6°', 1, 1, 'Aplicamos los principios de la ética profesional y la bioética, analizando dilemas actuales como la eutanasia, la clonación y el aborto para el cuidado de la vida.', 2, ARRAY['Educación intracultural, intercultural y plurilingüe','Educación para la convivencia con valores sociocomunitarios'], 'Borrador derivado del catálogo (ejes y contenidos del contexto) — revisar.'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_objetivos_aprendizaje
  WHERE nivel='Secundaria' AND area='Valores, Espiritualidades y Religiones' AND grado='6°' AND trimestre=1 AND variante=2);

INSERT INTO public.cat_objetivos_aprendizaje (nivel, area, grado, trimestre, num_pdc, texto, variante, ejes, notas)
SELECT 'Secundaria', 'Valores, Espiritualidades y Religiones', '6°', 2, 1, 'Desarrollamos nuestro proyecto de vida mediante el autoconocimiento, el análisis FODA, el establecimiento de metas y la orientación vocacional, para asumir un liderazgo al servicio de la comunidad.', 1, ARRAY['Educación comunitaria','Educación para la convivencia con valores sociocomunitarios'], 'Borrador derivado del catálogo (ejes y contenidos del contexto) — revisar.'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_objetivos_aprendizaje
  WHERE nivel='Secundaria' AND area='Valores, Espiritualidades y Religiones' AND grado='6°' AND trimestre=2 AND variante=1);

INSERT INTO public.cat_objetivos_aprendizaje (nivel, area, grado, trimestre, num_pdc, texto, variante, ejes, notas)
SELECT 'Secundaria', 'Valores, Espiritualidades y Religiones', '6°', 2, 1, 'Reconocemos las características del líder servidor y el testimonio de líderes que transformaron su comunidad, elaborando y presentando nuestro proyecto de vida con compromiso familiar.', 2, ARRAY['Educación comunitaria','Educación para la convivencia con valores sociocomunitarios'], 'Borrador derivado del catálogo (ejes y contenidos del contexto) — revisar.'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_objetivos_aprendizaje
  WHERE nivel='Secundaria' AND area='Valores, Espiritualidades y Religiones' AND grado='6°' AND trimestre=2 AND variante=2);

INSERT INTO public.cat_objetivos_aprendizaje (nivel, area, grado, trimestre, num_pdc, texto, variante, ejes, notas)
SELECT 'Secundaria', 'Valores, Espiritualidades y Religiones', '6°', 3, 1, 'Promovemos la investigación mediante el método científico aplicado a los problemas sociales y el diseño de proyectos con impacto social, para transformar la realidad de nuestra comunidad.', 1, ARRAY['Educación comunitaria','Educación para la convivencia con valores sociocomunitarios'], 'Borrador derivado del catálogo (ejes y contenidos del contexto) — revisar.'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_objetivos_aprendizaje
  WHERE nivel='Secundaria' AND area='Valores, Espiritualidades y Religiones' AND grado='6°' AND trimestre=3 AND variante=1);

INSERT INTO public.cat_objetivos_aprendizaje (nivel, area, grado, trimestre, num_pdc, texto, variante, ejes, notas)
SELECT 'Secundaria', 'Valores, Espiritualidades y Religiones', '6°', 3, 1, 'Analizamos el protagonismo histórico de la mujer y el aporte de las bolivianas a la igualdad, asumiendo la despatriarcalización y la prevención de la violencia de género.', 2, ARRAY['Educación comunitaria','Educación para la convivencia con valores sociocomunitarios'], 'Borrador derivado del catálogo (ejes y contenidos del contexto) — revisar.'
WHERE NOT EXISTS (SELECT 1 FROM public.cat_objetivos_aprendizaje
  WHERE nivel='Secundaria' AND area='Valores, Espiritualidades y Religiones' AND grado='6°' AND trimestre=3 AND variante=2);
