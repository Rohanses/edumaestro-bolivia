-- Monedas de los juegos del Espacio familia (dueño, 19-10-2026).
--
-- Una cuenta por hijo y aprendizaje; el total del niño es la suma. Se guarda
-- aparte del historial porque éste se recorta a 40 rondas y las monedas nunca
-- se pierden. La política RLS de la tabla (cada padre, sólo sus hijos) ya
-- cubre la columna nueva.
--
-- Idempotente. Orden de despliegue: primero el frontend (sin la columna lee y
-- guarda sin ella y deja las monedas en el celular), luego esta migración.

ALTER TABLE public.familia_juego_progreso
  ADD COLUMN IF NOT EXISTS monedas integer NOT NULL DEFAULT 0;

DO $$
BEGIN
  IF NOT EXISTS (
    SELECT 1 FROM pg_constraint WHERE conname = 'familia_juego_progreso_monedas_rango'
  ) THEN
    ALTER TABLE public.familia_juego_progreso
      ADD CONSTRAINT familia_juego_progreso_monedas_rango CHECK (monedas BETWEEN 0 AND 100000);
  END IF;
END $$;
