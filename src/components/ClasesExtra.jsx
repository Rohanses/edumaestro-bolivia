import { useState } from 'react'
import Modal from './ui/Modal.jsx'
import {
  COMO_SALIO,
  MARCAS_EXTRA,
  MOTIVOS_EXTRA,
  QUE_SE_HIZO,
  clasesExtraOrdenadas,
  comoSalio,
  completarClaseExtra,
  faltaComoFue,
  faltaParaGuardar,
  fechaLargaExtra,
  guardarClaseExtra,
  ponerComoFue,
  ponerMarcaExtra,
  quitarClaseExtra,
  resumenClaseExtra,
  textoConvocatoria,
  textoHora,
  textoMotivoExtra,
} from '../lib/clasesExtra.js'
import { NORMA } from '../lib/normaVigente.js'

/**
 * «⭐ Clase extra»: la clase fuera de horario (sábado, tarde, demostración
 * final), su lista y «¿Cómo fue?» (pedido del dueño, 08-11-2026). La regla y
 * el porqué están en lib/clasesExtra.js: esta lista sólo suma, nunca es falta.
 *
 * vistas: 'lista' (las que hiciste) · 'editar' · 'asistencia' · 'como-fue'
 */
const entrada = 'rounded-lg border border-slate-300 bg-card px-3 py-2 text-sm'
const chip = (on) =>
  `rounded-full border px-3 py-1.5 text-xs font-semibold ${
    on ? 'border-primary bg-primary text-white' : 'border-border bg-card text-slate-600'
  }`

function Boton({ children, onClick, principal = false, className = '', ...resto }) {
  return (
    <button
      type="button"
      onClick={onClick}
      {...resto}
      className={`rounded-lg px-3 py-2 text-sm font-semibold ${
        principal
          ? 'bg-primary text-white hover:bg-primary/90'
          : 'border border-slate-300 text-slate-700 hover:border-primary hover:text-primary'
      } ${className}`}
    >
      {children}
    </button>
  )
}

