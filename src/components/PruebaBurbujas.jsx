import { useMemo, useState } from 'react'
import Modal from './ui/Modal.jsx'
import { useToast } from './ui/Toast.jsx'
import LectorHojas from './LectorHojas.jsx'
import { claveEstudiante, codigosDelCurso, firmaDeLista } from '../lib/asistenciaCuaderno.js'
import {
  DOBLE,
  LETRAS,
  MAX_OPCIONES,
  MIN_OPCIONES,
  ANULADA,
  MAX_DECIMALES,
  MAX_DIGITOS,
  MAX_VALOR,
  TIPOS,
  aOrdenOriginal,
  cabeEnCifras,
  cifrasDe,
  numeroDe,
  textoNumero,
  valorMarcado,
  analisisPorPregunta,
  corregir,
  disenoDePrueba,
  etiquetasDe,
  lecturaDiscriminacion,
  tipoDe,
  valorDe,
  leerQRHoja,
  mismaPrueba,
  puntajeDePrueba,
} from '../lib/hojaRespuestas.js'
import {
  anularPregunta,
  cambiarCantidad,
  quitarPregunta,
  cambiarNumerica,
  cambiarTipo,
  cambiarValor,
  claveCompleta,
  guardarLectura,
  ponerVersiones,
} from '../lib/pruebasBurbujas.js'
import {
  comparacionDeParalelos,
  editarPruebaEnGrupo,
  hermanasDe,
  usarEnOtroCurso,
} from '../lib/evaluacionesCuaderno.js'
import { PESOS } from '../lib/cuadernoPDC.js'
import { bancoDe, sugerirPreguntas } from '../lib/bancoPreguntas/index.js'
import { pdcsParaEvaluar, ponerSugeridas, temaDelPdc } from '../lib/preguntasSugeridas.js'
import { agregarDelBanco, buscarEnBanco, preguntasDelCuaderno } from '../lib/bancoPropio.js'

const input = 'rounded-lg border border-slate-300 bg-card px-3 py-2 text-sm'
const pestana = (activa) =>
  `rounded-lg px-3 py-1.5 text-sm font-semibold ${
    activa ? 'bg-primary text-white' : 'border border-border bg-card text-slate-600'
  }`
const burbuja = (activa, extra = '') =>
  `h-8 w-8 rounded-full border text-xs font-bold ${
    activa ? 'border-primary bg-primary text-white' : 'border-slate-300 bg-card text-slate-500'
  } ${extra}`

async function guardarPdf(doc, nombre) {
  const { descargarArchivo } = await import('../lib/descargarArchivo.js')
  descargarArchivo(doc.output('blob'), nombre)
}

const textoRespuesta = (r, p) =>
  r === null || r === undefined
    ? '—'
    : r === DOBLE
      ? '2+'
      : tipoDe(p) === TIPOS.NUMERICA
        ? textoNumero(valorMarcado(p, r), p.decimales ?? 0)
        : (etiquetasDe(p)[r] ?? '?')

/**
 * La clave de una respuesta numérica: el número, cuántas cifras y cuántas
 * decimales. Avisa si el número no entra en las cifras elegidas.
 */
function ClaveNumerica({ p, i, onCambiar }) {
  const v = numeroDe(p.correcta)
  const entra = cabeEnCifras(v, p)
  const sel = 'rounded-md border border-border bg-card px-1 py-1 text-[11px] text-slate-600'
  return (
    <div className="flex flex-wrap items-center gap-1.5">
      <input
        aria-label={`Respuesta numérica de la ${i + 1}`}
        inputMode="decimal"
        placeholder="Respuesta"
        value={p.correcta ?? ''}
        onChange={(e) => onCambiar({ correcta: e.target.value })}
        className={`${input} w-24 py-1`}
      />
      <select
        aria-label={`Cifras de la ${i + 1}`}
        value={p.digitos ?? 3}
        onChange={(e) => onCambiar({ digitos: Number(e.target.value) })}
        className={sel}
      >
        {Array.from({ length: MAX_DIGITOS }, (_, k) => k + 1).map((d) => (
          <option key={d} value={d}>
            {d} {d === 1 ? 'cifra' : 'cifras'}
          </option>
        ))}
      </select>
      <select
        aria-label={`Decimales de la ${i + 1}`}
        value={p.decimales ?? 0}
        onChange={(e) => onCambiar({ decimales: Number(e.target.value) })}
        className={sel}
      >
        {Array.from({ length: Math.min(MAX_DECIMALES, (p.digitos ?? 3) - 1) + 1 }, (_, k) => k).map(
          (d) => (
            <option key={d} value={d}>
              {d === 0 ? 'sin coma' : `${d} ${d === 1 ? 'decimal' : 'decimales'}`}
            </option>
          ),
        )}
      </select>
      {p.correcta && !entra ? (
        <span className="basis-full text-[11px] text-danger">
          {v === null
            ? 'Escribe sólo el número (usa coma para decimales).'
            : `${textoNumero(v, 2).replace(/,?0+$/, '')} no entra en ${p.digitos} ${p.digitos === 1 ? 'cifra' : 'cifras'}${p.decimales ? ` con ${p.decimales} decimal${p.decimales === 1 ? '' : 'es'}` : ''}.`}
        </span>
      ) : null}
    </div>
  )
}

/**
 * «Mis preguntas»: las que el maestro ya escribió en otras pruebas del
 * cuaderno (lib/bancoPropio.js). Elige, toca Agregar y caen en el editor.
 */
