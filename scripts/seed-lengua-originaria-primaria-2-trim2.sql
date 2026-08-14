-- CATÁLOGO: Lengua Originaria (Quechua) · Primaria · 2° · Trimestre 2 — 4 contenidos × 3 secuencias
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
                AND grado = '2°' AND trimestre = 2) THEN
    RAISE EXCEPTION 'Lengua Originaria · Primaria 2° · T2 ya está cargado; no se vuelve a sembrar.';
  END IF;
  -- ============================================================
  -- OBJETIVOS HOLÍSTICOS
  -- ============================================================
  INSERT INTO public.cat_objetivos_aprendizaje (nivel, area, grado, trimestre, num_pdc, texto, variante, ejes) VALUES
    ('Primaria','Lengua Originaria','2°',2,1,
     'Desarrollamos competencias comunicativas en quechua para describir el cuerpo humano, la salud y los alimentos, integrando conocimientos sobre la alimentación sana y la medicina ancestral andina.',
     1, ARRAY['Educación intracultural e intercultural']) RETURNING id INTO v_obj1;
  INSERT INTO public.cat_objetivos_aprendizaje (nivel, area, grado, trimestre, num_pdc, texto, variante, ejes) VALUES
    ('Primaria','Lengua Originaria','2°',2,2,
     'Fortalecemos la producción de textos narrativos y descriptivos en quechua sobre la naturaleza y el entorno, promoviendo la creatividad y el cuidado del medio ambiente.',
     2, ARRAY['Educación productiva territorial']) RETURNING id INTO v_obj2;
  INSERT INTO public.cat_objetivos_aprendizaje (nivel, area, grado, trimestre, num_pdc, texto, variante, ejes) VALUES
    ('Primaria','Lengua Originaria','2°',2,3,
     'Recuperamos los saberes sobre el clima, las estaciones y su influencia en la vida comunitaria, expresándolos en quechua con mayor complejidad y vocabulario específico.',
     3, ARRAY['Educación productiva territorial']) RETURNING id INTO v_obj3;
  INSERT INTO public.cat_objetivos_aprendizaje (nivel, area, grado, trimestre, num_pdc, texto, variante, ejes) VALUES
    ('Primaria','Lengua Originaria','2°',2,NULL,
     'Construimos un proyecto comunicativo en quechua sobre la vida en la comunidad, integrando todos los aprendizajes del semestre para presentar ante las familias y la comunidad educativa.',
     1, ARRAY['Educación intracultural e intercultural']) RETURNING id INTO v_obj4;

  -- ============================================================
  -- CRITERIOS DE EVALUACIÓN
  -- ============================================================
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Lengua Originaria','SER','Muestra interés por aprender vocabulario sobre el cuerpo y la salud en quechua, valorando la medicina ancestral y la alimentación saludable.','actitudinal') RETURNING id INTO v_cri_ser1;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Lengua Originaria','SABER','Identifica y utiliza vocabulario del cuerpo humano (uma, kunka, sunqo, chaki), enfermedades comunes y alimentos saludables en quechua.','conceptual') RETURNING id INTO v_cri_sab1;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Lengua Originaria','HACER','Construye descripciones y diálogos en quechua sobre el cuidado del cuerpo y la alimentación, con coherencia y vocabulario apropiado.','procedimental') RETURNING id INTO v_cri_hac1;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Lengua Originaria','SER','Valora la escritura como medio para expresar sentimientos y describir el entorno, demostrando dedicación y cuidado en sus producciones.','actitudinal') RETURNING id INTO v_cri_ser2;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Lengua Originaria','SABER','Reconoce las características de un texto descriptivo y narrativo en quechua, organizando las ideas con lógica y coherencia.','conceptual') RETURNING id INTO v_cri_sab2;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Lengua Originaria','HACER','Produce textos descriptivos y narrativos cortos en quechua, utilizando conectores y vocabulario variado.','procedimental') RETURNING id INTO v_cri_hac2;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Lengua Originaria','SER','Respeta y valora los saberes ancestrales sobre el clima y las estaciones, reconociendo su importancia para la vida comunitaria.','actitudinal') RETURNING id INTO v_cri_ser3;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Lengua Originaria','SABER','Identifica los fenómenos climáticos (para, lasta, wayra, riti) y los asocia con las estaciones y actividades agrícolas en quechua.','conceptual') RETURNING id INTO v_cri_sab3;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Lengua Originaria','HACER','Describe el clima y su influencia en la vida comunitaria utilizando vocabulario en quechua con oraciones completas.','procedimental') RETURNING id INTO v_cri_hac3;
  -- Criterios para Contenido 4
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Lengua Originaria','SER','Muestra orgullo por su comunidad y seguridad al presentar en quechua su proyecto ante los demás.','actitudinal') RETURNING id INTO v_cri_ser4;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Lengua Originaria','SABER','Integra el vocabulario y las estructuras del semestre (cuerpo y salud, naturaleza, clima) para describir en quechua la vida de su comunidad.','conceptual') RETURNING id INTO v_cri_sab4;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Lengua Originaria','HACER','Elabora y expone un proyecto comunicativo en quechua combinando texto escrito, imágenes y exposición oral.','procedimental') RETURNING id INTO v_cri_hac4;

  -- ============================================================
  -- RECURSOS DIDÁCTICOS
  -- ============================================================
  INSERT INTO public.cat_recursos_didacticos (area, nivel, tipo, titulo, descripcion, autor, anio) VALUES
    ('Lengua Originaria','Primaria','texto','Cartilla del Cuerpo Humano en Quechua','Cartilla ilustrada con las partes del cuerpo, órganos y vocabulario de salud en quechua, con actividades de relación.','Ministerio de Educación - EIB',2024) RETURNING id INTO v_rec1;
  INSERT INTO public.cat_recursos_didacticos (area, nivel, tipo, titulo, descripcion, autor, anio) VALUES
    ('Lengua Originaria','Primaria','material','Muñeco articulado para enseñar el cuerpo','Muñeco de cartón articulado donde los niños identifican las partes del cuerpo en quechua.','Elaboración docente',2025) RETURNING id INTO v_rec2;
  INSERT INTO public.cat_recursos_didacticos (area, nivel, tipo, titulo, descripcion, autor, anio) VALUES
    ('Lengua Originaria','Primaria','texto','Libro "Nuestra naturaleza andina"','Libro de lectura en quechua con descripciones del paisaje, flora y fauna andina.','IBCE',2024) RETURNING id INTO v_rec3;
  INSERT INTO public.cat_recursos_didacticos (area, nivel, tipo, titulo, descripcion, autor, anio) VALUES
    ('Lengua Originaria','Primaria','digital','Audio "Diálogos sobre el clima en quechua"','Grabación con conversaciones sobre el clima, las estaciones y las actividades agrícolas.','Ayllu Educativo',2024) RETURNING id INTO v_rec4;
  INSERT INTO public.cat_recursos_didacticos (area, nivel, tipo, titulo, descripcion, autor, anio) VALUES
    ('Lengua Originaria','Primaria','video','Video "Alimentos ancestrales de los Andes"','Documental corto sobre los alimentos andinos: quinua, maca, tarwi, papalisa, con vocabulario en quechua.','Ministerio de Educación',2024) RETURNING id INTO v_rec5;
  INSERT INTO public.cat_recursos_didacticos (area, nivel, tipo, titulo, descripcion, autor, anio) VALUES
    ('Lengua Originaria','Primaria','juego','Cartas "Alimento-Salud-Quechua"','Juego de cartas para asociar alimentos con sus beneficios y su nombre en quechua.','CEPILAR',2025) RETURNING id INTO v_rec6;
  INSERT INTO public.cat_recursos_didacticos (area, nivel, tipo, titulo, descripcion, autor, anio) VALUES
    ('Lengua Originaria','Primaria','recurso_natural','Plantas medicinales del entorno local','Muestras de plantas medicinales (manzanilla, muña, cedrón) recolectadas con permiso para trabajar vocabulario.','Comunidad escolar',2025) RETURNING id INTO v_rec7;

  v_recs := ARRAY[v_rec1, v_rec2, v_rec3, v_rec4, v_rec5, v_rec6, v_rec7];
  v_cris1 := ARRAY[v_cri_ser1, v_cri_sab1, v_cri_hac1];
  v_cris2 := ARRAY[v_cri_ser2, v_cri_sab2, v_cri_hac2];
  v_cris3 := ARRAY[v_cri_ser3, v_cri_sab3, v_cri_hac3];
  v_cris4 := ARRAY[v_cri_ser4, v_cri_sab4, v_cri_hac4];

  -- ============================================================
  -- CONTENIDO 1: El cuerpo humano y la salud en quechua
  -- ============================================================
  INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador) VALUES
    ('Primaria','Lengua Originaria','2°',2,
     'Kawsay wasi: el cuerpo y la salud en quechua',
     'Los niños y niñas aprenden vocabulario en quechua sobre el cuerpo humano, las enfermedades comunes y la alimentación saludable, integrando conocimientos sobre la medicina ancestral y el cuidado personal.',
     1, 4,'Educación intracultural e intercultural') RETURNING id INTO v_cont1;

  -- Secuencia 1.1 — Enfoque: material_concreto
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria','Lengua Originaria','Práctica','Con el muñeco articulado, identificamos las partes del cuerpo: uma (cabeza), kunka (cuello), maki (mano), chaki (pie), ñawi (ojo), simi (boca). Cada niño/a señala y nombra.','40 min', v_cont1) RETURNING id INTO v_p1;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria','Lengua Originaria','Teoría','Ampliamos el vocabulario: sunqo (corazón), wiksa (estómago), rikra (hombro), muñeca (muñeca). Reflexionamos: ¿por qué es importante conocer nuestro cuerpo?','40 min', v_cont1) RETURNING id INTO v_t1;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria','Lengua Originaria','Producción','En parejas, uno señala una parte del cuerpo y el otro dice el nombre en quechua. Luego dibujamos el cuerpo humano y etiquetamos al menos 8 partes en quechua.','80 min', v_cont1) RETURNING id INTO v_pr1;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria','Lengua Originaria','Valoración','Compartimos nuestros dibujos. El docente felicita el esfuerzo. Nos preguntamos: ¿qué parte fue más fácil de recordar?','30 min', v_cont1) RETURNING id INTO v_v1;
  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
     requiere_salir_aula, fuera_aula_descripcion,
     practica_id, teoria_id, produccion_id, valoracion_id, recursos_sugeridos, criterios_sugeridos)
  VALUES (v_cont1,
    'Nombramos el cuerpo con el muñeco',
    'Identificación de partes del cuerpo con material concreto y dibujo etiquetado.',
    'material_concreto', 4, 'basicos', 'bs_10_30', 6,
    false, NULL,
    v_p1, v_t1, v_pr1, v_v1, v_recs, v_cris1);

  -- Secuencia 1.2 — Enfoque: investigativa
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria','Lengua Originaria','Práctica','Preguntamos en casa: ¿qué plantas medicinales usan en tu familia? ¿para qué sirven? Traemos la información y las plantas si es posible.','40 min', v_cont1) RETURNING id INTO v_p2;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria','Lengua Originaria','Teoría','Compartimos lo investigado. Aprendemos: muña (para el estómago), manzanilla (para los nervios), cedrón (para el resfrío). Relacionamos cada planta con la parte del cuerpo que ayuda.','40 min', v_cont1) RETURNING id INTO v_t2;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria','Lengua Originaria','Producción','Creamos un ''Herbario medicinal escolar'' en quechua: cada niño/a pega una hoja/planta y escribe el nombre y su uso en quechua.','80 min', v_cont1) RETURNING id INTO v_pr2;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria','Lengua Originaria','Valoración','Presentamos el herbario. Reflexionamos: ¿qué sabiduría tienen nuestros abuelos? ¿cómo podemos seguir aprendiendo?','30 min', v_cont1) RETURNING id INTO v_v2;
  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
     requiere_salir_aula, fuera_aula_descripcion,
     practica_id, teoria_id, produccion_id, valoracion_id, recursos_sugeridos, criterios_sugeridos)
  VALUES (v_cont1,
    'Investigamos plantas medicinales',
    'Investigación familiar y creación de herbario con vocabulario medicinal.',
    'investigativa', 4, 'naturales', 'bs_0_10', 6,
    false, NULL,
    v_p2, v_t2, v_pr2, v_v2, v_recs, v_cris1);

  -- Secuencia 1.3 — Enfoque: productiva
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria','Lengua Originaria','Práctica','Vemos el video "Alimentos ancestrales de los Andes". Identificamos los alimentos y sus beneficios para la salud.','40 min', v_cont1) RETURNING id INTO v_p3;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria','Lengua Originaria','Teoría','Aprendemos: kinwa (quinua), maca, tarwi, papalisa. Reflexionamos: ¿qué alimentos ancestrales comemos en casa? ¿son saludables?','40 min', v_cont1) RETURNING id INTO v_t3;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria','Lengua Originaria','Producción','Jugamos con las cartas "Alimento-Salud-Quechua": formamos oraciones como ''Kinwa allin sunqopaq'' (La quinua es buena para el corazón). Escribimos al menos 3.','80 min', v_cont1) RETURNING id INTO v_pr3;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria','Lengua Originaria','Valoración','Compartimos nuestras oraciones. Reflexionamos sobre la importancia de una alimentación sana con productos de la tierra.','30 min', v_cont1) RETURNING id INTO v_v3;
  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
     requiere_salir_aula, fuera_aula_descripcion,
     practica_id, teoria_id, produccion_id, valoracion_id, recursos_sugeridos, criterios_sugeridos)
  VALUES (v_cont1,
    'Alimentos sanos, cuerpo sano',
    'Asociación de alimentos con beneficios y producción de oraciones.',
    'productiva', 4, 'mixto', 'bs_0_10', 6,
    false, NULL,
    v_p3, v_t3, v_pr3, v_v3, v_recs, v_cris1);

  -- ============================================================
  -- CONTENIDO 2: Descripciones del entorno natural
  -- ============================================================
  INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador) VALUES
    ('Primaria','Lengua Originaria','2°',2,
     'Pachamama y sach''a: describimos la naturaleza',
     'Los niños y niñas desarrollan habilidades para describir en quechua el entorno natural: montañas, ríos, flora y fauna, produciendo textos descriptivos y narrativos con vocabulario apropiado.',
     2, 4,'Educación productiva territorial') RETURNING id INTO v_cont2;

  -- Secuencia 2.1 — Enfoque: cultural
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria','Lengua Originaria','Práctica','Salimos al patio y observamos el paisaje: ¿qué montañas vemos? ¿hay ríos? ¿qué plantas y animales hay? Anotamos en quechua con apoyo.','40 min', v_cont2) RETURNING id INTO v_p4;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria','Lengua Originaria','Teoría','Aprendemos vocabulario: urqu (montaña), mayu (río), qucha (laguna), sach''a (árbol), wayta (flor), q''omer (verde), parqa (cerro). Reflexionamos: ¿por qué amamos nuestra tierra?','40 min', v_cont2) RETURNING id INTO v_t4;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria','Lengua Originaria','Producción','Escribimos una descripción de 5-6 oraciones sobre ''Nuestro paisaje'' en quechua: qué vemos, qué colores, qué sientes.','80 min', v_cont2) RETURNING id INTO v_pr4;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria','Lengua Originaria','Valoración','Leemos nuestras descripciones al curso. El docente destaca el uso del vocabulario nuevo. Compartimos lo que más nos gustó escribir.','30 min', v_cont2) RETURNING id INTO v_v4;
  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
     requiere_salir_aula, fuera_aula_descripcion,
     practica_id, teoria_id, produccion_id, valoracion_id, recursos_sugeridos, criterios_sugeridos)
  VALUES (v_cont2,
    'Describimos nuestro paisaje',
    'Observación del entorno y producción de texto descriptivo en quechua.',
    'cultural', 4, 'basicos', 'bs_0_10', 6,
    true, 'Salida al patio o alrededores de la escuela para observar el paisaje.',
    v_p4, v_t4, v_pr4, v_v4, v_recs, v_cris2);

  -- Secuencia 2.2 — Enfoque: lúdica
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria','Lengua Originaria','Práctica','Jugamos "Adivina el paisaje": el docente describe un lugar en quechua y los niños adivinan: ''Hatun urqu, parwayu, q''omer sach''a'' (montaña grande, flores, árboles verdes).','40 min', v_cont2) RETURNING id INTO v_p5;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria','Lengua Originaria','Teoría','Reflexionamos: ¿qué palabras nos ayudaron a adivinar? Practicamos las descripciones. Aprendemos adjetivos: hatun (grande), uchuy (chico), suni (largo), huch''uy (corto).','40 min', v_cont2) RETURNING id INTO v_t5;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria','Lengua Originaria','Producción','En grupos, elegimos un lugar (el río, la montaña, la laguna) y escribimos un poema corto (4 líneas) en quechua describiéndolo.','80 min', v_cont2) RETURNING id INTO v_pr5;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria','Lengua Originaria','Valoración','Recitamos nuestros poemas al curso. ¿Qué palabras bonitas usamos? Reflexionamos sobre la belleza de nuestra tierra.','30 min', v_cont2) RETURNING id INTO v_v5;
  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
     requiere_salir_aula, fuera_aula_descripcion,
     practica_id, teoria_id, produccion_id, valoracion_id, recursos_sugeridos, criterios_sugeridos)
  VALUES (v_cont2,
    'Escribimos poemas sobre la tierra',
    'Juego adivinatorio y producción poética breve en quechua.',
    'ludica', 4, 'basicos', 'bs_0_10', 6,
    false, NULL,
    v_p5, v_t5, v_pr5, v_v5, v_recs, v_cris2);

  -- Secuencia 2.3 — Enfoque: productiva
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria','Lengua Originaria','Práctica','Leemos del libro "Nuestra naturaleza andina" una descripción del paisaje. Identificamos las palabras clave.','40 min', v_cont2) RETURNING id INTO v_p6;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria','Lengua Originaria','Teoría','Analizamos la estructura del texto: ¿cómo empieza? ¿qué describe primero? ¿cómo termina? El docente enseña conectores: ''chaypi'' (allí), ''chaypim'' (ahí está), ''hinaspa'' (luego).','40 min', v_cont2) RETURNING id INTO v_t6;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria','Lengua Originaria','Producción','Escribimos un texto más largo (8-10 líneas) describiendo ''Mi lugar favorito de la comunidad'' en quechua, usando los conectores aprendidos.','80 min', v_cont2) RETURNING id INTO v_pr6;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria','Lengua Originaria','Valoración','Intercambiamos textos con un compañero/a y sugerimos mejoras con respeto. Revisamos y entregamos la versión final.','30 min', v_cont2) RETURNING id INTO v_v6;
  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
     requiere_salir_aula, fuera_aula_descripcion,
     practica_id, teoria_id, produccion_id, valoracion_id, recursos_sugeridos, criterios_sugeridos)
  VALUES (v_cont2,
    'Mi lugar favorito en quechua',
    'Lectura modelo y producción escrita de texto descriptivo con conectores.',
    'productiva', 4, 'basicos', 'bs_0_10', 6,
    false, NULL,
    v_p6, v_t6, v_pr6, v_v6, v_recs, v_cris2);

  -- ============================================================
  -- CONTENIDO 3: El clima y las estaciones
  -- ============================================================
  INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador) VALUES
    ('Primaria','Lengua Originaria','2°',2,
     'Wayra, para, riti: el clima en quechua',
     'Los niños y niñas comprenden y expresan en quechua los fenómenos climáticos y su relación con las estaciones y actividades agrícolas, desarrollando mayor complejidad lingüística.',
     3, 4,'Educación productiva territorial') RETURNING id INTO v_cont3;

  -- Secuencia 3.1 — Enfoque: investigativa
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria','Lengua Originaria','Práctica','Observamos por la ventana: ¿qué tiempo hace hoy? ¿Sol, lluvia, nieve, viento? Anotamos en nuestro cuaderno de observaciones.','40 min', v_cont3) RETURNING id INTO v_p7;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria','Lengua Originaria','Teoría','Aprendemos vocabulario: para (lluvia), wayra (viento), riti (nieve), inti (sol), p''uyu (nube), lasta (granizo). Escuchamos el audio "Diálogos sobre el clima en quechua".','40 min', v_cont3) RETURNING id INTO v_t7;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria','Lengua Originaria','Producción','Creamos un "Diario del clima" en quechua: durante una semana, cada día registramos el clima con una oración: ''Para kachkan'' (Está lloviendo), ''Inti kachkan'' (Está soleado).','80 min', v_cont3) RETURNING id INTO v_pr7;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria','Lengua Originaria','Valoración','Compartimos nuestros registros. Reflexionamos: ¿qué tiempo predominó esta semana? ¿Cómo afecta el clima a nuestra vida?','30 min', v_cont3) RETURNING id INTO v_v7;
  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
     requiere_salir_aula, fuera_aula_descripcion,
     practica_id, teoria_id, produccion_id, valoracion_id, recursos_sugeridos, criterios_sugeridos)
  VALUES (v_cont3,
    'Registramos el clima en quechua',
    'Observación diaria y registro del clima con oraciones en quechua.',
    'investigativa', 4, 'basicos', 'bs_0_10', 6,
    false, NULL,
    v_p7, v_t7, v_pr7, v_v7, v_recs, v_cris3);

  -- Secuencia 3.2 — Enfoque: cultural
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria','Lengua Originaria','Práctica','Invitamos a un agricultor/a de la comunidad. Nos explica qué actividades hace según el clima: cuándo siembra, cuándo cosecha, cómo predice el tiempo.','40 min', v_cont3) RETURNING id INTO v_p8;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria','Lengua Originaria','Teoría','Reflexionamos: el clima determina la vida en el campo. Aprendemos expresiones: ''Para kaptin yapuy'' (Cuando llueve, siembra), ''Riti kaptin waqaychay'' (Cuando nieva, protege).','40 min', v_cont3) RETURNING id INTO v_t8;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria','Lengua Originaria','Producción','En grupos, creamos un "Calendario climático-agrícola" en quechua: los meses del año con su clima y actividad principal en quechua.','80 min', v_cont3) RETURNING id INTO v_pr8;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria','Lengua Originaria','Valoración','Presentamos el calendario. Agradecemos al agricultor: ''Sulpayki, yachachiwanki'' (Gracias, nos enseñas). Reflexionamos sobre la sabiduría campesina.','30 min', v_cont3) RETURNING id INTO v_v8;
  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
     requiere_salir_aula, fuera_aula_descripcion,
     practica_id, teoria_id, produccion_id, valoracion_id, recursos_sugeridos, criterios_sugeridos)
  VALUES (v_cont3,
    'El calendario del agricultor',
    'Visita de un productor y elaboración de calendario climático-agrícola.',
    'cultural', 4, 'basicos', 'bs_0_10', 6,
    false, NULL,
    v_p8, v_t8, v_pr8, v_v8, v_recs, v_cris3);

  -- Secuencia 3.3 — Enfoque: lúdica
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria','Lengua Originaria','Práctica','Jugamos "Memoria del clima": tarjetas con imágenes de fenómenos climáticos y sus nombres en quechua. Buscamos los pares y decimos la palabra en voz alta.','40 min', v_cont3) RETURNING id INTO v_p9;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria','Lengua Originaria','Teoría','Reflexionamos: ¿qué tiempo hace en cada estación? Practicamos oraciones: ''Junio wayra kachkan'' (En junio hay viento), ''Enero para kachkan'' (En enero llueve).','40 min', v_cont3) RETURNING id INTO v_t9;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria','Lengua Originaria','Producción','Jugamos "El pronóstico del tiempo en quechua": cada día un niño/a es el "hombre del tiempo" y presenta el clima al curso en quechua.','80 min', v_cont3) RETURNING id INTO v_pr9;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria','Lengua Originaria','Valoración','¿Quién fue el mejor pronosticador? Reflexionamos: ¿para qué sirve saber el clima? Continuamos el juego todos los días.','30 min', v_cont3) RETURNING id INTO v_v9;
  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
     requiere_salir_aula, fuera_aula_descripcion,
     practica_id, teoria_id, produccion_id, valoracion_id, recursos_sugeridos, criterios_sugeridos)
  VALUES (v_cont3,
    'El pronóstico del tiempo en quechua',
    'Juegos de memoria y simulación de pronóstico meteorológico.',
    'ludica', 4, 'basicos', 'bs_0_10', 6,
    false, NULL,
    v_p9, v_t9, v_pr9, v_v9, v_recs, v_cris3);

  -- ============================================================
  -- CONTENIDO 4: Proyecto integrador del semestre
  -- ============================================================
  INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador) VALUES
    ('Primaria','Lengua Originaria','2°',2,
     'Ñuqanchikpa kawsaynin: presentamos nuestra vida en quechua',
     'Los niños y niñas integran los aprendizajes del semestre presentando un proyecto comunicativo en quechua sobre la vida en su comunidad, demostrando avances en oralidad, escritura y cultura.',
     4, 4,'Educación intracultural e intercultural') RETURNING id INTO v_cont4;

  -- Secuencia 4.1 — Enfoque: productiva
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria','Lengua Originaria','Práctica','Recordamos todo lo aprendido este semestre: saludos, oficios, colores, cuerpo, salud, naturaleza, clima. Elegimos qué queremos presentar.','40 min', v_cont4) RETURNING id INTO v_p10;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria','Lengua Originaria','Teoría','Reflexionamos: ¿cómo organizamos una presentación? El docente explica los pasos: saludo, introducción, desarrollo, cierre. Ensayamos el saludo en quechua.','40 min', v_cont4) RETURNING id INTO v_t10;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria','Lengua Originaria','Producción','En grupos, preparamos una presentación: ''Nuestra vida en la comunidad''. Incluye: saludo, descripción del paisaje, clima, actividades, despedida. Ensayamos.','80 min', v_cont4) RETURNING id INTO v_pr10;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria','Lengua Originaria','Valoración','Ensayo general. Damos sugerencias amables a los otros grupos. Últimos ajustes.','30 min', v_cont4) RETURNING id INTO v_v10;
  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
     requiere_salir_aula, fuera_aula_descripcion,
     practica_id, teoria_id, produccion_id, valoracion_id, recursos_sugeridos, criterios_sugeridos)
  VALUES (v_cont4,
    'Preparamos nuestra presentación',
    'Organización y ensayo de la presentación integradora del semestre.',
    'productiva', 4, 'basicos', 'bs_10_30', 6,
    false, NULL,
    v_p10, v_t10, v_pr10, v_v10, v_recs, v_cris4);

  -- Secuencia 4.2 — Enfoque: integrada
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria','Lengua Originaria','Práctica','Últimos detalles: acomodamos los materiales, repartimos los roles, decoramos con los trabajos del semestre.','40 min', v_cont4) RETURNING id INTO v_p11;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria','Lengua Originaria','Teoría','Breve ensayo general: cada grupo presenta su parte. Practicamos la pronunciación y el volumen de voz.','40 min', v_cont4) RETURNING id INTO v_t11;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria','Lengua Originaria','Producción','¡Llegó el día! Presentamos nuestras producciones ante los padres, abuelos y la comunidad. Cada grupo expone su parte en quechua.','80 min', v_cont4) RETURNING id INTO v_pr11;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria','Lengua Originaria','Valoración','Los padres comentan lo que vieron. Recibimos aplausos. Nos llevamos un diploma: ''Allin yachakuq'' (Buen estudiante). ¡Estamos orgullosos!','30 min', v_cont4) RETURNING id INTO v_v11;
  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
     requiere_salir_aula, fuera_aula_descripcion,
     practica_id, teoria_id, produccion_id, valoracion_id, recursos_sugeridos, criterios_sugeridos)
  VALUES (v_cont4,
    'Presentamos nuestra vida a la comunidad',
    'Presentación pública de proyectos ante la comunidad educativa.',
    'integrada', 4, 'basicos', 'bs_10_30', 6,
    false, NULL,
    v_p11, v_t11, v_pr11, v_v11, v_recs, v_cris4);

  -- Secuencia 4.3 — Enfoque: cultural
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria','Lengua Originaria','Práctica','Evaluamos juntos qué aprendimos en cada trimestre. Recordamos: T1 diálogos y escritura, T2 cuerpo y naturaleza.','40 min', v_cont4) RETURNING id INTO v_p12;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria','Lengua Originaria','Teoría','Reflexionamos: ¿qué queremos seguir aprendiendo? ¿qué nos costó más? Escribimos un mensaje colectivo a los niños de 3°: ''Hermanos, el quechua es hermoso''.','40 min', v_cont4) RETURNING id INTO v_t12;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria','Lengua Originaria','Producción','Escribimos una carta colectiva a la Pachamama agradeciendo lo aprendido. La firmamos y la colgamos en el aula.','80 min', v_cont4) RETURNING id INTO v_pr12;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria','Lengua Originaria','Valoración','Ceremonia de cierre: cada niño/a dice una palabra en quechua que llevará siempre. Nos abrazamos. Tupananchiskama.','30 min', v_cont4) RETURNING id INTO v_v12;
  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
     requiere_salir_aula, fuera_aula_descripcion,
     practica_id, teoria_id, produccion_id, valoracion_id, recursos_sugeridos, criterios_sugeridos)
  VALUES (v_cont4,
    'Nuestro mensaje a la Pachamama',
    'Reflexión final, carta colectiva y ceremonia de cierre del semestre.',
    'cultural', 4, 'basicos', 'bs_0_10', 6,
    false, NULL,
    v_p12, v_t12, v_pr12, v_v12, v_recs, v_cris4);

END $seed$;
