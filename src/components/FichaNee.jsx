import {
  RESULTADOS,
  adaptacionDelDia,
  nombreNecesidad,
  ponerSeguimiento,
  resumenSeguimiento,
} from '../lib/neeCuaderno.js'

/**
 * El 🧩 junto al nombre del estudiante en la clase: al tocarlo, sus apoyos, la
 * adaptación del tema de hoy (del PDC) y cómo le fue.
 *
 * POR QUÉ. La lista de necesidades vivía aparte y en la clase el estudiante
 * salía igual que los demás: el maestro tenía que acordarse de memoria de lo
 * que había anotado (pedido del usuario, 30-09-2026). Va plegado para no
 * alargar la lista de 37 en el celular.
 *
 * Uso: `<FichaNee.Boton>` en la fila y `<FichaNee.Panel>` debajo; quién está
 * abierto lo guarda la lista.
 */
function Boton({ necesidad, abierta, onClick, nombre }) {
  if (!necesidad?.tipo) return null
  return (
    <button
      type="button"
      aria-expanded={abierta}
      aria-label={`Adaptaciones de ${nombre}: ${nombreNecesidad(necesidad)}`}
      title={nombreNecesidad(necesidad)}
      onClick={onClick}
      className={`shrink-0 rounded-full px-1.5 py-0.5 text-sm leading-none ${
        abierta ? 'bg-primary text-white' : 'bg-primary/15 hover:bg-primary/25'
      }`}
    >
      🧩
    </button>
  )
}

function Panel({ necesidad, plan, fecha, nee, onNee, cursoId, clave }) {
  if (!necesidad?.tipo) return null
  const hoy = adaptacionDelDia({ plan, fecha, necesidad })
  const seguimiento = necesidad.seguimiento?.[fecha] ?? {}
  const resumen = resumenSeguimiento(necesidad)
  const anotar = (cambio) => onNee?.(ponerSeguimiento(nee, { cursoId, clave, fecha, ...cambio }))

  return (
    <div className="w-full space-y-2 rounded-lg border border-primary/30 bg-primary/5 p-2 text-xs text-slate-700">
      <p>
        <strong className="text-primary">{nombreNecesidad(necesidad)}</strong>
        {necesidad.apoyo ? <> · Apoyos: {necesidad.apoyo}</> : null}
      </p>
      {hoy?.adaptacion || hoy?.criterio ? (
        <div>
          <p className="font-semibold text-slate-800">Adaptación del tema de hoy (de tu PDC)</p>
          {hoy.adaptacion ? <p className="whitespace-pre-line">{hoy.adaptacion}</p> : null}
          {hoy.criterio ? <p className="text-slate-500">Se evalúa: {hoy.criterio}</p> : null}
        </div>
      ) : hoy?.general ? (
        <p>
          <span className="font-semibold text-slate-800">Adaptación del curso (PDC): </span>
          {hoy.general}
        </p>
      ) : (
        <p className="text-slate-500">
          El PDC de esta clase no trae una adaptación para esta necesidad. Puedes traerla del
          cuaderno al hacer el PDC.
        </p>
      )}

      <div>
        <p className="mb-1 font-semibold text-slate-800">¿Cómo le fue hoy con la adaptación?</p>
        <div className="grid grid-cols-3 gap-1.5">
          {RESULTADOS.map((r) => (
            <button
              key={r.valor}
              type="button"
              aria-pressed={seguimiento.resultado === r.valor}
              onClick={() =>
                anotar({ resultado: seguimiento.resultado === r.valor ? '' : r.valor })
              }
              className={`h-9 rounded-lg border px-1 text-xs font-semibold ${
                seguimiento.resultado === r.valor
                  ? 'border-primary bg-primary text-white'
                  : 'border-border bg-card text-slate-600 hover:border-primary hover:text-primary'
              }`}
            >
              {r.icono} {r.etiqueta}
            </button>
          ))}
        </div>
        <input
          aria-label="Una línea sobre la clase (opcional)"
          placeholder="Una línea (opcional). Ej. trabajó mejor en pareja"
          value={seguimiento.nota ?? ''}
          onChange={(event) => anotar({ nota: event.target.value })}
          className="mt-1.5 h-9 w-full rounded-lg border border-border bg-card px-2 text-xs"
        />
        {resumen.clases ? (
          <p className="mt-1 text-[11px] text-slate-500">
            En {resumen.clases} {resumen.clases === 1 ? 'clase anotada' : 'clases anotadas'}: ✓{' '}
            {resumen.bien} · ~ {resumen.medias} · ✗ {resumen.no}
          </p>
        ) : null}
      </div>
    </div>
  )
}

const FichaNee = { Boton, Panel }
export default FichaNee
