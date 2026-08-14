-- CATÁLOGO: Lengua Originaria (Quechua) · Primaria · 2° · Trimestre 3 — 4 contenidos × 3 secuencias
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
                AND grado = '2°' AND trimestre = 3) THEN
    RAISE EXCEPTION 'Lengua Originaria · Primaria 2° · T3 ya está cargado; no se vuelve a sembrar.';
  END IF;
  -- ============================================================
  -- OBJETIVOS HOLÍSTICOS
  -- ============================================================
  INSERT INTO public.cat_objetivos_aprendizaje (nivel, area, grado, trimestre, num_pdc, texto, variante, ejes) VALUES
    ('Primaria','Lengua Originaria','2°',3,1,
     'Consolidamos las competencias comunicativas en quechua mediante la producción de textos narrativos y descriptivos más extensos, fortaleciendo la fluidez oral y escrita en contextos comunitarios significativos.',
     1, ARRAY['Educación intracultural e intercultural']) RETURNING id INTO v_obj1;
  INSERT INTO public.cat_objetivos_aprendizaje (nivel, area, grado, trimestre, num_pdc, texto, variante, ejes) VALUES
    ('Primaria','Lengua Originaria','2°',3,2,
     'Recuperamos y valoramos las fiestas y celebraciones de la comunidad expresándolas en quechua, promoviendo la participación activa, el respeto por las tradiciones y la transmisión intergeneracional.',
     2, ARRAY['Educación intracultural e intercultural']) RETURNING id INTO v_obj2;
  INSERT INTO public.cat_objetivos_aprendizaje (nivel, area, grado, trimestre, num_pdc, texto, variante, ejes) VALUES
    ('Primaria','Lengua Originaria','2°',3,3,
     'Fortalecemos la comprensión lectora en quechua mediante la lectura de relatos tradicionales y textos informativos sencillos, desarrollando habilidades de inferencia y análisis crítico desde la cosmovisión andina.',
     3, ARRAY['Educación intracultural e intercultural']) RETURNING id INTO v_obj3;
  INSERT INTO public.cat_objetivos_aprendizaje (nivel, area, grado, trimestre, num_pdc, texto, variante, ejes) VALUES
    ('Primaria','Lengua Originaria','2°',3,NULL,
     'Construimos un proyecto final integrador que demuestre los aprendizajes del año en lengua quechua, presentando ante la comunidad nuestras competencias comunicativas y el orgullo por nuestra identidad cultural.',
     1, ARRAY['Educación intracultural e intercultural']) RETURNING id INTO v_obj4;

  -- ============================================================
  -- CRITERIOS DE EVALUACIÓN
  -- ============================================================
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Lengua Originaria','SER','Demuestra confianza y seguridad al expresarse en quechua ante diferentes audiencias, mostrando orgullo por su lengua y cultura.','actitudinal') RETURNING id INTO v_cri_ser1;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Lengua Originaria','SABER','Produce textos narrativos y descriptivos en quechua (10-15 líneas) con estructura clara, vocabulario apropiado y uso correcto de conectores.','conceptual') RETURNING id INTO v_cri_sab1;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Lengua Originaria','HACER','Escribe y presenta oralmente relatos y descripciones en quechua con coherencia, fluidez y pronunciación adecuada.','procedimental') RETURNING id INTO v_cri_hac1;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Lengua Originaria','SER','Participa activa y respetuosamente en las celebraciones y actividades culturales de la comunidad, valorando las tradiciones ancestrales.','actitudinal') RETURNING id INTO v_cri_ser2;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Lengua Originaria','SABER','Identifica las fiestas y celebraciones importantes de la comunidad y expresa en quechua sus características, significado y elementos.','conceptual') RETURNING id INTO v_cri_sab2;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Lengua Originaria','HACER','Describe y participa en actividades festivas comunitarias utilizando expresiones y vocabulario en quechua apropiados.','procedimental') RETURNING id INTO v_cri_hac2;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Lengua Originaria','SER','Muestra interés y respeto por los relatos y textos que lee en quechua, reconociendo su valor cultural y educativo.','actitudinal') RETURNING id INTO v_cri_ser3;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Lengua Originaria','SABER','Comprende el mensaje principal, los personajes y la secuencia de relatos leídos en quechua, realizando inferencias sencillas.','conceptual') RETURNING id INTO v_cri_sab3;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Lengua Originaria','HACER','Lee en voz alta textos en quechua con pronunciación y entonación adecuadas, respondiendo preguntas de comprensión.','procedimental') RETURNING id INTO v_cri_hac3;
  -- Criterios para Contenido 4
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Lengua Originaria','SER','Participa con responsabilidad y orgullo en el festival anual, valorando el trabajo colectivo y el camino recorrido en quechua.','actitudinal') RETURNING id INTO v_cri_ser4;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Lengua Originaria','SABER','Selecciona y organiza sus mejores producciones del año en quechua, explicando qué aprendió con cada una.','conceptual') RETURNING id INTO v_cri_sab4;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Lengua Originaria','HACER','Presenta ante la comunidad educativa producciones orales y escritas en quechua con fluidez, entonación adecuada y apoyo de materiales.','procedimental') RETURNING id INTO v_cri_hac4;

  -- ============================================================
  -- RECURSOS DIDÁCTICOS
  -- ============================================================
  INSERT INTO public.cat_recursos_didacticos (area, nivel, tipo, titulo, descripcion, autor, anio) VALUES
    ('Lengua Originaria','Primaria','texto','Antología de relatos quechua para 2°','Libro con cuentos, leyendas y relatos tradicionales andinos adaptados para segundo grado.','PROEIB-Andes',2024) RETURNING id INTO v_rec1;
  INSERT INTO public.cat_recursos_didacticos (area, nivel, tipo, titulo, descripcion, autor, anio) VALUES
    ('Lengua Originaria','Primaria','material','Cartelera de fiestas y tradiciones andinas','Lámina ilustrada con las principales fiestas del calendario andino y su nombre en quechua.','Ministerio de Educación',2025) RETURNING id INTO v_rec2;
  INSERT INTO public.cat_recursos_didacticos (area, nivel, tipo, titulo, descripcion, autor, anio) VALUES
    ('Lengua Originaria','Primaria','digital','Audio "Leyendas del Titicaca"','Grabación con leyendas tradicionales sobre el lago Titicaca narradas en quechua para niños.','IBCE',2024) RETURNING id INTO v_rec3;
  INSERT INTO public.cat_recursos_didacticos (area, nivel, tipo, titulo, descripcion, autor, anio) VALUES
    ('Lengua Originaria','Primaria','video','Video "Fiesta de la Virgen de Urkupiña"','Documental corto sobre una de las fiestas más importantes de Bolivia, con voces en quechua.','Canal Educa Bolivia',2024) RETURNING id INTO v_rec4;
  INSERT INTO public.cat_recursos_didacticos (area, nivel, tipo, titulo, descripcion, autor, anio) VALUES
    ('Lengua Originaria','Primaria','juego','Teatro de títeres "Cuentos andinos"','Kit de títeres de papel con personajes de cuentos andinos (el zorro, el cóndor, la llama).','CEPILAR',2025) RETURNING id INTO v_rec5;
  INSERT INTO public.cat_recursos_didacticos (area, nivel, tipo, titulo, descripcion, autor, anio) VALUES
    ('Lengua Originaria','Primaria','texto','Lecturas comprensivas en quechua','Cuadernillo con textos cortos en quechua y preguntas de comprensión lectora para niños de 2°.','Educación Intercultural Bilingüe',2024) RETURNING id INTO v_rec6;
  INSERT INTO public.cat_recursos_didacticos (area, nivel, tipo, titulo, descripcion, autor, anio) VALUES
    ('Lengua Originaria','Primaria','digital','Plataforma "Leamos en quechua"','Plataforma digital con lecturas interactivas en quechua, audios y ejercicios de comprensión.','EduMaestro',2025) RETURNING id INTO v_rec7;

  v_recs := ARRAY[v_rec1, v_rec2, v_rec3, v_rec4, v_rec5, v_rec6, v_rec7];
  v_cris1 := ARRAY[v_cri_ser1, v_cri_sab1, v_cri_hac1];
  v_cris2 := ARRAY[v_cri_ser2, v_cri_sab2, v_cri_hac2];
  v_cris3 := ARRAY[v_cri_ser3, v_cri_sab3, v_cri_hac3];
  v_cris4 := ARRAY[v_cri_ser4, v_cri_sab4, v_cri_hac4];

  -- ============================================================
  -- CONTENIDO 1: Producción de textos narrativos y descriptivos
  -- ============================================================
  INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador) VALUES
    ('Primaria','Lengua Originaria','2°',3,
     'Qillqay yachay: escribimos relatos más largos en quechua',
     'Los niños y niñas consolidan la producción escrita en quechua mediante la elaboración de textos narrativos y descriptivos más extensos, utilizando conectores y vocabulario variado.',
     1, 4,'Educación intracultural e intercultural') RETURNING id INTO v_cont1;

  -- Secuencia 1.1 — Enfoque: material_concreto
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria','Lengua Originaria','Práctica','Repasamos los conectores aprendidos: chaymanta, hinaspa, chaypi, chaypim. El docente escribe oraciones en tarjetas y las ordenamos en secuencia.','40 min', v_cont1) RETURNING id INTO v_p1;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria','Lengua Originaria','Teoría','Analizamos un texto modelo en quechua: ''Una mañana en la chacra''. Identificamos: inicio, desarrollo, cierre. ¿Qué conectores usa? ¿qué vocabulario nuevo hay?','40 min', v_cont1) RETURNING id INTO v_t1;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria','Lengua Originaria','Producción','Escribimos un texto narrativo (10-12 líneas) en quechua sobre ''Un día en la comunidad'': elegimos un momento especial y lo relatamos con inicio, desarrollo y cierre.','80 min', v_cont1) RETURNING id INTO v_pr1;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria','Lengua Originaria','Valoración','Intercambiamos textos con un compañero/a. Revisamos: ¿tiene inicio, desarrollo y cierre? ¿usa conectores? Sugerimos mejoras con respeto.','30 min', v_cont1) RETURNING id INTO v_v1;
  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
     requiere_salir_aula, fuera_aula_descripcion,
     practica_id, teoria_id, produccion_id, valoracion_id, recursos_sugeridos, criterios_sugeridos)
  VALUES (v_cont1,
    'Escribimos un día en la comunidad',
    'Análisis de texto modelo y producción narrativa de 10-12 líneas.',
    'material_concreto', 4, 'basicos', 'bs_0_10', 9,
    false, NULL,
    v_p1, v_t1, v_pr1, v_v1, v_recs, v_cris1);

  -- Secuencia 1.2 — Enfoque: lúdica
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria','Lengua Originaria','Práctica','Jugamos "La historia en cadena": cada niño/a agrega una oración en quechua a una historia que se va formando. La historia debe tener sentido completo.','40 min', v_cont1) RETURNING id INTO v_p2;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria','Lengua Originaria','Teoría','Reflexionamos: ¿la historia tiene sentido? ¿las oraciones se conectan bien? Revisamos y mejoramos el texto colectivo. El docente destaca los conectores que surgieron.','40 min', v_cont1) RETURNING id INTO v_t2;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria','Lengua Originaria','Producción','Cada niño/a elige la mejor parte de la historia colectiva y la ilustra. Luego escribe (copia y amplía) esa parte en su cuaderno con más detalles.','80 min', v_cont1) RETURNING id INTO v_pr2;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria','Lengua Originaria','Valoración','Armamos un "libro de historias del aula" con los textos ilustrados. Lo ponemos en la biblioteca para que todos lo lean.','30 min', v_cont1) RETURNING id INTO v_v2;
  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
     requiere_salir_aula, fuera_aula_descripcion,
     practica_id, teoria_id, produccion_id, valoracion_id, recursos_sugeridos, criterios_sugeridos)
  VALUES (v_cont1,
    'La historia en cadena',
    'Producción colectiva e individual de textos narrativos ilustrados.',
    'ludica', 4, 'basicos', 'bs_0_10', 9,
    false, NULL,
    v_p2, v_t2, v_pr2, v_v2, v_recs, v_cris1);

  -- Secuencia 1.3 — Enfoque: productiva
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria','Lengua Originaria','Práctica','Elegimos un tema que nos apasione: la fiesta, el deporte, los animales, la familia. El docente presenta ideas y nosotros elegimos.','40 min', v_cont1) RETURNING id INTO v_p3;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria','Lengua Originaria','Teoría','Planificamos nuestro texto: ¿qué queremos decir? ¿cómo empezamos? ¿qué vocabulario usaremos? Hacemos un esquema sencillo en el cuaderno.','40 min', v_cont1) RETURNING id INTO v_t3;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria','Lengua Originaria','Producción','Escribimos un texto descriptivo en quechua (10-15 líneas) sobre nuestro tema elegido, siguiendo el plan que hicimos. Incluimos inicio, desarrollo y cierre.','80 min', v_cont1) RETURNING id INTO v_pr3;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria','Lengua Originaria','Valoración','Leemos nuestros textos al curso. ¿Quién se animó a escribir más? ¿Qué texto fue el más interesante? Guardamos en la carpeta de logros.','30 min', v_cont1) RETURNING id INTO v_v3;
  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
     requiere_salir_aula, fuera_aula_descripcion,
     practica_id, teoria_id, produccion_id, valoracion_id, recursos_sugeridos, criterios_sugeridos)
  VALUES (v_cont1,
    'Escribimos sobre lo que amamos',
    'Planificación y producción de texto descriptivo sobre tema libre.',
    'productiva', 4, 'basicos', 'bs_0_10', 9,
    false, NULL,
    v_p3, v_t3, v_pr3, v_v3, v_recs, v_cris1);

  -- ============================================================
  -- CONTENIDO 2: Fiestas y celebraciones en quechua
  -- ============================================================
  INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador) VALUES
    ('Primaria','Lengua Originaria','2°',3,
     'Raymi: nuestras fiestas y tradiciones en quechua',
     'Los niños y niñas conocen y expresan en quechua las principales fiestas y celebraciones de su comunidad, comprendiendo su significado cultural y fortaleciendo su identidad.',
     2, 4,'Educación intracultural e intercultural') RETURNING id INTO v_cont2;

  -- Secuencia 2.1 — Enfoque: cultural
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria','Lengua Originaria','Práctica','Observamos la cartelera de fiestas y tradiciones andinas. Identificamos las fiestas que conocemos: Carnaval, Todos Santos, Navidad, Año Nuevo Andino.','40 min', v_cont2) RETURNING id INTO v_p4;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria','Lengua Originaria','Teoría','Aprendemos: raymi (fiesta), karnaval, wañuy p''anchay (Todos Santos), Navidad, musuq wata (Año Nuevo). Reflexionamos: ¿por qué celebramos? ¿qué significan estas fiestas?','40 min', v_cont2) RETURNING id INTO v_t4;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria','Lengua Originaria','Producción','Elegimos nuestra fiesta favorita y escribimos 6-8 oraciones en quechua describiéndola: ¿cuándo es? ¿qué hacemos? ¿qué comemos? ¿por qué nos gusta?','80 min', v_cont2) RETURNING id INTO v_pr4;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria','Lengua Originaria','Valoración','Compartimos nuestras descripciones. Descubrimos que hay fiestas que todos celebramos y otras solo algunas familias. Respetamos la diversidad.','30 min', v_cont2) RETURNING id INTO v_v4;
  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
     requiere_salir_aula, fuera_aula_descripcion,
     practica_id, teoria_id, produccion_id, valoracion_id, recursos_sugeridos, criterios_sugeridos)
  VALUES (v_cont2,
    'Describimos nuestras fiestas',
    'Identificación de fiestas y producción de descripciones en quechua.',
    'cultural', 4, 'basicos', 'bs_0_10', 9,
    false, NULL,
    v_p4, v_t4, v_pr4, v_v4, v_recs, v_cris2);

  -- Secuencia 2.2 — Enfoque: investigativa
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria','Lengua Originaria','Práctica','Preguntamos en casa: ¿qué fiesta tradicional celebra tu familia? ¿cómo se prepara? ¿qué comidas se preparan? ¿cómo se dice en quechua?','40 min', v_cont2) RETURNING id INTO v_p5;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria','Lengua Originaria','Teoría','Compartimos las respuestas. Descubrimos que hay fiestas propias de cada comunidad o región. Aprendemos vocabulario específico de las fiestas que nos contaron.','40 min', v_cont2) RETURNING id INTO v_t5;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria','Lengua Originaria','Producción','En grupos, preparamos una presentación sobre ''Las fiestas de nuestras familias'' en quechua: escribimos las descripciones y dibujamos.','80 min', v_cont2) RETURNING id INTO v_pr5;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria','Lengua Originaria','Valoración','Presentamos al curso. ¿Qué fiesta fue la más interesante? Reflexionamos sobre la diversidad cultural dentro de nuestra propia comunidad.','30 min', v_cont2) RETURNING id INTO v_v5;
  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
     requiere_salir_aula, fuera_aula_descripcion,
     practica_id, teoria_id, produccion_id, valoracion_id, recursos_sugeridos, criterios_sugeridos)
  VALUES (v_cont2,
    'Investigamos las fiestas familiares',
    'Investigación en casa y presentación grupal sobre tradiciones familiares.',
    'investigativa', 4, 'basicos', 'bs_0_10', 9,
    false, NULL,
    v_p5, v_t5, v_pr5, v_v5, v_recs, v_cris2);

  -- Secuencia 2.3 — Enfoque: lúdica
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria','Lengua Originaria','Práctica','Vemos el video ''Fiesta de la Virgen de Urkupiña''. Identificamos los elementos de la fiesta: música, danza, comida, vestimenta. Los nombramos en quechua.','40 min', v_cont2) RETURNING id INTO v_p6;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria','Lengua Originaria','Teoría','Aprendemos: tusuy (bailar), takiy (cantar), wayñu (huayño), ch''unch''u (danza), punchu (poncho), pollera (pollera). Practicamos la pronunciación.','40 min', v_cont2) RETURNING id INTO v_t6;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria','Lengua Originaria','Producción','Jugamos ''Feria de fiestas'': cada grupo prepara un stand de una fiesta diferente con carteles en quechua y una actividad (juego, baile, comida). Visitamos los stands.','80 min', v_cont2) RETURNING id INTO v_pr6;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria','Lengua Originaria','Valoración','¿Qué stand fue el más divertido? ¿Qué aprendimos de las fiestas de otras regiones? Reflexionamos sobre la riqueza cultural de Bolivia.','30 min', v_cont2) RETURNING id INTO v_v6;
  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
     requiere_salir_aula, fuera_aula_descripcion,
     practica_id, teoria_id, produccion_id, valoracion_id, recursos_sugeridos, criterios_sugeridos)
  VALUES (v_cont2,
    'Feria de fiestas andinas',
    'Video motivador y simulación de stands de fiestas tradicionales.',
    'ludica', 4, 'mixto', 'bs_10_30', 9,
    false, NULL,
    v_p6, v_t6, v_pr6, v_v6, v_recs, v_cris2);

  -- ============================================================
  -- CONTENIDO 3: Comprensión lectora en quechua
  -- ============================================================
  INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador) VALUES
    ('Primaria','Lengua Originaria','2°',3,
     'Ñawinchay: leemos y comprendemos en quechua',
     'Los niños y niñas desarrollan habilidades de comprensión lectora en quechua mediante la lectura de relatos y textos informativos, respondiendo preguntas y realizando inferencias.',
     3, 4,'Educación intracultural e intercultural') RETURNING id INTO v_cont3;

  -- Secuencia 3.1 — Enfoque: lúdica
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria','Lengua Originaria','Práctica','Escuchamos el audio "Leyendas del Titicaca". Mientras escuchamos, leemos el texto impreso que va pasando el docente. Identificamos las palabras que conocemos.','40 min', v_cont3) RETURNING id INTO v_p7;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria','Lengua Originaria','Teoría','Reflexionamos: ¿de qué trata la leyenda? ¿quiénes son los personajes? ¿qué pasó? El docente explica palabras nuevas y su significado.','40 min', v_cont3) RETURNING id INTO v_t7;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria','Lengua Originaria','Producción','En grupos, ilustramos la leyenda en 3 escenas. Luego escribimos (dictado al docente) lo que pasó en cada escena en quechua.','80 min', v_cont3) RETURNING id INTO v_pr7;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria','Lengua Originaria','Valoración','Compartimos nuestras ilustraciones. ¿Todos entendimos la misma historia? Reflexionamos sobre la comprensión.','30 min', v_cont3) RETURNING id INTO v_v7;
  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
     requiere_salir_aula, fuera_aula_descripcion,
     practica_id, teoria_id, produccion_id, valoracion_id, recursos_sugeridos, criterios_sugeridos)
  VALUES (v_cont3,
    'Leemos la leyenda del Titicaca',
    'Lectura compartida de una leyenda y producción ilustrada en quechua.',
    'ludica', 4, 'mixto', 'bs_0_10', 9,
    false, NULL,
    v_p7, v_t7, v_pr7, v_v7, v_recs, v_cris3);

  -- Secuencia 3.2 — Enfoque: material_concreto
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria','Lengua Originaria','Práctica','Distribuimos las "Lecturas comprensivas en quechua". Leemos en silencio un texto corto (6-8 líneas). El docente ayuda a los que necesitan.','40 min', v_cont3) RETURNING id INTO v_p8;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria','Lengua Originaria','Teoría','Resolvemos las preguntas de comprensión: ¿quién? ¿qué? ¿dónde? ¿por qué? El docente nos enseña a buscar la respuesta en el texto.','40 min', v_cont3) RETURNING id INTO v_t8;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria','Lengua Originaria','Producción','Cada niño/a inventa una pregunta en quechua sobre el texto para hacerle a un compañero/a. Intercambiamos y respondemos.','80 min', v_cont3) RETURNING id INTO v_pr8;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria','Lengua Originaria','Valoración','Compartimos: ¿quién hizo la pregunta más interesante? Reflexionamos sobre cómo mejorar nuestra comprensión.','30 min', v_cont3) RETURNING id INTO v_v8;
  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
     requiere_salir_aula, fuera_aula_descripcion,
     practica_id, teoria_id, produccion_id, valoracion_id, recursos_sugeridos, criterios_sugeridos)
  VALUES (v_cont3,
    'Respondemos preguntas en quechua',
    'Lectura silenciosa, preguntas de comprensión e invención de preguntas.',
    'material_concreto', 4, 'basicos', 'bs_0_10', 9,
    false, NULL,
    v_p8, v_t8, v_pr8, v_v8, v_recs, v_cris3);

  -- Secuencia 3.3 — Enfoque: productiva
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria','Lengua Originaria','Práctica','Leemos un texto informativo sobre ''La llama y su importancia'' en quechua. Identificamos los datos importantes.','40 min', v_cont3) RETURNING id INTO v_p9;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria','Lengua Originaria','Teoría','Aprendemos a hacer un resumen: ¿qué dice el texto en pocas palabras? El docente nos enseña a identificar las ideas principales.','40 min', v_cont3) RETURNING id INTO v_t9;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria','Lengua Originaria','Producción','Escribimos un resumen de 4-5 oraciones en quechua del texto leído. Luego lo presentamos al grupo como si fuéramos maestros.','80 min', v_cont3) RETURNING id INTO v_pr9;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria','Lengua Originaria','Valoración','¿Quién hizo el mejor resumen? Reflexionamos: ¿para qué sirve resumir? ¿cómo nos ayuda a comprender mejor?','30 min', v_cont3) RETURNING id INTO v_v9;
  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
     requiere_salir_aula, fuera_aula_descripcion,
     practica_id, teoria_id, produccion_id, valoracion_id, recursos_sugeridos, criterios_sugeridos)
  VALUES (v_cont3,
    'Resumimos en quechua',
    'Lectura de texto informativo y producción de resumen.',
    'productiva', 4, 'basicos', 'bs_0_10', 9,
    false, NULL,
    v_p9, v_t9, v_pr9, v_v9, v_recs, v_cris3);

  -- ============================================================
  -- CONTENIDO 4: Proyecto final del año
  -- ============================================================
  INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador) VALUES
    ('Primaria','Lengua Originaria','2°',3,
     'Ñuqanchik sumaq yachay: festival del saber anual',
     'Los niños y niñas demuestran todos los aprendizajes del año en lengua quechua mediante un festival comunitario, presentando sus mejores producciones ante la comunidad educativa.',
     4, 4,'Educación intracultural e intercultural') RETURNING id INTO v_cont4;

  -- Secuencia 4.1 — Enfoque: productiva
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria','Lengua Originaria','Práctica','Revisamos nuestra carpeta de trabajos del año. Seleccionamos los mejores: textos, dibujos, el herbario, el libro viajero, el calendario.','40 min', v_cont4) RETURNING id INTO v_p10;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria','Lengua Originaria','Teoría','Planificamos la presentación: ¿quién va a narrar? ¿quién va a cantar? ¿quién va a presentar los textos? Asignamos roles con equidad.','40 min', v_cont4) RETURNING id INTO v_t10;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria','Lengua Originaria','Producción','Ensayamos la presentación completa: saludo en quechua, narración de un cuento, canción, presentación de trabajos escritos, despedida. Preparamos materiales.','80 min', v_cont4) RETURNING id INTO v_pr10;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria','Lengua Originaria','Valoración','Últimos ensajos. Nos damos ánimos: ''¡Ari, ñuqanchik atinchik!'' (¡Sí, nosotros podemos!).','30 min', v_cont4) RETURNING id INTO v_v10;
  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
     requiere_salir_aula, fuera_aula_descripcion,
     practica_id, teoria_id, produccion_id, valoracion_id, recursos_sugeridos, criterios_sugeridos)
  VALUES (v_cont4,
    'Seleccionamos y preparamos lo mejor',
    'Revisión de trabajos del año y planificación de la presentación.',
    'productiva', 4, 'basicos', 'bs_10_30', 11,
    false, NULL,
    v_p10, v_t10, v_pr10, v_v10, v_recs, v_cris4);

  -- Secuencia 4.2 — Enfoque: integrada
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria','Lengua Originaria','Práctica','Últimos detalles: decoramos el aula, invitamos a las familias, acomodamos los materiales, repasamos los saludos.','40 min', v_cont4) RETURNING id INTO v_p11;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria','Lengua Originaria','Teoría','Breve ensayo general. Practicamos la pronunciación y el volumen de voz. Recordamos que el público incluye abuelos que hablan quechua.','40 min', v_cont4) RETURNING id INTO v_t11;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria','Lengua Originaria','Producción','¡El gran día del festival! Presentamos todos los aprendizajes ante la comunidad: diálogos, cuentos, canciones, poemas, textos escritos, todo en quechua.','80 min', v_cont4) RETURNING id INTO v_pr11;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria','Lengua Originaria','Valoración','Los padres y abuelos nos felicitan. Recibimos aplausos. Nos llevamos un diploma: ''Allin yachakuq'' (Buen estudiante). ¡Qué orgullosos estamos!','30 min', v_cont4) RETURNING id INTO v_v11;
  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
     requiere_salir_aula, fuera_aula_descripcion,
     practica_id, teoria_id, produccion_id, valoracion_id, recursos_sugeridos, criterios_sugeridos)
  VALUES (v_cont4,
    'Festival del saber anual',
    'Presentación completa de aprendizajes ante la comunidad educativa.',
    'integrada', 4, 'basicos', 'bs_10_30', 11,
    false, NULL,
    v_p11, v_t11, v_pr11, v_v11, v_recs, v_cris4);

  -- Secuencia 4.3 — Enfoque: cultural
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria','Lengua Originaria','Práctica','Evaluamos el año: ¿qué aprendimos en cada trimestre? ¿cómo empezamos y cómo estamos ahora? Escribimos en el cuaderno.','40 min', v_cont4) RETURNING id INTO v_p12;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria','Lengua Originaria','Teoría','Reflexionamos: ¿qué queremos aprender el próximo año? ¿cómo podemos seguir practicando en casa? Comprometemos a seguir hablando quechua con la familia.','40 min', v_cont4) RETURNING id INTO v_t12;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria','Lengua Originaria','Producción','Escribimos un mensaje colectivo a la Pachamama y a los niños de 1°: ''Aprendan quechua, es parte de nuestra vida, es parte de nuestra identidad''. Lo firmamos con nuestros nombres en quechua.','80 min', v_cont4) RETURNING id INTO v_pr12;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria','Lengua Originaria','Valoración','Ceremonia de cierre del año: cada niño/a dice una palabra en quechua que llevará siempre. Nos abrazamos. Tupananchiskama.','30 min', v_cont4) RETURNING id INTO v_v12;
  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
     requiere_salir_aula, fuera_aula_descripcion,
     practica_id, teoria_id, produccion_id, valoracion_id, recursos_sugeridos, criterios_sugeridos)
  VALUES (v_cont4,
    'Nuestro mensaje final',
    'Reflexión del año, compromisos y ceremonia de cierre con la comunidad.',
    'cultural', 4, 'basicos', 'bs_0_10', 11,
    false, NULL,
    v_p12, v_t12, v_pr12, v_v12, v_recs, v_cris4);

END $seed$;
