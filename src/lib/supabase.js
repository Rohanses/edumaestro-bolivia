import { createClient } from '@supabase/supabase-js'
import { esChispa, guardarDatosTraidos, leerTraspaso } from './sitio.js'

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
      `[PDCFast] Faltan variables de entorno: ${faltantes.join(', ')}. ` +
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
//
// En CHISPA, si se llegó desde pdcfaster.com, el enlace trae en el `#` lo del
// celular y, a veces, la sesión (ver lib/sitio.js). Se guarda, se borra de la
// barra —que no quede en el historial ni en una captura— y la sesión se pone
// ANTES de que la app decida si hay alguien adentro.
function recibirTraspaso() {
  if (typeof window === 'undefined' || !esChispa()) return Promise.resolve()
  const t = leerTraspaso(window.location.hash)
  if (!t) return Promise.resolve()
  guardarDatosTraidos(t.datos)
  window.history.replaceState(null, '', window.location.pathname + window.location.search)
  if (!t.sesion) return Promise.resolve()
  return supabase.auth.setSession(t.sesion).catch(() => {})
}

export const authReady = recibirTraspaso()
  .then(() => supabase.auth.getSession())
  .then(() => true)
  .catch(() => true)
