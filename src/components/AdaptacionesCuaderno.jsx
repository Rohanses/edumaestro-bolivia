import { useState } from 'react'
import Modal from './ui/Modal.jsx'
import { nombreNecesidad } from '../lib/neeCuaderno.js'

const AREA_CLS =
  'w-full rounded-lg border border-border bg-card px-2.5 py-1.5 text-xs text-slate-800 focus:outline-none focus:ring-2 focus:ring-primary/40'

/**
 * Las adaptaciones de los PDC, desde el cuaderno (pedido del usuario,
 * 09-10-2026: «que se gestione ahí mismo»). El panel dice qué PDC del
 * trimestre no cubren todavía a los estudiantes con necesidades; la ventana
 * muestra lo que propone el banco para cada uno, deja corregirlo y lo guarda
 * en cada PDC, sin salir del cuaderno y sin gastar créditos.
 *
 * @param pendientes [{ id, pdc, etiqueta, num, periodo, cuantos, necesidades }]
 */
export function PanelAdaptaciones({ pendientes = [], conNee = 0, onRevisar, ocupado }) {
  if (!conNee) return null
  return (
    <div
      id="adaptaciones-cuaderno"
      className="scroll-mt-4 rounded-xl border border-slate-200 bg-card p-3"
    >
      <p className="text-sm font-semibold text-slate-900">Adaptaciones de tus estudiantes</p>
      {pendientes.length ? (
        <>
          <p className="mt-0.5 text-xs leading-5 text-slate-600">
            Tienes {conNee} {conNee === 1 ? 'estudiante' : 'estudiantes'} con necesidades
            educativas. Estos PDC todavía no los mencionan:
          </p>
          <ul className="mt-1.5 space-y-0.5 text-xs text-slate-700">
            {pendientes.map((p) => (
              <li key={p.id}>
                <span className="font-semibold">
                  {p.etiqueta} · PDC {p.num}
                </span>{' '}
                ({p.periodo}): falta{p.cuantos === 1 ? '' : 'n'} {p.cuantos}{' '}
                {p.cuantos === 1 ? 'estudiante' : 'estudiantes'}
              </li>
            ))}
          </ul>
          <button
            type="button"
            onClick={onRevisar}
            disabled={ocupado}
            className="mt-2 rounded-lg bg-primary px-4 py-2 text-sm font-semibold text-white hover:bg-primary/90 disabled:opacity-50"
          >
            {ocupado
              ? 'Preparando…'
              : `Revisar y agregar las adaptaciones (${pendientes.length} PDC)`}
          </button>
          <p className="mt-1 text-[11px] text-slate-500">
            Salen del banco oficial según cada necesidad y el área, sin nombres. Las revisas y
            corriges antes de guardar. No se cobra: se actualizan tus PDC.
          </p>
        </>
      ) : (
        <p className="mt-0.5 text-xs text-success">
          ✓ Tus PDC del trimestre ya incluyen las adaptaciones de tus {conNee}{' '}
          {conNee === 1 ? 'estudiante' : 'estudiantes'} con necesidades.
        </p>
      )}
    </div>
  )
}

/**
 * @param revision { fase: 'revisar'|'guardando'|'listo', items: [{ id, pdc, etiqueta, num, periodo, propuesta, estado, error }] }
 */
