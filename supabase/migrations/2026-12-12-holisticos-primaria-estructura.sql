-- ════════════════════════════════════════════════════════════════════
-- OBJETIVOS HOLÍSTICOS — Primaria: 8 bases con estructura reconocible
-- ════════════════════════════════════════════════════════════════════
-- POR QUÉ: el borrador de cada PDC recorta la enumeración del holístico
-- trimestral («…, comprendiendo <temas>, mediante …») a los temas del plan
-- (src/lib/objetivoHolistico.js, holisticoParaTemas). Estas 8 bases estaban
-- redactadas sin ese gerundio, así que el PDC conservaba los temas de otra
-- semana y añadía «a partir de los contenidos …» al final. En 5.° CN T2 la base
-- hablaba de materia y energía cuando el catálogo del trimestre es sobre todo
-- los sistemas del cuerpo humano.
--
-- SEGURO: cada UPDATE sólo cambia la fila si su texto sigue siendo el del seed
-- original; lo que el admin haya editado a mano no se toca. Idempotente.
-- Sólo cambia el borrador de los PDC NUEVOS: los PDC ya guardados no cambian.
-- ════════════════════════════════════════════════════════════════════

UPDATE public.cat_objetivos_holisticos
SET texto = 'Desarrollamos actitudes de respeto por la vida y cuidado de la Madre Tierra, comprendiendo los seres vivos y su diversidad, el cuerpo humano y su cuidado, y el agua, el suelo y el aire, mediante la observación, la experimentación y el diálogo comunitario, para tomar decisiones que fortalezcan la salud y el cuidado de nuestro entorno.'
WHERE nivel = 'Primaria' AND area = 'Ciencias Naturales' AND grado = '3°' AND trimestre = 1
  AND texto = 'Desarrollamos saberes sobre los seres vivos y su diversidad, el cuerpo humano y su cuidado, y el agua, el suelo y el aire de la Madre Tierra, mediante la observación, la experimentación y el diálogo comunitario, con actitudes de respeto por la vida, para tomar decisiones que fortalezcan la salud y el cuidado de nuestro entorno.';

UPDATE public.cat_objetivos_holisticos
SET texto = 'Investigamos con curiosidad y respeto por los saberes propios y de la ciencia, comprendiendo los sistemas circulatorio, digestivo y respiratorio, la materia y sus cambios, la energía y la medicina natural y convencional, mediante la experimentación y el análisis de fenómenos naturales y del cuerpo humano, para tomar decisiones de cuidado de la salud y uso responsable de la energía en nuestra comunidad.'
WHERE nivel = 'Primaria' AND area = 'Ciencias Naturales' AND grado = '5°' AND trimestre = 2
  AND texto = 'Investigamos con curiosidad y responsabilidad las propiedades y los cambios físicos y químicos de la materia, las formas de la energía con la electricidad y el magnetismo, y la Tierra en el universo, mediante la experimentación y el análisis de fenómenos naturales, para tomar decisiones de uso responsable de la energía en nuestra comunidad, valorando los saberes propios y de la ciencia.';

UPDATE public.cat_objetivos_holisticos
SET texto = 'Fortalecemos la identidad y la vida armónica con valores de respeto, reconociendo la organización de la familia, la escuela y el barrio, la diversidad de Bolivia y sus símbolos patrios, mediante el diálogo, los dibujos y prácticas de convivencia, para asumir decisiones que fortalezcan la convivencia en la comunidad.'
WHERE nivel = 'Primaria' AND area = 'Ciencias Sociales' AND grado = '3°' AND trimestre = 1
  AND texto = 'Reconocemos y valoramos la organización de la familia, la escuela y el barrio, y la diversidad de Bolivia, nuestro país, con sus símbolos patrios, mediante el diálogo, los dibujos y prácticas de convivencia, para asumir decisiones que fortalezcan la identidad y la vida armónica en la comunidad.';

