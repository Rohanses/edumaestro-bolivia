-- Vóley, 2.º mes, para Educación Física de Primaria 4°, 5° y 6° (pedido del
-- usuario, 08-10-2026: trabaja vóley todo el 3.er trimestre y el catálogo traía
-- un solo mes de vóley por grado).
--
-- VAN EN EL 2.º TRIMESTRE, que es donde los Planes y Programas 2023 ponen el
-- voleibol de estos grados; SIN semana sugerida (el catálogo sólo admite 1-4),
-- para que la app los ponga al final, después de los que ya hay,
-- así no cambian los temas que se sugieren por defecto a nadie. Quien lo
-- trabaja en otro trimestre los trae con «otro trimestre» en la ventana de
-- temas, que es un acto deliberado del maestro.
--
-- Cada tema tiene su guía de 80 minutos en src/lib/guiasClase/voleibol.js y sus
-- evidencias en voleibolEvaluacion.js: el título de aquí es el que esas guías
-- reconocen (no cambiarlo sin cambiar su `tema`).

CREATE OR REPLACE FUNCTION public.cargar_temas_nuevos(datos jsonb)
RETURNS integer
LANGUAGE plpgsql
SECURITY INVOKER
SET search_path = public
AS $$
DECLARE
  t jsonb;
  sec jsonb;
  dim text;
  tema uuid;
  k uuid;
  crits uuid[];
  m_practica uuid; m_teoria uuid; m_produccion uuid; m_valoracion uuid;
  nota text := datos->>'nota';
  n integer := 0;
BEGIN
  IF nota IS NULL OR nota NOT LIKE 'Ampliación 2026%' THEN
    RAISE EXCEPTION 'La nota tiene que empezar con «Ampliación 2026»';
  END IF;
  FOR t IN SELECT * FROM jsonb_array_elements(datos->'temas') LOOP
    SELECT id INTO tema FROM cat_contenidos
     WHERE nivel = datos->>'nivel' AND area = datos->>'area' AND grado = t->>'grado'
       AND trimestre = (datos->>'trimestre')::smallint AND titulo = t->>'titulo'
     LIMIT 1;
    IF tema IS NULL THEN
      INSERT INTO cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion,
                                  semana_sugerida, periodos_sugeridos, eje_articulador, notas)
      VALUES (datos->>'nivel', datos->>'area', t->>'grado', (datos->>'trimestre')::smallint,
              t->>'titulo', t->>'descripcion', (t->>'semana')::smallint, 3,
              'Educación para la convivencia con valores sociocomunitarios', nota)
      RETURNING id INTO tema;
    END IF;
    -- Idempotente: un tema que ya tiene secuencia no recibe otra.
    CONTINUE WHEN EXISTS (SELECT 1 FROM cat_secuencias_didacticas WHERE contenido_id = tema);
    sec := t->'secuencia';

    INSERT INTO cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, notas)
      VALUES (datos->>'nivel', datos->>'area', 'Práctica', sec->>'practica', '1 período', nota) RETURNING id INTO m_practica;
    INSERT INTO cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, notas)
      VALUES (datos->>'nivel', datos->>'area', 'Teoría', sec->>'teoria', '1 período', nota) RETURNING id INTO m_teoria;
    INSERT INTO cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, notas)
      VALUES (datos->>'nivel', datos->>'area', 'Producción', sec->>'produccion', '1 período', nota) RETURNING id INTO m_produccion;
    INSERT INTO cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, notas)
      VALUES (datos->>'nivel', datos->>'area', 'Valoración', sec->>'valoracion', '1 período', nota) RETURNING id INTO m_valoracion;

    crits := '{}';
    FOR dim IN SELECT unnest(ARRAY['SER', 'SABER', 'HACER']) LOOP
      CONTINUE WHEN sec->'criterios'->>dim IS NULL;
      INSERT INTO cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, notas, contenido_id)
        VALUES (datos->>'nivel', datos->>'area', dim, sec->'criterios'->>dim,
                CASE dim WHEN 'SER' THEN 'actitudinal' WHEN 'SABER' THEN 'conceptual' ELSE 'procedimental' END,
                nota, tema)
        RETURNING id INTO k;
      crits := crits || k;
    END LOOP;

    INSERT INTO cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, materiales_nivel,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, notas)
    VALUES (tema, sec->>'titulo', sec->>'descripcion_corta', sec->>'enfoque', 'basicos',
            m_practica, m_teoria, m_produccion, m_valoracion, crits, nota);
    n := n + 1;
  END LOOP;
  RETURN n;