function MisPreguntas({ lista, onAgregar }) {
  const [abierto, setAbierto] = useState(false)
  const [busca, setBusca] = useState('')
  const [elegidas, setElegidas] = useState([])
  if (!lista.length) return null
  const vistas = buscarEnBanco(lista, busca).slice(0, 40)
  const alternar = (id) =>
    setElegidas((e) => (e.includes(id) ? e.filter((x) => x !== id) : [...e, id]))
  if (!abierto)
    return (
      <button
        type="button"
        onClick={() => setAbierto(true)}
        className="w-full rounded-lg border border-border bg-card px-3 py-2 text-sm font-semibold text-primary"
      >
        📚 Usar mis preguntas de otras pruebas ({lista.length})
      </button>
    )
  return (
    <section className="space-y-2 rounded-xl border border-border bg-card p-3">
      <div className="flex items-center justify-between gap-2">
        <p className="text-sm font-semibold text-slate-800">📚 Mis preguntas</p>
        <button
          type="button"
          onClick={() => setAbierto(false)}
          className="text-xs font-semibold text-slate-500"
        >
          Cerrar
        </button>
      </div>
      <input
        aria-label="Buscar en mis preguntas"
        placeholder="Buscar: fracciones, suma, célula…"
        value={busca}
        onChange={(e) => setBusca(e.target.value)}
        className={`${input} w-full`}
      />
      <ul className="max-h-72 space-y-1 overflow-y-auto">
        {vistas.map((e) => (
          <li key={e.id}>
            <label className="flex items-start gap-2 rounded-lg px-1 py-1 hover:bg-accent-soft/40">
              <input
                type="checkbox"
                checked={elegidas.includes(e.id)}
                onChange={() => alternar(e.id)}
                className="mt-1"
              />
              <span className="min-w-0 text-sm text-slate-700">
                {e.pregunta.texto}
                <span className="block text-[11px] text-slate-400">
                  {[e.titulo, e.curso, e.fecha.split('-').reverse().slice(0, 2).join('/')]
                    .filter(Boolean)
                    .join(' · ')}
                </span>
              </span>
            </label>
          </li>
        ))}
        {!vistas.length ? (
          <li className="text-xs text-slate-500">Ninguna pregunta con esas palabras.</li>
        ) : null}
      </ul>
      <button
        type="button"
        disabled={!elegidas.length}
        onClick={() => {
          onAgregar(lista.filter((e) => elegidas.includes(e.id)))
          setElegidas([])
          setAbierto(false)
        }}
        className="w-full rounded-lg bg-primary px-3 py-2 text-sm font-semibold text-white disabled:opacity-50"
      >
        {elegidas.length
          ? `Agregar ${elegidas.length} ${elegidas.length === 1 ? 'pregunta' : 'preguntas'}`
          : 'Elige las preguntas'}
      </button>
    </section>
  )
}

/** Corregir a mano una numérica: el maestro escribe lo que puso el estudiante. */
function RevisarNumerica({ p, marcada, onGuardar }) {
  const [texto, setTexto] = useState(() => {
    const v = valorMarcado(p, marcada)
    return v === null ? '' : textoNumero(v, p.decimales ?? 0)
  })
  const guardarTexto = () => {
    const t = texto.trim()
    if (!t) return onGuardar(null)
    const r = cifrasDe(p, numeroDe(t))
    if (r !== null) onGuardar(r)
  }
  return (
    <input
      aria-label="Lo que escribió el estudiante"
      inputMode="decimal"
      value={texto}
      onChange={(e) => setTexto(e.target.value)}
      onBlur={guardarTexto}
      onKeyDown={(e) => e.key === 'Enter' && e.currentTarget.blur()}
      className={`${input} w-24 py-1`}
    />
  )
}

/**
 * Una prueba con hoja de respuestas, de punta a punta: la clave, lo que se
 * imprime, la lectura con la cámara y los resultados (ver lib/pruebasBurbujas.js).
 *
 * POR QUÉ EN CUATRO PASOS. Es el orden real del maestro: arma la clave (o la
 * copia de su prueba en papel), imprime, toma la prueba y lee las hojas. Los
 * resultados quedan abiertos para revisar una hoja y corregir a mano lo que la
 * cámara leyó mal: la nota es del maestro, no de la cámara.
 */
