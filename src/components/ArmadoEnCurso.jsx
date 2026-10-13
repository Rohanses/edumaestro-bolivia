import Modal from './ui/Modal.jsx'

const ddmm = (iso) => {
  const [, m, d] = String(iso ?? '').split('-')
  return d && m ? `${d}/${m}` : ''
}

const ICONO = { esperando: '·', armando: '…', listo: '✓', error: '✕' }
const COLOR = {
  esperando: 'border-slate-200 text-slate-500',
  armando: 'border-primary/40 bg-primary/5 text-primary',
  listo: 'border-success/40 bg-success/5 text-success',
  error: 'border-danger/40 bg-danger/5 text-danger',
}

/**
 * Lo que se ve mientras se arma el trimestre y al terminar (pedido del usuario,
 * 09-10-2026: «toco armar y no veo que se arme nada, quiero ver que se
 * elabora»). Antes el avance era un texto gris junto al botón, el «Listo» un
 * aviso de pocos segundos y la tarjeta del curso desaparecía sin más.
 *
 * @param armado { etiqueta, fase: 'armando'|'listo'|'error', buscando, mensaje,
 *                 pasos: [{ num, titulo, estado, temas, pdc, error }], proyecto }
 */
export default function ArmadoEnCurso({
  armado,
  onCerrar,
  onWord,
  descargando,
  onIrADescargar,
  onVerProyecto,
}) {
  if (!armado) return null
  const { fase, pasos = [], etiqueta } = armado
  const hechos = pasos.filter((p) => p.estado === 'listo')
  const titulo =
    fase === 'armando'
      ? `Armando el trimestre de ${etiqueta}`
      : hechos.length === pasos.length
        ? `¡Listo! ${hechos.length === 1 ? 'Tu PDC quedó armado' : `Tus ${hechos.length} PDC quedaron armados`}`
        : hechos.length
          ? `Se armaron ${hechos.length} de ${pasos.length} PDC`
          : 'No se pudo armar'
  const footer =
    fase === 'armando' ? (
      <p className="text-xs text-slate-500">
        No cierres esta ventana: tarda unos segundos por PDC.
      </p>
    ) : (
      <div className="flex flex-wrap justify-end gap-2">
        <button
          type="button"
          onClick={onCerrar}
          className="rounded-lg border border-slate-300 px-4 py-2 text-sm font-semibold text-slate-700 hover:border-primary"
        >
          Ver en «Mis PDC»
        </button>
        {hechos.length ? (
          <button
            type="button"
            onClick={onIrADescargar}
            className="rounded-lg bg-primary px-4 py-2 text-sm font-semibold text-white hover:bg-primary/90"
          >
            Ir a descargar el cuaderno
          </button>
        ) : null}
      </div>
    )
  return (
    <Modal
      open
      onClose={fase === 'armando' ? () => {} : onCerrar}
      title={titulo}
      footer={footer}
      size="lg"
    >
      <div className="space-y-2">
        <p className="text-sm text-slate-600">
          {fase === 'armando'
            ? armado.buscando
              ? 'Buscando en el catálogo los temas de cada deporte…'
              : 'Cada PDC se arma con las secuencias, el objetivo y los criterios, igual que en «Nuevo PDC», y queda guardado en tu historial.'
            : hechos.length
              ? `${etiqueta}: ${hechos.length === 1 ? 'está' : 'están'} en tu historial y ya ${hechos.length === 1 ? 'conectado' : 'conectados'} al cuaderno, con sus guías, el cuadernillo y las evaluaciones.`
              : 'No se guardó ningún PDC.'}
        </p>
        <ul className="space-y-2">
          {pasos.map((p) => (
            <li key={p.num} className={`rounded-lg border p-2.5 ${COLOR[p.estado]}`}>
              <div className="flex flex-wrap items-center justify-between gap-2">
                <p className="text-sm font-semibold">
                  <span className="mr-1.5 inline-block w-4 text-center">{ICONO[p.estado]}</span>
                  PDC {p.num} · {p.titulo}
                  {p.pdc?.fecha_inicio ? (
                    <span className="ml-1.5 text-xs font-normal text-slate-500">
                      del {ddmm(p.pdc.fecha_inicio)} al {ddmm(p.pdc.fecha_fin)}
                    </span>
                  ) : null}
                </p>
                {p.estado === 'listo' && p.pdc ? (
                  <button
                    type="button"
                    onClick={() => onWord(p.pdc)}
                    disabled={Boolean(descargando)}
                    className="rounded-md border border-success/40 bg-card px-2.5 py-1 text-xs font-semibold text-success hover:bg-success/10 disabled:opacity-60"
                  >
                    {descargando === p.pdc.id ? '…' : '⬇ Word'}
                  </button>
                ) : null}
              </div>
              {p.estado === 'armando' ? <p className="mt-1 text-xs">Armando sus semanas…</p> : null}
              {p.temas?.length ? (
                <ol className="mt-1 list-inside list-decimal text-xs text-slate-600">
                  {p.temas.map((t) => (
                    <li key={t}>{t}</li>
                  ))}
                </ol>
              ) : null}
              {p.estado === 'listo' && p.adaptaciones ? (
                <p className="mt-1 text-xs text-success">
                  Incluye las adaptaciones de {p.adaptaciones}{' '}
                  {p.adaptaciones === 1 ? 'estudiante' : 'estudiantes'} con necesidades.
                </p>
              ) : null}
              {p.error ? <p className="mt-1 text-xs text-danger">{p.error}</p> : null}
            </li>
          ))}
        </ul>
        {armado.proyecto ? (
          <div className="rounded-lg border border-success/40 bg-success/5 p-2.5 text-sm text-success">
            ✓ Proyecto de demostración agregado para el {ddmm(armado.proyecto.fecha)}.{' '}
            <button type="button" onClick={onVerProyecto} className="font-semibold underline">
              Revisarlo
            </button>
          </div>
        ) : null}
        {armado.mensaje ? (
          <div className="rounded-lg border border-danger/40 bg-danger/5 p-2.5 text-sm text-danger">
            <p>{armado.mensaje}</p>
            {hechos.length ? (
              <p className="mt-1 text-xs text-slate-600">
                Lo que se armó ya quedó guardado. Vuelve a tocar «Armar» para los que faltan.
              </p>
            ) : null}
          </div>
        ) : null}
      </div>
    </Modal>
  )
}
