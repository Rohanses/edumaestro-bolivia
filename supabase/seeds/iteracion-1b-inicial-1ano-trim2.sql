-- ════════════════════════════════════════════════════════════════════
-- ITERACIÓN 1b — Inicial · 1° Año de Escolaridad · Trimestre 2
-- Los 4 campos de saberes y conocimientos
-- Base: Planes y Programas de Educación Inicial 2023
-- Progresión desde T1: emociones, familia/comunidad y espiritualidad ·
--   cuentos, colores secundarios, instrumentos y motricidad ·
--   animales, plantas y clima · nociones espacio-temporales, conteo y formas
-- ════════════════════════════════════════════════════════════════════

-- ╔════════════════════════════════════════════════════════════════╗
-- ║ OBJETIVOS DE APRENDIZAJE (2 variantes × 4 campos = 8)          ║
-- ╚════════════════════════════════════════════════════════════════╝

INSERT INTO public.cat_objetivos_aprendizaje (nivel, area, grado, trimestre, num_pdc, texto, variante, ejes, notas) VALUES
-- CAMPO 1: COSMOS Y PENSAMIENTO
('Inicial', 'Cosmos y Pensamiento', '1°', 2, 1,
 'Reconoce y expresa sus emociones y las de los demás, fortalece los vínculos con su familia y su comunidad, y practica valores de gratitud y respeto a la Madre Tierra, a través de juegos, relatos y actividades cotidianas, para desarrollar la inteligencia emocional y la convivencia armónica.',
 1, ARRAY['Educación intracultural e intercultural','Despatriarcalización'],
 'Variante A: enfoque emociones e identidad comunitaria.'),
('Inicial', 'Cosmos y Pensamiento', '1°', 2, 1,
 'Manifiesta sus sentimientos con respeto, valora los roles de los miembros de su familia y comunidad y demuestra gratitud hacia la naturaleza y las personas mayores, mediante dinámicas grupales y la cosmovisión de los pueblos, para fortalecer la espiritualidad y los valores sociocomunitarios.',
 2, ARRAY['Educación descolonizadora','Educación comunitaria'],
 'Variante B: enfoque valores, gratitud y espiritualidad.'),

-- CAMPO 2: COMUNIDAD Y SOCIEDAD
('Inicial', 'Comunidad y Sociedad', '1°', 2, 1,
 'Desarrolla la comprensión y expresión oral a través de cuentos, narraciones y descripciones, enriquece su lenguaje plástico con la mezcla de colores y nuevas técnicas, y coordina movimientos finos y gruesos con la música y el cuerpo, para fortalecer la comunicación y la creatividad.',
 1, ARRAY['Educación intracultural, intercultural y plurilingüe'],
 'Variante A: enfoque comprensión y expresión creativa.'),
('Inicial', 'Comunidad y Sociedad', '1°', 2, 1,
 'Comprende relatos sencillos y narra con sus palabras, explora la mezcla de colores y los ritmos musicales con instrumentos, y desarrolla la motricidad fina y gruesa mediante el juego, para fortalecer las capacidades comunicativas, artísticas y corporales en el aula.',
 2, ARRAY['Educación comunitaria','Educación productiva'],
 'Variante B: enfoque expresión artística y corporal.'),

-- CAMPO 3: VIDA TIERRA TERRITORIO
('Inicial', 'Vida Tierra Territorio', '1°', 2, 1,
 'Reconoce y cuida los animales y las plantas de su entorno, identifica los cambios del clima y los fenómenos naturales, a través de la observación y el cuidado de seres vivos, para desarrollar el amor y el respeto por la vida y la Madre Tierra.',
 1, ARRAY['Educación productiva territorial','Educación inclusiva'],
 'Variante A: enfoque seres vivos y naturaleza.'),
('Inicial', 'Vida Tierra Territorio', '1°', 2, 1,
 'Observa y describe los animales, las plantas y los fenómenos del clima de su comunidad, y participa en el cuidado de seres vivos y del entorno, para fortalecer hábitos de respeto y convivencia armónica con la naturaleza.',
 2, ARRAY['Educación productiva territorial','Educación intracultural'],
 'Variante B: enfoque observación y cuidado del entorno.'),