UPDATE public.cat_objetivos_holisticos
SET texto = 'Consolidamos la lectoescritura con alegría y valores de convivencia, comprendiendo textos cortos, poemas, rimas y adivinanzas, mediante prácticas lúdicas de lectura y la escritura de nuestras experiencias, para comunicarnos con decisión al concluir el primer año de escolaridad.'
WHERE nivel = 'Primaria' AND area = 'Comunicación y Lenguajes' AND grado = '1°' AND trimestre = 3
  AND texto = 'Consolidamos la lectoescritura con alegría y valores de convivencia: leemos y comprendemos textos cortos, disfrutamos poemas, rimas y adivinanzas, y escribimos nuestras experiencias, mediante prácticas lúdicas de lectura y escritura, para comunicarnos con decisión al concluir el primer grado.';

UPDATE public.cat_objetivos_holisticos
SET texto = 'Disfrutamos la lectura y la escritura con valores de respeto y escucha, comprendiendo poemas, rimas y textos instructivos para seguir y dar instrucciones, mediante la lectura en voz alta y la producción creativa de textos, para comunicarnos con decisión al concluir el segundo año de escolaridad.'
WHERE nivel = 'Primaria' AND area = 'Comunicación y Lenguajes' AND grado = '2°' AND trimestre = 3
  AND texto = 'Disfrutamos y creamos poemas y rimas, comprendemos y producimos textos instructivos para seguir y dar instrucciones, y fortalecemos la comprensión lectora de textos breves, mediante la lectura y la escritura creativa con valores de respeto y escucha, para comunicarnos con decisión al concluir el segundo grado.';

UPDATE public.cat_objetivos_holisticos
SET texto = 'Desarrollamos valores de respeto en la comunicación, comprendiendo la producción de cartas, noticias y cuentos, el sustantivo, el adjetivo y el verbo en la oración, y la lectura de textos expositivos y narrativos, mediante la escritura creativa y la lectura activa, para decidir qué comunicar y fortalecer la convivencia en la comunidad.'
WHERE nivel = 'Primaria' AND area = 'Comunicación y Lenguajes' AND grado = '3°' AND trimestre = 2
  AND texto = 'Desarrollamos la producción de textos propios —cartas, noticias y cuentos—, el conocimiento del sustantivo, el adjetivo y el verbo en la oración, y la comprensión lectora de textos expositivos y narrativos, mediante la escritura creativa y la lectura activa con valores de respeto, para decidir qué comunicar y fortalecer la convivencia en la comunidad.';

UPDATE public.cat_objetivos_holisticos
SET texto = 'Culminamos la primaria fortaleciendo el pensamiento crítico y los valores de trabajo comunitario, comprendiendo la literatura y sus géneros, los textos argumentativos y el periódico escolar, mediante la producción de textos y la elaboración del periódico como proyecto comunicativo, para decidir con autonomía cómo comunicar nuestras ideas a la comunidad.'
WHERE nivel = 'Primaria' AND area = 'Comunicación y Lenguajes' AND grado = '6°' AND trimestre = 3
  AND texto = 'Culminamos la primaria fortaleciendo el pensamiento crítico y los valores de trabajo comunitario: apreciamos la literatura y sus géneros, producimos textos argumentativos para opinar con argumentos, y elaboramos el periódico escolar como proyecto comunicativo, para decidir con autonomía cómo comunicar nuestras ideas a la comunidad.';

UPDATE public.cat_objetivos_holisticos
SET texto = 'Consolidamos el razonamiento matemático con valores de ayuda mutua, comprendiendo los números hasta 100, la suma y la resta hasta 50, y la medición y comparación de objetos del entorno, mediante juegos y prácticas con material concreto, para decidir soluciones a situaciones cotidianas de la comunidad.'
WHERE nivel = 'Primaria' AND area = 'Matemática' AND grado = '1°' AND trimestre = 3
  AND texto = 'Consolidamos el razonamiento matemático del primer grado con valores de ayuda mutua: conocemos los números hasta 100, sumamos y restamos hasta 50, y medimos y comparamos objetos del entorno, mediante juegos y prácticas con material concreto, para decidir soluciones a situaciones cotidianas de la comunidad.';