END $$;

REVOKE ALL ON FUNCTION public.cargar_temas_nuevos(jsonb) FROM PUBLIC, anon, authenticated;

SELECT public.cargar_temas_nuevos($json${
  "nivel": "Primaria",
  "area": "Educación Física y Deportes",
  "trimestre": 2,
  "nota": "Ampliación 2026: vóley, 2.º mes (de la guía de clase).",
  "temas": [
    {"grado": "4°", "semana": null, "titulo": "Voleibol: la recepción y el pase al compañero",
     "descripcion": "Recibimos el balón de antebrazo y lo pasamos a un compañero. Trabajamos la posición de los brazos y la comunicación para saber quién recibe.",
     "secuencia": {"titulo": "Recibo y paso", "descripcion_corta": "Recepción de antebrazo y pase al compañero en parejas y tríos.", "enfoque": "ludica",
      "practica": "En parejas, uno lanza el balón con las manos y el otro lo recibe de antebrazo, con los brazos juntos y las piernas flexionadas. (Práctica)",
      "teoria": "Conocemos la RECEPCIÓN DE ANTEBRAZO: brazos juntos formando una TABLA, piernas flexionadas y el balón dirigido al compañero. Antes de recibir se dice «¡MÍA!» para que el equipo sepa quién toca. (Teoría)",
      "produccion": "En tríos en triángulo, recibimos un saque suave y pasamos al compañero; luego jugamos «pases en cadena» contando el récord del equipo. (Producción)",
      "valoracion": "Reflexionamos: ¿Por qué avisamos «¡mía!»? ¿Qué pasa cuando nadie avisa? Valoramos la comunicación en el equipo. (Valoración)",
      "criterios": {"SER": "Avisa antes de recibir y respeta el turno de sus compañeros.", "SABER": "Explica la posición de los brazos y las piernas en la recepción.", "HACER": "Recibe de antebrazo y pasa el balón a un compañero."}}},
    {"grado": "4°", "semana": null, "titulo": "Voleibol: posición de espera y desplazamientos",
     "descripcion": "Practicamos la posición de espera y los desplazamientos laterales sin cruzar los pies para llegar a tiempo al balón.",
     "secuencia": {"titulo": "Listo para jugar", "descripcion_corta": "Posición de espera y desplazamientos laterales para llegar a tiempo al balón.", "enfoque": "ludica",
      "practica": "Jugamos al espejo en parejas: uno se desplaza a los costados y el otro lo sigue en posición de espera. (Práctica)",
      "teoria": "Conocemos la POSICIÓN DE ESPERA: piernas separadas y flexionadas, brazos adelante. Aprendemos a DESPLAZARNOS al costado SIN CRUZAR LOS PIES para no perder el equilibrio. (Teoría)",
      "produccion": "Jugamos «defiende tu casa»: cada uno cuida su cuadrado y llega al balón antes de que pique, volviendo siempre a la posición de espera. (Producción)",
      "valoracion": "Reflexionamos: ¿Llegamos mejor al balón estando listos? Valoramos la atención y el respeto del turno. (Valoración)",
      "criterios": {"SER": "Respeta el turno de su compañero en los juegos.", "SABER": "Describe la posición de espera y cómo desplazarse al costado.", "HACER": "Se desplaza sin cruzar los pies y llega a tiempo al balón."}}},
    {"grado": "4°", "semana": null, "titulo": "Mini vóley 2 contra 2: reglas y conteo de puntos",
     "descripcion": "Jugamos partidos de 2 contra 2 con reglas sencillas: saque, dos toques por lado y conteo de puntos; los que esperan hacen de jueces.",
     "secuencia": {"titulo": "Mi primer partido 2 contra 2", "descripcion_corta": "Reglas básicas, conteo de puntos y jueces del mismo curso.", "enfoque": "ludica",
      "practica": "Jugamos partidos cortos a 5 puntos en mini canchas con cuerda, cambiando de rival. (Práctica)",
      "teoria": "Conocemos las REGLAS del 2 contra 2: el saque se hace desde detrás de la línea, cada lado tiene DOS TOQUES y el balón NO SE AGARRA. Cada jugada vale UN PUNTO. (Teoría)",
      "produccion": "Organizamos una liga relámpago: los que esperan son JUECES, cuentan los puntos y avisan las faltas. (Producción)",
      "valoracion": "Reflexionamos: ¿Aceptamos lo que dijo el juez? ¿Por qué hacen falta reglas? Valoramos el juego limpio. (Valoración)",
      "criterios": {"SER": "Acepta las decisiones del juez con respeto.", "SABER": "Distingue cuándo una jugada es punto y cuándo es falta.", "HACER": "Juega un partido respetando los dos toques y contando los puntos."}}},
    {"grado": "4°", "semana": null, "titulo": "Festival de mini vóley: juego limpio",
     "descripcion": "Cerramos el mes con un festival de mini vóley donde todos juegan, todos sacan y se reconoce el juego limpio.",
     "secuencia": {"titulo": "Festival de juego limpio", "descripcion_corta": "Festival 2 contra 2 con jueces y reconocimiento al juego limpio.", "enfoque": "ludica",
      "practica": "Jugamos el festival 2 contra 2: las parejas rotan y juegan con todas. (Práctica)",
      "teoria": "Recordamos las reglas y la recepción y el pase del mes, y acordamos qué es JUEGO LIMPIO: saludar al rival, aceptar el resultado y ayudar al compañero. (Teoría)",
      "produccion": "Cada equipo elige a otro que jugó con respeto y lo reconocemos al final del festival. (Producción)",
      "valoracion": "Reflexionamos: ¿Qué hice bien? ¿Qué voy a mejorar? Valoramos jugar para aprender y compartir. (Valoración)",
      "criterios": {"SER": "Saluda al rival y acepta el resultado.", "SABER": "Explica las reglas del mini vóley a un compañero.", "HACER": "Juega el festival usando recepción, pase y saque."}}},

    {"grado": "5°", "semana": null, "titulo": "Voleibol: recepción en semicírculo",
     "descripcion": "Recibimos el saque en formación de semicírculo y llevamos el balón a la zona 3, donde está el colocador.",
     "secuencia": {"titulo": "Recibimos en semicírculo", "descripcion_corta": "Formación de recepción y pase a la zona 3.", "enfoque": "ludica",
      "practica": "Nos ubicamos en semicírculo y recibimos saques suaves de antebrazo, apuntando a la zona 3. (Práctica)",
      "teoria": "Conocemos la FORMACIÓN EN SEMICÍRCULO para recibir el saque y por qué la recepción va a la ZONA 3: ahí el colocador prepara el ataque. Recibe el que está más cerca y dice «¡mía!». (Teoría)",
      "produccion": "Jugamos 4 contra 4 donde el punto vale doble si la recepción llega al colocador. (Producción)",
      "valoracion": "Reflexionamos: ¿Qué pasa cuando dos van al mismo balón? Valoramos organizarnos como equipo. (Valoración)",
      "criterios": {"SER": "Se comunica con su equipo antes de recibir.", "SABER": "Explica la formación de recepción y a qué zona va el balón.", "HACER": "Recibe el saque y lleva el balón a la zona 3."}}},
    {"grado": "5°", "semana": null, "titulo": "Mini vóley: señales y reglas del árbitro",
     "descripcion": "Conocemos las señales del árbitro y las faltas más comunes, y arbitramos partidos del curso.",
     "secuencia": {"titulo": "Somos árbitros", "descripcion_corta": "Señales del árbitro, faltas comunes y arbitraje entre compañeros.", "enfoque": "ludica",
      "practica": "Jugamos a las señales: el maestro hace una y todos dicen qué significa; luego arbitramos partidos cortos con silbato o palmas. (Práctica)",
      "teoria": "Conocemos las SEÑALES DEL ÁRBITRO (punto, falta, balón fuera, cambio de saque) y las FALTAS más comunes: agarrar el balón, cuatro toques y tocar la red. (Teoría)",
      "produccion": "Organizamos partidos 4 contra 4 con árbitro, anotador y jueces de línea del mismo curso. (Producción)",
      "valoracion": "Reflexionamos: ¿Fue difícil arbitrar? ¿Cómo tratamos al árbitro cuando no estamos de acuerdo? Valoramos el respeto a las reglas. (Valoración)",
      "criterios": {"SER": "Respeta al árbitro aunque no esté de acuerdo.", "SABER": "Reconoce las faltas del vóley y sus señales.", "HACER": "Arbitra un partido con las señales correctas."}}},
    {"grado": "5°", "semana": null, "titulo": "Mini vóley 4 contra 4: los tres toques",
     "descripcion": "Jugamos 4 contra 4 usando los tres toques: recepción, colocación y ataque, con rotación.",
     "secuencia": {"titulo": "Los tres toques", "descripcion_corta": "Recepción, colocación y ataque en partidos 4 contra 4.", "enfoque": "ludica",
      "practica": "En cuartetos, practicamos recibo, coloco y paso, primero sin red y luego por encima de la cuerda. (Práctica)",
      "teoria": "Conocemos los TRES TOQUES del vóley: RECEPCIÓN, COLOCACIÓN y ATAQUE, y por qué jugar con los tres hace más difícil al rival. (Teoría)",
      "produccion": "Jugamos una liga 4 contra 4 donde el punto con tres toques vale doble y rotamos después de recuperar el saque. (Producción)",
      "valoracion": "Reflexionamos: ¿Le pasamos el balón a todos? Valoramos que todos participen. (Valoración)",
      "criterios": {"SER": "Pasa el balón a todos sus compañeros.", "SABER": "Nombra los tres toques y para qué sirve cada uno.", "HACER": "Juega usando los tres toques y rotando a tiempo."}}},
    {"grado": "5°", "semana": null, "titulo": "Festival de mini vóley: liga del curso",
     "descripcion": "Cerramos el mes con una liga del curso 4 contra 4: los equipos que esperan arbitran y anotan.",
     "secuencia": {"titulo": "Nuestra liga", "descripcion_corta": "Liga 4 contra 4 con árbitros y anotadores del curso.", "enfoque": "ludica",
      "practica": "Jugamos la liga 4 contra 4 con rotación, partidos a 7 puntos. (Práctica)",
      "teoria": "Recordamos la recepción, las señales del árbitro y los tres toques, y repartimos los roles de cada equipo. (Teoría)",
      "produccion": "Los equipos que esperan arbitran y anotan; al final reconocemos al equipo que mejor rotó y arbitró. (Producción)",
      "valoracion": "Reflexionamos: ¿Qué rol cumplí y cómo lo hice? Valoramos la responsabilidad en el equipo. (Valoración)",
      "criterios": {"SER": "Respeta al rival y al árbitro.", "SABER": "Explica cómo se organiza la liga y sus roles.", "HACER": "Juega usando los tres toques y cumple su rol."}}},

    {"grado": "6°", "semana": null, "titulo": "Voleibol: el bloqueo en la red",
     "descripcion": "Aprendemos el bloqueo: salto con los brazos arriba frente al atacante, sin tocar la red, solos y de a dos.",
     "secuencia": {"titulo": "Bloquear en la red", "descripcion_corta": "Salto de bloqueo y bloqueo de dos sin tocar la red.", "enfoque": "ludica",
      "practica": "Saltamos con los brazos arriba junto a la cuerda, primero sin balón y luego frente a un balón lanzado. (Práctica)",
      "teoria": "Conocemos el BLOQUEO: salto frente al atacante con las MANOS FIRMES y los DEDOS ABIERTOS, sin TOCAR LA RED. Dos compañeros pueden bloquear juntos. (Teoría)",
      "produccion": "Jugamos un partido donde el bloqueo exitoso vale doble y practicamos el bloqueo de dos. (Producción)",
      "valoracion": "Reflexionamos: ¿Nos coordinamos para saltar juntos? Valoramos el trabajo en pareja. (Valoración)",
      "criterios": {"SER": "Se coordina con su compañero de bloqueo.", "SABER": "Explica cómo se bloquea y por qué no se toca la red.", "HACER": "Bloquea con las manos firmes sin tocar la red."}}},
    {"grado": "6°", "semana": null, "titulo": "Voleibol: el remate dirigido",
     "descripcion": "Rematamos hacia la zona que elegimos, buscando los espacios libres del rival.",
     "secuencia": {"titulo": "¿A dónde remato?", "descripcion_corta": "Remate con carrera de 3 pasos dirigido a zonas libres.", "enfoque": "ludica",
      "practica": "Rematamos contra la pared y luego balones lanzados por un compañero hacia conos marcados. (Práctica)",
      "teoria": "Conocemos el REMATE DIRIGIDO: carrera de 3 pasos, golpe arriba con la MANO ABIERTA y el balón hacia una ZONA LIBRE del rival, donde es más difícil defender. (Teoría)",
      "produccion": "Jugamos partidos donde el remate a la zona elegida vale doble, terminando los tres toques en remate. (Producción)",
      "valoracion": "Reflexionamos: ¿Celebramos sin burlarnos del rival? Valoramos el respeto en la competencia. (Valoración)",
      "criterios": {"SER": "Celebra el punto sin burlarse del rival.", "SABER": "Explica por qué conviene rematar a una zona libre.", "HACER": "Remata con carrera de 3 pasos hacia la zona pedida."}}},
    {"grado": "6°", "semana": null, "titulo": "Voleibol: organización de un campeonato",
     "descripcion": "Organizamos el campeonato del curso: equipos parejos, fixture todos contra todos y roles de árbitro, anotador y capitán.",
     "secuencia": {"titulo": "Organizamos nuestro campeonato", "descripcion_corta": "Equipos, fixture y roles para el campeonato del curso.", "enfoque": "investigativa",
      "practica": "Formamos equipos parejos de 4, mezclando a los que juegan más y menos. (Práctica)",
      "teoria": "Conocemos cómo se ORGANIZA UN CAMPEONATO: el FIXTURE «todos contra todos» y los ROLES de capitán, árbitro, anotador y juez de línea (Planes y Programas: bases para la organización de campeonatos). (Teoría)",
      "produccion": "Armamos el fixture en la pizarra, repartimos los roles y jugamos la primera fecha. (Producción)",
      "valoracion": "Reflexionamos: ¿Los equipos quedaron parejos? ¿Cumplí mi rol? Valoramos organizarnos con justicia. (Valoración)",
      "criterios": {"SER": "Acepta el equipo y el rol que le toca.", "SABER": "Explica cómo funciona un fixture y los roles del campeonato.", "HACER": "Cumple su rol en la fecha del campeonato."}}},
    {"grado": "6°", "semana": null, "titulo": "Campeonato de vóley del curso",
     "descripcion": "Jugamos las últimas fechas y la final del campeonato del curso, con premiación al juego limpio.",
     "secuencia": {"titulo": "La final del campeonato", "descripcion_corta": "Últimas fechas, final y premiación al juego limpio.", "enfoque": "ludica",
      "practica": "Jugamos las últimas fechas del campeonato con los roles de cada equipo. (Práctica)",
      "teoria": "Repasamos el sistema de juego de cada equipo y las reglas, y acordamos cómo premiar el JUEGO LIMPIO, no sólo al ganador. (Teoría)",
      "produccion": "Jugamos la final y entregamos el reconocimiento al juego limpio. (Producción)",
      "valoracion": "Reflexionamos: ¿Qué aprendimos al organizar un campeonato? Valoramos el esfuerzo de todos. (Valoración)",
      "criterios": {"SER": "Juega con juego limpio en la final.", "SABER": "Explica cómo se organizó el campeonato.", "HACER": "Aplica el sistema de su equipo en el partido."}}}
  ]
}$json$::jsonb) AS temas_cargados;
