import { useState } from 'react'
import Modal from './ui/Modal.jsx'
import { expandirRango } from '../lib/calendarioEscolar.js'
import { MOTIVOS_SIN_CLASES, cursosConListaEseDia, textoSinClases } from '../lib/diasSinClases.js'

const DIAS = ['domingo', 'lunes', 'martes', 'miércoles', 'jueves', 'viernes', 'sábado']
const fechaLarga = (iso) => {
  const d = new Date(`${iso}T12:00:00`)
  return `${DIAS[d.getDay()]} ${d.getDate()}/${String(d.getMonth() + 1).padStart(2, '0')}`
}

/**
 * «Día sin clases»: una reunión extraordinaria, un paro, un asueto… marcado en
 * un toque, hoy o un día que ya pasó, con su motivo (pedido del usuario,
 * 26-10-2026). Vale para todos los cursos y NO corre el PDC: la clase de ese
 * día queda como no dada (ver lib/diasSinClases.js).
 */
export default function DiaSinClases({
  abierto,
  onCerrar,
  fechaInicial,
  hoy,
  diasSinClases = {},
  marcas = {},
  cursos = [],
  onGuardar,
  onQuitar,
}) {
  const yaEstaba = diasSinClases?.[fechaInicial]
  const [desde, setDesde] = useState(fechaInicial || hoy)
  const [hasta, setHasta] = useState('')
  const [varios, setVarios] = useState(false)
  const [motivo, setMotivo] = useState(yaEstaba?.motivo ?? '')
  const [detalle, setDetalle] = useState(yaEstaba?.detalle ?? '')
  const [retomar, setRetomar] = useState(Boolean(yaEstaba?.retomar))
  const [aviso, setAviso] = useState('')

  const fechas = expandirRango(desde, varios && hasta ? hasta : desde)
  const conLista = [...new Set(fechas.flatMap((f) => cursosConListaEseDia(marcas, f)))]
  const nombres = conLista.map((id) => cursos.find((c) => c.id === id)?.label).filter(Boolean)
  const registrados = Object.keys(diasSinClases ?? {})
    .sort()
    .reverse()

  const guardar = () => {
    if (!fechas.length) return setAviso('Elige la fecha (y que «hasta» no sea antes de «desde»).')
    if (fechas.length > 31)
      return setAviso(
        'Son más de 31 días: para vacaciones o descanso usa el calendario del paso 2.',
      )
    if (!motivo) return setAviso('Elige el motivo: es lo que queda escrito en el registro.')
    if (motivo === 'otro' && !detalle.trim()) return setAviso('Escribe cuál fue el motivo.')
    onGuardar?.({ fechas, datos: { motivo, detalle, retomar } })
  }

  return (
    <Modal
      open={abierto}
      onClose={onCerrar}
      title="Día sin clases"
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
            onClick={guardar}
            className="rounded-lg bg-primary px-4 py-2 text-sm font-semibold text-white hover:bg-primary/90"
          >
            Guardar
          </button>
        </div>
      }
    >
      <div className="space-y-4 text-sm">
        <fieldset className="space-y-2">
          <legend className="mb-1 font-semibold text-slate-800">1. ¿Qué día no hubo clases?</legend>
          <div className="flex flex-wrap items-end gap-2">
            <label className="flex flex-col gap-1 text-xs text-slate-600">
              {varios ? 'Desde' : 'Fecha'}
              <input
                type="date"
                value={desde}
                onChange={(e) => setDesde(e.target.value)}
                className="rounded-lg border border-slate-300 bg-card px-3 py-2 text-sm"
              />
            </label>
            {varios ? (
              <label className="flex flex-col gap-1 text-xs text-slate-600">
                Hasta
                <input
                  type="date"
                  value={hasta}
                  min={desde}
                  onChange={(e) => setHasta(e.target.value)}
                  className="rounded-lg border border-slate-300 bg-card px-3 py-2 text-sm"
                />
              </label>
            ) : null}
          </div>
          <label className="flex items-center gap-2 text-xs text-slate-600">
            <input type="checkbox" checked={varios} onChange={(e) => setVarios(e.target.checked)} />
            Fueron varios días seguidos (un paro, por ejemplo)
          </label>
          <p className="text-xs text-slate-500">Puede ser hoy o un día que ya pasó.</p>
        </fieldset>

        <fieldset className="space-y-2">
          <legend className="mb-1 font-semibold text-slate-800">2. ¿Por qué no hubo clases?</legend>
          <div className="grid grid-cols-2 gap-1.5">
            {MOTIVOS_SIN_CLASES.map((m) => (
              <button
                key={m.valor}
                type="button"
                aria-pressed={motivo === m.valor}
                onClick={() => setMotivo(m.valor)}
                className={`rounded-lg border px-2 py-2.5 text-xs font-semibold ${
                  motivo === m.valor
                    ? 'border-primary bg-primary text-white'
                    : 'border-border bg-card text-slate-600'
                }`}
              >
                {m.etiqueta}
              </button>
            ))}
          </div>
          <label className="flex flex-col gap-1 text-xs text-slate-600">
            {motivo === 'otro' ? '¿Cuál fue el motivo?' : 'Detalle (opcional, sale en el registro)'}
            <input
              type="text"
              value={detalle}
              maxLength={140}
              placeholder="Ej.: convocada por la Dirección Distrital"
              onChange={(e) => setDetalle(e.target.value)}
              className="rounded-lg border border-slate-300 bg-card px-3 py-2 text-sm"
            />
          </label>
        </fieldset>

        <p className="rounded-lg bg-slate-50 p-2 text-xs text-slate-600">
          Vale para todos tus cursos: ese día queda «SC» (sin clases). No es falta ni asistencia,
          así que no le baja el porcentaje a nadie. Tus planes no se mueven.
        </p>
        {nombres.length ? (
          <p className="rounded-lg border border-amber-300 bg-amber-50 p-2 text-xs text-amber-900">
            Ya habías pasado lista ese día en {nombres.join(', ')}. Al guardar, esas marcas se
            cambian por «SC».
          </p>
        ) : null}

        <fieldset className="space-y-2">
          <legend className="mb-1 font-semibold text-slate-800">
            3. ¿Qué hacemos con la clase que se perdió?
          </legend>
          {[
            [
              false,
              'Seguir normal',
              'La próxima clase sigue con su propio tema. Tú ves cómo la recuperas.',
            ],
            [
              true,
              'Retomarla en la próxima clase',
              'Solo la próxima clase lleva el aviso «Retomar». Las demás no se mueven.',
            ],
          ].map(([valor, titulo, texto]) => (
            <label
              key={titulo}
              className={`flex cursor-pointer items-start gap-2 rounded-xl border p-3 ${
                retomar === valor ? 'border-primary bg-primary/5' : 'border-border bg-card'
              }`}
            >
              <input
                type="radio"
                name="retomar"
                className="mt-0.5"
                checked={retomar === valor}
                onChange={() => setRetomar(valor)}
              />
              <span>
                <span className="block font-semibold text-slate-800">{titulo}</span>
                <span className="block text-xs text-slate-500">{texto}</span>
              </span>
            </label>
          ))}
        </fieldset>

        {aviso ? <p className="text-xs font-medium text-danger">{aviso}</p> : null}

        {registrados.length ? (
          <div className="border-t border-slate-200 pt-3">
            <p className="mb-1 text-xs font-semibold text-slate-700">
              Días sin clases que ya marcaste
            </p>
            <ul className="space-y-1">
              {registrados.map((f) => (
                <li key={f} className="flex items-center gap-2 text-xs text-slate-600">
                  <span className="min-w-0 flex-1">
                    <strong className="text-slate-800">{fechaLarga(f)}</strong> ·{' '}
                    {textoSinClases(diasSinClases[f])}
                  </span>
                  <button
                    type="button"
                    onClick={() => onQuitar?.(f)}
                    className="rounded border border-border px-2 py-1 text-[11px] hover:border-primary hover:text-primary"
                  >
                    Sí hubo clases
                  </button>
                </li>
              ))}
            </ul>
          </div>
        ) : null}
      </div>
    </Modal>
  )
}
