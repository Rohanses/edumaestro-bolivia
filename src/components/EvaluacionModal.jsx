import { useEffect, useState } from 'react'
import { siEsVersionVieja } from '../lib/recargaPorVersion.js'
import Modal from './ui/Modal.jsx'
import Button from './ui/Button.jsx'
import { useToast } from './ui/Toast.jsx'
import {
  areasDePDC,
  indicadoresDeArea,
  tieneCriterios,
  FORMATOS,
  PONDERACION_2026,
  PUNTOS_TOTALES,
  ESCALA_AUTOEVAL,
  indicadoresAutoevaluacion,
  planDiagnostico,
} from '../lib/evaluacion.js'
import { actividadesDePDC, tieneTemas } from '../lib/actividadesEvaluativas.js'
import { dinamicasDePDC } from '../lib/dinamicasPrimaria.js'
import { useAuth } from '../hooks/useAuth.js'
import { track } from '../lib/analytics.js'
import { instrumentoInicial, porQueNoSeDescarga } from '../lib/materialesPdc.js'
import { traducirError } from '../lib/traducirError.js'

// Los cinco documentos que salen del PDC, agrupados por para qué sirven. Antes
// estaban en una fila plana bajo el rótulo «Evaluación», y ahí dentro había
// cosas que no lo son: el diagnóstico es de inicio de gestión, y las
// actividades y el cuadernillo son material de aula.
const GRUPOS = [
  {
    titulo: '📋 Para evaluar',
    instrumentos: [
      {
        key: 'trimestral',
        etiqueta: 'Evaluación del PDC',
        pie: 'Rúbrica de los criterios de este PDC',
      },
      { key: 'autoevaluacion', etiqueta: 'Autoevaluación', pie: 'Del trimestre: una sola vez' },
      { key: 'diagnostico', etiqueta: 'Diagnóstico', pie: 'Al iniciar la gestión' },
    ],
  },
  {
    titulo: '✏️ Para el aula',
    instrumentos: [
      { key: 'actividades', etiqueta: 'Actividades por tema', pie: '10 a 15 por cada tema' },
      {
        key: 'dinamicas',
        etiqueta: 'Dinámicas para imprimir',
        pie: 'Unir, encerrar, colorear…',
        // Sólo Primaria: en Inicial el niño todavía no lee la consigna y en
        // Secundaria estas dinámicas no corresponden a la edad.
        niveles: ['Primaria'],
      },
    ],
  },
]

/** Los instrumentos que aplican a este nivel. */
const gruposDe = (nivel) =>
  GRUPOS.map((g) => ({
    ...g,
    instrumentos: g.instrumentos.filter((i) => !i.niveles || i.niveles.includes(nivel)),
  })).filter((g) => g.instrumentos.length > 0)

const VARIANTES_ACTIVIDADES = [
  { key: 'maestro', etiqueta: 'Guía del maestro' },
  { key: 'estudiante', etiqueta: 'Cuadernillo del estudiante' },
]

// En Inicial el niño todavía no lee ni escribe: la variante «para el
// estudiante» es la guía de observación de la maestra.
const VARIANTES_INICIAL = [
  { key: 'maestro', etiqueta: 'Guía del maestro' },
  { key: 'estudiante', etiqueta: 'Guía de observación' },
]

/**
 * Modal generador de los instrumentos de evaluación del PDC (modelo 2026):
 *  - Trimestral: rúbrica/cotejo del maestro + ponderación oficial (Ser/Saber/Hacer/Autoeval).
 *  - Autoevaluación: ficha del estudiante (Ser + Decidir, 5 pts).
 *  - Diagnóstico: plan de inicio de gestión.
 * Cada uno: vista previa + descarga .docx.
 */
