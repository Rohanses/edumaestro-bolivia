-- Carga las secuencias de CONTINUACIÓN de las áreas de dos semanas por secuencia
-- de Primaria (Artes, Música, Técnica y Valores; ver src/lib/temasSugeridos.js
-- AREAS_DOS_SEMANAS y src/lib/secuenciaContinuacion.js).
--
-- POR QUÉ UNA FUNCIÓN: son ~216 secuencias. Con un INSERT por momento, criterio
-- y secuencia, cada una ocupaba ~4,5 KB de SQL; así basta pasarle el JSON que
-- genera scripts/ampliacion-primaria/generar.mjs.
--
-- Idempotente: no repite la continuación de un tema que ya la tiene. FALLA si un
-- tema no existe —mejor un error que una secuencia suelta—. Sólo la usa quien
-- administra la base: no se concede a anon ni a authenticated.
CREATE OR REPLACE FUNCTION public.cargar_continuaciones(datos jsonb)
RETURNS integer
LANGUAGE plpgsql
SECURITY INVOKER
SET search_path = public
AS $$
DECLARE
  c jsonb;
  dim text;
  tema uuid;
  k uuid;
  crits uuid[];
  m_practica uuid; m_teoria uuid; m_produccion uuid; m_valoracion uuid;
  nota text := datos->>'nota';
  n integer := 0;
BEGIN
  IF nota IS NULL OR nota NOT LIKE 'Ampliación 2026: continuación%' THEN
    RAISE EXCEPTION 'La nota tiene que empezar con «Ampliación 2026: continuación»';
  END IF;
  FOR c IN SELECT * FROM jsonb_array_elements(datos->'continuaciones') LOOP
    SELECT id INTO tema FROM cat_contenidos
     WHERE nivel = datos->>'nivel' AND area = datos->>'area' AND grado = datos->>'grado'
       AND titulo = c->>'tema' AND coalesce(notas, '') NOT LIKE 'Planes y Programas%'
     LIMIT 1;
    IF tema IS NULL THEN
      RAISE EXCEPTION 'No existe el tema «%» (%, %)', c->>'tema', datos->>'area', datos->>'grado';
    END IF;
    CONTINUE WHEN EXISTS (
      SELECT 1 FROM cat_secuencias_didacticas
       WHERE contenido_id = tema AND notas LIKE 'Ampliación 2026: continuación%'
    );

    INSERT INTO cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, notas)
      VALUES (datos->>'nivel', datos->>'area', 'Práctica', c->>'practica', '1 período', nota) RETURNING id INTO m_practica;
    INSERT INTO cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, notas)
      VALUES (datos->>'nivel', datos->>'area', 'Teoría', c->>'teoria', '1 período', nota) RETURNING id INTO m_teoria;
    INSERT INTO cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, notas)
      VALUES (datos->>'nivel', datos->>'area', 'Producción', c->>'produccion', '1 período', nota) RETURNING id INTO m_produccion;
    INSERT INTO cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, notas)
      VALUES (datos->>'nivel', datos->>'area', 'Valoración', c->>'valoracion', '1 período', nota) RETURNING id INTO m_valoracion;

    crits := '{}';
    FOR dim IN SELECT unnest(ARRAY['SER', 'SABER', 'HACER']) LOOP
      CONTINUE WHEN c->'criterios'->>dim IS NULL;
      INSERT INTO cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, notas)
        VALUES (datos->>'nivel', datos->>'area', dim, c->'criterios'->>dim,
                CASE dim WHEN 'SER' THEN 'actitudinal' WHEN 'SABER' THEN 'conceptual' ELSE 'procedimental' END,
                nota)
        RETURNING id INTO k;
      crits := crits || k;
    END LOOP;

    INSERT INTO cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, materiales_nivel,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, notas)
    VALUES (tema, c->>'titulo', c->>'descripcion_corta', c->>'enfoque', 'basicos',
            m_practica, m_teoria, m_produccion, m_valoracion, crits, nota);
    n := n + 1;
  END LOOP;
  RETURN n;
END $$;

REVOKE ALL ON FUNCTION public.cargar_continuaciones(jsonb) FROM PUBLIC, anon, authenticated;
