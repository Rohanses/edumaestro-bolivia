-- EduMaestro Bolivia — esquema de base de datos
-- Ejecutar en: Supabase Dashboard > SQL Editor

-- 1. Perfiles de docentes
CREATE TABLE users (
  id uuid PRIMARY KEY REFERENCES auth.users ON DELETE CASCADE,
  nombre_completo text NOT NULL DEFAULT '',
  distrito text DEFAULT '',
  unidad_educativa text DEFAULT '',
  plan text NOT NULL DEFAULT 'free' CHECK (plan IN ('free','pro','institucional')),
  pdcs_mes integer NOT NULL DEFAULT 0,
  mes_contador text DEFAULT '',  -- formato 'YYYY-MM' para reseteo mensual
  created_at timestamptz DEFAULT now()
);

-- 2. PDCs generados
CREATE TABLE pdcs (
  id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  user_id uuid NOT NULL REFERENCES users(id) ON DELETE CASCADE,
  nivel text NOT NULL CHECK (nivel IN ('Inicial','Primaria','Secundaria')),
  area text NOT NULL,
  grado text NOT NULL,
  trimestre smallint NOT NULL CHECK (trimestre BETWEEN 1 AND 3),
  num_pdc smallint NOT NULL CHECK (num_pdc BETWEEN 1 AND 3),
  periodos_semana smallint NOT NULL DEFAULT 4,
  fecha_inicio date,
  fecha_fin date,
  distrito text DEFAULT '',
  unidad_educativa text DEFAULT '',
  director text DEFAULT '',
  maestro text DEFAULT '',
  objetivo_aprendizaje text DEFAULT '',
  semanas jsonb,        -- [{contenido, momentos, recursos, periodos}] x4
  criterios jsonb,      -- {ser:[], saber:[], hacer:[]}
  texto_generado text,  -- respuesta cruda de Claude
  docx_url text,        -- URL pública en Supabase Storage
  created_at timestamptz DEFAULT now()
);

-- 3. Row Level Security
ALTER TABLE users ENABLE ROW LEVEL SECURITY;
ALTER TABLE pdcs ENABLE ROW LEVEL SECURITY;

CREATE POLICY "solo_propio_users" ON users FOR ALL USING (auth.uid() = id);
CREATE POLICY "solo_propios_pdcs" ON pdcs FOR ALL USING (auth.uid() = user_id);

-- 4. Trigger: crear perfil automático al registrarse
CREATE OR REPLACE FUNCTION handle_new_user()
RETURNS trigger AS $$
BEGIN
  INSERT INTO public.users (id, nombre_completo)
  VALUES (new.id, COALESCE(new.raw_user_meta_data->>'nombre_completo',''));
  RETURN new;
END;
$$ LANGUAGE plpgsql SECURITY DEFINER;

CREATE TRIGGER on_auth_user_created
  AFTER INSERT ON auth.users
  FOR EACH ROW EXECUTE PROCEDURE handle_new_user();
