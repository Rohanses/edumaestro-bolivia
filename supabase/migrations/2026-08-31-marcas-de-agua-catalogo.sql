-- Marcas de agua en el catálogo: filas trampa para poder DEMOSTRAR una copia.
--
-- POR QUÉ. Con una cuenta gratuita —treinta segundos de registro— se pueden
-- paginar las tablas del catálogo y llevarse unas 47 000 filas: los contenidos,
-- pero sobre todo los momentos formativos, los criterios, los objetivos y las
-- secuencias, que no los dicta ninguna resolución y se redactaron aquí. Eso no
-- se puede impedir del todo: si el navegador del maestro recibe el dato para
-- pintarlo, el dato se puede guardar.
--
-- Lo que sí se puede es PROBAR de dónde salió. Es la técnica del sembrado de
-- datos —los cartógrafos llevan un siglo metiendo calles que no existen— y en
-- seguridad se la conoce como honeytoken: filas plausibles pero únicas que
-- nadie legítimo usa jamás. Si mañana aparecen en otro producto, no hay
-- coincidencia posible.
--
-- ⚠️ LO QUE HABÍA QUE CUIDAR, y condiciona todo el diseño: estas filas NO PUEDEN
-- LLEGARLE A UN MAESTRO. Este proyecto entrega documentos que se firman y se
-- presentan a una dirección; colar contenido inventado en un PDC oficial sería
-- mucho peor que la copia que se quiere evitar.
--
-- Por eso van en un GRADO QUE EL SELECTOR NO OFRECE NUNCA: 7° en Primaria,
-- Secundaria y Especial —que llegan a 6°—, 3° en Inicial —que llega a 2°— y 3°
-- en BTH —que empieza en 4°—. Se comprobó antes de sembrarlas que las CUATRO
-- consultas que la aplicación hace sobre `cat_contenidos` filtran siempre por
-- nivel, área y grado exactos (`.eq()`), sin ningún `select` abierto. Un maestro
-- no puede pedir un grado que no existe en su selector; un volcado que recorre
-- la tabla entera se las lleva sin saberlo.
--
-- Son seis: suficientes para reconocerlas aunque alguien borre algunas, pocas
-- para no ensuciar el catálogo.

-- ── El registro de qué se sembró y cuándo ───────────────────────────────────
--
-- La fecha importa tanto como las filas: una marca sembrada ANTES de que
-- aparezca la copia es lo que sostiene el argumento. Va con RLS y sin políticas
-- —cerrada a todo el mundo salvo al propietario—: es evidencia, no un dato con
-- el que trabaje la aplicación, y ni el panel de administración necesita verla.
CREATE TABLE IF NOT EXISTS public.marcas_catalogo (
  id          uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  tabla       text NOT NULL,
  fila_id     uuid NOT NULL,
  nivel       text,
  area        text,
  grado       text,
  titulo      text NOT NULL,
  nota        text NOT NULL DEFAULT '',
  sembrada_at timestamptz NOT NULL DEFAULT now()
);

ALTER TABLE public.marcas_catalogo ENABLE ROW LEVEL SECURITY;
REVOKE ALL ON public.marcas_catalogo FROM PUBLIC, anon, authenticated;

COMMENT ON TABLE public.marcas_catalogo IS
  'Filas trampa sembradas en el catalogo para demostrar el origen de una copia. '
  'No la consulta la aplicacion: es evidencia fechada.';

-- ── Las marcas ──────────────────────────────────────────────────────────────
--
-- Los títulos son verosímiles en su nivel y en su área, y a la vez son
-- combinaciones que no aparecen en ningún documento del Ministerio: quien las
-- tenga las copió de aquí. Idempotente: reejecutarlo no siembra dos veces.
WITH nuevas AS (
  INSERT INTO public.cat_contenidos
    (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida,
     periodos_sugeridos, notas)
  SELECT * FROM (VALUES
    ('Primaria', 'Ciencias Sociales', '7°', 1,
     'CARTOGRAFÍA COMUNITARIA DE LAS CUENCAS MENORES DEL PIRAÍ',
     '• Recorrido de la cuenca con las personas mayores del barrio\n• Registro de los nombres antiguos de cada vertiente\n• Mapa colectivo con los cambios del cauce en cincuenta años',
     1, 4, 'Referencia interna del catalogo PDCFast'),
    ('Primaria', 'Ciencias Naturales', '7°', 2,
     'EL CALENDARIO DE HELADAS EN LA CHACRA FAMILIAR',
     '• Observación diaria de la temperatura al amanecer\n• Comparación con el calendario de siembra de la familia\n• Registro de qué cultivos resistieron y cuáles no',
     2, 4, 'Referencia interna del catalogo PDCFast'),
    ('Secundaria', 'Ciencias Sociales', '7°', 1,
     'LAS ACTAS DE LOS SINDICATOS AGRARIOS COMO FUENTE HISTÓRICA',
     '• Lectura de un acta real de la comunidad\n• Qué dice el acta y qué calla\n• Contraste con el relato oral de quienes estuvieron',
     1, 4, 'Referencia interna del catalogo PDCFast'),
    ('Secundaria', 'Comunicación y Lenguajes', '7°', 3,
     'EL CASTELLANO ANDINO EN LA RADIO DE NUESTRA PROVINCIA',
     '• Escucha y transcripción de un programa local\n• Rasgos propios del habla de la zona\n• Debate: por qué se corrige lo que se entiende bien',
     3, 4, 'Referencia interna del catalogo PDCFast'),
    ('Inicial', 'Comunicación y Lenguajes', '3°', 1,
     'LOS SONIDOS DEL MERCADO DE NUESTRO BARRIO',
     '• Salida a escuchar el mercado y nombrar lo que suena\n• Imitación de los pregones con el cuerpo y la voz\n• Rincón de sonidos con lo que traemos de casa',
     1, 4, 'Referencia interna del catalogo PDCFast'),
    ('BTH', 'Gastronomía', '3°', 2,
     'LA MERIENDA ESCOLAR COMO PRIMER SERVICIO DE COCINA',
     '• Costeo de una merienda para veinte estudiantes\n• Compra en la feria y control de lo recibido\n• Servicio, recojo y evaluación de lo que sobró',
     2, 8, 'Referencia interna del catalogo PDCFast')
  ) AS v(nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida,
         periodos_sugeridos, notas)
  WHERE NOT EXISTS (
    SELECT 1 FROM public.cat_contenidos c
     WHERE c.nivel = v.nivel AND c.area = v.area AND c.grado = v.grado
       AND c.titulo = v.titulo)
  RETURNING id, nivel, area, grado, titulo
)
INSERT INTO public.marcas_catalogo (tabla, fila_id, nivel, area, grado, titulo, nota)
SELECT 'cat_contenidos', id, nivel, area, grado, titulo,
       'Grado fuera del selector: invisible para el maestro, visible en un volcado'
  FROM nuevas;