export default function PruebaBurbujas({
  abierto,
  onCerrar,
  curso,
  trabajo,
  trabajos,
  onTrabajos,
  notas,
  onNotas,
  lecturas,
  onLecturas,
  config,
  area = '',
  tema: temaPorFecha = null,
  planes = null,
  periodos = [],
  cursos = [],
  fechasDe,
  onAbrirOtro,
}) {
  const { toast, confirmar } = useToast()
  const prueba = trabajo.prueba
  // Qué PDC evalúa: el que eligió el maestro (prueba.pdc) o, si no eligió, el
  // de la fecha de la prueba. Las sugerencias salen de ese PDC (12-11-2026).
  const opcionesPdc = useMemo(() => pdcsParaEvaluar(planes, periodos), [planes, periodos])
  const tema = prueba.pdc ? temaDelPdc(planes, prueba.pdc) : temaPorFecha
  const pdcDelTema = tema?.periodoId
    ? opcionesPdc.find((o) => o.periodoId === tema.periodoId && o.num === tema.num)
    : null
  const elegirPdc = (valor) => {
    const { pdc: _fuera, ...sinPdc } = prueba
    if (!valor) return cambiar(sinPdc)
    const [periodoId, num] = valor.split(':')
    cambiar({ ...sinPdc, pdc: { periodoId, num: Number(num) } })
  }
  const lista = claveCompleta(prueba)
  const [vista, setVista] = useState(lista ? 'leer' : 'clave')
  const [conTexto, setConTexto] = useState(prueba.preguntas.some((p) => p.texto))
  const [leyendo, setLeyendo] = useState(false)
  const [enBlanco, setEnBlanco] = useState('0')
  const [revisando, setRevisando] = useState(null)
  const [sinDueno, setSinDueno] = useState(null)
  const [codigos, setCodigos] = useState(null)

  const leidas = lecturas?.[curso.id]?.[trabajo.id] ?? {}
  const estudiantes = useMemo(
    () => (curso.students ?? []).map((e) => ({ nombre: e.name, clave: claveEstudiante(e, curso) })),
    [curso],
  )
  const nombreDe = (clave) => estudiantes.find((e) => e.clave === clave)?.nombre ?? clave

  const cambiar = (nueva) => {
    // La clave es una sola para todos los paralelos de la prueba.
    const r = editarPruebaEnGrupo({ trabajos, notas, lecturas }, curso.id, trabajo.id, nueva)
    onTrabajos(r.trabajos)
    onNotas(r.notas)
  }
  // Con hojas ya leídas, quitar una pregunta corre las respuestas de todas las
  // que siguen y cambia notas ya puestas: ahí lo que corresponde es anularla.
  const hayHojasLeidas =
    hermanasDe(trabajos, curso.id, trabajo.id).some(
      (h) => Object.keys(lecturas?.[h.cursoId]?.[h.trabajo.id] ?? {}).length > 0,
    ) || Object.keys(leidas).length > 0
  async function borrarPregunta(i) {
    if (hayHojasLeidas) {
      toast(
        'Ya leíste hojas de esta prueba: quitar una pregunta movería las notas. Anúlala en «4. Resultados».',
        'error',
      )
      return
    }
    const p = prueba.preguntas[i]
    const escrita = Boolean(p.texto?.trim() || p.opciones?.some((o) => o?.trim?.()))
    if (
      escrita &&
      !(await confirmar({
        titulo: `Quitar la pregunta ${i + 1}`,
        mensaje:
          'Las que siguen suben un número. Si ya imprimiste el cuestionario, vuelve a imprimirlo.',
        textoConfirmar: 'Quitar',
      }))
    )
      return
    cambiar(quitarPregunta(prueba, i))
  }
  const cambiarPregunta = (i, cambios) =>
    cambiar({
      ...prueba,
      preguntas: prueba.preguntas.map((p, k) => (k === i ? { ...p, ...cambios } : p)),
    })
  const cambiarOpciones = (n) => {
    const o = Math.max(MIN_OPCIONES, Math.min(MAX_OPCIONES, n))
    cambiar({
      ...prueba,
      opciones: o,
      // V/F y abiertas tienen sus propias burbujas: no cambian con esto.
      preguntas: prueba.preguntas.map((p) =>
        tipoDe(p) !== TIPOS.OPCION
          ? p
          : {
              ...p,
              opciones: Array.from({ length: o }, (_, k) => p.opciones[k] ?? ''),
              correcta: p.correcta !== null && p.correcta < o ? p.correcta : null,
            },
      ),
    })
  }

  // Las preguntas ya escritas del banco para lo que evalúa la prueba según el
  // PDC (lib/bancoPreguntas): caen en este mismo editor, para cambiarlas a gusto.
  const banco = tema ? bancoDe({ area, curso }) : null
  const [sugiriendo, setSugiriendo] = useState(false)
  // Las hermanas (la misma prueba en otros paralelos) también quedan fuera.
  const misPreguntas = useMemo(() => {
    const fuera = new Set([
      trabajo.id,
      ...hermanasDe(trabajos, curso.id, trabajo.id).map((h) => h.trabajo.id),
    ])
    const sinEstas = Object.fromEntries(
      Object.entries(trabajos ?? {}).map(([c, l]) => [
        c,
        (l ?? []).filter((t) => !fuera.has(t.id)),
      ]),
    )
    return preguntasDelCuaderno({ trabajos: sinEstas, cursos })
  }, [trabajos, cursos, curso.id, trabajo.id])
  function agregarMias(elegidas) {
    const { prueba: nueva, puestas } = agregarDelBanco(prueba, elegidas)
    if (!puestas) {
      toast('La prueba ya tiene 60 preguntas.', 'error')
      return
    }
    cambiar(nueva)
    setConTexto(true)
    toast(
      `${puestas} ${puestas === 1 ? 'pregunta agregada' : 'preguntas agregadas'} con su clave. Revísalas.`,
    )
  }
  async function sugerir() {
    const escritas = prueba.preguntas.some((p) => p.texto || Number.isInteger(p.correcta))
    if (
      escritas &&
      !(await confirmar({
        titulo: 'Sugerir preguntas',
        mensaje: 'Las preguntas sugeridas reemplazan las que ya escribiste y su clave.',
        textoConfirmar: 'Reemplazar',
      }))
    )
      return
    setSugiriendo(true)
    try {
      const temas = await banco.cargar()
      const r = sugerirPreguntas({
        temas,
        contenidos: tema.contenidos,
        cantidad: prueba.preguntas.length,
      })
      const nueva = r && ponerSugeridas(prueba, r.preguntas)
      if (!nueva) {
        toast('Todavía no hay preguntas escritas para estos contenidos.', 'error')
        return
      }
      cambiar(nueva)
      setConTexto(true)
      toast(
        `${nueva.preguntas.length} preguntas de: ${r.temas.join(', ')}. Revísalas y cámbialas a tu gusto.`,
      )
    } catch (e) {
      toast(`No se pudieron traer las preguntas: ${e.message}`, 'error')
    } finally {
      setSugiriendo(false)
    }
  }

  const guardar = (
    clave,
    respuestas,
    dudosas = [],
    destino = { cursoId: curso.id, id: trabajo.id },
  ) => {
    const r = guardarLectura(
      { trabajos, notas, lecturas },
      destino.cursoId,
      destino.id,
      clave,
      respuestas,
      dudosas,
    )
    onLecturas(r.lecturas)
    onNotas(r.notas)
    return r.resultado
  }

  // Los códigos de cada curso, calculados una vez por lista (firmaDeLista).
  const codigosDe = async (c) => {
    const firma = `${c.id}:${firmaDeLista(c)}`
    if (codigos?.[firma]) return codigos[firma]
    const mapa = await codigosDelCurso(c)
    setCodigos((previos) => ({ ...(previos ?? {}), [firma]: mapa }))
    return mapa
  }

  async function alLeer({ texto, respuestas, dudosas = [] }) {
    const qr = leerQRHoja(texto)
    if (!qr) throw new Error('Ese QR no es de una hoja de respuestas de PDCFast.')
    // La misma prueba dada en varios paralelos (prueba.grupo): sus hojas se leen
    // TODAS desde aquí, sin cerrar la cámara para abrir el otro curso
    // (10-11-2026). Cada hoja va a la nota de su propio paralelo.
    const destino = hermanasDe(trabajos, curso.id, trabajo.id).find((h) =>
      mismaPrueba(qr.pruebaId, h.trabajo.id),
    )
    if (!destino) throw new Error('Esa hoja es de otra prueba.')
    const suCurso =
      destino.cursoId === curso.id ? curso : cursos.find((c) => c.id === destino.cursoId)
    if (!suCurso) throw new Error('Esa hoja es de un paralelo que ya no está en el cuaderno.')
    const otroParalelo = suCurso.id !== curso.id ? ` (${suCurso.label})` : ''
    const suPrueba = destino.trabajo.prueba ?? prueba
    if (qr.codigo === 'libre') {
      if (otroParalelo)
        throw new Error(`Hoja sin nombre${otroParalelo}: léela desde la prueba de ese paralelo.`)
      setSinDueno(aOrdenOriginal(respuestas, disenoDePrueba(prueba, qr.version).orden))
      return 'Hoja sin nombre: elige abajo de quién es.'
    }
    const clave = (await codigosDe(suCurso))[qr.codigo]
    if (!clave)
      throw new Error(
        'Esa hoja es de un estudiante que no está en este curso, o se imprimió antes de corregir la lista.',
      )
    // La hoja B tiene las preguntas en otro orden: se guarda en el orden de la prueba.
    const orden = disenoDePrueba(suPrueba, qr.version).orden
    const resultado = guardar(
      clave,
      aOrdenOriginal(respuestas, orden),
      dudosas.map((pos) => orden[pos]),
      { cursoId: suCurso.id, id: destino.trabajo.id },
    )
    if (!resultado) throw new Error('No se pudo guardar la lectura de esa hoja.')
    const { aciertos, total } = resultado
    const nombre =
      (suCurso.students ?? []).find((e) => claveEstudiante(e, suCurso) === clave)?.name ?? clave
    return `✓ ${nombre}${otroParalelo}: ${aciertos} de ${total}${
      dudosas.length
        ? ` · revisa ${dudosas.length === 1 ? 'la pregunta' : 'las preguntas'} ${dudosas.map((i) => i + 1).join(', ')} en Resultados`
        : ''
    }`
  }

  async function imprimirHojas() {
    try {
      const { crearHojasPdf } = await import('../lib/hojaRespuestasPdf.js')
      const doc = await crearHojasPdf({ trabajo, curso, config, enBlanco: Number(enBlanco) || 0 })
      await guardarPdf(doc, `Hojas de respuestas - ${trabajo.titulo} - ${curso.label}.pdf`)
    } catch (e) {
      toast(`No se pudo armar el PDF: ${e.message}`, 'error')
    }
  }
  async function imprimirCuestionario() {
    try {
      const { crearCuestionarioPdf } = await import('../lib/hojaRespuestasPdf.js')
      const doc = await crearCuestionarioPdf({ trabajo, curso, config })
      if (prueba.versiones)
        await crearCuestionarioPdf({ trabajo, curso, config, doc, version: 'B' })
      await guardarPdf(doc, `Cuestionario - ${trabajo.titulo}.pdf`)
    } catch (e) {
      toast(`No se pudo armar el PDF: ${e.message}`, 'error')
    }
  }

  // El lector usa el MISMO diseño que se imprimió: si la clave cambia de número
  // de preguntas después de imprimir, hay que volver a imprimir.
  const diseno = useMemo(() => disenoDePrueba(prueba), [prueba])

  const resultados = estudiantes.map((e) => {
    const l = leidas[e.clave]
    return { ...e, lectura: l, nota: l ? corregir(prueba.preguntas, l.r) : null }
  })
  const conHoja = resultados.filter((r) => r.nota)
  const analisis = analisisPorPregunta(prueba.preguntas, leidas)
  const puntaje = puntajeDePrueba(prueba.preguntas)
  // La misma prueba en otros paralelos: promedios lado a lado y el análisis
  // con todas las hojas juntas (lib/evaluacionesCuaderno.js).
  const grado = useMemo(
    () =>
      cursos.length
        ? comparacionDeParalelos({ trabajos, lecturas, cursos, cursoId: curso.id, id: trabajo.id })
        : null,
    [trabajos, lecturas, cursos, curso.id, trabajo.id],
  )
  const enGrado = grado && grado.paralelos.length > 1 ? grado : null
  const anular = async (i, modo) => {
    const mensajes = {
      [ANULADA.QUITAR]: `La pregunta ${i + 1} deja de contar: la prueba pasa a ser sobre ${puntaje - 1}.`,
      [ANULADA.TODOS]: `La pregunta ${i + 1} cuenta como buena para todos.`,
    }
    if (
      modo &&
      !(await confirmar({
        titulo: `Anular la pregunta ${i + 1}`,
        mensaje: `${mensajes[modo]} Las notas${enGrado ? ' de todos los paralelos' : ''} se recalculan solas.`,
        textoConfirmar: 'Anular',
      }))
    )
      return
    cambiar(anularPregunta(prueba, i, modo))
    toast(modo ? 'Pregunta anulada. Notas recalculadas.' : `La pregunta ${i + 1} vuelve a contar.`)
  }
  const puntos = (n) => Math.round((n.aciertos / n.total) * PESOS.saber)

  return (
    <Modal open={abierto} onClose={onCerrar} title={`🫧 ${trabajo.titulo}`} size="lg">
      <p className="text-xs text-slate-500">
        {curso.label} · {prueba.preguntas.length} preguntas
        {puntaje !== prueba.preguntas.length ? ` (sobre ${puntaje})` : ''} · cuenta en SABER de la
        clase del {trabajo.fecha.slice(8, 10)}/{trabajo.fecha.slice(5, 7)}
      </p>
      <Paralelos
        curso={curso}
        trabajo={trabajo}
        trabajos={trabajos}
        cursos={cursos}
        fechasDe={fechasDe}
        onAbrirOtro={onAbrirOtro}
        onUsarEn={(destino, fecha) => {
          const r = usarEnOtroCurso(trabajos, curso.id, trabajo.id, { cursoId: destino, fecha })
          if (!r) {
            toast('No se pudo llevar la prueba a ese curso.', 'error')
            return
          }
          onTrabajos(r.trabajos)
          toast('Listo: la misma prueba y su clave ya están en ese curso.')
        }}
      />
      <div className="mt-3 flex flex-wrap gap-1.5" role="tablist">
        {[
          ['clave', '1. Clave'],
          ['imprimir', '2. Imprimir'],
          ['leer', '3. Leer hojas'],
          ['resultados', `4. Resultados (${conHoja.length})`],
        ].map(([id, etiqueta]) => (
          <button
            key={id}
            type="button"
            role="tab"
            aria-selected={vista === id}
            className={pestana(vista === id)}
            onClick={() => setVista(id)}
          >
            {etiqueta}
          </button>
        ))}
      </div>

      {vista === 'clave' ? (
        <div className="mt-3 space-y-3">
          {tema || opcionesPdc.length ? (
            <section
              aria-label="Lo que evalúa esta prueba"
              className="rounded-xl border border-primary/30 bg-primary/5 p-3 text-sm text-slate-700"
            >
              {opcionesPdc.length ? (
                <div className="mb-2 flex flex-wrap items-center gap-2">
                  <label className="flex min-w-0 flex-1 flex-col gap-1 text-xs font-semibold text-slate-700">
                    ¿Qué PDC evalúa esta prueba?
                    <select
                      aria-label="PDC que evalúa la prueba"
                      value={prueba.pdc ? `${prueba.pdc.periodoId}:${prueba.pdc.num}` : ''}
                      onChange={(e) => elegirPdc(e.target.value)}
                      className={`${input} w-full py-1.5 font-normal`}
                    >
                      <option value="">
                        {temaPorFecha
                          ? `El de la fecha de la prueba (PDC ${temaPorFecha.num})`
                          : 'El de la fecha de la prueba (no hay)'}
                      </option>
                      {opcionesPdc.map((o) => (
                        <option key={`${o.periodoId}:${o.num}`} value={`${o.periodoId}:${o.num}`}>
                          {o.etiqueta}
                        </option>
                      ))}
                    </select>
                  </label>
                  {prueba.pdc && pdcDelTema ? (
                    <label className="flex flex-col gap-1 text-xs font-semibold text-slate-700">
                      Hasta la semana
                      <select
                        aria-label="Hasta qué semana del PDC"
                        value={tema?.semana ?? pdcDelTema.semanas}
                        onChange={(e) =>
                          cambiar({
                            ...prueba,
                            pdc: { ...prueba.pdc, hasta: Number(e.target.value) },
                          })
                        }
                        className={`${input} py-1.5 font-normal`}
                      >
                        {Array.from({ length: pdcDelTema.semanas }, (_, k) => k + 1).map((n) => (
                          <option key={n} value={n}>
                            {n}
                          </option>
                        ))}
                      </select>
                    </label>
                  ) : null}
                </div>
              ) : null}
              {tema ? (
                <>
                  <p className="font-semibold text-slate-800">
                    📘 Evalúa el PDC {tema.num}, hasta la semana {tema.semana}
                  </p>
                  <ul className="mt-1 list-disc space-y-0.5 pl-5">
                    {tema.contenidos.map((c) => (
                      <li key={c.titulo}>{c.titulo}</li>
                    ))}
                  </ul>
                  {tema.criterios.length ? (
                    <>
                      <p className="mt-2 text-xs font-semibold text-slate-600">
                        Criterios de SABER
                      </p>
                      <ul className="list-disc space-y-0.5 pl-5 text-xs text-slate-600">
                        {tema.criterios.map((c) => (
                          <li key={c}>{c}</li>
                        ))}
                      </ul>
                    </>
                  ) : null}
                  {banco ? (
                    <button
                      type="button"
                      disabled={sugiriendo}
                      onClick={sugerir}
                      className="mt-3 w-full rounded-lg bg-primary px-3 py-2 text-sm font-semibold text-white disabled:opacity-50"
                    >
                      {sugiriendo
                        ? 'Buscando preguntas…'
                        : '✨ Sugerir preguntas de estos contenidos'}
                    </button>
                  ) : null}
                </>
              ) : (
                <p className="text-xs text-slate-500">
                  La fecha de esta prueba no cae en un PDC: elige arriba cuál evalúa.
                </p>
              )}
            </section>
          ) : null}
          <MisPreguntas lista={misPreguntas} onAgregar={agregarMias} />
          <div className="flex flex-wrap items-center gap-3 text-sm text-slate-700">
            <label className="flex items-center gap-2">
              Preguntas
              <input
                type="number"
                min="1"
                max="60"
                inputMode="numeric"
                value={prueba.preguntas.length}
                onChange={(e) => cambiar(cambiarCantidad(prueba, e.target.value))}
                className={`${input} w-20 text-center`}
              />
            </label>
            <label className="flex items-center gap-2">
              Alternativas
              <select
                value={prueba.opciones}
                onChange={(e) => cambiarOpciones(Number(e.target.value))}
                className={input}
              >
                {[2, 3, 4, 5].map((n) => (
                  <option key={n} value={n}>
                    {LETRAS.slice(0, n).join(' ')}
                  </option>
                ))}
              </select>
            </label>
            <label className="flex items-center gap-2">
              <input
                type="checkbox"
                checked={conTexto}
                onChange={(e) => setConTexto(e.target.checked)}
              />
              Escribir las preguntas
            </label>
          </div>
          <p className="text-xs text-slate-500">
            Toca la letra correcta de cada pregunta. Si tu prueba ya está en papel o en la pizarra,
            basta con la clave; si escribes las preguntas, se imprime también el cuestionario.
          </p>
          <ol className="space-y-2">
            {prueba.preguntas.map((p, i) => (
              <li key={i} className="rounded-xl border border-border p-2">
                {/* La pregunta va en su propia fila y crece con el texto: en el
                    teléfono, al lado de las letras, se cortaba en 15 caracteres. */}
                <div className="flex flex-wrap items-center gap-2">
                  <span className="w-6 text-right text-sm font-bold text-slate-700">{i + 1}</span>
                  {conTexto ? (
                    <textarea
                      aria-label={`Pregunta ${i + 1}`}
                      placeholder="Escribe la pregunta"
                      rows={2}
                      value={p.texto}
                      onChange={(e) => cambiarPregunta(i, { texto: e.target.value })}
                      className={`${input} order-last min-w-0 basis-full resize-y sm:ml-8`}
                    />
                  ) : null}
                  {/* Las preguntas del banco de EF traen un dibujo del cuadernillo
                      (lib/dibujoPregunta.js): se ve en el cuestionario impreso. */}
                  {conTexto && p.dibujo ? (
                    <span className="order-last flex basis-full items-center gap-2 text-xs text-slate-500 sm:ml-8">
                      🖼️ Con dibujo: sale al lado de la pregunta en el cuestionario impreso.
                      <button
                        type="button"
                        onClick={() => cambiarPregunta(i, { dibujo: undefined })}
                        className="font-semibold text-primary underline"
                      >
                        Quitar dibujo
                      </button>
                    </span>
                  ) : null}
                  {tipoDe(p) === TIPOS.ABIERTA ? (
                    <span className="text-xs text-slate-500">
                      Abierta: la corriges a mano y marcas en su hoja de 0 a {valorDe(p)} puntos.
                    </span>
                  ) : tipoDe(p) === TIPOS.NUMERICA ? (
                    <ClaveNumerica
                      p={p}
                      i={i}
                      onCambiar={(c) => cambiar(cambiarNumerica(prueba, i, c))}
                    />
                  ) : (
                    <div
                      className="flex gap-1"
                      role="group"
                      aria-label={`Respuesta correcta de la ${i + 1}`}
                    >
                      {p.opciones.map((_, k) => (
                        <button
                          key={k}
                          type="button"
                          aria-pressed={p.correcta === k}
                          onClick={() => cambiarPregunta(i, { correcta: k })}
                          className={burbuja(p.correcta === k)}
                        >
                          {etiquetasDe(p)[k]}
                        </button>
                      ))}
                    </div>
                  )}
                  <span className="ml-auto flex items-center gap-1">
                    <select
                      aria-label={`Tipo de la pregunta ${i + 1}`}
                      value={tipoDe(p)}
                      onChange={(e) => cambiar(cambiarTipo(prueba, i, e.target.value))}
                      className="rounded-md border border-border bg-card px-1 py-1 text-[11px] text-slate-600"
                    >
                      <option value={TIPOS.OPCION}>Opción</option>
                      <option value={TIPOS.VF}>V o F</option>
                      <option value={TIPOS.ABIERTA}>Abierta</option>
                      <option value={TIPOS.NUMERICA}>Número</option>
                    </select>
                    <select
                      aria-label={`Puntos de la pregunta ${i + 1}`}
                      value={valorDe(p)}
                      onChange={(e) => cambiar(cambiarValor(prueba, i, e.target.value))}
                      className="rounded-md border border-border bg-card px-1 py-1 text-[11px] text-slate-600"
                    >
                      {Array.from(
                        { length: tipoDe(p) === TIPOS.ABIERTA ? MAX_VALOR : 5 },
                        (_, k) => k + 1,
                      ).map((v) => (
                        <option key={v} value={v}>
                          {v} {v === 1 ? 'pto' : 'ptos'}
                        </option>
                      ))}
                    </select>
                    {prueba.preguntas.length > 1 ? (
                      <button
                        type="button"
                        aria-label={`Quitar la pregunta ${i + 1}`}
                        title="Quitar esta pregunta"
                        onClick={() => borrarPregunta(i)}
                        className="rounded-md border border-border bg-card px-1.5 py-0.5 text-sm text-slate-500 hover:border-danger hover:text-danger"
                      >
                        🗑️
                      </button>
                    ) : null}
                  </span>
                </div>
                {conTexto && tipoDe(p) === TIPOS.OPCION ? (
                  <div className="mt-2 grid gap-1.5 pl-8 sm:grid-cols-2">
                    {p.opciones.map((o, k) => (
                      <input
                        key={k}
                        aria-label={`Alternativa ${LETRAS[k]} de la ${i + 1}`}
                        placeholder={`${LETRAS[k]})`}
                        value={o}
                        onChange={(e) =>
                          cambiarPregunta(i, {
                            opciones: p.opciones.map((x, j) => (j === k ? e.target.value : x)),
                          })
                        }
                        className={input}
                      />
                    ))}
                  </div>
                ) : null}
              </li>
            ))}
          </ol>
          {diseno.noEntra ? (
            <p className="text-xs text-danger">
              No entra en una hoja: hay demasiadas preguntas o respuestas numéricas (máximo 8).
              Quita algunas o pasa alguna a otra prueba.
            </p>
          ) : null}
          <button
            type="button"
            disabled={!lista || diseno.noEntra}
            onClick={() => setVista('imprimir')}
            className="w-full rounded-xl bg-primary px-4 py-2.5 text-sm font-semibold text-white disabled:opacity-50"
          >
            {lista ? 'Clave lista → imprimir' : 'Falta marcar la respuesta de alguna pregunta'}
          </button>
        </div>
      ) : null}

      {vista === 'imprimir' ? (
        <div className="mt-3 space-y-3 text-sm text-slate-700">
          <p>
            Cada estudiante recibe <strong>su</strong> hoja, con su nombre y un QR: al leerla, la
            nota va sola a su fila.{' '}
            {prueba.preguntas.length <= 40
              ? 'Salen dos hojas por página: córtalas por la línea.'
              : ''}
          </p>
          <label className="flex items-start gap-2 rounded-xl border border-border p-2">
            <input
              type="checkbox"
              className="mt-1"
              checked={Boolean(prueba.versiones)}
              onChange={(e) => cambiar(ponerVersiones(prueba, e.target.checked))}
            />
            <span>
              <span className="font-semibold">Dos versiones (A y B) contra la copia</span>
              <span className="block text-xs text-slate-500">
                Las preguntas cambian de orden. Las hojas salen A, B, A, B… por la lista, y el
                cuestionario sale en sus dos versiones. La cámara reconoce cada versión sola.
              </span>
            </span>
          </label>
          <label className="flex items-center gap-2">
            Hojas sin nombre de reserva
            <input
              type="number"
              min="0"
              max="10"
              inputMode="numeric"
              value={enBlanco}
              onChange={(e) => setEnBlanco(e.target.value.replace(/\D/g, ''))}
              className={`${input} w-16 text-center`}
            />
          </label>
          <div className="flex flex-wrap gap-2">
            <button
              type="button"
              onClick={imprimirHojas}
              className="rounded-xl bg-primary px-4 py-2.5 font-semibold text-white"
            >
              📄 Hojas de respuestas
            </button>
            {prueba.preguntas.some((p) => p.texto) ? (
              <button
                type="button"
                onClick={imprimirCuestionario}
                className="rounded-xl border border-primary/40 px-4 py-2.5 font-semibold text-primary"
              >
                📝 Cuestionario
              </button>
            ) : null}
          </div>
          <p className="text-xs text-slate-500">
            Imprime en hoja blanca y sin escalar («tamaño real»): los cuatro cuadrados negros de las
            esquinas son los que la cámara busca.
          </p>
        </div>
      ) : null}

      {vista === 'leer' ? (
        <div className="mt-3 space-y-3">
          {!lista ? (
            <p className="text-sm text-danger">
              Primero marca la respuesta correcta de cada pregunta (paso 1).
            </p>
          ) : leyendo ? (
            <LectorHojas diseno={diseno} onLeida={alLeer} onCerrar={() => setLeyendo(false)} />
          ) : (
            <>
              <p className="text-sm text-slate-700">
                Corta cada hoja por la línea punteada y ponla sobre la mesa, con buena luz y entera
                en la pantalla. La nota se guarda sola y la cámara pasa a la siguiente. Llevas{' '}
                {conHoja.length} de {estudiantes.length}.
              </p>
              <button
                type="button"
                onClick={() => setLeyendo(true)}
                className="w-full rounded-xl bg-primary px-4 py-2.5 text-sm font-semibold text-white"
              >
                📷 Abrir la cámara
              </button>
            </>
          )}
          {sinDueno ? (
            <div className="rounded-xl border border-accent bg-accent-soft p-3 text-sm">
              <p className="font-semibold text-slate-800">Hoja sin nombre: ¿de quién es?</p>
              <select
                className={`${input} mt-2 w-full`}
                defaultValue=""
                onChange={(e) => {
                  if (!e.target.value) return
                  const { aciertos, total } = guardar(e.target.value, sinDueno)
                  toast(`${nombreDe(e.target.value)}: ${aciertos} de ${total}`)
                  setSinDueno(null)
                }}
              >
                <option value="">Elige al estudiante…</option>
                {estudiantes.map((e) => (
                  <option key={e.clave} value={e.clave}>
                    {e.nombre}
                    {leidas[e.clave] ? ' (ya tiene hoja)' : ''}
                  </option>
                ))}
              </select>
            </div>
          ) : null}
        </div>
      ) : null}

      {vista === 'resultados' ? (
        <div className="mt-3 space-y-4">
          {conHoja.length ? (
            <p className="text-sm text-slate-700">
              Promedio del curso:{' '}
              <strong>
                {(conHoja.reduce((s, r) => s + r.nota.aciertos, 0) / conHoja.length).toFixed(1)} de{' '}
                {puntaje}
              </strong>
              . La nota entra al SABER de la clase; toca un nombre para revisar su hoja.
            </p>
          ) : (
            <p className="text-sm text-slate-500">Todavía no se leyó ninguna hoja.</p>
          )}
          {enGrado ? <TodoElGrado grado={enGrado} cursoId={curso.id} puntaje={puntaje} /> : null}
          <ul className="divide-y divide-border rounded-xl border border-border">
            {resultados.map((r) => (
              <li key={r.clave}>
                <button
                  type="button"
                  onClick={() => setRevisando(revisando === r.clave ? null : r.clave)}
                  className="flex w-full items-center gap-2 px-3 py-2 text-left text-sm"
                >
                  <span className="min-w-0 flex-1 truncate text-slate-800">{r.nombre}</span>
                  {r.nota ? (
                    <span className="font-semibold text-slate-800">
                      {r.nota.aciertos}/{r.nota.total}{' '}
                      <span className="text-xs font-normal text-slate-500">
                        ({puntos(r.nota)}/45)
                      </span>
                    </span>
                  ) : (
                    <span className="text-xs text-slate-400">sin hoja</span>
                  )}
                  {r.lectura?.d?.length ? (
                    <span className="rounded-full bg-accent-soft px-2 py-0.5 text-[11px] font-semibold text-slate-700">
                      ⚠️ revisar {r.lectura.d.length}
                    </span>
                  ) : null}
                </button>
                {revisando === r.clave ? (
                  <div className="space-y-1 px-3 pb-3">
                    <p className="text-xs text-slate-500">
                      Lo que se leyó. Toca una letra o escribe el número para corregirlo (en blanco
                      y «2+» no suman).
                    </p>
                    {prueba.preguntas.map((p, i) => {
                      const marcada = r.lectura?.r?.[i] ?? null
                      const dudosa = (r.lectura?.d ?? []).includes(i)
                      return (
                        <div
                          key={i}
                          className={`flex items-center gap-1 ${dudosa ? 'rounded-md bg-accent-soft/70' : ''}`}
                        >
                          <span className="w-6 text-right text-xs font-bold text-slate-600">
                            {i + 1}
                          </span>
                          {tipoDe(p) === TIPOS.NUMERICA ? (
                            <RevisarNumerica
                              key={`${r.clave}-${String(marcada)}`}
                              p={p}
                              marcada={marcada}
                              onGuardar={(nuevo) => {
                                const actual = r.lectura?.r ?? prueba.preguntas.map(() => null)
                                guardar(
                                  r.clave,
                                  actual.map((x, j) => (j === i ? nuevo : x)),
                                  (r.lectura?.d ?? []).filter((j) => j !== i),
                                )
                              }}
                            />
                          ) : null}
                          {p.opciones.map((_, k) => (
                            <button
                              key={k}
                              type="button"
                              aria-pressed={marcada === k}
                              onClick={() => {
                                const actual = r.lectura?.r ?? prueba.preguntas.map(() => null)
                                // Corregida a mano: deja de estar en duda.
                                guardar(
                                  r.clave,
                                  actual.map((x, j) => (j === i ? (x === k ? null : k) : x)),
                                  (r.lectura?.d ?? []).filter((j) => j !== i),
                                )
                              }}
                              className={burbuja(
                                marcada === k,
                                k === p.correcta ? 'ring-2 ring-success ring-offset-1' : '',
                              )}
                            >
                              {etiquetasDe(p)[k]}
                            </button>
                          ))}
                          <span className="pl-1 text-xs text-slate-500">
                            {tipoDe(p) === TIPOS.NUMERICA
                              ? `clave ${textoNumero(numeroDe(p.correcta), p.decimales ?? 0)}`
                              : textoRespuesta(marcada, p)}
                            {dudosa ? ' · ⚠️ mírala en la hoja' : ''}
                          </span>
                        </div>
                      )
                    })}
                  </div>
                ) : null}
              </li>
            ))}
          </ul>
          {conHoja.length ? (
            <div>
              <p className="text-sm font-semibold text-slate-800">Pregunta por pregunta</p>
              <p className="text-xs text-slate-500">
                Si casi nadie acertó una, puede ser un tema por reforzar… o una clave mal marcada.
              </p>
              <div className="mt-2 grid grid-cols-2 gap-1.5 sm:grid-cols-3">
                {analisis.map((a, i) => {
                  const d = lecturaDiscriminacion(a.discriminacion)
                  return (
                    <div
                      key={a.numero}
                      className={`rounded-lg border px-2 py-1.5 text-xs ${
                        a.anulada
                          ? 'border-border bg-slate-100 text-slate-500'
                          : a.porcentaje !== null && a.porcentaje < 50
                            ? 'border-danger/40 bg-danger/5'
                            : 'border-border'
                      }`}
                    >
                      <span className="font-bold">{a.numero}.</span> {a.porcentaje ?? '—'}% acertó
                      {a.masElegidaMal ? (
                        <span className="block text-slate-500">
                          más elegida mal: {a.masElegidaMal.letra} ({a.masElegidaMal.veces})
                        </span>
                      ) : null}
                      {d && !a.anulada ? (
                        <span
                          className={`block ${
                            d.nivel === 'mala'
                              ? 'font-semibold text-danger'
                              : d.nivel === 'regular'
                                ? 'text-accent-strong'
                                : 'text-success'
                          }`}
                        >
                          {d.texto}
                        </span>
                      ) : null}
                      <label className="mt-1 block">
                        <span className="sr-only">Anular la pregunta {a.numero}</span>
                        <select
                          value={a.anulada ?? ''}
                          onChange={(e) => anular(i, e.target.value || null)}
                          className="w-full rounded-md border border-border bg-card px-1 py-0.5 text-[11px] text-slate-600"
                        >
                          <option value="">Cuenta normal</option>
                          <option value={ANULADA.QUITAR}>Anulada: no cuenta</option>
                          <option value={ANULADA.TODOS}>Anulada: buena para todos</option>
                        </select>
                      </label>
                    </div>
                  )
                })}
              </div>
              {conHoja.length < 8 ? (
                <p className="mt-1 text-[11px] text-slate-500">
                  Con 8 hojas o más también se ve si cada pregunta distingue a quien estudió de
                  quien no.
                </p>
              ) : null}
            </div>
          ) : null}
        </div>
      ) : null}
    </Modal>
  )
}

