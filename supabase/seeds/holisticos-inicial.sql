-- ════════════════════════════════════════════════════════════════════
-- OBJETIVOS HOLÍSTICOS — Inicial (4 campos × 2 años × 3 trimestres = 24 contextos)
-- ════════════════════════════════════════════════════════════════════
-- CÓMO SE GENERÓ: cada texto se redactó a partir del objetivo de aprendizaje
-- (variante 1) y los títulos de contenidos del contexto en los seeds
-- iteracion-1a…1f, siguiendo el marco SEP/MESCP: 1ª persona plural en
-- presente, integra Ser·Saber·Hacer·Decidir, nombra los temas del trimestre y
-- cierra con la finalidad ("…para …"). Todos pasan el validador de la app
-- (src/lib/objetivoHolistico.js): persona OK · evaluable OK · temas completos ·
-- 4/4 dimensiones.
--
-- PRERREQUISITO: migración 2026-06-27-objetivos-holisticos-por-contexto.sql
-- (crea cat_objetivos_holisticos). Idempotente: ON CONFLICT DO NOTHING respeta
-- lo ya sembrado o editado por el admin.
-- ════════════════════════════════════════════════════════════════════

INSERT INTO public.cat_objetivos_holisticos (nivel, area, grado, trimestre, texto, notas)
VALUES
  ('Inicial', 'Ciencia Tecnología y Producción', '1°', 1,
   'Desarrollamos la curiosidad y el respeto por el entorno, conociendo los atributos de los objetos, el conteo y la cantidad con elementos del lugar, y explorando el entorno tecnológico y natural, mediante el juego y la manipulación práctica de materiales, para decidir con confianza nuestras primeras soluciones en la comunidad.',
   'Borrador derivado del catálogo (objetivo y contenidos del contexto) — revisar.'),
  ('Inicial', 'Ciencia Tecnología y Producción', '1°', 2,
   'Valoramos el orden y el respeto por el trabajo de todos, conociendo las nociones de espacio y tiempo, contamos hasta 10, y descubrimos figuras, formas y patrones en nuestro entorno, mediante juegos y prácticas con material concreto, para decidir usar los números y las formas en la vida de la comunidad.',
   'Borrador derivado del catálogo (objetivo y contenidos del contexto) — revisar.'),
  ('Inicial', 'Ciencia Tecnología y Producción', '1°', 3,
   'Fortalecemos la confianza y el respeto al trabajar juntos, resolvemos problemas con números, medimos nuestro mundo con unidades sencillas, y conocemos la tecnología que nos ayuda cada día, mediante juegos y prácticas con materiales del entorno, para decidir soluciones sencillas en la familia y la comunidad.',
   'Borrador derivado del catálogo (objetivo y contenidos del contexto) — revisar.'),
  ('Inicial', 'Ciencia Tecnología y Producción', '2°', 1,
   'Desarrollamos la curiosidad y el respeto por el entorno, conociendo los números y las cantidades, clasificamos y comparamos objetos, y exploramos y descubrimos el entorno, mediante juegos y prácticas con material concreto, para decidir con autonomía nuestras primeras soluciones en la comunidad.',
   'Borrador derivado del catálogo (objetivo y contenidos del contexto) — revisar.'),
  ('Inicial', 'Ciencia Tecnología y Producción', '2°', 2,
   'Valoramos la constancia y el respeto por el trabajo compartido, contamos hasta 20, medimos y comparamos objetos y el tiempo, y exploramos y usamos la tecnología con cuidado, mediante juegos y prácticas cotidianas, para decidir y conocer soluciones sencillas para la vida de la comunidad.',
   'Borrador derivado del catálogo (objetivo y contenidos del contexto) — revisar.'),
  ('Inicial', 'Ciencia Tecnología y Producción', '2°', 3,
   'Fortalecemos la confianza y el respeto por lo que aprendemos, sumamos y quitamos con material concreto, conocemos figuras, formas y medidas, y descubrimos la ciencia y la tecnología en nuestra vida, mediante juegos y prácticas diarias, para decidir con autonomía nuestro paso a la primaria aportando a la comunidad.',
   'Borrador derivado del catálogo (objetivo y contenidos del contexto) — revisar.'),
  ('Inicial', 'Comunidad y Sociedad', '1°', 1,
   'Fortalecemos los valores de convivencia y el respeto al escucharnos, conociendo las formas naturales del lenguaje oral, las representaciones plásticas espontáneas, las canciones y rondas musicales, y el movimiento corporal con desplazamientos, mediante el juego, el canto y la producción de nuestros primeros trabajos, para expresarnos con seguridad y decidir participar en la familia y la comunidad.',
   'Borrador derivado del catálogo (objetivo y contenidos del contexto) — revisar.'),
  ('Inicial', 'Comunidad y Sociedad', '1°', 2,
   'Valoramos la palabra y la creatividad con respeto por los demás, disfrutando cuentos, narraciones y descripciones, conociendo la magia de los colores con sus mezclas, explorando instrumentos, sonidos y ritmos, y coordinando nuestro cuerpo con la motricidad fina y gruesa, mediante técnicas y juegos prácticos, para expresar lo que sentimos y decidir crear junto a la comunidad.',
   'Borrador derivado del catálogo (objetivo y contenidos del contexto) — revisar.'),
  ('Inicial', 'Comunidad y Sociedad', '1°', 3,
   'Fortalecemos nuestra identidad cultural y el respeto por la Madre Tierra, conociendo nuestras primeras letras, creando arte con la naturaleza y el reciclaje, y disfrutando las danzas, la música y los juegos tradicionales de Bolivia con mucho movimiento, mediante la práctica y la producción de trabajos propios, para decidir expresarnos con alegría en la familia y la comunidad.',
   'Borrador derivado del catálogo (objetivo y contenidos del contexto) — revisar.'),
  ('Inicial', 'Comunidad y Sociedad', '2°', 1,
   'Valoramos la escucha y el respeto en la comunicación, conociendo los sonidos y las palabras con la conciencia fonológica, practicando líneas, trazos y grafomotricidad, disfrutando la música, el ritmo y el canto, y ubicando nuestro cuerpo en el espacio con la lateralidad, mediante juegos y producciones propias, para decidir expresarnos con confianza en la comunidad.',
   'Borrador derivado del catálogo (objetivo y contenidos del contexto) — revisar.'),
  ('Inicial', 'Comunidad y Sociedad', '2°', 2,
   'Fortalecemos la confianza y el respeto por el trabajo de todos, conociendo las sílabas y nuestras primeras palabras, creando con colores y formas, expresándonos con la danza y el cuerpo, y afinando la motricidad fina con la coordinación, mediante la práctica y la producción de trabajos creativos, para decidir comunicar nuestras ideas en la familia y la comunidad.',
   'Borrador derivado del catálogo (objetivo y contenidos del contexto) — revisar.'),
  ('Inicial', 'Comunidad y Sociedad', '2°', 3,
   'Valoramos nuestra identidad y el respeto por los demás, leyendo y comprendiendo palabras y oraciones, creando y expresándonos con el arte, disfrutando la música, la danza y los juegos tradicionales, y moviendo nuestro cuerpo coordinado y seguro, mediante la práctica diaria y la producción de trabajos propios, para decidir con confianza nuestro paso a la primaria junto a la comunidad.',
   'Borrador derivado del catálogo (objetivo y contenidos del contexto) — revisar.'),
  ('Inicial', 'Cosmos y Pensamiento', '1°', 1,
   'Fortalecemos nuestra identidad y autoestima conociendo nuestro nombre, nuestro derecho a la identidad y a la familia, practicando los valores sociocomunitarios en las relaciones interpersonales y la convivencia armónica con autonomía, mediante juegos y rondas en el aula, para decidir y convivir con cariño y respeto en la familia y la comunidad.',
   'Borrador derivado del catálogo (objetivo y contenidos del contexto) — revisar.'),
  ('Inicial', 'Cosmos y Pensamiento', '1°', 2,
   'Cultivamos el respeto y la gratitud a la Madre Tierra, reconociendo nuestras emociones y aprendiendo a expresarlas, y valorando a nuestra familia y nuestra comunidad, mediante juegos, cuentos y prácticas de cariño, para decidir formas de convivir en armonía con los demás y con la naturaleza.',
   'Borrador derivado del catálogo (objetivo y contenidos del contexto) — revisar.'),
  ('Inicial', 'Cosmos y Pensamiento', '1°', 3,
   'Fortalecemos nuestra identidad y el amor por nuestra cultura, conociendo cómo ser autónomos y responsables, conviviendo y cooperando en el aula y la familia, mediante juegos y prácticas sencillas de cada día, para decidir con seguridad y respeto nuestros primeros pasos en la comunidad.',
   'Borrador derivado del catálogo (objetivo y contenidos del contexto) — revisar.'),
  ('Inicial', 'Cosmos y Pensamiento', '2°', 1,
   'Valoramos quiénes somos y nuestros derechos, construimos juntos las normas para convivir, y reconocemos y manejamos nuestras emociones, mediante juegos, asambleas del aula y prácticas de buen trato, para decidir con autonomía y respeto cómo convivimos en la familia y la comunidad.',
   'Borrador derivado del catálogo (objetivo y contenidos del contexto) — revisar.'),
  ('Inicial', 'Cosmos y Pensamiento', '2°', 2,
   'Cultivamos la gratitud y la espiritualidad con la Madre Tierra, valorando a nuestra familia y nuestra comunidad, y conociendo cómo ser autónomos y responsables, mediante rituales sencillos de agradecimiento y prácticas cotidianas de cuidado, para decidir con cariño y respeto cómo aportamos en casa y en el aula.',
   'Borrador derivado del catálogo (objetivo y contenidos del contexto) — revisar.'),
  ('Inicial', 'Cosmos y Pensamiento', '2°', 3,
   'Fortalecemos nuestra identidad y el respeto por la diversidad de Bolivia, conviviendo y cooperando en democracia dentro del aula, y reconociendo que ya somos grandes y estamos listos para nuevos retos, mediante juegos cooperativos y prácticas de despedida del nivel, para decidir con autonomía y alegría nuestro paso a la primaria junto a la comunidad.',
   'Borrador derivado del catálogo (objetivo y contenidos del contexto) — revisar.'),
  ('Inicial', 'Vida Tierra Territorio', '1°', 1,
   'Practicamos el respeto y el cariño por la vida, conociendo nuestro cuerpo y la higiene personal, la alimentación saludable y nutritiva, y el cuidado del agua y de la Madre Tierra, mediante hábitos diarios y juegos en el aula, para decidir cuidarnos y cuidar la naturaleza en la familia y la comunidad.',
   'Borrador derivado del catálogo (objetivo y contenidos del contexto) — revisar.'),
  ('Inicial', 'Vida Tierra Territorio', '1°', 2,
   'Cultivamos el respeto y el cariño por los seres vivos, conociendo los animales de nuestro entorno, las plantas y el cuidado de la vida, y el clima con los fenómenos naturales, mediante la observación y prácticas sencillas de cuidado, para decidir proteger a los seres de la Madre Tierra en la comunidad.',
   'Borrador derivado del catálogo (objetivo y contenidos del contexto) — revisar.'),
  ('Inicial', 'Vida Tierra Territorio', '1°', 3,
   'Fortalecemos el amor por Bolivia y el respeto por la vida, conociendo cómo cuidar nuestra salud y nuestra seguridad, los paisajes de nuestra Bolivia y las formas de cuidar la Madre Tierra, mediante hábitos practicados cada día y paseos de observación, para decidir proteger nuestro cuerpo y nuestro entorno en la comunidad.',
   'Borrador derivado del catálogo (objetivo y contenidos del contexto) — revisar.'),
  ('Inicial', 'Vida Tierra Territorio', '2°', 1,
   'Valoramos la vida y el respeto por nuestro cuerpo, conociendo cómo cuidarlo, a los seres vivos de nuestro entorno, y el agua, el aire y el sol como elementos de la vida, mediante la observación y prácticas diarias de cuidado, para decidir en familia y comunidad cómo proteger la salud y la Madre Tierra.',
   'Borrador derivado del catálogo (objetivo y contenidos del contexto) — revisar.'),
  ('Inicial', 'Vida Tierra Territorio', '2°', 2,
   'Cultivamos el respeto y el asombro por la vida, conociendo nuestro cuerpo por dentro y su cuidado, las partes y necesidades de las plantas, y los animales con sus características, mediante la observación, la exploración y prácticas de cuidado, para decidir proteger la salud y a los seres vivos de la comunidad.',
   'Borrador derivado del catálogo (objetivo y contenidos del contexto) — revisar.'),
  ('Inicial', 'Vida Tierra Territorio', '2°', 3,
   'Fortalecemos el respeto por la vida y el amor por nuestra tierra, conociendo cómo cuidar nuestra salud y nuestra seguridad, los ecosistemas y paisajes de Bolivia, y las maneras de cuidar la Madre Tierra, mediante hábitos practicados a diario y proyectos sencillos de cuidado, para decidir proteger la naturaleza en la familia y la comunidad.',
   'Borrador derivado del catálogo (objetivo y contenidos del contexto) — revisar.')
ON CONFLICT (nivel, area, grado, trimestre) DO NOTHING;
