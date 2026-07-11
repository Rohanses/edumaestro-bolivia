-- ════════════════════════════════════════════════════════════════════
-- OBJETIVOS HOLÍSTICOS — Secundaria · Valores, Espiritualidades y Religiones (18 contextos)
-- ════════════════════════════════════════════════════════════════════
-- CÓMO SE GENERÓ: cada texto se redactó a partir de los títulos de contenidos
-- del contexto (seeds ampliacion-secundaria-valoresespiritualidadesyreligiones-*)
-- y el objetivo holístico de nivel Secundaria, siguiendo el marco SEP/MESCP:
-- 1ª persona plural en presente, integra Ser·Saber·Hacer·Decidir, nombra los
-- ejes del trimestre y cierra con la finalidad ("…para …"). Los 18 pasan el
-- validador de la app (src/lib/objetivoHolistico.js): persona OK · evaluable OK ·
-- 4/4 dimensiones. Como el trimestre tiene 12 temas de clase, el holístico nombra
-- los EJES; al elegir 1-3 temas, holisticoParaTemas() especializa el borrador.
--
-- PRERREQUISITO: migración 2026-06-27-objetivos-holisticos-por-contexto.sql.
-- Idempotente: ON CONFLICT DO NOTHING respeta lo sembrado o editado por el admin.
-- ════════════════════════════════════════════════════════════════════