/**
 * «Todo el grado»: la misma prueba en sus paralelos, lado a lado, y las
 * preguntas que más fallaron contando todas las hojas.
 */
function TodoElGrado({ grado, cursoId, puntaje }) {
  const coma = (n) => String(n).replace('.', ',')
  const dificiles = grado.analisis
    .filter((a) => a.porcentaje !== null && !a.anulada)
    .sort((a, b) => a.porcentaje - b.porcentaje)
    .slice(0, 4)
  return (
    <section
      aria-label="Todo el grado"
      className="space-y-2 rounded-xl border border-primary/30 bg-primary/5 p-3"
    >
      <p className="text-sm font-semibold text-slate-800">Todo el grado · {grado.hojas} hojas</p>
      <div className="grid grid-cols-3 gap-1.5">
        {grado.paralelos.map((p) => (
          <div
            key={p.curso.id}
            className={`rounded-lg border bg-card px-2 py-1.5 text-center ${
              p.curso.id === cursoId ? 'border-primary' : 'border-border'
            }`}
          >
            <span className="block font-display text-lg font-extrabold text-slate-800">
              {p.promedio === null ? '—' : coma(p.promedio)}
            </span>
            <span className="block text-[11px] text-slate-500">
              {p.curso.label} · {p.leidas}/{p.estudiantes}
            </span>
          </div>
        ))}
      </div>
      <p className="text-[11px] text-slate-500">Promedio sobre {puntaje} de cada paralelo.</p>
      {dificiles.length ? (
        <div className="space-y-1">
          <p className="text-xs font-semibold text-slate-700">Las que más fallaron en el grado</p>
          {dificiles.map((a) => (
            <div
              key={a.numero}
              className="grid grid-cols-[2rem_1fr_2.5rem] items-center gap-2 text-xs"
            >
              <span className="font-bold">P{a.numero}</span>
              <span className="h-2 overflow-hidden rounded-full bg-slate-200">
                <span
                  className={`block h-full rounded-full ${
                    a.porcentaje < 40 ? 'bg-danger' : a.porcentaje < 60 ? 'bg-accent' : 'bg-success'
                  }`}
                  style={{ width: `${a.porcentaje}%` }}
                />
              </span>
              <span className="text-right tabular-nums">{a.porcentaje}%</span>
            </div>
          ))}
        </div>
      ) : null}
    </section>
  )
}

