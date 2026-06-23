import { createClient } from '@supabase/supabase-js'

// Validación formal de las variables de entorno requeridas. Se ejecuta al
// importar el módulo (es decir, al arrancar la app). Devuelve los valores
// presentes y la lista de los que faltan, sin lanzar excepciones, para no
// dejar la pantalla en blanco: ver `.env.example` para el formato esperado.
function validarEntorno() {
  const requeridas = {
    VITE_SUPABASE_URL: import.meta.env.VITE_SUPABASE_URL,
    VITE_SUPABASE_ANON_KEY: import.meta.env.VITE_SUPABASE_ANON_KEY,
  }
  const faltantes = Object.entries(requeridas)
    .filter(([, valor]) => !valor)
    .map(([nombre]) => nombre)

  if (faltantes.length > 0) {
    console.error(
      `[EduMaestro] Faltan variables de entorno: ${faltantes.join(', ')}. ` +
        'Copia .env.example como .env.local y completa los valores del proyecto Supabase. ' +
        'La app no podrá conectarse a Supabase hasta configurarlas.',
    )
  }

  return requeridas
}

const { VITE_SUPABASE_URL: supabaseUrl, VITE_SUPABASE_ANON_KEY: supabaseAnonKey } = validarEntorno()

// Los valores de respaldo evitan que createClient lance y deje la app en blanco
// cuando las variables de entorno aún no están configuradas.
export const supabase = createClient(
  supabaseUrl || 'https://placeholder.supabase.co',
  supabaseAnonKey || 'clave-anon-no-configurada',
  {
    auth: {
      persistSession: true,
      autoRefreshToken: true,
      detectSessionInUrl: true,
    },
  },
)

// `authReady` se resuelve cuando la sesión inicial ya se restauró desde el
// almacenamiento. Las consultas al catálogo la esperan para no salir como
// anónimas (RLS las dejaría vacías) durante la carga/refresco de la página.
export const authReady = supabase.auth
  .getSession()
  .then(() => true)
  .catch(() => true)
