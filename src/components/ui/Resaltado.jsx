import { partirResaltado } from '../../lib/buscarTemas.js'

/**
 * El texto con lo buscado marcado en amarillo.
 *
 * Sin esto, buscar «exvinculación» devuelve tres tarjetas y el maestro tiene
 * que leerlas enteras para ver por qué salieron: la palabra estaba en la
 * descripción, no en el título.
 */
export default function Resaltado({ texto, terminos = [], className = '' }) {
  const trozos = partirResaltado(texto, terminos)
  return (
    <span className={className}>
      {trozos.map((t, i) =>
        t.resalta ? (
          <mark key={i} className="rounded bg-amber-300/90 px-0.5 font-semibold text-slate-900">
            {t.texto}
          </mark>
        ) : (
          <span key={i}>{t.texto}</span>
        ),
      )}
    </span>
  )
}
