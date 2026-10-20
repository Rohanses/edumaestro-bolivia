-- Espacio familia en Secundaria (dueño, 20-10-2026).
--
-- El papá puede agregar a un hijo de Secundaria (1.° a 6.°) y su avance en los
-- juegos se guarda por capacidad de la Estrategia para Secundaria (lectura,
-- escritura, oral, lógico-matemático, indagación), no por aprendizaje del
-- Anexo 1: el documento de Secundaria no tiene aprendizajes por año.
--
-- Idempotente. Orden de despliegue: primero el frontend, después esto, enseguida:
-- mientras no se aplique, la base rechaza al hijo de Secundaria y el
-- formulario lo dice.

ALTER TABLE public.familia_hijos DROP CONSTRAINT IF EXISTS familia_hijos_nivel_check;
ALTER TABLE public.familia_hijos
  ADD CONSTRAINT familia_hijos_nivel_check CHECK (nivel IN ('Inicial', 'Primaria', 'Secundaria'));

-- Inicial sólo tiene 1.er y 2.° año; Primaria y Secundaria, de 1.° a 6.°.
ALTER TABLE public.familia_hijos DROP CONSTRAINT IF EXISTS familia_hijos_check;
ALTER TABLE public.familia_hijos
  ADD CONSTRAINT familia_hijos_check CHECK (nivel <> 'Inicial' OR grado <= 2);

ALTER TABLE public.familia_juego_progreso DROP CONSTRAINT IF EXISTS familia_juego_progreso_aprendizaje_check;
ALTER TABLE public.familia_juego_progreso
  ADD CONSTRAINT familia_juego_progreso_aprendizaje_check CHECK (
    aprendizaje ~ '^(mat|cyl)-[1-6]-[a-z]{1,3}-f[0-9]$'
    OR aprendizaje ~ '^sec-(lec|esc|ora|log|ind)$'
  );
