import { Buho } from '../components/buho/Buho.jsx'
import { useEffect, useRef, useState } from 'react'
import { Link } from 'react-router-dom'
import Button from '../components/ui/Button.jsx'
import Card from '../components/ui/Card.jsx'
import Input from '../components/ui/Input.jsx'
import { useToast } from '../components/ui/Toast.jsx'
import { useAuth } from '../hooks/useAuth.js'
import { descargarArchivo } from '../lib/descargarArchivo.js'
import {
  ACCIONES_SUGERIDAS,
  ACTORES,
  AMBITOS,
  MESES,
  NIVELES,
  PRIORIDADES,
  RIESGOS_SUGERIDOS,
  accionVacia,
  armarObjetivo,
  borrarBorrador,
  cronograma,
  enlaceParaMaestros,
  faltantes,
  guardarBorrador,
  leerBorrador,
  mensajeWhatsApp,
  normalizar,
  nuevoId,
  poaVacio,
  riesgoVacio,
  textoMeses,
} from '../lib/poa/poa.js'
import { NORMA } from '../lib/normaVigente.js'

/**
 * POA DEL COLEGIO (29-12-2026): el director lo arma paso a paso, lo baja en
 * Word y manda a sus maestros el objetivo por WhatsApp. Las reglas y el porqué
 * de cada paso están en lib/poa/poa.js. Sin base de datos: el borrador se queda
 * en este aparato y se puede bajar una copia.
 */
const PASOS = [
  'Colegio',
  'Diagnóstico',
  'Objetivo',
  'Acciones',
  'Participación',
  'Riesgos',
  'Seguimiento',
  'Listo',
]

const area =
  'w-full rounded-xl border border-border bg-card px-3 py-2 text-sm text-slate-700 focus:outline-none focus:ring-4 focus:ring-primary/20 focus:border-primary'
const chip = (activo) =>
  `rounded-full border px-3 py-1.5 text-sm ${
    activo ? 'border-primary bg-primary/10 font-semibold text-primary' : 'border-border text-slate-600'
  }`

function Texto({ label, helper, value, onChange, rows = 3, placeholder }) {
  return (
    <label className="block">
      <span className="mb-1 block text-sm font-medium text-slate-700">{label}</span>
      <textarea rows={rows} value={value} placeholder={placeholder} onChange={(e) => onChange(e.target.value)} className={area} />
      {helper && <span className="mt-1 block text-xs text-slate-500">{helper}</span>}
    </label>
  )
}

function Mes({ label, value, onChange }) {
  return (
    <label className="flex flex-col gap-1 text-xs text-slate-600">
      {label}
      <select value={value} onChange={(e) => onChange(Number(e.target.value))} className="rounded-lg border border-border bg-card px-2 py-1.5 text-sm">
        {MESES.map((m, i) => (
          <option key={m} value={i + 1}>
            {m}
          </option>
        ))}
      </select>
    </label>
  )
}

function inicial(user, profile) {
  const guardado = leerBorrador(user.id)
  if (guardado) return guardado
  const p = poaVacio()
  p.colegio.nombre = profile?.unidad_educativa || ''
  p.colegio.distrito = profile?.distrito || ''
  return p
}