export default function EvaluacionModal({ open, onClose, pdc }) {
  const { toast } = useToast()
  const { profile } = useAuth()
  const [instrumento, setInstrumento] = useState(() => instrumentoInicial(pdc))
  const [formato, setFormato] = useState('rubrica')
  const [variante, setVariante] = useState('maestro')
  // Qué área lleva las hojas de trabajo. Un PDC de cuatro áreas con cuatro temas
  // cada una son unas treinta y cinco hojas: imprimir eso sin querer se paga.
  const [areaDinamicas, setAreaDinamicas] = useState('')
  const [descargando, setDescargando] = useState(false)

  // Estos instrumentos son el valor GRATIS que la app promete, y no se estaba
  // midiendo ni uno solo: no había forma de saber si el maestro los abre. Va
  // antes del `return null` porque un hook no puede quedar detrás de una salida.
  // Cada vez que se abre, se empieza por un documento que SÍ se puede bajar.
  // Antes abría siempre en la evaluación trimestral, que necesita los criterios
  // del plan armado: sin ellos el botón de descargar ni aparecía. De 69 maestros
  // que abrían esta ventana, 22 bajaban algo (auditoría 25-09-2026).
  const [abiertoAntes, setAbiertoAntes] = useState(false)
  if (open !== abiertoAntes) {
    setAbiertoAntes(open)
    if (open) setInstrumento(instrumentoInicial(pdc))
  }

  const nivelPdc = pdc?.nivel
  useEffect(() => {
    if (open && nivelPdc !== undefined) track('evaluacion_abierta', { nivel: nivelPdc })
  }, [open, nivelPdc])

  if (!pdc) return null
  const esInicial = pdc.nivel === 'Inicial'
  const areas = areasDePDC(pdc)
  const hayCriterios = tieneCriterios(areas)
  const hayTemas = tieneTemas(pdc)
  const escala = FORMATOS[formato].escala

  const onDescargar = async () => {
    setDescargando(true)
    try {
      // Las dinámicas son el único material del PDC que sale en PDF: se imprime
      // y se resuelve a mano, y Word no dibuja una fracción pintada.
      if (instrumento === 'dinamicas') {
        const { descargarDinamicas } = await import('../lib/dinamicasPrimariaPDF.js')
        await descargarDinamicas(pdc, areas, {
          area: areaDinamicas || areas[0]?.area,
          maestro: profile?.nombre_completo ?? '',
          unidad_educativa: profile?.unidad_educativa ?? '',
        })
        track('evaluacion_descargada', { instrumento, nivel: pdc?.nivel })
        toast('⬇️ Descargando tus hojas de trabajo', 'info')
        onClose?.()
        return
      }
      const docx = await import('../lib/docxGenerator.js')
      if (instrumento === 'autoevaluacion') await docx.generarYDescargarAutoevaluacion(pdc)
      else if (instrumento === 'diagnostico') await docx.generarYDescargarDiagnostico(pdc)
      else if (instrumento === 'actividades')
        await docx.generarYDescargarActividades(pdc, { variante })
      else await docx.generarYDescargarEvaluacion(pdc, { formato })
      track('evaluacion_descargada', {
        instrumento,
        variante: instrumento === 'actividades' ? variante : undefined,
        nivel: pdc?.nivel,
      })
      toast('⬇️ Descargando el documento', 'info')
      onClose?.()
    } catch (e) {
      // Sin este catch el fallo se veía igual que ayer con CEA: el spinner se
      // apaga, no baja ningún archivo y nadie se entera de nada.
      if (siEsVersionVieja(e, { avisar: (m) => toast(m, 'info') })) return
      toast(`No se pudo generar el documento: ${traducirError(e)}`, 'error')
      track('evaluacion_error', { instrumento, mensaje: String(e?.message ?? e).slice(0, 120) })
    } finally {
      setDescargando(false)
    }
  }

  const faltaAlgo = porQueNoSeDescarga(instrumento, { hayCriterios, hayTemas })

  return (
    <Modal open={open} onClose={onClose} title="📄 Materiales del PDC" size="xl">
      <p className="mb-3 text-xs text-slate-500">
        Documentos que salen de este plan. Ninguno cuesta créditos: descárgalos las veces que
        necesites.
      </p>

      {/* Selector agrupado por para qué sirve cada documento */}
      <div className="mb-4 space-y-3">
        {gruposDe(pdc.nivel).map((g) => (
          <div key={g.titulo}>
            <p className="mb-1.5 text-xs font-semibold text-slate-500">{g.titulo}</p>
            <div className="flex flex-wrap gap-2">
              {g.instrumentos.map((it) => (
                <button
                  key={it.key}
                  type="button"
                  onClick={() => setInstrumento(it.key)}
                  className={`rounded-xl border-2 px-3 py-2 text-left text-sm font-medium transition-colors ${
                    instrumento === it.key
                      ? 'border-primary bg-primary/5 text-primary'
                      : 'border-border bg-card text-slate-600 hover:border-primary/50'
                  }`}
                >
                  {it.etiqueta}
                  <span className="block text-[11px] font-normal opacity-70">{it.pie}</span>
                </button>
              ))}
            </div>
          </div>
        ))}
      </div>

      {instrumento === 'trimestral' && (
        <TrimestralVista
          areas={areas}
          hayCriterios={hayCriterios}
          formato={formato}
          setFormato={setFormato}
          escala={escala}
          esInicial={esInicial}
        />
      )}
      {instrumento === 'actividades' && (
        <ActividadesVista
          pdc={pdc}
          variante={variante}
          setVariante={setVariante}
          esInicial={esInicial}
        />
      )}
      {instrumento === 'dinamicas' && (
        <DinamicasVista
          pdc={pdc}
          areas={areas}
          areaElegida={areaDinamicas || areas[0]?.area}
          onArea={setAreaDinamicas}
        />
      )}
      {instrumento === 'autoevaluacion' && (
        <AutoevaluacionVista esInicial={esInicial} area={areas[0]?.area} />
      )}
      {instrumento === 'diagnostico' && <DiagnosticoVista pdc={pdc} />}

      <div className="mt-4 flex justify-end gap-2 border-t border-border pt-4">
        <Button variant="secondary" onClick={onClose}>
          Cerrar
        </Button>
        <Button loading={descargando} disabled={!!faltaAlgo} onClick={onDescargar}>
          ⬇️ Descargar {instrumento === 'dinamicas' ? 'PDF' : '.docx'}
        </Button>
      </div>
      {faltaAlgo ? (
        <p role="status" className="mt-2 text-right text-xs text-slate-500">
          {faltaAlgo}
        </p>
      ) : null}
    </Modal>
  )
}

