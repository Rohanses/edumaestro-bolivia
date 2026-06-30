import { StrictMode } from 'react'
import { createRoot } from 'react-dom/client'
import { registerSW } from 'virtual:pwa-register'
import App from './App.jsx'
import './index.css'

// autoUpdate: al detectar una nueva versión, el SW se activa y recarga solo.
// Además revisamos periódicamente por si la PWA queda abierta en el móvil
// (de otro modo el celular podría quedarse con una versión vieja).
registerSW({
  immediate: true,
  onRegisteredSW(_swUrl, registration) {
    if (registration) {
      setInterval(() => registration.update(), 60 * 60 * 1000) // cada hora
    }
  },
})

createRoot(document.getElementById('root')).render(
  <StrictMode>
    <App />
  </StrictMode>,
)