-- CAMPO 4: CIENCIA TECNOLOGÍA Y PRODUCCIÓN
('Inicial', 'Ciencia Tecnología y Producción', '1°', 2, 1,
 'Reconoce nociones espaciales y temporales, cuenta y asocia cantidades hasta el 10 e identifica figuras y formas del entorno, mediante juegos y la manipulación de materiales concretos, para desarrollar el pensamiento lógico-matemático y la resolución de problemas cotidianos.',
 1, ARRAY['Educación productiva','Educación científica'],
 'Variante A: enfoque nociones, conteo y formas.'),
('Inicial', 'Ciencia Tecnología y Producción', '1°', 2, 1,
 'Ubica objetos en el espacio y el tiempo, establece relaciones de cantidad y reconoce figuras geométricas en su entorno, a través de la exploración y el juego, para desarrollar el razonamiento lógico y la curiosidad investigadora.',
 2, ARRAY['Educación productiva','Educación científica'],
 'Variante B: enfoque relaciones lógicas y exploración.');

-- ── CONTENIDOS ──────────────────────────────────────────────────────

-- COSMOS Y PENSAMIENTO (3 contenidos)
INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador) VALUES
('Inicial', 'Cosmos y Pensamiento', '1°', 2,
 'Mis emociones y cómo las expreso',
 'Reconocimiento y nombramiento de las emociones básicas: alegría, tristeza, enojo, miedo, calma. Expresión adecuada de los sentimientos. Reconocimiento de las emociones en los demás. Estrategias sencillas para calmarse (respirar, pedir ayuda, abrazar).',
 1, 4, 'Educación intracultural e intercultural'),
('Inicial', 'Cosmos y Pensamiento', '1°', 2,
 'Mi familia y mi comunidad',
 'Los miembros de la familia y sus roles. La familia ampliada (abuelos, tíos, primos). La comunidad como conjunto de familias. Las personas que cuidan y ayudan en la comunidad. El respeto y el cariño en la convivencia familiar y comunitaria.',
 2, 4, 'Educación comunitaria'),
('Inicial', 'Cosmos y Pensamiento', '1°', 2,
 'Gratitud y respeto a la Madre Tierra',
 'La gratitud hacia las personas y la naturaleza. El respeto a los mayores y a los seres vivos. La Pachamama (Madre Tierra) en la cosmovisión de los pueblos. Pequeños gestos de agradecimiento y cuidado. La espiritualidad y la armonía con todo lo que nos rodea.',
 3, 4, 'Educación descolonizadora'),

-- COMUNIDAD Y SOCIEDAD (4 contenidos: lenguaje, plástica, música, psicomotricidad)
('Inicial', 'Comunidad y Sociedad', '1°', 2,
 'Cuentos, narraciones y descripciones',
 'Escucha atenta de cuentos y relatos de la tradición oral boliviana. Comprensión de la secuencia (qué pasó primero, después y al final). Narración con palabras propias. Descripción sencilla de personajes, animales y objetos. Ampliación del vocabulario. La pregunta y la respuesta.',
 1, 4, 'Educación intracultural, intercultural y plurilingüe'),
('Inicial', 'Comunidad y Sociedad', '1°', 2,
 'La magia de los colores: mezclas y técnicas',
 'Los colores secundarios (verde, naranja, morado) a partir de la mezcla de los primarios. Nuevas técnicas plásticas: estampado, soplado, dáctilo-pintura, modelado con masa. La expresión creativa libre. La representación de la familia, los animales y la naturaleza con color.',
 2, 4, 'Educación productiva'),
('Inicial', 'Comunidad y Sociedad', '1°', 2,
 'Instrumentos, sonidos y ritmos',
 'Los sonidos del entorno (naturales y artificiales). Los instrumentos musicales sencillos y tradicionales. El ritmo: rápido y lento, fuerte y suave. El acompañamiento de canciones con instrumentos caseros. La expresión corporal al ritmo de la música y las danzas sencillas.',
 3, 4, 'Educación intracultural e intercultural'),
('Inicial', 'Comunidad y Sociedad', '1°', 2,
 'Mi cuerpo se coordina: motricidad fina y gruesa',
 'La motricidad fina: ensartar, enhebrar, rasgar, abrochar, modelar, trazar. La motricidad gruesa: correr, saltar, lanzar, atrapar, mantener el equilibrio. La coordinación ojo-mano y ojo-pie. Los juegos motrices y los circuitos. La lateralidad y el control del propio cuerpo.',
 4, 4, 'Educación comunitaria'),

