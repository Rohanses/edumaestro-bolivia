-- Cada usuario nuevo nacía descuadrado.
--
-- `handle_new_user` crea el perfil con los 2 créditos de bienvenida escritos
-- directamente en la columna, y NO anota el movimiento. El saldo dice 2 y el
-- libro dice 0. Los que ya gastaron esos dos aparecen aún más raros: saldo 0 y
-- libro −2, porque el consumo sí se anotó y la entrada nunca existió.
--
-- No es cosmético. `creditos_descuadrados()` es la función que avisa de que la
-- contabilidad de créditos se rompió —de que alguien tiene saldo que nadie le
-- dio, o al revés—, y con un descuadre por cada registro deja de servir para
-- eso: 29 cuentas hoy, y subiendo con cada maestro que entra. Una alarma que
-- suena siempre no es una alarma.
--
-- El saldo NUNCA estuvo mal: lo que falta es la anotación.

-- ── 1. Que la bienvenida quede anotada, como todo lo demás ──────────────────
--
-- Se inserta el asiento a mano en vez de llamar a `_asentar_credito`: esa
-- función SUMA al saldo, y aquí el saldo ya se escribió unas líneas antes en el
-- propio INSERT del perfil. Llamarla daría 4 créditos, o exigiría insertar el
-- perfil en cero y abrir la ventana `app.gasto_credito` para sortear
-- `proteger_rol_plan` —que en un registro no ve a ningún admin y congelaría el
-- UPDATE—. Anotar directamente es más corto y no toca el saldo.
CREATE OR REPLACE FUNCTION public.handle_new_user()
RETURNS trigger LANGUAGE plpgsql SECURITY DEFINER SET search_path TO 'public'
AS $function$
DECLARE
  v_hash     text := md5(lower(COALESCE(new.email, '')));
  v_creditos integer := 0;
  v_padrino  uuid;
BEGIN
  -- Bienvenida: 2 créditos SOLO la primera vez que ese correo se registra.
  IF COALESCE(new.email, '') <> '' AND NOT EXISTS (
    SELECT 1 FROM public.bienvenidas_otorgadas WHERE email_hash = v_hash
  ) THEN
    v_creditos := 2;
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

  -- La entrada que faltaba. `admin_id` va en NULL porque no la firma nadie: la
  -- da la plataforma al registrarse, como los consumos que hace el maestro.
  IF v_creditos > 0 THEN
    INSERT INTO public.creditos_movimientos
      (user_id, cantidad, saldo_resultante, tipo, motivo, admin_id)
    VALUES (new.id, v_creditos, v_creditos, 'apertura',
            'Creditos de bienvenida al registrarse', NULL);
  END IF;

  RETURN new;
END;
$function$;

-- ── 2. Las cuentas que ya nacieron sin su asiento ───────────────────────────
--
-- Se anota la diferencia que falta, con la fecha del alta y no la de hoy, para
-- que la bienvenida quede ANTES de los consumos que ya se cobraron y el libro
-- se lea en el orden en que pasaron las cosas.
--
-- Sólo entra quien tiene un descuadre POSITIVO —saldo por encima del libro—,
-- que es la firma de este defecto. Si alguna cuenta tuviera menos saldo del que
-- dice su libro, eso sería otra cosa y no se tapa aquí: se deja para mirarla.
INSERT INTO public.creditos_movimientos
  (user_id, cantidad, saldo_resultante, tipo, motivo, admin_id, created_at)
SELECT d.user_id,
       d.saldo - d.segun_el_libro,
       d.saldo - d.segun_el_libro,
       'apertura',
       'Bienvenida anotada despues: el registro creaba el saldo sin asentarlo',
       NULL,
       u.created_at
  FROM public.creditos_descuadrados() d
  JOIN public.users u ON u.id = d.user_id
 WHERE d.saldo > d.segun_el_libro;
