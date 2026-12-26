DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Cosmos y Pensamiento' AND grado = '1°'
     AND trimestre = 1 AND titulo = 'Afectividad y manifestaciones en las interrelaciones familiares y escolares'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Cosmos y Pensamiento', 'Práctica', 'Jugamos a la ronda «¿Cómo me siento hoy?»: cada niña y niño muestra con su cara una emoción y abraza o saluda a quien quiera.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Cosmos y Pensamiento', 'Teoría', 'Conversamos con láminas sobre cómo la familia y los compañeros se muestran cariño: abrazos, palabras amables, ayuda y escucha.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Cosmos y Pensamiento', 'Producción', 'Elaboramos una tarjeta con dibujos para regalar a alguien de la familia o del curso a quien queremos mucho.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Cosmos y Pensamiento', 'Valoración', 'Dialogamos sobre cómo nos sentimos cuando nos tratan con cariño y qué podemos hacer para que otros se sientan bien.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Cosmos y Pensamiento', 'SER', 'Expresa afecto y respeto hacia su familia y sus compañeros en las actividades del aula.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Cosmos y Pensamiento', 'SABER', 'Reconoce formas de expresar cariño en la familia y en la escuela.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Cosmos y Pensamiento', 'HACER', 'Elabora una tarjeta de cariño con dibujos y la entrega a una persona cercana.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Cosmos y Pensamiento' AND grado = '1°'
     AND trimestre = 1 AND titulo = 'Mi derecho a la identidad, mi nombre mi grupo familiar y Autoestima'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Cosmos y Pensamiento', 'Práctica', 'Nos miramos en un espejo, decimos nuestro nombre en voz alta y contamos algo que nos hace especiales.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Cosmos y Pensamiento', 'Teoría', 'Conocemos con un cuento que todas las personas tenemos derecho a un nombre y a una familia, y que cada uno es único.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Cosmos y Pensamiento', 'Producción', 'Armamos el cartel «Así soy yo» con nuestro dibujo, el nombre escrito por la maestra o el maestro y nuestra huella.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Cosmos y Pensamiento', 'Valoración', 'Conversamos sobre lo que nos gusta de nosotros mismos y escuchamos con respeto lo que dicen los demás.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Cosmos y Pensamiento', 'SER', 'Valora su nombre y el de sus compañeros como parte de su identidad.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Cosmos y Pensamiento', 'SABER', 'Reconoce que tiene derecho a un nombre y a una familia.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Cosmos y Pensamiento', 'HACER', 'Representa su identidad en un cartel con su dibujo, su nombre y su huella.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Cosmos y Pensamiento' AND grado = '1°'
     AND trimestre = 1 AND titulo = 'Mi nombre es importante'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Cosmos y Pensamiento', 'Práctica', 'Jugamos a «La pelota del nombre»: quien recibe la pelota dice su nombre y su edad mostrando los dedos.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Cosmos y Pensamiento', 'Teoría', 'Observamos una cédula de juguete y conversamos para qué sirven el nombre, el apellido, la firma y la huella.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Cosmos y Pensamiento', 'Producción', 'Elaboramos nuestra «cédula de identidad» con fotografía o dibujo, huella digital y un garabato como firma.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Cosmos y Pensamiento', 'Valoración', 'Contamos a un compañero por qué es importante tener un nombre y cómo nos gusta que nos llamen.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Cosmos y Pensamiento', 'SER', 'Respeta el nombre de sus compañeros llamándolos como les gusta.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Cosmos y Pensamiento', 'SABER', 'Identifica su nombre, su apellido y su edad como datos de su identidad.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Cosmos y Pensamiento', 'HACER', 'Elabora su cédula de identidad con su dibujo, su huella y su firma.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Cosmos y Pensamiento' AND grado = '1°'
     AND trimestre = 1 AND titulo = 'Somos solidaras y solidarios'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Cosmos y Pensamiento', 'Práctica', 'Jugamos en parejas a ayudarnos: uno lleva al otro con los ojos vendados por un camino sencillo del aula.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Cosmos y Pensamiento', 'Teoría', 'Observamos imágenes de personas que comparten y ayudan, y conversamos qué es la solidaridad con niños, mayores y abuelos.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Cosmos y Pensamiento', 'Producción', 'Preparamos en grupo una caja solidaria con juguetes o útiles que compartiremos con el curso.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Cosmos y Pensamiento', 'Valoración', 'Dialogamos sobre cómo nos sentimos al ayudar y al recibir ayuda de otra persona.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Cosmos y Pensamiento', 'SER', 'Comparte sus materiales y ayuda a sus compañeros en el aula.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Cosmos y Pensamiento', 'SABER', 'Reconoce acciones solidarias en la familia, la escuela y la comunidad.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Cosmos y Pensamiento', 'HACER', 'Participa en una acción solidaria del curso compartiendo un objeto propio.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Cosmos y Pensamiento' AND grado = '1°'
     AND trimestre = 1 AND titulo = 'Derecho a una vida armónica y pacífica en corresponsabilidad con la familia y la comunidad, libre de violencia'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Cosmos y Pensamiento', 'Práctica', 'Jugamos a «El semáforo del buen trato»: verde para acciones que cuidan, rojo para acciones que lastiman.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Cosmos y Pensamiento', 'Teoría', 'Conversamos con un cuento sobre el derecho a vivir sin violencia y sobre a quién pedir ayuda en la familia y la escuela.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Cosmos y Pensamiento', 'Producción', 'Dibujamos nuestro «círculo de confianza» con las personas que nos cuidan y protegen.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Cosmos y Pensamiento', 'Valoración', 'Dialogamos sobre qué hacer si alguien nos trata mal y cómo tratamos bien a los demás.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Cosmos y Pensamiento', 'SER', 'Trata con respeto y sin violencia a sus compañeros durante el juego.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Cosmos y Pensamiento', 'SABER', 'Reconoce su derecho a vivir en armonía y a las personas que lo protegen.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Cosmos y Pensamiento', 'HACER', 'Representa en un dibujo a las personas de su círculo de confianza.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Cosmos y Pensamiento' AND grado = '1°'
     AND trimestre = 1 AND titulo = 'La amistad y el respeto nos hacen felices'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Cosmos y Pensamiento', 'Práctica', 'Jugamos a la ronda de la amistad y, en parejas, nos damos la mano y decimos algo bonito del otro.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Cosmos y Pensamiento', 'Teoría', 'Escuchamos una historia sobre amigos que resuelven un problema conversando y observamos imágenes de cómo ayudar a quien se cae.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Cosmos y Pensamiento', 'Producción', 'Hacemos en grupo un mural de la amistad con dibujos de juegos que compartimos.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Cosmos y Pensamiento', 'Valoración', 'Conversamos sobre cómo resolver un enojo sin pelear y pedimos disculpas cuando nos equivocamos.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Cosmos y Pensamiento', 'SER', 'Muestra respeto y amistad hacia sus compañeros al jugar y resolver problemas.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Cosmos y Pensamiento', 'SABER', 'Identifica acciones de amistad y respeto entre compañeros.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Cosmos y Pensamiento', 'HACER', 'Participa en la elaboración de un mural de la amistad con sus dibujos.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Cosmos y Pensamiento' AND grado = '1°'
     AND trimestre = 1 AND titulo = 'Autonomía en actividades cotidianas y toma de decisiones'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Cosmos y Pensamiento', 'Práctica', 'Jugamos a «Yo solito»: nos ponemos y quitamos la chamarra, guardamos los materiales y elegimos un rincón de juego.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Cosmos y Pensamiento', 'Teoría', 'Observamos láminas de niños que se visten, comen y ordenan solos y conversamos qué cosas ya podemos hacer sin ayuda.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Cosmos y Pensamiento', 'Producción', 'Elaboramos un cuadro con dibujos de las tareas que hacemos solos cada día y lo pegamos en el aula.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Cosmos y Pensamiento', 'Valoración', 'Contamos qué decisión tomamos hoy y cómo nos sentimos al hacer algo por nosotros mismos.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Cosmos y Pensamiento', 'SER', 'Muestra confianza en sí mismo al realizar actividades cotidianas sin ayuda.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Cosmos y Pensamiento', 'SABER', 'Reconoce actividades diarias que puede realizar con autonomía.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Cosmos y Pensamiento', 'HACER', 'Realiza tareas sencillas de orden y cuidado personal por sí mismo.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Cosmos y Pensamiento' AND grado = '1°'
     AND trimestre = 1 AND titulo = 'Relaciones interpersonales'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Cosmos y Pensamiento', 'Práctica', 'Jugamos a «La telaraña de la amistad»: pasamos una lana y decimos qué nos gusta del compañero que la recibe.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Cosmos y Pensamiento', 'Teoría', 'Conversamos con imágenes sobre el respeto, la honestidad, la empatía y la inclusión entre compañeros.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Cosmos y Pensamiento', 'Producción', 'Dramatizamos en grupos pequeñas escenas de cómo pedir la palabra, compartir y dar una opinión.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Cosmos y Pensamiento', 'Valoración', 'Dialogamos sobre cómo nos sentimos cuando nos escuchan y nos incluyen en el juego.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Cosmos y Pensamiento', 'SER', 'Respeta las ideas y opiniones de sus compañeros.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Cosmos y Pensamiento', 'SABER', 'Identifica valores como el respeto, la honestidad y la empatía en sus relaciones.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Cosmos y Pensamiento', 'HACER', 'Expresa sus ideas y opiniones en dramatizaciones de convivencia.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Cosmos y Pensamiento' AND grado = '1°'
     AND trimestre = 1 AND titulo = 'Decido comer alimentos saludables y nutritivos'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Cosmos y Pensamiento', 'Práctica', 'Probamos frutas y verduras de la comunidad con los ojos cerrados y adivinamos cuál es por su sabor y olor.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Cosmos y Pensamiento', 'Teoría', 'Conversamos con láminas sobre los alimentos que nos ayudan a crecer sanos y los que debemos comer poco.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Cosmos y Pensamiento', 'Producción', 'Preparamos en grupo una ensalada de frutas siguiendo pasos sencillos con ayuda de la maestra o el maestro.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Cosmos y Pensamiento', 'Valoración', 'Contamos qué fruta o verdura nos gustó más y decidimos qué llevaremos en la lonchera.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Cosmos y Pensamiento', 'SER', 'Muestra disposición a probar alimentos saludables de su comunidad.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Cosmos y Pensamiento', 'SABER', 'Diferencia alimentos saludables de los poco nutritivos.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Cosmos y Pensamiento', 'HACER', 'Participa en la preparación de un alimento saludable siguiendo instrucciones.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Cosmos y Pensamiento' AND grado = '1°'
     AND trimestre = 1 AND titulo = 'Practicamos los valores'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Cosmos y Pensamiento', 'Práctica', 'Jugamos a «Las palabras amables»: en ronda, cada uno dice gracias, por favor o perdón a un compañero.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Cosmos y Pensamiento', 'Teoría', 'Observamos imágenes y conversamos sobre el respeto, la amistad y la inclusión en la familia y la escuela.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Cosmos y Pensamiento', 'Producción', 'Elaboramos el «árbol de los valores» pegando hojas con dibujos de acciones buenas que hicimos.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Cosmos y Pensamiento', 'Valoración', 'Dialogamos sobre qué valor practicamos hoy y cómo lo haremos en casa.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Cosmos y Pensamiento', 'SER', 'Practica valores de respeto e inclusión con sus compañeros.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Cosmos y Pensamiento', 'SABER', 'Reconoce valores que se practican en la familia y en la escuela.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Cosmos y Pensamiento', 'HACER', 'Representa acciones con valores en el árbol del curso.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Cosmos y Pensamiento' AND grado = '1°'
     AND trimestre = 1 AND titulo = 'Derecho a vivir en armonía'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Cosmos y Pensamiento', 'Práctica', 'Jugamos a «Manos que cuidan»: mostramos con mímica cómo tratamos bien a la familia y a los compañeros.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Cosmos y Pensamiento', 'Teoría', 'Conversamos sobre el buen trato, el cuidado del cuerpo y la seguridad en la casa y la unidad educativa.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Cosmos y Pensamiento', 'Producción', 'Dibujamos un lugar donde nos sentimos seguros y felices, y contamos por qué.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Cosmos y Pensamiento', 'Valoración', 'Compartimos qué podemos hacer para vivir en armonía en el aula.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Cosmos y Pensamiento', 'SER', 'Trata con cuidado y buen trato a las personas de su entorno.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Cosmos y Pensamiento', 'SABER', 'Reconoce acciones que permiten vivir en armonía y seguridad.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Cosmos y Pensamiento', 'HACER', 'Representa en un dibujo un lugar seguro y armonioso.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Cosmos y Pensamiento' AND grado = '1°'
     AND trimestre = 1 AND titulo = 'Mis decisiones son importantes'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Cosmos y Pensamiento', 'Práctica', 'Jugamos a elegir: ante dos tarjetas, cada uno decide qué hacer en una situación y explica por qué.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Cosmos y Pensamiento', 'Teoría', 'Observamos imágenes de situaciones correctas e incorrectas y dialogamos sobre qué decisión es la mejor.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Cosmos y Pensamiento', 'Producción', 'Armamos en grupo un cartel de «Buenas decisiones» con dibujos de lo que elegimos hacer.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Cosmos y Pensamiento', 'Valoración', 'Contamos una decisión que tomamos en casa y cómo nos fue.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Cosmos y Pensamiento', 'SER', 'Asume con responsabilidad sus decisiones en situaciones cotidianas.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Cosmos y Pensamiento', 'SABER', 'Distingue decisiones correctas de incorrectas en situaciones de su entorno.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Cosmos y Pensamiento', 'HACER', 'Elige y explica una decisión correcta frente a una situación planteada.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Cosmos y Pensamiento' AND grado = '1°'
     AND trimestre = 1 AND titulo = 'Somos felices realizando nuestros deberes en familia'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Cosmos y Pensamiento', 'Práctica', 'Jugamos a imitar con mímica los quehaceres de la casa: barrer, poner la mesa, regar las plantas.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Cosmos y Pensamiento', 'Teoría', 'Observamos una lámina de una familia que trabaja junta y conversamos quién ayuda en cada tarea.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Cosmos y Pensamiento', 'Producción', 'Elaboramos un «cuadro de ayuda» con dibujos de la tarea que haremos en casa esta semana.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Cosmos y Pensamiento', 'Valoración', 'Contamos cómo nos sentimos al ayudar en la familia y escuchamos a los compañeros.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Cosmos y Pensamiento', 'SER', 'Colabora con gusto en las tareas sencillas de la familia.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Cosmos y Pensamiento', 'SABER', 'Reconoce los deberes que cumple cada miembro de la familia.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Cosmos y Pensamiento', 'HACER', 'Representa con dibujos la tarea con la que ayuda en casa.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Cosmos y Pensamiento' AND grado = '1°'
     AND trimestre = 2 AND titulo = 'Cosmovisiones y manifestaciones practicadas en la familia y comunidad'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Cosmos y Pensamiento', 'Práctica', 'Escuchamos a una abuela o un abuelo invitado contar una costumbre de la comunidad y la representamos jugando.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Cosmos y Pensamiento', 'Teoría', 'Observamos imágenes de fiestas, ofrendas y costumbres de las familias y conversamos qué significan.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Cosmos y Pensamiento', 'Producción', 'Dibujamos una costumbre que practicamos en nuestra familia y la presentamos al curso.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Cosmos y Pensamiento', 'Valoración', 'Dialogamos sobre por qué respetamos las costumbres de todas las familias.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Cosmos y Pensamiento', 'SER', 'Respeta las costumbres y manifestaciones de las familias de sus compañeros.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Cosmos y Pensamiento', 'SABER', 'Identifica costumbres y manifestaciones de su familia y comunidad.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Cosmos y Pensamiento', 'HACER', 'Representa en un dibujo una costumbre de su familia.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Cosmos y Pensamiento' AND grado = '1°'
     AND trimestre = 2 AND titulo = 'Relaciones de equidad, igualdad, complementariedad y reciprocidad entre mujeres y hombres'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Cosmos y Pensamiento', 'Práctica', 'Jugamos a «Todos podemos»: niñas y niños hacemos las mismas tareas del aula por turnos.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Cosmos y Pensamiento', 'Teoría', 'Conversamos con imágenes sobre mujeres y hombres que cocinan, cuidan, trabajan y juegan por igual.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Cosmos y Pensamiento', 'Producción', 'Elaboramos un cartel donde niñas y niños nos dibujamos haciendo juntos una misma tarea.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Cosmos y Pensamiento', 'Valoración', 'Dialogamos sobre por qué todas y todos merecemos el mismo trato y oportunidades.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Cosmos y Pensamiento', 'SER', 'Comparte tareas y juegos con niñas y niños sin distinción.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Cosmos y Pensamiento', 'SABER', 'Reconoce que mujeres y hombres pueden realizar las mismas actividades.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Cosmos y Pensamiento', 'HACER', 'Representa en un cartel la ayuda mutua entre niñas y niños.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Cosmos y Pensamiento' AND grado = '1°'
     AND trimestre = 2 AND titulo = 'Todas y todos somos importantes en la familia'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Cosmos y Pensamiento', 'Práctica', 'Jugamos a «La familia en ronda»: cada uno nombra a un miembro de su familia y lo representa con un gesto.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Cosmos y Pensamiento', 'Teoría', 'Escuchamos un cuento sobre una familia que se cuida y conversamos por qué cada miembro es importante.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Cosmos y Pensamiento', 'Producción', 'Elaboramos el árbol de nuestra familia con dibujos o fotografías.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Cosmos y Pensamiento', 'Valoración', 'Contamos cómo tratamos con cariño a cada persona de nuestra familia.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Cosmos y Pensamiento', 'SER', 'Muestra cariño y respeto hacia los miembros de su familia.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Cosmos y Pensamiento', 'SABER', 'Reconoce a los miembros de su familia y su importancia.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Cosmos y Pensamiento', 'HACER', 'Elabora el árbol de su familia con dibujos o fotografías.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Cosmos y Pensamiento' AND grado = '1°'
     AND trimestre = 2 AND titulo = 'Disfrutamos de las abuelas y los abuelos'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Cosmos y Pensamiento', 'Práctica', 'Jugamos al «mata gente» o a saltar con la soga, juegos que nos enseñaron las abuelas y los abuelos.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Cosmos y Pensamiento', 'Teoría', 'Conversamos sobre los juegos tradicionales y lo que aprendemos de nuestros abuelos.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Cosmos y Pensamiento', 'Producción', 'Elaboramos un juguete sencillo tradicional (trompo de cartón o boliche) con material reciclado.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Cosmos y Pensamiento', 'Valoración', 'Contamos qué juego enseñaremos a la familia y por qué cuidamos a los abuelos.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Cosmos y Pensamiento', 'SER', 'Valora y respeta a las abuelas y los abuelos de su familia.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Cosmos y Pensamiento', 'SABER', 'Reconoce juegos tradicionales que practican sus abuelos.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Cosmos y Pensamiento', 'HACER', 'Elabora un juguete tradicional con material reciclado.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Cosmos y Pensamiento' AND grado = '1°'
     AND trimestre = 2 AND titulo = 'Respeto a las religiones y manifestaciones espirituales de acuerdo a las cosmovisiones de cada familia'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Cosmos y Pensamiento', 'Práctica', 'Escuchamos una canción o un relato de una celebración de la comunidad y la acompañamos con palmas.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Cosmos y Pensamiento', 'Teoría', 'Observamos imágenes de distintas celebraciones y creencias de las familias y conversamos con respeto sobre ellas.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Cosmos y Pensamiento', 'Producción', 'Dibujamos cómo celebra nuestra familia una fecha especial y lo compartimos.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Cosmos y Pensamiento', 'Valoración', 'Dialogamos sobre por qué respetamos las creencias de las demás familias.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Cosmos y Pensamiento', 'SER', 'Respeta las creencias y manifestaciones espirituales de otras familias.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Cosmos y Pensamiento', 'SABER', 'Reconoce que las familias tienen distintas creencias y celebraciones.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Cosmos y Pensamiento', 'HACER', 'Representa en un dibujo una celebración de su familia.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Cosmos y Pensamiento' AND grado = '1°'
     AND trimestre = 2 AND titulo = 'Creencias, Costumbres y tradiciones practicadas en la familia, escuela y comunidad'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Cosmos y Pensamiento', 'Práctica', 'Representamos jugando una costumbre de la comunidad: la siembra, una fiesta o un saludo tradicional.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Cosmos y Pensamiento', 'Teoría', 'Conversamos con láminas sobre creencias, costumbres y tradiciones de la familia, la escuela y la comunidad.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Cosmos y Pensamiento', 'Producción', 'Armamos en grupo un álbum de tradiciones con dibujos traídos de casa.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Cosmos y Pensamiento', 'Valoración', 'Contamos qué tradición nos gusta más y por qué la cuidamos.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Cosmos y Pensamiento', 'SER', 'Valora las costumbres y tradiciones de su familia y comunidad.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Cosmos y Pensamiento', 'SABER', 'Identifica costumbres y tradiciones de su comunidad.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Cosmos y Pensamiento', 'HACER', 'Participa en la elaboración de un álbum de tradiciones.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Cosmos y Pensamiento' AND grado = '1°'
     AND trimestre = 2 AND titulo = 'Hombres y mujeres comprometidos en el cuidado de la Madre Tierra'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Cosmos y Pensamiento', 'Práctica', 'Jugamos a «Guardianes de la Madre Tierra»: recogemos papeles del patio y regamos las plantas en equipos.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Cosmos y Pensamiento', 'Teoría', 'Observamos una lámina de una familia que cuida la naturaleza y conversamos qué hace cada persona.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Cosmos y Pensamiento', 'Producción', 'Dibujamos cómo nuestra familia cuida la Madre Tierra y lo exponemos en el aula.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Cosmos y Pensamiento', 'Valoración', 'Dialogamos sobre lo que haremos en casa para cuidar la naturaleza.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Cosmos y Pensamiento', 'SER', 'Asume con responsabilidad el cuidado de la naturaleza junto a su familia.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Cosmos y Pensamiento', 'SABER', 'Reconoce acciones de hombres y mujeres para cuidar la Madre Tierra.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Cosmos y Pensamiento', 'HACER', 'Realiza acciones sencillas de cuidado del entorno en la escuela.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Cosmos y Pensamiento' AND grado = '1°'
     AND trimestre = 2 AND titulo = 'Cuidamos a la Madre Tierra'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Cosmos y Pensamiento', 'Práctica', 'Jugamos a clasificar residuos en cajas de colores según si son papel, plástico o restos de comida.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Cosmos y Pensamiento', 'Teoría', 'Conversamos por qué no debemos tirar basura en la calle y para qué sirve cada contenedor.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Cosmos y Pensamiento', 'Producción', 'Elaboramos con el curso un basurero decorado para el aula con material reciclado.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Cosmos y Pensamiento', 'Valoración', 'Contamos qué residuo separamos hoy y cómo lo haremos en casa.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Cosmos y Pensamiento', 'SER', 'Cuida su entorno depositando los residuos en su lugar.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Cosmos y Pensamiento', 'SABER', 'Identifica los contenedores para separar los residuos.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Cosmos y Pensamiento', 'HACER', 'Clasifica residuos según su tipo en los contenedores del aula.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Cosmos y Pensamiento' AND grado = '1°'
     AND trimestre = 2 AND titulo = 'Música y movimiento'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Cosmos y Pensamiento', 'Práctica', 'Bailamos al ritmo de distintas músicas moviendo el cuerpo rápido, lento, alto y bajo.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Cosmos y Pensamiento', 'Teoría', 'Conversamos sobre cómo el cuerpo, los gestos y el movimiento sirven para expresar lo que sentimos.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Cosmos y Pensamiento', 'Producción', 'Creamos en grupo una pequeña coreografía con movimientos que inventamos.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Cosmos y Pensamiento', 'Valoración', 'Dialogamos sobre cómo nos sentimos al bailar y expresarnos con el cuerpo.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Cosmos y Pensamiento', 'SER', 'Disfruta y respeta la expresión corporal de sus compañeros.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Cosmos y Pensamiento', 'SABER', 'Reconoce que puede expresar emociones con el cuerpo y el movimiento.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Cosmos y Pensamiento', 'HACER', 'Crea movimientos corporales al ritmo de la música.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Cosmos y Pensamiento' AND grado = '1°'
     AND trimestre = 2 AND titulo = 'Respetamos la cultura de nuestro país'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Cosmos y Pensamiento', 'Práctica', 'Escuchamos música de una festividad de la comunidad y la acompañamos con instrumentos hechos de material reciclado.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Cosmos y Pensamiento', 'Teoría', 'Observamos imágenes de festividades, trajes e instrumentos de nuestro país y conversamos sobre ellos.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Cosmos y Pensamiento', 'Producción', 'Elaboramos un instrumento sencillo (maraca o tambor) y lo decoramos con colores de nuestra cultura.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Cosmos y Pensamiento', 'Valoración', 'Contamos qué festividad conocemos y por qué la respetamos.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Cosmos y Pensamiento', 'SER', 'Respeta y valora las manifestaciones culturales de su país.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Cosmos y Pensamiento', 'SABER', 'Reconoce festividades e instrumentos de su comunidad.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Cosmos y Pensamiento', 'HACER', 'Elabora un instrumento musical sencillo con material reciclado.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Cosmos y Pensamiento' AND grado = '1°'
     AND trimestre = 2 AND titulo = 'Realizamos actividades que nos gustan'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Cosmos y Pensamiento', 'Práctica', 'Jugamos por rincones donde niñas y niños elegimos libremente la actividad que más nos gusta.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Cosmos y Pensamiento', 'Teoría', 'Conversamos sobre las actividades que realizan hombres y mujeres en la familia y que todos podemos hacer.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Cosmos y Pensamiento', 'Producción', 'Dibujamos la actividad que más nos gusta y la presentamos al curso.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Cosmos y Pensamiento', 'Valoración', 'Dialogamos sobre por qué todos tenemos derecho a elegir nuestras actividades.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Cosmos y Pensamiento', 'SER', 'Respeta las preferencias de sus compañeros sin distinción.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Cosmos y Pensamiento', 'SABER', 'Reconoce que niñas y niños pueden realizar las mismas actividades.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Cosmos y Pensamiento', 'HACER', 'Representa en un dibujo la actividad que más le gusta.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Cosmos y Pensamiento' AND grado = '1°'
     AND trimestre = 2 AND titulo = 'El agua es fundamental para el cuerpo'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Cosmos y Pensamiento', 'Práctica', 'Hacemos ejercicios en el patio y luego tomamos agua, observando cómo nos sentimos antes y después.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Cosmos y Pensamiento', 'Teoría', 'Conversamos sobre por qué el cuerpo necesita agua y cuándo debemos beberla.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Cosmos y Pensamiento', 'Producción', 'Decoramos nuestra botella de agua con nuestro nombre para tenerla siempre en el aula.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Cosmos y Pensamiento', 'Valoración', 'Contamos cuántos vasos de agua tomamos hoy y cómo cuidaremos el agua.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Cosmos y Pensamiento', 'SER', 'Muestra hábitos de cuidado de su cuerpo al hidratarse.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Cosmos y Pensamiento', 'SABER', 'Reconoce la importancia del agua para el cuerpo.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Cosmos y Pensamiento', 'HACER', 'Decora y usa su botella de agua en las actividades del aula.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Cosmos y Pensamiento' AND grado = '1°'
     AND trimestre = 2 AND titulo = 'Practiquemos la responsabilidad en la comunidad'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Cosmos y Pensamiento', 'Práctica', 'Jugamos a llevar agua en vasitos sin derramarla y regamos las plantas del aula.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Cosmos y Pensamiento', 'Teoría', 'Observamos de dónde viene el agua y conversamos cómo la comunidad la cuida.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Cosmos y Pensamiento', 'Producción', 'Elaboramos un cartel con dibujos de acciones para cuidar el agua en la escuela.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Cosmos y Pensamiento', 'Valoración', 'Dialogamos sobre lo que haremos en casa para no desperdiciar agua.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Cosmos y Pensamiento', 'SER', 'Asume responsabilidad en el cuidado del agua.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Cosmos y Pensamiento', 'SABER', 'Reconoce de dónde viene el agua y cómo la cuida la comunidad.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Cosmos y Pensamiento', 'HACER', 'Elabora un cartel con acciones de cuidado del agua.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Cosmos y Pensamiento' AND grado = '1°'
     AND trimestre = 3 AND titulo = 'Valores en la comunidad practicadas en la Interacción social y la naturaleza'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Cosmos y Pensamiento', 'Práctica', 'Salimos al patio a observar plantas, animales y personas, y jugamos a saludar a la naturaleza.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Cosmos y Pensamiento', 'Teoría', 'Conversamos sobre los valores que practicamos en la comunidad: ayudar, compartir y cuidar la naturaleza.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Cosmos y Pensamiento', 'Producción', 'Elaboramos un dibujo colectivo de nuestra comunidad donde practicamos valores con las personas y la naturaleza.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Cosmos y Pensamiento', 'Valoración', 'Contamos qué valor practicamos hoy con la naturaleza o con las personas.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Cosmos y Pensamiento', 'SER', 'Practica valores de respeto con las personas y la naturaleza.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Cosmos y Pensamiento', 'SABER', 'Reconoce valores que se practican en la comunidad.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Cosmos y Pensamiento', 'HACER', 'Participa en un dibujo colectivo de la comunidad y sus valores.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Cosmos y Pensamiento' AND grado = '1°'
     AND trimestre = 3 AND titulo = 'Mi familia me cuida mientras voy creciendo'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Cosmos y Pensamiento', 'Práctica', 'Observamos fotografías de cuando éramos bebés y jugamos a imitar cómo hemos crecido.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Cosmos y Pensamiento', 'Teoría', 'Conversamos sobre los cuidados que nos dan mamá, papá y la familia desde que nacemos.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Cosmos y Pensamiento', 'Producción', 'Elaboramos una línea de crecimiento con dibujos de bebé, ahora y cuando seamos grandes.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Cosmos y Pensamiento', 'Valoración', 'Contamos cómo agradecemos a nuestra familia por cuidarnos.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Cosmos y Pensamiento', 'SER', 'Agradece y valora los cuidados que recibe de su familia.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Cosmos y Pensamiento', 'SABER', 'Reconoce los cuidados que recibe de su familia mientras crece.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Cosmos y Pensamiento', 'HACER', 'Elabora una línea de crecimiento con dibujos de sus etapas.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Cosmos y Pensamiento' AND grado = '1°'
     AND trimestre = 3 AND titulo = 'Practicando valores de respeto y responsabilidad'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Cosmos y Pensamiento', 'Práctica', 'Jugamos a cumplir encargos del aula por turnos: repartir materiales, ordenar y cuidar las plantas.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Cosmos y Pensamiento', 'Teoría', 'Conversamos sobre el respeto y la responsabilidad de varones y mujeres en las actividades de la familia.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Cosmos y Pensamiento', 'Producción', 'Elaboramos un cuadro de responsabilidades del curso con dibujos y nuestros nombres.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Cosmos y Pensamiento', 'Valoración', 'Dialogamos sobre cómo cumplimos hoy nuestro encargo.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Cosmos y Pensamiento', 'SER', 'Cumple con responsabilidad los encargos asignados en el aula.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Cosmos y Pensamiento', 'SABER', 'Reconoce el respeto y la responsabilidad como valores de la familia.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Cosmos y Pensamiento', 'HACER', 'Participa en la elaboración del cuadro de responsabilidades del curso.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Cosmos y Pensamiento' AND grado = '1°'
     AND trimestre = 3 AND titulo = 'Identidad sociocultural: lengua y vivencias en la familia y la comunidad'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Cosmos y Pensamiento', 'Práctica', 'Aprendemos un saludo y una canción corta en la lengua de la comunidad y la cantamos en ronda.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Cosmos y Pensamiento', 'Teoría', 'Conversamos sobre las lenguas que se hablan en nuestras familias y sobre nuestras vivencias en la comunidad.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Cosmos y Pensamiento', 'Producción', 'Dibujamos una vivencia de la familia y escribimos con ayuda una palabra en la lengua de la comunidad.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Cosmos y Pensamiento', 'Valoración', 'Contamos qué palabra aprendimos y con quién la usaremos en casa.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Cosmos y Pensamiento', 'SER', 'Valora la lengua y las vivencias de su familia y comunidad.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Cosmos y Pensamiento', 'SABER', 'Reconoce que en su comunidad se hablan distintas lenguas.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Cosmos y Pensamiento', 'HACER', 'Representa en un dibujo una vivencia de su familia.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Cosmos y Pensamiento' AND grado = '1°'
     AND trimestre = 3 AND titulo = 'El árbol, nuestro amigo'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Cosmos y Pensamiento', 'Práctica', 'Salimos al patio a abrazar un árbol, sentir su corteza y observar sus hojas y quién vive en él.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Cosmos y Pensamiento', 'Teoría', 'Conversamos sobre por qué los árboles nos dan oxígeno, sombra, alimento y hogar a los animales.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Cosmos y Pensamiento', 'Producción', 'Elaboramos un árbol con hojas secas y papeles reciclados para el aula.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Cosmos y Pensamiento', 'Valoración', 'Dialogamos sobre cómo cuidaremos los árboles de la escuela y del barrio.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Cosmos y Pensamiento', 'SER', 'Cuida y respeta los árboles de su entorno.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Cosmos y Pensamiento', 'SABER', 'Reconoce los beneficios que nos dan los árboles.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Cosmos y Pensamiento', 'HACER', 'Elabora un árbol con material natural y reciclado.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Cosmos y Pensamiento' AND grado = '1°'
     AND trimestre = 3 AND titulo = 'Un remedio para todos'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Cosmos y Pensamiento', 'Práctica', 'Olemos y tocamos plantas medicinales como la manzanilla y la menta, y adivinamos su nombre.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Cosmos y Pensamiento', 'Teoría', 'Conversamos sobre cómo la familia usa las plantas para curarse y por qué siempre con un adulto.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Cosmos y Pensamiento', 'Producción', 'Preparamos junto a la maestra o el maestro un mate de manzanilla y lo compartimos.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Cosmos y Pensamiento', 'Valoración', 'Contamos qué planta medicinal hay en nuestra casa y para qué se usa.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Cosmos y Pensamiento', 'SER', 'Valora el conocimiento de su familia sobre las plantas medicinales.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Cosmos y Pensamiento', 'SABER', 'Identifica algunas plantas medicinales de su comunidad.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Cosmos y Pensamiento', 'HACER', 'Participa en la preparación de un mate con plantas medicinales.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Cosmos y Pensamiento' AND grado = '1°'
     AND trimestre = 3 AND titulo = 'Principios ético-morales'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Cosmos y Pensamiento', 'Práctica', 'Jugamos a resolver un problema en el juego conversando, sin gritar ni empujar.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Cosmos y Pensamiento', 'Teoría', 'Conversamos con un cuento sobre el diálogo, el trato igual entre niñas y niños y la no violencia.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Cosmos y Pensamiento', 'Producción', 'Dramatizamos en grupos cómo dialogar para ponernos de acuerdo.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Cosmos y Pensamiento', 'Valoración', 'Dialogamos sobre qué hacemos cuando no estamos de acuerdo con un compañero.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Cosmos y Pensamiento', 'SER', 'Dialoga con respeto para resolver desacuerdos con sus compañeros.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Cosmos y Pensamiento', 'SABER', 'Reconoce el diálogo, la equidad y la no violencia como principios de convivencia.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Cosmos y Pensamiento', 'HACER', 'Representa situaciones de diálogo en dramatizaciones.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Cosmos y Pensamiento' AND grado = '1°'
     AND trimestre = 3 AND titulo = 'Los animales'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Cosmos y Pensamiento', 'Práctica', 'Imitamos los movimientos y sonidos de animales que viven libres en el campo y el bosque.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Cosmos y Pensamiento', 'Teoría', 'Escuchamos un cuento de animales y conversamos sobre los lugares donde viven y cómo respetarlos.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Cosmos y Pensamiento', 'Producción', 'Modelamos con plastilina un animal y el lugar donde vive.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Cosmos y Pensamiento', 'Valoración', 'Contamos qué animal nos gustó y cómo cuidaremos su hogar.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Cosmos y Pensamiento', 'SER', 'Respeta a los animales y los lugares donde viven.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Cosmos y Pensamiento', 'SABER', 'Reconoce animales y los lugares donde viven.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Cosmos y Pensamiento', 'HACER', 'Modela un animal y su hábitat con plastilina.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Cosmos y Pensamiento' AND grado = '1°'
     AND trimestre = 3 AND titulo = 'Cuidemos a los animales'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Cosmos y Pensamiento', 'Práctica', 'Jugamos a «Protectores de animales»: rescatamos animales de juguete escondidos y los llevamos a su hogar.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Cosmos y Pensamiento', 'Teoría', 'Conversamos sobre por qué no se cazan animales silvestres y cómo cuidamos a las mascotas.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Cosmos y Pensamiento', 'Producción', 'Elaboramos un cartel con dibujos que invita a cuidar a los animales.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Cosmos y Pensamiento', 'Valoración', 'Dialogamos sobre cómo cuidamos a los animales de casa y de la comunidad.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Cosmos y Pensamiento', 'SER', 'Muestra cuidado y respeto hacia los animales.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Cosmos y Pensamiento', 'SABER', 'Reconoce acciones para cuidar a los animales domésticos y silvestres.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Cosmos y Pensamiento', 'HACER', 'Elabora un cartel de cuidado de los animales.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Cosmos y Pensamiento' AND grado = '1°'
     AND trimestre = 3 AND titulo = 'Valores de la familia, la comunidad y la relación con la Madre Tierra'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Cosmos y Pensamiento', 'Práctica', 'Jugamos a «Dar y recibir»: intercambiamos semillas, hojas y objetos con un compañero y agradecemos.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Cosmos y Pensamiento', 'Teoría', 'Conversamos sobre la armonía, la complementariedad y la reciprocidad en la familia y con la Madre Tierra.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Cosmos y Pensamiento', 'Producción', 'Hacemos en grupo un mural donde la familia y la naturaleza se ayudan mutuamente.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Cosmos y Pensamiento', 'Valoración', 'Contamos qué dimos y qué recibimos hoy y cómo nos sentimos.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Cosmos y Pensamiento', 'SER', 'Practica la reciprocidad al compartir con sus compañeros.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Cosmos y Pensamiento', 'SABER', 'Reconoce valores de armonía y reciprocidad con la familia y la naturaleza.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Cosmos y Pensamiento', 'HACER', 'Participa en un mural sobre la relación con la Madre Tierra.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Cosmos y Pensamiento' AND grado = '1°'
     AND trimestre = 3 AND titulo = 'Jugamos a las y los reporteros ambientales'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Cosmos y Pensamiento', 'Práctica', 'Jugamos a ser reporteros ambientales entrevistando a un compañero sobre cómo cuida la naturaleza.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Cosmos y Pensamiento', 'Teoría', 'Conversamos para qué sirven el micrófono y la cámara y qué noticias del ambiente podemos contar.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Cosmos y Pensamiento', 'Producción', 'Construimos un micrófono y una cámara con cajas y material reciclado.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Cosmos y Pensamiento', 'Valoración', 'Presentamos nuestra noticia ambiental y escuchamos a los demás reporteros.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Cosmos y Pensamiento', 'SER', 'Participa con entusiasmo en el cuidado del ambiente.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Cosmos y Pensamiento', 'SABER', 'Reconoce problemas sencillos del ambiente de su comunidad.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Cosmos y Pensamiento', 'HACER', 'Construye un micrófono o una cámara con material reciclado.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Cosmos y Pensamiento' AND grado = '1°'
     AND trimestre = 3 AND titulo = 'Nuestras vivencias'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Cosmos y Pensamiento', 'Práctica', 'Contamos en ronda una vivencia de la familia, de la escuela o de la comunidad usando un objeto que trajimos.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Cosmos y Pensamiento', 'Teoría', 'Observamos imágenes de lo que hacen niñas y niños en distintos lugares y conversamos sobre ellas.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Cosmos y Pensamiento', 'Producción', 'Dibujamos nuestra vivencia favorita y la colgamos en el tendedero de recuerdos.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Cosmos y Pensamiento', 'Valoración', 'Escuchamos las vivencias de los compañeros y decimos qué nos gustó.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Cosmos y Pensamiento', 'SER', 'Escucha con respeto las vivencias de sus compañeros.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Cosmos y Pensamiento', 'SABER', 'Reconoce vivencias de la familia, la escuela y la comunidad.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Cosmos y Pensamiento', 'HACER', 'Representa en un dibujo una vivencia significativa.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Cosmos y Pensamiento' AND grado = '1°'
     AND trimestre = 3 AND titulo = 'Las personas llegamos a lugares cercanos y legos caminando'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Cosmos y Pensamiento', 'Práctica', 'Caminamos por los alrededores de la escuela hasta un árbol cercano y observamos el camino.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Cosmos y Pensamiento', 'Teoría', 'Conversamos sobre los lugares cercanos a los que llegamos caminando y cómo cuidamos los árboles del camino.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Cosmos y Pensamiento', 'Producción', 'Dibujamos el camino de la escuela al árbol con lo que vimos.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Cosmos y Pensamiento', 'Valoración', 'Contamos qué vimos en la caminata y cómo cuidaremos ese lugar.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Cosmos y Pensamiento', 'SER', 'Cuida los árboles y espacios por donde camina.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Cosmos y Pensamiento', 'SABER', 'Reconoce lugares cercanos a los que se llega caminando.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Cosmos y Pensamiento', 'HACER', 'Representa en un dibujo el recorrido que realizó.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Cosmos y Pensamiento' AND grado = '2°'
     AND trimestre = 1 AND titulo = 'Identidad personal, cultural, lingüística, mi nombre, mi familia, mi comunidad y autoestima (persona única)'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Cosmos y Pensamiento', 'Práctica', 'Nos presentamos en ronda diciendo nuestro nombre, de dónde es nuestra familia y una palabra en nuestra lengua.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Cosmos y Pensamiento', 'Teoría', 'Conversamos con un cuento sobre la identidad personal, cultural y lingüística y que cada persona es única.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Cosmos y Pensamiento', 'Producción', 'Elaboramos un libro «Así soy yo» con nuestro dibujo, nombre, familia y comunidad.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Cosmos y Pensamiento', 'Valoración', 'Compartimos lo que nos hace sentir orgullosos de quiénes somos.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Cosmos y Pensamiento', 'SER', 'Valora su identidad personal y cultural.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Cosmos y Pensamiento', 'SABER', 'Reconoce su nombre, su familia y su comunidad como parte de su identidad.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Cosmos y Pensamiento', 'HACER', 'Elabora un libro sobre sí mismo con dibujos y datos.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Cosmos y Pensamiento' AND grado = '2°'
     AND trimestre = 1 AND titulo = 'Valores y normas en las interrelaciones en las familias y la escuela'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Cosmos y Pensamiento', 'Práctica', 'Jugamos a respetar turnos en un juego de mesa y a pedir permiso para tomar materiales.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Cosmos y Pensamiento', 'Teoría', 'Conversamos sobre las normas que nos ayudan a vivir bien en la familia y en la escuela.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Cosmos y Pensamiento', 'Producción', 'Construimos con dibujos el acuerdo de normas del curso y lo pegamos en el aula.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Cosmos y Pensamiento', 'Valoración', 'Dialogamos sobre qué norma cumplimos hoy y cuál nos costó.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Cosmos y Pensamiento', 'SER', 'Cumple las normas de convivencia del aula.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Cosmos y Pensamiento', 'SABER', 'Reconoce valores y normas de la familia y la escuela.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Cosmos y Pensamiento', 'HACER', 'Participa en la elaboración del acuerdo de normas del curso.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Cosmos y Pensamiento' AND grado = '2°'
     AND trimestre = 1 AND titulo = 'Así soy yo'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Cosmos y Pensamiento', 'Práctica', 'Jugamos a «Adivina quién soy»: describimos cómo somos y los compañeros adivinan.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Cosmos y Pensamiento', 'Teoría', 'Conversamos sobre que todas las personas tenemos una identidad, un nombre y una familia propia.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Cosmos y Pensamiento', 'Producción', 'Completamos una ficha con nuestro dibujo, nombre y edad, y la decoramos.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Cosmos y Pensamiento', 'Valoración', 'Contamos qué nos hace únicos y escuchamos a los demás.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Cosmos y Pensamiento', 'SER', 'Muestra aprecio por sí mismo y por sus compañeros.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Cosmos y Pensamiento', 'SABER', 'Reconoce sus características personales y su identidad.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Cosmos y Pensamiento', 'HACER', 'Completa una ficha personal con su dibujo, su nombre y su edad.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Cosmos y Pensamiento' AND grado = '2°'
     AND trimestre = 1 AND titulo = 'El aseo es importante'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Cosmos y Pensamiento', 'Práctica', 'Practicamos el lavado de manos y de dientes con agua y jabón siguiendo una canción.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Cosmos y Pensamiento', 'Teoría', 'Conversamos con láminas sobre por qué el aseo diario previene enfermedades.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Cosmos y Pensamiento', 'Producción', 'Elaboramos un cartel con los pasos del aseo personal para el baño de la escuela.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Cosmos y Pensamiento', 'Valoración', 'Contamos qué hábito de aseo cumplimos hoy en casa y en la escuela.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Cosmos y Pensamiento', 'SER', 'Practica hábitos de aseo personal con responsabilidad.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Cosmos y Pensamiento', 'SABER', 'Reconoce la importancia del aseo diario para su salud.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Cosmos y Pensamiento', 'HACER', 'Realiza el lavado de manos y dientes siguiendo los pasos.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Cosmos y Pensamiento' AND grado = '2°'
     AND trimestre = 1 AND titulo = 'Normas de convivencia con equidad social de género y generacional, en una cultura sin discriminación (saludo'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Cosmos y Pensamiento', 'Práctica', 'Jugamos a «Las palabras de oro»: saludamos, pedimos permiso y damos gracias en distintas situaciones.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Cosmos y Pensamiento', 'Teoría', 'Conversamos sobre normas de convivencia que respetan a niñas, niños y mayores sin discriminar a nadie.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Cosmos y Pensamiento', 'Producción', 'Dramatizamos en grupos situaciones donde usamos el saludo, el orden y el pedir permiso.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Cosmos y Pensamiento', 'Valoración', 'Dialogamos sobre cómo nos sentimos cuando nos tratan con respeto.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Cosmos y Pensamiento', 'SER', 'Practica normas de cortesía con todas las personas sin discriminación.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Cosmos y Pensamiento', 'SABER', 'Reconoce normas de convivencia como saludar, pedir permiso y agradecer.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Cosmos y Pensamiento', 'HACER', 'Representa normas de convivencia en dramatizaciones.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Cosmos y Pensamiento' AND grado = '2°'
     AND trimestre = 1 AND titulo = 'Comprendemos la historia'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Cosmos y Pensamiento', 'Práctica', 'Escuchamos la historia de Amaya y su familia, y la dramatizamos con títeres.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Cosmos y Pensamiento', 'Teoría', 'Respondemos preguntas sobre la historia: qué hacer en casa para no enfermar y quién ayudó a limpiar.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Cosmos y Pensamiento', 'Producción', 'Dibujamos la parte de la historia que más nos gustó y la contamos al curso.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Cosmos y Pensamiento', 'Valoración', 'Conversamos sobre lo que aprendimos de la historia para cuidar nuestra salud en casa.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Cosmos y Pensamiento', 'SER', 'Escucha con atención y respeto las historias leídas en el aula.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Cosmos y Pensamiento', 'SABER', 'Comprende las ideas principales de una historia escuchada.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Cosmos y Pensamiento', 'HACER', 'Representa con un dibujo una parte de la historia.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Cosmos y Pensamiento' AND grado = '2°'
     AND trimestre = 1 AND titulo = '¡Las palabras mágicas son importantes!'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Cosmos y Pensamiento', 'Práctica', 'Jugamos a decir las palabras mágicas (por favor, gracias, perdón) en castellano y en la lengua de la comunidad.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Cosmos y Pensamiento', 'Teoría', 'Conversamos sobre las normas de convivencia en la escuela, la familia y la comunidad.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Cosmos y Pensamiento', 'Producción', 'Elaboramos tarjetas con las palabras mágicas para usarlas en el aula.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Cosmos y Pensamiento', 'Valoración', 'Contamos a quién le dijimos una palabra mágica hoy.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Cosmos y Pensamiento', 'SER', 'Usa expresiones de cortesía en su trato diario.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Cosmos y Pensamiento', 'SABER', 'Reconoce expresiones de cortesía para convivir en armonía.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Cosmos y Pensamiento', 'HACER', 'Elabora tarjetas con expresiones de cortesía.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Cosmos y Pensamiento' AND grado = '2°'
     AND trimestre = 1 AND titulo = 'Cuidamos nuestra salud integral'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Cosmos y Pensamiento', 'Práctica', 'Jugamos a elegir el camino seguro en un circuito del patio con señales de peligro y de seguridad.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Cosmos y Pensamiento', 'Teoría', 'Conversamos sobre cómo cuidar nuestra salud y nuestra seguridad en la calle y en la casa.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Cosmos y Pensamiento', 'Producción', 'Dibujamos el camino seguro de la escuela a la casa con las señales que conocemos.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Cosmos y Pensamiento', 'Valoración', 'Dialogamos sobre qué haremos para cuidarnos al ir y volver de la escuela.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Cosmos y Pensamiento', 'SER', 'Muestra precaución para cuidar su salud y seguridad.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Cosmos y Pensamiento', 'SABER', 'Identifica caminos y acciones seguras en su entorno.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Cosmos y Pensamiento', 'HACER', 'Representa en un dibujo el camino seguro a su casa.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Cosmos y Pensamiento' AND grado = '2°'
     AND trimestre = 1 AND titulo = 'Habilidades de autonomía, y confianza en sí mismo en las actividades cotidianas de la vida (higiene personal'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Cosmos y Pensamiento', 'Práctica', 'Practicamos solos lavarnos las manos, abrocharnos y servirnos la merienda en el aula.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Cosmos y Pensamiento', 'Teoría', 'Conversamos sobre las actividades diarias que ya podemos hacer solos para cuidar nuestro cuerpo.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Cosmos y Pensamiento', 'Producción', 'Elaboramos un reloj de rutinas con dibujos de lo que hacemos solos cada día.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Cosmos y Pensamiento', 'Valoración', 'Contamos qué logramos hacer solos hoy y cómo nos sentimos.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Cosmos y Pensamiento', 'SER', 'Muestra confianza en sí mismo al realizar sus rutinas.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Cosmos y Pensamiento', 'SABER', 'Reconoce hábitos de higiene, cuidado del cuerpo y alimentación.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Cosmos y Pensamiento', 'HACER', 'Realiza sus rutinas diarias con autonomía.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Cosmos y Pensamiento' AND grado = '2°'
     AND trimestre = 1 AND titulo = 'Todos somos diferentes e iguales en derechos: diversidad en la familia, escuela y comunidad'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Cosmos y Pensamiento', 'Práctica', 'Jugamos a encontrar parejas de niños con características diferentes en tarjetas y decimos qué nos hace únicos.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Cosmos y Pensamiento', 'Teoría', 'Conversamos sobre que todas las familias y personas son distintas y tienen los mismos derechos.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Cosmos y Pensamiento', 'Producción', 'Hacemos un mural de la diversidad con dibujos de nuestras familias.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Cosmos y Pensamiento', 'Valoración', 'Dialogamos sobre cómo tratamos a todos por igual.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Cosmos y Pensamiento', 'SER', 'Respeta la diversidad de sus compañeros y sus familias.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Cosmos y Pensamiento', 'SABER', 'Reconoce que todas las personas son diferentes e iguales en derechos.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Cosmos y Pensamiento', 'HACER', 'Participa en la elaboración de un mural de la diversidad.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Cosmos y Pensamiento' AND grado = '2°'
     AND trimestre = 1 AND titulo = 'Yo puedo hacerlo sola y solo'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Cosmos y Pensamiento', 'Práctica', 'Jugamos a «Yo puedo»: mostramos con mímica las actividades que hacemos solos cada día.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Cosmos y Pensamiento', 'Teoría', 'Describimos oralmente las actividades que realizamos en casa y en la escuela sin ayuda.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Cosmos y Pensamiento', 'Producción', 'Elaboramos un collage con recortes de las actividades que ya hacemos solos.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Cosmos y Pensamiento', 'Valoración', 'Contamos qué nueva actividad aprenderemos a hacer solos.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Cosmos y Pensamiento', 'SER', 'Muestra seguridad al realizar actividades por sí mismo.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Cosmos y Pensamiento', 'SABER', 'Reconoce las actividades que puede realizar sin ayuda.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Cosmos y Pensamiento', 'HACER', 'Elabora un collage de las actividades que realiza solo.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Cosmos y Pensamiento' AND grado = '2°'
     AND trimestre = 1 AND titulo = 'Gestionamos las emociones'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Cosmos y Pensamiento', 'Práctica', 'Jugamos a «El dado de las emociones»: al caer una carita, mostramos esa emoción con el cuerpo.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Cosmos y Pensamiento', 'Teoría', 'Conversamos sobre cómo expresamos alegría, tristeza, enojo o miedo y qué hacemos para calmarnos.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Cosmos y Pensamiento', 'Producción', 'Elaboramos el rincón de la calma con un frasco de purpurina y dibujos de emociones.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Cosmos y Pensamiento', 'Valoración', 'Contamos cómo nos sentimos hoy y qué nos ayuda a estar tranquilos.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Cosmos y Pensamiento', 'SER', 'Expresa sus emociones con respeto hacia los demás.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Cosmos y Pensamiento', 'SABER', 'Reconoce emociones básicas y formas de manejarlas.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Cosmos y Pensamiento', 'HACER', 'Elabora un recurso sencillo para calmarse.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Cosmos y Pensamiento' AND grado = '2°'
     AND trimestre = 1 AND titulo = 'Todos somos diferentes e iguales en derechos'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Cosmos y Pensamiento', 'Práctica', 'Observamos y comparamos nuestras manos, cabello y estatura con las de un compañero.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Cosmos y Pensamiento', 'Teoría', 'Conversamos sobre que todas las niñas y los niños somos diferentes pero tenemos los mismos derechos.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Cosmos y Pensamiento', 'Producción', 'Dibujamos a nuestro compañero mostrando lo que tenemos en común y lo diferente.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Cosmos y Pensamiento', 'Valoración', 'Dialogamos sobre cómo tratamos a todos con respeto.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Cosmos y Pensamiento', 'SER', 'Respeta las diferencias de sus compañeros.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Cosmos y Pensamiento', 'SABER', 'Reconoce que todos tienen los mismos derechos aunque sean diferentes.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Cosmos y Pensamiento', 'HACER', 'Representa semejanzas y diferencias con un compañero en un dibujo.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Cosmos y Pensamiento' AND grado = '2°'
     AND trimestre = 1 AND titulo = 'Todos vivimos en comunidad'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Cosmos y Pensamiento', 'Práctica', 'Repartimos frutas en grupos de tres para que todos reciban lo mismo.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Cosmos y Pensamiento', 'Teoría', 'Conversamos sobre cómo vivimos en comunidad compartiendo y respetando los derechos de todos.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Cosmos y Pensamiento', 'Producción', 'Modelamos con plastilina a las personas de nuestra comunidad y sus trabajos.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Cosmos y Pensamiento', 'Valoración', 'Contamos cómo compartimos hoy con los compañeros.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Cosmos y Pensamiento', 'SER', 'Comparte de manera equitativa con sus compañeros.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Cosmos y Pensamiento', 'SABER', 'Reconoce que en la comunidad todos tienen los mismos derechos.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Cosmos y Pensamiento', 'HACER', 'Modela a personas de su comunidad con plastilina.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Cosmos y Pensamiento' AND grado = '2°'
     AND trimestre = 1 AND titulo = 'Tenemos derechos y deberes'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Cosmos y Pensamiento', 'Práctica', 'Jugamos a clasificar tarjetas en «derechos» y «deberes» de las niñas y los niños.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Cosmos y Pensamiento', 'Teoría', 'Conversamos sobre los derechos que tenemos y los deberes que cumplimos para vivir en paz.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Cosmos y Pensamiento', 'Producción', 'Coloreamos y armamos un cartel de derechos y deberes para el aula.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Cosmos y Pensamiento', 'Valoración', 'Dialogamos sobre qué deber cumplimos hoy en casa y en la escuela.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Cosmos y Pensamiento', 'SER', 'Cumple sus deberes en la familia y la escuela.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Cosmos y Pensamiento', 'SABER', 'Diferencia derechos y deberes de las niñas y los niños.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Cosmos y Pensamiento', 'HACER', 'Elabora un cartel de derechos y deberes.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Cosmos y Pensamiento' AND grado = '2°'
     AND trimestre = 1 AND titulo = 'Comprendemos el pictograma'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Cosmos y Pensamiento', 'Práctica', 'Leemos juntos un pictograma siguiendo las imágenes con el dedo.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Cosmos y Pensamiento', 'Teoría', 'Recordamos la historia del pictograma y respondemos preguntas señalando las imágenes.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Cosmos y Pensamiento', 'Producción', 'Creamos un pictograma sencillo con dibujos sobre lo que hicimos en el día.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Cosmos y Pensamiento', 'Valoración', 'Contamos nuestro pictograma a un compañero.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Cosmos y Pensamiento', 'SER', 'Participa con interés en la lectura de imágenes.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Cosmos y Pensamiento', 'SABER', 'Comprende el mensaje de un pictograma.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Cosmos y Pensamiento', 'HACER', 'Crea un pictograma sencillo con dibujos.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Cosmos y Pensamiento' AND grado = '2°'
     AND trimestre = 1 AND titulo = '¡Los alimentos naturales y nutritivos son importantes!'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Cosmos y Pensamiento', 'Práctica', 'Armamos una lonchera de juguete eligiendo alimentos naturales y nutritivos entre varias imágenes.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Cosmos y Pensamiento', 'Teoría', 'Conversamos sobre los alimentos que nos ayudan a crecer sanos y fuertes.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Cosmos y Pensamiento', 'Producción', 'Elaboramos nuestra lonchera saludable con dibujos y escribimos nuestro nombre en ella.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Cosmos y Pensamiento', 'Valoración', 'Contamos qué alimento nutritivo llevaremos mañana.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Cosmos y Pensamiento', 'SER', 'Muestra preferencia por alimentos naturales y nutritivos.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Cosmos y Pensamiento', 'SABER', 'Reconoce alimentos naturales y nutritivos.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Cosmos y Pensamiento', 'HACER', 'Elabora una lonchera saludable con dibujos.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Cosmos y Pensamiento' AND grado = '2°'
     AND trimestre = 2 AND titulo = 'Cosmovisiones y manifestaciones en la familia, escuela y comunidad'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Cosmos y Pensamiento', 'Práctica', 'Representamos jugando una celebración de la comunidad con música, ofrendas y saludos.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Cosmos y Pensamiento', 'Teoría', 'Conversamos sobre las cosmovisiones y manifestaciones de la familia y la comunidad con la naturaleza.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Cosmos y Pensamiento', 'Producción', 'Dibujamos una manifestación cultural de nuestra comunidad y la explicamos.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Cosmos y Pensamiento', 'Valoración', 'Dialogamos sobre por qué respetamos las manifestaciones de otras familias.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Cosmos y Pensamiento', 'SER', 'Respeta las manifestaciones culturales de su comunidad.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Cosmos y Pensamiento', 'SABER', 'Reconoce manifestaciones de su familia y comunidad.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Cosmos y Pensamiento', 'HACER', 'Representa una manifestación cultural en un dibujo.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Cosmos y Pensamiento' AND grado = '2°'
     AND trimestre = 2 AND titulo = 'Vivir en armonía en la familia, comunidad, el medio natural y cultural practicando los valores de reciprocidad'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Cosmos y Pensamiento', 'Práctica', 'Jugamos a «Ayni en el aula»: nos ayudamos por turnos a terminar una tarea.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Cosmos y Pensamiento', 'Teoría', 'Conversamos sobre la reciprocidad y la armonía con la familia, la comunidad y la naturaleza.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Cosmos y Pensamiento', 'Producción', 'Hacemos en grupo un trabajo de ayuda mutua: un jardín pequeño o un mural.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Cosmos y Pensamiento', 'Valoración', 'Contamos cómo nos ayudamos hoy unos a otros.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Cosmos y Pensamiento', 'SER', 'Practica la reciprocidad y la ayuda mutua.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Cosmos y Pensamiento', 'SABER', 'Reconoce la reciprocidad como valor para vivir en armonía.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Cosmos y Pensamiento', 'HACER', 'Participa en un trabajo de ayuda mutua del curso.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Cosmos y Pensamiento' AND grado = '2°'
     AND trimestre = 2 AND titulo = 'Vivamos en armonía'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Cosmos y Pensamiento', 'Práctica', 'Jugamos a «El aula en paz»: hablamos en voz baja, compartimos y nos ayudamos en un juego de rincones.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Cosmos y Pensamiento', 'Teoría', 'Observamos imágenes y describimos acciones que crean paz en casa, en la escuela y con la naturaleza.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Cosmos y Pensamiento', 'Producción', 'Elaboramos una paloma de la paz con nuestras manos pintadas.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Cosmos y Pensamiento', 'Valoración', 'Dialogamos sobre qué hicimos hoy para vivir en armonía.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Cosmos y Pensamiento', 'SER', 'Contribuye a crear un ambiente de paz en el aula.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Cosmos y Pensamiento', 'SABER', 'Reconoce acciones que favorecen la armonía.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Cosmos y Pensamiento', 'HACER', 'Elabora una paloma de la paz con sus manos.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Cosmos y Pensamiento' AND grado = '2°'
     AND trimestre = 2 AND titulo = 'Todos ayudamos'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Cosmos y Pensamiento', 'Práctica', 'Jugamos a ordenar y limpiar el aula en equipos con escobas y paños pequeños.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Cosmos y Pensamiento', 'Teoría', 'Conversamos sobre por qué todos ayudamos en los quehaceres de la casa, la escuela y el barrio.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Cosmos y Pensamiento', 'Producción', 'Elaboramos una lista con dibujos de cómo ayudaremos en casa esta semana.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Cosmos y Pensamiento', 'Valoración', 'Contamos qué tarea hicimos y cómo ayudó a la familia.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Cosmos y Pensamiento', 'SER', 'Colabora en el cuidado de su casa y su escuela.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Cosmos y Pensamiento', 'SABER', 'Reconoce que todos ayudan en los quehaceres.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Cosmos y Pensamiento', 'HACER', 'Realiza tareas de orden y limpieza en el aula.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Cosmos y Pensamiento' AND grado = '2°'
     AND trimestre = 2 AND titulo = 'Afectividad, respeto a sí mismo y de todas las personas y otras formas de vida con responsabilidad y sin…'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Cosmos y Pensamiento', 'Práctica', 'Jugamos a «Te cuido»: en parejas cuidamos una planta o un muñeco durante la jornada.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Cosmos y Pensamiento', 'Teoría', 'Conversamos sobre el respeto a uno mismo, a las personas y a otras formas de vida sin discriminar.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Cosmos y Pensamiento', 'Producción', 'Dibujamos cómo cuidamos a las personas, los animales y las plantas.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Cosmos y Pensamiento', 'Valoración', 'Dialogamos sobre cómo nos sentimos al cuidar a otro ser vivo.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Cosmos y Pensamiento', 'SER', 'Respeta a las personas y a otras formas de vida.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Cosmos y Pensamiento', 'SABER', 'Reconoce el respeto y el afecto hacia sí mismo y los demás.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Cosmos y Pensamiento', 'HACER', 'Cuida responsablemente una planta o un objeto durante la jornada.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Cosmos y Pensamiento' AND grado = '2°'
     AND trimestre = 2 AND titulo = 'Valoramos los espacios que tenemos en nuestra comunidad'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Cosmos y Pensamiento', 'Práctica', 'Recorremos los espacios de la escuela y la comunidad (cancha, plaza, parque) y observamos su estado.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Cosmos y Pensamiento', 'Teoría', 'Conversamos sobre qué acciones ayudan a cuidar los espacios de nuestra comunidad.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Cosmos y Pensamiento', 'Producción', 'Elaboramos carteles con dibujos para cuidar los espacios del barrio.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Cosmos y Pensamiento', 'Valoración', 'Contamos qué espacio de la comunidad nos gusta y cómo lo cuidaremos.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Cosmos y Pensamiento', 'SER', 'Cuida los espacios comunes de su comunidad.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Cosmos y Pensamiento', 'SABER', 'Reconoce los espacios que tiene su comunidad.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Cosmos y Pensamiento', 'HACER', 'Elabora carteles para cuidar los espacios comunes.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Cosmos y Pensamiento' AND grado = '2°'
     AND trimestre = 2 AND titulo = 'Mujeres y hombres somos responsables de evitar la contaminación'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Cosmos y Pensamiento', 'Práctica', 'Hacemos una pequeña campaña de limpieza del patio con guantes y bolsas.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Cosmos y Pensamiento', 'Teoría', 'Conversamos sobre cómo mujeres y hombres de la comunidad evitan la contaminación.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Cosmos y Pensamiento', 'Producción', 'Elaboramos un afiche con dibujos de acciones contra la contaminación.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Cosmos y Pensamiento', 'Valoración', 'Dialogamos sobre qué haremos en casa para no contaminar.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Cosmos y Pensamiento', 'SER', 'Asume con responsabilidad acciones contra la contaminación.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Cosmos y Pensamiento', 'SABER', 'Reconoce acciones que evitan la contaminación.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Cosmos y Pensamiento', 'HACER', 'Participa en una campaña de limpieza del patio.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Cosmos y Pensamiento' AND grado = '2°'
     AND trimestre = 2 AND titulo = 'Creencias y espiritualidades que se manifiestan en la familia y/o comunidad respetando la libertad de…'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Cosmos y Pensamiento', 'Práctica', 'Escuchamos un relato de una celebración familiar y la acompañamos con música y palmas.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Cosmos y Pensamiento', 'Teoría', 'Conversamos con respeto sobre las distintas creencias y espiritualidades de las familias.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Cosmos y Pensamiento', 'Producción', 'Dibujamos una celebración especial de nuestra familia y la compartimos.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Cosmos y Pensamiento', 'Valoración', 'Dialogamos sobre por qué respetamos lo que creen otras familias.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Cosmos y Pensamiento', 'SER', 'Respeta la libertad de creencias de sus compañeros.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Cosmos y Pensamiento', 'SABER', 'Reconoce que las familias tienen distintas creencias.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Cosmos y Pensamiento', 'HACER', 'Representa en un dibujo una celebración de su familia.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Cosmos y Pensamiento' AND grado = '2°'
     AND trimestre = 2 AND titulo = 'Los elementos naturales son importantes'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Cosmos y Pensamiento', 'Práctica', 'Jugamos a «¿Qué nos falta?»: tocamos agua, tierra, sentimos el aire y el sol en el patio.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Cosmos y Pensamiento', 'Teoría', 'Conversamos sobre el agua, la tierra, el aire y el sol y por qué los necesitamos para vivir.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Cosmos y Pensamiento', 'Producción', 'Elaboramos una rueda de los elementos naturales con dibujos.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Cosmos y Pensamiento', 'Valoración', 'Dialogamos sobre cómo cuidaremos los elementos de la naturaleza.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Cosmos y Pensamiento', 'SER', 'Valora los elementos de la naturaleza.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Cosmos y Pensamiento', 'SABER', 'Reconoce los elementos naturales y su importancia.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Cosmos y Pensamiento', 'HACER', 'Elabora una rueda de los elementos naturales.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Cosmos y Pensamiento' AND grado = '2°'
     AND trimestre = 2 AND titulo = 'Cuidado del agua'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Cosmos y Pensamiento', 'Práctica', 'Jugamos a trasladar agua con esponjas sin desperdiciarla y regamos las plantas.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Cosmos y Pensamiento', 'Teoría', 'Mencionamos las actividades que haremos para cuidar el agua en la escuela y en la familia.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Cosmos y Pensamiento', 'Producción', 'Decoramos una botella o recipiente para guardar agua de forma creativa.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Cosmos y Pensamiento', 'Valoración', 'Contamos cómo cuidamos el agua hoy.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Cosmos y Pensamiento', 'SER', 'Cuida el agua en sus actividades diarias.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Cosmos y Pensamiento', 'SABER', 'Reconoce formas de cuidar el agua.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Cosmos y Pensamiento', 'HACER', 'Decora un recipiente para guardar agua.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Cosmos y Pensamiento' AND grado = '2°'
     AND trimestre = 2 AND titulo = 'Antes de beber es necesario purificar el agua'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Cosmos y Pensamiento', 'Práctica', 'Observamos agua turbia y agua limpia, y filtramos agua turbia con tela y algodón.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Cosmos y Pensamiento', 'Teoría', 'Conversamos por qué debemos hervir o purificar el agua antes de beberla.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Cosmos y Pensamiento', 'Producción', 'Elaboramos con ayuda un filtro sencillo con una botella cortada, algodón y arena.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Cosmos y Pensamiento', 'Valoración', 'Dialogamos sobre cómo tomamos agua segura en casa.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Cosmos y Pensamiento', 'SER', 'Muestra cuidado de su salud al consumir agua segura.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Cosmos y Pensamiento', 'SABER', 'Reconoce la importancia de purificar el agua antes de beber.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Cosmos y Pensamiento', 'HACER', 'Elabora un filtro sencillo de agua con ayuda.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Cosmos y Pensamiento' AND grado = '2°'
     AND trimestre = 2 AND titulo = 'Ahorramos agua en la comunidad'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Cosmos y Pensamiento', 'Práctica', 'Jugamos a «El grifo cerrado»: practicamos lavarnos las manos cerrando el grifo mientras usamos jabón.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Cosmos y Pensamiento', 'Teoría', 'Conversamos sobre cómo ahorrar agua en casa, en la escuela y en la comunidad.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Cosmos y Pensamiento', 'Producción', 'Elaboramos una gota de agua de papel con un compromiso para ahorrar agua.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Cosmos y Pensamiento', 'Valoración', 'Contamos qué haremos en casa para ahorrar agua.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Cosmos y Pensamiento', 'SER', 'Asume compromisos para ahorrar agua.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Cosmos y Pensamiento', 'SABER', 'Reconoce formas de ahorrar agua en la comunidad.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Cosmos y Pensamiento', 'HACER', 'Elabora un compromiso para ahorrar agua.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Cosmos y Pensamiento' AND grado = '2°'
     AND trimestre = 2 AND titulo = 'Valoramos nuestra identidad'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Cosmos y Pensamiento', 'Práctica', 'Nos vestimos con prendas o accesorios de distintas culturas de Bolivia y desfilamos en el aula.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Cosmos y Pensamiento', 'Teoría', 'Conversamos sobre las creencias, normas y tradiciones de las naciones y culturas de Bolivia.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Cosmos y Pensamiento', 'Producción', 'Coloreamos a niñas y niños con trajes de distintas culturas y armamos un mural.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Cosmos y Pensamiento', 'Valoración', 'Dialogamos sobre por qué valoramos todas las culturas de Bolivia.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Cosmos y Pensamiento', 'SER', 'Valora su identidad y la de otras culturas de Bolivia.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Cosmos y Pensamiento', 'SABER', 'Reconoce tradiciones de distintas culturas de Bolivia.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Cosmos y Pensamiento', 'HACER', 'Participa en un mural de las culturas de Bolivia.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Cosmos y Pensamiento' AND grado = '2°'
     AND trimestre = 2 AND titulo = 'Nos organizamos frente a los desastres naturales'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Cosmos y Pensamiento', 'Práctica', 'Practicamos un simulacro de sismo o inundación: nos protegemos y salimos en orden.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Cosmos y Pensamiento', 'Teoría', 'Conversamos sobre qué hacer cuando ocurre un desastre y qué cosas debemos tener listas.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Cosmos y Pensamiento', 'Producción', 'Armamos con dibujos y objetos la mochila de emergencia del curso.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Cosmos y Pensamiento', 'Valoración', 'Dialogamos sobre qué haremos en casa si ocurre un desastre.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Cosmos y Pensamiento', 'SER', 'Actúa con calma y orden ante situaciones de emergencia.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Cosmos y Pensamiento', 'SABER', 'Reconoce acciones para protegerse en un desastre natural.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Cosmos y Pensamiento', 'HACER', 'Participa en el armado de la mochila de emergencia.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Cosmos y Pensamiento' AND grado = '2°'
     AND trimestre = 3 AND titulo = 'Relaciones de convivencia armónica intercultural con el cosmos y la naturaleza para vivir bien (priorizar la…'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Cosmos y Pensamiento', 'Práctica', 'Salimos a observar el cielo, el sol y las plantas, y jugamos a agradecer a la naturaleza.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Cosmos y Pensamiento', 'Teoría', 'Conversamos sobre la convivencia con el cosmos y la naturaleza para priorizar la vida y el bienestar.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Cosmos y Pensamiento', 'Producción', 'Elaboramos un dibujo del cielo, la tierra y las personas viviendo en armonía.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Cosmos y Pensamiento', 'Valoración', 'Dialogamos sobre cómo cuidamos la vida de las personas, los animales y las plantas.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Cosmos y Pensamiento', 'SER', 'Respeta la vida y la naturaleza en sus acciones.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Cosmos y Pensamiento', 'SABER', 'Reconoce la relación de las personas con el cosmos y la naturaleza.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Cosmos y Pensamiento', 'HACER', 'Representa la convivencia con la naturaleza en un dibujo.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Cosmos y Pensamiento' AND grado = '2°'
     AND trimestre = 3 AND titulo = 'Tradiciones, valores, costumbres, en actividades productivas de la familia y comunidad'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Cosmos y Pensamiento', 'Práctica', 'Representamos jugando una actividad productiva de la familia: sembrar, cosechar o vender.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Cosmos y Pensamiento', 'Teoría', 'Conversamos sobre las tradiciones, valores y costumbres que acompañan el trabajo de la familia.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Cosmos y Pensamiento', 'Producción', 'Elaboramos con masa o plastilina productos que hacen nuestras familias.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Cosmos y Pensamiento', 'Valoración', 'Contamos cómo ayudamos a nuestra familia en su trabajo.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Cosmos y Pensamiento', 'SER', 'Valora el trabajo de su familia y comunidad.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Cosmos y Pensamiento', 'SABER', 'Reconoce tradiciones y valores en las actividades productivas.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Cosmos y Pensamiento', 'HACER', 'Elabora productos de su comunidad con masa o plastilina.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Cosmos y Pensamiento' AND grado = '2°'
     AND trimestre = 3 AND titulo = 'Relaciones de convivencia con la naturaleza'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Cosmos y Pensamiento', 'Práctica', 'Jugamos a «Buen trato»: mostramos cómo tratar a personas, plantas y animales con cuidado.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Cosmos y Pensamiento', 'Teoría', 'Conversamos sobre cómo es la convivencia en la comunidad y el trato hacia la naturaleza.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Cosmos y Pensamiento', 'Producción', 'Marcamos y coloreamos en láminas las acciones de buena convivencia.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Cosmos y Pensamiento', 'Valoración', 'Dialogamos sobre cómo tratamos hoy a las plantas y los animales.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Cosmos y Pensamiento', 'SER', 'Trata con cuidado a las personas, las plantas y los animales.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Cosmos y Pensamiento', 'SABER', 'Reconoce acciones de buena convivencia con la naturaleza.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Cosmos y Pensamiento', 'HACER', 'Identifica y colorea acciones de buena convivencia.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Cosmos y Pensamiento' AND grado = '2°'
     AND trimestre = 3 AND titulo = 'Tradiciones y costumbres culturales practicadas en la familia y la comunidad que promueven la convivencia…'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Cosmos y Pensamiento', 'Práctica', 'Participamos en una ronda o un juego tradicional que se practica en las fiestas de la comunidad.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Cosmos y Pensamiento', 'Teoría', 'Conversamos sobre tradiciones y costumbres que nos ayudan a convivir en paz.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Cosmos y Pensamiento', 'Producción', 'Dibujamos una tradición de la comunidad que une a las familias.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Cosmos y Pensamiento', 'Valoración', 'Contamos qué tradición practicamos con nuestra familia.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Cosmos y Pensamiento', 'SER', 'Valora las tradiciones que promueven la convivencia pacífica.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Cosmos y Pensamiento', 'SABER', 'Reconoce tradiciones y costumbres de su comunidad.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Cosmos y Pensamiento', 'HACER', 'Representa una tradición de su comunidad.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Cosmos y Pensamiento' AND grado = '2°'
     AND trimestre = 3 AND titulo = 'Plantas medicinales'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Cosmos y Pensamiento', 'Práctica', 'Olemos y tocamos plantas medicinales de la comunidad y las clasificamos por su aroma.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Cosmos y Pensamiento', 'Teoría', 'Conversamos sobre qué son las plantas medicinales y cómo las usa la familia con ayuda de un adulto.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Cosmos y Pensamiento', 'Producción', 'Elaboramos un herbario sencillo con hojas de plantas medicinales.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Cosmos y Pensamiento', 'Valoración', 'Contamos qué planta medicinal conocemos en casa.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Cosmos y Pensamiento', 'SER', 'Valora las plantas medicinales de su comunidad.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Cosmos y Pensamiento', 'SABER', 'Reconoce plantas medicinales y sus usos.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Cosmos y Pensamiento', 'HACER', 'Elabora un herbario sencillo de plantas medicinales.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Cosmos y Pensamiento' AND grado = '2°'
     AND trimestre = 3 AND titulo = 'Protejamos el hábitat de las planta'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Cosmos y Pensamiento', 'Práctica', 'Observamos en el patio dónde crecen las plantas y qué cosas las dañan, como la basura o el pisoteo.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Cosmos y Pensamiento', 'Teoría', 'Describimos láminas de lugares cuidados y contaminados y conversamos cómo proteger el hogar de las plantas.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Cosmos y Pensamiento', 'Producción', 'Pintamos caritas felices o tristes en las imágenes y sembramos una plantita en un vaso.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Cosmos y Pensamiento', 'Valoración', 'Dialogamos sobre cómo cuidaremos las plantas del aula y de la casa.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Cosmos y Pensamiento', 'SER', 'Cuida el lugar donde crecen las plantas.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Cosmos y Pensamiento', 'SABER', 'Diferencia lugares cuidados y contaminados donde viven las plantas.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Cosmos y Pensamiento', 'HACER', 'Siembra y cuida una planta en un vaso.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Cosmos y Pensamiento' AND grado = '2°'
     AND trimestre = 3 AND titulo = 'Los valores vinculados con la identidad cultural, el cuidado y protección de la Madre Tierra'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Cosmos y Pensamiento', 'Práctica', 'Jugamos a «Somos la Madre Tierra»: cada uno representa un elemento y nos cuidamos en ronda.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Cosmos y Pensamiento', 'Teoría', 'Conversamos sobre los valores de nuestra cultura que nos enseñan a cuidar y proteger la Madre Tierra.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Cosmos y Pensamiento', 'Producción', 'Elaboramos un mural con dibujos de cómo nuestra familia y nuestra cultura cuidan la naturaleza.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Cosmos y Pensamiento', 'Valoración', 'Contamos qué compromiso asumimos para proteger la Madre Tierra.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Cosmos y Pensamiento', 'SER', 'Asume valores de cuidado de la Madre Tierra.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Cosmos y Pensamiento', 'SABER', 'Reconoce valores culturales vinculados al cuidado de la naturaleza.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Cosmos y Pensamiento', 'HACER', 'Participa en un mural de cuidado de la Madre Tierra.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Cosmos y Pensamiento' AND grado = '2°'
     AND trimestre = 3 AND titulo = 'Cuidamos los animales en peligro de desaparecer (extinción)'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Cosmos y Pensamiento', 'Práctica', 'Jugamos a encontrar parejas de imágenes de animales en peligro de desaparecer, como el cóndor o el jucumari.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Cosmos y Pensamiento', 'Teoría', 'Conversamos sobre por qué algunos animales están en peligro y cómo podemos cuidarlos.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Cosmos y Pensamiento', 'Producción', 'Elaboramos una máscara del animal en peligro que más nos gustó.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Cosmos y Pensamiento', 'Valoración', 'Contamos qué haremos para proteger a los animales de Bolivia.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Cosmos y Pensamiento', 'SER', 'Muestra interés por proteger a los animales en peligro.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Cosmos y Pensamiento', 'SABER', 'Reconoce animales de Bolivia en peligro de desaparecer.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Cosmos y Pensamiento', 'HACER', 'Elabora una máscara de un animal en peligro.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Cosmos y Pensamiento' AND grado = '2°'
     AND trimestre = 3 AND titulo = 'Respetamos el hábitat de los animales'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Cosmos y Pensamiento', 'Práctica', 'Jugamos a llevar cada animal de juguete a su hogar: el agua, el bosque, el cielo o la casa.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Cosmos y Pensamiento', 'Teoría', 'Conversamos sobre por qué los animales son felices en su hábitat y no debemos sacarlos de él.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Cosmos y Pensamiento', 'Producción', 'Armamos en grupo una maqueta sencilla con los hábitats de los animales.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Cosmos y Pensamiento', 'Valoración', 'Dialogamos sobre cómo respetamos el hogar de los animales.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Cosmos y Pensamiento', 'SER', 'Respeta el hábitat de los animales.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Cosmos y Pensamiento', 'SABER', 'Relaciona a los animales con el lugar donde viven.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Cosmos y Pensamiento', 'HACER', 'Participa en una maqueta de los hábitats de los animales.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Cosmos y Pensamiento' AND grado = '2°'
     AND trimestre = 3 AND titulo = 'Respeto y amor a la Madre Tierra'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Cosmos y Pensamiento', 'Práctica', 'Jugamos a ser vehículos que caminan, pedalean o echan humo, y comparamos cuáles contaminan.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Cosmos y Pensamiento', 'Teoría', 'Conversamos sobre el daño que causan algunos medios de transporte y cómo amar y cuidar la Madre Tierra.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Cosmos y Pensamiento', 'Producción', 'Elaboramos un dibujo de un medio de transporte que no contamina, como la bicicleta.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Cosmos y Pensamiento', 'Valoración', 'Contamos qué haremos para contaminar menos con nuestra familia.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Cosmos y Pensamiento', 'SER', 'Muestra amor y respeto hacia la Madre Tierra.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Cosmos y Pensamiento', 'SABER', 'Reconoce medios de transporte que contaminan y que no contaminan.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Cosmos y Pensamiento', 'HACER', 'Representa un medio de transporte que no contamina.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Cosmos y Pensamiento' AND grado = '2°'
     AND trimestre = 3 AND titulo = 'Cuidamos nuestra integridad'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Cosmos y Pensamiento', 'Práctica', 'Jugamos en el patio a cruzar una calle dibujada con semáforo y paso de cebra.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Cosmos y Pensamiento', 'Teoría', 'Conversamos sobre cómo cuidarnos como peatones en la acera y al cruzar la calle.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Cosmos y Pensamiento', 'Producción', 'Elaboramos un semáforo con cartón y papeles de colores.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Cosmos y Pensamiento', 'Valoración', 'Dialogamos sobre cómo cruzaremos la calle con la familia.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Cosmos y Pensamiento', 'SER', 'Muestra precaución al caminar y cruzar la calle.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Cosmos y Pensamiento', 'SABER', 'Reconoce normas de seguridad del peatón.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Cosmos y Pensamiento', 'HACER', 'Elabora un semáforo con material reciclado.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Cosmos y Pensamiento' AND grado = '2°'
     AND trimestre = 3 AND titulo = 'Las relaciones de convivencia armónica'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Cosmos y Pensamiento', 'Práctica', 'Plantamos con la familia o el curso un arbolito en la escuela siguiendo los pasos de la forestación.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Cosmos y Pensamiento', 'Teoría', 'Ordenamos imágenes de cómo se planta un árbol y conversamos por qué la forestación cuida la vida.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Cosmos y Pensamiento', 'Producción', 'Elaboramos un cartel con nuestro compromiso de regar el árbol plantado.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Cosmos y Pensamiento', 'Valoración', 'Contamos cómo nos sentimos al plantar un árbol.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Cosmos y Pensamiento', 'SER', 'Convive en armonía cuidando los sistemas de vida.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Cosmos y Pensamiento', 'SABER', 'Reconoce la secuencia para plantar un árbol.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Cosmos y Pensamiento', 'HACER', 'Participa en la plantación y el cuidado de un árbol.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Cosmos y Pensamiento' AND grado = '2°'
     AND trimestre = 3 AND titulo = 'Evitemos accidentes'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Cosmos y Pensamiento', 'Práctica', 'Jugamos a identificar en imágenes los artefactos eléctricos de la casa y cuáles no debemos tocar.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Cosmos y Pensamiento', 'Teoría', 'Conversamos sobre los peligros de enchufes y artefactos eléctricos y cómo evitar accidentes.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Cosmos y Pensamiento', 'Producción', 'Elaboramos un cartel de «Peligro, no tocar» para pegar junto a los enchufes de casa.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Cosmos y Pensamiento', 'Valoración', 'Dialogamos sobre qué haremos si vemos un cable en mal estado.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Cosmos y Pensamiento', 'SER', 'Muestra precaución ante los artefactos eléctricos.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Cosmos y Pensamiento', 'SABER', 'Reconoce peligros de los artefactos eléctricos en casa.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Cosmos y Pensamiento', 'HACER', 'Elabora un cartel de prevención de accidentes eléctricos.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Comunidad y Sociedad' AND grado = '1°'
     AND trimestre = 1 AND titulo = 'Bienestar personal, familiar como forma de complementariedad y reciprocidad en la comunidad'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Comunidad y Sociedad', 'Práctica', 'Jugamos a «Me cuido y te cuido»: en parejas nos ayudamos a ponernos la chamarra y a guardar las cosas.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Teoría', 'Conversamos sobre cómo la familia y la comunidad se ayudan para estar bien.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Producción', 'Dibujamos a nuestra familia ayudándose en una tarea de la casa.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Valoración', 'Contamos cómo ayudamos hoy a alguien del curso.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Comunidad y Sociedad', 'SER', 'Practica la ayuda mutua con su familia y compañeros.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'SABER', 'Reconoce la complementariedad y la reciprocidad en su familia.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'HACER', 'Representa la ayuda mutua de su familia en un dibujo.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Comunidad y Sociedad' AND grado = '1°'
     AND trimestre = 1 AND titulo = 'Consignas simples en situaciones de juegos, dinámicas, canciones entre otros'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Comunidad y Sociedad', 'Práctica', 'Jugamos a «Simón dice» siguiendo consignas sencillas: tocar, saltar, sentarse, levantar la mano.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Teoría', 'Escuchamos canciones y dinámicas con consignas y conversamos por qué es importante escuchar con atención.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Producción', 'Creamos en grupo una consigna nueva y la enseñamos al curso.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Valoración', 'Dialogamos sobre qué consigna nos costó más seguir.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Comunidad y Sociedad', 'SER', 'Escucha con atención las consignas de la maestra o el maestro.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'SABER', 'Comprende consignas simples en juegos y canciones.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'HACER', 'Sigue consignas simples en juegos y dinámicas.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Comunidad y Sociedad' AND grado = '1°'
     AND trimestre = 1 AND titulo = 'Expresión de ideas, emociones, pensamientos, sentimientos'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Comunidad y Sociedad', 'Práctica', 'Jugamos a «La caja de los sentimientos»: sacamos una carita y contamos cuándo nos sentimos así.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Teoría', 'Conversamos sobre cómo expresar lo que pensamos y sentimos con palabras, gestos y dibujos.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Producción', 'Dibujamos lo que sentimos hoy y lo explicamos al curso.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Valoración', 'Escuchamos con respeto lo que sienten los compañeros.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Comunidad y Sociedad', 'SER', 'Escucha con respeto las ideas y emociones de los demás.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'SABER', 'Reconoce formas de expresar ideas y emociones.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'HACER', 'Expresa sus ideas y emociones con palabras y dibujos.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Comunidad y Sociedad' AND grado = '1°'
     AND trimestre = 1 AND titulo = 'Formas de comunicación en la vida cotidiana, tono de voz'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Comunidad y Sociedad', 'Práctica', 'Jugamos a hablar con voz fuerte, suave y amable según la situación que muestra una tarjeta.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Teoría', 'Conversamos sobre el tono de voz adecuado y cómo decir lo que sentimos con respeto.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Producción', 'Dramatizamos en parejas cómo pedir algo o decir que algo no nos gustó con respeto.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Valoración', 'Dialogamos sobre cómo nos sentimos cuando nos hablan con amabilidad.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Comunidad y Sociedad', 'SER', 'Se comunica con respeto y tono de voz adecuado.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'SABER', 'Reconoce formas de comunicación respetuosa.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'HACER', 'Expresa sus sentimientos con un tono de voz adecuado.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Comunidad y Sociedad' AND grado = '1°'
     AND trimestre = 1 AND titulo = 'Formas naturales y espontáneas del lenguaje oral a partir de sus propios intereses y necesidades (saludos'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Comunidad y Sociedad', 'Práctica', 'Practicamos saludos, despedidas y frases de cortesía al llegar y salir del aula.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Teoría', 'Conversamos sobre cuándo usamos buenos días, gracias, por favor y hasta mañana.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Producción', 'Dramatizamos con títeres situaciones de saludo y cortesía.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Valoración', 'Contamos a quién saludamos hoy con cortesía.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Comunidad y Sociedad', 'SER', 'Utiliza saludos y frases de cortesía en su trato diario.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'SABER', 'Reconoce saludos, despedidas y frases de cortesía.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'HACER', 'Dramatiza situaciones de saludo con títeres.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Comunidad y Sociedad' AND grado = '1°'
     AND trimestre = 1 AND titulo = 'Prevención frente a diferentes tipos y formas de riesgo en la familia'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Comunidad y Sociedad', 'Práctica', 'Jugamos a «Sí o no»: decimos sí a lo que nos cuida y no a lo que nos pone en riesgo.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Teoría', 'Conversamos sobre situaciones de riesgo en la casa, la escuela y la comunidad, y a quién pedir ayuda.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Producción', 'Elaboramos con dibujos el mapa de personas y lugares de confianza.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Valoración', 'Dialogamos sobre qué haremos si alguien nos hace sentir mal.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Comunidad y Sociedad', 'SER', 'Pide ayuda a personas de confianza ante situaciones de riesgo.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'SABER', 'Reconoce situaciones de riesgo y formas de prevenirlas.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'HACER', 'Identifica en un dibujo a las personas de confianza.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Comunidad y Sociedad' AND grado = '1°'
     AND trimestre = 1 AND titulo = 'Representaciones espontáneas como manifestaciones personales de escritura: líneas, garabatos y dibujos'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Comunidad y Sociedad', 'Práctica', 'Jugamos a trazar líneas, garabatos y dibujos libres con tizas en el patio.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Teoría', 'Conversamos sobre lo que quisimos decir con nuestros garabatos y dibujos.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Producción', 'Elaboramos una «carta» con garabatos y dibujos para alguien de la familia.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Valoración', 'Contamos a un compañero qué dice nuestra carta.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Comunidad y Sociedad', 'SER', 'Muestra seguridad al expresarse con sus propias formas de escritura.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'SABER', 'Reconoce que sus dibujos y garabatos transmiten mensajes.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'HACER', 'Produce líneas, garabatos y dibujos para comunicar un mensaje.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Comunidad y Sociedad' AND grado = '1°'
     AND trimestre = 1 AND titulo = 'Saludos y despedidas'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Comunidad y Sociedad', 'Práctica', 'Practicamos en ronda saludos y despedidas con la mano, con un abrazo y con palabras.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Teoría', 'Observamos imágenes y dialogamos cómo saludamos y nos despedimos de las personas.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Producción', 'Remarcamos líneas segmentadas y dibujamos a quién saludamos cada mañana.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Valoración', 'Contamos cómo nos despedimos hoy de la familia.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Comunidad y Sociedad', 'SER', 'Saluda y se despide con cortesía de las personas.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'SABER', 'Reconoce formas de saludar y despedirse.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'HACER', 'Practica saludos y despedidas en distintas situaciones.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Comunidad y Sociedad' AND grado = '1°'
     AND trimestre = 1 AND titulo = 'Palabras mágicas'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Comunidad y Sociedad', 'Práctica', 'Jugamos a «Las palabras mágicas» pidiendo objetos con por favor y agradeciendo al recibirlos.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Teoría', 'Conversamos sobre cómo las frases de cortesía nos ayudan a relacionarnos con amabilidad.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Producción', 'Elaboramos una varita mágica con las palabras de cortesía.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Valoración', 'Contamos qué palabra mágica usamos hoy en casa.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Comunidad y Sociedad', 'SER', 'Usa frases de cortesía con las personas.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'SABER', 'Reconoce frases de cortesía para comunicarse.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'HACER', 'Elabora una varita con palabras de cortesía.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Comunidad y Sociedad' AND grado = '1°'
     AND trimestre = 1 AND titulo = 'Actividades físicas'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Comunidad y Sociedad', 'Práctica', 'Realizamos en el patio un circuito de actividades físicas: correr, saltar y lanzar la pelota.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Teoría', 'Observamos imágenes y conversamos sobre las actividades físicas que hacemos en la escuela y con la familia.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Producción', 'Dibujamos la actividad física que más nos gusta hacer con la familia.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Valoración', 'Contamos cómo nos sentimos después de hacer ejercicio.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Comunidad y Sociedad', 'SER', 'Participa con alegría en las actividades físicas.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'SABER', 'Reconoce actividades físicas que practica en la escuela y la familia.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'HACER', 'Realiza un circuito sencillo de actividades físicas.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Comunidad y Sociedad' AND grado = '1°'
     AND trimestre = 1 AND titulo = 'Actividades productivas de las familias y la comunidad en igualdad de condiciones entre hombres y mujeres'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Comunidad y Sociedad', 'Práctica', 'Representamos jugando los trabajos de la familia: cocinar, sembrar, vender, construir.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Teoría', 'Conversamos sobre las actividades productivas que realizan mujeres y hombres por igual.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Producción', 'Elaboramos con plastilina productos de la comunidad.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Valoración', 'Dialogamos sobre cómo ayudamos en el trabajo de la familia.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Comunidad y Sociedad', 'SER', 'Valora el trabajo de mujeres y hombres por igual.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'SABER', 'Reconoce actividades productivas de su familia y comunidad.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'HACER', 'Elabora productos de su comunidad con plastilina.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Comunidad y Sociedad' AND grado = '1°'
     AND trimestre = 1 AND titulo = 'Diversidad de colores en el entorno familiar y en el contexto social, natural y cultural'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Comunidad y Sociedad', 'Práctica', 'Jugamos a «Veo veo» buscando colores en el aula, el patio y nuestra ropa.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Teoría', 'Conversamos sobre los colores de la naturaleza, la casa y las fiestas de la comunidad.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Producción', 'Elaboramos un collage de colores con hojas, papeles y telas.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Valoración', 'Contamos qué color nos gusta más y dónde lo vemos.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Comunidad y Sociedad', 'SER', 'Disfruta explorando los colores de su entorno.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'SABER', 'Reconoce colores de su entorno natural y cultural.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'HACER', 'Elabora un collage de colores con distintos materiales.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Comunidad y Sociedad' AND grado = '1°'
     AND trimestre = 1 AND titulo = 'Lenguaje oral, gestual y corporal en expresión de emociones, sentimientos'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Comunidad y Sociedad', 'Práctica', 'Jugamos a expresar con gestos y con el cuerpo emociones y necesidades sin hablar.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Teoría', 'Conversamos sobre cómo comunicarnos con palabras, gestos y algunas señas de la lengua de señas.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Producción', 'Aprendemos y practicamos señas sencillas como hola, gracias, alegría y tristeza.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Valoración', 'Contamos qué seña usaremos con nuestra familia.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Comunidad y Sociedad', 'SER', 'Respeta las distintas formas de comunicación.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'SABER', 'Reconoce que se puede comunicar con gestos, señas y palabras.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'HACER', 'Usa gestos y señas sencillas para expresar emociones.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Comunidad y Sociedad' AND grado = '1°'
     AND trimestre = 1 AND titulo = 'Sonidos del ambiente y sonidos de la naturaleza'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Comunidad y Sociedad', 'Práctica', 'Salimos al patio a escuchar con los ojos cerrados los sonidos del ambiente y la naturaleza.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Teoría', 'Conversamos sobre los sonidos que hacen los animales, el agua, el viento y los vehículos.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Producción', 'Grabamos o imitamos sonidos y jugamos a adivinarlos en grupo.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Valoración', 'Contamos qué sonido nos gustó más.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Comunidad y Sociedad', 'SER', 'Escucha con atención los sonidos de su entorno.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'SABER', 'Diferencia sonidos del ambiente y de la naturaleza.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'HACER', 'Imita sonidos del ambiente y de la naturaleza.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Comunidad y Sociedad' AND grado = '1°'
     AND trimestre = 1 AND titulo = 'Sonidos y expresiones corporales con diferentes ritmos'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Comunidad y Sociedad', 'Práctica', 'Nos movemos al ritmo de un tambor: lento, rápido, con pausas y saltos.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Teoría', 'Conversamos sobre cómo el cuerpo puede seguir distintos ritmos y sonidos.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Producción', 'Creamos en grupo una secuencia de movimientos con palmas y pies.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Valoración', 'Dialogamos sobre qué ritmo nos gustó más.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Comunidad y Sociedad', 'SER', 'Disfruta expresándose con el cuerpo y los sonidos.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'SABER', 'Reconoce ritmos rápidos y lentos.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'HACER', 'Realiza movimientos corporales siguiendo ritmos diferentes.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Comunidad y Sociedad' AND grado = '1°'
     AND trimestre = 1 AND titulo = 'Vocalización de canciones, rondas, como expresiones culturales no estereotipadas'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Comunidad y Sociedad', 'Práctica', 'Cantamos y bailamos rondas tradicionales donde niñas y niños hacen los mismos papeles.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Teoría', 'Conversamos sobre las canciones y rondas de nuestra cultura y lo que nos enseñan.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Producción', 'Aprendemos una ronda nueva y la presentamos al curso con gestos.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Valoración', 'Contamos qué ronda enseñaremos en casa.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Comunidad y Sociedad', 'SER', 'Participa con alegría en canciones y rondas.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'SABER', 'Reconoce canciones y rondas de su cultura.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'HACER', 'Canta y dramatiza una ronda con gestos.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Comunidad y Sociedad' AND grado = '1°'
     AND trimestre = 1 AND titulo = 'Expresamos lo que sentimos'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Comunidad y Sociedad', 'Práctica', 'Jugamos a mostrar con el rostro y con señas alegría, tristeza, enojo y miedo.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Teoría', 'Conversamos sobre qué hacemos cuando estamos alegres, tristes o necesitamos ir al baño.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Producción', 'Dibujamos el rostro de una niña o un niño mostrando una emoción.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Valoración', 'Contamos cómo nos sentimos hoy y qué nos ayuda.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Comunidad y Sociedad', 'SER', 'Expresa sus emociones con respeto.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'SABER', 'Reconoce emociones básicas en sí mismo y en los demás.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'HACER', 'Representa emociones en dibujos y con señas.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Comunidad y Sociedad' AND grado = '1°'
     AND trimestre = 1 AND titulo = 'Jugamos a escuchar sonidos agradables y desagradables'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Comunidad y Sociedad', 'Práctica', 'Escuchamos grabaciones de sonidos agradables y desagradables y levantamos una carita según cómo nos hacen sentir.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Teoría', 'Conversamos sobre los sonidos de la naturaleza que nos gustan y los ruidos que molestan.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Producción', 'Remarcamos y coloreamos las imágenes de sonidos agradables.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Valoración', 'Dialogamos sobre cómo evitar ruidos fuertes en el aula.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Comunidad y Sociedad', 'SER', 'Cuida el ambiente evitando ruidos molestos.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'SABER', 'Diferencia sonidos agradables y desagradables.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'HACER', 'Clasifica sonidos agradables y desagradables.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Comunidad y Sociedad' AND grado = '1°'
     AND trimestre = 1 AND titulo = 'Nos sentimos felices al realizar las cosas sin ayuda'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Comunidad y Sociedad', 'Práctica', 'Jugamos a «Lo hago solito»: nos lavamos las manos, guardamos materiales y comemos sin ayuda.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Teoría', 'Observamos imágenes y conversamos qué actividades hacemos con ayuda y cuáles sin ayuda.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Producción', 'Coloreamos las imágenes de lo que ya hacemos solos.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Valoración', 'Contamos cómo nos sentimos al lograr algo sin ayuda.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Comunidad y Sociedad', 'SER', 'Muestra seguridad al realizar actividades por sí mismo.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'SABER', 'Reconoce actividades que realiza sin ayuda.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'HACER', 'Realiza actividades cotidianas con autonomía.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Comunidad y Sociedad' AND grado = '1°'
     AND trimestre = 1 AND titulo = 'Colores en el contexto natural y cultural (colores primarios)'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Comunidad y Sociedad', 'Práctica', 'Mezclamos pintura de colores primarios con las manos y descubrimos los colores que salen.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Teoría', 'Conversamos sobre el rojo, el amarillo y el azul en la naturaleza y en los tejidos de la comunidad.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Producción', 'Pintamos un dibujo usando solo los colores primarios.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Valoración', 'Contamos qué color descubrimos al mezclar.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Comunidad y Sociedad', 'SER', 'Disfruta experimentando con los colores.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'SABER', 'Reconoce los colores primarios en su entorno.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'HACER', 'Pinta un dibujo con colores primarios.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Comunidad y Sociedad' AND grado = '1°'
     AND trimestre = 1 AND titulo = 'Derechos y deberes del niño y la niña en la familia, escuela y comunidad'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Comunidad y Sociedad', 'Práctica', 'Jugamos a sacar tarjetas y decir si muestran un derecho o un deber de las niñas y los niños.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Teoría', 'Conversamos sobre los derechos y deberes que tenemos en la familia, la escuela y la comunidad.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Producción', 'Elaboramos un cartel con dibujos de derechos y deberes.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Valoración', 'Dialogamos sobre qué deber cumplimos hoy.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Comunidad y Sociedad', 'SER', 'Cumple sus deberes en la familia y la escuela.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'SABER', 'Reconoce sus derechos y deberes.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'HACER', 'Elabora un cartel de derechos y deberes.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Comunidad y Sociedad' AND grado = '1°'
     AND trimestre = 1 AND titulo = 'Expresión creativa empleando diversas técnicas plásticas (pintado, rasgado, collage, arrugado'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Comunidad y Sociedad', 'Práctica', 'Exploramos materiales: rasgamos, arrugamos y pegamos papeles, y modelamos plastilina libremente.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Teoría', 'Conversamos sobre las técnicas que usamos y los materiales que nos gustaron.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Producción', 'Elaboramos un collage creativo combinando pintado, rasgado y arrugado.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Valoración', 'Presentamos nuestra obra y decimos qué técnica usamos.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Comunidad y Sociedad', 'SER', 'Disfruta de la expresión creativa con distintos materiales.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'SABER', 'Reconoce técnicas plásticas como el rasgado, el arrugado y el modelado.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'HACER', 'Crea una obra usando diversas técnicas plásticas.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Comunidad y Sociedad' AND grado = '1°'
     AND trimestre = 1 AND titulo = 'Intensidades sonoras y su aplicación (fuerte-débil)'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Comunidad y Sociedad', 'Práctica', 'Jugamos con instrumentos a tocar fuerte y débil según la señal de la maestra o el maestro.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Teoría', 'Conversamos sobre sonidos fuertes y débiles del ambiente y de la música.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Producción', 'Elaboramos un instrumento con botellas y semillas y lo tocamos fuerte y suave.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Valoración', 'Contamos cuándo debemos hablar suave y cuándo fuerte.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Comunidad y Sociedad', 'SER', 'Regula su voz según el lugar y la situación.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'SABER', 'Diferencia sonidos fuertes y débiles.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'HACER', 'Produce sonidos fuertes y débiles con un instrumento.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Comunidad y Sociedad' AND grado = '1°'
     AND trimestre = 1 AND titulo = 'Medidas antropométricas y hábitos de higiene antes – durante - después de los ejercicios'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Comunidad y Sociedad', 'Práctica', 'Nos medimos y pesamos con ayuda, y nos lavamos las manos antes y después de hacer ejercicio.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Teoría', 'Conversamos sobre cómo crece nuestro cuerpo y los hábitos de higiene al hacer ejercicio.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Producción', 'Registramos con dibujos nuestra estatura en una tira de papel.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Valoración', 'Dialogamos sobre qué hábitos de higiene cumplimos hoy.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Comunidad y Sociedad', 'SER', 'Practica hábitos de higiene antes y después del ejercicio.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'SABER', 'Reconoce cambios en su cuerpo y hábitos de higiene.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'HACER', 'Registra su estatura en una tira de papel.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Comunidad y Sociedad' AND grado = '1°'
     AND trimestre = 1 AND titulo = 'Reconocimiento de espacio y coordinación psicomotriz acompañado de hábitos de higiene'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Comunidad y Sociedad', 'Práctica', 'Jugamos a recorrer el aula y el patio sin chocar, siguiendo caminos y luego nos lavamos las manos.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Teoría', 'Conversamos sobre cómo reconocemos los espacios y por qué nos aseamos después de jugar.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Producción', 'Recorremos un circuito con obstáculos sencillos y lo dibujamos.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Valoración', 'Contamos qué parte del circuito nos costó más.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Comunidad y Sociedad', 'SER', 'Practica hábitos de higiene después de jugar.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'SABER', 'Reconoce los espacios de la escuela y sus límites.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'HACER', 'Recorre un circuito con coordinación.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Comunidad y Sociedad' AND grado = '1°'
     AND trimestre = 1 AND titulo = 'Alimentación saludable y nutritiva'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Comunidad y Sociedad', 'Práctica', 'Cantamos la canción de los alimentos al ritmo de huayño y probamos frutas de la comunidad.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Teoría', 'Conversamos sobre por qué la alimentación saludable y nutritiva nos ayuda a crecer.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Producción', 'Elaboramos un plato saludable con recortes o dibujos de alimentos.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Valoración', 'Contamos qué alimento sano comeremos mañana.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Comunidad y Sociedad', 'SER', 'Muestra preferencia por alimentos saludables.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'SABER', 'Reconoce alimentos saludables y nutritivos.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'HACER', 'Elabora un plato saludable con recortes.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Comunidad y Sociedad' AND grado = '1°'
     AND trimestre = 1 AND titulo = 'Desplazamientos y movimientos de coordinación en diferentes ritmos que implican reptar, caminar, marchar'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Comunidad y Sociedad', 'Práctica', 'Jugamos a reptar, caminar, marchar, trotar y saltar al ritmo de la música.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Teoría', 'Conversamos sobre las formas de movernos y cuándo usamos cada una.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Producción', 'Inventamos en grupo un recorrido combinando desplazamientos.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Valoración', 'Contamos qué movimiento nos gustó más.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Comunidad y Sociedad', 'SER', 'Participa con entusiasmo en juegos de movimiento.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'SABER', 'Reconoce distintas formas de desplazarse.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'HACER', 'Realiza desplazamientos variados siguiendo ritmos.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Comunidad y Sociedad' AND grado = '1°'
     AND trimestre = 1 AND titulo = 'Juegos de desplazamiento usando como referencia su cuerpo'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Comunidad y Sociedad', 'Práctica', 'Jugamos a desplazarnos adelante, atrás y a los lados tomando como referencia nuestro cuerpo.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Teoría', 'Conversamos sobre las direcciones usando nuestro cuerpo: delante, detrás, a un lado.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Producción', 'Seguimos un recorrido con flechas en el patio.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Valoración', 'Contamos cómo supimos hacia dónde movernos.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Comunidad y Sociedad', 'SER', 'Respeta el espacio de los compañeros al desplazarse.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'SABER', 'Reconoce direcciones tomando su cuerpo como referencia.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'HACER', 'Se desplaza en distintas direcciones según consignas.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Comunidad y Sociedad' AND grado = '1°'
     AND trimestre = 1 AND titulo = 'Movimientos corporales libres, espontáneos y ejercicios de respiración'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Comunidad y Sociedad', 'Práctica', 'Nos movemos libremente con música y luego hacemos ejercicios de respiración inflando globos imaginarios.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Teoría', 'Conversamos sobre cómo respirar despacio nos ayuda a calmarnos.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Producción', 'Practicamos una rutina corta de movimiento y respiración.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Valoración', 'Contamos cómo nos sentimos después de respirar despacio.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Comunidad y Sociedad', 'SER', 'Disfruta del movimiento libre y la relajación.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'SABER', 'Reconoce la respiración como forma de calmarse.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'HACER', 'Realiza ejercicios de movimiento libre y respiración.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Comunidad y Sociedad' AND grado = '1°'
     AND trimestre = 1 AND titulo = 'Orientación del propio cuerpo, en el espacio y en relación con objetos y personas'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Comunidad y Sociedad', 'Práctica', 'Jugamos a ubicarnos cerca, lejos, delante o detrás de un objeto o un compañero.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Teoría', 'Conversamos sobre las posiciones del cuerpo en relación con objetos y personas.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Producción', 'Ubicamos objetos según consignas y dibujamos dónde quedaron.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Valoración', 'Contamos dónde nos ubicamos en el juego.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Comunidad y Sociedad', 'SER', 'Colabora con sus compañeros en juegos de ubicación.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'SABER', 'Reconoce nociones de ubicación en relación con objetos y personas.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'HACER', 'Se ubica en el espacio según consignas.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Comunidad y Sociedad' AND grado = '1°'
     AND trimestre = 1 AND titulo = 'Ritmo musical con el cuerpo y con diversos instrumentos'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Comunidad y Sociedad', 'Práctica', 'Seguimos el ritmo de una canción con palmas, pies e instrumentos sencillos.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Teoría', 'Conversamos sobre los ritmos de la música de nuestra comunidad.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Producción', 'Elaboramos un instrumento sencillo y acompañamos una canción.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Valoración', 'Contamos qué instrumento nos gustó tocar.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Comunidad y Sociedad', 'SER', 'Disfruta acompañando la música con su cuerpo.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'SABER', 'Reconoce ritmos musicales sencillos.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'HACER', 'Acompaña una canción con su cuerpo y un instrumento.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Comunidad y Sociedad' AND grado = '1°'
     AND trimestre = 1 AND titulo = 'Mis derechos y deberes'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Comunidad y Sociedad', 'Práctica', 'Jugamos a «El dado de los derechos»: al caer una imagen, decimos qué derecho o deber es.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Teoría', 'Mencionamos con ayuda de la maestra o el maestro cada derecho y deber, como ir a la escuela y cumplir las tareas.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Producción', 'Repasamos y coloreamos las imágenes de derechos y deberes.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Valoración', 'Contamos qué deber cumplimos hoy.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Comunidad y Sociedad', 'SER', 'Cumple con sus deberes escolares.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'SABER', 'Reconoce sus derechos y deberes.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'HACER', 'Relaciona imágenes con derechos y deberes.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Comunidad y Sociedad' AND grado = '1°'
     AND trimestre = 1 AND titulo = 'Respetamos los derechos y cumplimos los deberes'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Comunidad y Sociedad', 'Práctica', 'Jugamos a cuidar un rincón verde del aula como deber de todos.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Teoría', 'Dialogamos sobre el derecho a vivir en familia y el deber de cuidar el medio ambiente.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Producción', 'Elaboramos un cartel donde unimos derechos con deberes.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Valoración', 'Contamos cómo respetamos los derechos de los demás.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Comunidad y Sociedad', 'SER', 'Respeta los derechos de sus compañeros.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'SABER', 'Relaciona derechos con deberes.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'HACER', 'Elabora un cartel que une derechos y deberes.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Comunidad y Sociedad' AND grado = '1°'
     AND trimestre = 1 AND titulo = 'Mis deberes son importantes'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Comunidad y Sociedad', 'Práctica', 'Representamos con mímica los deberes de la familia, la escuela y la comunidad.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Teoría', 'Dialogamos sobre los deberes que realizamos en cada lugar y por qué son importantes.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Producción', 'Describimos imágenes de deberes y dibujamos uno que cumplimos.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Valoración', 'Contamos qué deber haremos esta semana.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Comunidad y Sociedad', 'SER', 'Asume con responsabilidad sus deberes.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'SABER', 'Reconoce deberes en la familia, la escuela y la comunidad.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'HACER', 'Representa un deber que cumple en un dibujo.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Comunidad y Sociedad' AND grado = '1°'
     AND trimestre = 1 AND titulo = 'Cantamos y movemos nuestro cuerpo'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Comunidad y Sociedad', 'Práctica', 'Cantamos nuestras canciones favoritas y las acompañamos con movimientos del cuerpo.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Teoría', 'Observamos imágenes de instrumentos y conversamos sobre la música que nos gusta.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Producción', 'Identificamos y nombramos instrumentos y elaboramos uno con material reciclado.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Valoración', 'Contamos qué canción bailaremos con la familia.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Comunidad y Sociedad', 'SER', 'Disfruta del canto y el baile con sus compañeros.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'SABER', 'Identifica instrumentos musicales.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'HACER', 'Canta y se mueve al ritmo de la música.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Comunidad y Sociedad' AND grado = '1°'
     AND trimestre = 2 AND titulo = 'Comunicación de mensajes expresados en narraciones, diálogos, en actividades de la comunidad'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Comunidad y Sociedad', 'Práctica', 'Escuchamos una narración de la comunidad y respondemos preguntas sencillas sobre ella.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Teoría', 'Conversamos sobre cómo nos comunicamos en las actividades de la comunidad con diálogos y relatos.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Producción', 'Dramatizamos en grupo un diálogo de una actividad de la comunidad, como la feria.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Valoración', 'Contamos qué mensaje entendimos del relato.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Comunidad y Sociedad', 'SER', 'Escucha con atención las narraciones y diálogos.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'SABER', 'Comprende mensajes de narraciones y diálogos.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'HACER', 'Participa en diálogos sobre actividades de la comunidad.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Comunidad y Sociedad' AND grado = '1°'
     AND trimestre = 2 AND titulo = 'Escritura no convencional en su vida cotidiana a partir de sus propias formas de representación'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Comunidad y Sociedad', 'Práctica', 'Jugamos a escribir a nuestra manera la lista de compras con garabatos y dibujos.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Teoría', 'Conversamos sobre lo que quisimos decir con nuestra escritura y la comparamos con la de los compañeros.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Producción', 'Escribimos a nuestra manera una invitación para la familia.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Valoración', 'Leemos nuestra invitación al curso.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Comunidad y Sociedad', 'SER', 'Muestra seguridad al escribir con sus propias formas.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'SABER', 'Reconoce que la escritura sirve para comunicar.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'HACER', 'Produce escritos no convencionales con intención comunicativa.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Comunidad y Sociedad' AND grado = '1°'
     AND trimestre = 2 AND titulo = 'Expresión oral en diversos textos'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Comunidad y Sociedad', 'Práctica', 'Jugamos con rimas, trabalenguas y adivinanzas sencillas en ronda.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Teoría', 'Escuchamos cuentos, poesías y canciones y conversamos sobre lo que nos gustó.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Producción', 'Inventamos en grupo una rima o una adivinanza sencilla.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Valoración', 'Contamos nuestra rima o adivinanza a la familia.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Comunidad y Sociedad', 'SER', 'Disfruta de la expresión oral con sus compañeros.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'SABER', 'Reconoce cuentos, rimas, adivinanzas y trabalenguas.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'HACER', 'Recita rimas o adivinanzas sencillas.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Comunidad y Sociedad' AND grado = '1°'
     AND trimestre = 2 AND titulo = 'Iconos, símbolos, imágenes de la vida cotidiana que transmiten mensajes (lenguaje de señas)'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Comunidad y Sociedad', 'Práctica', 'Jugamos a adivinar qué quieren decir íconos y señales de la escuela y la calle.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Teoría', 'Conversamos sobre los símbolos e imágenes que nos dan mensajes, incluidas algunas señas.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Producción', 'Elaboramos señales con dibujos para los espacios del aula.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Valoración', 'Contamos qué señal aprendimos hoy.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Comunidad y Sociedad', 'SER', 'Respeta las señales de su entorno.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'SABER', 'Reconoce íconos y símbolos que transmiten mensajes.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'HACER', 'Elabora señales con dibujos para el aula.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Comunidad y Sociedad' AND grado = '1°'
     AND trimestre = 2 AND titulo = 'Lectura de símbolos e iconos en el material gráfico, carteles, etiquetas, cuentos, revistas y periódicos'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Comunidad y Sociedad', 'Práctica', 'Buscamos símbolos e íconos en etiquetas, carteles, revistas y periódicos.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Teoría', 'Conversamos sobre lo que dicen esas imágenes y dónde las vemos.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Producción', 'Armamos un álbum con recortes de etiquetas que sabemos «leer».', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Valoración', 'Contamos qué etiqueta reconocemos en casa.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Comunidad y Sociedad', 'SER', 'Muestra interés por leer imágenes y símbolos.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'SABER', 'Reconoce símbolos e íconos en distintos materiales.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'HACER', 'Elabora un álbum de etiquetas y símbolos.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Comunidad y Sociedad' AND grado = '1°'
     AND trimestre = 2 AND titulo = 'Reconocimiento y diferenciación entre número, letra, dibujo en el contexto escolar, familiar y comunitario'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Comunidad y Sociedad', 'Práctica', 'Jugamos a clasificar tarjetas en números, letras y dibujos.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Teoría', 'Conversamos sobre dónde vemos números, letras y dibujos en la casa y la escuela.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Producción', 'Elaboramos un cartel con tres columnas para números, letras y dibujos.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Valoración', 'Contamos qué número y qué letra encontramos en casa.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Comunidad y Sociedad', 'SER', 'Participa con interés en juegos de clasificación.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'SABER', 'Diferencia números, letras y dibujos.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'HACER', 'Clasifica números, letras y dibujos.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Comunidad y Sociedad' AND grado = '1°'
     AND trimestre = 2 AND titulo = 'Sonidos iniciales en palabras sencillas (conciencia fonológica)'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Comunidad y Sociedad', 'Práctica', 'Jugamos a «Veo veo una cosa que empieza con…» usando el primer sonido de las palabras.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Teoría', 'Conversamos sobre los sonidos iniciales de nuestros nombres y de objetos del aula.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Producción', 'Agrupamos imágenes que empiezan con el mismo sonido.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Valoración', 'Contamos qué palabra empieza como nuestro nombre.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Comunidad y Sociedad', 'SER', 'Disfruta de los juegos con sonidos.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'SABER', 'Reconoce el sonido inicial de palabras sencillas.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'HACER', 'Agrupa palabras por su sonido inicial.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Comunidad y Sociedad' AND grado = '1°'
     AND trimestre = 2 AND titulo = 'Somos parte de una familia'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Comunidad y Sociedad', 'Práctica', 'Cantamos la canción de la familia señalando cada dedo de la mano.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Teoría', 'Conversamos qué es una familia y qué sentimos cuando hablamos de ella.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Producción', 'Elaboramos una mano de papel con los miembros de la familia en cada dedo.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Valoración', 'Contamos quiénes son las personas de nuestra familia.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Comunidad y Sociedad', 'SER', 'Muestra cariño por su familia.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'SABER', 'Reconoce a los miembros de su familia.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'HACER', 'Elabora una mano con los miembros de su familia.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Comunidad y Sociedad' AND grado = '1°'
     AND trimestre = 2 AND titulo = 'La comunicación en la familia es importante'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Comunidad y Sociedad', 'Práctica', 'Aprendemos a saludar en castellano, en la lengua de la comunidad y con señas.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Teoría', 'Dialogamos por qué es importante comunicarnos en la familia y aprender otras lenguas.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Producción', 'Elaboramos tarjetas de saludo en distintas lenguas para llevar a casa.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Valoración', 'Contamos qué saludo usaremos con la familia.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Comunidad y Sociedad', 'SER', 'Valora las distintas lenguas de su familia y comunidad.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'SABER', 'Reconoce saludos en distintas lenguas.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'HACER', 'Usa saludos en distintas lenguas.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Comunidad y Sociedad' AND grado = '1°'
     AND trimestre = 2 AND titulo = 'Somos parte importante de una familia'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Comunidad y Sociedad', 'Práctica', 'Jugamos a formar familias de muñecos y contamos cuántos integrantes tiene cada una.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Teoría', 'Dialogamos sobre quiénes conforman las familias y que hay familias diferentes.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Producción', 'Dibujamos a nuestra familia y contamos sus integrantes.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Valoración', 'Contamos qué hace especial a nuestra familia.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Comunidad y Sociedad', 'SER', 'Respeta las diferentes formas de familia.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'SABER', 'Reconoce que las familias son diversas.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'HACER', 'Representa a su familia en un dibujo.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Comunidad y Sociedad' AND grado = '1°'
     AND trimestre = 2 AND titulo = 'Todas y todos ayudamos en casa'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Comunidad y Sociedad', 'Práctica', 'Jugamos a imitar las tareas de cada integrante de la familia.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Teoría', 'Conversamos sobre las responsabilidades de cada uno en casa y por qué todos ayudamos.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Producción', 'Elaboramos un cuadro de tareas familiares con dibujos.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Valoración', 'Contamos con qué tarea ayudamos esta semana.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Comunidad y Sociedad', 'SER', 'Colabora en las tareas de la casa.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'SABER', 'Reconoce las responsabilidades de cada miembro de la familia.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'HACER', 'Elabora un cuadro de tareas familiares.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Comunidad y Sociedad' AND grado = '1°'
     AND trimestre = 2 AND titulo = 'Comprendemos el pictograma anterior'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Comunidad y Sociedad', 'Práctica', 'Observamos el pictograma de la familia y describimos qué hace cada integrante.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Teoría', 'Respondemos preguntas sobre las actividades de la hija, el papá, la mamá y el hermano.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Producción', 'Dibujamos una actividad que hacemos con nuestra familia.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Valoración', 'Contamos a un compañero qué entendimos del pictograma.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Comunidad y Sociedad', 'SER', 'Escucha con atención la lectura de imágenes.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'SABER', 'Comprende el mensaje de un pictograma.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'HACER', 'Describe imágenes de un pictograma.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Comunidad y Sociedad' AND grado = '1°'
     AND trimestre = 2 AND titulo = 'Acontecimientos sociales, históricos y culturales del contexto local y nacional'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Comunidad y Sociedad', 'Práctica', 'Escuchamos un relato de una fecha importante de la comunidad o del país y la representamos.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Teoría', 'Conversamos sobre acontecimientos sociales e históricos de nuestra comunidad y de Bolivia.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Producción', 'Elaboramos en grupo un dibujo de una celebración importante.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Valoración', 'Contamos qué fecha celebramos con la familia.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Comunidad y Sociedad', 'SER', 'Valora los acontecimientos de su comunidad y país.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'SABER', 'Reconoce acontecimientos sociales y culturales de su contexto.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'HACER', 'Representa un acontecimiento en un dibujo.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Comunidad y Sociedad' AND grado = '1°'
     AND trimestre = 2 AND titulo = 'Conformación de las familias, sus actividades y roles de género no estereotipados'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Comunidad y Sociedad', 'Práctica', 'Jugamos a la casita con papeles que intercambiamos niñas y niños.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Teoría', 'Conversamos sobre cómo se forman las familias y que todos sus miembros pueden hacer todas las tareas.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Producción', 'Dibujamos a nuestra familia haciendo una actividad juntos.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Valoración', 'Dialogamos sobre por qué compartimos las tareas.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Comunidad y Sociedad', 'SER', 'Respeta la participación de todos en las tareas de la familia.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'SABER', 'Reconoce la conformación y actividades de las familias.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'HACER', 'Representa a su familia compartiendo tareas.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Comunidad y Sociedad' AND grado = '1°'
     AND trimestre = 2 AND titulo = 'Instituciones, espacios sociales, espacios de recreación y áreas verdes de la comunidad'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Comunidad y Sociedad', 'Práctica', 'Visitamos o recorremos imágenes de la plaza, el centro de salud, el parque y otros lugares de la comunidad.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Teoría', 'Conversamos sobre para qué sirve cada institución y espacio de la comunidad.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Producción', 'Armamos una maqueta sencilla de la comunidad con cajas.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Valoración', 'Contamos qué lugar de la comunidad visitamos con la familia.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Comunidad y Sociedad', 'SER', 'Cuida los espacios de su comunidad.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'SABER', 'Reconoce instituciones y espacios de su comunidad.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'HACER', 'Participa en la elaboración de una maqueta de la comunidad.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Comunidad y Sociedad' AND grado = '1°'
     AND trimestre = 2 AND titulo = 'Mi país y su expresión plurinacional (cultura, símbolos, lenguas, costumbres, territorio y otros)'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Comunidad y Sociedad', 'Práctica', 'Observamos la bandera, el escudo y trajes de distintas culturas de Bolivia.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Teoría', 'Conversamos sobre los símbolos, lenguas, costumbres y territorio de nuestro país plurinacional.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Producción', 'Elaboramos la bandera de Bolivia con papel rasgado.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Valoración', 'Contamos qué nos gusta de nuestro país.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Comunidad y Sociedad', 'SER', 'Valora la diversidad de su país.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'SABER', 'Reconoce símbolos y culturas de su país.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'HACER', 'Elabora la bandera de Bolivia con papel rasgado.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Comunidad y Sociedad' AND grado = '1°'
     AND trimestre = 2 AND titulo = 'Mujeres y hombres destacados que contribuyeron en el contexto local y nacional'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Comunidad y Sociedad', 'Práctica', 'Escuchamos la historia de una mujer y un hombre destacados de la comunidad o del país.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Teoría', 'Conversamos sobre lo que hicieron por la comunidad y por Bolivia.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Producción', 'Dibujamos al personaje que más nos gustó.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Valoración', 'Contamos qué aprendimos de ese personaje.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Comunidad y Sociedad', 'SER', 'Valora a mujeres y hombres destacados de su contexto.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'SABER', 'Reconoce a personas destacadas de su comunidad y su país.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'HACER', 'Representa a un personaje destacado en un dibujo.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Comunidad y Sociedad' AND grado = '1°'
     AND trimestre = 2 AND titulo = 'Personajes protagonistas de nuestra historia local y nacional'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Comunidad y Sociedad', 'Práctica', 'Dramatizamos con títeres a personajes de la historia local y nacional.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Teoría', 'Conversamos sobre quiénes fueron esos personajes y qué hicieron.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Producción', 'Elaboramos un títere de un personaje de nuestra historia.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Valoración', 'Contamos qué personaje conocimos hoy.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Comunidad y Sociedad', 'SER', 'Muestra interés por la historia de su comunidad y país.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'SABER', 'Reconoce personajes de la historia local y nacional.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'HACER', 'Elabora un títere de un personaje histórico.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Comunidad y Sociedad' AND grado = '1°'
     AND trimestre = 2 AND titulo = 'Ritmos musicales como expresión artística del contexto local y nacional'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Comunidad y Sociedad', 'Práctica', 'Bailamos ritmos de nuestra región como la cueca, el huayño o el taquirari.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Teoría', 'Conversamos sobre los ritmos musicales de nuestra comunidad y del país.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Producción', 'Preparamos en grupo un baile sencillo para presentar al curso.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Valoración', 'Contamos qué ritmo nos gustó bailar.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Comunidad y Sociedad', 'SER', 'Disfruta de la música de su comunidad y país.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'SABER', 'Reconoce ritmos musicales de su contexto.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'HACER', 'Baila al ritmo de la música de su región.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Comunidad y Sociedad' AND grado = '1°'
     AND trimestre = 2 AND titulo = 'Nuestra patria Bolivia'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Comunidad y Sociedad', 'Práctica', 'Señalamos en un mapa grande de Bolivia nuestro departamento y vemos fotos de su gente y su clima.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Teoría', 'Conversamos sobre cómo se viste la gente, el clima y la región donde vivimos.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Producción', 'Pintamos nuestro departamento en el mapa de Bolivia.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Valoración', 'Contamos qué nos gusta del lugar donde vivimos.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Comunidad y Sociedad', 'SER', 'Valora el lugar donde vive.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'SABER', 'Reconoce su departamento y su región en el mapa de Bolivia.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'HACER', 'Pinta su departamento en el mapa de Bolivia.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Comunidad y Sociedad' AND grado = '1°'
     AND trimestre = 2 AND titulo = 'La cultura de nuestra amada Bolivia'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Comunidad y Sociedad', 'Práctica', 'Cantamos «Viva mi patria Bolivia» con banderitas.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Teoría', 'Dialogamos sobre las canciones nacionales y lo que significan para nosotros.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Producción', 'Elaboramos una banderita para acompañar la canción.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Valoración', 'Contamos qué sentimos al cantar canciones de Bolivia.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Comunidad y Sociedad', 'SER', 'Valora las canciones de su país.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'SABER', 'Reconoce canciones nacionales.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'HACER', 'Canta canciones nacionales con su banderita.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Comunidad y Sociedad' AND grado = '1°'
     AND trimestre = 2 AND titulo = 'Nuestras fiestas patrias'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Comunidad y Sociedad', 'Práctica', 'Observamos la bandera, el escudo y la escarapela y jugamos a encontrarlos en el aula.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Teoría', 'Conversamos sobre los símbolos patrios y lo que significan para las bolivianas y los bolivianos.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Producción', 'Elaboramos una escarapela con papeles de colores.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Valoración', 'Contamos cómo celebramos las fiestas patrias.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Comunidad y Sociedad', 'SER', 'Respeta los símbolos patrios.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'SABER', 'Reconoce los símbolos patrios de Bolivia.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'HACER', 'Elabora una escarapela con papeles de colores.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Comunidad y Sociedad' AND grado = '1°'
     AND trimestre = 2 AND titulo = 'Aprendemos la vocal “A - a”'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Comunidad y Sociedad', 'Práctica', 'Jugamos a buscar objetos que empiezan con «a» en el aula: araña, árbol, agua.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Teoría', 'Conversamos con la historia de Ana sobre la vocal «a» y cómo suena al inicio de las palabras.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Producción', 'Trazamos la vocal «A - a» con el dedo en arena y luego en papel.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Valoración', 'Contamos qué palabras con «a» encontramos.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Comunidad y Sociedad', 'SER', 'Muestra interés por conocer las letras.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'SABER', 'Reconoce la vocal «a» en palabras sencillas.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'HACER', 'Traza la vocal «a» con distintos materiales.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Comunidad y Sociedad' AND grado = '1°'
     AND trimestre = 2 AND titulo = 'Canciones y rondas como expresión artística en el entorno familiar'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Comunidad y Sociedad', 'Práctica', 'Cantamos y bailamos en ronda canciones de la familia, la escuela y la comunidad.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Teoría', 'Conversamos sobre lo que nos enseñan las canciones y rondas y cómo respetamos todas las culturas.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Producción', 'Aprendemos una ronda de otra región y la presentamos.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Valoración', 'Contamos qué ronda enseñaremos en casa.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Comunidad y Sociedad', 'SER', 'Respeta la diversidad cultural en canciones y rondas.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'SABER', 'Reconoce canciones y rondas de distintas culturas.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'HACER', 'Canta y baila rondas con sus compañeros.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Comunidad y Sociedad' AND grado = '1°'
     AND trimestre = 2 AND titulo = 'Colores y su combinación a través de diferentes materiales'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Comunidad y Sociedad', 'Práctica', 'Mezclamos pinturas, plastilinas y papeles de colores para descubrir nuevos colores.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Teoría', 'Conversamos sobre los colores que salen al combinar.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Producción', 'Elaboramos un dibujo usando los colores que creamos.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Valoración', 'Contamos qué combinación de colores nos gustó.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Comunidad y Sociedad', 'SER', 'Disfruta experimentando con colores.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'SABER', 'Reconoce combinaciones de colores.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'HACER', 'Combina colores con distintos materiales.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Comunidad y Sociedad' AND grado = '1°'
     AND trimestre = 2 AND titulo = 'Desplazamiento, equilibrio y control corporal por medio de diversos juegos (caminata sobre líneas)'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Comunidad y Sociedad', 'Práctica', 'Caminamos sobre líneas rectas y curvas dibujadas en el piso sin salirnos.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Teoría', 'Conversamos sobre cómo mantener el equilibrio y controlar nuestro cuerpo.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Producción', 'Creamos un circuito de líneas y lo recorremos con un objeto en la cabeza.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Valoración', 'Contamos qué nos ayudó a no perder el equilibrio.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Comunidad y Sociedad', 'SER', 'Respeta los turnos en los juegos de equilibrio.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'SABER', 'Reconoce formas de mantener el equilibrio.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'HACER', 'Camina sobre líneas manteniendo el equilibrio.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Comunidad y Sociedad' AND grado = '1°'
     AND trimestre = 2 AND titulo = 'Dibujo como expresión de vivencias y experiencias'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Comunidad y Sociedad', 'Práctica', 'Dibujamos libremente algo que vivimos el fin de semana.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Teoría', 'Conversamos sobre lo que muestran nuestros dibujos.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Producción', 'Elaboramos un libro del curso con los dibujos de vivencias.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Valoración', 'Contamos nuestra vivencia a los compañeros.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Comunidad y Sociedad', 'SER', 'Muestra seguridad al expresar sus vivencias.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'SABER', 'Reconoce el dibujo como forma de expresión.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'HACER', 'Expresa sus vivencias por medio del dibujo.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Comunidad y Sociedad' AND grado = '1°'
     AND trimestre = 2 AND titulo = 'Expresión vocal: pronunciación, entonación y respiración'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Comunidad y Sociedad', 'Práctica', 'Jugamos a soplar plumas y velas para practicar la respiración y luego cantamos.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Teoría', 'Conversamos sobre cómo pronunciar y entonar al cantar y al hablar.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Producción', 'Practicamos una canción corta con buena pronunciación y respiración.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Valoración', 'Contamos qué parte de la canción nos costó más.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Comunidad y Sociedad', 'SER', 'Participa con entusiasmo en el canto.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'SABER', 'Reconoce la importancia de respirar y pronunciar bien.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'HACER', 'Canta con pronunciación y respiración adecuadas.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Comunidad y Sociedad' AND grado = '1°'
     AND trimestre = 2 AND titulo = 'Expresiones plásticas y visuales en artesanías, dibujos'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Comunidad y Sociedad', 'Práctica', 'Observamos artesanías, tejidos y pinturas de la comunidad y tocamos sus texturas.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Teoría', 'Conversamos sobre los colores y dibujos que identifican a nuestra cultura.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Producción', 'Elaboramos una artesanía sencilla decorada con colores de nuestra cultura.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Valoración', 'Contamos qué artesanía hay en nuestra casa.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Comunidad y Sociedad', 'SER', 'Valora las expresiones artísticas de su cultura.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'SABER', 'Reconoce artesanías y pinturas de su comunidad.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'HACER', 'Elabora una artesanía sencilla.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Comunidad y Sociedad' AND grado = '1°'
     AND trimestre = 2 AND titulo = 'Ritmos musicales variados del contexto local y nacional, identificación y reconocimiento'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Comunidad y Sociedad', 'Práctica', 'Escuchamos ritmos variados del país y nos movemos según cada uno.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Teoría', 'Conversamos sobre cómo reconocer un ritmo por su sonido.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Producción', 'Jugamos a adivinar el ritmo y bailarlo en grupo.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Valoración', 'Contamos qué ritmo reconocimos.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Comunidad y Sociedad', 'SER', 'Disfruta de la música del país.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'SABER', 'Identifica ritmos musicales variados.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'HACER', 'Se mueve según el ritmo que escucha.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Comunidad y Sociedad' AND grado = '1°'
     AND trimestre = 2 AND titulo = 'Los elementos de la naturaleza'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Comunidad y Sociedad', 'Práctica', 'Salimos a tocar la tierra, sentir el aire y el sol y observar el agua.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Teoría', 'Observamos imágenes y conversamos sobre los elementos de la naturaleza y dónde los encontramos.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Producción', 'Elaboramos tarjetas con dibujos de cada elemento y su nombre.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Valoración', 'Contamos por qué son importantes para nuestra vida.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Comunidad y Sociedad', 'SER', 'Valora los elementos de la naturaleza.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'SABER', 'Reconoce los elementos de la naturaleza.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'HACER', 'Elabora tarjetas de los elementos naturales.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Comunidad y Sociedad' AND grado = '1°'
     AND trimestre = 2 AND titulo = 'Jugamos con la vocal “E - e”'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Comunidad y Sociedad', 'Práctica', 'Jugamos a buscar objetos que empiezan con «e»: elefante, escoba, estrella.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Teoría', 'Conversamos con la historia de Eduardo sobre la vocal «e».', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Producción', 'Trazamos la vocal «E - e» con plastilina y en papel.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Valoración', 'Contamos qué palabras con «e» encontramos.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Comunidad y Sociedad', 'SER', 'Muestra interés por conocer las letras.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'SABER', 'Reconoce la vocal «e» en palabras sencillas.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'HACER', 'Traza la vocal «e» con distintos materiales.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Comunidad y Sociedad' AND grado = '1°'
     AND trimestre = 2 AND titulo = 'Los fenómenos naturales'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Comunidad y Sociedad', 'Práctica', 'Escuchamos el cuento «Las nubes maravillosas» y observamos el cielo.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Teoría', 'Conversamos sobre la lluvia, el viento, el arco iris y otros fenómenos naturales.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Producción', 'Elaboramos un arco iris con papeles de colores.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Valoración', 'Contamos qué fenómeno natural vimos esta semana.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Comunidad y Sociedad', 'SER', 'Muestra curiosidad por los fenómenos naturales.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'SABER', 'Reconoce fenómenos naturales de su entorno.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'HACER', 'Elabora un arco iris con papeles de colores.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Comunidad y Sociedad' AND grado = '1°'
     AND trimestre = 2 AND titulo = 'Comprendemos el cuento'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Comunidad y Sociedad', 'Práctica', 'Recordamos el cuento de las nubes y lo contamos entre todos.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Teoría', 'Respondemos preguntas: quién animó a las nubes, qué formaron y a quiénes alegraron.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Producción', 'Encerramos las respuestas en imágenes y dibujamos el final del cuento.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Valoración', 'Contamos qué parte del cuento nos gustó más.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Comunidad y Sociedad', 'SER', 'Escucha con atención los cuentos.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'SABER', 'Comprende las ideas principales de un cuento.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'HACER', 'Responde preguntas sobre un cuento con imágenes.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Comunidad y Sociedad' AND grado = '1°'
     AND trimestre = 2 AND titulo = 'Las 3R: Reducir, Reutilizar y Reciclar'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Comunidad y Sociedad', 'Práctica', 'Jugamos a separar objetos en cajas para reducir, reutilizar y reciclar.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Teoría', 'Conversamos sobre qué reducir, reutilizar y reciclar en casa, la escuela y la comunidad.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Producción', 'Elaboramos un juguete con material reutilizado.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Valoración', 'Contamos qué reutilizaremos en casa.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Comunidad y Sociedad', 'SER', 'Cuida el ambiente practicando las 3R.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'SABER', 'Reconoce las acciones de reducir, reutilizar y reciclar.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'HACER', 'Elabora un juguete con material reutilizado.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Comunidad y Sociedad' AND grado = '1°'
     AND trimestre = 2 AND titulo = 'Actividades de coordinación motriz ojo-mano (agarrar, presionar, soltar)'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Comunidad y Sociedad', 'Práctica', 'Jugamos a agarrar, presionar y soltar pelotas, esponjas y pinzas.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Teoría', 'Conversamos sobre cómo los ojos y las manos trabajan juntos.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Producción', 'Pasamos objetos pequeños de un recipiente a otro con pinzas.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Valoración', 'Contamos qué objeto fue más difícil de agarrar.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Comunidad y Sociedad', 'SER', 'Persevera en las actividades de coordinación.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'SABER', 'Reconoce movimientos de agarrar, presionar y soltar.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'HACER', 'Realiza actividades de coordinación ojo-mano.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Comunidad y Sociedad' AND grado = '1°'
     AND trimestre = 2 AND titulo = 'Artesanías y pinturas para expresar la identidad cultural'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Comunidad y Sociedad', 'Práctica', 'Observamos y tocamos artesanías y pinturas de nuestra cultura.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Teoría', 'Conversamos sobre lo que expresan los colores y las figuras de nuestra identidad.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Producción', 'Pintamos una figura con diseños de nuestra cultura.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Valoración', 'Contamos qué diseño elegimos y por qué.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Comunidad y Sociedad', 'SER', 'Valora las artesanías de su cultura.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'SABER', 'Reconoce artesanías y pinturas de su identidad cultural.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'HACER', 'Pinta una figura con diseños de su cultura.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Comunidad y Sociedad' AND grado = '1°'
     AND trimestre = 2 AND titulo = 'Expresión corporal mediante juegos'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Comunidad y Sociedad', 'Práctica', 'Jugamos a imitar animales, objetos y personajes con el cuerpo.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Teoría', 'Conversamos sobre cómo el cuerpo puede expresar ideas sin palabras.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Producción', 'Creamos en grupo una dramatización corporal de un cuento.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Valoración', 'Contamos qué personaje nos gustó representar.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Comunidad y Sociedad', 'SER', 'Disfruta expresándose con el cuerpo.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'SABER', 'Reconoce el cuerpo como medio de expresión.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'HACER', 'Representa personajes con expresión corporal.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Comunidad y Sociedad' AND grado = '1°'
     AND trimestre = 2 AND titulo = 'Juegos tradicionales con desplazamientos seguros, de acuerdo al contexto'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Comunidad y Sociedad', 'Práctica', 'Jugamos juegos tradicionales como la gallinita ciega o el gato y el ratón en un espacio seguro.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Teoría', 'Conversamos sobre las reglas del juego y cómo jugar sin lastimarnos.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Producción', 'Enseñamos al curso un juego tradicional de la familia.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Valoración', 'Contamos qué juego nos gustó más.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Comunidad y Sociedad', 'SER', 'Respeta las reglas en los juegos tradicionales.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'SABER', 'Reconoce juegos tradicionales de su contexto.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'HACER', 'Participa en juegos tradicionales de forma segura.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Comunidad y Sociedad' AND grado = '1°'
     AND trimestre = 2 AND titulo = 'Movimientos corporales coordinados en diferentes desplazamientos'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Comunidad y Sociedad', 'Práctica', 'Realizamos desplazamientos coordinados: caminar, correr, saltar en un pie, al ritmo de palmas.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Teoría', 'Conversamos sobre cómo coordinar brazos y piernas al movernos.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Producción', 'Creamos un recorrido de movimientos coordinados y lo hacemos en parejas.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Valoración', 'Contamos qué movimiento mejoramos hoy.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Comunidad y Sociedad', 'SER', 'Persevera al realizar movimientos coordinados.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'SABER', 'Reconoce movimientos coordinados de su cuerpo.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'HACER', 'Realiza desplazamientos coordinados.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = 'Comunidad y Sociedad' AND grado = '1°'
     AND trimestre = 2 AND titulo = 'Percepción corporal a través de distintos movimientos'
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      ('Inicial', 'Comunidad y Sociedad', 'Práctica', 'Jugamos a sentir el cuerpo al estirarnos, encogernos, girar y quedarnos quietos.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Teoría', 'Conversamos sobre cómo percibimos nuestro cuerpo al movernos.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Producción', 'Dibujamos nuestra silueta en papel grande en la posición que elegimos.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'Valoración', 'Contamos qué movimiento nos hizo sentir mejor.', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      ('Inicial', 'Comunidad y Sociedad', 'SER', 'Disfruta del movimiento de su cuerpo.', 'actitudinal', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'SABER', 'Reconoce las partes de su cuerpo en movimiento.', 'conceptual', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial'),
      ('Inicial', 'Comunidad y Sociedad', 'HACER', 'Realiza movimientos de percepción corporal.', 'procedimental', v_id, 'Ampliación 2026-12: actividades propias del contenido de Inicial');
  END IF;
END $do$;