function Editar({ clase, cursos, hoy, maestro, area, eventosPoa = [], onGuardar, onBorrar }) {
  const [fecha, setFecha] = useState(clase?.fecha ?? hoy)
  const [desde, setDesde] = useState(clase?.desde ?? '')
  const [hasta, setHasta] = useState(clase?.hasta ?? '')
  const [elegidos, setElegidos] = useState(clase?.cursos ?? (cursos.length === 1 ? [cursos[0].id] : []))
  const [motivo, setMotivo] = useState(clase?.motivo ?? '')
  const [detalle, setDetalle] = useState(clase?.detalle ?? '')
  const [lugar, setLugar] = useState(clase?.lugar ?? '')
  const [poa, setPoa] = useState(clase?.poa ?? false)
  const [traer, setTraer] = useState('')
  const [aviso, setAviso] = useState('')
  const [copiado, setCopiado] = useState(false)
  const datos = { id: clase?.id, fecha, desde, hasta, cursos: elegidos, motivo, detalle, lugar, poa }
  const falta = faltaParaGuardar(datos)
  const mensaje = falta ? '' : textoConvocatoria(datos, { cursos, maestro, area, traer })

  const alternar = (id) => setElegidos((xs) => (xs.includes(id) ? xs.filter((x) => x !== id) : [...xs, id]))
  const guardar = () => (falta ? setAviso(falta) : onGuardar(datos))
  const copiar = async () => {
    try {
      await navigator.clipboard.writeText(mensaje)
      setCopiado(true)
    } catch {
      setCopiado(false)
    }
  }

  return (
    <div className="space-y-4 text-sm">
      <div className="grid grid-cols-2 gap-2 sm:grid-cols-3">
        <label className="col-span-2 flex flex-col gap-1 text-xs text-slate-600 sm:col-span-1">
          Fecha
          <input type="date" value={fecha} onChange={(e) => setFecha(e.target.value)} className={entrada} />
        </label>
        <label className="flex flex-col gap-1 text-xs text-slate-600">
          Desde (opcional)
          <input type="time" value={desde} onChange={(e) => setDesde(e.target.value)} className={entrada} />
        </label>
        <label className="flex flex-col gap-1 text-xs text-slate-600">
          Hasta
          <input type="time" value={hasta} onChange={(e) => setHasta(e.target.value)} className={entrada} />
        </label>
      </div>
      <p className="-mt-2 text-xs text-slate-500">Puede ser un sábado, una tarde o un día que ya pasó.</p>

      <fieldset className="space-y-2">
        <legend className="mb-1 font-semibold text-slate-800">¿Con qué cursos?</legend>
        <div className="flex flex-wrap gap-1.5">
          {cursos.map((c) => (
            <button key={c.id} type="button" aria-pressed={elegidos.includes(c.id)} onClick={() => alternar(c.id)} className={chip(elegidos.includes(c.id))}>
              {elegidos.includes(c.id) ? '✓ ' : ''}
              {c.label}
            </button>
          ))}
        </div>
      </fieldset>

      {!clase && eventosPoa.length ? (
        <fieldset className="space-y-2">
          <legend className="mb-1 font-semibold text-slate-800">📋 ¿Es un evento del POA de tu colegio?</legend>
          <div className="flex flex-wrap gap-1.5">
            {eventosPoa.map((ev) => (
              <button
                key={ev.nombre}
                type="button"
                aria-pressed={motivo === 'evento' && detalle === ev.nombre}
                onClick={() => {
                  // Lo manda el director con el enlace del POA (lib/poa/poa.js):
                  // estar en el POA es lo que autoriza la actividad (Art. 53).
                  setMotivo('evento')
                  setDetalle(ev.nombre)
                  setPoa(true)
                }}
                className={chip(motivo === 'evento' && detalle === ev.nombre)}
              >
                {ev.nombre}
              </button>
            ))}
          </div>
        </fieldset>
      ) : null}

      <fieldset className="space-y-2">
        <legend className="mb-1 font-semibold text-slate-800">¿Para qué?</legend>
        <div className="flex flex-wrap gap-1.5">
          {MOTIVOS_EXTRA.map((m) => (
            <button key={m.valor} type="button" aria-pressed={motivo === m.valor} onClick={() => setMotivo(m.valor)} className={chip(motivo === m.valor)}>
              {m.etiqueta}
            </button>
          ))}
        </div>
        <input
          type="text"
          value={detalle}
          maxLength={140}
          placeholder={motivo === 'otro' ? '¿Para qué es?' : 'Detalle (opcional). Ej.: gimnasia rítmica'}
          onChange={(e) => setDetalle(e.target.value)}
          className={`${entrada} w-full`}
        />
      </fieldset>

      <label className="flex flex-col gap-1 text-xs text-slate-600">
        Lugar (opcional)
        <input type="text" value={lugar} maxLength={80} placeholder="Ej.: cancha de la unidad educativa" onChange={(e) => setLugar(e.target.value)} className={entrada} />
      </label>

      <label className="flex items-start gap-2 text-xs text-slate-600">
        <input type="checkbox" className="mt-0.5" checked={poa} onChange={(e) => setPoa(e.target.checked)} />
        Está en el POA o la autorizó la Dirección
      </label>

      <p className="rounded-lg bg-primary/5 p-2 text-xs text-slate-600">
        Fuera de horario la asistencia no se puede exigir ({NORMA.rm}, Art. 53): quien no venga no
        tiene falta. Quien venga recibe «⭐ Vino a la clase extra» en sus observaciones del Ser. Tus PDC
        no se mueven.
      </p>

      {mensaje ? (
        <details className="rounded-xl border border-success/40 bg-success/5 p-3">
          <summary className="cursor-pointer font-semibold text-success">💬 Avisar a las familias por WhatsApp</summary>
          <div className="mt-2 space-y-2">
            <label className="flex flex-col gap-1 text-xs text-slate-600">
              ¿Qué deben traer? (opcional)
              <input type="text" value={traer} maxLength={120} placeholder="Ej.: buzo, agua y el material de la coreografía" onChange={(e) => setTraer(e.target.value)} className={entrada} />
            </label>
            <pre className="whitespace-pre-wrap rounded-lg bg-card p-2 font-sans text-xs text-slate-700">{mensaje}</pre>
            <div className="flex flex-wrap gap-2">
              <a
                href={`https://wa.me/?text=${encodeURIComponent(mensaje)}`}
                target="_blank"
                rel="noreferrer"
                className="rounded-lg bg-success px-3 py-2 text-sm font-semibold text-white hover:bg-success/90"
              >
                Abrir WhatsApp
              </a>
              <Boton onClick={copiar}>{copiado ? 'Copiado ✓' : 'Copiar el mensaje'}</Boton>
            </div>
            <p className="text-[11px] text-slate-500">Se manda desde tu WhatsApp, al grupo que elijas. La app no envía nada sola.</p>
          </div>
        </details>
      ) : null}

      {aviso ? <p className="text-xs font-medium text-danger">{aviso}</p> : null}
      <div className="flex flex-wrap items-center justify-between gap-2 border-t border-slate-200 pt-3">
        {clase && onBorrar ? (
          <button type="button" onClick={onBorrar} className="text-xs text-danger underline">
            Borrar esta clase extra
          </button>
        ) : (
          <span />
        )}
        <Boton principal onClick={guardar}>
          Guardar
        </Boton>
      </div>
    </div>
  )
}

