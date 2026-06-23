-- Secuencia de prueba creada por OTRO docente para verificar valoración y reportes
DO $ext$
DECLARE
  v_otro uuid := gen_random_uuid();
  v_cont uuid := (SELECT id FROM public.cat_contenidos WHERE nivel='Inicial' AND area='Cosmos y Pensamiento' AND grado='1°' AND trimestre=1 LIMIT 1);
  v_p uuid; v_t uuid; v_pr uuid; v_v uuid;
BEGIN
  INSERT INTO auth.users (id, email, raw_user_meta_data, encrypted_password, email_confirmed_at, created_at, updated_at, instance_id, aud, role)
    VALUES (v_otro, 'otro-docente@edumaestro.test', '{"nombre_completo":"Otra Docente"}'::jsonb,
            crypt('demo12345', gen_salt('bf')), now(), now(), now(),
            '00000000-0000-0000-0000-000000000000', 'authenticated', 'authenticated');
  INSERT INTO public.users (id, nombre_completo, plan) VALUES (v_otro, 'Otra Docente', 'free')
    ON CONFLICT (id) DO NOTHING;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id)
    VALUES ('Inicial', 'Cosmos y Pensamiento', 'Práctica',
            'Práctica de demostración para verificación del sistema de valoración. Esta es una secuencia de prueba creada por otro docente.',
            '30 min', v_cont) RETURNING id INTO v_p;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id)
    VALUES ('Inicial', 'Cosmos y Pensamiento', 'Teoría',
            'Teoría de demostración. Lorem ipsum dolor sit amet consectetur adipiscing elit sed do eiusmod tempor.',
            '40 min', v_cont) RETURNING id INTO v_t;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id)
    VALUES ('Inicial', 'Cosmos y Pensamiento', 'Producción',
            'Producción de demostración. Lorem ipsum dolor sit amet consectetur adipiscing elit sed do eiusmod.',
            '60 min', v_cont) RETURNING id INTO v_pr;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id)
    VALUES ('Inicial', 'Cosmos y Pensamiento', 'Valoración',
            'Reflexionamos: ¿Qué aprendí? ¿Cómo lo aprendí? ¿Qué me costó? Valoración metacognitiva de muestra.',
            '20 min', v_cont) RETURNING id INTO v_v;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox,
     practica_id, teoria_id, produccion_id, valoracion_id,
     origen, created_by, estado_revision, estado_comunidad)
  VALUES (v_cont, 'Secuencia de Otra Docente (test)',
          'Secuencia de prueba para validar el sistema de valoración y reportes.',
          'integrada', 4, 'basicos', 'bs_0_10',
          v_p, v_t, v_pr, v_v,
          'comunidad', v_otro, 'aprobada', 'en_evaluacion');
END;
$ext$;