export default function Poa() {
  const { user, profile } = useAuth()
  const { toast } = useToast()
  const [poa, setPoa] = useState(() => inicial(user, profile))
  const [paso, setPaso] = useState(0)
  const archivo = useRef(null)

  useEffect(() => {
    guardarBorrador(user.id, poa)
  }, [user.id, poa])

  const cambiar = (seccion, campo) => (valor) =>
    setPoa((p) => ({ ...p, [seccion]: { ...p[seccion], [campo]: valor } }))
  const alternar = (seccion, campo, item) =>
    setPoa((p) => {
      const xs = p[seccion][campo]
      return { ...p, [seccion]: { ...p[seccion], [campo]: xs.includes(item) ? xs.filter((x) => x !== item) : [...xs, item] } }
    })
  const cambiarFila = (lista, id, campo, valor) =>
    setPoa((p) => ({ ...p, [lista]: p[lista].map((x) => (x.id === id ? { ...x, [campo]: valor } : x)) }))
  const quitarFila = (lista, id) => setPoa((p) => ({ ...p, [lista]: p[lista].filter((x) => x.id !== id) }))
  const sumar = (lista, fila) => setPoa((p) => ({ ...p, [lista]: [...p[lista], { ...fila, id: nuevoId() }] }))

  const ir = (n) => {
    setPaso(Math.max(0, Math.min(PASOS.length - 1, n)))
    window.scrollTo?.({ top: 0, behavior: 'smooth' })
  }

  function guardarCopia() {
    const blob = new Blob([JSON.stringify(poa, null, 2)], { type: 'application/json' })
    descargarArchivo(blob, `POA-${poa.gestion}-copia.json`)
  }
  async function abrirCopia(e) {
    const f = e.target.files?.[0]
    e.target.value = ''
    if (!f) return
    try {
      setPoa(normalizar(JSON.parse(await f.text())))
      setPaso(0)
      toast('Copia abierta')
    } catch {
      toast('Ese archivo no es una copia del POA', 'error')
    }
  }
  function empezarDeNuevo() {
    if (!window.confirm('¿Borrar este POA y empezar uno nuevo? Baja antes una copia si la quieres guardar.')) return
    borrarBorrador(user.id)
    setPoa(inicial(user, profile))
    setPaso(0)
  }

  return (
    // Estilo del búho (30-12-2026), como el resto de la app del maestro.
    <div className="chat-buho -mx-4 -mt-6 min-h-[calc(100vh-3rem)] max-w-3xl space-y-4 px-4 pb-8 pt-4 md:mx-auto md:mt-0 md:rounded-3xl md:px-6">
      <header className="flex items-end gap-2">
        <Buho tamano={52} />
        <div className="burbuja-del-buho min-w-0 px-4 py-2.5">
          <h1 className="buho-tinta text-lg font-extrabold leading-tight">
            📋 POA del colegio · Gestión {poa.gestion}
          </h1>
          <p className="buho-suave mt-0.5 text-sm font-semibold leading-snug">
            El Plan Operativo Anual paso a paso, como lo pide la {NORMA.rm} (Art. 5). Se guarda solo
            en este aparato. Al final lo bajas en Word y mandas el objetivo a tus maestros.
          </p>
        </div>
      </header>

      <nav aria-label="Pasos del POA" className="flex flex-wrap gap-1.5">
        {PASOS.map((t, i) => (
          <button key={t} type="button" onClick={() => ir(i)} aria-current={paso === i ? 'step' : undefined} className={chip(paso === i)}>
            {i + 1}. {t}
          </button>
        ))}
      </nav>

      <Card className="space-y-4 p-4">
        {paso === 0 && <PasoColegio poa={poa} cambiar={cambiar} alternar={alternar} setPoa={setPoa} />}
        {paso === 1 && <PasoDiagnostico poa={poa} cambiar={cambiar} alternar={alternar} />}
        {paso === 2 && <PasoObjetivo poa={poa} setPoa={setPoa} cambiar={cambiar} />}
        {paso === 3 && (
          <PasoAcciones poa={poa} sumar={sumar} cambiarFila={cambiarFila} quitarFila={quitarFila} />
        )}
        {paso === 4 && <PasoParticipacion poa={poa} cambiar={cambiar} alternar={alternar} />}
        {paso === 5 && (
          <PasoRiesgos poa={poa} sumar={sumar} cambiarFila={cambiarFila} quitarFila={quitarFila} />
        )}
        {paso === 6 && <PasoSeguimiento poa={poa} cambiar={cambiar} />}
        {paso === 7 && <PasoListo poa={poa} ir={ir} toast={toast} />}

        <div className="flex justify-between gap-2 border-t border-border pt-3">
          <Button variant="secondary" disabled={paso === 0} onClick={() => ir(paso - 1)}>
            ← Atrás
          </Button>
          {paso < PASOS.length - 1 && <Button onClick={() => ir(paso + 1)}>Siguiente →</Button>}
        </div>
      </Card>

      <div className="flex flex-wrap gap-2 text-sm">
        <Button variant="ghost" size="sm" onClick={guardarCopia}>
          💾 Bajar una copia
        </Button>
        <Button variant="ghost" size="sm" onClick={() => archivo.current?.click()}>
          📂 Abrir una copia
        </Button>
        <input ref={archivo} type="file" accept="application/json,.json" className="hidden" onChange={abrirCopia} />
        <Button variant="ghost" size="sm" onClick={empezarDeNuevo}>
          🗑️ Empezar de nuevo
        </Button>
      </div>
    </div>
  )
}