function Asistencia({ clase, cursos, claveDe, onCambiar, cursoInicial }) {
  const suyos = cursos.filter((c) => clase.cursos.includes(c.id))
  const [cursoId, setCursoId] = useState(cursoInicial && clase.cursos.includes(cursoInicial) ? cursoInicial : suyos[0]?.id)
  const curso = suyos.find((c) => c.id === cursoId) ?? suyos[0]
  if (!curso) return <p className="text-sm text-slate-500">Esta clase extra ya no tiene cursos.</p>
  const delCurso = clase.marcas?.[curso.id] ?? {}
  const r = resumenClaseExtra(clase, cursos, claveDe).porCurso.find((x) => x.cursoId === curso.id)

  return (
    <div className="space-y-3 text-sm">
      {suyos.length > 1 ? (
        <div className="flex flex-wrap gap-1.5">
          {suyos.map((c) => (
            <button key={c.id} type="button" aria-pressed={c.id === curso.id} onClick={() => setCursoId(c.id)} className={chip(c.id === curso.id)}>
              {c.label}
            </button>
          ))}
        </div>
      ) : null}
      <p className="text-xs text-slate-500">
        Esta lista no entra en el porcentaje de asistencia ni en la nota de asistencia del Ser.
        «No vino» no es falta.
      </p>
      <div className="rounded-lg border border-slate-200">
        {curso.students.map((s, i) => {
          const clave = claveDe(s, curso)
          const puesta = delCurso[clave]
          return (
            <div key={clave} className={`flex flex-wrap items-center gap-x-2 gap-y-1 border-b border-slate-100 px-2 py-1.5 last:border-0 ${puesta ? 'bg-slate-50' : ''}`}>
              <span className="w-6 shrink-0 text-xs text-slate-400">{i + 1}</span>
              <span className="min-w-0 flex-1 basis-[calc(100%-4rem)] break-words leading-snug sm:basis-0">{s.name}</span>
              <div className="ml-8 grid w-full grid-cols-[1fr_auto_auto_1fr] gap-1 sm:ml-0 sm:w-auto">
                {MARCAS_EXTRA.map((m) => (
                  <button
                    key={m.clave}
                    type="button"
                    aria-pressed={puesta === m.clave}
                    title={m.nombre}
                    onClick={() => onCambiar((t) => ponerMarcaExtra(t, { id: clase.id, cursoId: curso.id, clave, marca: m.clave }))}
                    className={`h-8 rounded-md border px-2 text-xs font-bold sm:h-7 ${
                      puesta === m.clave
                        ? m.clave === 'N'
                          ? 'border-slate-500 bg-slate-500 text-white'
                          : 'border-primary bg-primary text-white'
                        : `${m.clave === 'N' ? 'border-dashed' : ''} border-slate-300 text-slate-500 hover:border-primary hover:text-primary`
                    }`}
                  >
                    {m.corto}
                  </button>
                ))}
              </div>
            </div>
          )
        })}
      </div>
      <div className="flex flex-wrap items-center justify-between gap-2">
        <span className="text-xs text-slate-500">
          {r?.vinieron ?? 0} de {r?.total ?? 0} vinieron · {r?.marcados ?? 0} marcados
        </span>
        <div className="flex flex-wrap gap-2">
          <Boton onClick={() => onCambiar((t) => completarClaseExtra(t, { id: clase.id, curso, claveDe, marca: 'A' }))}>Los demás vinieron</Boton>
          <Boton onClick={() => onCambiar((t) => completarClaseExtra(t, { id: clase.id, curso, claveDe, marca: 'N' }))}>Los demás no vinieron</Boton>
        </div>
      </div>
    </div>
  )
}

