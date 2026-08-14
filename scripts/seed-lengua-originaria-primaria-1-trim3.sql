-- CATÁLOGO: Lengua Originaria (Quechua) · Primaria · 1° · Trimestre 3 — 4 contenidos × 3 secuencias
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
                AND grado = '1°' AND trimestre = 3) THEN
    RAISE EXCEPTION 'Lengua Originaria · Primaria 1° · T3 ya está cargado; no se vuelve a sembrar.';
  END IF;
  -- ============================================================
  -- OBJETIVOS HOLÍSTICOS
  -- ============================================================
  INSERT INTO public.cat_objetivos_aprendizaje (nivel, area, grado, trimestre, num_pdc, texto, variante, ejes) VALUES
    ('Primaria','Lengua Originaria','1°',3,1,
     'Consolidamos el aprendizaje de la lengua quechua mediante la escritura de palabras y frases sencillas, fortaleciendo la relación entre la oralidad y la escritura en contextos significativos de la vida comunitaria.',
     1, ARRAY['Educación intracultural e intercultural']) RETURNING id INTO v_obj1;
  INSERT INTO public.cat_objetivos_aprendizaje (nivel, area, grado, trimestre, num_pdc, texto, variante, ejes) VALUES
    ('Primaria','Lengua Originaria','1°',3,2,
     'Fortalecemos la competencia comunicativa en quechua mediante diálogos cotidianos, canciones y juegos lingüísticos, promoviendo la confianza y seguridad al expresarse en la lengua originaria.',
     2, ARRAY['Educación intracultural e intercultural']) RETURNING id INTO v_obj2;
  INSERT INTO public.cat_objetivos_aprendizaje (nivel, area, grado, trimestre, num_pdc, texto, variante, ejes) VALUES
    ('Primaria','Lengua Originaria','1°',3,3,
     'Recuperamos los saberes del calendario agrícola y festivo expresándolos en quechua, desarrollando la comprensión del tiempo andino y la relación entre lengua, cultura y territorio.',
     3, ARRAY['Educación productiva territorial']) RETURNING id INTO v_obj3;
  INSERT INTO public.cat_objetivos_aprendizaje (nivel, area, grado, trimestre, num_pdc, texto, variante, ejes) VALUES
    ('Primaria','Lengua Originaria','1°',3,NULL,
     'Construimos un proyecto integrador de fin de año donde demostramos los aprendizajes del año escolar en quechua, compartiendo con la comunidad nuestro orgullo por la lengua originaria.',
     1, ARRAY['Educación intracultural e intercultural']) RETURNING id INTO v_obj4;

  -- ============================================================
  -- CRITERIOS DE EVALUACIÓN
  -- ============================================================
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Lengua Originaria','SER','Demuestra confianza y disposición al escribir y leer palabras sencillas en quechua, valorando la escritura como forma de preservar la cultura.','actitudinal') RETURNING id INTO v_cri_ser1;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Lengua Originaria','SABER','Reconoce y escribe correctamente palabras básicas en quechua: saludos, familia, números, colores, animales y alimentos.','conceptual') RETURNING id INTO v_cri_sab1;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Lengua Originaria','HACER','Copia y escribe palabras y frases cortas en quechua, respetando la ortografía y el trazado de las letras aprendidas.','procedimental') RETURNING id INTO v_cri_hac1;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Lengua Originaria','SER','Participa con entusiasmo y respeto en diálogos y juegos en quechua, demostrando seguridad al expresarse oralmente.','actitudinal') RETURNING id INTO v_cri_ser2;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Lengua Originaria','SABER','Identifica y utiliza expresiones de interacción social en quechua: preguntas básicas, respuestas y diálogos cotidianos.','conceptual') RETURNING id INTO v_cri_sab2;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Lengua Originaria','HACER','Participa en diálogos sencillos en quechua, respondiendo preguntas y expresando ideas con frases aprendidas.','procedimental') RETURNING id INTO v_cri_hac2;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Lengua Originaria','SER','Valora el calendario agrícola andino, reconociendo la importancia de las fiestas y actividades estacionales para la comunidad.','actitudinal') RETURNING id INTO v_cri_ser3;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Lengua Originaria','SABER','Nombra los meses del año y las actividades agrícolas/festivas asociadas en quechua: yapuy (siembra), kosecha (cosecha), raymi (fiesta).','conceptual') RETURNING id INTO v_cri_sab3;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Lengua Originaria','HACER','Describe oralmente las actividades del mes y la estación utilizando vocabulario en quechua con apoyo visual.','procedimental') RETURNING id INTO v_cri_hac3;
  -- Criterios para Contenido 4
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Lengua Originaria','SER','Participa con entusiasmo y confianza en el festival, valorando su propio avance en quechua y el de sus compañeros.','actitudinal') RETURNING id INTO v_cri_ser4;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Lengua Originaria','SABER','Recuerda y organiza los aprendizajes del año en quechua (saludos, vocabulario, números, relatos) para presentarlos ante la comunidad.','conceptual') RETURNING id INTO v_cri_sab4;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Lengua Originaria','HACER','Presenta oralmente en quechua, ante la comunidad educativa, una producción propia del año con pronunciación clara y apoyo visual.','procedimental') RETURNING id INTO v_cri_hac4;

  -- ============================================================
  -- RECURSOS DIDÁCTICOS
  -- ============================================================
  INSERT INTO public.cat_recursos_didacticos (area, nivel, tipo, titulo, descripcion, autor, anio) VALUES
    ('Lengua Originaria','Primaria','texto','Cuadernillo de caligrafía quechua para niños','Cuadernillo con ejercicios de trazado: vocales, sílabas y palabras sencillas en quechua, con renglones guía.','EIB - Ministerio de Educación',2024) RETURNING id INTO v_rec1;
  INSERT INTO public.cat_recursos_didacticos (area, nivel, tipo, titulo, descripcion, autor, anio) VALUES
    ('Lengua Originaria','Primaria','material','Cartones del abecedario quechua','Cartas plastificadas con las letras del alfabeto quechua (a, ch, ch'', h, i, k, l, ll, m, n, ñ, p, q, r, s, t, u, w, y).','CEPILAR',2025) RETURNING id INTO v_rec2;
  INSERT INTO public.cat_recursos_didacticos (area, nivel, tipo, titulo, descripcion, autor, anio) VALUES
    ('Lengua Originaria','Primaria','juego','Juego de roles "En la feria y la comunidad"','Kit de tarjetas con situaciones comunicativas para dramatizar: comprar, saludar, preguntar precios en quechua.','Elaboración docente',2025) RETURNING id INTO v_rec3;
  INSERT INTO public.cat_recursos_didacticos (area, nivel, tipo, titulo, descripcion, autor, anio) VALUES
    ('Lengua Originaria','Primaria','texto','Calendario agrícola andino ilustrado','Lámina grande con los 12 meses y las actividades agrícolas/festivas en quechua, con ilustraciones para niños.','PROEIB-Andes',2024) RETURNING id INTO v_rec4;
  INSERT INTO public.cat_recursos_didacticos (area, nivel, tipo, titulo, descripcion, autor, anio) VALUES
    ('Lengua Originaria','Primaria','digital','Diálogos en quechua para niños - nivel básico','Audio con conversaciones cortas y preguntas-respuestas básicas en quechua para practicar escucha y pronunciación.','IBCE',2025) RETURNING id INTO v_rec5;
  INSERT INTO public.cat_recursos_didacticos (area, nivel, tipo, titulo, descripcion, autor, anio) VALUES
    ('Lengua Originaria','Primaria','digital','App interactiva "Aprendiendo Quechua 1°"','Aplicación móvil/tablet con juegos de palabras, sonidos y escritura en quechua para niños de primer grado.','EduMaestro',2025) RETURNING id INTO v_rec6;
  INSERT INTO public.cat_recursos_didacticos (area, nivel, tipo, titulo, descripcion, autor, anio) VALUES
    ('Lengua Originaria','Primaria','texto','Libro "Ñawinchay" - Nuestro primer libro quechua','Libro de lectura en quechua para niños de primer grado con vocabulario básico y oraciones cortas.','Educación Intercultural Bilingüe',2024) RETURNING id INTO v_rec7;

  v_recs := ARRAY[v_rec1, v_rec2, v_rec3, v_rec4, v_rec5, v_rec6, v_rec7];
  v_cris1 := ARRAY[v_cri_ser1, v_cri_sab1, v_cri_hac1];
  v_cris2 := ARRAY[v_cri_ser2, v_cri_sab2, v_cri_hac2];
  v_cris3 := ARRAY[v_cri_ser3, v_cri_sab3, v_cri_hac3];
  v_cris4 := ARRAY[v_cri_ser4, v_cri_sab4, v_cri_hac4];

  -- ============================================================
  -- CONTENIDO 1: Escritura básica en quechua
  -- ============================================================
  INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador) VALUES
    ('Primaria','Lengua Originaria','1°',3,
     'Qillqay: escribimos nuestras primeras palabras en quechua',
     'Los niños y niñas inician el proceso de escritura en quechua, copiando y trazando palabras aprendidas durante el año, fortaleciendo la conexión entre oralidad y escritura en su lengua originaria.',
     1, 4,'Educación intracultural e intercultural') RETURNING id INTO v_cont1;

  -- Secuencia 1.1 — Enfoque: material_concreto
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria','Lengua Originaria','Práctica','Repasamos las palabras que conocemos en quechua: allillanchu, mama, tata, wawa, sara, papa, allku. Las decimos en voz alta y el docente las escribe en la pizarra.','40 min', v_cont1) RETURNING id INTO v_p1;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria','Lengua Originaria','Teoría','Observamos cómo se escribe cada palabra. Identificamos las vocales y consonantes. El docente explica: en quechua escribimos con las letras a, ch, ch'', h, i, k, l, ll, m, n, ñ, p, q, r, s, t, u, w, y.','40 min', v_cont1) RETURNING id INTO v_t1;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria','Lengua Originaria','Producción','Con los cartones del abecedario, formamos palabras conocidas en la mesa. Luego copiamos en nuestro cuaderno: mama, tata, sara, allillanchu. Usamos lápiz y borrador.','80 min', v_cont1) RETURNING id INTO v_pr1;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria','Lengua Originaria','Valoración','Revisamos nuestros escritos. El docente felicita el esfuerzo. Nos llevamos las palabras bien escritas para mostrar a la familia.','30 min', v_cont1) RETURNING id INTO v_v1;
  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
     requiere_salir_aula, fuera_aula_descripcion,
     practica_id, teoria_id, produccion_id, valoracion_id, recursos_sugeridos, criterios_sugeridos)
  VALUES (v_cont1,
    'Formamos y copiamos palabras en quechua',
    'Uso de cartones del abecedario para formar palabras y copiar en cuaderno.',
    'material_concreto', 4, 'basicos', 'bs_10_30', 9,
    false, NULL,
    v_p1, v_t1, v_pr1, v_v1, v_recs, v_cris1);

  -- Secuencia 1.2 — Enfoque: lúdica
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria','Lengua Originaria','Práctica','Jugamos a ''el teléfono de letras'': el docente dice una palabra en quechua y cada niño/a pasa una letra al oído. El último la escribe. Comparamos.','40 min', v_cont1) RETURNING id INTO v_p2;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria','Lengua Originaria','Teoría','Reflexionamos: ¿qué pasó? ¿se perdió alguna letra? Practicamos las palabras más difíciles. El docente muestra cómo se escribe correctamente.','40 min', v_cont1) RETURNING id INTO v_t2;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria','Lengua Originaria','Producción','Jugamos ''bingo de letras en quechua'': cada niño/a tiene un cartón con letras. El docente dice una palabra y marcaos las letras que la componen. Gritamos ''¡qillqay!'' (¡escribe!).','80 min', v_cont1) RETURNING id INTO v_pr2;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria','Lengua Originaria','Valoración','Compartimos lo aprendido: ¿qué palabras sabemos escribir ya? Nos aplaudimos. El cuaderno viaja a casa para practicar.','30 min', v_cont1) RETURNING id INTO v_v2;
  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
     requiere_salir_aula, fuera_aula_descripcion,
     practica_id, teoria_id, produccion_id, valoracion_id, recursos_sugeridos, criterios_sugeridos)
  VALUES (v_cont1,
    'Jugamos con las letras en quechua',
    'Juego de bingo y teléfono de letras para practicar escritura.',
    'ludica', 4, 'basicos', 'bs_0_10', 9,
    false, NULL,
    v_p2, v_t2, v_pr2, v_v2, v_recs, v_cris1);

  -- Secuencia 1.3 — Enfoque: productiva
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria','Lengua Originaria','Práctica','Elegimos nuestras 10 palabras favoritas en quechua de todo el año. Las decimos en voz alta y el docente las anota.','40 min', v_cont1) RETURNING id INTO v_p3;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria','Lengua Originaria','Teoría','Reflexionamos: ¿por qué elegimos esas palabras? El docente explica que escribir ayuda a recordar y a compartir con otros.','40 min', v_cont1) RETURNING id INTO v_t3;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria','Lengua Originaria','Producción','Creamos nuestro ''Diccionario personal en quechua'': en un cuaderno aparte, cada niño/a escribe sus 10 palabras favoritas con dibujo y significado.','80 min', v_cont1) RETURNING id INTO v_pr3;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria','Lengua Originaria','Valoración','Presentamos nuestro diccionario. Lo ponemos en la biblioteca del aula para que todos lo vean. ¡Somos escritores en quechua!','30 min', v_cont1) RETURNING id INTO v_v3;
  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
     requiere_salir_aula, fuera_aula_descripcion,
     practica_id, teoria_id, produccion_id, valoracion_id, recursos_sugeridos, criterios_sugeridos)
  VALUES (v_cont1,
    'Mi diccionario personal en quechua',
    'Creación de un diccionario ilustrado personal con vocabulario del año.',
    'productiva', 4, 'basicos', 'bs_0_10', 9,
    false, NULL,
    v_p3, v_t3, v_pr3, v_v3, v_recs, v_cris1);

  -- ============================================================
  -- CONTENIDO 2: Diálogos y conversaciones en quechua
  -- ============================================================
  INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador) VALUES
    ('Primaria','Lengua Originaria','1°',3,
     'Rimaykuy: conversamos y dialogamos en quechua',
     'Los niños y niñas practican diálogos y conversaciones sencillas en quechua, desarrollando la fluidez oral, la comprensión auditiva y la confianza al comunicarse en su lengua originaria.',
     2, 4,'Educación intracultural e intercultural') RETURNING id INTO v_cont2;

  -- Secuencia 2.1 — Enfoque: lúdica
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria','Lengua Originaria','Práctica','Escuchamos el audio de diálogos en quechua. Son conversaciones cortas: ''¿Ima sutiyki?'' (¿Cómo te llamas?), ''¿Maymanta kanki?'' (¿De dónde eres?).','40 min', v_cont2) RETURNING id INTO v_p4;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria','Lengua Originaria','Teoría','Analizamos las preguntas y respuestas. Aprendemos: sutiyki (tu nombre), kanki (eres), maymanta (de dónde). Practicamos la pronunciación en coro.','40 min', v_cont2) RETURNING id INTO v_t4;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria','Lengua Originaria','Producción','En parejas, practicamos el diálogo: nos saludamos, preguntamos nombre y de dónde somos, respondemos. Luego cambiamos de pareja.','80 min', v_cont2) RETURNING id INTO v_pr4;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria','Lengua Originaria','Valoración','Algunos parejas presentan su diálogo al curso. Nos aplaudimos. Comentamos qué fue fácil y qué fue difícil.','30 min', v_cont2) RETURNING id INTO v_v4;
  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
     requiere_salir_aula, fuera_aula_descripcion,
     practica_id, teoria_id, produccion_id, valoracion_id, recursos_sugeridos, criterios_sugeridos)
  VALUES (v_cont2,
    'Preguntamos y respondemos en quechua',
    'Práctica de diálogos básicos de presentación personal.',
    'ludica', 4, 'tecnologicos', 'bs_0_10', 9,
    false, NULL,
    v_p4, v_t4, v_pr4, v_v4, v_recs, v_cris2);

  -- Secuencia 2.2 — Enfoque: productiva
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria','Lengua Originaria','Práctica','Jugamos a ''La entrevista en quechua'': un periodista pregunta, el otro responde. Usamos las tarjetas de juego de roles con situaciones.','40 min', v_cont2) RETURNING id INTO v_p5;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria','Lengua Originaria','Teoría','Reflexionamos sobre las expresiones que usamos. Aprendemos nuevas: ¿imatataq kay? (¿Qué es esto?), ¿imaynataq? (¿Cómo es?), ¿hayka? (¿Cuántos?).','40 min', v_cont2) RETURNING id INTO v_t5;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria','Lengua Originaria','Producción','Creamos nuestro propio diálogo en parejas: elegimos una situación (en el mercado, en la escuela, en la cancha) y preparamos una conversación corta.','80 min', v_cont2) RETURNING id INTO v_pr5;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria','Lengua Originaria','Valoración','Representamos nuestros diálogos al curso. Nos aplaudimos. El docente anota en su cuaderno quién necesita más práctica.','30 min', v_cont2) RETURNING id INTO v_v5;
  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
     requiere_salir_aula, fuera_aula_descripcion,
     practica_id, teoria_id, produccion_id, valoracion_id, recursos_sugeridos, criterios_sugeridos)
  VALUES (v_cont2,
    'Dramatizamos situaciones en quechua',
    'Representación de diálogos en contextos cotidianos con juego de roles.',
    'productiva', 4, 'basicos', 'bs_0_10', 9,
    false, NULL,
    v_p5, v_t5, v_pr5, v_v5, v_recs, v_cris2);

  -- Secuencia 2.3 — Enfoque: investigativa
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria','Lengua Originaria','Práctica','Preguntamos en casa: ¿cómo se dice ''tengo hambre'', ''tengo sed'', ''quiero jugar'' en quechua? Traemos las respuestas y las compartimos.','40 min', v_cont2) RETURNING id INTO v_p6;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria','Lengua Originaria','Teoría','Organizamos las respuestas: yawrcha (hambre), yakumanta (agua/sed), pukllayta munani (quiero jugar). Practicamos las frases completas.','40 min', v_cont2) RETURNING id INTO v_t6;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria','Lengua Originaria','Producción','En grupos, creamos un pequeño teatro: ''Un día en la escuela'' donde los personajes expresan necesidades y gustos en quechua.','80 min', v_cont2) RETURNING id INTO v_pr6;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria','Lengua Originaria','Valoración','Representamos el teatro. Comentamos qué frases nuevas aprendimos. Nos llevamos una tarjeta con las frases para casa.','30 min', v_cont2) RETURNING id INTO v_v6;
  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
     requiere_salir_aula, fuera_aula_descripcion,
     practica_id, teoria_id, produccion_id, valoracion_id, recursos_sugeridos, criterios_sugeridos)
  VALUES (v_cont2,
    'Investigamos y expresamos necesidades',
    'Investigación en casa y dramatización de expresiones cotidianas.',
    'investigativa', 4, 'basicos', 'bs_0_10', 9,
    false, NULL,
    v_p6, v_t6, v_pr6, v_v6, v_recs, v_cris2);

  -- ============================================================
  -- CONTENIDO 3: El calendario agrícola andino en quechua
  -- ============================================================
  INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador) VALUES
    ('Primaria','Lengua Originaria','1°',3,
     'El calendario de la chacra: meses y actividades en quechua',
     'Los niños y niñas conocen el calendario agrícola andino expresando en quechua los meses, las actividades estacionales y las festividades, comprendiendo la relación entre tiempo, territorio y cultura.',
     3, 4,'Educación productiva territorial') RETURNING id INTO v_cont3;

  -- Secuencia 3.1 — Enfoque: cultural
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria','Lengua Originaria','Práctica','Presentamos el calendario agrícola ilustrado. Observamos los dibujos: ¿qué se hace en cada mes? El docente nombra los meses en quechua y castellano.','40 min', v_cont3) RETURNING id INTO v_p7;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria','Lengua Originaria','Teoría','Reflexionamos: los meses tienen nombre en quechua según la actividad: yapuy (siembra), kosecha (cosecha), raymi (fiesta). Dialogamos con la experiencia de nuestros abuelos.','40 min', v_cont3) RETURNING id INTO v_t7;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria','Lengua Originaria','Producción','En grupos, ilustramos un mes del calendario: escribimos el nombre en quechua y dibujamos la actividad. Juntos armamos un calendario grande para el aula.','80 min', v_cont3) RETURNING id INTO v_pr7;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria','Lengua Originaria','Valoración','Presentamos el calendario al curso. Cada grupo explica su mes. Aprendemos a respetar los tiempos de la tierra.','30 min', v_cont3) RETURNING id INTO v_v7;
  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
     requiere_salir_aula, fuera_aula_descripcion,
     practica_id, teoria_id, produccion_id, valoracion_id, recursos_sugeridos, criterios_sugeridos)
  VALUES (v_cont3,
    'Construimos el calendario andino',
    'Ilustración colectiva del calendario agrícola con vocabulario en quechua.',
    'cultural', 4, 'basicos', 'bs_10_30', 9,
    false, NULL,
    v_p7, v_t7, v_pr7, v_v7, v_recs, v_cris3);

  -- Secuencia 3.2 — Enfoque: investigativa
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria','Lengua Originaria','Práctica','Preguntamos a nuestra familia: ¿qué se hace en la chacra este mes? ¿qué fiesta hay? ¿qué se siembra o cosecha? Traemos la información.','40 min', v_cont3) RETURNING id INTO v_p8;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria','Lengua Originaria','Teoría','Comparamos lo que trajimos con el calendario del aula. ¿Coincide? Aprendemos expresiones: yapuyta qallariy (empezamos la siembra), kosechay (cosechar), pachamanca.','40 min', v_cont3) RETURNING id INTO v_t8;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria','Lengua Originaria','Producción','Cada niño/a elige un mes, escribe el nombre en quechua y dibuja lo que se hace. Agregamos nuestra información al calendario del aula.','80 min', v_cont3) RETURNING id INTO v_pr8;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria','Lengua Originaria','Valoración','¿Qué aprendimos de nuestra familia? ¿El calendario es igual en todas partes? Reflexionamos sobre la diversidad de tiempos según la región.','30 min', v_cont3) RETURNING id INTO v_v8;
  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
     requiere_salir_aula, fuera_aula_descripcion,
     practica_id, teoria_id, produccion_id, valoracion_id, recursos_sugeridos, criterios_sugeridos)
  VALUES (v_cont3,
    'Investigamos el calendario de la familia',
    'Consulta familiar sobre actividades del mes y actualización del calendario.',
    'investigativa', 4, 'basicos', 'bs_0_10', 9,
    false, NULL,
    v_p8, v_t8, v_pr8, v_v8, v_recs, v_cris3);

  -- Secuencia 3.3 — Enfoque: lúdica
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria','Lengua Originaria','Práctica','Jugamos ''La carrera del calendario'': equipos compiten para ordenar los meses en quechua y emparejarlos con la actividad correcta.','40 min', v_cont3) RETURNING id INTO v_p9;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria','Lengua Originaria','Teoría','Revisamos los aciertos y errores. Practicamos pronunciación. Cantamos una canción de los meses en quechua con ritmo de huayño.','40 min', v_cont3) RETURNING id INTO v_t9;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria','Lengua Originaria','Producción','Creamos un pequeño ''libro del calendario'': cada niño/a escribe dos meses con sus actividades en quechua y los dibuja. Lo llevamos a casa.','80 min', v_cont3) RETURNING id INTO v_pr9;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria','Lengua Originaria','Valoración','Revisamos nuestros libros del calendario. Nos despedimos con ''¡Sulpayki Pachamama!'' (¡Gracias Madre Tierra!).','30 min', v_cont3) RETURNING id INTO v_v9;
  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
     requiere_salir_aula, fuera_aula_descripcion,
     practica_id, teoria_id, produccion_id, valoracion_id, recursos_sugeridos, criterios_sugeridos)
  VALUES (v_cont3,
    'Ordenamos y cantamos el calendario',
    'Juego competitivo de ordenamiento y creación de libro del calendario.',
    'ludica', 4, 'basicos', 'bs_0_10', 9,
    false, NULL,
    v_p9, v_t9, v_pr9, v_v9, v_recs, v_cris3);

  -- ============================================================
  -- CONTENIDO 4: Proyecto integrador fin de año
  -- ============================================================
  INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador) VALUES
    ('Primaria','Lengua Originaria','1°',3,
     'Demostramos lo aprendido: festival del saber en quechua',
     'Los niños y niñas demuestran los aprendizajes del año en lengua quechua mediante un festival comunitario, compartiendo con la comunidad educativa sus avances en oralidad, escritura y cultura.',
     4, 4,'Educación intracultural e intercultural') RETURNING id INTO v_cont4;

  -- Secuencia 4.1 — Enfoque: productiva
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria','Lengua Originaria','Práctica','Recordamos todo lo aprendido este año en quechua: saludos, familia, animales, alimentos, números, cuentos, canciones, Pachamama.','40 min', v_cont4) RETURNING id INTO v_p10;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria','Lengua Originaria','Teoría','Reflexionamos: ¿qué fue lo que más nos gustó? ¿qué nos costó más? ¿por qué es importante seguir aprendiendo quechua? Elegimos juntos qué mostrar en el festival.','40 min', v_cont4) RETURNING id INTO v_t10;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria','Lengua Originaria','Producción','Ensayamos nuestras presentaciones: quien cuenta un cuento, quien dice una adivinanza, quien canta, quien presenta su diccionario. Decoramos el aula para el festival.','80 min', v_cont4) RETURNING id INTO v_pr10;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria','Lengua Originaria','Valoración','Últimos ensayos. Nos damos ánimos: ''¡Ari, ñuqanchik!'' (¡Sí, nosotros podemos!).','30 min', v_cont4) RETURNING id INTO v_v10;
  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
     requiere_salir_aula, fuera_aula_descripcion,
     practica_id, teoria_id, produccion_id, valoracion_id, recursos_sugeridos, criterios_sugeridos)
  VALUES (v_cont4,
    'Preparamos nuestra presentación',
    'Selección de aprendizajes y ensayos para el festival de fin de año.',
    'productiva', 4, 'basicos', 'bs_10_30', 11,
    false, NULL,
    v_p10, v_t10, v_pr10, v_v10, v_recs, v_cris4);

  -- Secuencia 4.2 — Enfoque: integrada
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria','Lengua Originaria','Práctica','Últimos detalles: acomodamos los materiales, repartimos los roles, decoramos con los trabajos del año.','40 min', v_cont4) RETURNING id INTO v_p11;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria','Lengua Originaria','Teoría','Breve ensayo general: cada grupo presenta su parte. Damos sugerencias amables para mejorar.','40 min', v_cont4) RETURNING id INTO v_t11;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria','Lengua Originaria','Producción','Llegó el día del festival: presentamos nuestros cuentos, canciones, adivinanzas, diálogos y diccionarios ante los padres, abuelos y la comunidad.','80 min', v_cont4) RETURNING id INTO v_pr11;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria','Lengua Originaria','Valoración','Los padres y abuelos comentan lo que vieron. Recibimos aplausos. Nos llevamos un diploma: ''Yachakuq'' (Estudiante). ¡Estamos orgullosos!','30 min', v_cont4) RETURNING id INTO v_v11;
  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
     requiere_salir_aula, fuera_aula_descripcion,
     practica_id, teoria_id, produccion_id, valoracion_id, recursos_sugeridos, criterios_sugeridos)
  VALUES (v_cont4,
    'Festival del saber en quechua',
    'Presentación pública de aprendizajes ante la comunidad educativa.',
    'integrada', 4, 'basicos', 'bs_10_30', 11,
    false, NULL,
    v_p11, v_t11, v_pr11, v_v11, v_recs, v_cris4);

  -- Secuencia 4.3 — Enfoque: cultural
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria','Lengua Originaria','Práctica','Evaluamos juntos qué aprendimos en cada trimestre. Recordamos: T1 saludos y familia, T2 alimentos y cuentos, T3 escritura y calendario.','40 min', v_cont4) RETURNING id INTO v_p12;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria','Lengua Originaria','Teoría','Reflexionamos: ¿qué queremos seguir aprendiendo el próximo año? Escribimos un mensaje colectivo a los niños de 2°: ''¡Hermanos, aprendan quechua, es hermoso!''','40 min', v_cont4) RETURNING id INTO v_t12;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria','Lengua Originaria','Producción','Escribimos una carta colectiva a la Pachamama agradeciendo lo aprendido. La firmamos con nuestro nombre en quechua y la colgamos en el aula.','80 min', v_cont4) RETURNING id INTO v_pr12;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria','Lengua Originaria','Valoración','Ceremonia de cierre: cada niño/a dice una palabra en quechua que llevará siempre. Nos abrazamos. Tupananchiskama.','30 min', v_cont4) RETURNING id INTO v_v12;
  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
     requiere_salir_aula, fuera_aula_descripcion,
     practica_id, teoria_id, produccion_id, valoracion_id, recursos_sugeridos, criterios_sugeridos)
  VALUES (v_cont4,
    'Nuestro mensaje a la Pachamama',
    'Reflexión final, carta colectiva y ceremonia de cierre del año escolar.',
    'cultural', 4, 'basicos', 'bs_0_10', 11,
    false, NULL,
    v_p12, v_t12, v_pr12, v_v12, v_recs, v_cris4);

END $seed$;
