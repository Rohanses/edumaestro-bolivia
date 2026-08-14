-- CATÁLOGO: Lengua Originaria (Quechua) · Primaria · 1° · Trimestre 2 — 4 contenidos × 3 secuencias
-- Lengua: Quechua | Área de enseñanza de lengua originaria

DO $seed$
DECLARE
  v_obj1 uuid; v_obj2 uuid; v_obj3 uuid; v_obj4 uuid;
  v_cri_ser1 uuid; v_cri_sab1 uuid; v_cri_hac1 uuid;
  v_cri_ser2 uuid; v_cri_sab2 uuid; v_cri_hac2 uuid;
  v_cri_ser3 uuid; v_cri_sab3 uuid; v_cri_hac3 uuid;
  v_cri_ser4 uuid; v_cri_sab4 uuid; v_cri_hac4 uuid;
  v_rec1 uuid; v_rec2 uuid; v_rec3 uuid; v_rec4 uuid; v_rec5 uuid; v_rec6 uuid; v_rec7 uuid;
  v_cont1 uuid; v_cont2 uuid; v_cont3 uuid; v_cont4 uuid;
  v_p1 uuid; v_t1 uuid; v_pr1 uuid; v_v1 uuid;
  v_p2 uuid; v_t2 uuid; v_pr2 uuid; v_v2 uuid;
  v_p3 uuid; v_t3 uuid; v_pr3 uuid; v_v3 uuid;
  v_p4 uuid; v_t4 uuid; v_pr4 uuid; v_v4 uuid;
  v_p5 uuid; v_t5 uuid; v_pr5 uuid; v_v5 uuid;
  v_p6 uuid; v_t6 uuid; v_pr6 uuid; v_v6 uuid;
  v_p7 uuid; v_t7 uuid; v_pr7 uuid; v_v7 uuid;
  v_p8 uuid; v_t8 uuid; v_pr8 uuid; v_v8 uuid;
  v_p9 uuid; v_t9 uuid; v_pr9 uuid; v_v9 uuid;
  v_p10 uuid; v_t10 uuid; v_pr10 uuid; v_v10 uuid;
  v_p11 uuid; v_t11 uuid; v_pr11 uuid; v_v11 uuid;
  v_p12 uuid; v_t12 uuid; v_pr12 uuid; v_v12 uuid;
  v_recs uuid[];
  v_cris1 uuid[]; v_cris2 uuid[]; v_cris3 uuid[]; v_cris4 uuid[];
