import { StrictMode } from 'react'
import { createRoot } from 'react-dom/client'
import { registerSW } from 'virtual:pwa-register'
import App from './App.jsx'
import { versionNuevaLista } from './lib/versionNueva.js'
import './index.css'

// Retirar la caché REST antigua: las respuestas autenticadas no se comparten
// entre sesiones. La persistencia educativa está separada por usuario en IndexedDB.
if ('caches' in globalThis) caches.delete('supabase-api').catch(() => {})

// La versión nueva se busca al abrir, cada media hora y CADA VEZ que el maestro
// vuelve a la app (antes sólo cada hora: seguía viendo la versión vieja). Cuando
// llega, `versionNuevaLista` decide si recargar ya o esperar a que salga de una
// pantalla con trabajo a medias.
const actualizarSW = registerSW({
  immediate: true,
  onNeedRefresh() {
    versionNuevaLista(() => actualizarSW(true), window.location.pathname)
  },
  onRegisteredSW(_swUrl, registration) {
    if (!registration) return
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
