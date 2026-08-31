-- Los avisos de seguridad del linter de Supabase, resueltos.
--
-- Eran 60. El grave era UNO, y los demás son endurecimiento.

-- ═══ 1. EL GRAVE: 167 PDC de maestros reales, legibles por cualquiera ═══════
--
-- `pdcs_respaldo_2026_08_15` se creó como copia antes de una migración y quedó
-- SIN RLS y con los privilegios que Supabase concede por defecto: `anon` tenía
-- SELECT, INSERT, UPDATE, DELETE y TRUNCATE.
--
-- No era teórico. Con la clave publishable —que va en el bundle de la app y es
-- pública por diseño— la tabla devolvía los planes de los maestros con nombre y
-- `user_id`, mientras que la tabla `pdcs` de verdad, que sí tiene RLS, devolvía
-- una lista vacía con esa misma clave. Y cualquiera podía además borrarla.
--
-- Es el mismo fallo que tuvieron las tablas `avelino_*` en agosto: una tabla de
-- trabajo que nace fuera del esquema pensado y se queda. La copia NO se borra
-- —es un respaldo y borrar respaldos no es cosa de una migración de seguridad—,
-- se cierra: RLS sin políticas deja fuera a todo el mundo salvo a `service_role`
-- y al propietario, que es exactamente lo que debe poder un respaldo.
ALTER TABLE public.pdcs_respaldo_2026_08_15 ENABLE ROW LEVEL SECURITY;
REVOKE ALL ON public.pdcs_respaldo_2026_08_15 FROM anon, authenticated;

-- ═══ 2. Quién puede ejecutar cada función ══════════════════════════════════
--
-- ⚠️ LA TRAMPA, y costó una vuelta: revocarle EXECUTE a `anon` NO SIRVE DE
-- NADA. PostgreSQL concede EXECUTE a `PUBLIC` al crear cualquier función, y
-- `anon` es miembro de PUBLIC, así que hereda el permiso por ahí. En el
-- catálogo se ve como el `=X/postgres` que abre la lista de privilegios. La
-- primera versión de esta migración revocaba sólo de `anon` y, al probarla
-- contra la API con la clave pública, `admin_metricas` seguía ejecutándose y
-- `mis_referidos` seguía devolviendo su fila.
--
-- Lo que funciona es quitárselo a PUBLIC y conceder DESPUÉS, y sólo a quien
-- debe. `service_role` conserva su concesión propia, que no pasa por PUBLIC.

-- ── 2a. Funciones de TRIGGER: no las ejecuta nadie por la API ───────────────
--
-- Siete funciones que sólo existen para que las llame un trigger estaban
-- publicadas en `/rest/v1/rpc/…`. Que hoy fallen al invocarlas sueltas —les
-- falta el contexto del trigger— no las vuelve seguras: son SECURITY DEFINER y
-- corren como el propietario.
--
-- Revocar EXECUTE no rompe los triggers: PostgreSQL comprueba ese privilegio al
-- CREAR el trigger, no cada vez que se dispara. Se comprobó después, insertando
-- un comprobante de prueba y viendo que el saldo se acreditaba igual.
--
-- Lo mismo para tres internas que la aplicación no llama nunca:
-- `_asentar_credito` es el asiento contable del saldo y sólo lo usan otras
-- funciones —que al ser SECURITY DEFINER corren como el propietario y no
-- necesitan este permiso—, `creditos_descuadrados` lista saldos de TODAS las
-- cuentas y `archivar_secuencias_vencidas` es mantenimiento.
DO $$
DECLARE f text;
BEGIN
  FOREACH f IN ARRAY ARRAY[
    'public.anticipar_creditos_comprobante()',
    'public.handle_new_user()',
    'public.limitar_pdc_free()',
    'public.limitar_pdc_free_v1()',
    'public.premiar_referido()',
    'public.proteger_rol_plan()',
    'public.recalcular_secuencia_comunidad()',
    'public._asentar_credito(uuid, integer, text, text, uuid, uuid)',
    'public.creditos_descuadrados()',
    'public.archivar_secuencias_vencidas()'
  ] LOOP
    EXECUTE format('REVOKE ALL ON FUNCTION %s FROM PUBLIC, anon, authenticated', f);
  END LOOP;
