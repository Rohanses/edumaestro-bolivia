-- CATÁLOGO: Lengua Originaria (Quechua) · Primaria · 1° · Trimestre 1 — 4 contenidos × 3 secuencias
-- Lengua: Quechua | Área de enseñanza de lengua originaria

DO $seed$
DECLARE
  v_obj1 uuid; v_obj2 uuid; v_obj3 uuid; v_obj4 uuid;
  v_cri_ser1 uuid; v_cri_sab1 uuid; v_cri_hac1 uuid;
  v_cri_ser2 uuid; v_cri_sab2 uuid; v_cri_hac2 uuid;
  v_cri_ser3 uuid; v_cri_sab3 uuid; v_cri_hac3 uuid;
  v_cri_ser4 uuid; v_cri_sab4 uuid; v_cri_hac4 uuid;
  v_rec1 uuid; v_rec2 uuid; v_rec3 uuid; v_rec4 uuid; v_rec5 uuid; v_rec6 uuid; v_rec7 uuid; v_rec8 uuid;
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
                AND grado = '1°' AND trimestre = 1) THEN
    RAISE EXCEPTION 'Lengua Originaria · Primaria 1° · T1 ya está cargado; no se vuelve a sembrar.';
  END IF;
  -- ============================================================
  -- OBJETIVOS HOLÍSTICOS
  -- ============================================================
  INSERT INTO public.cat_objetivos_aprendizaje (nivel, area, grado, trimestre, num_pdc, texto, variante, ejes) VALUES
    ('Primaria','Lengua Originaria','1°',1,1,
     'Desarrollamos habilidades comunicativas básicas en lengua quechua a través de saludos, vocabulario familiar y expresiones cotidianas, fortaleciendo la identidad cultural y el respeto por la diversidad lingüística de nuestra comunidad boliviana.',
     1, ARRAY['Educación intracultural e intercultural']) RETURNING id INTO v_obj1;
  INSERT INTO public.cat_objetivos_aprendizaje (nivel, area, grado, trimestre, num_pdc, texto, variante, ejes) VALUES
    ('Primaria','Lengua Originaria','1°',1,2,
     'Fortalecemos el conocimiento de la lengua originaria mediante la identificación de vocabulario referido a la familia, el cuerpo humano y la naturaleza, valorando los saberes ancestrales y promoviendo la comunicación respetuosa en nuestro entorno comunitario.',
     2, ARRAY['Educación intracultural e intercultural']) RETURNING id INTO v_obj2;
  INSERT INTO public.cat_objetivos_aprendizaje (nivel, area, grado, trimestre, num_pdc, texto, variante, ejes) VALUES
    ('Primaria','Lengua Originaria','1°',1,3,
     'Construimos capacidades de conteo y expresión numérica en quechua, relacionando los números con elementos del entorno natural y cultural, desarrollando actitudes de cooperación y reciprocidad en las actividades cotidianas.',
     3, ARRAY['Educación productiva territorial']) RETURNING id INTO v_obj3;
  INSERT INTO public.cat_objetivos_aprendizaje (nivel, area, grado, trimestre, num_pdc, texto, variante, ejes) VALUES
    ('Primaria','Lengua Originaria','1°',1,NULL,
     'Recuperamos la tradición oral quechua a través de canciones, adivinanzas y relatos cortos, promoviendo la escucha activa, la memoria colectiva y el orgullo por nuestra herencia lingüística y cultural.',
     1, ARRAY['Educación intracultural e intercultural']) RETURNING id INTO v_obj4;

  -- ============================================================
  -- CRITERIOS DE EVALUACIÓN
  -- ============================================================
  -- Criterios para Contenido 1 (Saludos y cortesía)
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Lengua Originaria','SER','Demuestra respeto y valoración al utilizar saludos y expresiones de cortesía en quechua con sus compañeros y familiares.','actitudinal') RETURNING id INTO v_cri_ser1;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Lengua Originaria','SABER','Identifica y nombra correctamente los saludos básicos en quechua: Allillanchu, Allin p''unchay, Tupananchiskama, y su significado en castellano.','conceptual') RETURNING id INTO v_cri_sab1;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Lengua Originaria','HACER','Utiliza los saludos en quechua en contextos comunicativos reales: llegada a clase, encuentro con familiares y despedida.','procedimental') RETURNING id INTO v_cri_hac1;
  -- Criterios para Contenido 2 (Familia, cuerpo, naturaleza)
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Lengua Originaria','SER','Valora los lazos familiares y comunitarios expresando en quechua los nombres de los miembros de su familia con cariño y respeto.','actitudinal') RETURNING id INTO v_cri_ser2;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Lengua Originaria','SABER','Reconoce y relaciona vocabulario quechua referido a la familia (mama, tata, wawa), partes del cuerpo (uma, maki, ñawi) y elementos naturales (yaku, inti, killa).','conceptual') RETURNING id INTO v_cri_sab2;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Lengua Originaria','HACER','Pronuncia y señala correctamente las palabras aprendidas, asociándolas con imágenes, objetos reales y partes de su cuerpo.','procedimental') RETURNING id INTO v_cri_hac2;
  -- Criterios para Contenido 3 (Números)
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Lengua Originaria','SER','Participa con entusiasmo y respeto en las actividades de conteo, colaborando con sus compañeros y valorando el esfuerzo colectivo.','actitudinal') RETURNING id INTO v_cri_ser3;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Lengua Originaria','SABER','Identifica los números del 1 al 10 en quechua (huk, iskay, kimsa, tawa, pichqa, suqta, qanchis, pusaq, isqun, chunka) y los asocia con cantidades.','conceptual') RETURNING id INTO v_cri_sab3;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Lengua Originaria','HACER','Cuenta elementos del entorno (semillas, piedritas, hojas) utilizando los números en quechua de forma correcta y secuencial.','procedimental') RETURNING id INTO v_cri_hac3;
  -- Criterios para Contenido 4
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Lengua Originaria','SER','Disfruta y valora la tradición oral quechua, escuchando con atención las adivinanzas y canciones que comparten los mayores de la comunidad.','actitudinal') RETURNING id INTO v_cri_ser4;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Lengua Originaria','SABER','Reconoce el mensaje de adivinanzas y canciones sencillas en quechua, identificando la respuesta y las palabras clave que la anuncian.','conceptual') RETURNING id INTO v_cri_sab4;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Lengua Originaria','HACER','Recita de memoria y canta en quechua adivinanzas y canciones cortas, acompañándolas con gestos, movimiento o dibujos.','procedimental') RETURNING id INTO v_cri_hac4;

  -- ============================================================
  -- RECURSOS DIDÁCTICOS
  -- ============================================================
  INSERT INTO public.cat_recursos_didacticos (area, nivel, tipo, titulo, descripcion, autor, anio) VALUES
    ('Lengua Originaria','Primaria','texto','Cartilla de Saludos en Quechua','Cartilla ilustrada con los saludos básicos en quechua y su pronunciación, con dibujos alusivos para niños de primer grado.','Ministerio de Educación - IBCE',2024) RETURNING id INTO v_rec1;
  INSERT INTO public.cat_recursos_didacticos (area, nivel, tipo, titulo, descripcion, autor, anio) VALUES
    ('Lengua Originaria','Primaria','video','Canción "Allillanchu wawas"','Video musical con animación de niños saludándose en quechua, ideal para iniciar la clase con movimiento y canto.','PROEIB-Andes',2023) RETURNING id INTO v_rec2;
  INSERT INTO public.cat_recursos_didacticos (area, nivel, tipo, titulo, descripcion, autor, anio) VALUES
    ('Lengua Originaria','Primaria','material','Láminas de vocabulario quechua','Láminas plastificadas con imágenes y palabras en quechua sobre familia, cuerpo humano y naturaleza.','CEPILAR',2024) RETURNING id INTO v_rec3;
  INSERT INTO public.cat_recursos_didacticos (area, nivel, tipo, titulo, descripcion, autor, anio) VALUES
    ('Lengua Originaria','Primaria','juego','Cartas de memoria quechua','Juego de memoria con pares de tarjetas: imagen y palabra en quechua para asociar vocabulario visualmente.','Elaboración propia',2025) RETURNING id INTO v_rec4;
  INSERT INTO public.cat_recursos_didacticos (area, nivel, tipo, titulo, descripcion, autor, anio) VALUES
    ('Lengua Originaria','Primaria','recurso_natural','Semillas y piedritas del entorno','Material concreto recolectado del entorno escolar para actividades de conteo y agrupación en quechua.','Recurso del entorno',2025) RETURNING id INTO v_rec5;
  INSERT INTO public.cat_recursos_didacticos (area, nivel, tipo, titulo, descripcion, autor, anio) VALUES
    ('Lengua Originaria','Primaria','digital','Audio "Adivinanzas en Quechua para niños"','Grabación con adivinanzas cortas y sencillas en quechua tradicional, con pausas para que los niños respondan.','Comunidad educativa Ayllu',2024) RETURNING id INTO v_rec6;
  INSERT INTO public.cat_recursos_didacticos (area, nivel, tipo, titulo, descripcion, autor, anio) VALUES
    ('Lengua Originaria','Primaria','texto','Cuadernillo de escritura quechua - nivel inicial','Cuadernillo con ejercicios de trazado de letras y palabras sencillas en quechua.','Educación Intercultural Bilingüe',2024) RETURNING id INTO v_rec7;
  INSERT INTO public.cat_recursos_didacticos (area, nivel, tipo, titulo, descripcion, autor, anio) VALUES
    ('Lengua Originaria','Primaria','digital','Tarjetas digitales interactivas - Quechua 1°','Presentación digital con tarjetas audiovisuales de vocabulario en quechua con sonido y animación.','EduMaestro',2025) RETURNING id INTO v_rec8;

  v_recs := ARRAY[v_rec1, v_rec2, v_rec3, v_rec4, v_rec5, v_rec6, v_rec7, v_rec8];
  v_cris1 := ARRAY[v_cri_ser1, v_cri_sab1, v_cri_hac1];
  v_cris2 := ARRAY[v_cri_ser2, v_cri_sab2, v_cri_hac2];
  v_cris3 := ARRAY[v_cri_ser3, v_cri_sab3, v_cri_hac3];
  v_cris4 := ARRAY[v_cri_ser4, v_cri_sab4, v_cri_hac4];

  -- ============================================================
  -- CONTENIDO 1: Saludos y cortesía en quechua
  -- ============================================================
  INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador) VALUES
    ('Primaria','Lengua Originaria','1°',1,
     'Allillanchu: saludos y cortesía en quechua',
     'Los niños y niñas aprenden los saludos y expresiones básicas de cortesía en lengua quechua, practicándolos en situaciones comunicativas cotidianas y valorando la importancia del saludo como muestra de respeto en la cultura andina.',
     1, 4,'Educación intracultural e intercultural') RETURNING id INTO v_cont1;

  -- Secuencia 1.1 — Enfoque: lúdica
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria','Lengua Originaria','Práctica','Iniciamos la clase formando un círculo. Cantamos juntos la canción ''Allillanchu wawas'' mientras nos saludamos con las manos, como lo hacen los mayores en la comunidad. Cada niño/a dice ''Allillanchu'' al compañero de al lado.','40 min', v_cont1) RETURNING id INTO v_p1;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria','Lengua Originaria','Teoría','Reflexionamos sobre el significado de cada saludo: Allillanchu (¿Cómo estás?), Allin p''unchay (Buen día), Tupananchiskama (Hasta nuestro encuentro). Observamos las láminas y repetimos en coro.','40 min', v_cont1) RETURNING id INTO v_t1;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria','Lengua Originaria','Producción','Jugamos al ''teléfono quechua'': en filas, el primero susurra un saludo al siguiente hasta que el último lo dice en voz alta. Luego cada niño/a crea su tarjeta de saludo para regalar a su familia.','80 min', v_cont1) RETURNING id INTO v_pr1;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria','Lengua Originaria','Valoración','Recordamos qué saludos aprendimos. Nos evaluamos con aplausos: decimos Allillanchu al compañero y nos damos la mano. El/la docente anota quién necesita más práctica.','30 min', v_cont1) RETURNING id INTO v_v1;
  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
     requiere_salir_aula, fuera_aula_descripcion,
     practica_id, teoria_id, produccion_id, valoracion_id, recursos_sugeridos, criterios_sugeridos)
  VALUES (v_cont1,
    'Cantamos y saludamos en quechua',
    'Aprendizaje de saludos mediante canción, movimiento y juego cooperativo.',
    'ludica', 4, 'basicos', 'bs_0_10', 3,
    false, NULL,
    v_p1, v_t1, v_pr1, v_v1, v_recs, v_cris1);

  -- Secuencia 1.2 — Enfoque: cultural
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria','Lengua Originaria','Práctica','Invitamos a un abuelo/a de la comunidad que hable quechua. Nos saluda y nos enseña cómo se saluda en la comunidad: con respeto, mirando a los ojos, dando la mano o haciendo una pequeña reverencia. Practicamos con él/ella.','40 min', v_cont1) RETURNING id INTO v_p2;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria','Lengua Originaria','Teoría','Dialogamos con el invitado sobre por qué es importante saludar en la cultura quechua. El abuelo/a explica que el saludo es muestra de respeto a la Pachamama y a las personas. Apuntamos las nuevas palabras que aprendamos.','40 min', v_cont1) RETURNING id INTO v_t2;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria','Lengua Originaria','Producción','En grupos, preparamos una pequeña dramatización: ''La llegada a la escuela'', donde cada niño/a saluda en quechua al llegar. También escribimos en cartulina el saludo favorito para decorar el aula.','80 min', v_cont1) RETURNING id INTO v_pr2;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria','Lengua Originaria','Valoración','Compartimos nuestras dramatizaciones. El abuelo/a nos dice qué le pareció. Nos abrazamos diciendo ''Tupananchiskama'' y nos despedimos con cariño.','30 min', v_cont1) RETURNING id INTO v_v2;
  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
     requiere_salir_aula, fuera_aula_descripcion,
     practica_id, teoria_id, produccion_id, valoracion_id, recursos_sugeridos, criterios_sugeridos)
  VALUES (v_cont1,
    'El saludo de nuestros abuelos',
    'Los niños aprenden el valor cultural del saludo quechua con un sabio de la comunidad.',
    'cultural', 4, 'basicos', 'bs_0_10', 3,
    false, NULL,
    v_p2, v_t2, v_pr2, v_v2, v_recs, v_cris1);

  -- Secuencia 1.3 — Enfoque: productiva
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria','Lengua Originaria','Práctica','Salimos al patio y practicamos saludarnos en quechua al encontrarnos. Simulamos situaciones: llegamos al mercado, encontramos a la mamá, nos despedimos para ir a casa. Usamos gestos y expresiones faciales.','40 min', v_cont1) RETURNING id INTO v_p3;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria','Lengua Originaria','Teoría','Regresamos al aula y dibujamos en nuestro cuaderno las situaciones que representamos. Escribimos los saludos en quechua junto al dibujo. Repasamos la pronunciación entre todos.','40 min', v_cont1) RETURNING id INTO v_t3;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria','Lengua Originaria','Producción','Creamos un ''Rincón del Saludo'' en el aula: un cartel grande con todos los saludos en quechua e ilustraciones hechas por nosotros. Cada niño/a elige su saludo favorito y lo explica a la clase.','80 min', v_cont1) RETURNING id INTO v_pr3;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria','Lengua Originaria','Valoración','Visitamos el rincón del saludo y cada niño/a dice qué aprendió. Nos ponemos de acuerdo para usar los saludos cada mañana al entrar a clase. Nos despedimos con ''Allillanchu'' y una sonrisa.','30 min', v_cont1) RETURNING id INTO v_v3;
  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
     requiere_salir_aula, fuera_aula_descripcion,
     practica_id, teoria_id, produccion_id, valoracion_id, recursos_sugeridos, criterios_sugeridos)
  VALUES (v_cont1,
    'Creamos nuestro rincón del saludo',
    'Producción de un mural colectivo con saludos en quechua para uso diario.',
    'productiva', 4, 'basicos', 'bs_10_30', 3,
    false, NULL,
    v_p3, v_t3, v_pr3, v_v3, v_recs, v_cris1);

  -- ============================================================
  -- CONTENIDO 2: Mi familia y mi cuerpo en quechua
  -- ============================================================
  INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador) VALUES
    ('Primaria','Lengua Originaria','1°',1,
     'Mi familia y mi cuerpo: palabras quechua para conocernos',
     'Los niños y niñas identifican y nombran en quechua los miembros de su familia, las partes de su cuerpo y algunos elementos de la naturaleza cercana, desarrollando vocabulario básico y fortaleciendo su identidad.',
     2, 4,'Educación intracultural e intercultural') RETURNING id INTO v_cont2;

  -- Secuencia 2.1 — Enfoque: material_concreto
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria','Lengua Originaria','Práctica','Traemos de casa fotografías o dibujos de nuestra familia. En círculo, mostramos nuestra foto y decimos ''kaymi familiay'' (esta es mi familia). Luego señalamos las partes de nuestro cuerpo en un muñeco de trapo.','40 min', v_cont2) RETURNING id INTO v_p4;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria','Lengua Originaria','Teoría','Con las láminas de vocabulario, aprendemos: mama (madre), tata (padre), wawa (hermano/a bebé), hatun (grande), uchuy (chico). Para el cuerpo: uma (cabeza), maki (mano), ñawi (ojo), chaki (pie). Repetimos en coro señalando cada parte.','40 min', v_cont2) RETURNING id INTO v_t4;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria','Lengua Originaria','Producción','Jugamos a ''Simón dice en quechua'': el/la docente dice ''maki hatarichiy'' (levanten las manos), ''ñawita uchuy'' (cierren los ojos). Luego armamos rompecabezas de familia-cuerpo con palabras en quechua.','80 min', v_cont2) RETURNING id INTO v_pr4;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria','Lengua Originaria','Valoración','Cada niño/a dice una palabra quechua que haya aprendido y señala la parte del cuerpo o persona. Nos felicitamos con ''Allinmi'' (muy bien). Guardamos nuestros trabajos en la carpeta.','30 min', v_cont2) RETURNING id INTO v_v4;
  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
     requiere_salir_aula, fuera_aula_descripcion,
     practica_id, teoria_id, produccion_id, valoracion_id, recursos_sugeridos, criterios_sugeridos)
  VALUES (v_cont2,
    'Señalamos y nombramos en quechua',
    'Identificación de familia y cuerpo mediante láminas, fotos y juego de órdenes.',
    'material_concreto', 4, 'basicos', 'bs_0_10', 3,
    false, NULL,
    v_p4, v_t4, v_pr4, v_v4, v_recs, v_cris2);

  -- Secuencia 2.2 — Enfoque: investigativa
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria','Lengua Originaria','Práctica','Preguntamos en casa: ¿cómo se dice ''hermano'', ''tío'', ''abuelo'' en quechua? Cada niño/a trae la información. Compartimos en clase y anotamos en el pizarrón lo que descubrimos.','40 min', v_cont2) RETURNING id INTO v_p5;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria','Lengua Originaria','Teoría','Comparamos lo que trajimos. El/la docente organiza el vocabulario en un cuadro: wawqi (hermano varón), pana (hermana), awicha (abuelo/a), kaka/ipa (tío/tía). Vemos que hay palabras que ya no se usan mucho y otras que sí.','40 min', v_cont2) RETURNING id INTO v_t5;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria','Lengua Originaria','Producción','Cada niño/a dibuja su árbol familiar y escribe (o intenta) los nombres en quechua de cada miembro. Comentamos: ¿quién se parece a quién? ¿por qué es importante la familia?','80 min', v_cont2) RETURNING id INTO v_pr5;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria','Lengua Originaria','Valoración','Exponemos nuestros árboles en la pared. Caminamos en silencio mirando el trabajo de los demás y ponemos una estrella de papel al que más nos gustó. Decimos ''Aylluymi'' (es mi comunidad).','30 min', v_cont2) RETURNING id INTO v_v5;
  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
     requiere_salir_aula, fuera_aula_descripcion,
     practica_id, teoria_id, produccion_id, valoracion_id, recursos_sugeridos, criterios_sugeridos)
  VALUES (v_cont2,
    'Investigamos nuestra familia en quechua',
    'Los niños investigan vocabulario familiar en casa y construyen su árbol genealógico.',
    'investigativa', 4, 'basicos', 'bs_0_10', 3,
    false, NULL,
    v_p5, v_t5, v_pr5, v_v5, v_recs, v_cris2);

  -- Secuencia 2.3 — Enfoque: lúdica
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria','Lengua Originaria','Práctica','Jugamos ''Simón dice en quechua'': ''uma tocariy'' (toquen la cabeza), ''chaki sarunchiy'' (pisoteen con el pie), ''maki maq''yan'' (golpeen con la mano). Hacemos movimientos corporales mientras repetimos.','40 min', v_cont2) RETURNING id INTO v_p6;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria','Lengua Originaria','Teoría','Vemos las tarjetas de memoria (imagen-palabra) y las describimos. El/la docente presenta una tarjeta y los niños/as gritan la palabra en quechua. Reforzamos las más difíciles.','40 min', v_cont2) RETURNING id INTO v_t6;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria','Lengua Originaria','Producción','Jugamos con las cartas de memoria en grupos: buscamos los pares. Cuando encontramos un par, decimos la palabra en voz alta. Ganamos puntos para el equipo. También cantamos una canción del cuerpo en quechua.','80 min', v_cont2) RETURNING id INTO v_pr6;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria','Lengua Originaria','Valoración','Evaluamos nuestro aprendizaje: ¿qué palabra nueva aprendimos? ¿cuál nos costó más? Cada niño/a se lleva a casa una tarjeta para enseñar a su familia.','30 min', v_cont2) RETURNING id INTO v_v6;
  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
     requiere_salir_aula, fuera_aula_descripcion,
     practica_id, teoria_id, produccion_id, valoracion_id, recursos_sugeridos, criterios_sugeridos)
  VALUES (v_cont2,
    'Jugamos con el cuerpo y la memoria',
    'Actividades lúdicas con cartas de memoria y juego de órdenes corporales en quechua.',
    'ludica', 4, 'basicos', 'bs_0_10', 3,
    false, NULL,
    v_p6, v_t6, v_pr6, v_v6, v_recs, v_cris2);

  -- ============================================================
  -- CONTENIDO 3: Los números en quechua (1-10)
  -- ============================================================
  INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador) VALUES
    ('Primaria','Lengua Originaria','1°',1,
     'Huk, iskay, kimsa: contamos en quechua',
     'Los niños y niñas aprenden a contar del 1 al 10 en quechua, asociando los números con elementos del entorno natural y cotidiano, desarrollando habilidades lógico-matemáticas desde su cultura.',
     3, 4,'Educación productiva territorial') RETURNING id INTO v_cont3;

  -- Secuencia 3.1 — Enfoque: material_concreto
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria','Lengua Originaria','Práctica','Salimos al patio y recolectamos semillas, piedritas y hojitas. De vuelta en aula, cada niño/a cuenta cuántas cosas juntó: ''huk'' (1), ''iskay'' (2), ''kimsa'' (3). Vamos repitiendo en cadena.','40 min', v_cont3) RETURNING id INTO v_p7;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria','Lengua Originaria','Teoría','Presentamos un cartel grande con los números del 1 al 10 en quechua, cada uno con su dibujo representativo: 1 sol, 2 ojos, 3 chakana (cruz andina). Leemos juntos señalando.','40 min', v_cont3) RETURNING id INTO v_t7;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria','Lengua Originaria','Producción','Jugamos al ''mercado quechua'': con nuestras semillas como monedas, compramos y vendemos. El vendedor dice el precio en quechua: ''¡Kimsam!'' (son tres). Hacemos trueque entre compañeros/as.','80 min', v_cont3) RETURNING id INTO v_pr7;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria','Lengua Originaria','Valoración','Guardamos nuestras semillas en sobres etiquetados con el número en quechua. Repasamos todos juntos del 1 al 10. Nos aplaudimos por el logro.','30 min', v_cont3) RETURNING id INTO v_v7;
  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
     requiere_salir_aula, fuera_aula_descripcion,
     practica_id, teoria_id, produccion_id, valoracion_id, recursos_sugeridos, criterios_sugeridos)
  VALUES (v_cont3,
    'Contamos con semillas y piedritas',
    'Aprendizaje numérico manipulando material concreto del entorno y juego de mercado.',
    'material_concreto', 4, 'naturales', 'bs_0_10', 3,
    true, 'Salida al patio escolar para recolección de semillas y piedritas.',
    v_p7, v_t7, v_pr7, v_v7, v_recs, v_cris3);

  -- Secuencia 3.2 — Enfoque: cultural
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria','Lengua Originaria','Práctica','Observamos el calendario agrícola andino. Contamos juntos las fiestas importantes: ¿cuántas lunas tiene el año? ¿cuántas estaciones reconocían nuestros abuelos?','40 min', v_cont3) RETURNING id INTO v_p8;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria','Lengua Originaria','Teoría','Aprendemos que los números tienen un significado especial en la cultura andina: ''iskay'' (dos) representa la dualidad (chacha-warmi, día-noche), ''kimsa'' (tres) la Pachamama, ''tawa'' (cuatro) los puntos cardinales. Dialogamos sobre ello.','40 min', v_cont3) RETURNING id INTO v_t8;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria','Lengua Originaria','Producción','En grupos, creamos un collage con el número en quechua y su significado cultural. Por ejemplo: ''iskay'' con un dibujo de la pareja, ''kimsa'' con la chacra.','80 min', v_cont3) RETURNING id INTO v_pr8;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria','Lengua Originaria','Valoración','Exponemos nuestros collages. El/la docente explica que aprender los números en nuestra lengua es mantener viva la cultura. Nos llevamos el trabajo a casa para compartir con la familia.','30 min', v_cont3) RETURNING id INTO v_v8;
  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
     requiere_salir_aula, fuera_aula_descripcion,
     practica_id, teoria_id, produccion_id, valoracion_id, recursos_sugeridos, criterios_sugeridos)
  VALUES (v_cont3,
    'Los números con sentido cultural',
    'Exploración del significado simbólico de los números en la cosmovisión andina.',
    'cultural', 4, 'basicos', 'bs_0_10', 3,
    false, NULL,
    v_p8, v_t8, v_pr8, v_v8, v_recs, v_cris3);

  -- Secuencia 3.3 — Enfoque: lúdica
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria','Lengua Originaria','Práctica','Jugamos a ''la rayuela numérica en quechua'': dibujamos en el piso casillas con los números del 1 al 10 en quechua. Saltamos diciendo el número en voz alta.','40 min', v_cont3) RETURNING id INTO v_p9;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria','Lengua Originaria','Teoría','Cantamos la canción de los números en quechua: ''Huk, iskay, kimsa, tawa...'' con palmas y movimientos. Repetimos hasta memorizar.','40 min', v_cont3) RETURNING id INTO v_t9;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria','Lengua Originaria','Producción','Jugamos ''Bingo quechua'': cada niño/a tiene un cartón con dibujos. El/la docente saca un número y dice en quechua. Quien tiene la cantidad lo marca. Gritamos ''¡chayan!'' (¡llegó!).','80 min', v_cont3) RETURNING id INTO v_pr9;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria','Lengua Originaria','Valoración','Revisamos qué aprendimos: ¿hasta qué número contamos en quechua? ¿fue fácil o difícil? Nos despedimos saltando la rayuela una última vez y diciendo los números.','30 min', v_cont3) RETURNING id INTO v_v9;
  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
     requiere_salir_aula, fuera_aula_descripcion,
     practica_id, teoria_id, produccion_id, valoracion_id, recursos_sugeridos, criterios_sugeridos)
  VALUES (v_cont3,
    'Saltamos y cantamos los números',
    'Juegos de movimiento y bingo para reforzar los números en quechua.',
    'ludica', 4, 'basicos', 'bs_0_10', 3,
    true, 'Patio escolar para dibujar la rayuela numérica.',
    v_p9, v_t9, v_pr9, v_v9, v_recs, v_cris3);

  -- ============================================================
  -- CONTENIDO 4: Adivinanzas y canciones en quechua
  -- ============================================================
  INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador) VALUES
    ('Primaria','Lengua Originaria','1°',1,
     'Adivinanzas y canciones: la voz de nuestros abuelos',
     'Los niños y niñas se acercan a la tradición oral quechua a través de adivinanzas sencillas y canciones tradicionales, desarrollando la escucha comprensiva, la memoria y el disfrute de la lengua.',
     4, 4,'Educación intracultural e intercultural') RETURNING id INTO v_cont4;

  -- Secuencia 4.1 — Enfoque: cultural
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria','Lengua Originaria','Práctica','Escuchamos la grabación ''Adivinanzas en Quechua para niños''. El/la docente pausa después de cada adivinanza para que intentemos adivinar. Repetimos el texto tratando de entender.','40 min', v_cont4) RETURNING id INTO v_p10;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria','Lengua Originaria','Teoría','Leemos (el docente lee) dos adivinanzas cortas con apoyo visual: ''Yakupi puriq, kallpanchaq, mana chakiyuq'' (el viento). Comentamos las respuestas y entendemos el significado.','40 min', v_cont4) RETURNING id INTO v_t10;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria','Lengua Originaria','Producción','Cada niño/a elige su adivinanza favorita, la dibuja y la aprende de memoria para compartir en clase. También podemos inventar una adivinanza sencilla entre todos.','80 min', v_cont4) RETURNING id INTO v_pr10;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria','Lengua Originaria','Valoración','Cada quien presenta su adivinanza dibujada y la dice en voz alta. Los compañeros/as aplauden. Guardamos los dibujos en nuestro portafolio de lengua originaria.','30 min', v_cont4) RETURNING id INTO v_v10;
  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
     requiere_salir_aula, fuera_aula_descripcion,
     practica_id, teoria_id, produccion_id, valoracion_id, recursos_sugeridos, criterios_sugeridos)
  VALUES (v_cont4,
    'Adivinamos con la voz de los abuelos',
    'Escucha y producción de adivinanzas sencillas en quechua con apoyo visual.',
    'cultural', 4, 'tecnologicos', 'bs_0_10', 3,
    false, NULL,
    v_p10, v_t10, v_pr10, v_v10, v_recs, v_cris4);

  -- Secuencia 4.2 — Enfoque: lúdica
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria','Lengua Originaria','Práctica','Aprendemos una canción tradicional corta en quechua: ''Inti warmi'' (mujer sol) o ''Akuy ch''aki''. Movemos el cuerpo al ritmo. Repetimos varias veces hasta memorizar.','40 min', v_cont4) RETURNING id INTO v_p11;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria','Lengua Originaria','Teoría','Comentamos qué dice la canción. El/la docente traduce y explica el significado. Aprendemos el mensaje: respetar la naturaleza, el sol, la tierra.','40 min', v_cont4) RETURNING id INTO v_t11;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria','Lengua Originaria','Producción','Ensayamos la canción en grupos. Cada grupo le agrega movimientos o gestos. Luego presentamos al resto de la clase. También decoramos un sol de cartulina para acompañar el canto.','80 min', v_cont4) RETURNING id INTO v_pr11;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria','Lengua Originaria','Valoración','Cantamos todos juntos la canción completa. Comentamos qué fue lo que más nos gustó. Nos damos un aplauso colectivo y nos despedimos cantando ''Tupananchiskama''.','30 min', v_cont4) RETURNING id INTO v_v11;
  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
     requiere_salir_aula, fuera_aula_descripcion,
     practica_id, teoria_id, produccion_id, valoracion_id, recursos_sugeridos, criterios_sugeridos)
  VALUES (v_cont4,
    'Cantamos como nuestros abuelos',
    'Memorización y dramatización de una canción tradicional en quechua.',
    'ludica', 4, 'basicos', 'bs_0_10', 3,
    false, NULL,
    v_p11, v_t11, v_pr11, v_v11, v_recs, v_cris4);

  -- Secuencia 4.3 — Enfoque: productiva
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria','Lengua Originaria','Práctica','Recordamos las adivinanzas y canciones que aprendimos en todo el trimestre. ¿Cuáles recordamos mejor? ¿Por qué algunas se nos olvidan?','40 min', v_cont4) RETURNING id INTO v_p12;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria','Lengua Originaria','Teoría','Reflexionamos: ¿para qué sirven las adivinanzas y canciones en nuestra cultura? El/la docente explica que son formas de enseñar a los niños sobre la naturaleza y los valores.','40 min', v_cont4) RETURNING id INTO v_t12;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria','Lengua Originaria','Producción','Preparamos un pequeño ''festival del saber oral'': organizamos un escenario con los dibujos, elegimos quién canta y quién dice la adivinanza. Invitamos a padres/madres si es posible.','80 min', v_cont4) RETURNING id INTO v_pr12;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria','Lengua Originaria','Valoración','Realizamos el festival. Al final, cada niño/a dice una palabra en quechua que haya aprendido. Nos llevamos el diploma ''¡Allin yachakuq!'' (¡buen estudiante!).','30 min', v_cont4) RETURNING id INTO v_v12;
  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
     requiere_salir_aula, fuera_aula_descripcion,
     practica_id, teoria_id, produccion_id, valoracion_id, recursos_sugeridos, criterios_sugeridos)
  VALUES (v_cont4,
    'Nuestro festival del saber oral',
    'Preparación y ejecución de un festival comunitario con lo aprendido.',
    'productiva', 4, 'basicos', 'bs_10_30', 3,
    false, NULL,
    v_p12, v_t12, v_pr12, v_v12, v_recs, v_cris4);

END $seed$;