function BandaPonderacion() {
  const cols = [...PONDERACION_2026, { etiqueta: 'Total', puntos: PUNTOS_TOTALES }]
  return (
    <div className="rounded-xl border border-border bg-card/60 p-3">
      <p className="mb-2 text-xs font-medium text-slate-600">
        Ponderación oficial 2026 (RM N° 0001/2026)
      </p>
      <div className="flex flex-wrap gap-2">
        {cols.map((c) => (
          <div
            key={c.etiqueta}
            className={`rounded-lg px-3 py-1.5 text-center ${
              c.etiqueta === 'Total' ? 'bg-primary text-white' : 'bg-surface'
            }`}
          >
            <p className="text-[11px] leading-tight opacity-90">{c.etiqueta}</p>
            <p className="text-sm font-semibold leading-tight">{c.puntos}</p>
          </div>
        ))}
      </div>
      <p className="mt-2 text-[11px] text-slate-500">
        Decidir se valora en la autoevaluación, complementaria al Ser.
      </p>
    </div>
  )
}

function NotaCualitativa() {
  return (
    <div className="rounded-xl border border-amber-300 bg-amber-50 p-3">
      <p className="text-sm font-medium text-amber-900">Evaluación cualitativa (Inicial)</p>
      <p className="mt-0.5 text-xs leading-snug text-amber-800">
        En Educación Inicial la evaluación es cualitativa, permanente y formativa (RM N° 0190/2024):
        se valora el proceso mediante observación, registro y producciones,{' '}
        <strong>sin ponderación numérica</strong>. La rúbrica/lista de cotejo de abajo usa una
        escala cualitativa.
      </p>
    </div>
  )
}