END $$;

-- ── 2b. Lo que sí usa la aplicación: con sesión iniciada y nada más ─────────
--
-- Estas doce se llaman por RPC desde el cliente, y SIEMPRE con sesión: cinco
-- por el maestro y siete desde el panel de administración. Ninguna tiene por
-- qué ser invocable sin haber entrado.
--
-- Las `admin_*` comprueban `is_admin()` dentro y seguirían rechazando a un
-- maestro cualquiera; esto es la segunda cerradura, no la primera.
--
-- `is_admin()` va en la lista pero merece su nota: además de usarse dentro de
-- otras funciones, aparece en políticas RLS, y ésas SÍ se evalúan con el rol de
-- quien consulta. Por eso se le devuelve a `authenticated`: quitársela al
-- maestro cerraría el panel de administración desde dentro.
DO $$
DECLARE f text;
BEGIN
  FOREACH f IN ARRAY ARRAY[
    'public.eliminar_mi_cuenta()',
    'public.gastar_creditos(integer, text)',
    'public.mis_referidos()',
    'public.biblioteca_registrar_descarga(uuid)',
    'public.incrementar_uso_secuencia(uuid)',
    'public.admin_metricas()',
    'public.admin_eventos_resumen()',
    'public.admin_sumar_creditos(uuid, integer, text)',
    'public.admin_vender_paquetes(uuid, integer, text)',
    'public.admin_revertir_movimiento(uuid, text)',
    'public.admin_aprobar_comprobante(uuid)',
    'public.admin_anular_comprobante(uuid, text)',
    'public.is_admin()'
  ] LOOP
    EXECUTE format('REVOKE ALL ON FUNCTION %s FROM PUBLIC, anon', f);
    EXECUTE format('GRANT EXECUTE ON FUNCTION %s TO authenticated', f);
  END LOOP;
END $$;

-- ═══ 5. `search_path` fijo en las ocho que lo tenían suelto ═════════════════
--
-- Sin `search_path` fijo, quien pueda crear objetos en un esquema que vaya antes
-- en la ruta puede colar una tabla o una función con el nombre que la función
-- espera y hacer que ejecute lo suyo. En una SECURITY DEFINER como
-- `handle_new_user` —que corre como el propietario y crea el perfil de cada
-- usuario nuevo— eso es lo más serio de este bloque.
--
-- Va con ALTER FUNCTION y no reescribiendo cada cuerpo: cambia sólo el ajuste,
-- sin tocar la lógica ni arriesgar una diferencia al copiar.
ALTER FUNCTION public.touch_borrador() SET search_path = public;
ALTER FUNCTION public.incrementar_uso_secuencia(uuid) SET search_path = public;
ALTER FUNCTION public.archivar_secuencias_vencidas() SET search_path = public;
ALTER FUNCTION public.set_fecha_evaluacion_comunidad() SET search_path = public;
ALTER FUNCTION public.handle_new_user() SET search_path = public;
ALTER FUNCTION public.generar_ref_codigo() SET search_path = public;
ALTER FUNCTION public.materias_de_pdc(jsonb) SET search_path = public;
ALTER FUNCTION public.costo_creditos_pdc(jsonb) SET search_path = public;

-- ═══ Lo que NO se puede arreglar desde aquí ════════════════════════════════
--
-- «Leaked Password Protection Disabled»: comprueba las contraseñas nuevas
-- contra HaveIBeenPwned y se activa en el panel, no por SQL —Authentication →
-- Policies (o Sign In / Providers según la versión) → «Leaked password
-- protection»—. Conviene: los maestros repiten contraseñas como todo el mundo.
--
-- Los avisos INFO de «RLS enabled, no policy» en las tablas de respaldo NO son
-- un problema: RLS activo y sin políticas significa que nadie entra por la API,
-- que es justo lo que se quiere de una copia de seguridad.