INSERT INTO public.cat_objetivos_holisticos (nivel, area, grado, trimestre, texto, notas)
VALUES
  ('Secundaria', 'Valores, Espiritualidades y Religiones', '1°', 1,
   'Desarrollamos el respeto por la identidad espiritual y la diversidad religiosa, comprendiendo el desarrollo espiritual del ser humano en sus dimensiones biológica, psicológica, social y espiritual, el encuentro con las deidades de las Tierras Altas y las Tierras Bajas, las religiones monoteístas y el carácter sagrado de la Madre Tierra y sus lugares sagrados, mediante la observación y prácticas de convivencia, para decidir con pensamiento crítico una vida armoniosa en la comunidad.',
   'Borrador derivado del catálogo (objetivo y contenidos del contexto) — revisar.'),
  ('Secundaria', 'Valores, Espiritualidades y Religiones', '1°', 2,
   'Valoramos la reciprocidad y los principios de convivencia de nuestros pueblos, conociendo la práctica del ayni, la minkʼa y la tʼinka, los valores de las Tierras Altas (ama suwa, ama llulla, ama qhilla) y de las Tierras Bajas (mboroaiu, yomboete y yopoepi), las virtudes frente a los antivalores y el diálogo interreligioso, mediante prácticas de resolución pacífica de conflictos, para decidir con pensamiento crítico una convivencia armónica en la comunidad.',
   'Borrador derivado del catálogo (objetivo y contenidos del contexto) — revisar.'),
  ('Secundaria', 'Valores, Espiritualidades y Religiones', '1°', 3,
   'Fortalecemos la responsabilidad y el respeto por la vida frente a las redes sociales, comprendiendo los beneficios y riesgos de la tecnología y las TIC, el cuidado de la información personal, las noticias falsas y la prevención de la violencia digital, la reconciliación y el manejo de las emociones, mediante prácticas de resiliencia y afecto, para decidir con pensamiento crítico nuestra vocación al servicio de la comunidad.',
   'Borrador derivado del catálogo (objetivo y contenidos del contexto) — revisar.'),
  ('Secundaria', 'Valores, Espiritualidades y Religiones', '2°', 1,
   'Promovemos el respeto por la vida y la equidad de género, comprendiendo la prevención de la violencia física, psicológica y sexual, la autoestima frente al individualismo, el consumismo y el hedonismo, el ecocidio y el biocidio que dañan la Madre Tierra, y la meditación, la oración y las ritualidades como diálogo con lo divino, mediante prácticas de contemplación y gratitud, para decidir con pensamiento crítico el cuidado de la vida en la comunidad.',
   'Borrador derivado del catálogo (objetivo y contenidos del contexto) — revisar.'),
  ('Secundaria', 'Valores, Espiritualidades y Religiones', '2°', 2,
   'Valoramos la identidad cultural y espiritual y el respeto por nuestros mayores, conociendo el sentido comunitario del chacha-warmi y del wila masi, la interculturalidad y la laicidad, y a los sabios responsables de las ritualidades (yatiris, amautas, chamanes, kallawayas y autoridades religiosas), mediante prácticas de diálogo intercultural, para decidir con pensamiento crítico la valoración de nuestras raíces en la comunidad.',
   'Borrador derivado del catálogo (objetivo y contenidos del contexto) — revisar.'),
  ('Secundaria', 'Valores, Espiritualidades y Religiones', '2°', 3,
   'Fortalecemos el respeto por la espiritualidad y el sentido cíclico de la vida, comprendiendo el sincretismo religioso en las festividades, las ceremonias del nacimiento y de la muerte, la Pachamama y las advocaciones marianas, los tres mundos Alax, Aka y Manqa Pacha y el encuentro de Todos Santos, mediante prácticas de reflexión sobre el proyecto de vida, para decidir con pensamiento crítico nuestra vocación al servicio de la comunidad.',
   'Borrador derivado del catálogo (objetivo y contenidos del contexto) — revisar.'),
  ('Secundaria', 'Valores, Espiritualidades y Religiones', '3°', 1,
   'Reconocemos el valor de los signos y símbolos religioso-culturales de nuestros pueblos, conociendo la Chakana y el calendario cósmico agrícola andino, el calendario litúrgico cristiano, la espiritualidad y religiosidad de tierras altas y bajas, la mitología indígena y los principios Munay, Yachay y Llamkʼay, mediante el análisis y prácticas de interpretación simbólica, para decidir con pensamiento crítico el respeto por nuestra identidad en la comunidad.',
   'Borrador derivado del catálogo (objetivo y contenidos del contexto) — revisar.'),
  ('Secundaria', 'Valores, Espiritualidades y Religiones', '3°', 2,
   'Desarrollamos los valores y las cualidades para el desarrollo integral del ser humano, comprendiendo las maneras del Ser, Saber, Hacer y Decidir, las dimensiones internas y externas, las inteligencias múltiples, los dones y talentos, y la sexualidad con sus dimensiones desde las NyPIOCs y las religiones, mediante prácticas de descubrimiento vocacional, para decidir con pensamiento crítico y responsabilidad nuestra vida en la comunidad.',
   'Borrador derivado del catálogo (objetivo y contenidos del contexto) — revisar.'),
  ('Secundaria', 'Valores, Espiritualidades y Religiones', '3°', 3,
   'Fortalecemos los valores familiares y el respeto por la equidad de género, comprendiendo la comunicación asertiva y la resolución de conflictos, la despatriarcalización y los estereotipos de género, las nociones de ética y moral, la clasificación de los valores y su relación con la biodiversidad, mediante prácticas de cultura de paz, para decidir con pensamiento crítico una convivencia armónica en la comunidad.',
   'Borrador derivado del catálogo (objetivo y contenidos del contexto) — revisar.'),
  ('Secundaria', 'Valores, Espiritualidades y Religiones', '4°', 1,
   'Asumimos los derechos humanos y la dignidad de las personas con respeto e inclusión, comprendiendo los estereotipos que promueven la discriminación y el racismo, el derecho a la vida, la libertad y la salud, las Leyes 045, 348, 223 y 548, los paradigmas del Vivir Bien y el Qhapaj Ñan, y la seguridad en las redes sociales, mediante prácticas de análisis del marco legal, para decidir con pensamiento crítico el cuidado de la casa común en la comunidad.',
   'Borrador derivado del catálogo (objetivo y contenidos del contexto) — revisar.'),
  ('Secundaria', 'Valores, Espiritualidades y Religiones', '4°', 2,
   'Cultivamos la vocación al servicio y el respeto por la interculturalidad, comprendiendo el compromiso con el proyecto de vida, la diversidad y pluralidad desde las NyPIOCs, la preservación de las tradiciones, la reciprocidad con la Pachamama, el diálogo interreligioso para la paz y las cosmovisiones sobre el origen del universo y el creacionismo, mediante prácticas de diálogo y reflexión, para decidir con pensamiento crítico el servicio a la comunidad.',
   'Borrador derivado del catálogo (objetivo y contenidos del contexto) — revisar.'),
  ('Secundaria', 'Valores, Espiritualidades y Religiones', '4°', 3,
   'Fortalecemos el respeto por la diversidad de creencias y la búsqueda de la trascendencia, comprendiendo el carácter religioso del ser humano, la clasificación de las religiones del mundo, la relación entre ciencia y religión y las prácticas del Lejano Oriente (el confucianismo, el taoísmo y el sintoísmo), mediante el análisis comparativo de las tradiciones, para decidir con pensamiento crítico la convivencia interreligiosa en la comunidad.',
   'Borrador derivado del catálogo (objetivo y contenidos del contexto) — revisar.'),
  ('Secundaria', 'Valores, Espiritualidades y Religiones', '5°', 1,
   'Valoramos el respeto por la diversidad religiosa de la humanidad, conociendo el origen, la doctrina y los libros sagrados del hinduismo y del budismo, el judaísmo con su Dios único, el Tanaj y la Torá, y el islam con el profeta Mahoma, el Corán y sus pilares, mediante el análisis y prácticas de estudio comparado, para decidir con pensamiento crítico el respeto interreligioso en la comunidad.',
   'Borrador derivado del catálogo (objetivo y contenidos del contexto) — revisar.'),
  ('Secundaria', 'Valores, Espiritualidades y Religiones', '5°', 2,
   'Reconocemos el aporte del cristianismo a la cultura y el respeto por la espiritualidad, comprendiendo la vida de Jesús en los evangelios, las primeras comunidades cristianas, la Reforma Protestante y la Contrarreforma, el ecumenismo, las misiones en la colonia y el carácter maternal de la Pachamama, mediante el análisis histórico y prácticas de reflexión, para decidir con pensamiento crítico los valores cristianos en la comunidad.',
   'Borrador derivado del catálogo (objetivo y contenidos del contexto) — revisar.'),
  ('Secundaria', 'Valores, Espiritualidades y Religiones', '5°', 3,
   'Fortalecemos la religiosidad y el respeto por la interculturalidad en Bolivia, comprendiendo la religiosidad popular y sus manifestaciones, las advocaciones marianas, las congregaciones cristianas, el diálogo interreligioso y la construcción de una cultura de paz, mediante prácticas de descubrimiento de la misión personal, para decidir con pensamiento crítico nuestra vocación al servicio de la comunidad.',
   'Borrador derivado del catálogo (objetivo y contenidos del contexto) — revisar.'),
  ('Secundaria', 'Valores, Espiritualidades y Religiones', '6°', 1,
   'Reconocemos las cosmovisiones del Abya Yala y el valor de la ética para la vida, comprendiendo la religiosidad inca, la cosmogonía maya del Popol Vuh y la azteca de los Cinco Soles, la evangelización colonial y el sincretismo, la defensa de los indígenas de Montesinos y Bartolomé de las Casas, la teología de la liberación, la ética profesional y la bioética, mediante el análisis y la elaboración de propuestas frente a los dilemas éticos, para decidir con pensamiento crítico el cuidado de la vida en la comunidad.',
   'Borrador derivado del catálogo (objetivo y contenidos del contexto) — revisar.'),
  ('Secundaria', 'Valores, Espiritualidades y Religiones', '6°', 2,
   'Desarrollamos el proyecto de vida y el liderazgo con respeto y valores al servicio de los demás, comprendiendo el autoconocimiento y el análisis FODA, el establecimiento de metas, la orientación vocacional, profesional y ocupacional, el liderazgo servidor y sus cualidades, y el testimonio de líderes que transformaron su comunidad, mediante prácticas de planificación y compromiso familiar, para decidir con pensamiento crítico nuestra misión en la comunidad.',
   'Borrador derivado del catálogo (objetivo y contenidos del contexto) — revisar.'),
  ('Secundaria', 'Valores, Espiritualidades y Religiones', '6°', 3,
   'Promovemos la investigación y el respeto por la equidad de género, comprendiendo la ciencia y el método científico aplicados a los problemas sociales, los proyectos con impacto social, el protagonismo histórico de la mujer, la despatriarcalización y la prevención de la violencia de género, y los temas de interés social como las adicciones y el medio ambiente, mediante prácticas de investigación comunitaria, para decidir con pensamiento crítico la transformación social en la comunidad.',
   'Borrador derivado del catálogo (objetivo y contenidos del contexto) — revisar.')
ON CONFLICT (nivel, area, grado, trimestre) DO NOTHING;
