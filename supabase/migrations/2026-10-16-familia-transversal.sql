-- Espacio familia: las actividades del banco transversal que el maestro pone
-- en su PDC también llegan a la casa, y ese banco tiene Ciencias Naturales y
-- Ciencias Sociales (claves 'cn' y 'cs'). Matemática, Lenguaje e Inicial ya
-- cabían. Va DESPUÉS de publicar el frontend: antes, la app no ofrece esas áreas.
ALTER TABLE public.familia_codigos DROP CONSTRAINT IF EXISTS familia_codigos_area_clave_check;
ALTER TABLE public.familia_codigos
  ADD CONSTRAINT familia_codigos_area_clave_check CHECK (area_clave IN ('mat', 'cyl', 'ini', 'cap', 'cn', 'cs'));