function TrimestralVista({ areas, hayCriterios, formato, setFormato, escala, esInicial }) {
  const Encabezado = esInicial ? NotaCualitativa : BandaPonderacion
  if (!hayCriterios) {
    return (
      <div className="space-y-4">
        <Encabezado />
        <p className="text-sm text-slate-600">
          Este PDC todavía no tiene criterios de evaluación, y la rúbrica sale de ellos. Pulsa
          «Armar mi plan» en el editor (o completa los criterios) y vuelve aquí. Mientras tanto, la
          autoevaluación y el diagnóstico ya se pueden descargar.
        </p>
      </div>
    )
  }
  return (
    <div className="space-y-4">
      <Encabezado />
      <div>
        <p className="mb-1.5 text-sm font-medium text-slate-700">Formato del instrumento</p>
        <div className="flex flex-wrap gap-2">
          {Object.entries(FORMATOS).map(([key, f]) => (
            <button
              key={key}
              type="button"
              onClick={() => setFormato(key)}
              className={`rounded-xl border-2 px-4 py-2 text-sm font-medium transition-colors ${
                formato === key
                  ? 'border-primary bg-primary/5 text-primary'
                  : 'border-border bg-card text-slate-600 hover:border-primary/50'
              }`}
            >
              {f.etiqueta}
            </button>
          ))}
        </div>
        <p className="mt-1.5 text-xs text-slate-500">
          Escala: {escala.join(' · ')}. Se deriva de los criterios del PDC.
        </p>
      </div>
      <div className="max-h-[45vh] overflow-y-auto rounded-xl border border-border">
        {areas.map((a, i) => {
          const ind = indicadoresDeArea(a)
          if (ind.length === 0) return null
          return (
            <div key={i}>
              {areas.length > 1 && (
                <p className="bg-card/60 px-3 py-1.5 text-sm font-semibold text-slate-700">
                  Área: {a.area}
                </p>
              )}
              <TablaIndicadores filas={ind} columnas={escala} />
            </div>
          )
        })}
      </div>
    </div>
  )
}

function ActividadesVista({ pdc, variante, setVariante, esInicial }) {
  const porArea = actividadesDePDC(pdc)
  if (porArea.length === 0) {
    return (
      <p className="text-sm text-slate-600">
        Este PDC todavía no tiene temas en sus semanas. Elige los contenidos en el editor y vuelve a
        intentarlo.
      </p>
    )
  }
  return (
    <div className="space-y-4">
      {esInicial ? (
        <p className="text-sm text-slate-600">
          <strong>10 a 15 situaciones por tema</strong>, elegidas según el campo y la edad. En
          Inicial la valoración es <strong>cualitativa</strong> (RM N° 0190/2024) y las niñas y
          niños todavía no escriben: por eso la segunda variante no es un cuadernillo sino tu{' '}
          <strong>guía de observación</strong>, con escala y espacio para registrar la evidencia.
        </p>
      ) : (
        <p className="text-sm text-slate-600">
          Batería de <strong>10 a 15 actividades por tema</strong> elegidas según el{' '}
          <strong>área</strong> y el <strong>año de escolaridad</strong>, con su puntaje según la RM
          0001/2026 (Ser 10 · Saber 45 · Hacer 40, y Decidir en la autoevaluación): cada tema suma
          100. Descárgala como guía tuya o como cuadernillo imprimible.
        </p>
      )}
      <div>
        <p className="mb-1.5 text-sm font-medium text-slate-700">Formato del documento</p>
        <div className="flex flex-wrap gap-2">
          {(esInicial ? VARIANTES_INICIAL : VARIANTES_ACTIVIDADES).map((v) => (
            <button
              key={v.key}
              type="button"
              onClick={() => setVariante(v.key)}
              className={`rounded-xl border-2 px-4 py-2 text-sm font-medium transition-colors ${
                variante === v.key
                  ? 'border-primary bg-primary/5 text-primary'
                  : 'border-border bg-card text-slate-600 hover:border-primary/50'
              }`}
            >
              {v.etiqueta}
            </button>
          ))}
        </div>
        <p className="mt-1.5 text-xs text-slate-500">
          {variante === 'estudiante'
            ? 'Numerado y con renglones para responder, sin etiquetas técnicas.'
            : 'Con la dimensión y el tipo de cada actividad, para planificar tu evaluación.'}
        </p>
      </div>
      <div className="max-h-[45vh] space-y-3 overflow-y-auto rounded-xl border border-border p-2">
        {porArea.map((a, i) => (
          <div key={i}>
            {(porArea.length > 1 || a.area) && (
              <p className="px-1 py-1 text-sm font-semibold text-slate-700">Área: {a.area}</p>
            )}
            {a.temas.map((t, j) => (
              <div key={j} className="mb-2">
                <p className="px-1 pb-1 text-xs font-semibold uppercase tracking-wide text-slate-500">
                  Tema: {t.tema} · {t.items.length} actividades
                </p>
                <table className="w-full text-[12px]">
                  <thead>
                    <tr className="bg-primary text-white">
                      <th className="w-8 px-2 py-1.5 text-left font-medium">N°</th>
                      <th className="w-20 px-2 py-1.5 text-left font-medium">Dimensión</th>
                      <th className="px-2 py-1.5 text-left font-medium">Actividad</th>
                    </tr>
                  </thead>
                  <tbody>
                    {t.items.map((it) => (
                      <tr key={it.n} className="border-t border-border align-top">
                        <td className="px-2 py-1.5 text-slate-500">{it.n}</td>
                        <td className="px-2 py-1.5 font-semibold text-slate-600">{it.dimension}</td>
                        <td className="px-2 py-1.5 text-slate-700">{it.enunciado}</td>
                      </tr>
                    ))}
                  </tbody>
                </table>
              </div>
            ))}
          </div>
        ))}
      </div>
    </div>
  )
}