function PasoColegio({ poa, cambiar, alternar, setPoa }) {
  const c = poa.colegio
  return (
    <>
      <h2 className="font-semibold">1. Datos de la unidad educativa</h2>
      <div className="grid gap-3 sm:grid-cols-2">
        <Input label="Unidad educativa" value={c.nombre} onChange={(e) => cambiar('colegio', 'nombre')(e.target.value)} />
        <Input label="Código SIE" value={c.sie} inputMode="numeric" onChange={(e) => cambiar('colegio', 'sie')(e.target.value)} />
        <Input label="Distrito educativo" value={c.distrito} onChange={(e) => cambiar('colegio', 'distrito')(e.target.value)} />
        <Input label="Director/a" value={c.director} onChange={(e) => cambiar('colegio', 'director')(e.target.value)} />
        <Input label="N.° de estudiantes" value={c.estudiantes} inputMode="numeric" onChange={(e) => cambiar('colegio', 'estudiantes')(e.target.value)} />
        <Input label="N.° de maestros" value={c.maestros} inputMode="numeric" onChange={(e) => cambiar('colegio', 'maestros')(e.target.value)} />
        <label className="flex flex-col gap-1 text-sm font-medium text-slate-700">
          Gestión
          <select
            value={poa.gestion}
            onChange={(e) => setPoa((p) => ({ ...p, gestion: Number(e.target.value) }))}
            className="rounded-xl border border-border bg-card px-3 py-2.5 text-sm"
          >
            {[2026, 2027, 2028].map((g) => (
              <option key={g} value={g}>
                {g}
              </option>
            ))}
          </select>
        </label>
      </div>
      <fieldset>
        <legend className="mb-1 text-sm font-medium text-slate-700">Niveles que atiende</legend>
        <div className="flex flex-wrap gap-1.5">
          {NIVELES.map((n) => (
            <button key={n} type="button" aria-pressed={c.niveles.includes(n)} onClick={() => alternar('colegio', 'niveles', n)} className={chip(c.niveles.includes(n))}>
              {c.niveles.includes(n) ? '✓ ' : ''}
              {n}
            </button>
          ))}
        </div>
      </fieldset>
    </>
  )
}

function PasoDiagnostico({ poa, cambiar, alternar }) {
  const d = poa.diagnostico
  return (
    <>
      <h2 className="font-semibold">2. Diagnóstico integral</h2>
      <p className="text-sm text-slate-600">
        Cómo está hoy el colegio en sus tres gestiones. Usa datos que ya tienes: el cierre de la
        gestión pasada, la evaluación institucional, lo que dicen maestros y familias.
      </p>
      <Texto
        label="Gestión pedagógica"
        value={d.pedagogico}
        onChange={cambiar('diagnostico', 'pedagogico')}
        rows={4}
        placeholder="Ej.: En 2.° y 3.° de Primaria cerca de la mitad de los estudiantes no lee con fluidez. En Secundaria cuesta resolver problemas de varios pasos…"
        helper="¿Cómo leen, escriben y resuelven problemas? ¿Qué cursos o áreas preocupan más? ¿Cómo cerró la gestión pasada?"
      />
      <Texto
        label="Gestión administrativa"
        value={d.administrativo}
        onChange={cambiar('diagnostico', 'administrativo')}
        placeholder="Ej.: Faltan dos aulas, los baños necesitan arreglo, la documentación de inscripción está al día…"
        helper="Infraestructura, mobiliario, personal, documentación, inscripciones."
      />
      <Texto
        label="Gestión sociocomunitaria"
        value={d.sociocomunitario}
        onChange={cambiar('diagnostico', 'sociocomunitario')}
        placeholder="Ej.: Pocas familias van a las reuniones; hubo peleas en el recreo; la Junta Escolar apoya en el mantenimiento…"
        helper="Familias, Junta Escolar, convivencia, relación con la comunidad y el municipio."
      />
      <Texto label="Fortalezas del colegio" value={d.fortalezas} onChange={cambiar('diagnostico', 'fortalezas')} rows={2} />
      <fieldset>
        <legend className="mb-1 text-sm font-medium text-slate-700">Prioridades</legend>
        <p className="mb-2 text-xs text-slate-500">
          La {NORMA.rm} (Art. 5) pide priorizar las tres en todos los niveles y áreas. Deja marcadas
          las tres salvo que tengas una razón.
        </p>
        <div className="flex flex-wrap gap-1.5">
          {PRIORIDADES.map((p) => (
            <button key={p.valor} type="button" aria-pressed={d.prioridades.includes(p.valor)} onClick={() => alternar('diagnostico', 'prioridades', p.valor)} className={chip(d.prioridades.includes(p.valor))}>
              {d.prioridades.includes(p.valor) ? '✓ ' : ''}
              {p.etiqueta}
            </button>
          ))}
        </div>
      </fieldset>
    </>
  )
}

