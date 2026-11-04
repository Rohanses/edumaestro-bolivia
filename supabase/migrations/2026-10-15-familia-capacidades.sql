-- Espacio familia: los códigos también pueden ser de las capacidades del
-- Art. 51 de la RM 0001/2026 (Ruta de refuerzo de Primaria y Secundaria).
-- Va DESPUÉS de publicar el frontend: antes, la app no ofrece 'cap'.
ALTER TABLE public.familia_codigos DROP CONSTRAINT IF EXISTS familia_codigos_area_clave_check;
ALTER TABLE public.familia_codigos
  ADD CONSTRAINT familia_codigos_area_clave_check CHECK (area_clave IN ('mat', 'cyl', 'ini', 'cap'));
