-- La hoja de todos los PDC del maestro (pedido del usuario, 05-10-2026: «que
-- todos salgan en un mismo formato»). NULL = sin preferencia: cada PDC sale como
-- se guardó, como hasta ahora. Se aplica DESPUÉS de publicar el frontend, que
-- funciona sin la columna (lee `profile.formato_pdc` y, si falta, no la usa).
ALTER TABLE public.users
  ADD COLUMN IF NOT EXISTS formato_pdc text
  CHECK (formato_pdc IS NULL OR formato_pdc IN ('vertical', 'horizontal'));