function PasoObjetivo({ poa, setPoa, cambiar }) {
  const armar = () => {
    if (poa.objetivo.trim() && !window.confirm('¿Cambiar lo que escribiste por un objetivo nuevo?')) return
    setPoa((p) => ({ ...p, objetivo: armarObjetivo(p) }))
  }
  return (
    <>
      <h2 className="font-semibold">3. Objetivo general</h2>
      <p className="text-sm text-slate-600">
        Una sola frase: qué se fortalece, en quiénes, cómo y para qué. Es el que llegará a los PDC de
        tus maestros.
      </p>
      <Button variant="secondary" size="sm" onClick={armar}>
        ✨ Armar un borrador con mis respuestas
      </Button>
      <Texto label="Objetivo general del POA" value={poa.objetivo} onChange={(v) => setPoa((p) => ({ ...p, objetivo: v }))} rows={5} />
      <details className="rounded-xl border border-border p-3">
        <summary className="cursor-pointer text-sm font-medium text-slate-700">Objetivos específicos (opcional)</summary>
        <div className="mt-3 space-y-3">
          {AMBITOS.map((a) => (
            <Texto key={a.valor} label={a.etiqueta} value={poa.especificos[a.valor]} onChange={cambiar('especificos', a.valor)} rows={2} />
          ))}
        </div>
      </details>
    </>
  )
}

function PasoAcciones({ poa, sumar, cambiarFila, quitarFila }) {
  const yaEsta = (s) => poa.acciones.some((a) => a.accion.trim() === s.accion)
  return (
    <>
      <h2 className="font-semibold">4. Acciones con responsable y fecha</h2>
      <p className="text-sm text-slate-600">
        De aquí sale el cronograma, que es con lo que se evalúa al director ({NORMA.rm}, Disp. Final
        7.ª). Marca como «evento» lo que se hace fuera de la clase de siempre: solo esas actividades
        extracurriculares quedan autorizadas (Art. 53).
      </p>
      <details className="rounded-xl border border-border p-3" open={!poa.acciones.length}>
        <summary className="cursor-pointer text-sm font-medium text-slate-700">➕ Sumar una acción sugerida</summary>
        <div className="mt-2 flex flex-wrap gap-1.5">
          {ACCIONES_SUGERIDAS.filter((s) => !yaEsta(s)).map((s) => (
            <button key={s.accion} type="button" onClick={() => sumar('acciones', { ...accionVacia(), ...s })} className="rounded-lg border border-border px-2.5 py-1.5 text-left text-xs text-slate-700 hover:border-primary">
              + {s.accion}
            </button>
          ))}
        </div>
      </details>
      {poa.acciones.map((a, i) => (
        <div key={a.id} className="space-y-2 rounded-xl border border-border p-3">
          <div className="flex items-start justify-between gap-2">
            <span className="text-xs font-semibold text-slate-500">Acción {i + 1}</span>
            <button type="button" onClick={() => quitarFila('acciones', a.id)} className="text-xs text-danger">
              Quitar
            </button>
          </div>
          <Texto label="Qué se hará" value={a.accion} onChange={(v) => cambiarFila('acciones', a.id, 'accion', v)} rows={2} />
          <div className="flex flex-wrap gap-1.5">
            {AMBITOS.map((am) => (
              <button key={am.valor} type="button" aria-pressed={a.ambito === am.valor} onClick={() => cambiarFila('acciones', a.id, 'ambito', am.valor)} className={chip(a.ambito === am.valor)}>
                {am.etiqueta}
              </button>
            ))}
          </div>
          <div className="grid grid-cols-2 gap-2">
            <Mes label="Desde" value={a.desde} onChange={(v) => cambiarFila('acciones', a.id, 'desde', v)} />
            <Mes label="Hasta" value={a.hasta} onChange={(v) => cambiarFila('acciones', a.id, 'hasta', Math.max(v, a.desde))} />
          </div>
          <div className="grid gap-2 sm:grid-cols-3">
            <Input label="Responsable" value={a.responsable} onChange={(e) => cambiarFila('acciones', a.id, 'responsable', e.target.value)} />
            <Input label="Recursos" value={a.recursos} onChange={(e) => cambiarFila('acciones', a.id, 'recursos', e.target.value)} />
            <Input label="Indicador de logro" value={a.indicador} onChange={(e) => cambiarFila('acciones', a.id, 'indicador', e.target.value)} />
          </div>
          <label className="flex items-center gap-2 text-xs text-slate-600">
            <input type="checkbox" checked={a.evento} onChange={(e) => cambiarFila('acciones', a.id, 'evento', e.target.checked)} />
            Es un evento (feria, olimpiada, salida, reunión, acto)
          </label>
        </div>
      ))}
      <Button variant="secondary" size="sm" onClick={() => sumar('acciones', accionVacia())}>
        + Escribir otra acción
      </Button>
    </>
  )
}

