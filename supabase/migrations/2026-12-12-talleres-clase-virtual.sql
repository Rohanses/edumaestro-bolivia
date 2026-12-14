-- Talleres mixtos (dueño, 12-12-2026): teoría en la app y práctica presencial o
-- por clase virtual, «dando la opción de copiar el link de la clase virtual».
-- El link vive en su propia columna: `mapa_url` es el mapa del lugar presencial
-- y un taller puede tener los dos.
--
-- Orden de despliegue: primero el frontend (lee y guarda sin esta columna
-- mientras no exista), después esta migración. Idempotente.
ALTER TABLE public.talleres
  ADD COLUMN IF NOT EXISTS clase_url text NOT NULL DEFAULT '';

COMMENT ON COLUMN public.talleres.clase_url IS
  'Link de la clase virtual de la práctica (Meet, Zoom…). Vacío = sin clase virtual.';
