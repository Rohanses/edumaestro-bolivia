-- Simular 3 reportes para verificar que la secuencia se oculta automáticamente
DO $ext$
DECLARE
  v_seq uuid := (SELECT id FROM public.cat_secuencias_didacticas WHERE titulo LIKE '%Otra Docente%' LIMIT 1);
  v_users uuid[] := ARRAY(SELECT gen_random_uuid() FROM generate_series(1, 3));
  v_motivos text[] := ARRAY['inapropiado', 'copia', 'error_grave'];
  v_idx integer;
BEGIN
  FOR v_idx IN 1..3 LOOP
    INSERT INTO auth.users (id, email, raw_user_meta_data, encrypted_password, email_confirmed_at, created_at, updated_at, instance_id, aud, role)
      VALUES (v_users[v_idx], 'reportero' || v_idx || '@test.edu', '{}'::jsonb, crypt('a', gen_salt('bf')), now(), now(), now(),
              '00000000-0000-0000-0000-000000000000', 'authenticated', 'authenticated');
    INSERT INTO public.users (id, nombre_completo, plan) VALUES (v_users[v_idx], 'Reportero ' || v_idx, 'free')
      ON CONFLICT (id) DO NOTHING;
    INSERT INTO public.reportes_secuencias (user_id, secuencia_id, motivo) VALUES (v_users[v_idx], v_seq, v_motivos[v_idx]);
  END LOOP;
END;
$ext$;

SELECT titulo, total_reportes, estado_comunidad
  FROM public.cat_secuencias_didacticas WHERE titulo LIKE '%Otra Docente%';