export function RevisarAdaptaciones({ revision, onCerrar, onGuardar, onWord, descargando }) {
  // La ventana se abre con la propuesta del banco y lo que se edita queda aquí
  // hasta guardar. Cada vez que se abre, el cuaderno la vuelve a montar (key).
  const [items, setItems] = useState(revision?.items ?? [])
  if (!revision) return null
  const { fase } = revision
  const cambiar = (i, cambios) =>
    setItems((xs) =>
      xs.map((x, k) => (k === i ? { ...x, propuesta: { ...x.propuesta, ...cambios } } : x)),
    )
  const cambiarFila = (i, j, campo, valor) =>
    setItems((xs) =>
      xs.map((x, k) =>
        k === i
          ? {
              ...x,
              propuesta: {
                ...x.propuesta,
                significativas: x.propuesta.significativas.map((e, m) =>
                  m === j ? { ...e, [campo]: valor } : e,
                ),
              },
            }
          : x,
      ),
    )
  const lista = fase === 'revisar' ? items : revision.items
  const hechos = lista.filter((x) => x.estado === 'listo').length
  const titulo =
    fase === 'revisar'
      ? 'Adaptaciones para tus PDC'
      : fase === 'guardando'
        ? 'Guardando las adaptaciones…'
        : hechos === lista.length
          ? `¡Listo! ${hechos === 1 ? 'Tu PDC ya incluye' : `Tus ${hechos} PDC ya incluyen`} las adaptaciones`
          : `Se actualizaron ${hechos} de ${lista.length} PDC`
  const footer =
    fase === 'revisar' ? (
      <div className="flex flex-wrap justify-end gap-2">
        <button
          type="button"
          onClick={onCerrar}
          className="rounded-lg border border-slate-300 px-4 py-2 text-sm font-semibold text-slate-700"
        >
          Cancelar
        </button>
        <button
          type="button"
          onClick={() => onGuardar(items)}
          className="rounded-lg bg-primary px-4 py-2 text-sm font-semibold text-white hover:bg-primary/90"
        >
          Guardar en {items.length === 1 ? 'el PDC' : `los ${items.length} PDC`} (sin costo)
        </button>
      </div>
    ) : fase === 'listo' ? (
      <div className="flex justify-end">
        <button
          type="button"
          onClick={onCerrar}
          className="rounded-lg bg-primary px-4 py-2 text-sm font-semibold text-white"
        >
          Listo
        </button>
      </div>
    ) : (
      <p className="text-xs text-slate-500">No cierres esta ventana.</p>
    )
  return (
    <Modal
      open
      onClose={fase === 'guardando' ? () => {} : onCerrar}
      title={titulo}
      footer={footer}
      size="lg"
    >
      <div className="space-y-3">
        {fase === 'revisar' ? (
          <p className="text-sm text-slate-600">
            Esto es lo que se agrega a cada PDC, según las necesidades de sus estudiantes (sin
            nombres). Corrige lo que quieras; lo que ya tenían tus PDC no se toca.
          </p>
        ) : null}
        {lista.map((x, i) => (
          <div
            key={x.id}
            className={`rounded-lg border p-2.5 ${
              x.estado === 'listo'
                ? 'border-success/40 bg-success/5'
                : x.estado === 'error'
                  ? 'border-danger/40 bg-danger/5'
                  : 'border-slate-200'
            }`}
          >
            <div className="flex flex-wrap items-center justify-between gap-2">
              <p className="text-sm font-semibold text-slate-800">
                {x.estado === 'listo' ? '✓ ' : x.estado === 'error' ? '✕ ' : ''}
                {x.etiqueta} · PDC {x.num}{' '}
                <span className="font-normal text-slate-500">({x.periodo})</span>
              </p>
              {x.estado === 'listo' && x.pdcGuardado ? (
                <button
                  type="button"
                  onClick={() => onWord(x.pdcGuardado)}
                  disabled={Boolean(descargando)}
                  className="rounded-md border border-success/40 bg-card px-2.5 py-1 text-xs font-semibold text-success disabled:opacity-60"
                >
                  {descargando === x.pdcGuardado.id ? '…' : '⬇ Word'}
                </button>
              ) : null}
            </div>
            {x.gradoNuevo && fase === 'revisar' ? (
              <p className="mt-0.5 text-[11px] text-slate-500">
                Lo usan varios paralelos: el PDC quedará a nombre de {x.gradoNuevo} (antes decía{' '}
                {x.pdc.grado}).
              </p>
            ) : null}
            {x.error ? <p className="mt-1 text-xs text-danger">{x.error}</p> : null}
            {fase === 'revisar' ? (
              <div className="mt-2 space-y-2">
                {x.propuesta.general ? (
                  <label className="block text-xs font-medium text-slate-700">
                    Adaptación general del curso (apoyos de acceso)
                    <textarea
                      rows={3}
                      value={x.propuesta.general}
                      onChange={(e) => cambiar(i, { general: e.target.value })}
                      className={`${AREA_CLS} mt-1`}
                    />
                  </label>
                ) : null}
                {x.propuesta.significativas.map((e, j) => (
                  <div key={j} className="rounded-md bg-primary/5 p-2">
                    <p className="text-xs font-semibold text-slate-800">
                      {nombreNecesidad(e) || e.tipo}
                      {e.cantidad
                        ? ` · ${e.cantidad} ${e.cantidad === 1 ? 'estudiante' : 'estudiantes'}`
                        : ''}
                    </p>
                    {[
                      ['adaptacion', 'Adaptación', 3],
                      ['criterio', 'Criterio de evaluación', 2],
                      ['indicador', 'Indicador', 2],
                    ].map(([campo, rotulo, filas]) => (
                      <label
                        key={campo}
                        className="mt-1.5 block text-[11px] font-medium text-slate-600"
                      >
                        {rotulo}
                        <textarea
                          rows={filas}
                          value={e[campo] ?? ''}
                          onChange={(ev) => cambiarFila(i, j, campo, ev.target.value)}
                          className={`${AREA_CLS} mt-0.5`}
                        />
                      </label>
                    ))}
                  </div>
                ))}
              </div>
            ) : null}
          </div>
        ))}
      </div>
    </Modal>
  )
}
