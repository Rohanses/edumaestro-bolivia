import { Link } from 'react-router-dom'
import Logo from './Logo.jsx'
import { LEGAL } from '../constants/legal.js'

/**
 * Shell para las páginas legales (Términos, Privacidad). Cabecera con logo,
 * título, fecha de actualización y un contenedor de lectura. Las secciones se
 * pasan como children. Accesible sin sesión.
 */
export default function LegalLayout({ titulo, children }) {
  return (
    <main className="min-h-screen bg-surface">
      <div className="mx-auto max-w-2xl px-4 py-8">
        <div className="mb-6 flex items-center justify-between">
          <Link to="/login">
            <Logo size={36} conNombre />
          </Link>
          <Link to="/login" className="text-sm font-medium text-primary hover:underline">
            ← Volver
          </Link>
        </div>

        <h1 className="text-2xl font-bold text-slate-900">{titulo}</h1>
        <p className="mt-1 text-sm text-slate-500">
          Última actualización: {LEGAL.actualizado} · Versión {LEGAL.version}
        </p>

        <div className="legal-body mt-6 space-y-5 text-sm leading-relaxed text-slate-700">
          {children}
        </div>
      </div>
    </main>
  )
}

/** Sección numerada de un documento legal. */
export function Seccion({ titulo, children }) {
  return (
    <section className="space-y-2">
      <h2 className="text-base font-semibold text-slate-900">{titulo}</h2>
      {children}
    </section>
  )
}
