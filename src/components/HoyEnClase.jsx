import { useState } from 'react'
import { cuantoFalta, fechaLarga, horarioDe, separarPasadas } from '../lib/hoyEnClase.js'
import useAhora from '../hooks/useAhora.js'
import { nombreDia } from '../lib/horarioCuaderno.js'
import { desdeISO } from '../lib/calendarioEscolar.js'
import { textoSinClases } from '../lib/diasSinClases.js'

/**
 * «Hoy es jueves: te toca 5° A»: lo del día, arriba del cuaderno.
 *
 * POR QUÉ. El usuario lo pidió (24-09-2026): cada mañana el maestro no quiere
 * recorrer los cuatro pasos del cuaderno, quiere trabajar el día —pasar lista,
 * imprimir la guía, la lista para evaluar y la página del cuadernillo, y
 * evaluar—. Todo lo demás sigue abajo, igual que antes.
 */
const ESTADO = {
  'en-curso': { texto: 'Ahora', clase: 'bg-success/15 text-success' },
  siguiente: { texto: 'Después', clase: 'bg-primary/10 text-primary' },
  terminada: { texto: 'Ya pasó', clase: 'bg-slate-100 text-slate-500' },
  'sin-hora': { texto: 'Hoy', clase: 'bg-primary/10 text-primary' },
}

function Boton({ children, onClick, principal = false, camara = false, disabled = false, titulo, ...resto }) {
  return (
    <button
      type="button"
      onClick={onClick}
      disabled={disabled}
      title={titulo}
      {...resto}
      className={`rounded-xl px-3 py-2 text-sm font-semibold disabled:opacity-50 ${
        principal
          ? 'bg-primary text-white hover:bg-primary/90'
          : camara
            ? 'border-2 border-accent bg-accent-soft text-accent-strong hover:bg-accent-soft/70'
            : 'border border-border bg-card text-slate-700 hover:border-primary hover:text-primary'
      }`}
    >
      {children}
    </button>
  )
}

