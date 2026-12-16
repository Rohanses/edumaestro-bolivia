import { useState } from 'react'
import { origenFamilias } from '../lib/sitio.js'
import { formatoCodigo } from '../lib/familia.js'
import {
  NOMBRE_NIVEL,
  aprendizajeDeId,
  aprendizajesParaEnviar,
  encargoDelCurso,
  lineaEstado,
  mensajeGrupo,
  resumenRefuerzo,
  sigueNecesitando,
} from '../lib/refuerzoCasa.js'

/**
 * El refuerzo en casa, lado del maestro (lib/refuerzoCasa.js): «Enviar a las
 * familias» y el «Informe final». Todo lo demás pasa en el Espacio familia.
 */

const PILDORA = {
  terminado: 'bg-success text-white',
  enCamino: 'bg-accent/15 text-accent-strong',
  entro: 'bg-primary/10 text-primary',
  sinEntrar: 'bg-slate-100 text-slate-500',
}
const ESTADO = {
  terminado: 'Terminó',
  enCamino: 'En camino',
  entro: 'Entró',
  sinEntrar: 'Sin entrar',
}

// ── 🏡 Enviar a las familias ────────────────────────────────────────────────

export function EnviarFamilias({ curso, areaClave, maestro, esp, filas, onHoja, descargandoHoja }) {
  const opciones = aprendizajesParaEnviar(areaClave, curso.grade)
  const actual = encargoDelCurso(esp.datos?.codigos ?? [])
  const [elegido, setElegido] = useState('')
  const [copiado, setCopiado] = useState('')
  const id = elegido || actual || opciones.find((o) => o.juego)?.id || opciones[0]?.id || ''
  const aprendizaje = aprendizajeDeId(id)
  const caja = 'mt-3 rounded-2xl border border-primary/25 bg-primary/5 p-4'

  if (esp.estado === 'cargando')
    return <div className={`${caja} h-40 animate-pulse`} aria-label="Cargando el Espacio familia" />
  if (esp.estado !== 'ok')
    return (
      <div className={caja}>
        <p className="text-sm font-bold text-slate-800">🏡 Refuerzo en casa</p>
        <p className="mt-1 text-xs text-slate-500">
          {esp.estado === 'sinActivar'
            ? 'El Espacio familia todavía no está activado.'
            : 'No se pudo cargar. Revisa tu conexión.'}
        </p>
      </div>
    )
  if (!opciones.length || !aprendizaje)
    return (
      <div className={caja}>
        <p className="text-sm text-slate-700">Este curso no tiene aprendizajes para trabajar en casa.</p>
      </div>
    )

  const conCodigo = filas.filter((f) => f.codigo)
  // Lo que ven las familias quedó atrás: otro aprendizaje o estudiantes nuevos.
  const pendiente =
    !conCodigo.length ||
    conCodigo.length < filas.length ||
    conCodigo.some((f) => f.fila.ind_id !== aprendizaje.id)
  const cambia = actual && actual !== aprendizaje.id
  const mensaje = mensajeGrupo({
    cursoLabel: curso.label,
    areaClave,
    aprendizaje,
    maestro: maestro ? `Prof. ${maestro}` : '',
    filas: conCodigo.map((f) => ({ nombre: f.estudiante.name, codigo: f.codigo })),
    origen: origenFamilias(),
  })
  const copiar = async () => {
    try {
      await navigator.clipboard.writeText(mensaje)
      setCopiado('Copiado. Pégalo en el grupo del curso.')
    } catch {
      setCopiado('No se pudo copiar: usa «Mandar al grupo por WhatsApp».')
    }
  }
  const entraron = conCodigo.filter((f) => f.cuentas > 0).length

  return (
    <div className="mt-3 space-y-3">
      <div className={caja.replace('mt-3 ', '')}>
        <div className="flex items-baseline justify-between gap-2">
          <p className="text-base font-bold text-slate-800">🏡 Refuerzo en casa</p>
          {conCodigo.length ? (
            <p className="shrink-0 text-xs font-semibold text-slate-600">
              {entraron} de {conCodigo.length} familias entraron
            </p>
          ) : null}
        </div>
        <p className="mt-1 text-sm text-slate-600">
          Cada niño hace en casa una prueba cortita para saber dónde empieza, juega y hace
          actividades 10 minutos al día, y al final otra prueba. A ti te llega el informe final.
        </p>
        <label className="mt-3 block text-xs font-semibold text-slate-600">
          Aprendizaje a reforzar (Anexo 1, {curso.label})
          <select
            value={aprendizaje.id}
            onChange={(e) => setElegido(e.target.value)}
            className="mt-1 w-full rounded-lg border border-slate-300 bg-card px-3 py-2 text-sm font-normal text-slate-800"
          >
            {opciones.map((o) => (
              <option key={o.id} value={o.id}>
                {o.general ? `En general: ${o.texto}` : o.texto}
                {o.general ? '' : o.juego ? ' · con juegos' : ' · actividades en casa'}
                {o.id === actual ? ' (el que tienen ahora)' : ''}
              </option>
            ))}
          </select>
        </label>
        {!aprendizaje.juego ? (
          <p className="mt-2 text-xs text-slate-500">
            Este aprendizaje se trabaja hablando, leyendo en voz alta o escribiendo a mano (Art. 52):
            no tiene juego ni pruebas, sólo actividades en casa con lo que cuenta la familia.
          </p>
        ) : null}
        {pendiente ? (
          <>
            {cambia ? (
              <p className="mt-2 rounded-lg bg-accent/10 px-3 py-2 text-xs text-slate-700">
                Las familias pasan a este aprendizaje. Lo que hicieron en el anterior queda guardado.
              </p>
            ) : null}
            <button
              type="button"
              disabled={esp.guardando}
              onClick={() => esp.enviar(aprendizaje)}
              className="mt-3 w-full rounded-xl bg-primary px-4 py-3 text-sm font-bold text-white shadow-sm disabled:opacity-50"
            >
              {esp.guardando
                ? 'Guardando…'
                : !conCodigo.length
                  ? 'Crear los códigos y preparar el mensaje'
                  : cambia
                    ? 'Cambiar a este aprendizaje'
                    : 'Crear los códigos que faltan'}
            </button>
          </>
        ) : (
          <div className="mt-3 space-y-2 rounded-2xl bg-success/10 p-3">
            <p className="max-h-48 overflow-y-auto whitespace-pre-wrap rounded-xl bg-card p-3 text-xs leading-relaxed text-slate-800">
              {mensaje}
            </p>
            <a
              href={`https://wa.me/?text=${encodeURIComponent(mensaje)}`}
              target="_blank"
              rel="noreferrer"
              className="block rounded-xl bg-success px-4 py-3 text-center text-sm font-bold text-white"
            >
              Mandar al grupo por WhatsApp
            </a>
            <div className="grid grid-cols-2 gap-2">
              <button
                type="button"
                onClick={copiar}
                className="rounded-xl border border-success/50 px-3 py-2 text-sm font-semibold text-success"
              >
                Copiar mensaje
              </button>
              <button
                type="button"
                disabled={descargandoHoja}
                onClick={() => onHoja({ mensaje, aprendizaje })}
                className="rounded-xl border border-border bg-card px-3 py-2 text-sm font-semibold text-slate-700 disabled:opacity-50"
              >
                {descargandoHoja ? 'Preparando…' : 'Hoja para imprimir'}
              </button>
            </div>
            {copiado ? <p className="text-xs text-slate-600">{copiado}</p> : null}
          </div>
        )}
        {esp.error ? <p className="mt-2 text-xs text-danger">{esp.error}</p> : null}
      </div>

      {conCodigo.length ? (
        <>
          <p className="text-xs text-slate-500">
            El mensaje no dice el nivel de nadie. Si un código lo usan dos cuentas, sale en rojo:
            revisa que sea la misma familia (papá y mamá).
          </p>
          <ul className="divide-y divide-border rounded-xl border border-border bg-card">
            {filas.map((f, i) =>
              f.codigo ? (
                <li key={f.codigo} className="flex items-center gap-2 px-3 py-2">
                  <span className="w-5 shrink-0 text-xs tabular-nums text-slate-400">{i + 1}</span>
                  <div className="min-w-0 flex-1">
                    <p className="break-words text-sm font-semibold leading-tight text-slate-800">
                      {f.estudiante.name}
                    </p>
                    <span className="font-mono text-xs font-bold tracking-wider text-slate-600">
                      {formatoCodigo(f.codigo)}
                    </span>
                  </div>
                  <span
                    className={`shrink-0 rounded-full px-2 py-0.5 text-[11px] font-bold ${f.cuentas > 1 ? 'bg-danger/10 text-danger' : PILDORA[f.recorrido.estado]}`}
                  >
                    {f.cuentas > 1 ? `${f.cuentas} familias` : ESTADO[f.recorrido.estado]}
                  </span>
                  <a
                    href={`https://wa.me/?text=${encodeURIComponent(
                      mensajeGrupo({
                        cursoLabel: curso.label,
                        areaClave,
                        aprendizaje,
                        maestro: maestro ? `Prof. ${maestro}` : '',
                        filas: [{ nombre: f.estudiante.name, codigo: f.codigo }],
                        origen: origenFamilias(),
                      }),
                    )}`}
                    target="_blank"
                    rel="noreferrer"
                    aria-label={`Mandar el código a la familia de ${f.estudiante.name} por WhatsApp`}
                    title="Mandar sólo a esta familia"
                    className="shrink-0 rounded-lg border border-success/40 px-2 py-1.5 text-xs font-bold text-success"
                  >
                    WhatsApp
                  </a>
                </li>
              ) : null,
            )}
          </ul>
        </>
      ) : null}
    </div>
  )
}