-- VIDA TIERRA TERRITORIO (3 contenidos)
('Inicial', 'Vida Tierra Territorio', '1°', 2,
 'Los animales de mi entorno',
 'Los animales domésticos y silvestres de la comunidad. Sus características (cómo son, qué comen, dónde viven, qué sonidos hacen). Los animales que nos dan alimento y compañía. El cuidado y el respeto por los animales. Los animales propios de las regiones de Bolivia.',
 1, 4, 'Educación productiva territorial'),
('Inicial', 'Vida Tierra Territorio', '1°', 2,
 'Las plantas y el cuidado de la vida',
 'Las plantas del entorno: árboles, flores, hortalizas. Lo que necesitan para vivir: agua, luz y tierra. La siembra y el cuidado de una planta. Las plantas que nos dan alimento. El respeto y el cuidado de las plantas como seres vivos de la Madre Tierra.',
 2, 4, 'Educación productiva territorial'),
('Inicial', 'Vida Tierra Territorio', '1°', 2,
 'El clima y los fenómenos naturales',
 'El día y la noche. El sol, las nubes, la lluvia y el viento. Los cambios del clima (soleado, nublado, lluvioso, frío, caluroso). La ropa adecuada según el clima. La observación del cielo y del tiempo. El respeto y la admiración por los fenómenos de la naturaleza.',
 3, 4, 'Educación productiva territorial'),

-- CIENCIA TECNOLOGÍA Y PRODUCCIÓN (3 contenidos)
('Inicial', 'Ciencia Tecnología y Producción', '1°', 2,
 'Nociones de espacio y tiempo',
 'Nociones espaciales: arriba/abajo, dentro/fuera, cerca/lejos, delante/detrás, encima/debajo. Nociones temporales: día/noche, antes/después, ayer/hoy/mañana, rápido/lento. La ubicación del propio cuerpo y de los objetos en el espacio. La sucesión de las actividades del día.',
 1, 4, 'Educación productiva'),
('Inicial', 'Ciencia Tecnología y Producción', '1°', 2,
 'Contamos hasta 10',
 'Conteo de cantidades hasta el 10 con elementos naturales y concretos. La correspondencia entre la cantidad y el numeral (cuántos hay). La comparación de cantidades: más, menos, igual. El agregar y el quitar de forma sencilla. La resolución de problemas cotidianos simples con cantidades.',
 2, 4, 'Educación científica'),
('Inicial', 'Ciencia Tecnología y Producción', '1°', 2,
 'Figuras, formas y patrones',
 'Las figuras geométricas básicas: círculo, cuadrado y triángulo, en objetos del entorno. La clasificación de objetos por forma, color y tamaño. La seriación (ordenar de pequeño a grande). Los patrones sencillos: continuar una secuencia (rojo-azul-rojo-azul). El reconocimiento de formas en la naturaleza y la cultura.',
 3, 4, 'Educación productiva');

-- ── MOMENTOS DEL PROCESO FORMATIVO (4 por campo = 16) ──────────────

-- COSMOS Y PENSAMIENTO
INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, notas) VALUES
('Inicial', 'Cosmos y Pensamiento', 'Práctica',
'Nos sentamos en ronda y jugamos al "Dado de las emociones": cada niño y niña lanza un dado con caritas (alegría, tristeza, enojo, miedo, calma) y muestra con su cara y su cuerpo esa emoción y cuenta cuándo se siente así. Cantamos "Si estás contento aplaude así" haciendo gestos. Conversamos sobre quiénes forman nuestra familia y quiénes nos cuidan en la comunidad. (Práctica)',
'30 min', 'Material: dado de emociones, espejo, fotos de la familia que traen de casa.'),

('Inicial', 'Cosmos y Pensamiento', 'Teoría',
'Con un cuento y títeres conocemos las EMOCIONES básicas (alegría, tristeza, enojo, miedo, calma) y aprendemos que todas son normales y que podemos expresarlas con respeto. Aprendemos pequeñas formas de calmarnos: respirar profundo, pedir ayuda, dar un abrazo. Con láminas conocemos los miembros de la familia y sus roles, y aprendemos a dar las GRACIAS y a respetar a los mayores y a la Madre Tierra (Pachamama). (Teoría)',
'40 min', 'Recursos: títeres, láminas de la familia y de la Pachamama.'),

('Inicial', 'Cosmos y Pensamiento', 'Producción',
'Elaboramos el "termómetro de las emociones" del aula con caritas, para que cada niño señale cómo se siente. Cada uno dibuja a su familia y dice algo que agradece de ella. En grupo creamos un mural de la gratitud con dibujos de las cosas y personas que agradecemos (la familia, los amigos, la Madre Tierra, los alimentos). (Producción)',
'60 min', 'Material: cartulina, caritas de emociones, marcadores, hojas, cinta adhesiva.'),

