-- CATÁLOGO: Lengua Originaria (Quechua) · Primaria · 2° · Trimestre 1 — 4 contenidos × 3 secuencias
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
                AND grado = '2°' AND trimestre = 1) THEN
    RAISE EXCEPTION 'Lengua Originaria · Primaria 2° · T1 ya está cargado; no se vuelve a sembrar.';
  END IF;
  -- ============================================================
  -- OBJETIVOS HOLÍSTICOS
  -- ============================================================
  INSERT INTO public.cat_objetivos_aprendizaje (nivel, area, grado, trimestre, num_pdc, texto, variante, ejes) VALUES
    ('Primaria','Lengua Originaria','2°',1,1,
     'Desarrollamos habilidades comunicativas intermedias en quechua mediante diálogos extendidos, descripciones y narraciones cortas, fortaleciendo la oralidad y la comprensión en contextos familiares y comunitarios con mayor fluidez.',
     1, ARRAY['Educación intracultural e intercultural']) RETURNING id INTO v_obj1;
  INSERT INTO public.cat_objetivos_aprendizaje (nivel, area, grado, trimestre, num_pdc, texto, variante, ejes) VALUES
    ('Primaria','Lengua Originaria','2°',1,2,
     'Fortalecemos la escritura en quechua mediante la producción de oraciones simples y textos cortos, consolidando el conocimiento del alfabeto y ampliando el vocabulario sobre oficios, colores y emociones.',
     2, ARRAY['Educación intracultural e intercultural']) RETURNING id INTO v_obj2;
  INSERT INTO public.cat_objetivos_aprendizaje (nivel, area, grado, trimestre, num_pdc, texto, variante, ejes) VALUES
    ('Primaria','Lengua Originaria','2°',1,3,
     'Construimos capacidades para narrar y escuchar relatos de la tradición oral quechua, identificando la estructura narrativa y los valores culturales transmitidos, promoviendo el respeto por la palabra de los mayores.',
     3, ARRAY['Educación intracultural e intercultural']) RETURNING id INTO v_obj3;
  INSERT INTO public.cat_objetivos_aprendizaje (nivel, area, grado, trimestre, num_pdc, texto, variante, ejes) VALUES
    ('Primaria','Lengua Originaria','2°',1,NULL,
     'Recuperamos los saberes sobre el cuidado del agua y la tierra expresándolos en quechua, desarrollando actitudes de responsabilidad, reciprocidad y compromiso con la Pachamama en la vida cotidiana.',
     1, ARRAY['Educación productiva territorial']) RETURNING id INTO v_obj4;

  -- ============================================================
  -- CRITERIOS DE EVALUACIÓN
  -- ============================================================
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Lengua Originaria','SER','Demuestra respeto y confianza al comunicarse oralmente en quechua, participando con seguridad en diálogos y exposiciones frente al grupo.','actitudinal') RETURNING id INTO v_cri_ser1;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Lengua Originaria','SABER','Identifica y utiliza vocabulario más amplio en quechua: oficios (yachachiq, wayk''u, jampiq), colores (puka, q''illu, yana, yuraq, anqas) y emociones (kusiy, llakiy, phiñakuy).','conceptual') RETURNING id INTO v_cri_sab1;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Lengua Originaria','HACER','Construye y expone oraciones completas en quechua utilizando el vocabulario aprendido, con pronunciación y entonación adecuadas.','procedimental') RETURNING id INTO v_cri_hac1;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Lengua Originaria','SER','Valora la escritura en quechua como herramienta para preservar y transmitir los saberes de la comunidad, mostrando cuidado y dedicación en sus textos.','actitudinal') RETURNING id INTO v_cri_ser2;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Lengua Originaria','SABER','Reconoce las partes de una oración simple en quechua (sujeto, verbo, complemento) y escribe correctamente palabras con combinaciones silábicas.','conceptual') RETURNING id INTO v_cri_sab2;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Lengua Originaria','HACER','Produce oraciones y textos cortos (4-6 líneas) en quechua con sentido completo, respetando las convenciones ortográficas aprendidas.','procedimental') RETURNING id INTO v_cri_hac2;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Lengua Originaria','SER','Escucha con atención y respeto los relatos de los abuelos y sabios de la comunidad, valorando la tradición oral como fuente de sabiduría.','actitudinal') RETURNING id INTO v_cri_ser3;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Lengua Originaria','SABER','Identifica los elementos del relato: personajes, escenario, problema y desenlace, así como los valores culturales transmitidos.','conceptual') RETURNING id INTO v_cri_sab3;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Lengua Originaria','HACER','Narra relatos cortos en quechua respetando la estructura narrativa, con voz clara y gestos apropiados.','procedimental') RETURNING id INTO v_cri_hac3;
  -- Criterios para Contenido 4
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Lengua Originaria','SER','Demuestra compromiso con el cuidado del agua y la tierra, participando en acciones concretas dentro de la escuela y la comunidad.','actitudinal') RETURNING id INTO v_cri_ser4;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Lengua Originaria','SABER','Identifica problemas ambientales de su comunidad y los nombra en quechua, reconociendo el vocabulario del agua, la tierra y su cuidado.','conceptual') RETURNING id INTO v_cri_sab4;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Lengua Originaria','HACER','Propone y explica en quechua, con oraciones completas, soluciones sencillas a un problema ambiental de su entorno.','procedimental') RETURNING id INTO v_cri_hac4;

  -- ============================================================
  -- RECURSOS DIDÁCTICOS
  -- ============================================================
  INSERT INTO public.cat_recursos_didacticos (area, nivel, tipo, titulo, descripcion, autor, anio) VALUES
    ('Lengua Originaria','Primaria','texto','Cuaderno de Lengua Quechua 2°','Cuaderno de trabajo con ejercicios de escritura, vocabulario y actividades comunicativas para segundo grado.','Ministerio de Educación',2025) RETURNING id INTO v_rec1;
  INSERT INTO public.cat_recursos_didacticos (area, nivel, tipo, titulo, descripcion, autor, anio) VALUES
    ('Lengua Originaria','Primaria','digital','Diálogos en quechua - nivel intermedio','Grabación con conversaciones más extensas: presentación, preguntas, descripciones y opiniones en quechua.','IBCE',2024) RETURNING id INTO v_rec2;
  INSERT INTO public.cat_recursos_didacticos (area, nivel, tipo, titulo, descripcion, autor, anio) VALUES
    ('Lengua Originaria','Primaria','material','Láminas de oficios y colores en quechua','Láminas plastificadas con ilustraciones de oficios tradicionales y colores con su nombre en quechua.','CEPILAR',2024) RETURNING id INTO v_rec3;
  INSERT INTO public.cat_recursos_didacticos (area, nivel, tipo, titulo, descripcion, autor, anio) VALUES
    ('Lengua Originaria','Primaria','juego','Dado de oraciones en quechua','Dado con palabras que los niños combinan para formar oraciones completas en quechua.','Elaboración docente',2025) RETURNING id INTO v_rec4;
  INSERT INTO public.cat_recursos_didacticos (area, nivel, tipo, titulo, descripcion, autor, anio) VALUES
    ('Lengua Originaria','Primaria','texto','Colección de relatos quechua para niños','Libro con cuentos y relatos de la tradición oral andina, adaptados para niños de segundo grado.','PROEIB-Andes',2024) RETURNING id INTO v_rec5;
  INSERT INTO public.cat_recursos_didacticos (area, nivel, tipo, titulo, descripcion, autor, anio) VALUES
    ('Lengua Originaria','Primaria','video','Video "Oficios tradicionales de mi comunidad"','Video documental corto sobre los oficios tradicionales en comunidades andinas, narrado en quechua.','Ministerio de Educación',2024) RETURNING id INTO v_rec6;
  INSERT INTO public.cat_recursos_didacticos (area, nivel, tipo, titulo, descripcion, autor, anio) VALUES
    ('Lengua Originaria','Primaria','digital','Software "QuechuaYachay 2" - interactivo','Programa interactivo con juegos de formación de oraciones, vocabulario y comprensión auditiva para 2°.','EduMaestro',2025) RETURNING id INTO v_rec7;
  INSERT INTO public.cat_recursos_didacticos (area, nivel, tipo, titulo, descripcion, autor, anio) VALUES
    ('Lengua Originaria','Primaria','recurso_natural','Elementos del entorno para describir','Objetos del aula y del patio (tierra, piedras, plantas, telas de colores) para practicar descripciones en quechua.','Recurso del entorno',2025) RETURNING id INTO v_rec8;

  v_recs := ARRAY[v_rec1, v_rec2, v_rec3, v_rec4, v_rec5, v_rec6, v_rec7, v_rec8];
  v_cris1 := ARRAY[v_cri_ser1, v_cri_sab1, v_cri_hac1];
  v_cris2 := ARRAY[v_cri_ser2, v_cri_sab2, v_cri_hac2];
  v_cris3 := ARRAY[v_cri_ser3, v_cri_sab3, v_cri_hac3];
  v_cris4 := ARRAY[v_cri_ser4, v_cri_sab4, v_cri_hac4];

  -- ============================================================
  -- CONTENIDO 1: Diálogos y descripciones en quechua
  -- ============================================================
  INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador) VALUES
    ('Primaria','Lengua Originaria','2°',1,
     'Rimaykuy: diálogos y descripciones en quechua',
     'Los niños y niñas amplían su vocabulario en quechua mediante diálogos más extensos y descripciones de personas, animales y objetos, desarrollando mayor fluidez oral y capacidad expresiva.',
     1, 4,'Educación intracultural e intercultural') RETURNING id INTO v_cont1;

  -- Secuencia 1.1 — Enfoque: lúdica
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria','Lengua Originaria','Práctica','Repasamos lo aprendido en 1° grado: saludos, familia, números. Luego presentamos el nuevo vocabulario: oficios y colores. Jugamos ''Adivina el oficio'': el docente describe un oficio en quechua y los niños adivinan.','40 min', v_cont1) RETURNING id INTO v_p1;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria','Lengua Originaria','Teoría','Aprendemos los oficios: yachachiq (profesor), wayk''u (cocinero), jampiq (curandero), llamkaq (tejedor), sullka (agricultor). Colores: puka (rojo), q''illu (amarillo), yana (negro), yuraq (blanco), anqas (azul). Repetimos con ejemplos visuales.','40 min', v_cont1) RETURNING id INTO v_t1;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria','Lengua Originaria','Producción','En parejas, creamos un diálogo: nos presentamos, decimos nuestro oficio soñado y nuestro color favorito en quechua. Luego representamos al curso.','80 min', v_cont1) RETURNING id INTO v_pr1;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria','Lengua Originaria','Valoración','Compartimos los diálogos. ¿Qué palabras nuevas usamos? Cada niño/a escribe en su cuaderno una oración con el oficio y color aprendidos.','30 min', v_cont1) RETURNING id INTO v_v1;
  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
     requiere_salir_aula, fuera_aula_descripcion,
     practica_id, teoria_id, produccion_id, valoracion_id, recursos_sugeridos, criterios_sugeridos)
  VALUES (v_cont1,
    'Juego de adivinanza de oficios y colores',
    'Repaso y presentación de vocabulario nuevo con juego adivinatorio y diálogo.',
    'ludica', 4, 'basicos', 'bs_0_10', 3,
    false, NULL,
    v_p1, v_t1, v_pr1, v_v1, v_recs, v_cris1);

  -- Secuencia 1.2 — Enfoque: material_concreto
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria','Lengua Originaria','Práctica','Traemos de casa objetos de diferentes colores: telas, papel, frutas. En círculo, nombramos el color en quechua de cada objeto: ''puka'' (rojo), ''q''illu'' (amarillo).','40 min', v_cont1) RETURNING id INTO v_p2;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria','Lengua Originaria','Teoría','Elaboramos un cuadro en la pizarra: objeto – color – palabra en quechua. Reflexionamos: ¿por qué los colores se relacionan con la naturaleza? Puka como la sangre, q''illu como el sol.','40 min', v_cont1) RETURNING id INTO v_t2;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria','Lengua Originaria','Producción','Con el dado de oraciones, formamos frases como: ''Puka waytam'' (Es flor roja), ''Yuraq uwija'' (Es oveja blanca). Escribimos las oraciones en el cuaderno con dibujo.','80 min', v_cont1) RETURNING id INTO v_pr2;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria','Lengua Originaria','Valoración','Compartimos nuestras frases. Ponemos estrella a la frase más bonita. Guardamos los objetos clasificados por color para el rincón de lengua.','30 min', v_cont1) RETURNING id INTO v_v2;
  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
     requiere_salir_aula, fuera_aula_descripcion,
     practica_id, teoria_id, produccion_id, valoracion_id, recursos_sugeridos, criterios_sugeridos)
  VALUES (v_cont1,
    'Describimos objetos con colores en quechua',
    'Clasificación sensorial y formación de frases con colores.',
    'material_concreto', 4, 'naturales', 'bs_0_10', 3,
    false, NULL,
    v_p2, v_t2, v_pr2, v_v2, v_recs, v_cris1);

  -- Secuencia 1.3 — Enfoque: productiva
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria','Lengua Originaria','Práctica','Vemos el video ''Oficios tradicionales de mi comunidad''. Identificamos los oficios que aparecen y sus nombres en quechua.','40 min', v_cont1) RETURNING id INTO v_p3;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria','Lengua Originaria','Teoría','Reflexionamos: ¿qué oficio te gustaría aprender de tu abuelo/a? ¿por qué? Aprendemos a expresarlo: ''Yachachiqta munani'' (Quiero ser profesor/a).','40 min', v_cont1) RETURNING id INTO v_t3;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria','Lengua Originaria','Producción','Cada niño/a escribe un párrafo (4-5 líneas) describiendo su oficio soñado en quechua, con apoyo del docente. Luego lo lee al grupo.','80 min', v_cont1) RETURNING id INTO v_pr3;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria','Lengua Originaria','Valoración','Exponemos nuestros textos en el periódico mural. Visitamos los trabajos y comentamos con respeto.','30 min', v_cont1) RETURNING id INTO v_v3;
  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
     requiere_salir_aula, fuera_aula_descripcion,
     practica_id, teoria_id, produccion_id, valoracion_id, recursos_sugeridos, criterios_sugeridos)
  VALUES (v_cont1,
    'Escribo sobre mi oficio soñado',
    'Producción escrita de un párrafo descriptivo con vocabulario de oficios.',
    'productiva', 4, 'mixto', 'bs_0_10', 3,
    false, NULL,
    v_p3, v_t3, v_pr3, v_v3, v_recs, v_cris1);

  -- ============================================================
  -- CONTENIDO 2: Escritura de oraciones y textos cortos
  -- ============================================================
  INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador) VALUES
    ('Primaria','Lengua Originaria','2°',1,
     'Qillqay: escribimos oraciones y textos en quechua',
     'Los niños y niñas desarrollan habilidades de escritura en quechua mediante la producción de oraciones simples y textos cortos, respetando la estructura de la lengua y ampliando su vocabulario.',
     2, 4,'Educación intracultural e intercultural') RETURNING id INTO v_cont2;

  -- Secuencia 2.1 — Enfoque: material_concreto
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria','Lengua Originaria','Práctica','Repasamos palabras conocidas: mama, tata, wasi, sara, yaku. El docente escribe oraciones sencillas en la pizarma: ''Mamam yapun'' (Mi madre siembra). Leemos juntos.','40 min', v_cont2) RETURNING id INTO v_p4;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria','Lengua Originaria','Teoría','Analizamos la estructura: sujeto + verbo + complemento. En quechua el orden puede variar. Ej: ''Sara-ta mikhuniy'' (Como maíz). Identificamos las partes en ejemplos.','40 min', v_cont2) RETURNING id INTO v_t4;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria','Lengua Originaria','Producción','Formamos oraciones con tarjetas de palabras: elegimos sujeto, verbo, complemento y las ordenamos. Escribimos en el cuaderno al menos 5 oraciones.','80 min', v_cont2) RETURNING id INTO v_pr4;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria','Lengua Originaria','Valoración','Intercambiamos cuadernos y revisamos las oraciones del compañero/a. Corregimos juntos con respeto.','30 min', v_cont2) RETURNING id INTO v_v4;
  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
     requiere_salir_aula, fuera_aula_descripcion,
     practica_id, teoria_id, produccion_id, valoracion_id, recursos_sugeridos, criterios_sugeridos)
  VALUES (v_cont2,
    'Formamos oraciones con tarjetas',
    'Análisis de estructura oracional y producción con tarjetas de palabras.',
    'material_concreto', 4, 'basicos', 'bs_0_10', 3,
    false, NULL,
    v_p4, v_t4, v_pr4, v_v4, v_recs, v_cris2);

  -- Secuencia 2.2 — Enfoque: investigativa
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria','Lengua Originaria','Práctica','Preguntamos en casa: ¿qué actividades hacen mamá, papá, hermanos? Anotamos las respuestas y traemos a clase.','40 min', v_cont2) RETURNING id INTO v_p5;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria','Lengua Originaria','Teoría','Compartimos las respuestas. Convertimos cada actividad en oración en quechua: ''Mamam wayk''un'' (Mi mamá cocina). Practicamos la escritura de los verbos.','40 min', v_cont2) RETURNING id INTO v_t5;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria','Lengua Originaria','Producción','Escribimos un texto corto sobre ''Mi familia y sus actividades'': 5-6 oraciones en quechua describiendo qué hace cada miembro.','80 min', v_cont2) RETURNING id INTO v_pr5;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria','Lengua Originaria','Valoración','Leemos nuestros textos al grupo. Vemos quién incluyó más verbos diferentes. Guardamos en la carpeta personal.','30 min', v_cont2) RETURNING id INTO v_v5;
  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
     requiere_salir_aula, fuera_aula_descripcion,
     practica_id, teoria_id, produccion_id, valoracion_id, recursos_sugeridos, criterios_sugeridos)
  VALUES (v_cont2,
    'Escribimos sobre las actividades de mi familia',
    'Investigación en casa y producción de texto sobre la familia.',
    'investigativa', 4, 'basicos', 'bs_0_10', 3,
    false, NULL,
    v_p5, v_t5, v_pr5, v_v5, v_recs, v_cris2);

  -- Secuencia 2.3 — Enfoque: lúdica
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria','Lengua Originaria','Práctica','Jugamos ''Cadena de oraciones en quechua'': el primero dice una oración, el siguiente repite y agrega otra. Así hasta armar un párrafo colectivo.','40 min', v_cont2) RETURNING id INTO v_p6;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria','Lengua Originaria','Teoría','Reflexionamos: ¿el texto tiene sentido? ¿las oraciones se conectan? Revisamos conectores: ''chaymanta'' (entonces), ''hinaspa'' (luego).','40 min', v_cont2) RETURNING id INTO v_t6;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria','Lengua Originaria','Producción','En grupos de 4, creamos un ''cuento colectivo en quechua'': cada uno escribe una oración que siga a la anterior. Lo leemos al final.','80 min', v_cont2) RETURNING id INTO v_pr6;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria','Lengua Originaria','Valoración','Cada grupo presenta su cuento. Elegimos el más creativo. Reflexionamos sobre la importancia de escribir juntos.','30 min', v_cont2) RETURNING id INTO v_v6;
  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
     requiere_salir_aula, fuera_aula_descripcion,
     practica_id, teoria_id, produccion_id, valoracion_id, recursos_sugeridos, criterios_sugeridos)
  VALUES (v_cont2,
    'Creamos un cuento colectivo',
    'Producción colaborativa de un texto usando conectores y secuencia lógica.',
    'ludica', 4, 'basicos', 'bs_0_10', 3,
    false, NULL,
    v_p6, v_t6, v_pr6, v_v6, v_recs, v_cris2);

  -- ============================================================
  -- CONTENIDO 3: Tradición oral: narración y escucha
  -- ============================================================
  INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador) VALUES
    ('Primaria','Lengua Originaria','2°',1,
     'Tradición oral: escuchamos y narramos en quechua',
     'Los niños y niñas profundizan en la tradición oral quechua mediante la escucha de relatos de la comunidad y la producción oral de narraciones, identificando la estructura y los valores culturales.',
     3, 4,'Educación intracultural e intercultural') RETURNING id INTO v_cont3;

  -- Secuencia 3.1 — Enfoque: cultural
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria','Lengua Originaria','Práctica','Invitamos a un sabio/a de la comunidad a narrar un relato en quechua: ''El zorro y la zorrino'' o ''La historia del cóndor''. Escuchamos en círculo con respeto.','40 min', v_cont3) RETURNING id INTO v_p7;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria','Lengua Originaria','Teoría','Analizamos el relato: ¿quién/es son los personajes? ¿dónde ocurre? ¿qué problema hay? ¿cómo se resuelve? Identificamos el valor: no ser mentiroso, cuidar a los amigos.','40 min', v_cont3) RETURNING id INTO v_t7;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria','Lengua Originaria','Producción','En grupos, representamos el relato con títeres de papel o dramatización directa. Practicamos los diálogos en quechua.','80 min', v_cont3) RETURNING id INTO v_pr7;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria','Lengua Originaria','Valoración','El sabio/a nos da su opinión sobre nuestras representaciones. Le agradecemos: ''Sulpayki, yachay waypi'' (Gracias por enseñarnos).','30 min', v_cont3) RETURNING id INTO v_v7;
  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
     requiere_salir_aula, fuera_aula_descripcion,
     practica_id, teoria_id, produccion_id, valoracion_id, recursos_sugeridos, criterios_sugeridos)
  VALUES (v_cont3,
    'Escuchamos al sabio de la comunidad',
    'Narración de un sabio comunitario y análisis del relato.',
    'cultural', 4, 'basicos', 'bs_0_10', 3,
    false, NULL,
    v_p7, v_t7, v_pr7, v_v7, v_recs, v_cris3);

  -- Secuencia 3.2 — Enfoque: lúdica
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria','Lengua Originaria','Práctica','Jugamos ''El teléfono narrativo'': el docente cuenta una historia corta (4-5 oraciones) al oído del primero, la va pasando. El último la narra en voz alta. Comparamos.','40 min', v_cont3) RETURNING id INTO v_p8;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria','Lengua Originaria','Teoría','Reflexionamos: ¿qué se perdió en el camino? Practicamos la escucha atenta. Aprendemos frases para pedir repetición: ''¿Imaynata?'' (¿Cómo?), ''¿Ima?'' (¿Qué?).','40 min', v_cont3) RETURNING id INTO v_t8;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria','Lengua Originaria','Producción','Jugamos ''Continúa la historia'': el docente empieza un relato en quechua y cada niño/a agrega una oración. Armamos una historia colectiva.','80 min', v_cont3) RETURNING id INTO v_pr8;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria','Lengua Originaria','Valoración','Escuchamos la historia final. ¿Tiene sentido? ¿Nos gustó? Reflexionamos sobre la importancia de escuchar bien para narrar bien.','30 min', v_cont3) RETURNING id INTO v_v8;
  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
     requiere_salir_aula, fuera_aula_descripcion,
     practica_id, teoria_id, produccion_id, valoracion_id, recursos_sugeridos, criterios_sugeridos)
  VALUES (v_cont3,
    'Juego del teléfono narrativo',
    'Ejercicio de escucha y narración con juego de pasar la historia.',
    'ludica', 4, 'basicos', 'bs_0_10', 3,
    false, NULL,
    v_p8, v_t8, v_pr8, v_v8, v_recs, v_cris3);

  -- Secuencia 3.3 — Enfoque: productiva
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria','Lengua Originaria','Práctica','Elegimos un relato corto de la ''Colección de relatos quechua para niños''. Leemos el texto completo (docente lee en voz alta).','40 min', v_cont3) RETURNING id INTO v_p9;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria','Lengua Originaria','Teoría','Identificamos las partes del relato: inicio, problema, desenlace. El docente escribe en la pizarra palabras clave para cada parte.','40 min', v_cont3) RETURNING id INTO v_t9;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria','Lengua Originaria','Producción','Cada niño/a elige su parte favorita, la ilustra y escribe (con ayuda) lo que pasó en esa parte en quechua. Armamos un libro del relato entre todos.','80 min', v_cont3) RETURNING id INTO v_pr9;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria','Lengua Originaria','Valoración','Presentamos el libro del relato al curso. Cada niño/a narra su parte. Lo ponemos en la biblioteca de aula.','30 min', v_cont3) RETURNING id INTO v_v9;
  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
     requiere_salir_aula, fuera_aula_descripcion,
     practica_id, teoria_id, produccion_id, valoracion_id, recursos_sugeridos, criterios_sugeridos)
  VALUES (v_cont3,
    'Armamos el libro del relato',
    'Lectura de un relato y producción ilustrada colectiva.',
    'productiva', 4, 'basicos', 'bs_10_30', 3,
    false, NULL,
    v_p9, v_t9, v_pr9, v_v9, v_recs, v_cris3);

  -- ============================================================
  -- CONTENIDO 4: Cuidado de la Pachamama
  -- ============================================================
  INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador) VALUES
    ('Primaria','Lengua Originaria','2°',1,
     'Pachamama yaku waqaychay: el cuidado del agua y la tierra',
     'Los niños y niñas expresan en quechua acciones de cuidado ambiental, identificando problemas locales y proponiendo soluciones, desarrollando compromiso activo con la Madre Tierra.',
     4, 4,'Educación productiva territorial') RETURNING id INTO v_cont4;

  -- Secuencia 4.1 — Enfoque: investigativa
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria','Lengua Originaria','Práctica','Salimos al entorno escolar y observamos: ¿cómo está el agua? ¿Hay contaminación? ¿Las plantas están cuidadas? Anotamos observaciones con apoyo del docente.','40 min', v_cont4) RETURNING id INTO v_p10;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria','Lengua Originaria','Teoría','Compartimos observaciones. Aprendemos vocabulario: yaku (agua), quyq (río), q''asa (montaña), waqaychay (cuchiy), q''illay (sucio), ch''uya (limpio). Reflexionamos: ¿qué daña a la Pachamama?','40 min', v_cont4) RETURNING id INTO v_t10;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria','Lengua Originaria','Producción','En grupos, escribimos un ''Código de cuidado'' en quechua: 5 oraciones con acciones para cuidar el agua y la tierra. Las ponemos en un cartel.','80 min', v_cont4) RETURNING id INTO v_pr10;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria','Lengua Originaria','Valoración','Presentamos los códigos de cuidado. Elegimos el más completo para colocar en la escuela. Comprometemos a cumplirlo.','30 min', v_cont4) RETURNING id INTO v_v10;
  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
     requiere_salir_aula, fuera_aula_descripcion,
     practica_id, teoria_id, produccion_id, valoracion_id, recursos_sugeridos, criterios_sugeridos)
  VALUES (v_cont4,
    'Investigamos y creamos nuestro código de cuidado',
    'Observación del entorno y producción de normas de cuidado en quechua.',
    'investigativa', 4, 'basicos', 'bs_0_10', 3,
    true, 'Recorrido por el entorno escolar para observar el estado del agua y la tierra.',
    v_p10, v_t10, v_pr10, v_v10, v_recs, v_cris4);

  -- Secuencia 4.2 — Enfoque: productiva
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria','Lengua Originaria','Práctica','Recordamos las acciones del código de cuidado. Preguntamos: ¿qué podemos hacer hoy mismo?','40 min', v_cont4) RETURNING id INTO v_p11;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria','Lengua Originaria','Teoría','Reflexionamos: la reciprocidad (ayni) significa dar y recibir. Nosotros recibimos alimentos y agua de la Pachamama; ella recibe nuestro cuidado.','40 min', v_cont4) RETURNING id INTO v_t11;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria','Lengua Originaria','Producción','Realizamos acciones concretas: regar plantas, recoger basura, arreglar una canilla que gotea. Mientras lo hacemos, decimos en quechua: ''Yakuta waqaychasaq'' (Cuidaré el agua).','80 min', v_cont4) RETURNING id INTO v_pr11;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria','Lengua Originaria','Valoración','Vemos el cambio: ¿cómo quedó el espacio? ¿Cómo nos sentimos? Decimos ''Sulpayki, Pachamama'' y prometemos seguir cuidando.','30 min', v_cont4) RETURNING id INTO v_v11;
  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
     requiere_salir_aula, fuera_aula_descripcion,
     practica_id, teoria_id, produccion_id, valoracion_id, recursos_sugeridos, criterios_sugeridos)
  VALUES (v_cont4,
    'Ayni para la Pachamama',
    'Acciones concretas de cuidado ambiental con reflexión sobre la reciprocidad.',
    'productiva', 4, 'naturales', 'bs_0_10', 3,
    true, 'Acciones de limpieza y cuidado del entorno escolar.',
    v_p11, v_t11, v_pr11, v_v11, v_recs, v_cris4);

  -- Secuencia 4.3 — Enfoque: cultural
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria','Lengua Originaria','Práctica','Escuchamos una canción tradicional sobre el agua y la tierra en quechua. Movemos el cuerpo como el agua corriendo, como la tierra firme.','40 min', v_cont4) RETURNING id INTO v_p12;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria','Lengua Originaria','Teoría','Reflexionamos sobre el mensaje de la canción. El docente explica el significado de las metáforas: la Pachamama es nuestra madre, el agua es su sangre.','40 min', v_cont4) RETURNING id INTO v_t12;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria','Lengua Originaria','Producción','Creamos un mural colectivo ''Pachamama kawsan'' (Vive la Pachamama): dibujamos la tierra con los cuidados que le damos y escribimos frases en quechua.','80 min', v_cont4) RETURNING id INTO v_pr12;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id) VALUES
    ('Primaria','Lengua Originaria','Valoración','Inauguramos el mural con un pequeño ritual: decimos ''Pachamama sulpayki'' y nos comprometemos a cuidar. Compartimos lo aprendido.','30 min', v_cont4) RETURNING id INTO v_v12;
  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
     requiere_salir_aula, fuera_aula_descripcion,
     practica_id, teoria_id, produccion_id, valoracion_id, recursos_sugeridos, criterios_sugeridos)
  VALUES (v_cont4,
    'Mural Pachamama kawsan',
    'Creación colectiva de un mural con frases de cuidado en quechua.',
    'cultural', 4, 'basicos', 'bs_10_30', 3,
    false, NULL,
    v_p12, v_t12, v_pr12, v_v12, v_recs, v_cris4);

END $seed$;
