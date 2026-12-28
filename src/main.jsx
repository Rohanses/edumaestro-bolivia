import { StrictMode } from 'react'
import { createRoot } from 'react-dom/client'
import { registerSW } from 'virtual:pwa-register'
import App from './App.jsx'
import {
  conectarServiceWorker,
  preguntarAntesDeActualizar,
  versionNuevaLista,
} from './lib/versionNueva.js'
import { recargarUnaVez } from './lib/recargaPorVersion.js'
import './index.css'
import { esChispa } from './lib/sitio.js'
import { aplicarMarcaChispa } from './lib/marcaChispa.js'
import { escucharInstalacion } from './lib/appChispa.js'
import { escucharErrores } from './lib/registroErrores.js'
import { supabase } from './lib/supabase.js'

// Los errores de JavaScript quedan en /admin → Errores (28-12-2026), sin datos
// del maestro ni de estudiantes. En la computadora del programador, no.
if (import.meta.env.PROD) {
  escucharErrores({
    enviar: (r) => supabase.rpc('registrar_error', r),
    contexto: () => ({
      ruta: window.location.pathname,
      sitio: esChispa() ? 'chispa' : 'pdcfaster',
      version: __VERSION_APP__,
      navegador: navigator.userAgent,
    }),
  })
}

// chispa.pdcfaster.com: la misma app con la cara de CHISPA (ver lib/sitio.js),
// instalable aparte y sin recargas sorpresa a mitad de un juego.
if (esChispa()) {
  aplicarMarcaChispa()
  escucharInstalacion()
  preguntarAntesDeActualizar()
}

// Retirar la caché REST antigua: las respuestas autenticadas no se comparten
// entre sesiones. La persistencia educativa está separada por usuario en IndexedDB.
if ('caches' in globalThis) caches.delete('supabase-api').catch(() => {})

// Una pantalla de una versión que ya no está en el servidor: recargar trae la
// nueva (ver lib/recargaPorVersion.js). Vite avisa así cuando falla la precarga.
window.addEventListener('vite:preloadError', (event) => {
  if (recargarUnaVez()) event.preventDefault()
})

// ¿Ya había una versión guardada mandando? Si no, ésta es la primera visita del
// equipo: se instala la app y no hay nada que recargar.
const veniaDeOtraVersion = Boolean(navigator.serviceWorker?.controller)

// La versión nueva se busca al abrir, cada media hora y CADA VEZ que el maestro
// vuelve a la app (antes sólo cada hora: seguía viendo la versión vieja). Cuando
// llega, `versionNuevaLista` decide si recargar ya o esperar a que salga de una
// pantalla con trabajo a medias.
const actualizarSW = registerSW({
  immediate: true,
  // Red de seguridad: si alguna versión llegara a quedarse en espera, esto la
  // destraba. Desde 2026-09-23 el service worker se activa solo (`skipWaiting`),
  // así que la señal de siempre es la de `onRegisteredSW`, no ésta.
  onNeedRefresh() {
    versionNuevaLista(() => actualizarSW(true), window.location.pathname)
  },
  onRegisteredSW(_swUrl, registration) {
    if (!registration) return
    conectarServiceWorker({ registration, forzar: () => actualizarSW(true) })

    // CUÁL ES LA SEÑAL. Como el service worker nuevo ya no espera permiso para
    // tomar el mando, nunca pasa por «en espera»: se instala y se activa. Así que
    // lo que avisa de que hay versión nueva es que un worker distinto del que
    // manda llegue a `activated`. Desde ahí la página vieja sigue en pantalla
    // —no se le arrebata el control— hasta que recarguemos cuando convenga.
    registration.addEventListener('updatefound', () => {
      const entrante = registration.installing
      if (!entrante || !veniaDeOtraVersion) return
      entrante.addEventListener('statechange', () => {
        if (entrante.state === 'activated') {
          versionNuevaLista(() => window.location.reload(), window.location.pathname)
        }
      })
    })

    const buscar = () => {
      if (navigator.onLine !== false) registration.update().catch(() => {})
    }
    setInterval(buscar, 30 * 60 * 1000)
    document.addEventListener('visibilitychange', () => {
      if (document.visibilityState === 'visible') buscar()
    })
  },
})

createRoot(document.getElementById('root')).render(
  <StrictMode>
    <App />
  </StrictMode>,
)