('Inicial', 'Cosmos y Pensamiento', 'Valoración',
'Reflexionamos en círculo con ayuda de la maestra: ¿Qué emociones aprendí a reconocer hoy? ¿Cómo me sentí al hablar de mi familia? ¿Qué hago cuando me siento triste o enojado? ¿A quién o a qué le doy las gracias hoy? Expresamos cómo terminamos el día con las caritas de emociones. (Valoración)',
'20 min', 'OBLIGATORIO. Cumple Art. 4 del PDC (valoración metacognitiva).'),

-- COMUNIDAD Y SOCIEDAD
('Inicial', 'Comunidad y Sociedad', 'Práctica',
'Escuchamos con atención un cuento de la tradición boliviana narrado por la maestra con voces y gestos. Conversamos: ¿quiénes salían?, ¿qué pasó primero?, ¿cómo terminó? Jugamos a describir un animal o un objeto para que los demás lo adivinen. Exploramos qué pasa cuando mezclamos dos colores (amarillo y azul) con témperas en un plato. (Práctica)',
'30 min', 'Material: cuento ilustrado, témperas de colores primarios, platos.'),

('Inicial', 'Comunidad y Sociedad', 'Teoría',
'Aprendemos a escuchar y a narrar siguiendo el orden de un cuento (inicio, qué pasó y final) con tarjetas de secuencia. Descubrimos los COLORES SECUNDARIOS: amarillo + azul = verde, rojo + amarillo = naranja, rojo + azul = morado. Conocemos nuevas técnicas plásticas (estampado, soplado, modelado). Identificamos sonidos fuertes y suaves, rápidos y lentos, y los movimientos finos (de las manos) y gruesos (de todo el cuerpo). (Teoría)',
'40 min', 'Recursos: tarjetas de secuencia, círculo cromático sencillo, instrumentos caseros.'),

('Inicial', 'Comunidad y Sociedad', 'Producción',
'Creamos una obra plástica mezclando colores con la técnica que elijamos (estampado con esponjas, soplado con sorbete, dáctilo-pintura). Inventamos entre todos un final distinto para el cuento escuchado y lo dramatizamos. Acompañamos una canción con instrumentos caseros (maracas, tambores) marcando el ritmo rápido y lento. Hacemos un circuito de motricidad: ensartar cuentas, rasgar papel y luego saltar y mantener el equilibrio. (Producción)',
'60 min', 'Material: esponjas, sorbetes, témperas, instrumentos caseros, cuentas e hilo, papel.'),

('Inicial', 'Comunidad y Sociedad', 'Valoración',
'Reflexionamos juntos: ¿Qué cuento me gustó más y por qué? ¿Qué color nuevo descubrí al mezclar? ¿Qué instrumento toqué y qué ritmo seguí? ¿Qué movimientos me costaron más? Mostramos nuestras obras y aplaudimos el trabajo de cada uno. (Valoración)',
'15 min', 'OBLIGATORIO.'),

-- VIDA TIERRA TERRITORIO
('Inicial', 'Vida Tierra Territorio', 'Práctica',
'Imitamos los sonidos y movimientos de animales que conocemos (la vaca, el perro, la gallina, la llama) y adivinamos cuál es. Observamos imágenes o, si es posible, animales y plantas reales del entorno. Salimos a mirar el cielo y describimos cómo está el tiempo hoy (soleado, nublado, con viento). Conversamos sobre qué animales y plantas hay cerca de nuestra casa. (Práctica)',
'30 min', 'Material: imágenes de animales y plantas, lupa, una planta real si es posible.'),

('Inicial', 'Vida Tierra Territorio', 'Teoría',
'Conocemos los ANIMALES domésticos y silvestres: cómo son, qué comen, dónde viven y qué nos dan. Aprendemos las partes de una PLANTA (raíz, tallo, hojas, flor) y lo que necesita para vivir (agua, luz, tierra). Conocemos el DÍA y la NOCHE y los estados del CLIMA (sol, lluvia, nubes, viento) y cómo nos vestimos según el tiempo. Aprendemos a cuidar y respetar a los animales y las plantas. (Teoría)',
'40 min', 'Recursos: láminas de animales, plantas y del clima; calendario del tiempo.'),

