import { Link } from 'react-router-dom'
import { AVISO_NO_AFILIACION, LEGAL } from '../constants/legal.js'

/**
 * Pie legal reutilizable: aviso de no-afiliación al Ministerio + enlaces a
 * Términos y Política de Privacidad. Se usa en login, registro y en el layout.
 */
export default function LegalFooter({ className = '' }) {
  return (
    <footer className={`text-center text-[11px] leading-relaxed text-slate-400 ${className}`}>
      <p className="mx-auto max-w-md">{AVISO_NO_AFILIACION}</p>
      <p className="mt-2">
        <Link to="/terminos" className="hover:text-primary hover:underline">
          Términos y Condiciones
        </Link>
        <span className="mx-1.5">·</span>
        <Link to="/privacidad" className="hover:text-primary hover:underline">
          Política de Privacidad
        </Link>
      </p>
      <p className="mt-1">
        © {new Date().getFullYear()} {LEGAL.empresa}
      </p>
    </footer>
  )
}
