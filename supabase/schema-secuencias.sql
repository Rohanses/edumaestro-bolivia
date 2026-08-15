-- ════════════════════════════════════════════════════════════════════
-- SCHEMA: Secuencias didácticas (las 6 mejoras del UX del catálogo)
-- ════════════════════════════════════════════════════════════════════

-- 1. Nueva tabla: cat_secuencias_didacticas
-- Cada fila = una secuencia completa Práctica → Teoría → Producción → Valoración
-- El docente elige UNA secuencia y se llenan los 4 momentos del PDC.
CREATE TABLE IF NOT EXISTS public.cat_secuencias_didacticas (
  id                       uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  contenido_id             uuid NOT NULL REFERENCES public.cat_contenidos(id) ON DELETE CASCADE,
  titulo                   text NOT NULL,                                    -- "Tienda escolar comunitaria"
  descripcion_corta        text DEFAULT '',                                  -- mostrada en la card
  -- OJO: 'material_concreto' se reemplazó por 'creativa'. Los seis valores de
  -- aquí deben coincidir con src/constants/enfoques.js: un enfoque que no esté
  -- en ese archivo entra a la base pero sale sin etiqueta ni color en la app.
  enfoque                  text NOT NULL CHECK (enfoque IN (
                             'ludica','investigativa','creativa',
                             'cultural','productiva','integrada')),
  duracion_periodos        smallint NOT NULL DEFAULT 4,                      -- 2 | 4 | 6
  materiales_nivel         text NOT NULL DEFAULT 'basicos' CHECK (materiales_nivel IN (
                             'basicos','naturales','tecnologicos','mixto')),
  costo_aprox              text NOT NULL DEFAULT 'bs_0_10' CHECK (costo_aprox IN (
                             'bs_0_10','bs_10_30','bs_30_mas')),
  requiere_salir_aula      boolean NOT NULL DEFAULT false,
  fuera_aula_descripcion   text DEFAULT '',
  estacion_mes_sugerido    smallint CHECK (estacion_mes_sugerido BETWEEN 1 AND 12),
  -- Referencias a los 4 momentos (uno por tipo)
  practica_id              uuid REFERENCES public.cat_momentos_formativos(id) ON DELETE SET NULL,
  teoria_id                uuid REFERENCES public.cat_momentos_formativos(id) ON DELETE SET NULL,
  produccion_id            uuid REFERENCES public.cat_momentos_formativos(id) ON DELETE SET NULL,
  valoracion_id            uuid REFERENCES public.cat_momentos_formativos(id) ON DELETE SET NULL,
  -- Recursos y criterios sugeridos (para autollenar el PDC)
  recursos_sugeridos       uuid[] DEFAULT '{}',
  criterios_sugeridos      uuid[] DEFAULT '{}',
  -- Recomendación basada en uso (incrementa cuando un docente la elige)
  uso_count                integer NOT NULL DEFAULT 0,
  -- Metadatos
  notas                    text DEFAULT '',
  created_at               timestamptz DEFAULT now()
);

CREATE INDEX IF NOT EXISTS idx_secuencias_contenido ON public.cat_secuencias_didacticas (contenido_id);
CREATE INDEX IF NOT EXISTS idx_secuencias_enfoque   ON public.cat_secuencias_didacticas (enfoque);
CREATE INDEX IF NOT EXISTS idx_secuencias_mes       ON public.cat_secuencias_didacticas (estacion_mes_sugerido);
CREATE INDEX IF NOT EXISTS idx_secuencias_uso       ON public.cat_secuencias_didacticas (uso_count DESC);

ALTER TABLE public.cat_secuencias_didacticas ENABLE ROW LEVEL SECURITY;
DROP POLICY IF EXISTS secuencias_lectura ON public.cat_secuencias_didacticas;
CREATE POLICY secuencias_lectura ON public.cat_secuencias_didacticas
  FOR SELECT TO authenticated USING (true);

-- 2. Función para incrementar el contador de uso de forma atómica
CREATE OR REPLACE FUNCTION public.incrementar_uso_secuencia(secuencia_id uuid)
RETURNS void
LANGUAGE plpgsql
SECURITY DEFINER
AS $fn$
BEGIN
  UPDATE public.cat_secuencias_didacticas
     SET uso_count = uso_count + 1
   WHERE id = secuencia_id;
END;
$fn$;

-- 3. Permisos para que el frontend pueda llamar la función
GRANT EXECUTE ON FUNCTION public.incrementar_uso_secuencia(uuid) TO authenticated;
