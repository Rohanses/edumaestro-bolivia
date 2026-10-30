import { useState } from 'react'
import { Link } from 'react-router-dom'
import {
  AVISO_NO_AFILIACION,
  LEGAL,
  CONTACTO_ADMIN,
  hrefContactoAdmin,
} from '../constants/legal.js'
import { REDES } from '../constants/redes.js'
import SugerenciaModal from './SugerenciaModal.jsx'
import VersionDeLaApp from './VersionDeLaApp.jsx'

/**
 * Pie legal reutilizable: contacto (WhatsApp + correo + buzón de sugerencias),
 * aviso de no-afiliación al Ministerio y enlaces a Términos y Privacidad.
 * Se usa en login, registro, en el layout y en la landing.
 */
export default function LegalFooter({ className = '' }) {
  const [sugAbierta, setSugAbierta] = useState(false)

  return (
    <>
      <footer className={`text-center text-[11px] leading-relaxed text-slate-400 ${className}`}>
        {/* Contacto directo y buzón de opiniones */}
        <div className="mb-3 flex flex-wrap items-center justify-center gap-x-3 gap-y-1 text-xs text-slate-500">
          <span className="font-medium text-slate-600">¿Dudas o sugerencias?</span>
          {CONTACTO_ADMIN.whatsapp && (
            <a
              href={hrefContactoAdmin('Hola, tengo una consulta sobre PDCFast Bolivia.')}
              target="_blank"
              rel="noopener noreferrer"
              className="inline-flex items-center gap-1 py-1.5 text-[#075E54] hover:underline"
            >
              <svg
                className="h-3.5 w-3.5"
                viewBox="0 0 24 24"
                fill="currentColor"
                aria-hidden="true"
              >
                <path d="M17.472 14.382c-.297-.149-1.758-.867-2.03-.967-.273-.099-.471-.148-.67.15-.197.297-.767.966-.94 1.164-.173.199-.347.223-.644.075-.297-.15-1.255-.463-2.39-1.475-.883-.788-1.48-1.761-1.653-2.059-.173-.297-.018-.458.13-.606.134-.133.298-.347.446-.52.149-.174.198-.298.298-.497.099-.198.05-.371-.025-.52-.075-.149-.669-1.612-.916-2.207-.242-.579-.487-.5-.669-.51-.173-.008-.371-.01-.57-.01-.198 0-.52.074-.792.372s-1.04 1.016-1.04 2.479 1.065 2.876 1.213 3.074c.149.198 2.096 3.2 5.077 4.487.709.306 1.262.489 1.694.626.712.226 1.36.194 1.872.118.571-.085 1.758-.719 2.006-1.413.248-.694.248-1.289.173-1.413-.074-.124-.272-.198-.57-.347m-5.421 7.403h-.004a9.87 9.87 0 0 1-5.031-1.378l-.361-.214-3.741.982.998-3.648-.235-.374a9.86 9.86 0 0 1-1.51-5.26c.001-5.45 4.436-9.884 9.888-9.884 2.64 0 5.122 1.03 6.988 2.898a9.825 9.825 0 0 1 2.893 6.994c-.003 5.45-4.437 9.884-9.885 9.884" />
              </svg>
              WhatsApp
            </a>
          )}
          <span className="text-slate-300">·</span>
          <a
            href={`mailto:${CONTACTO_ADMIN.email}`}
            className="inline-block py-1.5 hover:text-primary hover:underline"
          >
            {CONTACTO_ADMIN.email}
          </a>
          <span className="text-slate-300">·</span>
          <button
            type="button"
            onClick={() => setSugAbierta(true)}
            className="inline-block py-1.5 hover:text-primary hover:underline"
          >
            Enviar sugerencia
          </button>
        </div>

        {/* Redes sociales oficiales (misma fuente que los botones flotantes) */}
        {REDES.length > 0 && (
          <div className="mb-3 flex flex-wrap items-center justify-center gap-x-3 gap-y-1 text-xs text-slate-500">
            <span className="font-medium text-slate-600">Síguenos</span>
            {REDES.map((r) => (
              <a
                key={r.key}
                href={r.url}
                target="_blank"
                rel="noopener noreferrer"
                title={`Síguenos en ${r.etiqueta}`}
                className={`inline-flex items-center gap-1 py-1.5 hover:underline ${r.texto}`}
              >
                <svg
                  className="h-3.5 w-3.5"
                  viewBox="0 0 24 24"
                  fill="currentColor"
                  aria-hidden="true"
                >
                  <path d={r.path} />
                </svg>
                {r.etiqueta}
              </a>
            ))}
          </div>
        )}

        <p className="mx-auto max-w-md">{AVISO_NO_AFILIACION}</p>
        <p className="mt-2">
          <Link to="/terminos" className="inline-block py-1.5 hover:text-primary hover:underline">
            Términos y Condiciones
          </Link>
          <span className="mx-1.5">·</span>
          <Link to="/privacidad" className="inline-block py-1.5 hover:text-primary hover:underline">
            Política de Privacidad
          </Link>
        </p>
        <p className="mt-1">
          © {new Date().getFullYear()} {LEGAL.empresa}
        </p>
        <VersionDeLaApp className="mt-2" />
      </footer>

      <SugerenciaModal open={sugAbierta} onClose={() => setSugAbierta(false)} />
    </>
  )
}