BEGIN
  -- Guarda anti-duplicado: este seed NO es idempotente (son INSERTs planos).
  -- Si el trimestre ya está sembrado, aborta en vez de duplicar el catálogo.
  IF EXISTS (SELECT 1 FROM public.cat_contenidos
              WHERE nivel = 'Primaria' AND area = 'Lengua Originaria'
                AND grado = '1°' AND trimestre = 2) THEN
    RAISE EXCEPTION 'Lengua Originaria · Primaria 1° · T2 ya está cargado; no se vuelve a sembrar.';
  END IF;
  -- ============================================================
  -- OBJETIVOS HOLÍSTICOS
  -- ============================================================
  INSERT INTO public.cat_objetivos_aprendizaje (nivel, area, grado, trimestre, num_pdc, texto, variante, ejes) VALUES
    ('Primaria','Lengua Originaria','1°',2,1,
     'Desarrollamos la expresión oral y escrita en quechua mediante la descripción de alimentos, animales y plantas del entorno, fortaleciendo el vocabulario y la comunicación asertiva en contextos cotidianos.',
     1, ARRAY['Educación intracultural e intercultural']) RETURNING id INTO v_obj1;
  INSERT INTO public.cat_objetivos_aprendizaje (nivel, area, grado, trimestre, num_pdc, texto, variante, ejes) VALUES
    ('Primaria','Lengua Originaria','1°',2,2,
     'Fortalecemos el conocimiento y uso de la lengua quechua a través de la narración de cuentos cortos y relatos de la tradición oral, desarrollando la comprensión auditiva y la memoria colectiva.',
     2, ARRAY['Educación intracultural e intercultural']) RETURNING id INTO v_obj2;
  INSERT INTO public.cat_objetivos_aprendizaje (nivel, area, grado, trimestre, num_pdc, texto, variante, ejes) VALUES
    ('Primaria','Lengua Originaria','1°',2,3,
     'Construimos habilidades para expresar necesidades, gustos y preferencias en quechua mediante diálogos sencillos, promoviendo la confianza al hablar y el respeto por las opiniones ajenas.',
     3, ARRAY['Educación intracultural e intercultural']) RETURNING id INTO v_obj3;
  INSERT INTO public.cat_objetivos_aprendizaje (nivel, area, grado, trimestre, num_pdc, texto, variante, ejes) VALUES
    ('Primaria','Lengua Originaria','1°',2,NULL,
     'Recuperamos los saberes sobre la Pachamama y el cuidado del medio ambiente expresándolos en quechua, desarrollando actitudes de respeto, reciprocidad y responsabilidad con la Madre Tierra.',
     1, ARRAY['Educación productiva territorial']) RETURNING id INTO v_obj4;

  -- ============================================================
  -- CRITERIOS DE EVALUACIÓN
  -- ============================================================
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Lengua Originaria','SER','Muestra interés y respeto por conocer los nombres de alimentos, animales y plantas en quechua, participando activamente en las actividades propuestas.','actitudinal') RETURNING id INTO v_cri_ser1;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Lengua Originaria','SABER','Identifica y nombra en quechua alimentos (sara, papa, quwi), animales (allku, waka, uwija) y plantas (wayta, ch''uxña) del entorno local.','conceptual') RETURNING id INTO v_cri_sab1;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Lengua Originaria','HACER','Describe oralmente en quechua los alimentos y animales que conoce, utilizando oraciones simples y vocabulario aprendido.','procedimental') RETURNING id INTO v_cri_hac1;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Lengua Originaria','SER','Valora la tradición oral quechua escuchando con atención y respeto los cuentos y relatos compartidos por los sabios de la comunidad.','actitudinal') RETURNING id INTO v_cri_ser2;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Lengua Originaria','SABER','Reconoce los personajes y la secuencia narrativa de cuentos cortos en quechua, identificando el inicio, desarrollo y desenlace.','conceptual') RETURNING id INTO v_cri_sab2;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Lengua Originaria','HACER','Relata de forma sencilla un cuento corto en quechua utilizando imágenes de apoyo y respetando la estructura narrativa básica.','procedimental') RETURNING id INTO v_cri_hac2;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Lengua Originaria','SER','Participa con respeto y empatía en diálogos expresando sus gustos y escuchando las preferencias de los demás en quechua.','actitudinal') RETURNING id INTO v_cri_ser3;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Lengua Originaria','SABER','Identifica expresiones de preferencia en quechua: munani (me gusta), manam munanichu (no me gusta), allinmi (está bueno).','conceptual') RETURNING id INTO v_cri_sab3;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Lengua Originaria','HACER','Utiliza las expresiones de gusto y preferencia en quechua en diálogos sencillos con sus compañeros y familiares.','procedimental') RETURNING id INTO v_cri_hac3;
  -- Criterios para Contenido 4
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Lengua Originaria','SER','Asume una actitud de respeto y reciprocidad hacia la Madre Tierra, cuidando las plantas, el agua y el entorno de la escuela.','actitudinal') RETURNING id INTO v_cri_ser4;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Lengua Originaria','SABER','Identifica en quechua el vocabulario y las expresiones referidas a la naturaleza y su cuidado (Pachamama, yaku, sach''a, waqaychay).','conceptual') RETURNING id INTO v_cri_sab4;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Lengua Originaria','HACER','Expresa en quechua acciones concretas de cuidado del entorno mientras las realiza, y las representa en carteles o dibujos.','procedimental') RETURNING id INTO v_cri_hac4;

  -- ============================================================
  -- RECURSOS DIDÁCTICOS
  -- ============================================================
  INSERT INTO public.cat_recursos_didacticos (area, nivel, tipo, titulo, descripcion, autor, anio) VALUES
    ('Lengua Originaria','Primaria','texto','Cartilla de Alimentos y Animales en Quechua','Cartilla ilustrada con vocabulario de animales, alimentos y plantas en quechua con imágenes reales y actividades de coloreado.','Ministerio de Educación - EIB',2024) RETURNING id INTO v_rec1;
  INSERT INTO public.cat_recursos_didacticos (area, nivel, tipo, titulo, descripcion, autor, anio) VALUES
    ('Lengua Originaria','Primaria','digital','Narración "Cuentos del Cóndor y la Pachamama"','Audio con cuentos cortos en quechua sobre animales y la naturaleza, narrados por hablantes nativos con música tradicional.','Ayllu Educativo',2024) RETURNING id INTO v_rec2;
  INSERT INTO public.cat_recursos_didacticos (area, nivel, tipo, titulo, descripcion, autor, anio) VALUES
    ('Lengua Originaria','Primaria','material','Rompecabezas de animales y alimentos','Rompecabezas grandes con piezas de cartón que asocian imagen-animal con palabra en quechua.','Elaboración docente',2025) RETURNING id INTO v_rec3;
  INSERT INTO public.cat_recursos_didacticos (area, nivel, tipo, titulo, descripcion, autor, anio) VALUES
    ('Lengua Originaria','Primaria','juego','Dado de conversación en quechua','Dado gigado con imágenes que sirven para que los niños expresen gustos y preferencias en quechua.','Material autoconstruido',2025) RETURNING id INTO v_rec4;
  INSERT INTO public.cat_recursos_didacticos (area, nivel, tipo, titulo, descripcion, autor, anio) VALUES
    ('Lengua Originaria','Primaria','recurso_natural','Muestras de alimentos del entorno local','Alimentos reales o réplicas (maíz, papa, quinua, chuño) traídos por los niños para trabajar vocabulario.','Comunidad escolar',2025) RETURNING id INTO v_rec5;
  INSERT INTO public.cat_recursos_didacticos (area, nivel, tipo, titulo, descripcion, autor, anio) VALUES
    ('Lengua Originaria','Primaria','video','Video "Cosecha y alimentación en los Andes"','Video educativo sobre la producción de alimentos en la zona andina, con voces en quechua y castellano.','Ministerio de Educación',2024) RETURNING id INTO v_rec6;
  INSERT INTO public.cat_recursos_didacticos (area, nivel, tipo, titulo, descripcion, autor, anio) VALUES
    ('Lengua Originaria','Primaria','texto','Libro "Yachay wasi" - Aprendiendo en casa','Cuento ilustrado en quechua para primeros lectores, con vocabulario básico y repeticiones.','IBCE',2024) RETURNING id INTO v_rec7;

  v_recs := ARRAY[v_rec1, v_rec2, v_rec3, v_rec4, v_rec5, v_rec6, v_rec7];
  v_cris1 := ARRAY[v_cri_ser1, v_cri_sab1, v_cri_hac1];
  v_cris2 := ARRAY[v_cri_ser2, v_cri_sab2, v_cri_hac2];
  v_cris3 := ARRAY[v_cri_ser3, v_cri_sab3, v_cri_hac3];
  v_cris4 := ARRAY[v_cri_ser4, v_cri_sab4, v_cri_hac4];

  -- ============================================================
  -- CONTENIDO 1: Alimentos, animales y plantas en quechua
  -- ============================================================
  INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador) VALUES
    ('Primaria','Lengua Originaria','1°',2,
     'Sara, allku, waka: alimentos y animales en quechua',
     'Los niños y niñas amplían su vocabulario en quechua mediante el reconocimiento y nominación de alimentos, animales y plantas de su entorno, relacionándolos con la vida cotidiana y la producción comunitaria.',
     1, 4,'Educación intracultural e intercultural') RETURNING id INTO v_cont1;

  -- Secuencia 1.1 — Enfoque: material_concreto
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria','Lengua Originaria','Práctica','Traemos de casa muestras reales de alimentos: maíz, papa, quinua, chuño. En círculo, observamos, tocamos y olemos. El/la docente dice el nombre en quechua: sara (maíz), papa, kinwa (quinua). Repetimos.','40 min', v_cont1) RETURNING id INTO v_p1;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria','Lengua Originaria','Teoría','Clasificamos los alimentos: ¿cuáles son de la chacra? ¿cuáles se compran en el mercado? Aprendemos: sara, papa, kinwa, tunta (chuño). Vemos los animales que nos dan alimento: waka (vaca), uwija (oveja).','40 min', v_cont1) RETURNING id INTO v_t1;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria','Lengua Originaria','Producción','Creamos un puesto de mercado en el aula: cada niño/a vende o compra diciendo el alimento en quechua. ''¡Kimsa sarata munani!'' (Quiero tres maíces). Hacemos trueque con semillas.','80 min', v_cont1) RETURNING id INTO v_pr1;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria','Lengua Originaria','Valoración','Repasamos el vocabulario: ¿qué aprendimos hoy? ¿cuál fue tu alimento favorito en quechua? Nos llevamos una tarjeta con vocabulario para casa.','30 min', v_cont1) RETURNING id INTO v_v1;
  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
     requiere_salir_aula, fuera_aula_descripcion,
     practica_id, teoria_id, produccion_id, valoracion_id, recursos_sugeridos, criterios_sugeridos)
  VALUES (v_cont1,
    'Conocemos los alimentos en quechua',
    'Exploración sensorial de alimentos reales y clasificación con vocabulario en quechua.',
    'material_concreto', 4, 'naturales', 'bs_10_30', 6,
    false, NULL,
    v_p1, v_t1, v_pr1, v_v1, v_recs, v_cris1);

  -- Secuencia 1.2 — Enfoque: investigativa
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria','Lengua Originaria','Práctica','Preguntamos en casa: ¿cómo se dice perro, gato, cóndor, llama en quechua? Cada niño/a trae la respuesta y la comparte. Anotamos en el pizarrón las palabras encontradas.','40 min', v_cont1) RETURNING id INTO v_p2;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria','Lengua Originaria','Teoría','Organizamos el vocabulario: allku (perro), ñawichi (gato - adaptación), kuntur (cóndor), llama, waka, uwija. Reflexionamos: ¿por qué es importante conocer estos nombres?','40 min', v_cont1) RETURNING id INTO v_t2;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria','Lengua Originaria','Producción','Cada niño/a elige su animal favorito, lo dibuja y escribe el nombre en quechua. Hacemos un mural colectivo del ''mundo animal en quechua'' para el aula.','80 min', v_cont1) RETURNING id INTO v_pr2;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria','Lengua Originaria','Valoración','Presentamos nuestros dibujos al grupo. Decimos ''Kaymi allkuy'' (este es mi perro). Ponemos estrellas a los trabajos que más nos gustaron.','30 min', v_cont1) RETURNING id INTO v_v2;
  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
     requiere_salir_aula, fuera_aula_descripcion,
     practica_id, teoria_id, produccion_id, valoracion_id, recursos_sugeridos, criterios_sugeridos)
  VALUES (v_cont1,
    'Investigamos los animales en quechua',
    'Investigación en casa y creación colectiva de un mural animal.',
    'investigativa', 4, 'basicos', 'bs_0_10', 6,
    false, NULL,
    v_p2, v_t2, v_pr2, v_v2, v_recs, v_cris1);

  -- Secuencia 1.3 — Enfoque: lúdica
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria','Lengua Originaria','Práctica','Jugamos ''¿Quién soy?'': cada niño/a tiene una tarjeta pegada en la espalda con un animal o alimento en quechua. Hacemos preguntas para adivinar: ''¿Allkuchu kanki?'' (¿Eres perro?).','40 min', v_cont1) RETURNING id INTO v_p3;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria','Lengua Originaria','Teoría','Reflexionamos: ¿qué palabras nuevas aprendimos del juego? Repasamos pronunciación y significado. Vemos el video ''Cosecha y alimentación en los Andes''.','40 min', v_cont1) RETURNING id INTO v_t3;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria','Lengua Originaria','Producción','En grupos, armamos rompecabezas de animales y alimentos en quechua. El grupo que termina primero debe decir el nombre en voz alta correctamente.','80 min', v_cont1) RETURNING id INTO v_pr3;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria','Lengua Originaria','Valoración','Cada niño/a dice un animal y un alimento que haya aprendido. Nos aplaudimos. El mural queda expuesto para seguir consultando.','30 min', v_cont1) RETURNING id INTO v_v3;
  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
     requiere_salir_aula, fuera_aula_descripcion,
     practica_id, teoria_id, produccion_id, valoracion_id, recursos_sugeridos, criterios_sugeridos)
  VALUES (v_cont1,
    'Adivinamos y armamos en quechua',
    'Juego de adivinanza y rompecabezas para reforzar vocabulario.',
    'ludica', 4, 'mixto', 'bs_10_30', 6,
    false, NULL,
    v_p3, v_t3, v_pr3, v_v3, v_recs, v_cris1);

  -- ============================================================
  -- CONTENIDO 2: Cuentos y tradición oral en quechua
  -- ============================================================
  INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador) VALUES
    ('Primaria','Lengua Originaria','1°',2,
     'Cuentos de nuestra tierra: narrando en quechua',
     'Los niños y niñas se acercan a la tradición oral quechua mediante la escucha y narración de cuentos cortos, desarrollando la comprensión auditiva, la imaginación y el respeto por la palabra de los mayores.',
     2, 4,'Educación intracultural e intercultural') RETURNING id INTO v_cont2;

  -- Secuencia 2.1 — Enfoque: cultural
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria','Lengua Originaria','Práctica','Invitamos a un abuelo/a o madre de familia a contar un cuento corto en quechua. Escuchamos sentados en círculo, con respeto. El cuento puede ser: ''El zorro y el cóndor''.','40 min', v_cont2) RETURNING id INTO v_p4;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria','Lengua Originaria','Teoría','Comentamos el cuento: ¿quiénes eran los personajes? ¿qué pasó primero? ¿después? ¿cómo terminó? Dibujamos en la pizarra la secuencia: inicio, medio, final.','40 min', v_cont2) RETURNING id INTO v_t4;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria','Lengua Originaria','Producción','En grupos, ilustramos el cuento en un papelógrafo: cada grupo una escena. Luego lo presentamos al curso contando lo que dibujamos en quechua (con ayuda del docente).','80 min', v_cont2) RETURNING id INTO v_pr4;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria','Lengua Originaria','Valoración','El abuelo/a nos cuenta qué le pareció nuestro trabajo. Le damos gracias en quechua: ''Sulpayki, awicha'' (Gracias, abuelo).','30 min', v_cont2) RETURNING id INTO v_v4;
  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
     requiere_salir_aula, fuera_aula_descripcion,
     practica_id, teoria_id, produccion_id, valoracion_id, recursos_sugeridos, criterios_sugeridos)
  VALUES (v_cont2,
    'Escuchamos y dibujamos el cuento',
    'Narración por un sabio comunitario e ilustración colectiva del relato.',
    'cultural', 4, 'basicos', 'bs_0_10', 6,
    false, NULL,
    v_p4, v_t4, v_pr4, v_v4, v_recs, v_cris2);

  -- Secuencia 2.2 — Enfoque: lúdica
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria','Lengua Originaria','Práctica','Escuchamos el audio ''Cuentos del Cóndor y la Pachamama''. Mientras escuchamos, representamos con gestos y movimientos lo que pasa.','40 min', v_cont2) RETURNING id INTO v_p5;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria','Lengua Originaria','Teoría','Identificamos las palabras que entendimos del cuento. El docente las repite y explica. Aprendemos expresiones como ''atuq'' (zorro), ''kuntur'' (cóndor), ''Pachamama''.','40 min', v_cont2) RETURNING id INTO v_t5;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria','Lengua Originaria','Producción','Jugamos a representar el cuento: cada grupo elige un personaje y lo dramatiza en quechua (con ayuda). Usamos disfraces sencillos de papel o tela.','80 min', v_cont2) RETURNING id INTO v_pr5;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria','Lengua Originaria','Valoración','Vemos las dramatizaciones. Comentamos quién hizo bien el personaje. Nos aplaudimos y decimos ''¡Allinmi!'' (¡Muy bien!).','30 min', v_cont2) RETURNING id INTO v_v5;
  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
     requiere_salir_aula, fuera_aula_descripcion,
     practica_id, teoria_id, produccion_id, valoracion_id, recursos_sugeridos, criterios_sugeridos)
  VALUES (v_cont2,
    'Representamos el cuento en quechua',
    'Escucha de audio y dramatización con disfraces sencillos.',
    'ludica', 4, 'mixto', 'bs_10_30', 6,
    false, NULL,
    v_p5, v_t5, v_pr5, v_v5, v_recs, v_cris2);

  -- Secuencia 2.3 — Enfoque: productiva
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria','Lengua Originaria','Práctica','Recordamos los dos cuentos que conocemos en quechua. ¿Qué tienen en común? ¿Qué enseñanzas nos dejan?','40 min', v_cont2) RETURNING id INTO v_p6;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria','Lengua Originaria','Teoría','Reflexionamos: los cuentos enseñan valores. El zorro es astuto pero la Pachamama premia al que respeta. Aprendemos: ''yachay'' (saber), ''allin'' (bueno), ''mana allin'' (malo).','40 min', v_cont2) RETURNING id INTO v_t6;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria','Lengua Originaria','Producción','Creamos un ''libro viajero del cuento'': cada niño/a escribe (dibuja y copia palabras) su escena favorita. Armamos un libro para la biblioteca del aula.','80 min', v_cont2) RETURNING id INTO v_pr6;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria','Lengua Originaria','Valoración','Leemos el libro viajero entre todos. Nos llevamos una fotocopia a casa para leer con la familia. Nos despedimos con ''Tupananchiskama''.','30 min', v_cont2) RETURNING id INTO v_v6;
  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
     requiere_salir_aula, fuera_aula_descripcion,
     practica_id, teoria_id, produccion_id, valoracion_id, recursos_sugeridos, criterios_sugeridos)
  VALUES (v_cont2,
    'Creamos nuestro libro viajero del cuento',
    'Producción escrita colectiva de un libro ilustrado con el cuento aprendido.',
    'productiva', 4, 'basicos', 'bs_10_30', 6,
    false, NULL,
    v_p6, v_t6, v_pr6, v_v6, v_recs, v_cris2);

  -- ============================================================
  -- CONTENIDO 3: Gustos y preferencias en quechua
  -- ============================================================
  INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador) VALUES
    ('Primaria','Lengua Originaria','1°',2,
     'Munani o manam munanichu: expresamos nuestros gustos',
     'Los niños y niñas aprenden a expresar lo que les gusta y lo que no les gusta en quechua, desarrollando la capacidad de diálogo, la empatía y la comunicación asertiva en su lengua originaria.',
     3, 4,'Educación intracultural e intercultural') RETURNING id INTO v_cont3;

  -- Secuencia 3.1 — Enfoque: material_concreto
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria','Lengua Originaria','Práctica','Presentamos dibujos de alimentos, animales, colores y actividades. Señalamos y decimos ''Munani'' (me gusta) o ''Manam munanichu'' (no me gusta). Ejemplo: ''Sara munani'' (me gusta el maíz).','40 min', v_cont3) RETURNING id INTO v_p7;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria','Lengua Originaria','Teoría','Practicamos las estructuras: munani + palabra, manam munanichu + palabra. El docente explica la diferencia. Hacemos repetición en cadena.','40 min', v_cont3) RETURNING id INTO v_t7;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria','Lengua Originaria','Producción','Jugamos con el dado de conversación: lanzamos el dado, vemos la imagen y decimos si nos gusta o no en quechua. Ejemplo: ''Allku munani'' (me gusta el perro).','80 min', v_cont3) RETURNING id INTO v_pr7;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria','Lengua Originaria','Valoración','Compartimos: ¿qué descubrimos? ¿Hay algo que a todos nos gusta? ¿Algo que no le gusta a nadie? Aprendemos a respetar las diferencias.','30 min', v_cont3) RETURNING id INTO v_v7;
  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
     requiere_salir_aula, fuera_aula_descripcion,
     practica_id, teoria_id, produccion_id, valoracion_id, recursos_sugeridos, criterios_sugeridos)
  VALUES (v_cont3,
    'Expresamos lo que nos gusta',
    'Uso de munani/manam munanichu con dados de conversación y tarjetas.',
    'material_concreto', 4, 'basicos', 'bs_0_10', 6,
    false, NULL,
    v_p7, v_t7, v_pr7, v_v7, v_recs, v_cris3);

  -- Secuencia 3.2 — Enfoque: lúdica
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria','Lengua Originaria','Práctica','Jugamos a la ruleta de preferencias: la ruleta tiene imágenes de alimentos, animales y actividades. Al girar, decimos en quechua si nos gusta o no.','40 min', v_cont3) RETURNING id INTO v_p8;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria','Lengua Originaria','Teoría','Reflexionamos: ¿qué diferencia hay entre decir munani y manam munanichu? Practicamos la entonación: una para sí, otra para no.','40 min', v_cont3) RETURNING id INTO v_t8;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria','Lengua Originaria','Producción','Hacemos una encuesta en quechua: en parejas, nos preguntamos ''¿Sara munankichu?'' (¿Te gusta el maíz?) y anotamos las respuestas. Comparamos resultados.','80 min', v_cont3) RETURNING id INTO v_pr8;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria','Lengua Originaria','Valoración','Presentamos los resultados de la encuesta. ¿Cuál fue el alimento más preferido? ¿el menos? Reflexionamos sobre la diversidad de gustos.','30 min', v_cont3) RETURNING id INTO v_v8;
  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
     requiere_salir_aula, fuera_aula_descripcion,
     practica_id, teoria_id, produccion_id, valoracion_id, recursos_sugeridos, criterios_sugeridos)
  VALUES (v_cont3,
    'Encuestamos nuestros gustos',
    'Encuesta entre pares con preguntas en quechua y tabulación de resultados.',
    'ludica', 4, 'basicos', 'bs_0_10', 6,
    false, NULL,
    v_p8, v_t8, v_pr8, v_v8, v_recs, v_cris3);

  -- Secuencia 3.3 — Enfoque: investigativa
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria','Lengua Originaria','Práctica','Preguntamos a nuestra familia: ''¿Ima mikhunatataq munankichu?'' (¿Qué comida te gusta?). Traemos las respuestas y las compartimos en clase.','40 min', v_cont3) RETURNING id INTO v_p9;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria','Lengua Originaria','Teoría','Organizamos las respuestas en un cuadro: ¿qué alimentos prefieren los papás? ¿los abuelos? ¿los niños? Descubrimos que algunos gustos cambian con la edad o la generación.','40 min', v_cont3) RETURNING id INTO v_t9;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria','Lengua Originaria','Producción','Creamos un gráfico de barras sencillo en el pizarrón con los resultados, usando dibujos de alimentos. Escribimos el nombre en quechua debajo.','80 min', v_cont3) RETURNING id INTO v_pr9;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria','Lengua Originaria','Valoración','Interpretamos el gráfico: ¿qué aprendimos de nuestra familia? Comentamos. Nos llevamos el gráfico para compartir en casa.','30 min', v_cont3) RETURNING id INTO v_v9;
  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
     requiere_salir_aula, fuera_aula_descripcion,
     practica_id, teoria_id, produccion_id, valoracion_id, recursos_sugeridos, criterios_sugeridos)
  VALUES (v_cont3,
    'Investigamos los gustos de la familia',
    'Investigación familiar y creación de gráfico de preferencias en quechua.',
    'investigativa', 4, 'basicos', 'bs_0_10', 6,
    false, NULL,
    v_p9, v_t9, v_pr9, v_v9, v_recs, v_cris3);

  -- ============================================================
  -- CONTENIDO 4: La Pachamama y el cuidado de la naturaleza
  -- ============================================================
  INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador) VALUES
    ('Primaria','Lengua Originaria','1°',2,
     'Pachamama: cuidamos nuestra Madre Tierra en quechua',
     'Los niños y niñas expresan en quechua acciones de cuidado y respeto hacia la naturaleza, desarrollando valores de reciprocidad, responsabilidad y amor por la Madre Tierra desde su cosmovisión andina.',
     4, 4,'Educación productiva territorial') RETURNING id INTO v_cont4;

  -- Secuencia 4.1 — Enfoque: cultural
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria','Lengua Originaria','Práctica','Salimos al patio y observamos la tierra, las plantas, el agua. Tocamos la tierra con las manos y decimos ''Pachamama'' (Madre Tierra). El docente cuenta por qué la cuidamos.','40 min', v_cont4) RETURNING id INTO v_p10;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria','Lengua Originaria','Teoría','Aprendemos expresiones: Pachamama (Madre Tierra), yaku (agua), wayta (flor), sach''a (árbol), inti (sol), killa (luna). Reflexionamos: ¿cómo cuidamos la Pachamama?','40 min', v_cont4) RETURNING id INTO v_t10;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria','Lengua Originaria','Producción','Escribimos (o copiamos) una promesa a la Pachamama en quechua: ''Yakuta waqaychasaq'' (Cuidaré el agua). La dibujamos y la ponemos en un mural.','80 min', v_cont4) RETURNING id INTO v_pr10;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria','Lengua Originaria','Valoración','Compartimos nuestras promesas. Hacemos un círculo y decimos juntos: ''Pachamama, kutimuy'' (Madre Tierra, vuelve/renace). Nos despedimos con respeto.','30 min', v_cont4) RETURNING id INTO v_v10;
  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
     requiere_salir_aula, fuera_aula_descripcion,
     practica_id, teoria_id, produccion_id, valoracion_id, recursos_sugeridos, criterios_sugeridos)
  VALUES (v_cont4,
    'Promesas a la Pachamama',
    'Reflexión cultural y producción de promesas de cuidado de la naturaleza.',
    'cultural', 4, 'naturales', 'bs_0_10', 6,
    true, 'Patio escolar para observar y tocar la tierra.',
    v_p10, v_t10, v_pr10, v_v10, v_recs, v_cris4);

  -- Secuencia 4.2 — Enfoque: productiva
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria','Lengua Originaria','Práctica','Recordamos las palabras de la naturaleza. Salimos al patio a observar: ¿qué vemos? ¿plantas, agua, basura?','40 min', v_cont4) RETURNING id INTO v_p11;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria','Lengua Originaria','Teoría','Dialogamos: ¿cómo está nuestra escuela? ¿Hay basura? ¿las plantas están cuidadas? Aprendemos: ''ch''uya'' (limpio), ''qhilli'' (sucio), ''waqaychay'' (cuidar).','40 min', v_cont4) RETURNING id INTO v_t11;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria','Lengua Originaria','Producción','¡Acción! Limpiamos el patio y regamos las plantas mientras decimos en quechua lo que hacemos. ''Ch''uyanchispa waqaychay'' (cuidemos limpiando). Hacemos carteles de cuidado.','80 min', v_cont4) RETURNING id INTO v_pr11;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria','Lengua Originaria','Valoración','Vemos el patio limpio. ¿Cómo nos sentimos? Decimos ''Sulpayki, Pachamama'' (Gracias, Madre Tierra). Nos llevamos el compromiso a casa.','30 min', v_cont4) RETURNING id INTO v_v11;
  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
     requiere_salir_aula, fuera_aula_descripcion,
     practica_id, teoria_id, produccion_id, valoracion_id, recursos_sugeridos, criterios_sugeridos)
  VALUES (v_cont4,
    'Limpiamos y cuidamos nuestra escuela',
    'Acción concreta de limpieza y cuidado con expresiones en quechua.',
    'productiva', 4, 'basicos', 'bs_0_10', 6,
    true, 'Limpieza del patio escolar y regado de plantas.',
    v_p11, v_t11, v_pr11, v_v11, v_recs, v_cris4);

  -- Secuencia 4.3 — Enfoque: lúdica
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria','Lengua Originaria','Práctica','Cantamos una canción de la Pachamama en quechua. Movemos el cuerpo como los árboles con el viento, como el agua corriendo.','40 min', v_cont4) RETURNING id INTO v_p12;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria','Lengua Originaria','Teoría','Reflexionamos sobre la canción: ¿qué nos enseña? La Pachamama nos da alimentos, agua, vida. Nosotros le damos cuidado y respeto (reciprocidad).','40 min', v_cont4) RETURNING id INTO v_t12;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria','Lengua Originaria','Producción','Jugamos ''La Pachamama nos regala'': en círculo, cada niño/a dice algo que la tierra nos da, en quechua: ''Inti'' (sol), ''yaku'' (agua), ''sara'' (maíz). El que repite pierde.','80 min', v_cont4) RETURNING id INTO v_pr12;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria','Lengua Originaria','Valoración','Cerramos el trimestre con un ''pachamanca simbólico'': compartimos lo que trajimos y damos gracias en quechua. Nos abrazamos como comunidad.','30 min', v_cont4) RETURNING id INTO v_v12;
  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
     requiere_salir_aula, fuera_aula_descripcion,
     practica_id, teoria_id, produccion_id, valoracion_id, recursos_sugeridos, criterios_sugeridos)
  VALUES (v_cont4,
    'Cantamos y jugamos con la Pachamama',
    'Canción, juego de repetición y cierre comunitario del trimestre.',
    'ludica', 4, 'naturales', 'bs_0_10', 6,
    false, NULL,
    v_p12, v_t12, v_pr12, v_v12, v_recs, v_cris4);

END $seed$;
