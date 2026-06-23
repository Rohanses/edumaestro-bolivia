-- Simular 4 votos adicionales para alcanzar el umbral de "recomendada" (5+ votos con promedio ≥4)
DO $ext$
DECLARE
  v_seq uuid := (SELECT id FROM public.cat_secuencias_didacticas WHERE titulo LIKE '%Otra Docente%' LIMIT 1);
  v_users uuid[] := ARRAY(SELECT gen_random_uuid() FROM generate_series(1, 4));
  v_estrellas integer[] := ARRAY[5, 4, 5, 4];
  v_idx integer;
BEGIN
  FOR v_idx IN 1..4 LOOP
    INSERT INTO auth.users (id, email, raw_user_meta_data, encrypted_password, email_confirmed_at, created_at, updated_at, instance_id, aud, role)
      VALUES (v_users[v_idx], 'votante' || v_idx || '@test.edu', '{}'::jsonb, crypt('a', gen_salt('bf')), now(), now(), now(),
              '00000000-0000-0000-0000-000000000000', 'authenticated', 'authenticated');
    INSERT INTO public.users (id, nombre_completo, plan) VALUES (v_users[v_idx], 'Votante ' || v_idx, 'free')
      ON CONFLICT (id) DO NOTHING;
    INSERT INTO public.valoraciones_secuencias (user_id, secuencia_id, estrellas) VALUES (v_users[v_idx], v_seq, v_estrellas[v_idx]);
  END LOOP;
END;
$ext$;

SELECT titulo, estrellas_promedio, total_votos, estado_comunidad
  FROM public.cat_secuencias_didacticas WHERE titulo LIKE '%Otra Docente%';