function AutoevaluacionVista({ esInicial, area }) {
  const filas = indicadoresAutoevaluacion(area)
  return (
    <div className="space-y-3">
      <p className="text-sm text-slate-600">
        Ficha del estudiante sobre las dimensiones <strong>Ser</strong> y <strong>Decidir</strong>.
        {esInicial ? (
          <> Es una autoevaluación lúdica y cualitativa, sin puntaje (RM N° 0190/2024).</>
        ) : (
          <>
            {' '}
            Vale <strong>5 puntos</strong> y se toma <strong>una sola vez por trimestre</strong>, no
            en cada PDC. Desde el Cuaderno puedes imprimirla con el nombre de cada estudiante y
            cargar sus puntos.
          </>
        )}
      </p>
      <div className="max-h-[45vh] overflow-y-auto rounded-xl border border-border">
        <TablaIndicadores filas={filas} columnas={ESCALA_AUTOEVAL} colDimension="Dimensión" />
      </div>
    </div>
  )
}

function DiagnosticoVista({ pdc }) {
  const plan = planDiagnostico(pdc)
  return (
    <div className="space-y-3">
      <p className="text-sm text-slate-600">
        Plan de <strong>evaluación diagnóstica</strong> de inicio de gestión (sin nota): identifica
        saberes previos para ajustar la planificación.
      </p>
      <div className="grid gap-2 sm:grid-cols-2">
        <div className="rounded-xl border border-border bg-card/60 p-3">
          <p className="text-xs font-medium text-slate-600">Justificación</p>
          <p className="mt-0.5 text-xs leading-snug text-slate-500">{plan.justificacion}</p>
        </div>
        <div className="rounded-xl border border-border bg-card/60 p-3">
          <p className="text-xs font-medium text-slate-600">Objetivo</p>
          <p className="mt-0.5 text-xs leading-snug text-slate-500">{plan.objetivo}</p>
        </div>
      </div>
      <div className="max-h-[40vh] overflow-y-auto rounded-xl border border-border">
        <table className="w-full text-[12px]">
          <thead>
            <tr className="bg-primary text-white">
              <th className="px-2 py-1.5 text-left font-medium">Capacidades / cualidades</th>
              <th className="px-2 py-1.5 text-left font-medium">Campo y área</th>
              <th className="px-2 py-1.5 text-left font-medium">Instrumento</th>
            </tr>
          </thead>
          <tbody>
            {plan.filas.map((f, i) => (
              <tr key={i} className="border-t border-border align-top">
                <td className="px-2 py-1.5 text-slate-700">{f.capacidad}</td>
                <td className="px-2 py-1.5 text-slate-600">{f.area}</td>
                <td className="px-2 py-1.5 text-slate-600">{f.instrumento}</td>
              </tr>
            ))}
          </tbody>
        </table>
      </div>
    </div>
  )
}