('Inicial', 'Vida Tierra Territorio', 'Producción',
'Sembramos una semilla (haba o frejol) en un vasito con tierra y la cuidamos para ver cómo crece. Elaboramos un "libro de los animales" donde cada niño dibuja su animal favorito y dice qué come y dónde vive. Armamos un "calendario del clima" donde cada día dibujamos cómo está el tiempo con símbolos (sol, nube, lluvia). (Producción)',
'60 min', 'Material: vasitos, tierra, semillas, hojas, lápices de colores, cartulina para el calendario.'),

('Inicial', 'Vida Tierra Territorio', 'Valoración',
'Reflexionamos con preguntas sencillas: ¿Qué animal aprendí a conocer hoy? ¿Cómo cuido mi plantita? ¿Cómo está el clima hoy y qué ropa me pongo? ¿Por qué debo cuidar a los animales y las plantas? Compartimos en círculo lo que más nos gustó. (Valoración)',
'20 min', 'OBLIGATORIO.'),

-- CIENCIA TECNOLOGÍA Y PRODUCCIÓN
('Inicial', 'Ciencia Tecnología y Producción', 'Práctica',
'Jugamos a ubicarnos en el espacio: "ponte arriba de la silla", "escóndete debajo de la mesa", "ponte cerca de la puerta". Cantamos una canción de números contando con los dedos hasta 10. Agrupamos elementos naturales (semillas, piedritas) y los contamos. Jugamos a "¿quién tiene más?" comparando dos grupos de objetos. (Práctica)',
'30 min', 'Material: elementos naturales para contar, objetos del aula.'),

('Inicial', 'Ciencia Tecnología y Producción', 'Teoría',
'Aprendemos las NOCIONES de espacio (arriba/abajo, dentro/fuera, cerca/lejos) y de tiempo (día/noche, antes/después, ayer/hoy/mañana) con juegos y canciones. Conocemos los NÚMEROS del 1 al 10 y los asociamos con cantidades (cuántos hay). Aprendemos "más", "menos" e "igual". Identificamos las FIGURAS (círculo, cuadrado, triángulo) buscándolas en el aula. (Teoría)',
'40 min', 'Recursos: tarjetas de números y cantidades, figuras geométricas, láminas de nociones.'),

('Inicial', 'Ciencia Tecnología y Producción', 'Producción',
'Elaboramos un "tren de los números" pegando del 1 al 5 (o 10) la cantidad de elementos que corresponde a cada vagón. Hacemos collares siguiendo un patrón de colores o formas (círculo-cuadrado-círculo-cuadrado). Clasificamos objetos por forma y tamaño en cajas y los ordenamos de pequeño a grande. Dibujamos las figuras geométricas que encontramos en el aula. (Producción)',
'60 min', 'Material: cartulina, elementos para contar, cuentas o figuras de colores, hilo, cajas para clasificar.'),

('Inicial', 'Ciencia Tecnología y Producción', 'Valoración',
'Reflexionamos en círculo: ¿Hasta qué número puedo contar ahora? ¿Qué figuras encontré en el aula? ¿Pude seguir el patrón de mi collar? ¿Qué se me hizo difícil al contar o clasificar? Mostramos nuestros trabajos y contamos a los compañeros qué hicimos. (Valoración)',
'15 min', 'OBLIGATORIO.');

-- ── CRITERIOS DE EVALUACIÓN (3 por campo = 12) ─────────────────────

INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
-- COSMOS Y PENSAMIENTO
('Inicial', 'Cosmos y Pensamiento', 'SER',
 'Demuestra respeto, gratitud y empatía hacia su familia, sus compañeros y la Madre Tierra en las actividades cotidianas del aula.',
 'actitudinal'),
('Inicial', 'Cosmos y Pensamiento', 'SABER',
 'Reconoce y nombra las emociones básicas, los miembros de su familia y comunidad y el valor de la gratitud y el respeto.',
 'conceptual'),
('Inicial', 'Cosmos y Pensamiento', 'HACER',
 'Expresa sus emociones de manera adecuada, practica gestos de gratitud y cariño y aplica estrategias sencillas para calmarse.',
 'procedimental'),

-- COMUNIDAD Y SOCIEDAD
('Inicial', 'Comunidad y Sociedad', 'SER',
 'Asume actitudes de escucha atenta, respeto a los turnos y aprecio por las expresiones artísticas y culturales de sus compañeros.',
 'actitudinal'),