function ComoFue({ clase, onGuardar }) {
  const antes = clase.comoFue ?? {}
  const [salio, setSalio] = useState(antes.salio ?? '')
  const [hecho, setHecho] = useState(antes.hecho ?? [])
  const [texto, setTexto] = useState(antes.texto ?? '')
  const [proxima, setProxima] = useState(antes.proxima ?? '')
  const alternar = (h) => setHecho((xs) => (xs.includes(h) ? xs.filter((x) => x !== h) : [...xs, h]))

  return (
    <div className="space-y-4 text-sm">
      <fieldset>
        <legend className="mb-1 font-semibold text-slate-800">¿Cómo salió?</legend>
        <div className="grid grid-cols-3 gap-1.5">
          {COMO_SALIO.map((s) => (
            <button
              key={s.valor}
              type="button"
              aria-pressed={salio === s.valor}
              onClick={() => setSalio(s.valor)}
              className={`rounded-xl border px-1 py-2 text-xs ${salio === s.valor ? 'border-success bg-success/10 font-semibold text-success' : 'border-border bg-card text-slate-600'}`}
            >
              <span className="block text-xl">{s.icono}</span>
              {s.texto}
            </button>
          ))}
        </div>
      </fieldset>
      <fieldset>
        <legend className="mb-1 font-semibold text-slate-800">¿Qué se hizo?</legend>
        <div className="flex flex-wrap gap-1.5">
          {QUE_SE_HIZO.map((h) => (
            <button
              key={h}
              type="button"
              aria-pressed={hecho.includes(h)}
              onClick={() => alternar(h)}
              className={`rounded-full border px-3 py-1.5 text-xs font-semibold ${hecho.includes(h) ? 'border-success bg-success text-white' : 'border-border bg-card text-slate-600'}`}
            >
              {hecho.includes(h) ? '✓ ' : ''}
              {h}
            </button>
          ))}
        </div>
      </fieldset>
      <label className="flex flex-col gap-1 text-xs text-slate-600">
        Lo que pasó (sale en el PDF del cuaderno)
        <textarea rows={4} value={texto} maxLength={600} placeholder="Ej.: presentaron la coreografía ante los padres; faltó equipo de sonido." onChange={(e) => setTexto(e.target.value)} className={entrada} />
      </label>
      <label className="flex flex-col gap-1 text-xs text-slate-600">
        Para la próxima (sólo lo ves tú, no se imprime)
        <input type="text" value={proxima} maxLength={300} placeholder="Ej.: pedir el equipo de sonido con una semana" onChange={(e) => setProxima(e.target.value)} className={entrada} />
      </label>
      <p className="text-xs text-slate-500">
        ¿Fotos? Usa «Tareas y fotos» con la misma fecha: quedan en tu celular junto a las demás.
      </p>
      <div className="flex justify-end border-t border-slate-200 pt-3">
        <Boton principal onClick={() => onGuardar({ salio, hecho, texto, proxima })}>
          Guardar
        </Boton>
      </div>
    </div>
  )
}