// ── 📄 Informe final ────────────────────────────────────────────────────────

export function InformeFinal({ esp, filas, encargoId, onInforme, descargando, extra }) {
  const [abierto, setAbierto] = useState('')
  const [soloApoyo, setSoloApoyo] = useState(false)
  const aprendizaje = aprendizajeDeId(encargoId)
  if (esp.estado === 'cargando')
    return <div className="mt-3 h-40 animate-pulse rounded-2xl bg-slate-100" />
  if (!aprendizaje)
    return (
      <p className="mt-3 rounded-xl bg-accent-soft p-3 text-sm text-slate-700">
        Primero manda el refuerzo a las familias en «Enviar a las familias». El informe se va
        llenando solo con lo que hacen en casa.
      </p>
    )
  const sinServidor = esp.recorrido === 'sinActivar' || esp.recorrido === 'error'
  const resumen = resumenRefuerzo(filas)
  const conActividad = filas.filter((f) => f.recorrido.estado !== 'sinEntrar')
  const listo = resumen.terminaron > 0 && resumen.terminaron + resumen.sinEntrar + resumen.soloEntraron === resumen.total
  const total = filas.length
  return (
    <div className="mt-3 space-y-3">
      <p className="rounded-lg bg-primary/5 px-3 py-2 text-xs text-slate-700">
        <span className="font-semibold">En casa están reforzando:</span> {aprendizaje.texto}
      </p>
      {sinServidor ? (
        <p className="rounded-xl bg-accent-soft p-3 text-sm text-slate-700">
          {esp.recorrido === 'sinActivar'
            ? 'Todavía no se puede leer el avance de los juegos en casa: falta activarlo en el servidor. Por ahora el informe muestra quién entró y lo que contaron las familias.'
            : 'No se pudo leer el avance de casa. Revisa tu conexión.'}
        </p>
      ) : null}
      <div
        className={`rounded-2xl border p-3 ${listo ? 'border-success/40 bg-success/10' : 'border-border bg-card'}`}
      >
        <p className={`text-sm font-bold ${listo ? 'text-success' : 'text-slate-800'}`}>
          {listo ? '📄 Tu informe final está listo' : '📄 El informe se va llenando solo'}
        </p>
        <p className="mt-0.5 text-xs text-slate-600">
          {resumen.terminaron} de {total} hicieron la prueba de cierre
          {resumen.enCamino ? ` · ${resumen.enCamino} siguen en camino` : ''}.
        </p>
        <div className="mt-2 flex h-2.5 overflow-hidden rounded-full bg-slate-100">
          <i className="bg-success" style={{ width: `${total ? (resumen.terminaron / total) * 100 : 0}%` }} />
          <i className="bg-accent" style={{ width: `${total ? (resumen.enCamino / total) * 100 : 0}%` }} />
        </div>
        <label className="mt-3 flex items-center gap-2 text-xs text-slate-600">
          <input type="checkbox" checked={soloApoyo} onChange={(e) => setSoloApoyo(e.target.checked)} />
          Página por estudiante sólo de los que siguen necesitando apoyo o no terminaron
        </label>
        <button
          type="button"
          disabled={descargando}
          onClick={() => onInforme({ aprendizaje, filas, resumen, soloApoyo })}
          className={`mt-2 w-full rounded-xl px-4 py-3 text-sm font-bold text-white disabled:opacity-50 ${listo ? 'bg-success' : 'bg-primary'}`}
        >
          {descargando ? 'Preparando el informe…' : 'Descargar el informe final (PDF)'}
        </button>
      </div>

      <div className="grid grid-cols-3 gap-2">
        {[
          [resumen.subieron, 'subieron de nivel', 'text-success'],
          [resumen.siguen, 'siguen necesitando apoyo', 'text-danger'],
          [resumen.sinEntrar, 'familias no entraron', 'text-slate-600'],
        ].map(([n, t, c]) => (
          <div key={t} className="rounded-xl border border-border bg-card px-3 py-2">
            <p className={`text-xl font-extrabold tabular-nums ${c}`}>{n}</p>
            <p className="text-xs font-semibold text-slate-500">{t}</p>
          </div>
        ))}
      </div>

      <ul className="divide-y divide-border rounded-xl border border-border bg-card">
        {filas.map((f) => {
          const r = f.recorrido
          const clave = f.codigo ?? f.estudiante.name
          const ver = abierto === clave
          return (
            <li key={clave}>
              <button
                type="button"
                onClick={() => setAbierto(ver ? '' : clave)}
                disabled={!r.eventos.length}
                className="flex w-full items-center gap-2 px-3 py-2.5 text-left disabled:cursor-default"
              >
                <span className="min-w-0 flex-1">
                  <span className="block break-words text-sm font-semibold leading-tight text-slate-800">
                    {f.estudiante.name}
                  </span>
                  <span className="text-xs text-slate-500">
                    {lineaEstado(r)}
                    {!r.dias && f.clase ? ' · marcado en clase' : ''}
                  </span>
                </span>
                <span
                  className={`shrink-0 rounded-full px-2 py-0.5 text-[11px] font-bold ${sigueNecesitando(r) ? 'bg-danger/10 text-danger' : PILDORA[r.estado]}`}
                >
                  {r.cierre
                    ? `Cierre: ${NOMBRE_NIVEL[r.cierre]}${r.pctCierre != null ? ` (${r.pctCierre}%)` : ''}`
                    : r.llego && r.estado === 'enCamino'
                      ? r.llego
                      : r.actual && r.estado === 'enCamino'
                        ? NOMBRE_NIVEL[r.actual]
                        : ESTADO[r.estado]}
                </span>
                {r.eventos.length ? (
                  <span aria-hidden="true" className={`text-slate-400 ${ver ? 'rotate-180' : ''}`}>
                    ▾
                  </span>
                ) : null}
              </button>
              {ver ? (
                <ol className="mx-3 mb-3 space-y-1.5 border-l-2 border-border pl-3">
                  {r.eventos.map((e, k) => (
                    <li key={`${e.fecha}-${k}`} className="text-xs text-slate-700">
                      <span className="block text-[11px] tabular-nums text-slate-400">
                        {e.fecha.split('-').reverse().join('/')} · {e.que}
                      </span>
                      {e.nivel ? `${NOMBRE_NIVEL[e.nivel] ?? ''} · ` : ''}
                      {e.resultado}
                      {e.sube ? (
                        <strong className="text-success">
                          {e.super ? ' · ¡superado!' : ' · subió de escalón'}
                        </strong>
                      ) : null}
                      {e.nota ? <em className="block text-slate-500">«{e.nota}»</em> : null}
                    </li>
                  ))}
                </ol>
              ) : null}
            </li>
          )
        })}
      </ul>
      {!conActividad.length ? (
        <p className="text-xs text-slate-500">
          Todavía ninguna familia entró. Manda el mensaje al grupo desde «Enviar a las familias».
        </p>
      ) : null}
      {extra}
    </div>
  )
}

