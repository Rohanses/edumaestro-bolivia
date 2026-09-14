-- La bienvenida pasa de 2 a 4 créditos.
--
-- Con 2 un maestro de Inicial o Primaria no podía probar la app: un PDC con
-- todas sus áreas cuesta 3 o 4 (`costo_creditos_pdc`: 1 + la mitad de las
-- materias que siguen, tope 4). De los PDC guardados al 13-09-2026, 45 de 57 de
-- Inicial y 52 de 190 de Primaria costaban más de 2. Con 4 alcanza el más caro.
--
-- Sólo cambia la cantidad. Todo lo demás es la función vigente
-- (2026-08-31-apertura-en-el-libro.sql): una vez por correo, padrino por código
-- de referido y el asiento de apertura en el libro.
--
-- ORDEN DE DESPLIEGUE: primero el frontend (que ya anuncia 4), después esto.
-- Debe coincidir con CREDITOS_BIENVENIDA de src/lib/planes.js
-- (lo vigila src/lib/bienvenida.test.js).
--
-- No toca a nadie ya registrado: sólo a las cuentas nuevas.
CREATE OR REPLACE FUNCTION public.handle_new_user()
RETURNS trigger LANGUAGE plpgsql SECURITY DEFINER SET search_path TO 'public'
AS $function$
DECLARE
  v_hash     text := md5(lower(COALESCE(new.email, '')));
  v_creditos integer := 0;
  v_padrino  uuid;
BEGIN
  -- Bienvenida: 4 créditos SOLO la primera vez que ese correo se registra.
  IF COALESCE(new.email, '') <> '' AND NOT EXISTS (
    SELECT 1 FROM public.bienvenidas_otorgadas WHERE email_hash = v_hash
  ) THEN
    v_creditos := 4;
    INSERT INTO public.bienvenidas_otorgadas (email_hash) VALUES (v_hash)
    ON CONFLICT DO NOTHING;
  END IF;

  -- Padrino: código de referido que llegó en los metadatos del registro.
  SELECT id INTO v_padrino
  FROM public.users
  WHERE ref_codigo = upper(trim(COALESCE(new.raw_user_meta_data->>'ref_codigo', '')))
  LIMIT 1;

  INSERT INTO public.users (id, nombre_completo, email, creditos, ref_codigo, referido_por)
  VALUES (
    new.id,
    COALESCE(
      NULLIF(new.raw_user_meta_data->>'nombre_completo', ''),
      NULLIF(new.raw_user_meta_data->>'full_name', ''),
      NULLIF(new.raw_user_meta_data->>'name', ''),
      ''
    ),
    COALESCE(new.email, ''),
    v_creditos,
    public.generar_ref_codigo(),
    v_padrino
  );

  -- `admin_id` va en NULL porque no la firma nadie: la da la plataforma al
  -- registrarse, como los consumos que hace el maestro.
  IF v_creditos > 0 THEN
    INSERT INTO public.creditos_movimientos
      (user_id, cantidad, saldo_resultante, tipo, motivo, admin_id)
    VALUES (new.id, v_creditos, v_creditos, 'apertura',
            'Creditos de bienvenida al registrarse', NULL);
  END IF;

  RETURN new;
END;
$function$;