('Inicial', 'Comunidad y Sociedad', 'SABER',
 'Comprende la secuencia de un cuento, reconoce los colores secundarios y los ritmos musicales y diferencia los movimientos finos y gruesos.',
 'conceptual'),
('Inicial', 'Comunidad y Sociedad', 'HACER',
 'Narra cuentos con sus palabras, crea obras plásticas mezclando colores y coordina movimientos finos y gruesos con la música y el juego.',
 'procedimental'),

-- VIDA TIERRA TERRITORIO
('Inicial', 'Vida Tierra Territorio', 'SER',
 'Demuestra amor, respeto y cuidado por los animales, las plantas y los fenómenos de la naturaleza en su entorno cotidiano.',
 'actitudinal'),
('Inicial', 'Vida Tierra Territorio', 'SABER',
 'Identifica los animales y plantas de su entorno, sus características y los cambios del clima y los fenómenos naturales.',
 'conceptual'),
('Inicial', 'Vida Tierra Territorio', 'HACER',
 'Cuida una planta, observa y describe animales y registra el clima diario participando en el cuidado del entorno.',
 'procedimental'),

-- CIENCIA TECNOLOGÍA Y PRODUCCIÓN
('Inicial', 'Ciencia Tecnología y Producción', 'SER',
 'Demuestra curiosidad, autonomía e iniciativa al explorar el espacio, las cantidades y las formas de su entorno.',
 'actitudinal'),
('Inicial', 'Ciencia Tecnología y Producción', 'SABER',
 'Reconoce las nociones de espacio y tiempo, cuenta y asocia cantidades hasta el 10 e identifica las figuras geométricas básicas.',
 'conceptual'),
('Inicial', 'Ciencia Tecnología y Producción', 'HACER',
 'Ubica objetos en el espacio y el tiempo, realiza conteos hasta el 10 y clasifica, seria y continúa patrones con objetos del entorno.',
 'procedimental');

-- ── RECURSOS DIDÁCTICOS (2 por campo = 8) ──────────────────────────

INSERT INTO public.cat_recursos_didacticos (area, nivel, tipo, titulo, descripcion) VALUES
-- COSMOS Y PENSAMIENTO
('Cosmos y Pensamiento', 'Inicial', 'material',
 'Dado y tarjetas de emociones',
 'Un dado grande con caritas de emociones (alegría, tristeza, enojo, miedo, calma) y tarjetas con las mismas caritas para el termómetro de las emociones del aula.'),
('Cosmos y Pensamiento', 'Inicial', 'material',
 'Láminas de la familia y la Pachamama',
 'Láminas e imágenes de distintos tipos de familia y de la Madre Tierra (Pachamama) para trabajar la identidad, la gratitud y la cosmovisión de los pueblos.'),

-- COMUNIDAD Y SOCIEDAD
('Comunidad y Sociedad', 'Inicial', 'material',
 'Tarjetas de secuencia de cuentos',
 'Juegos de tarjetas con imágenes para ordenar la secuencia de un cuento (inicio, desarrollo y final) y favorecer la comprensión y la narración.'),
('Comunidad y Sociedad', 'Inicial', 'material',
 'Témperas y materiales para mezcla de colores',
 'Témperas de colores primarios, esponjas, sorbetes, platos y masa para modelar, para descubrir los colores secundarios y aplicar diversas técnicas plásticas.'),

-- VIDA TIERRA TERRITORIO
('Vida Tierra Territorio', 'Inicial', 'material',
 'Láminas de animales, plantas y clima',
 'Imágenes de animales domésticos y silvestres y de plantas de las regiones de Bolivia, y un calendario del clima con símbolos (sol, nube, lluvia, viento).'),
('Vida Tierra Territorio', 'Inicial', 'material',
 'Vasitos y semillas para sembrar',
 'Vasitos descartables o reciclados con tierra y semillas (haba, frejol) para sembrar y observar el crecimiento de una planta durante el trimestre.'),

-- CIENCIA TECNOLOGÍA Y PRODUCCIÓN
('Ciencia Tecnología y Producción', 'Inicial', 'recurso_natural',
 'Elementos naturales para contar',
 'Semillas, piedritas, hojas y conchas recolectadas del entorno para actividades de conteo, comparación de cantidades, clasificación y seriación.'),
('Ciencia Tecnología y Producción', 'Inicial', 'material',
 'Tarjetas de números, formas y patrones',
 'Tarjetas con los números del 1 al 10 asociados a cantidades, figuras geométricas básicas (círculo, cuadrado, triángulo) y secuencias para continuar patrones.');