function PasoParticipacion({ poa, cambiar, alternar }) {
  const p = poa.participacion
  return (
    <>
      <h2 className="font-semibold">5. Mecanismos de participación</h2>
      <p className="text-sm text-slate-600">El POA se hace con la comunidad educativa (Art. 5). ¿Quiénes participan y cómo?</p>
      <div className="flex flex-wrap gap-1.5">
        {ACTORES.map((a) => (
          <button key={a} type="button" aria-pressed={p.actores.includes(a)} onClick={() => alternar('participacion', 'actores', a)} className={chip(p.actores.includes(a))}>
            {p.actores.includes(a) ? '✓ ' : ''}
            {a}
          </button>
        ))}
      </div>
      <Texto
        label="Cómo participan"
        value={p.como}
        onChange={cambiar('participacion', 'como')}
        placeholder="Ej.: Reunión de elaboración del POA con maestros y Junta Escolar en enero; el Gobierno Estudiantil propone las acciones de convivencia; rendición de cuentas al cierre de cada trimestre."
      />
    </>
  )
}

function PasoRiesgos({ poa, sumar, cambiarFila, quitarFila }) {
  const yaEsta = (s) => poa.riesgos.some((r) => r.riesgo.trim() === s.riesgo)
  return (
    <>
      <h2 className="font-semibold">6. Contingencia de riesgos</h2>
      <p className="text-sm text-slate-600">El POA debe incluir qué hacer ante riesgos (Art. 5). Suma los que pueden pasar en tu zona.</p>
      <div className="flex flex-wrap gap-1.5">
        {RIESGOS_SUGERIDOS.filter((s) => !yaEsta(s)).map((s) => (
          <button key={s.riesgo} type="button" onClick={() => sumar('riesgos', { ...riesgoVacio(), ...s })} className="rounded-lg border border-border px-2.5 py-1.5 text-xs text-slate-700 hover:border-primary">
            + {s.riesgo}
          </button>
        ))}
      </div>
      {poa.riesgos.map((r) => (
        <div key={r.id} className="space-y-2 rounded-xl border border-border p-3">
          <div className="flex justify-between gap-2">
            <Input className="flex-1" label="Riesgo" value={r.riesgo} onChange={(e) => cambiarFila('riesgos', r.id, 'riesgo', e.target.value)} />
            <button type="button" onClick={() => quitarFila('riesgos', r.id)} className="self-start text-xs text-danger">
              Quitar
            </button>
          </div>
          <Texto label="Prevención" value={r.prevencion} onChange={(v) => cambiarFila('riesgos', r.id, 'prevencion', v)} rows={2} />
          <Texto label="Qué hacer si ocurre" value={r.respuesta} onChange={(v) => cambiarFila('riesgos', r.id, 'respuesta', v)} rows={2} />
          <Input label="Responsable" value={r.responsable} onChange={(e) => cambiarFila('riesgos', r.id, 'responsable', e.target.value)} />
        </div>
      ))}
      <Button variant="secondary" size="sm" onClick={() => sumar('riesgos', riesgoVacio())}>
        + Escribir otro riesgo
      </Button>
    </>
  )
}

