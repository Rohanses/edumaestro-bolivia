import { useState } from 'react'
import Modal from './ui/Modal.jsx'

/**
 * Pasar el cuaderno a la gestión siguiente (lib/nuevaGestion.js).
 *
 * POR QUÉ ASÍ. Es algo que se hace una vez al año y no tiene vuelta atrás en
 * el equipo ni en la cuenta: el cuaderno nuevo reemplaza al viejo. Por eso la
 * copia de la gestión que terminó va PRIMERO y sin ella no se puede empezar, y
 * sólo hay una pregunta (¿con qué estudiantes?).
 */

/** La tarjeta del día a día cuando la gestión ya terminó. */
export function AvisoNuevaGestion({ gestion, siguiente, onAbrir, onPosponer }) {
  return (
    <section
      aria-label={`Empezar la gestión ${siguiente}`}
      className="flex flex-col gap-3 rounded-2xl border border-primary/30 bg-primary/5 p-4 sm:flex-row sm:items-center"
    >
      <span className="text-3xl" aria-hidden="true">
        🎒
      </span>
      <p className="min-w-0 flex-1 text-sm text-slate-700">
        <strong className="block text-slate-900">Terminó tu gestión {gestion}.</strong>
        Cuando tengas tus listas nuevas, empieza {siguiente} aquí. Tu {gestion} queda guardado en una copia.
      </p>
      <div className="grid shrink-0 grid-cols-2 gap-2 sm:flex">
        <button
          type="button"
          onClick={onAbrir}
          className="rounded-lg bg-primary px-4 py-2 text-sm font-semibold text-white hover:bg-primary-dark"
        >
          Empezar {siguiente}
        </button>
        <button
          type="button"
          onClick={onPosponer}
          className="rounded-lg border border-border bg-card px-4 py-2 text-sm font-medium text-slate-600 hover:border-primary"
        >
          Todavía no
        </button>
      </div>
    </section>
  )
}

const opcion = (activa) =>
  `flex w-full items-start gap-3 rounded-xl border-2 p-3 text-left ${activa ? 'border-primary bg-primary/5' : 'border-border bg-card hover:border-primary/50'}`

export default function NuevaGestion({
  abierto,
  gestion,
  siguiente,
  nombreArchivo,
  onGuardarCopia,
  onDescargarDocumentos,
  onEmpezar,
  onCerrar,
}) {
  const [copiaLista, setCopiaLista] = useState(false)
  const [conservarListas, setConservarListas] = useState(false)

  function guardar() {
    if (onGuardarCopia?.()) setCopiaLista(true)
  }

  return (
    <Modal
      open={abierto}
      onClose={onCerrar}
      title={`Empezar la gestión ${siguiente}`}
      size="md"
      footer={
        <div className="flex items-center justify-end gap-2">
          <button
            type="button"
            onClick={onCerrar}
            className="rounded-lg border border-slate-300 px-3 py-2 text-sm text-slate-700 hover:border-primary hover:text-primary"
          >
            Cancelar
          </button>
          <button
            type="button"
            disabled={!copiaLista}
            onClick={() => onEmpezar?.({ conservarListas })}
            className="rounded-lg bg-primary px-4 py-2 text-sm font-semibold text-white hover:bg-primary/90 disabled:opacity-50"
          >
            Empezar {siguiente}
          </button>
        </div>
      }
    >
      <div className="space-y-4 text-sm text-slate-700">
        <section>
          <h3 className="font-semibold text-slate-900">1. Guarda tu {gestion}</h3>
          <p className="mt-1 text-xs text-slate-500">
            Es todo tu cuaderno: listas, asistencia, notas y tareas. Puedes volver a abrirlo cuando quieras con
            «📂 Abrir una copia», arriba, junto a tu unidad educativa.
          </p>
          {copiaLista ? (
            <p role="status" className="mt-2 rounded-lg bg-success/10 px-3 py-2 text-xs font-medium text-success">
              ✓ Copia guardada en tus Descargas: {nombreArchivo}
            </p>
          ) : (
            <button
              type="button"
              onClick={guardar}
              className="mt-2 w-full rounded-lg bg-primary px-4 py-2.5 text-sm font-semibold text-white hover:bg-primary-dark"
            >
              ⬇️ Guardar copia de {gestion}
            </button>
          )}
          {onDescargarDocumentos ? (
            <button
              type="button"
              onClick={onDescargarDocumentos}
              className="mt-2 text-xs font-semibold text-primary underline"
            >
              ¿Te falta el PDF o el Excel de {gestion} para firmar? Descárgalos antes
            </button>
          ) : null}
        </section>

        <section>
          <h3 className="font-semibold text-slate-900">2. ¿Con qué estudiantes empiezas {siguiente}?</h3>
          <div className="mt-2 space-y-2" role="radiogroup" aria-label="Con qué estudiantes empiezas">
            <button
              type="button"
              role="radio"
              aria-checked={!conservarListas}
              onClick={() => setConservarListas(false)}
              className={opcion(!conservarListas)}
            >
              <span aria-hidden="true">📋</span>
              <span>
                <strong className="block text-slate-900">Pegaré mis listas nuevas</strong>
                <span className="text-xs text-slate-500">Lo de siempre: cursos nuevos cada año.</span>
              </span>
            </button>
            <button
              type="button"
              role="radio"
              aria-checked={conservarListas}
              onClick={() => setConservarListas(true)}
              className={opcion(conservarListas)}
            >
              <span aria-hidden="true">👥</span>
              <span>
                <strong className="block text-slate-900">Sigo con los mismos estudiantes</strong>
                <span className="text-xs text-slate-500">Se quedan las listas y sus NEE; luego corriges el curso.</span>
              </span>
            </button>
          </div>
        </section>

        <p className="rounded-lg bg-slate-50 px-3 py-2 text-xs text-slate-600">
          <strong>Se queda:</strong> tu unidad educativa, tu área, tu horario y cómo imprimes.{' '}
          <strong>Empieza en cero:</strong> asistencia, notas, tareas, pruebas, observaciones y los PDC elegidos (tus
          PDC siguen en «Mis PDC»).
        </p>
      </div>
    </Modal>
  )
}
