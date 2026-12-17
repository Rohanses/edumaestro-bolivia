import { Link } from 'react-router-dom'
import Logo from './Logo.jsx'

// Pantalla que ven las familias mientras el espacio está cerrado por un rato
// (ver lib/familiaCerrada.js).
export default function FamiliaCerrada() {
  return (
    <div className="min-h-screen flex items-center justify-center px-4 bg-amber-50 dark:bg-slate-900">
      <div className="max-w-md w-full text-center bg-white dark:bg-slate-800 rounded-2xl shadow p-8">
        <div className="flex justify-center mb-4">
          <Logo size={56} />
        </div>
        <p className="text-5xl mb-3" aria-hidden="true">🛠️</p>
        <h1 className="text-2xl font-bold text-slate-800 dark:text-slate-100 mb-2">
          Estamos preparando novedades para ti
        </h1>
        <p className="text-slate-600 dark:text-slate-300 mb-6">
          El Espacio familia vuelve mañana con sorpresas para tus hijos. Sus chispas y
          su avance están guardados.
        </p>
        <Link to="/" className="text-blue-700 dark:text-blue-300 underline">
          Ir a la página principal
        </Link>
      </div>
    </div>
  )
}