export default function ClasesExtra({
  abierto,
  onCerrar,
  cursos = [],
  clasesExtra = {},
  onCambiar,
  claveDe,
  hoy,
  maestro = '',
  area = '',
  inicial = null,
  eventosPoa = [],
  toast = () => {},
}) {
  const [vista, setVista] = useState(inicial?.vista ?? (Object.keys(clasesExtra ?? {}).length ? 'lista' : 'editar'))
  const [id, setId] = useState(inicial?.id ?? null)
  const [confirmarBorrar, setConfirmarBorrar] = useState(false)
  const clase = id ? clasesExtra?.[id] ?? null : null
  const todas = clasesExtraOrdenadas(clasesExtra)
  const ir = (v, nuevoId = id) => {
    setConfirmarBorrar(false)
    setId(nuevoId)
    setVista(v)
  }

  const titulo =
    vista === 'editar'
      ? clase
        ? 'Corregir la clase extra'
        : 'Nueva clase extra'
      : vista === 'asistencia'
        ? 'Lista de la clase extra'
        : vista === 'como-fue'
          ? '¿Cómo fue la clase extra?'
          : 'Clases y actividades fuera de horario'

  const cabecera =
    clase && vista !== 'lista' && vista !== 'editar' ? (
      <div className="mb-3 space-y-1">
        <span className="inline-flex flex-wrap items-center gap-1 rounded-full border border-estrategia bg-estrategia/10 px-2.5 py-1 text-xs font-semibold text-estrategia-strong">
          ⭐ {fechaLargaExtra(clase.fecha)}
          {textoHora(clase) ? ` · ${textoHora(clase)}` : ''} · {textoMotivoExtra(clase)}
        </span>
      </div>
    ) : null

  const volver =
    vista !== 'lista' && todas.length ? (
      <button type="button" onClick={() => ir('lista', null)} className="mb-3 text-xs font-semibold text-primary">
        ← Todas las clases extra
      </button>
    ) : null

  return (
    <Modal open={abierto} onClose={onCerrar} title={titulo} size="md">
      {volver}
      {cabecera}
      {vista === 'lista' ? (
        <div className="space-y-3 text-sm">
          <p className="text-xs text-slate-500">
            Lo que haces fuera de tu horario (un sábado, la demostración final, una reunión, una
            limpieza o un trabajo comunal): su lista, que sólo suma, y lo que pasó ese día.
          </p>
          <Boton principal className="w-full" onClick={() => ir('editar', null)}>
            ⭐ Nueva clase o actividad extra
          </Boton>
          {todas.map((c) => {
            const r = resumenClaseExtra(c, cursos, claveDe)
            const s = comoSalio(c.comoFue?.salio)
            const nombres = c.cursos.map((x) => cursos.find((g) => g.id === x)?.label).filter(Boolean).join(', ')
            return (
              <div key={c.id} className="rounded-xl border border-border bg-card p-3">
                <div className="flex flex-wrap items-baseline justify-between gap-1">
                  <span className="font-semibold text-slate-800">
                    {fechaLargaExtra(c.fecha)}
                    {textoHora(c) ? ` · ${textoHora(c)}` : ''}
                  </span>
                  <span className="text-xs text-slate-500">
                    {r.marcados ? `${r.vinieron} de ${r.total} vinieron` : 'Sin lista'}
                    {s ? ` · ${s.icono}` : ''}
                  </span>
                </div>
                <p className="text-xs text-slate-600">
                  {textoMotivoExtra(c)} · {nombres}
                  {c.lugar ? ` · ${c.lugar}` : ''}
                </p>
                <div className="mt-2 flex flex-wrap gap-1.5">
                  <Boton principal onClick={() => ir('asistencia', c.id)}>
                    Pasar lista
                  </Boton>
                  <Boton onClick={() => ir('como-fue', c.id)}>{faltaComoFue(c, hoy) ? '¿Cómo fue?' : 'Cómo fue ✓'}</Boton>
                  <Boton onClick={() => ir('editar', c.id)}>Corregir</Boton>
                </div>
              </div>
            )
          })}
        </div>
      ) : null}

      {vista === 'editar' ? (
        <>
          <Editar
            key={id ?? 'nueva'}
            clase={clase}
            cursos={cursos}
            hoy={hoy}
            maestro={maestro}
            area={area}
            eventosPoa={eventosPoa}
            onGuardar={(datos) => {
              const r = guardarClaseExtra(clasesExtra, datos)
              if (!r.id) return
              onCambiar(() => r.clasesExtra)
              toast(clase ? 'Clase extra corregida.' : `Clase extra guardada: ${fechaLargaExtra(datos.fecha)}. Ya puedes pasar lista.`, 'exito')
              ir('asistencia', r.id)
            }}
            onBorrar={clase ? () => setConfirmarBorrar(true) : null}
          />
          {confirmarBorrar && clase ? (
            <div className="mt-3 rounded-lg border border-danger/40 bg-danger/5 p-3 text-xs text-slate-700">
              <p className="mb-2">Se borra la clase extra con su lista y lo que escribiste de cómo fue. No se puede deshacer.</p>
              <div className="flex gap-2">
                <Boton onClick={() => setConfirmarBorrar(false)}>No, dejarla</Boton>
                <button
                  type="button"
                  onClick={() => {
                    onCambiar((t) => quitarClaseExtra(t, clase.id))
                    toast('Clase extra borrada.', 'info')
                    ir(Object.keys(clasesExtra).length > 1 ? 'lista' : 'editar', null)
                  }}
                  className="rounded-lg bg-danger px-3 py-2 text-sm font-semibold text-white"
                >
                  Sí, borrarla
                </button>
              </div>
            </div>
          ) : null}
        </>
      ) : null}

      {vista === 'asistencia' && clase ? (
        <>
          <Asistencia key={clase.id} clase={clase} cursos={cursos} claveDe={claveDe} onCambiar={onCambiar} cursoInicial={inicial?.cursoId} />
          <div className="mt-3 flex justify-end gap-2 border-t border-slate-200 pt-3">
            <Boton onClick={() => ir('como-fue')}>¿Cómo fue?</Boton>
            <Boton principal onClick={onCerrar}>
              Listo
            </Boton>
          </div>
        </>
      ) : null}

      {vista === 'como-fue' && clase ? (
        <ComoFue
          key={clase.id}
          clase={clase}
          onGuardar={(datos) => {
            onCambiar((t) => ponerComoFue(t, clase.id, datos))
            toast('Guardado: sale en la hoja de clases extra del cuaderno.', 'exito')
            ir(todas.length ? 'lista' : 'asistencia')
          }}
        />
      ) : null}
    </Modal>
  )
}

