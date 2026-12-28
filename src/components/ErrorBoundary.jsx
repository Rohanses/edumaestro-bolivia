import { Component } from 'react'
import { esErrorDeVersion, recargarUnaVez } from '../lib/recargaPorVersion.js'
import { registrarError } from '../lib/registroErrores.js'

// Límite de errores global. Captura cualquier excepción no controlada durante
// el renderizado del árbol de React y muestra un mensaje amable en lugar de
// dejar la pantalla en blanco. Debe ser un componente de clase: React solo
// expone getDerivedStateFromError / componentDidCatch en clases.
export default class ErrorBoundary extends Component {
  constructor(props) {
    super(props)
    this.state = { tieneError: false }
  }

  static getDerivedStateFromError() {
    return { tieneError: true }
  }

  componentDidCatch(error, info) {
    // La pantalla es de una versión que ya no está en el servidor: con recargar
    // basta, sin pasar por «Algo salió mal» (ver lib/recargaPorVersion.js).
    if (esErrorDeVersion(error) && recargarUnaVez()) return
    // Queda en /admin → Errores (lib/registroErrores.js).
    registrarError(error)
    console.error('Error no controlado en la aplicación:', error, info)
  }

  manejarRecarga = () => {
    window.location.reload()
  }

  render() {
    if (this.state.tieneError) {
      return (
        <div className="min-h-screen flex items-center justify-center p-6 bg-gray-50">
          <div className="max-w-md w-full text-center bg-card rounded-2xl shadow-sm p-8">
            <div className="text-5xl mb-4" aria-hidden="true">
              😕
            </div>
            <h1 className="text-xl font-semibold text-gray-900 mb-2">Algo salió mal</h1>
            <p className="text-gray-600 mb-6">
              Ocurrió un problema inesperado al mostrar esta página. Puedes recargar para intentarlo
              de nuevo. Si el problema continúa, vuelve más tarde.
            </p>
            <button
              type="button"
              onClick={this.manejarRecarga}
              className="inline-flex items-center justify-center rounded-lg bg-primary px-5 py-2.5 font-medium text-white hover:opacity-90 transition"
            >
              Recargar la página
            </button>
          </div>
        </div>
      )
    }

    return this.props.children
  }
}