export default function HoyEnClase({
  items = [],
  ahora: ahoraFijo,
  proxima,
  avanceDe,
  onPasarLista,
  onDescargar,
  ocupado = false,
  conNeeDe,
  sinClasesHoy = null,
  onSinClases,
  onHuboClases,
  onTareas,
  tareaDe,
}) {
  // De qué curso está abierto «Imprimir»: los tres PDF juntos, para que el 📷
  // de las tareas quepa al lado de «Pasar lista» en el celular (31-10-2026).
  const [imprimirDe, setImprimirDe] = useState(null)
  const [verPasadas, setVerPasadas] = useState(false)
  // La hora avanza sola: «Ahora» y «Después» cambian sin recargar (06-11-2026).
  const reloj = useAhora()
  const ahora = ahoraFijo ?? reloj
  const minutos = ahora.getHours() * 60 + ahora.getMinutes()
  // Hoy marcado «sin clases» (reunión, paro…): no hay lista que pasar.
  const conClase = sinClasesHoy ? [] : items.filter((x) => !x.sinClaseHoy)
  const { visibles, pasadas } = separarPasadas(conClase, {
    minutos,
    listaCompleta: (item) => {
      const total = item.curso.students?.length ?? 0
      return total > 0 && (avanceDe?.(item)?.lista ?? 0) >= total
    },
  })
  const enCurso = visibles.find((x) => x.estado === 'en-curso')
  const despues = visibles.find((x) => x.estado === 'siguiente')
  const mostradas = verPasadas ? [...pasadas, ...visibles] : visibles

  return (
    <section
      className="rounded-2xl border border-primary/30 bg-primary/5 p-4"
      aria-labelledby="hoy-titulo"
    >
      <h2 id="hoy-titulo" className="text-lg font-bold text-slate-800">
        Hoy, {fechaLarga(ahora)}
      </h2>

      {sinClasesHoy ? (
        <div className="mt-2 rounded-xl border border-slate-300 bg-slate-50 p-3">
          <p className="text-sm font-semibold text-slate-800">
            📅 Hoy no hubo clases: {textoSinClases(sinClasesHoy)}
          </p>
          <p className="mt-0.5 text-xs text-slate-600">
            Todos tus cursos quedan con «SC»: no es falta ni asistencia.
            {sinClasesHoy.retomar ? ' La próxima clase lleva el aviso de retomar lo de hoy.' : ''}
          </p>
          <div className="mt-2 flex flex-wrap gap-2">
            <Boton onClick={onHuboClases}>Sí hubo clases</Boton>
            <Boton onClick={onSinClases}>Cambiar el motivo</Boton>
          </div>
        </div>
      ) : conClase.length === 0 ? (
        <p className="mt-1 text-sm text-slate-600">
          {items.length
            ? 'Según tu calendario hoy no hay clases (feriado o descanso).'
            : 'Hoy no tienes clases.'}
          {proxima
            ? ` La próxima: ${nombreDia(desdeISO(proxima.fecha).getDay()).toLowerCase()} ${proxima.fecha
                .slice(8)
                .replace(/^0/, '')} con ${proxima.curso.label}.`
            : ''}
        </p>
      ) : enCurso || despues ? (
        // Lo primero que se lee: dónde tienes que estar ahora y adónde vas después.
        <p className="mt-1 text-sm text-slate-700">
          {enCurso ? (
            <>
              <b>Ahora: {enCurso.curso.label}</b>
              {cuantoFalta(enCurso.bloque, minutos) ? ` (${cuantoFalta(enCurso.bloque, minutos)})` : ''}.{' '}
            </>
          ) : null}
          {despues ? (
            <>
              {enCurso ? 'Después' : 'Tu próxima clase'}: <b>{despues.curso.label}</b> a las{' '}
              {despues.bloque.inicio}
              {cuantoFalta(despues.bloque, minutos) ? ` (${cuantoFalta(despues.bloque, minutos)})` : ''}.
            </>
          ) : (
            'Es tu última clase de hoy.'
          )}
        </p>
      ) : (
        <p className="mt-1 text-sm text-slate-600">
          {conClase.length === 1
            ? `Te toca ${conClase[0].curso.label}.`
            : `Te tocan ${conClase.length} cursos: ${conClase.map((x) => x.curso.label).join(', ')}.`}
        </p>
      )}

      <div className="mt-3 space-y-3">
        {mostradas.map((item) => {
          const { curso, clase, bloque, estado, mes } = item
          const falta = cuantoFalta(bloque, minutos)
          const e = ESTADO[estado] ?? ESTADO['sin-hora']
          const avance = avanceDe?.(item) ?? {}
          const conGuia = Boolean(clase?.guia)
          const conNee = conNeeDe?.(curso) ?? []
          return (
            <article
              key={curso.id}
              className={`rounded-xl bg-card p-3 shadow-sm ${
                estado === 'en-curso' ? 'border-2 border-success' : 'border border-border'
              }`}
            >
              <div className="flex flex-wrap items-center gap-2">
                <span className="text-base font-bold text-slate-800">{curso.label}</span>
                {horarioDe(bloque) ? (
                  <span className="text-sm text-slate-500">{horarioDe(bloque)}</span>
                ) : null}
                <span className={`rounded-full px-2 py-0.5 text-xs font-semibold ${e.clase}`}>
                  {e.texto}
                </span>
                {estado === 'terminada' && !(avance.lista >= curso.students.length) ? (
                  <span className="text-xs font-semibold text-amber-700">falta la lista</span>
                ) : null}
                {falta ? <span className="text-xs font-semibold text-slate-600">{falta}</span> : null}
              </div>
              {clase ? (
                <p className="mt-1 text-sm text-slate-700">
                  <span className="text-slate-500">
                    Clase {clase.numero} de {mes?.etiqueta ?? 'este mes'}:
                  </span>{' '}
                  {clase.guia?.titulo ?? clase.tema ?? 'sin tema'}
                </p>
              ) : (
                <p className="mt-1 text-sm text-slate-500">
                  Sin PDC conectado para hoy: puedes pasar lista igual. Conecta el PDC en el paso 3
                  para tener la guía y las notas.
                </p>
              )}
              {clase?.retomar?.length ? (
                <p className="mt-1 rounded-lg bg-amber-50 px-2 py-1 text-xs text-amber-900">
                  ↩️ Retomar: {clase.retomar.map((r) => r.titulo).join(' · ')} (no se dio por un día
                  sin clases)
                </p>
              ) : null}
              {conNee.length ? (
                // Quiénes necesitan su adaptación, antes de entrar: su ficha
                // (apoyos, adaptación de hoy, cómo le fue) se abre con el 🧩 en
                // la lista.
                <p className="mt-1 text-xs text-slate-700">
                  🧩 Con adaptaciones:{' '}
                  {conNee.map((x) => `${x.nombre} (${x.necesidad})`).join(' · ')}
                </p>
              ) : null}
              <p className="mt-1 text-xs text-slate-500">
                {[
                  avance.lista
                    ? `Lista: ${avance.lista} de ${curso.students.length}`
                    : 'Lista sin pasar',
                  clase?.productos?.length
                    ? avance.evaluados
                      ? `Evaluados: ${avance.evaluados} de ${curso.students.length}`
                      : 'Sin evaluar'
                    : '',
                ]
                  .filter(Boolean)
                  .join(' · ')}
              </p>

              <div className="mt-2 flex flex-wrap gap-2">
                <Boton principal onClick={() => onPasarLista(item, 'asistencia')}>
                  Pasar lista
                </Boton>
                {clase?.productos?.length ? (
                  <Boton onClick={() => onPasarLista(item, 'evaluar')}>Evaluar</Boton>
                ) : null}
                {onTareas ? (
                  <Boton camara onClick={() => onTareas(item)}>
                    📷 Tarea y fotos
                  </Boton>
                ) : null}
                {clase ? (
                  <Boton
                    aria-expanded={imprimirDe === curso.id}
                    onClick={() => setImprimirDe((x) => (x === curso.id ? null : curso.id))}
                  >
                    🖨️ Imprimir {imprimirDe === curso.id ? '▴' : '▾'}
                  </Boton>
                ) : null}
              </div>
              {clase && imprimirDe === curso.id ? (
                <div className="mt-2 flex flex-wrap gap-2 rounded-xl bg-surface p-2">
                  {conGuia ? (
                    <Boton disabled={ocupado} onClick={() => onDescargar('guia', item)}>
                      Guía de hoy (PDF)
                    </Boton>
                  ) : null}
                  <Boton
                    disabled={ocupado}
                    onClick={() => onDescargar('lista', item)}
                    titulo="La lista del curso con las casillas de lo que se evalúa hoy, para marcar en la cancha"
                  >
                    Lista para evaluar (PDF)
                  </Boton>
                  {conGuia ? (
                    <Boton disabled={ocupado} onClick={() => onDescargar('pagina', item)}>
                      Página del cuadernillo (PDF)
                    </Boton>
                  ) : null}
                </div>
              ) : null}
              {tareaDe?.(item) ? (
                <p className="mt-2 text-xs text-slate-600">📁 {tareaDe(item)}</p>
              ) : null}
            </article>
          )
        })}
        {pasadas.length ? (
          <button
            type="button"
            aria-expanded={verPasadas}
            onClick={() => setVerPasadas((v) => !v)}
            className="w-full rounded-xl border border-border bg-card px-3 py-2 text-left text-sm text-slate-600 hover:border-primary"
          >
            ✓ Ya {pasadas.length === 1 ? 'pasó' : 'pasaron'}, con la lista pasada:{' '}
            {pasadas.map((x) => x.curso.label).join(', ')} {verPasadas ? '▴ ocultar' : '▾ ver'}
          </button>
        ) : null}
      </div>
      {conClase.length && onSinClases ? (
        <button
          type="button"
          onClick={onSinClases}
          className="mt-3 w-full rounded-xl border border-primary/40 bg-card px-3 py-2 text-sm font-semibold text-primary hover:bg-primary/10"
        >
          📅 Hoy no hay clases
        </button>
      ) : null}
      <p className="mt-3 text-xs text-slate-500">
        Todo lo demás —el calendario, los PDC, el cuadernillo del mes, el cierre y el registro—
        sigue abajo.
      </p>
    </section>
  )
}