function PasoSeguimiento({ poa, cambiar }) {
  const s = poa.seguimiento
  return (
    <>
      <h2 className="font-semibold">7. Seguimiento y evaluación</h2>
      <label className="flex items-start gap-2 text-sm text-slate-700">
        <input type="checkbox" className="mt-1" checked={s.trimestral} onChange={(e) => cambiar('seguimiento', 'trimestral')(e.target.checked)} />
        Revisar el avance de cada acción al cierre de cada trimestre
      </label>
      <label className="flex items-start gap-2 text-sm text-slate-700">
        <input type="checkbox" className="mt-1" checked={s.cierre} onChange={(e) => cambiar('seguimiento', 'cierre')(e.target.checked)} />
        Evaluación institucional y rendición de cuentas al cierre de la gestión (Art. 61)
      </label>
      <Texto label="Algo más (opcional)" value={s.detalle} onChange={cambiar('seguimiento', 'detalle')} rows={2} placeholder="Ej.: Cada maestro informa en la reunión mensual cuántos estudiantes avanzaron en lectura." />
    </>
  )
}

function PasoListo({ poa, ir, toast }) {
  const falta = faltantes(poa)
  const [bajando, setBajando] = useState(false)
  const enlace = enlaceParaMaestros(poa, window.location.origin)
  const eventos = cronograma(poa).filter((a) => a.evento)

  async function bajar() {
    setBajando(true)
    try {
      const { descargarPoa } = await import('../lib/poa/docxPoa.js')
      await descargarPoa(poa)
    } catch (e) {
      toast(`No se pudo armar el Word: ${e.message}`, 'error')
    } finally {
      setBajando(false)
    }
  }
  async function copiar() {
    try {
      await navigator.clipboard.writeText(mensajeWhatsApp(poa, enlace))
      toast('Mensaje copiado')
    } catch {
      toast('No se pudo copiar', 'error')
    }
  }

  return (
    <>
      <h2 className="font-semibold">8. Listo</h2>
      {falta.length > 0 ? (
        <div className="rounded-xl border border-primary/30 bg-primary/5 p-3 text-sm text-slate-700">
          <p className="font-semibold">Todavía falta:</p>
          <ul className="ml-5 list-disc">
            {falta.map((f) => (
              <li key={f}>{f}</li>
            ))}
          </ul>
          <p className="mt-1 text-xs">Puedes bajarlo igual y completarlo en Word.</p>
        </div>
      ) : (
        <p className="rounded-xl bg-success/10 p-3 text-sm text-success">Tiene todo lo que pide la {NORMA.rm}, Art. 5.</p>
      )}
      <Button onClick={bajar} loading={bajando}>
        📄 Bajar el POA en Word
      </Button>

      <div className="space-y-2 rounded-xl border border-border p-3">
        <h3 className="text-sm font-semibold">💬 Mandar el objetivo a tus maestros</h3>
        {poa.objetivo.trim() ? (
          <>
            <p className="text-xs text-slate-600">
              Con este enlace, PDCFaster pone el objetivo del POA solo en las planificaciones de cada
              maestro{eventos.length ? ` y le muestra los ${eventos.length} eventos del POA al registrar una clase extra` : ''}.
              Solo viaja el objetivo, el nombre del colegio y los eventos: nada del diagnóstico.
            </p>
            <div className="flex flex-wrap gap-2">
              <a
                href={`https://wa.me/?text=${encodeURIComponent(mensajeWhatsApp(poa, enlace))}`}
                target="_blank"
                rel="noreferrer"
                className="inline-flex items-center rounded-2xl bg-success px-4 py-2.5 text-sm font-semibold text-white"
              >
                Mandar por WhatsApp
              </a>
              <Button variant="secondary" size="sm" onClick={copiar}>
                Copiar el mensaje
              </Button>
            </div>
          </>
        ) : (
          <p className="text-xs text-slate-600">
            Primero escribe el objetivo general.{' '}
            <button type="button" className="text-primary underline" onClick={() => ir(2)}>
              Ir al objetivo
            </button>
          </p>
        )}
      </div>

      {eventos.length > 0 && (
        <div className="text-sm">
          <h3 className="font-semibold">Eventos del POA</h3>
          <ul className="ml-5 list-disc text-slate-600">
            {eventos.map((a) => (
              <li key={a.id}>
                {a.accion} · {textoMeses(a)}
              </li>
            ))}
          </ul>
        </div>
      )}
      <p className="text-xs text-slate-500">
        ¿Eres maestro y te llegó el enlace del director? Ábrelo desde WhatsApp.{' '}
        <Link to="/dashboard" className="text-primary underline">
          Volver al Inicio
        </Link>
      </p>
    </>
  )
}