/** Tabla genérica de indicadores con columnas de valoración vacías (para llenar). */
function TablaIndicadores({ filas, columnas, colDimension = 'Dimensión' }) {
  return (
    <table className="w-full text-[12px]">
      <thead>
        <tr className="bg-primary text-white">
          <th className="px-2 py-1.5 text-left font-medium">{colDimension}</th>
          <th className="px-2 py-1.5 text-left font-medium">Indicador</th>
          {columnas.map((c) => (
            <th key={c} className="px-2 py-1.5 font-medium">
              {c}
            </th>
          ))}
        </tr>
      </thead>
      <tbody>
        {filas.map((row, j) => (
          <tr key={j} className="border-t border-border align-top">
            <td className="px-2 py-1.5 font-semibold text-slate-600">{row.dimension}</td>
            <td className="px-2 py-1.5 text-slate-700">{row.texto}</td>
            {columnas.map((c) => (
              <td key={c} className="px-2 py-1.5 text-center text-slate-300">
                —
              </td>
            ))}
          </tr>
        ))}
      </tbody>
    </table>
  )
}

/**
 * Las hojas de trabajo de Primaria, antes de imprimirlas.
 *
 * La vista previa enseña las CONSIGNAS de verdad —las mismas que van al PDF—,
 * no un ejemplo: son lo que el maestro necesita para decidir si esa hoja le
 * sirve para su tema. Los dibujos no se pueden mostrar aquí porque se trazan
 * dentro del PDF, así que se dice cuántas hojas salen y con qué actividades.
 */
function DinamicasVista({ pdc, areas, areaElegida, onArea }) {
  const porArea = dinamicasDePDC(pdc, areas)
  if (porArea.length === 0) {
    return (
      <p className="text-sm text-slate-600">
        Este PDC todavía no tiene temas en sus semanas. Elige los contenidos en el editor y vuelve a
        intentarlo.
      </p>
    )
  }

  const actual = porArea.find((a) => a.area === areaElegida) ?? porArea[0]
  // Dos hojas por tema más la clave: el maestro imprime y paga las copias, así
  // que el número tiene que estar a la vista antes de descargar.
  const hojas = actual.temas.length * 2 + 1

  return (
    <div className="space-y-3">
      <p className="text-sm text-slate-600">
        Hojas de trabajo <strong>para el estudiante</strong>, en PDF, con los temas de este plan:
        unir con flechas, encerrar, marcar, colorear y ordenar. Los ejercicios salen del{' '}
        <strong>tema y del año</strong> —si el tema es de multiplicación, salen multiplicaciones—, y
        al final va una <strong>clave de respuestas</strong> que no se entrega al estudiante.
      </p>

      {porArea.length > 1 && (
        <div>
          <p className="mb-1.5 text-sm font-medium text-slate-700">Área</p>
          <div className="flex flex-wrap gap-2">
            {porArea.map((a) => (
              <button
                key={a.area}
                type="button"
                onClick={() => onArea(a.area)}
                className={`rounded-xl border-2 px-3 py-1.5 text-sm font-medium transition-colors ${
                  a.area === actual.area
                    ? 'border-primary bg-primary/5 text-primary'
                    : 'border-border bg-card text-slate-600 hover:border-primary/50'
                }`}
              >
                {a.area}
              </button>
            ))}
          </div>
          <p className="mt-1.5 text-xs text-slate-500">
            Un área por descarga: las cuatro juntas serían más de treinta hojas.
          </p>
        </div>
      )}

      <p className="text-xs text-slate-500">
        {actual.temas.length} {actual.temas.length === 1 ? 'tema' : 'temas'} · unas {hojas} hojas
        (dos por tema y la clave).
      </p>

      <div className="max-h-[45vh] space-y-3 overflow-y-auto rounded-xl border border-border p-2">
        {actual.temas.map(({ tema, dinamicas }, i) => (
          <div key={i}>
            <p className="px-1 pb-1 text-xs font-semibold uppercase tracking-wide text-slate-500">
              {tema}
            </p>
            <ol className="space-y-1">
              {dinamicas.map((d, j) => (
                <li key={j} className="flex gap-2 px-1 text-[12px]">
                  <span className="w-20 shrink-0 font-semibold text-primary">
                    {ROTULO_DINAMICA[d.tipo]}
                  </span>
                  <span className="text-slate-700">{d.consigna}</span>
                </li>
              ))}
            </ol>
          </div>
        ))}
      </div>
    </div>
  )
}

const ROTULO_DINAMICA = {
  unir: 'Une',
  encerrar: 'Encierra',
  marcar: 'Marca',
  colorear: 'Colorea',
  ordenar: 'Ordena',
}