/** La tarjeta de Hoy: la clase extra de hoy, o la que ya pasó y falta contar cómo fue. */
export function ClaseExtraHoy({ clases = [], cursos = [], claveDe, hoy, onPasarLista, onComoFue }) {
  if (!clases.length) return null
  return (
    <div className="space-y-2">
      {clases.map((c) => {
        const r = resumenClaseExtra(c, cursos, claveDe)
        const nombres = c.cursos.map((x) => cursos.find((g) => g.id === x)?.label).filter(Boolean).join(' y ')
        const esHoy = c.fecha === hoy
        return (
          <div key={c.id} className="rounded-2xl border border-estrategia bg-estrategia/10 p-3">
            <p className="font-display text-sm font-bold text-slate-800">
              ⭐ {esHoy ? 'Clase extra hoy' : `Clase extra del ${fechaLargaExtra(c.fecha)}`}
              {textoHora(c) ? ` · ${textoHora(c)}` : ''}
            </p>
            <p className="mb-2 text-xs text-slate-600">
              {textoMotivoExtra(c)} · {nombres}
              {c.lugar ? ` · ${c.lugar}` : ''}
              {r.marcados ? ` · ${r.vinieron} de ${r.total} vinieron` : ''}
            </p>
            <div className="flex flex-wrap gap-2">
              <button type="button" onClick={() => onPasarLista(c)} className="rounded-xl bg-primary px-3 py-2 text-sm font-semibold text-white hover:bg-primary/90">
                Pasar lista
              </button>
              <button type="button" onClick={() => onComoFue(c)} className="rounded-xl border border-border bg-card px-3 py-2 text-sm font-semibold text-slate-700 hover:border-primary hover:text-primary">
                ¿Cómo fue?
              </button>
            </div>
          </div>
        )
      })}
    </div>
  )
}
