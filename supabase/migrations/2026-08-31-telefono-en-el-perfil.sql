-- Un teléfono opcional en el perfil del maestro.
--
-- POR QUÉ. De los 63 maestros que agotaron sus créditos, sólo uno intentó
-- recargar. Los otros 62 son la lista más caliente que tiene el producto —gente
-- que ya lo usó y se quedó a medias— y al ir a escribirles resultó que NO HAY A
-- DÓNDE: ninguno de los 613 usuarios tiene teléfono guardado, porque todos se
-- registran por correo. Con el maestro boliviano, que atiende y compra por
-- WhatsApp, quedarse sólo con el email es quedarse sin canal.
--
-- Va OPCIONAL y con su para qué escrito al lado en el formulario: pedir un
-- teléfono sin decir para qué es la forma más rápida de que nadie lo ponga.
ALTER TABLE public.users ADD COLUMN IF NOT EXISTS telefono text;

COMMENT ON COLUMN public.users.telefono IS
  'Celular del maestro, opcional. Para avisarle de su recarga y atenderle por '
  'WhatsApp, que es como compra. Lo edita él desde su perfil.';

-- El maestro puede escribir el suyo (la política de UPDATE de `users` ya deja
-- que edite su propia fila; `proteger_rol_plan` sigue blindando rol, plan y
-- créditos, que es lo que no debe poder tocar).
--
-- Formato: se guarda tal cual lo escriba. Normalizarlo aquí obligaría a decidir
-- qué hacer con los que pongan «+591 7...», «7...» o «71234567 (WhatsApp)», y
-- eso se decide mejor al usarlo que al guardarlo.
