-- ════════════════════════════════════════════════════════════════════
-- ENRIQUECIMIENTO — Primaria · Educación Física y Deportes · 2° · momentos desglosados (27 temas)
-- ════════════════════════════════════════════════════════════════════
-- Reescribe SOLO el texto de los 4 momentos formativos de cada tema de la
-- Ampliación 2026 (estilo rico: concepto clave, enumeración, síntesis).
-- Falla en bloque si algún título no existe (transacción única del Management API).
-- Re-ejecutar es seguro: los UPDATE son idempotentes.
-- ════════════════════════════════════════════════════════════════════

-- ──────────────────────────────────────────────────────────
-- T1 · Exploración de la frecuencia cardíaca en reposo y actividad
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_seq record;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Primaria' AND area='Educación Física y Deportes' AND grado='2°' AND trimestre=1
      AND titulo='Exploración de la frecuencia cardíaca en reposo y actividad';
  IF v_cont_id IS NULL THEN
    RAISE EXCEPTION 'contenido no encontrado: Exploración de la frecuencia cardíaca en reposo y actividad';
  END IF;
  SELECT practica_id, teoria_id, produccion_id, valoracion_id INTO v_seq
    FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id LIMIT 1;
  IF v_seq.practica_id IS NULL THEN
    RAISE EXCEPTION 'secuencia sin momentos: Exploración de la frecuencia cardíaca en reposo y actividad';
  END IF;
  UPDATE public.cat_momentos_formativos SET texto='Jugamos al corre que te pillo por parejas en la cancha y, al terminar, buscamos nuestros latidos en el pecho y en la muñeca, comparando cómo late el corazón antes y después del esfuerzo. (Práctica)' WHERE id = v_seq.practica_id;
  UPDATE public.cat_momentos_formativos SET texto='Sistematizamos la FRECUENCIA CARDÍACA y sus estados: pulso en reposo, pulso en actividad y recuperación, comprendiendo que el corazón late más rápido para llevar oxígeno a los músculos. (Teoría)' WHERE id = v_seq.teoria_id;
  UPDATE public.cat_momentos_formativos SET texto='Elaboramos en parejas una ficha personal de pulso: registramos los latidos en reposo y después del juego, comparamos con el compañero y la compartimos con el curso. (Producción)' WHERE id = v_seq.produccion_id;
  UPDATE public.cat_momentos_formativos SET texto='¿Qué aprendí hoy sobre mi corazón? ¿Cómo lo aprendí al medir mi pulso? ¿Para qué me sirve saber cuándo mi cuerpo se cansa? ¿Qué dificultades tuve para encontrar mis latidos? Valoramos el cuidado del corazón como base de una vida activa y saludable. (Valoración)' WHERE id = v_seq.valoracion_id;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T1 · Juegos tradicionales: thunkuña o rayuela
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_seq record;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Primaria' AND area='Educación Física y Deportes' AND grado='2°' AND trimestre=1
      AND titulo='Juegos tradicionales: thunkuña o rayuela';
  IF v_cont_id IS NULL THEN
    RAISE EXCEPTION 'contenido no encontrado: Juegos tradicionales: thunkuña o rayuela';
  END IF;
  SELECT practica_id, teoria_id, produccion_id, valoracion_id INTO v_seq
    FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id LIMIT 1;
  IF v_seq.practica_id IS NULL THEN
    RAISE EXCEPTION 'secuencia sin momentos: Juegos tradicionales: thunkuña o rayuela';
  END IF;
  UPDATE public.cat_momentos_formativos SET texto='Dibujamos la thunkuña con tiza en el patio y saltamos alternando uno y dos pies según las reglas que conocemos (la clásica, la del caracol), respetando el turno de cada compañero. (Práctica)' WHERE id = v_seq.practica_id;
  UPDATE public.cat_momentos_formativos SET texto='Sistematizamos la THUNKUÑA como juego tradicional de nuestros pueblos: sus reglas, sus variantes regionales y el equilibrio y la coordinación que exige, valorando lo que nos enseñaron nuestros abuelos. (Teoría)' WHERE id = v_seq.teoria_id;
  UPDATE public.cat_momentos_formativos SET texto='Completamos en grupos el recorrido de la thunkuña sin pisar las líneas y enseñamos al curso una variante del juego aprendida en familia, con participación de todos. (Producción)' WHERE id = v_seq.produccion_id;
  UPDATE public.cat_momentos_formativos SET texto='¿Qué aprendí del juego tradicional? ¿Cómo lo aprendí saltando en la thunkuña? ¿Para qué me sirve rescatar juegos de la comunidad? ¿Qué dificultades tuve con el equilibrio? Valoramos los juegos de nuestros abuelos como parte viva de nuestra identidad. (Valoración)' WHERE id = v_seq.valoracion_id;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T1 · Habilidades motrices básicas: el salto de rana
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_seq record;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Primaria' AND area='Educación Física y Deportes' AND grado='2°' AND trimestre=1
      AND titulo='Habilidades motrices básicas: el salto de rana';
  IF v_cont_id IS NULL THEN
    RAISE EXCEPTION 'contenido no encontrado: Habilidades motrices básicas: el salto de rana';
  END IF;
  SELECT practica_id, teoria_id, produccion_id, valoracion_id INTO v_seq
    FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id LIMIT 1;
  IF v_seq.practica_id IS NULL THEN
    RAISE EXCEPTION 'secuencia sin momentos: Habilidades motrices básicas: el salto de rana';
  END IF;
  UPDATE public.cat_momentos_formativos SET texto='Nos desplazamos por el patio con saltos profundos imitando a la rana rumbo a una charca imaginaria, pasando sobre obstáculos bajos (cuerdas, líneas, aros) sin perder el equilibrio. (Práctica)' WHERE id = v_seq.practica_id;
  UPDATE public.cat_momentos_formativos SET texto='Sistematizamos el SALTO y sus fases: impulso con flexión de rodillas, vuelo y aterrizaje amortiguado con la punta de los pies, para proteger nuestras articulaciones al caer. (Teoría)' WHERE id = v_seq.teoria_id;
  UPDATE public.cat_momentos_formativos SET texto='Superamos en equipos un circuito de obstáculos bajos con saltos continuos de rana, contando los saltos logrados y celebrando el avance de cada compañero. (Producción)' WHERE id = v_seq.produccion_id;
  UPDATE public.cat_momentos_formativos SET texto='¿Qué aprendí hoy sobre el salto? ¿Cómo lo aprendí imitando animales? ¿Para qué me sirve tener piernas fuertes? ¿Qué dificultades tuve para coordinar el aterrizaje? Asumimos el cuidado de nuestras articulaciones en cada salto. (Valoración)' WHERE id = v_seq.valoracion_id;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T1 · Dominio espacial: el juego del pañuelo
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_seq record;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Primaria' AND area='Educación Física y Deportes' AND grado='2°' AND trimestre=1
      AND titulo='Dominio espacial: el juego del pañuelo';
  IF v_cont_id IS NULL THEN
    RAISE EXCEPTION 'contenido no encontrado: Dominio espacial: el juego del pañuelo';
  END IF;
  SELECT practica_id, teoria_id, produccion_id, valoracion_id INTO v_seq
    FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id LIMIT 1;
  IF v_seq.practica_id IS NULL THEN
    RAISE EXCEPTION 'secuencia sin momentos: Dominio espacial: el juego del pañuelo';
  END IF;
  UPDATE public.cat_momentos_formativos SET texto='Jugamos al pañuelo en dos equipos numerados: esperamos atentos la señal, corremos al centro por el pañuelo y volvemos a nuestra zona sin ser atrapados por el rival. (Práctica)' WHERE id = v_seq.practica_id;
  UPDATE public.cat_momentos_formativos SET texto='Sistematizamos la VELOCIDAD DE REACCIÓN y sus componentes: atención a la señal, decisión rápida y arranque explosivo, entendiendo que la mente prepara al cuerpo para responder. (Teoría)' WHERE id = v_seq.teoria_id;
  UPDATE public.cat_momentos_formativos SET texto='Organizamos un torneo relámpago del pañuelo por equipos, aplicando la reacción rápida y aceptando con honestidad quién llegó primero en cada ronda. (Producción)' WHERE id = v_seq.produccion_id;
  UPDATE public.cat_momentos_formativos SET texto='¿Qué aprendí de mi velocidad de reacción? ¿Cómo lo aprendí al escuchar la señal? ¿Para qué me sirve ser rápido en la vida? ¿Qué dificultades tuve al correr para ganar? Valoramos la honestidad como regla de oro de la competencia sana. (Valoración)' WHERE id = v_seq.valoracion_id;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T1 · Formaciones rítmicas en el patio
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_seq record;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Primaria' AND area='Educación Física y Deportes' AND grado='2°' AND trimestre=1
      AND titulo='Formaciones rítmicas en el patio';
  IF v_cont_id IS NULL THEN
    RAISE EXCEPTION 'contenido no encontrado: Formaciones rítmicas en el patio';
  END IF;
  SELECT practica_id, teoria_id, produccion_id, valoracion_id INTO v_seq
    FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id LIMIT 1;
  IF v_seq.practica_id IS NULL THEN
    RAISE EXCEPTION 'secuencia sin momentos: Formaciones rítmicas en el patio';
  END IF;
  UPDATE public.cat_momentos_formativos SET texto='Caminamos libremente por el patio al ritmo de la música y, cuando cambia el compás, nos agrupamos rápido en círculos, filas o columnas según la consigna del docente. (Práctica)' WHERE id = v_seq.practica_id;
  UPDATE public.cat_momentos_formativos SET texto='Sistematizamos las FORMACIONES GRUPALES: círculo, fila, columna y sus cambios al ritmo musical, comprendiendo que el orden facilita el trabajo comunitario y los juegos colectivos. (Teoría)' WHERE id = v_seq.teoria_id;
  UPDATE public.cat_momentos_formativos SET texto='Creamos en grupos una coreografía sencilla de cambios de formación con música, la ensayamos y la presentamos al curso cuidando que nadie quede fuera de lugar. (Producción)' WHERE id = v_seq.produccion_id;
  UPDATE public.cat_momentos_formativos SET texto='¿Qué aprendí del trabajo en equipo? ¿Cómo lo aprendí formando figuras? ¿Para qué me sirve el orden en la clase? ¿Qué dificultades tuve para encontrar mi lugar? Valoramos el orden y la cooperación como base de la armonía del grupo. (Valoración)' WHERE id = v_seq.valoracion_id;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T1 · Desplazamientos laterales y agilidad
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_seq record;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Primaria' AND area='Educación Física y Deportes' AND grado='2°' AND trimestre=1
      AND titulo='Desplazamientos laterales y agilidad';
  IF v_cont_id IS NULL THEN
    RAISE EXCEPTION 'contenido no encontrado: Desplazamientos laterales y agilidad';
  END IF;
  SELECT practica_id, teoria_id, produccion_id, valoracion_id INTO v_seq
    FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id LIMIT 1;
  IF v_seq.practica_id IS NULL THEN
    RAISE EXCEPTION 'secuencia sin momentos: Desplazamientos laterales y agilidad';
  END IF;
  UPDATE public.cat_momentos_formativos SET texto='Nos desplazamos de lado a lado sorteando conos y piedras del entorno colocados en zigzag, primero caminando y luego a mayor velocidad, sin cruzar los pies ni perder el control. (Práctica)' WHERE id = v_seq.practica_id;
  UPDATE public.cat_momentos_formativos SET texto='Sistematizamos el DESPLAZAMIENTO LATERAL y sus claves: rodillas semiflexionadas, centro de gravedad bajo y pasos cortos, para cambiar de dirección sin caernos. (Teoría)' WHERE id = v_seq.teoria_id;
  UPDATE public.cat_momentos_formativos SET texto='Completamos por equipos el circuito de zigzag ida y vuelta cronometrando el tiempo, buscando mejorar nuestra propia marca en cada nuevo intento. (Producción)' WHERE id = v_seq.produccion_id;
  UPDATE public.cat_momentos_formativos SET texto='¿Qué aprendí de mi agilidad? ¿Cómo lo aprendí moviéndome de lado? ¿Para qué me sirve moverme rápido? ¿Qué dificultades tuve para mantener el control? Valoramos la persistencia como camino para mejorar nuestra agilidad. (Valoración)' WHERE id = v_seq.valoracion_id;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T1 · Respiración y relajación al aire libre
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_seq record;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Primaria' AND area='Educación Física y Deportes' AND grado='2°' AND trimestre=1
      AND titulo='Respiración y relajación al aire libre';
  IF v_cont_id IS NULL THEN
    RAISE EXCEPTION 'contenido no encontrado: Respiración y relajación al aire libre';
  END IF;
  SELECT practica_id, teoria_id, produccion_id, valoracion_id INTO v_seq
    FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id LIMIT 1;
  IF v_seq.practica_id IS NULL THEN
    RAISE EXCEPTION 'secuencia sin momentos: Respiración y relajación al aire libre';
  END IF;
  UPDATE public.cat_momentos_formativos SET texto='Después de un juego intenso nos sentamos en círculo sobre el pasto y practicamos la respiración profunda (inhalar por la nariz, retener, exhalar despacio), sintiendo cómo el cuerpo se calma. (Práctica)' WHERE id = v_seq.practica_id;
  UPDATE public.cat_momentos_formativos SET texto='Sistematizamos la RESPIRACIÓN DIAFRAGMÁTICA y sus beneficios: oxigena los músculos, baja el ritmo del corazón y calma la mente, ayudándonos a recuperarnos tras el esfuerzo. (Teoría)' WHERE id = v_seq.teoria_id;
  UPDATE public.cat_momentos_formativos SET texto='Guiamos en parejas una sesión corta de relajación de cinco minutos con respiraciones contadas, en contacto con la naturaleza del entorno escolar. (Producción)' WHERE id = v_seq.produccion_id;
  UPDATE public.cat_momentos_formativos SET texto='¿Qué aprendí de la respiración? ¿Cómo lo aprendí estando en calma? ¿Para qué me sirve relajarme en mi vida diaria? ¿Qué dificultades tuve para concentrarme? Valoramos la calma y el silencio como parte del cuidado de nuestra salud. (Valoración)' WHERE id = v_seq.valoracion_id;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T1 · Juegos de cooperación: el nudo humano
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_seq record;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Primaria' AND area='Educación Física y Deportes' AND grado='2°' AND trimestre=1
      AND titulo='Juegos de cooperación: el nudo humano';
  IF v_cont_id IS NULL THEN
    RAISE EXCEPTION 'contenido no encontrado: Juegos de cooperación: el nudo humano';
  END IF;
  SELECT practica_id, teoria_id, produccion_id, valoracion_id INTO v_seq
    FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id LIMIT 1;
  IF v_seq.practica_id IS NULL THEN
    RAISE EXCEPTION 'secuencia sin momentos: Juegos de cooperación: el nudo humano';
  END IF;
  UPDATE public.cat_momentos_formativos SET texto='Formamos un círculo tomados de las manos cruzadas y buscamos desenredarnos sin soltarnos, probando pasar por encima, por debajo y girando, con ideas de todos los compañeros. (Práctica)' WHERE id = v_seq.practica_id;
  UPDATE public.cat_momentos_formativos SET texto='Sistematizamos la COOPERACIÓN y sus claves: comunicación clara, escucha, paciencia y ayuda mutua (ayni), comprendiendo que juntos resolvemos lo que solos no podríamos. (Teoría)' WHERE id = v_seq.teoria_id;
  UPDATE public.cat_momentos_formativos SET texto='Desatamos el nudo humano en equipos y compartimos en plenaria qué estrategia de comunicación nos ayudó a lograrlo, reconociendo el aporte de cada uno. (Producción)' WHERE id = v_seq.produccion_id;
  UPDATE public.cat_momentos_formativos SET texto='¿Qué aprendí del trabajo en equipo? ¿Cómo lo aprendí desatando el nudo? ¿Para qué me sirve ayudar a mi compañero? ¿Qué dificultades tuve para moverme? Asumimos el ayni como forma de apoyarnos entre compañeros. (Valoración)' WHERE id = v_seq.valoracion_id;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T1 · Iniciación al equilibrio sobre líneas
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_seq record;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Primaria' AND area='Educación Física y Deportes' AND grado='2°' AND trimestre=1
      AND titulo='Iniciación al equilibrio sobre líneas';
  IF v_cont_id IS NULL THEN
    RAISE EXCEPTION 'contenido no encontrado: Iniciación al equilibrio sobre líneas';
  END IF;
  SELECT practica_id, teoria_id, produccion_id, valoracion_id INTO v_seq
    FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id LIMIT 1;
  IF v_seq.practica_id IS NULL THEN
    RAISE EXCEPTION 'secuencia sin momentos: Iniciación al equilibrio sobre líneas';
  END IF;
  UPDATE public.cat_momentos_formativos SET texto='Caminamos sobre líneas rectas, curvas y en zigzag dibujadas en el piso, hacia adelante, de costado y con objetos en la mano, sin salirnos del trazo dibujado. (Práctica)' WHERE id = v_seq.practica_id;
  UPDATE public.cat_momentos_formativos SET texto='Sistematizamos el EQUILIBRIO DINÁMICO y sus apoyos: la mirada al frente, los brazos extendidos como balancín y los pasos controlados, para sostener el cuerpo en movimiento. (Teoría)' WHERE id = v_seq.teoria_id;
  UPDATE public.cat_momentos_formativos SET texto='Completamos un circuito de líneas de distintas formas sin tocar el suelo fuera del trazo y proponemos un nuevo recorrido para desafiar a los compañeros. (Producción)' WHERE id = v_seq.produccion_id;
  UPDATE public.cat_momentos_formativos SET texto='¿Qué aprendí sobre el equilibrio? ¿Cómo lo aprendí caminando en la línea? ¿Para qué me sirve el equilibrio en mis juegos? ¿Qué dificultades tuve al no salirme? Valoramos la confianza en nuestro propio cuerpo al superar retos. (Valoración)' WHERE id = v_seq.valoracion_id;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T2 · Velocidad: carrera de obstáculos con aros
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_seq record;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Primaria' AND area='Educación Física y Deportes' AND grado='2°' AND trimestre=2
      AND titulo='Velocidad: carrera de obstáculos con aros';
  IF v_cont_id IS NULL THEN
    RAISE EXCEPTION 'contenido no encontrado: Velocidad: carrera de obstáculos con aros';
  END IF;
  SELECT practica_id, teoria_id, produccion_id, valoracion_id INTO v_seq
    FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id LIMIT 1;
  IF v_seq.practica_id IS NULL THEN
    RAISE EXCEPTION 'secuencia sin momentos: Velocidad: carrera de obstáculos con aros';
  END IF;
  UPDATE public.cat_momentos_formativos SET texto='Corremos en distancias cortas saltando dentro de aros dispuestos en línea sobre la cancha, primero al trote y luego a velocidad, cuidando de no pisar los bordes. (Práctica)' WHERE id = v_seq.practica_id;
  UPDATE public.cat_momentos_formativos SET texto='Sistematizamos la combinación CARRERA-SALTO: el ritmo de la zancada, el impulso antes del aro y la continuidad de la marcha, para no frenar en cada obstáculo. (Teoría)' WHERE id = v_seq.teoria_id;
  UPDATE public.cat_momentos_formativos SET texto='Participamos en una carrera de velocidad con obstáculos de aros por equipos, sumando puntos por pasadas limpias y alentando a cada corredor. (Producción)' WHERE id = v_seq.produccion_id;
  UPDATE public.cat_momentos_formativos SET texto='¿Qué aprendí de mi velocidad? ¿Cómo lo aprendí saltando aros? ¿Para qué me sirve la coordinación? ¿Qué dificultades tuve para no tropezar? Valoramos el entusiasmo y el esfuerzo por encima del resultado. (Valoración)' WHERE id = v_seq.valoracion_id;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T2 · Relevos: el traspaso de la posta
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_seq record;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Primaria' AND area='Educación Física y Deportes' AND grado='2°' AND trimestre=2
      AND titulo='Relevos: el traspaso de la posta';
  IF v_cont_id IS NULL THEN
    RAISE EXCEPTION 'contenido no encontrado: Relevos: el traspaso de la posta';
  END IF;
  SELECT practica_id, teoria_id, produccion_id, valoracion_id INTO v_seq
    FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id LIMIT 1;
  IF v_seq.practica_id IS NULL THEN
    RAISE EXCEPTION 'secuencia sin momentos: Relevos: el traspaso de la posta';
  END IF;
  UPDATE public.cat_momentos_formativos SET texto='En parejas trotamos por la cancha practicando el pase de la posta de mano a mano (con la palma abierta, sin mirar atrás), sin detener la marcha en la entrega. (Práctica)' WHERE id = v_seq.practica_id;
  UPDATE public.cat_momentos_formativos SET texto='Sistematizamos el RELEVO y su técnica: la zona de cambio, la mano extendida del que recibe y la salida anticipada, comprendiendo que la sincronización vale tanto como la velocidad. (Teoría)' WHERE id = v_seq.teoria_id;
  UPDATE public.cat_momentos_formativos SET texto='Realizamos una carrera de relevos en grupos de cuatro aplicando la entrega correcta de la posta, celebrando el logro del equipo completo. (Producción)' WHERE id = v_seq.produccion_id;
  UPDATE public.cat_momentos_formativos SET texto='¿Qué aprendí hoy en el relevo? ¿Cómo lo aprendí pasando el testigo? ¿Para qué me sirve colaborar con mi equipo? ¿Qué dificultades tuve para entregar la posta? Valoramos el aporte de cada corredor al triunfo del equipo. (Valoración)' WHERE id = v_seq.valoracion_id;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T2 · Juegos pre-deportivos: el cesto compartido
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_seq record;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Primaria' AND area='Educación Física y Deportes' AND grado='2°' AND trimestre=2
      AND titulo='Juegos pre-deportivos: el cesto compartido';
  IF v_cont_id IS NULL THEN
    RAISE EXCEPTION 'contenido no encontrado: Juegos pre-deportivos: el cesto compartido';
  END IF;
  SELECT practica_id, teoria_id, produccion_id, valoracion_id INTO v_seq
    FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id LIMIT 1;
  IF v_seq.practica_id IS NULL THEN
    RAISE EXCEPTION 'secuencia sin momentos: Juegos pre-deportivos: el cesto compartido';
  END IF;
  UPDATE public.cat_momentos_formativos SET texto='Lanzamos pelotas hacia un cesto o aro a altura accesible desde varias distancias (cerca, media, lejos), probando el tiro con las dos manos desde el pecho. (Práctica)' WHERE id = v_seq.practica_id;
  UPDATE public.cat_momentos_formativos SET texto='Sistematizamos el LANZAMIENTO DE PECHO y su gesto: balón al pecho, codos junto al cuerpo y extensión de brazos y muñecas hacia el objetivo, para ganar puntería. (Teoría)' WHERE id = v_seq.teoria_id;
  UPDATE public.cat_momentos_formativos SET texto='Jugamos un mini partido al cesto donde cada integrante realiza sus tiros, sumando los aciertos del equipo y respetando el intento de todos. (Producción)' WHERE id = v_seq.produccion_id;
  UPDATE public.cat_momentos_formativos SET texto='¿Qué aprendí del lanzamiento? ¿Cómo lo aprendí apuntando al cesto? ¿Para qué me sirve la puntería? ¿Qué dificultades tuve para encestar? Valoramos la participación de todos por encima de encestar. (Valoración)' WHERE id = v_seq.valoracion_id;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T2 · Botar el balón en el lugar y desplazándose
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_seq record;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Primaria' AND area='Educación Física y Deportes' AND grado='2°' AND trimestre=2
      AND titulo='Botar el balón en el lugar y desplazándose';
  IF v_cont_id IS NULL THEN
    RAISE EXCEPTION 'contenido no encontrado: Botar el balón en el lugar y desplazándose';
  END IF;
  SELECT practica_id, teoria_id, produccion_id, valoracion_id INTO v_seq
    FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id LIMIT 1;
  IF v_seq.practica_id IS NULL THEN
    RAISE EXCEPTION 'secuencia sin momentos: Botar el balón en el lugar y desplazándose';
  END IF;
  UPDATE public.cat_momentos_formativos SET texto='Botamos el balón primero en el lugar (parados, arrodillados, sentados) y luego caminando alrededor de conos, empujándolo con la yema de los dedos y no con la palma. (Práctica)' WHERE id = v_seq.practica_id;
  UPDATE public.cat_momentos_formativos SET texto='Sistematizamos el BOTE o dribling y sus claves: el empuje con los dedos, la altura a la cintura y la vista al frente, diferenciando empujar el balón de golpearlo. (Teoría)' WHERE id = v_seq.teoria_id;
  UPDATE public.cat_momentos_formativos SET texto='Realizamos un circuito de dribling esquivando obstáculos sin perder el balón, contando los botes seguidos que logramos y superando nuestra propia marca. (Producción)' WHERE id = v_seq.produccion_id;
  UPDATE public.cat_momentos_formativos SET texto='¿Qué aprendí del bote? ¿Cómo lo aprendí controlando mis dedos? ¿Para qué me sirve este control? ¿Qué dificultades tuve para seguir botando? Valoramos la paciencia al practicar un movimiento nuevo. (Valoración)' WHERE id = v_seq.valoracion_id;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T2 · Iniciación al voleo de dedos
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_seq record;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Primaria' AND area='Educación Física y Deportes' AND grado='2°' AND trimestre=2
      AND titulo='Iniciación al voleo de dedos';
  IF v_cont_id IS NULL THEN
    RAISE EXCEPTION 'contenido no encontrado: Iniciación al voleo de dedos';
  END IF;
  SELECT practica_id, teoria_id, produccion_id, valoracion_id INTO v_seq
    FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id LIMIT 1;
  IF v_seq.practica_id IS NULL THEN
    RAISE EXCEPTION 'secuencia sin momentos: Iniciación al voleo de dedos';
  END IF;
  UPDATE public.cat_momentos_formativos SET texto='Exploramos el toque del balón sobre la cabeza en distintas situaciones (lanzándolo nosotros, recibiéndolo del compañero, contra la pared), cuidando que el contacto sea con las yemas. (Práctica)' WHERE id = v_seq.practica_id;
  UPDATE public.cat_momentos_formativos SET texto='Sistematizamos el VOLEO DE DEDOS y sus puntos clave: el triángulo de pulgares e índices, el contacto con las yemas y la extensión de brazos y piernas, para proyectar el balón con suavidad. (Teoría)' WHERE id = v_seq.teoria_id;
  UPDATE public.cat_momentos_formativos SET texto='Mantenemos el balón en el aire con voleos consecutivos en parejas, contando los toques logrados y ayudándonos con correcciones entre compañeros. (Producción)' WHERE id = v_seq.produccion_id;
  UPDATE public.cat_momentos_formativos SET texto='¿Qué aprendí hoy del voleo? ¿Cómo lo aprendí usando mis dedos? ¿Para qué me sirve esta técnica en el juego? ¿Qué dificultades tuve para golpear suave? Valoramos la técnica correcta como cuidado de nuestro propio cuerpo. (Valoración)' WHERE id = v_seq.valoracion_id;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T2 · Recepción de antebrazos
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_seq record;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Primaria' AND area='Educación Física y Deportes' AND grado='2°' AND trimestre=2
      AND titulo='Recepción de antebrazos';
  IF v_cont_id IS NULL THEN
    RAISE EXCEPTION 'contenido no encontrado: Recepción de antebrazos';
  END IF;
  SELECT practica_id, teoria_id, produccion_id, valoracion_id INTO v_seq
    FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id LIMIT 1;
  IF v_seq.practica_id IS NULL THEN
    RAISE EXCEPTION 'secuencia sin momentos: Recepción de antebrazos';
  END IF;
  UPDATE public.cat_momentos_formativos SET texto='Recibimos el balón lanzado por el compañero con la zona interna de los antebrazos, desde distintas distancias y alturas, con los brazos estirados y las muñecas juntas. (Práctica)' WHERE id = v_seq.practica_id;
  UPDATE public.cat_momentos_formativos SET texto='Sistematizamos la RECEPCIÓN DE ANTEBRAZOS: manos unidas, brazos extendidos y firmes, piernas semiflexionadas y empuje desde las piernas, para controlar balones que llegan con fuerza. (Teoría)' WHERE id = v_seq.teoria_id;
  UPDATE public.cat_momentos_formativos SET texto='Ejecutamos en parejas una serie de pases de antebrazo consecutivos, contando los controles logrados y alternando quién lanza y quién recibe. (Producción)' WHERE id = v_seq.produccion_id;
  UPDATE public.cat_momentos_formativos SET texto='¿Qué aprendí del antebrazo? ¿Cómo lo aprendí recibiendo el balón? ¿Para qué me sirve este golpe? ¿Qué dificultades tuve para unir mis brazos? Valoramos la disposición para aprender junto al compañero. (Valoración)' WHERE id = v_seq.valoracion_id;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T2 · Reglas básicas del mini básquet
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_seq record;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Primaria' AND area='Educación Física y Deportes' AND grado='2°' AND trimestre=2
      AND titulo='Reglas básicas del mini básquet';
  IF v_cont_id IS NULL THEN
    RAISE EXCEPTION 'contenido no encontrado: Reglas básicas del mini básquet';
  END IF;
  SELECT practica_id, teoria_id, produccion_id, valoracion_id INTO v_seq
    FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id LIMIT 1;
  IF v_seq.practica_id IS NULL THEN
    RAISE EXCEPTION 'secuencia sin momentos: Reglas básicas del mini básquet';
  END IF;
  UPDATE public.cat_momentos_formativos SET texto='Jugamos un partido de mini básquet poniendo atención a no caminar con el balón, no empujar y respetar los turnos, contando las faltas de cada equipo para reducirlas. (Práctica)' WHERE id = v_seq.practica_id;
  UPDATE public.cat_momentos_formativos SET texto='Sistematizamos las REGLAS BÁSICAS del mini básquet: los pasos, el doble bote y el contacto personal, comprendiendo que las normas hacen posible la convivencia en el deporte. (Teoría)' WHERE id = v_seq.teoria_id;
  UPDATE public.cat_momentos_formativos SET texto='Finalizamos un juego completo respetando las normas acordadas y elaboramos entre todos un cartel con las tres reglas que más nos costaron cumplir. (Producción)' WHERE id = v_seq.produccion_id;
  UPDATE public.cat_momentos_formativos SET texto='¿Qué aprendí de las reglas? ¿Cómo lo aprendí jugando limpio? ¿Para qué me sirven estas normas? ¿Qué dificultades tuve para no caminar con el balón? Asumimos el juego limpio como compromiso con los compañeros. (Valoración)' WHERE id = v_seq.valoracion_id;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T2 · Hidratación y cuidado corporal
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_seq record;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Primaria' AND area='Educación Física y Deportes' AND grado='2°' AND trimestre=2
      AND titulo='Hidratación y cuidado corporal';
  IF v_cont_id IS NULL THEN
    RAISE EXCEPTION 'contenido no encontrado: Hidratación y cuidado corporal';
  END IF;
  SELECT practica_id, teoria_id, produccion_id, valoracion_id INTO v_seq
    FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id LIMIT 1;
  IF v_seq.practica_id IS NULL THEN
    RAISE EXCEPTION 'secuencia sin momentos: Hidratación y cuidado corporal';
  END IF;
  UPDATE public.cat_momentos_formativos SET texto='Realizamos una sesión activa de juegos y hacemos pausas señaladas para beber agua a sorbos, observando las señales de sed, calor y fatiga en nuestro propio cuerpo. (Práctica)' WHERE id = v_seq.practica_id;
  UPDATE public.cat_momentos_formativos SET texto='Sistematizamos la HIDRATACIÓN y sus razones: el agua regula la temperatura, repone lo que perdemos al sudar y previene la fatiga, siendo mejor que las bebidas azucaradas. (Teoría)' WHERE id = v_seq.teoria_id;
  UPDATE public.cat_momentos_formativos SET texto='Creamos en grupos un cartel con consejos para hidratarse en la escuela y lo colocamos en el aula o el patio para compartirlo con la comunidad educativa. (Producción)' WHERE id = v_seq.produccion_id;
  UPDATE public.cat_momentos_formativos SET texto='¿Qué aprendí hoy de la hidratación? ¿Cómo lo aprendí bebiendo agua? ¿Para qué me sirve estar bien hidratado? ¿Qué dificultades tuve para recordar beber? Asumimos beber agua como hábito diario de vida saludable. (Valoración)' WHERE id = v_seq.valoracion_id;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T2 · Mini torneo de habilidades
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_seq record;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Primaria' AND area='Educación Física y Deportes' AND grado='2°' AND trimestre=2
      AND titulo='Mini torneo de habilidades';
  IF v_cont_id IS NULL THEN
    RAISE EXCEPTION 'contenido no encontrado: Mini torneo de habilidades';
  END IF;
  SELECT practica_id, teoria_id, produccion_id, valoracion_id INTO v_seq
    FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id LIMIT 1;
  IF v_seq.practica_id IS NULL THEN
    RAISE EXCEPTION 'secuencia sin momentos: Mini torneo de habilidades';
  END IF;
  UPDATE public.cat_momentos_formativos SET texto='Rotamos por estaciones de habilidad motriz (salto, carrera, pases, puntería) en equipos, poniendo a prueba todo lo trabajado durante el trimestre. (Práctica)' WHERE id = v_seq.practica_id;
  UPDATE public.cat_momentos_formativos SET texto='Sistematizamos nuestros avances del trimestre: qué habilidades mejoramos, cómo las entrenamos y qué nos falta reforzar, reconociendo el progreso propio y el del grupo. (Teoría)' WHERE id = v_seq.teoria_id;
  UPDATE public.cat_momentos_formativos SET texto='Completamos todas las estaciones del torneo registrando los logros por equipo y reconocemos públicamente el esfuerzo de cada compañero. (Producción)' WHERE id = v_seq.produccion_id;
  UPDATE public.cat_momentos_formativos SET texto='¿Qué aprendí en este trimestre? ¿Cómo lo aprendí en el torneo? ¿Para qué me sirve lo que practiqué? ¿Qué dificultades superé? Valoramos la alegría de progresar juntos como curso. (Valoración)' WHERE id = v_seq.valoracion_id;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T3 · Conducción de balón con el pie
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_seq record;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Primaria' AND area='Educación Física y Deportes' AND grado='2°' AND trimestre=3
      AND titulo='Conducción de balón con el pie';
  IF v_cont_id IS NULL THEN
    RAISE EXCEPTION 'contenido no encontrado: Conducción de balón con el pie';
  END IF;
  SELECT practica_id, teoria_id, produccion_id, valoracion_id INTO v_seq
    FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id LIMIT 1;
  IF v_seq.practica_id IS NULL THEN
    RAISE EXCEPTION 'secuencia sin momentos: Conducción de balón con el pie';
  END IF;
  UPDATE public.cat_momentos_formativos SET texto='Conducimos el balón caminando y trotando por la cancha con toques suaves del borde interno y externo del pie, levantando la vista para no chocar con los compañeros. (Práctica)' WHERE id = v_seq.practica_id;
  UPDATE public.cat_momentos_formativos SET texto='Sistematizamos la CONDUCCIÓN DEL BALÓN y sus claves: toques suaves, balón cerca del pie y visión periférica, para avanzar con control y decidir el siguiente pase. (Teoría)' WHERE id = v_seq.teoria_id;
  UPDATE public.cat_momentos_formativos SET texto='Realizamos un circuito de conducción esquivando compañeros y conos sin perder el balón, y mostramos el recorrido logrado al resto del curso. (Producción)' WHERE id = v_seq.produccion_id;
  UPDATE public.cat_momentos_formativos SET texto='¿Qué aprendí de la conducción? ¿Cómo lo aprendí tocando el balón? ¿Para qué me sirve este control? ¿Qué dificultades tuve para no perder el balón? Valoramos la práctica constante como camino para mejorar. (Valoración)' WHERE id = v_seq.valoracion_id;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T3 · El pase con el borde interno
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_seq record;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Primaria' AND area='Educación Física y Deportes' AND grado='2°' AND trimestre=3
      AND titulo='El pase con el borde interno';
  IF v_cont_id IS NULL THEN
    RAISE EXCEPTION 'contenido no encontrado: El pase con el borde interno';
  END IF;
  SELECT practica_id, teoria_id, produccion_id, valoracion_id INTO v_seq
    FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id LIMIT 1;
  IF v_seq.practica_id IS NULL THEN
    RAISE EXCEPTION 'secuencia sin momentos: El pase con el borde interno';
  END IF;
  UPDATE public.cat_momentos_formativos SET texto='Nos pasamos el balón en parejas a distintas distancias usando el borde interno del pie, apuntando la pierna de apoyo hacia el compañero que recibe el pase. (Práctica)' WHERE id = v_seq.practica_id;
  UPDATE public.cat_momentos_formativos SET texto='Sistematizamos el PASE con borde interno: pierna de apoyo orientada al objetivo, tobillo firme y contacto con la cara interna, para lograr pases rasantes y precisos. (Teoría)' WHERE id = v_seq.teoria_id;
  UPDATE public.cat_momentos_formativos SET texto='Logramos en parejas diez pases seguidos sin que el balón se detenga y probamos aumentar la distancia manteniendo la misma precisión. (Producción)' WHERE id = v_seq.produccion_id;
  UPDATE public.cat_momentos_formativos SET texto='¿Qué aprendí del pase? ¿Cómo lo aprendí trabajando en pareja? ¿Para qué me sirve el pase preciso? ¿Qué dificultades tuve para dirigir el balón? Valoramos la responsabilidad de dar un buen pase al compañero. (Valoración)' WHERE id = v_seq.valoracion_id;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T3 · Recepción de balón con el pie
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_seq record;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Primaria' AND area='Educación Física y Deportes' AND grado='2°' AND trimestre=3
      AND titulo='Recepción de balón con el pie';
  IF v_cont_id IS NULL THEN
    RAISE EXCEPTION 'contenido no encontrado: Recepción de balón con el pie';
  END IF;
  SELECT practica_id, teoria_id, produccion_id, valoracion_id INTO v_seq
    FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id LIMIT 1;
  IF v_seq.practica_id IS NULL THEN
    RAISE EXCEPTION 'secuencia sin momentos: Recepción de balón con el pie';
  END IF;
  UPDATE public.cat_momentos_formativos SET texto='Recibimos pases de los compañeros frenando el balón con la planta y con el borde interno del pie, dejándolo listo para el siguiente pase o el remate. (Práctica)' WHERE id = v_seq.practica_id;
  UPDATE public.cat_momentos_formativos SET texto='Sistematizamos el CONTROL DEL BALÓN: la amortiguación al recibir, la superficie de contacto (planta o borde interno) y la orientación del primer toque, para que el balón no se escape. (Teoría)' WHERE id = v_seq.teoria_id;
  UPDATE public.cat_momentos_formativos SET texto='Practicamos en tríos una secuencia completa de recepción y pase encadenados, contando cuántas veces mantenemos el balón en juego sin errores. (Producción)' WHERE id = v_seq.produccion_id;
  UPDATE public.cat_momentos_formativos SET texto='¿Qué aprendí al recibir? ¿Cómo lo aprendí amortiguando? ¿Para qué me sirve el control? ¿Qué dificultades tuve para frenar el balón? Valoramos la paciencia para dominar el control del balón. (Valoración)' WHERE id = v_seq.valoracion_id;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T3 · Iniciación al tenis de mesa: golpeo
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_seq record;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Primaria' AND area='Educación Física y Deportes' AND grado='2°' AND trimestre=3
      AND titulo='Iniciación al tenis de mesa: golpeo';
  IF v_cont_id IS NULL THEN
    RAISE EXCEPTION 'contenido no encontrado: Iniciación al tenis de mesa: golpeo';
  END IF;
  SELECT practica_id, teoria_id, produccion_id, valoracion_id INTO v_seq
    FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id LIMIT 1;
  IF v_seq.practica_id IS NULL THEN
    RAISE EXCEPTION 'secuencia sin momentos: Iniciación al tenis de mesa: golpeo';
  END IF;
  UPDATE public.cat_momentos_formativos SET texto='Golpeamos la pelota de tenis de mesa con la raqueta buscando mantenerla en juego sobre la mesa (o una superficie plana), probando toques suaves de control. (Práctica)' WHERE id = v_seq.practica_id;
  UPDATE public.cat_momentos_formativos SET texto='Sistematizamos el GOLPEO en tenis de mesa: el agarre de la raqueta, la suavidad del toque y la atención a la pelota liviana, comprendiendo que el control vale más que la fuerza. (Teoría)' WHERE id = v_seq.teoria_id;
  UPDATE public.cat_momentos_formativos SET texto='Completamos en parejas una serie de diez toques seguidos sobre la mesa y demostramos nuestro mejor intento ante el curso. (Producción)' WHERE id = v_seq.produccion_id;
  UPDATE public.cat_momentos_formativos SET texto='¿Qué aprendí hoy del tenis? ¿Cómo lo aprendí controlando la pelota? ¿Para qué me sirve la coordinación? ¿Qué dificultades tuve para no golpear fuerte? Valoramos la concentración que exigen los deportes de precisión. (Valoración)' WHERE id = v_seq.valoracion_id;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T3 · Natación: movimientos y seguridad
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_seq record;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Primaria' AND area='Educación Física y Deportes' AND grado='2°' AND trimestre=3
      AND titulo='Natación: movimientos y seguridad';
  IF v_cont_id IS NULL THEN
    RAISE EXCEPTION 'contenido no encontrado: Natación: movimientos y seguridad';
  END IF;
  SELECT practica_id, teoria_id, produccion_id, valoracion_id INTO v_seq
    FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id LIMIT 1;
  IF v_seq.practica_id IS NULL THEN
    RAISE EXCEPTION 'secuencia sin momentos: Natación: movimientos y seguridad';
  END IF;
  UPDATE public.cat_momentos_formativos SET texto='Simulamos sobre bancas y colchonetas la patada y la brazada del estilo crol, coordinando los movimientos con la respiración, como preparación para el medio acuático. (Práctica)' WHERE id = v_seq.practica_id;
  UPDATE public.cat_momentos_formativos SET texto='Sistematizamos la NATACIÓN y su seguridad: los movimientos básicos del crol y las normas en piscinas y ríos (no entrar solos, respetar la profundidad, atender al adulto responsable). (Teoría)' WHERE id = v_seq.teoria_id;
  UPDATE public.cat_momentos_formativos SET texto='Demostramos en grupos la coordinación de brazada, patada y respiración fuera del agua y elaboramos un decálogo de seguridad acuática para el aula. (Producción)' WHERE id = v_seq.produccion_id;
  UPDATE public.cat_momentos_formativos SET texto='¿Qué aprendí hoy de natación? ¿Cómo lo aprendí coordinando mis brazos? ¿Para qué me sirve conocer las normas de seguridad? ¿Qué dificultades tuve? Asumimos las normas de seguridad como cuidado de la vida. (Valoración)' WHERE id = v_seq.valoracion_id;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T3 · El tablero y las piezas especiales
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_seq record;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Primaria' AND area='Educación Física y Deportes' AND grado='2°' AND trimestre=3
      AND titulo='El tablero y las piezas especiales';
  IF v_cont_id IS NULL THEN
    RAISE EXCEPTION 'contenido no encontrado: El tablero y las piezas especiales';
  END IF;
  SELECT practica_id, teoria_id, produccion_id, valoracion_id INTO v_seq
    FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id LIMIT 1;
  IF v_seq.practica_id IS NULL THEN
    RAISE EXCEPTION 'secuencia sin momentos: El tablero y las piezas especiales';
  END IF;
  UPDATE public.cat_momentos_formativos SET texto='Armamos en parejas el tablero de ajedrez colocando cada pieza en su casilla inicial (torres en las esquinas, dama en su color), corrigiéndonos entre compañeros. (Práctica)' WHERE id = v_seq.practica_id;
  UPDATE public.cat_momentos_formativos SET texto='Sistematizamos el TABLERO y sus piezas: nombre, valor y ubicación inicial de peones, torres, caballos, alfiles, dama y rey, para comenzar una partida en orden. (Teoría)' WHERE id = v_seq.teoria_id;
  UPDATE public.cat_momentos_formativos SET texto='Finalizamos el armado completo y correcto del tablero en el menor tiempo posible y explicamos a otra pareja la ubicación de cada pieza. (Producción)' WHERE id = v_seq.produccion_id;
  UPDATE public.cat_momentos_formativos SET texto='¿Qué aprendí del ajedrez? ¿Cómo lo aprendí armando el tablero? ¿Para qué me sirve esta paciencia? ¿Qué dificultades tuve para ubicar las piezas? Valoramos la calma y el orden que nos enseña el ajedrez. (Valoración)' WHERE id = v_seq.valoracion_id;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T3 · Movimiento de peones y torres
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_seq record;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Primaria' AND area='Educación Física y Deportes' AND grado='2°' AND trimestre=3
      AND titulo='Movimiento de peones y torres';
  IF v_cont_id IS NULL THEN
    RAISE EXCEPTION 'contenido no encontrado: Movimiento de peones y torres';
  END IF;
  SELECT practica_id, teoria_id, produccion_id, valoracion_id INTO v_seq
    FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id LIMIT 1;
  IF v_seq.practica_id IS NULL THEN
    RAISE EXCEPTION 'secuencia sin momentos: Movimiento de peones y torres';
  END IF;
  UPDATE public.cat_momentos_formativos SET texto='Jugamos partidas donde solo movemos peones y torres según sus reglas (el peón avanza, la torre en línea recta), pensando cada movimiento antes de ejecutarlo. (Práctica)' WHERE id = v_seq.practica_id;
  UPDATE public.cat_momentos_formativos SET texto='Sistematizamos el MOVIMIENTO de las piezas: el peón avanza casilla a casilla y captura en diagonal, la torre recorre filas y columnas completas, como base de la estrategia. (Teoría)' WHERE id = v_seq.teoria_id;
  UPDATE public.cat_momentos_formativos SET texto='Ejecutamos una mini partida de peones y torres con movimientos válidos y registramos en el cuaderno una jugada que nos salió bien. (Producción)' WHERE id = v_seq.produccion_id;
  UPDATE public.cat_momentos_formativos SET texto='¿Qué aprendí de los movimientos? ¿Cómo lo aprendí moviendo las piezas? ¿Para qué me sirve la estrategia? ¿Qué dificultades tuve para mover la torre? Valoramos pensar antes de actuar dentro y fuera del tablero. (Valoración)' WHERE id = v_seq.valoracion_id;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T3 · Partida amistosa con reglas
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_seq record;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Primaria' AND area='Educación Física y Deportes' AND grado='2°' AND trimestre=3
      AND titulo='Partida amistosa con reglas';
  IF v_cont_id IS NULL THEN
    RAISE EXCEPTION 'contenido no encontrado: Partida amistosa con reglas';
  END IF;
  SELECT practica_id, teoria_id, produccion_id, valoracion_id INTO v_seq
    FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id LIMIT 1;
  IF v_seq.practica_id IS NULL THEN
    RAISE EXCEPTION 'secuencia sin momentos: Partida amistosa con reglas';
  END IF;
  UPDATE public.cat_momentos_formativos SET texto='Nos enfrentamos en partidas breves aplicando las reglas aprendidas, saludando al compañero al inicio y al final como muestra de respeto deportivo. (Práctica)' WHERE id = v_seq.practica_id;
  UPDATE public.cat_momentos_formativos SET texto='Sistematizamos las NORMAS DE CORTESÍA del ajedrez: el saludo, el silencio, pieza tocada pieza jugada y la aceptación del resultado, valorando el respeto al adversario (ayni). (Teoría)' WHERE id = v_seq.teoria_id;
  UPDATE public.cat_momentos_formativos SET texto='Completamos una partida amistosa cumpliendo todas las normas y compartimos en plenaria cómo nos sentimos al ganar o al perder con respeto. (Producción)' WHERE id = v_seq.produccion_id;
  UPDATE public.cat_momentos_formativos SET texto='¿Qué aprendí hoy en el juego? ¿Cómo lo aprendí jugando con mi compañero? ¿Para qué me sirve ser respetuoso? ¿Qué dificultades tuve para ganar? Asumimos la humildad al ganar y la resiliencia al perder. (Valoración)' WHERE id = v_seq.valoracion_id;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T3 · Feria integradora de saberes deportivos
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_seq record;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Primaria' AND area='Educación Física y Deportes' AND grado='2°' AND trimestre=3
      AND titulo='Feria integradora de saberes deportivos';
  IF v_cont_id IS NULL THEN
    RAISE EXCEPTION 'contenido no encontrado: Feria integradora de saberes deportivos';
  END IF;
  SELECT practica_id, teoria_id, produccion_id, valoracion_id INTO v_seq
    FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id LIMIT 1;
  IF v_seq.practica_id IS NULL THEN
    RAISE EXCEPTION 'secuencia sin momentos: Feria integradora de saberes deportivos';
  END IF;
  UPDATE public.cat_momentos_formativos SET texto='Rotamos por estaciones de fútbol, juegos tradicionales y ajedrez mostrando las habilidades aprendidas durante el año ante los compañeros y la comunidad. (Práctica)' WHERE id = v_seq.practica_id;
  UPDATE public.cat_momentos_formativos SET texto='Sistematizamos lo aprendido en el año: las capacidades físicas, los juegos de nuestra cultura y los valores del deporte, comprendiendo su aporte a la vida saludable en comunidad. (Teoría)' WHERE id = v_seq.teoria_id;
  UPDATE public.cat_momentos_formativos SET texto='Realizamos una demostración final de nuestra destreza favorita en la feria y agradecemos el acompañamiento de los compañeros durante todo el año. (Producción)' WHERE id = v_seq.produccion_id;
  UPDATE public.cat_momentos_formativos SET texto='¿Qué aprendí de mi cuerpo y los deportes este año? ¿Cómo lo aprendí en todas mis clases? ¿Para qué me sirve la salud? ¿Qué dificultades superé? Valoramos el esfuerzo de todo el año y el crecimiento en comunidad. (Valoración)' WHERE id = v_seq.valoracion_id;
END $do$;
