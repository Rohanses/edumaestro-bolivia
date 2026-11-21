-- Una cuenta de familia no puede volverse de maestro por su cuenta.
--
-- La policy solo_propio_users es FOR ALL: cada uno puede hacer UPDATE de su
-- propia fila. proteger_rol_plan ya congela rol, plan, plan_vence y créditos,
-- pero NO tipo_cuenta. Con la consola del navegador una cuenta de familia podía
-- ponerse tipo_cuenta = 'docente' y entrar al espacio del maestro; si además
-- tenía la promo de familia (Bs 30, plan 'pro' hasta el 31-12), quedaba con
-- PDC, Cuaderno y Packs ilimitados al precio de la familia.
--
-- Ahora el cambio va en un solo sentido: docente → familia sigue igual (lo
-- hacen marcar_cuenta_familia y canjear_invitacion_familia); familia → docente
-- sólo lo puede hacer el administrador.
--
-- Es la misma función de 2026-10-20-momentos-propios-y-referidos.sql con una
-- línea más. No toca ninguna fila.

CREATE OR REPLACE FUNCTION public.proteger_rol_plan()
 RETURNS trigger
 LANGUAGE plpgsql
 SECURITY DEFINER
 SET search_path TO 'public'
AS $function$
BEGIN
  IF NOT public.is_admin() THEN
    NEW.rol        := OLD.rol;
    NEW.plan       := OLD.plan;
    NEW.plan_vence := OLD.plan_vence;
    -- Familia → docente, sólo el administrador.
    IF OLD.tipo_cuenta = 'familia' THEN
      NEW.tipo_cuenta := OLD.tipo_cuenta;
    END IF;
    -- `app.gasto_credito` la encienden sólo funciones del servidor (el gate
    -- al descontar y premiar_referido); nunca llega desde la app.
    IF COALESCE(current_setting('app.gasto_credito', true), '') <> '1' THEN
      NEW.creditos               := OLD.creditos;
      NEW.referido_por           := OLD.referido_por;
      NEW.recompensa_referido_at := OLD.recompensa_referido_at;
    END IF;
  END IF;
  RETURN NEW;
END;
$function$;