/**
 * Los paralelos que toman la misma prueba (lib/evaluacionesCuaderno.js): se
 * pasa de uno a otro con un toque, y se lleva la prueba a otro paralelo con
 * su clave.
 */
function Paralelos({ curso, trabajo, trabajos, cursos, fechasDe, onAbrirOtro, onUsarEn }) {
  const [agregando, setAgregando] = useState(false)
  const [destino, setDestino] = useState('')
  const [fecha, setFecha] = useState('')
  if (!onAbrirOtro || !cursos.length) return null
  const hermanas = hermanasDe(trabajos, curso.id, trabajo.id)
  const conPrueba = new Set(hermanas.map((h) => h.cursoId))
  const libres = cursos.filter((c) => !conPrueba.has(c.id))
  const otras = hermanas.filter((h) => h.cursoId !== curso.id)
  const cursoDestino = cursos.find((c) => c.id === (destino || libres[0]?.id))
  const fechas = cursoDestino ? (fechasDe?.(cursoDestino) ?? []) : []
  const fechaElegida =
    fecha || [...fechas].reverse().find((f) => f <= trabajo.fecha) || fechas[0] || trabajo.fecha
  return (
    <div className="mt-2 flex flex-wrap items-center gap-1.5 text-xs text-slate-600">
      {otras.length ? <span>La misma prueba en:</span> : null}
      {otras.map((h) => (
        <button
          key={h.trabajo.id}
          type="button"
          onClick={() => onAbrirOtro(h.cursoId, h.trabajo.id)}
          className="rounded-full border border-border bg-card px-2.5 py-1 font-semibold text-primary"
        >
          {cursos.find((c) => c.id === h.cursoId)?.label ?? h.cursoId} ›
        </button>
      ))}
      {libres.length && !agregando ? (
        <button
          type="button"
          onClick={() => setAgregando(true)}
          className="rounded-full border border-dashed border-primary/50 px-2.5 py-1 font-semibold text-primary"
        >
          ➕ Usar también en otro paralelo
        </button>
      ) : null}
      {agregando && cursoDestino ? (
        <div className="mt-1 flex w-full flex-wrap items-center gap-1.5 rounded-lg border border-border p-2">
          <select
            aria-label="Otro curso"
            value={cursoDestino.id}
            onChange={(e) => {
              setDestino(e.target.value)
              setFecha('')
            }}
            className={input}
          >
            {libres.map((c) => (
              <option key={c.id} value={c.id}>
                {c.label}
              </option>
            ))}
          </select>
          {fechas.length ? (
            <select
              aria-label="Clase"
              value={fechaElegida}
              onChange={(e) => setFecha(e.target.value)}
              className={input}
            >
              {[...fechas].reverse().map((f) => (
                <option key={f} value={f}>
                  {f.slice(8, 10)}/{f.slice(5, 7)}
                </option>
              ))}
            </select>
          ) : (
            <input
              type="date"
              aria-label="Clase"
              value={fechaElegida}
              onChange={(e) => setFecha(e.target.value)}
              className={input}
            />
          )}
          <button
            type="button"
            onClick={() => {
              onUsarEn(cursoDestino.id, fechaElegida)
              setAgregando(false)
              setDestino('')
              setFecha('')
            }}
            className="rounded-lg bg-primary px-3 py-2 text-sm font-semibold text-white"
          >
            Agregar
          </button>
          <button
            type="button"
            onClick={() => setAgregando(false)}
            className="px-2 text-sm text-slate-500"
          >
            Cancelar
          </button>
        </div>
      ) : null}
    </div>
  )
}
