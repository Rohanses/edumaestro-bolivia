import { hrefContactoAdmin } from '../constants/legal.js'
import { ICONO_WHATSAPP, REDES } from '../constants/redes.js'

// Botones flotantes visibles en todas las pantallas: WhatsApp (contacto directo)
// y las redes sociales oficiales. Van apilados en una columna anclada abajo a la
// derecha; en móvil se suben (bottom-24) para no quedar tapados por la barra de
// navegación inferior. WhatsApp va ABAJO y más grande por ser la acción principal.

function BotonFlotante({ href, etiqueta, titulo, path, fondo, anillo, grande = false }) {
  const tamano = grande ? 'h-14 w-14' : 'h-11 w-11'
  const icono = grande ? 'h-7 w-7' : 'h-5 w-5'
  return (
    <a
      href={href}
      target="_blank"
      rel="noopener noreferrer"
      aria-label={etiqueta}
      title={titulo ?? etiqueta}
      className={`flex ${tamano} items-center justify-center rounded-full ${fondo} text-white shadow-lg transition-transform hover:scale-110 focus:outline-none focus:ring-2 ${anillo} focus:ring-offset-2`}
    >
      <svg className={icono} viewBox="0 0 24 24" fill="currentColor" aria-hidden="true">
        <path d={path} />
      </svg>
    </a>
  )
}

export default function BotonesFlotantes({
  mensaje = 'Hola, tengo una consulta sobre PDCFast Bolivia.',
}) {
  return (
    <div className="fixed bottom-24 right-4 z-40 flex flex-col items-center gap-2 md:bottom-6 md:right-6">
      {REDES.map((r) => (
        <BotonFlotante
          key={r.key}
          href={r.url}
          etiqueta={`Síguenos en ${r.etiqueta}`}
          titulo={`Síguenos en ${r.etiqueta}`}
          path={r.path}
          fondo={r.fondo}
          anillo={r.anillo}
        />
      ))}
      <BotonFlotante
        href={hrefContactoAdmin(mensaje)}
        etiqueta="Contactar por WhatsApp"
        titulo="¿Necesitas ayuda? Escríbenos por WhatsApp"
        path={ICONO_WHATSAPP}
        fondo="bg-[#25D366]"
        anillo="focus:ring-[#25D366]/50"
        grande
      />
    </div>
  )
}
