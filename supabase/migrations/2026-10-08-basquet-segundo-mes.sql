-- Básquet, 2.º mes, para Educación Física de Primaria 4°, 5° y 6° (pedido del
-- usuario, 08-10-2026: «mejora básquet también, todo esto en los mismos cursos»).
-- Mismo criterio que el vóley (2026-10-08-voley-segundo-mes.sql):
--
-- VAN EN EL 2.º TRIMESTRE, donde los Planes y Programas 2023 ponen el
-- baloncesto de estos grados, SIN semana sugerida (el catálogo sólo admite 1-4)
-- para que salgan al final y no cambien los temas que se sugieren por defecto.
-- Quien lo trabaja en otro trimestre los trae con «otro trimestre».
--
-- Cada tema tiene su guía en src/lib/guiasClase/baloncesto.js y sus evidencias
-- en baloncestoEvaluacion.js: el título de aquí es el que esas guías reconocen
-- (no cambiarlo sin cambiar su `tema`). La función cargar_temas_nuevos la creó
-- la migración del vóley; es idempotente.

SELECT public.cargar_temas_nuevos($json${
 "nivel": "Primaria",
 "area": "Educación Física y Deportes",
 "trimestre": 2,
 "nota": "Ampliación 2026: básquet, 2.º mes (de la guía de clase).",
 "temas": [
  {
   "grado": "4°",
   "semana": null,
   "titulo": "Básquet: lanzamiento a la canasta",
   "descripcion": "Aprendemos a lanzar a la canasta con el codo debajo del balón y la muñeca hacia abajo, primero desde muy cerca del aro.",
   "secuencia": {
    "titulo": "Lanzo a la canasta",
    "descripcion_corta": "Posición de tiro y lanzamiento desde cerca del aro.",
    "enfoque": "ludica",
    "practica": "Lanzamos el balón hacia arriba y lo atrapamos; luego lanzamos desde muy cerca del aro, de frente. (Práctica)",
    "teoria": "Conocemos el LANZAMIENTO: pies separados mirando el aro, CODO DEBAJO DEL BALÓN, mano de apoyo al costado y la MUÑECA HACIA ABAJO al terminar. (Teoría)",
    "produccion": "Jugamos «la vuelta al aro»: lanzamos desde 5 lugares marcados y avanzamos al encestar. (Producción)",
    "valoracion": "Reflexionamos: ¿Qué cambió cuando puse el codo debajo del balón? Valoramos esperar el turno y animar al compañero. (Valoración)",
    "criterios": {
     "SER": "Espera su turno para lanzar y anima a sus compañeros.",
     "SABER": "Explica dónde va el codo y cómo termina la muñeca al lanzar.",
     "HACER": "Lanza a la canasta desde cerca con el codo debajo del balón."
    }
   }
  },
  {
   "grado": "4°",
   "semana": null,
   "titulo": "Básquet: la entrada en bandeja",
   "descripcion": "Aprendemos la entrada en bandeja: dos pasos con el balón en las manos, salto con la rodilla arriba y el balón suave al tablero.",
   "secuencia": {
    "titulo": "Uno, dos y salto",
    "descripcion_corta": "Los dos pasos de la bandeja, sin balón y con balón.",
    "enfoque": "ludica",
    "practica": "Practicamos el «uno, dos y salto» sin balón y luego con el balón en las manos, dejándolo en el tablero. (Práctica)",
    "teoria": "Conocemos la ENTRADA EN BANDEJA: después del bote se dan SÓLO DOS PASOS, se salta con la rodilla arriba mirando el aro y el balón se deja SUAVE en el tablero. Más pasos es falta. (Teoría)",
    "produccion": "Hacemos un relevo de bandejas por equipos: cada canasta suma un punto. (Producción)",
    "valoracion": "Reflexionamos: ¿Por qué se cuentan los pasos? Valoramos animar al equipo en el relevo. (Valoración)",
    "criterios": {
     "SER": "Anima a sus compañeros en el relevo.",
     "SABER": "Describe los pasos de la entrada en bandeja.",
     "HACER": "Hace la entrada en bandeja con dos pasos."
    }
   }
  },
  {
   "grado": "4°",
   "semana": null,
   "titulo": "Mini básquet 3 contra 3: reglas y puntos",
   "descripcion": "Jugamos partidos de 3 contra 3 a una canasta con reglas sencillas: pasos, dobles, falta y cómo se cuentan los puntos; los que esperan arbitran.",
   "secuencia": {
    "titulo": "Mi primer partido 3 contra 3",
    "descripcion_corta": "Reglas básicas, conteo de puntos y árbitros del curso.",
    "enfoque": "ludica",
    "practica": "Jugamos partidos cortos a una canasta, cambiando de rival. (Práctica)",
    "teoria": "Conocemos las REGLAS del 3 contra 3: no se camina con el balón (PASOS), no se dribla, para y se vuelve a driblar (DOBLES), empujar es FALTA. La canasta vale 2 PUNTOS y el tiro libre, 1. (Teoría)",
    "produccion": "Organizamos una liga relámpago: los que esperan son ÁRBITROS y cobran pasos y dobles. (Producción)",
    "valoracion": "Reflexionamos: ¿Aceptamos lo que cobró el árbitro? ¿Por qué hacen falta reglas? Valoramos el juego limpio. (Valoración)",
    "criterios": {
     "SER": "Acepta las decisiones del árbitro con respeto.",
     "SABER": "Distingue cuándo una jugada es punto y cuándo es falta.",
     "HACER": "Juega un partido sin pasos ni dobles."
    }
   }
  },
  {
   "grado": "4°",
   "semana": null,
   "titulo": "Festival de mini básquet: juego limpio",
   "descripcion": "Cerramos el mes con un festival de mini básquet donde todos juegan, todos lanzan y se reconoce el juego limpio.",
   "secuencia": {
    "titulo": "Festival de juego limpio",
    "descripcion_corta": "Festival 3 contra 3 con árbitros y reconocimiento al juego limpio.",
    "enfoque": "ludica",
    "practica": "Jugamos el festival 3 contra 3: los equipos rotan y juegan con todos. (Práctica)",
    "teoria": "Recordamos el lanzamiento, la bandeja y las reglas del mes, y acordamos qué es JUEGO LIMPIO: saludar al rival, aceptar el resultado y que todos jueguen. (Teoría)",
    "produccion": "Cada equipo elige a otro que jugó con respeto y lo reconocemos al final del festival. (Producción)",
    "valoracion": "Reflexionamos: ¿Qué hice bien? ¿Qué voy a mejorar? Valoramos jugar para aprender y compartir. (Valoración)",
    "criterios": {
     "SER": "Saluda al rival y acepta el resultado.",
     "SABER": "Explica las reglas del mini básquet a un compañero.",
     "HACER": "Juega el festival usando dribling, pase y lanzamiento."
    }
   }
  },
  {
   "grado": "5°",
   "semana": null,
   "titulo": "Básquet: el tiro libre",
   "descripcion": "Aprendemos el tiro libre con una rutina antes de lanzar: pies detrás de la línea, dos botes, respirar y lanzar.",
   "secuencia": {
    "titulo": "Mi rutina de tiro libre",
    "descripcion_corta": "Rutina, técnica de lanzamiento y competencia de tiros libres.",
    "enfoque": "ludica",
    "practica": "Lanzamos desde la mitad de la distancia y luego desde la línea de tiro libre. (Práctica)",
    "teoria": "Conocemos el TIRO LIBRE: vale 1 PUNTO, se lanza desde detrás de la línea SIN PISARLA y nadie distrae al que lanza. Cada uno arma su RUTINA: dos botes, respirar y lanzar con la muñeca hacia abajo. (Teoría)",
    "produccion": "Competimos en parejas y jugamos «la vuelta al mundo» desde 5 lugares alrededor del aro. (Producción)",
    "valoracion": "Reflexionamos: ¿Me ayudó la rutina a concentrarme? Valoramos respetar al compañero que lanza. (Valoración)",
    "criterios": {
     "SER": "Respeta al compañero que está lanzando.",
     "SABER": "Explica las reglas del tiro libre y su rutina.",
     "HACER": "Lanza tiros libres cumpliendo su rutina."
    }
   }
  },
  {
   "grado": "5°",
   "semana": null,
   "titulo": "Básquet: entrada en bandeja por los dos lados",
   "descripcion": "Hacemos la entrada en bandeja por la derecha y por la izquierda, lanzando con la mano del lado por el que entramos.",
   "secuencia": {
    "titulo": "Bandeja por los dos lados",
    "descripcion_corta": "Bandeja con la mano derecha y con la izquierda, después de driblar y de recibir.",
    "enfoque": "ludica",
    "practica": "Practicamos los pasos sin balón por los dos lados y luego la bandeja con un bote. (Práctica)",
    "teoria": "Conocemos la BANDEJA POR LOS DOS LADOS: por la derecha se lanza con la MANO DERECHA y por la izquierda con la IZQUIERDA, para proteger el balón del defensor. Siempre DOS PASOS. (Teoría)",
    "produccion": "Hacemos un relevo de bandejas, una por cada lado, y bandejas después de recibir un pase. (Producción)",
    "valoracion": "Reflexionamos: ¿Qué lado me cuesta más? ¿Cómo lo practico? Valoramos animar al equipo. (Valoración)",
    "criterios": {
     "SER": "Anima a su equipo y acepta lo que le cuesta.",
     "SABER": "Explica con qué mano se lanza en cada lado.",
     "HACER": "Hace la bandeja por los dos lados con la mano correcta."
    }
   }
  },
  {
   "grado": "5°",
   "semana": null,
   "titulo": "Básquet: el rebote",
   "descripcion": "Aprendemos a ganar el rebote: ponernos entre el rival y el aro, atrapar con las dos manos en lo alto y pasar rápido.",
   "secuencia": {
    "titulo": "Gano el rebote",
    "descripcion_corta": "Posición para el rebote, atrape y pase rápido.",
    "enfoque": "ludica",
    "practica": "Saltamos y atrapamos el balón en lo más alto con las dos manos. (Práctica)",
    "teoria": "Conocemos el REBOTE: después del tiro, me pongo ENTRE EL RIVAL Y EL ARO (cierro el rebote), atrapo con las DOS MANOS y paso rápido. Empujar es falta. (Teoría)",
    "produccion": "Jugamos 2 contra 2 al rebote y un partido donde el rebote atrapado vale un punto extra. (Producción)",
    "valoracion": "Reflexionamos: ¿Se puede ganar el balón sin empujar? Valoramos disputar con respeto. (Valoración)",
    "criterios": {
     "SER": "Disputa el balón sin empujar.",
     "SABER": "Explica dónde se pone para ganar el rebote.",
     "HACER": "Atrapa rebotes con las dos manos y pasa rápido."
    }
   }
  },
  {
   "grado": "5°",
   "semana": null,
   "titulo": "Festival de mini básquet: equipos mixtos",
   "descripcion": "Cerramos el mes con un festival de mini básquet en equipos mixtos donde todos juegan el mismo tiempo.",
   "secuencia": {
    "titulo": "Festival con equidad",
    "descripcion_corta": "Festival 3 contra 3 en equipos mixtos con árbitros, anotadores y cronometristas.",
    "enfoque": "ludica",
    "practica": "Jugamos el festival 3 contra 3 en equipos mixtos, con partidos de 6 minutos. (Práctica)",
    "teoria": "Recordamos el tiro libre, la bandeja y el rebote, y acordamos cómo jugar con EQUIDAD: todos juegan el mismo tiempo y todos lanzan. (Teoría)",
    "produccion": "Los que esperan arbitran, anotan y cronometran; reconocemos al equipo que mejor compartió el balón. (Producción)",
    "valoracion": "Reflexionamos: ¿Jugaron todos en mi equipo? Valoramos la equidad entre mujeres y varones. (Valoración)",
    "criterios": {
     "SER": "Juega con equidad en equipos mixtos.",
     "SABER": "Explica las reglas y los roles del festival.",
     "HACER": "Juega el festival usando bandeja, tiro y rebote."
    }
   }
  },
  {
   "grado": "6°",
   "semana": null,
   "titulo": "Básquet: el contraataque",
   "descripcion": "Aprendemos el contraataque: primer pase rápido después del rebote y carrera por tres carriles hacia la canasta.",
   "secuencia": {
    "titulo": "Contraataque en tres carriles",
    "descripcion_corta": "Primer pase, carriles y superioridad 2 contra 1 y 3 contra 2.",
    "enfoque": "ludica",
    "practica": "Corremos ida y vuelta y, al silbato, cambiamos de dirección; luego practicamos el primer pase después del rebote. (Práctica)",
    "teoria": "Conocemos el CONTRAATAQUE: apenas RECUPERAMOS EL BALÓN damos el primer pase rápido y corremos por TRES CARRILES (dos por los lados y uno por el centro) antes de que el rival se arme. Al perder el balón, volvemos rápido a defender. (Teoría)",
    "produccion": "Jugamos 2 contra 1 y 3 contra 2, y un partido donde la canasta de contraataque vale doble. (Producción)",
    "valoracion": "Reflexionamos: ¿Pasé al compañero mejor ubicado? Valoramos jugar para el equipo. (Valoración)",
    "criterios": {
     "SER": "Pasa al compañero mejor ubicado.",
     "SABER": "Explica cuándo empieza el contraataque y cómo se ocupan los carriles.",
     "HACER": "Corre por su carril en el contraataque."
    }
   }
  },
  {
   "grado": "6°",
   "semana": null,
   "titulo": "Básquet: la pantalla o cortina",
   "descripcion": "Aprendemos la pantalla: quedarnos quietos y firmes al costado del defensor para que un compañero quede libre, sin empujar.",
   "secuencia": {
    "titulo": "La pantalla",
    "descripcion_corta": "Pantalla, paso del compañero y 2 contra 2.",
    "enfoque": "ludica",
    "practica": "Practicamos pararnos firmes en 1 tiempo, quietos y con los pies separados. (Práctica)",
    "teoria": "Conocemos la PANTALLA o CORTINA: me quedo QUIETO Y FIRME al costado del defensor, mi compañero pasa rozándome y QUEDA LIBRE. Moverse o empujar es falta. (Teoría)",
    "produccion": "Jugamos 2 contra 2 usando la pantalla y un partido donde la canasta después de una pantalla vale doble. (Producción)",
    "valoracion": "Reflexionamos: ¿Por qué la pantalla ayuda al equipo aunque yo no enceste? Valoramos el juego limpio. (Valoración)",
    "criterios": {
     "SER": "Pone la pantalla sin empujar.",
     "SABER": "Explica para qué sirve la pantalla y cómo se pone.",
     "HACER": "Pone pantallas quieto y usa la del compañero para quedar libre."
    }
   }
  },
  {
   "grado": "6°",
   "semana": null,
   "titulo": "Básquet: tiro de media distancia",
   "descripcion": "Lanzamos desde la zona de tiro libre y los costados: recibir, parar en 1 tiempo y tirar equilibrado.",
   "secuencia": {
    "titulo": "Mis puntos de tiro",
    "descripcion_corta": "Tiro con salto pequeño, desde 5 puntos y después de recibir.",
    "enfoque": "ludica",
    "practica": "Tiramos con un salto pequeño desde cerca y luego desde 5 puntos de media distancia. (Práctica)",
    "teoria": "Conocemos el TIRO DE MEDIA DISTANCIA: recibo, PARO EN 1 TIEMPO, me equilibro, codo debajo del balón y muñeca hacia abajo. Anotamos desde dónde encestamos más. (Teoría)",
    "produccion": "Hacemos un concurso de tiro por equipos desde 5 puntos y tiros después de una pantalla. (Producción)",
    "valoracion": "Reflexionamos: ¿Desde qué punto me conviene tirar? Valoramos celebrar los aciertos del equipo. (Valoración)",
    "criterios": {
     "SER": "Celebra los aciertos de su equipo.",
     "SABER": "Explica la secuencia recibir, parar y tirar.",
     "HACER": "Encesta tiros de media distancia parando en 1 tiempo."
    }
   }
  },
  {
   "grado": "6°",
   "semana": null,
   "titulo": "Festival de básquet 3 contra 3",
   "descripcion": "Cerramos el mes con un festival 3 contra 3 donde se aplican el contraataque y la pantalla, con árbitros del curso.",
   "secuencia": {
    "titulo": "Festival 3 contra 3",
    "descripcion_corta": "Festival con roles de árbitro, anotador y cronometrista.",
    "enfoque": "ludica",
    "practica": "Jugamos el festival 3 contra 3 a una canasta, con partidos de 6 minutos. (Práctica)",
    "teoria": "Recordamos el contraataque, la pantalla y el tiro de media distancia, y los ROLES del festival: árbitro, anotador y cronometrista. (Teoría)",
    "produccion": "Los equipos que esperan arbitran, anotan y cronometran; jugamos la final y reconocemos el juego limpio. (Producción)",
    "valoracion": "Reflexionamos: ¿Usamos lo aprendido en el partido? ¿Cumplí mi rol? Valoramos el juego limpio. (Valoración)",
    "criterios": {
     "SER": "Juega limpio y cumple su rol cuando espera.",
     "SABER": "Explica las reglas y los roles del festival.",
     "HACER": "Aplica el contraataque o la pantalla en el partido."
    }
   }
  }
 ]
}$json$::jsonb);
