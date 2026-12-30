import { useEffect, useId, useState } from 'react'
import { Link, useNavigate } from 'react-router-dom'
import { useAuth } from '../hooks/useAuth.js'
import { useRecarga } from '../hooks/recargaContext.js'
import { usePDC } from '../hooks/usePDC.js'
import { useToast } from '../components/ui/Toast.jsx'
import {
  ANIOS_MODULAR,
  BLOQUES_SUGERIDOS,
  CAMPOS,
  CAMPOS_MODULAR,
  ENCABEZADO_MODULAR,
  NIVEL_MODULAR,
  OBJETIVO_HOLISTICO_MODULAR,
  ROTES,
  SEMANAS_DEFAULT,
  SEMANAS_MAX,
  SEMANAS_MIN,
  trimestreModular,
} from '../constants/modular.js'
import { sinCatalogo } from '../constants/sep.js'
import AreasSinCatalogo from '../components/AreasSinCatalogo.jsx'
import EditorPDCModular from '../components/EditorPDCModular.jsx'
import { areaModularVacia } from '../lib/pdcAreasVacias.js'
import { adaptacionesVacias } from '../lib/adaptacionesVacias.js'
import StepIndicator from '../components/StepIndicator.jsx'
import AvisoActivar from '../components/AvisoActivar.jsx'
import Card from '../components/ui/Card.jsx'
import VistaPreviaDocx from '../components/VistaPreviaDocx.jsx'
import SelectorOrientacion from '../components/SelectorOrientacion.jsx'
import Button from '../components/ui/Button.jsx'
import Input from '../components/ui/Input.jsx'
import Icono from '../components/ui/Icono.jsx'
import { costoCreditosPDC, creditosDe, esIlimitado, puedeGenerar } from '../lib/planes.js'
import { track } from '../lib/analytics.js'
import { leerBorradorLocal } from '../lib/borradorLocal.js'
import { fetchPerfilSalida } from '../lib/catalogoQueries.js'
import { useArribaAlCambiarPaso } from '../hooks/useArribaAlCambiarPaso.js'
import { identidadPDC, sigueSiendoElMismo, temasDePDC } from '../lib/identidadPDC.js'
import { traducirError } from '../lib/traducirError.js'
import { Buho } from '../components/buho/Buho.jsx'

const STORAGE_KEY = 'edumaestro:borrador-pdc-modular'

const DATOS_INICIALES = {
  nivel: NIVEL_MODULAR,
  campo: '',
  areas_iniciales: [],
  anios: [],
  rote: 1,
  num_pdc: 1,
  semanas_count: SEMANAS_DEFAULT,
  fecha_inicio: '',
  fecha_fin: '',
  distrito: '',
  zona_intervencion: '',
  unidad_educativa: '',
  maestro: '',
}

const PDC_INICIAL = { objetivoHolistico: '', areas: [], adaptaciones: adaptacionesVacias() }

function Pills({ opciones, valor, onChange, render = (o) => o }) {
  return (
    <div className="flex flex-wrap gap-2">
      {opciones.map((o) => (
        <button
          key={o}
          type="button"
          aria-pressed={valor === o}
          onClick={() => onChange(o)}
          className={`rounded-full px-4 py-2 text-sm font-medium border transition-colors
            ${valor === o ? 'bg-primary text-white border-primary' : 'bg-card text-slate-600 border-border hover:border-primary/50'}`}
        >
          {render(o)}
        </button>
      ))}
    </div>
  )
}

/**
 * PDC de la MODALIDAD DE ATENCIÓN MODULAR MULTIGRADO (Secundaria).
 * Un maestro por CAMPO de saberes atiende varios años de escolaridad a la vez
 * y rota entre comunidades por bimestres (4 "rotes" por gestión). El catálogo
 * de contenidos se reúsa desde Secundaria; se planifica por campo y se califica
 * por área (Módulos 1-4 del Diplomado 2017 · lineamientos 2026).
 */
export default function NuevoPDCModular() {
  const { user, profile, refreshProfile } = useAuth()
  const { savePDC } = usePDC()
  const { toast, confirmar } = useToast()
  const navigate = useNavigate()
  const { abrirRecarga } = useRecarga()
  const idBase = useId()

  // Cómo va la hoja. Este documento nace horizontal; el maestro puede
  // girarlo porque su dirección distrital se lo pida. Viaja en el payload,
  // así que del historial baja igual que se descargó.
  const [vistaPreviaAbierta, setVistaPreviaAbierta] = useState(false)
  const [orientacion, setOrientacion] = useState('horizontal')
  const [paso, setPaso] = useState(1)
  useArribaAlCambiarPaso(paso)
  // Borrador leído una vez como estado inicial (ver NuevoPDC.jsx): sin efecto
  // de restauración, sin parpadeo del formulario vacío.
  const [borradorInicial] = useState(() => {
    const b = leerBorradorLocal(STORAGE_KEY)
    return b?.datos && b?.pdc ? b : null
  })

  const [datos, setDatos] = useState(() =>
    borradorInicial ? { ...DATOS_INICIALES, ...borradorInicial.datos } : DATOS_INICIALES,
  )
  const [pdc, setPdc] = useState(() =>
    borradorInicial ? { ...PDC_INICIAL, ...borradorInicial.pdc } : PDC_INICIAL,
  )
  const [areaActiva, setAreaActiva] = useState(0)
  const [guardando, setGuardando] = useState(false)
  const [descargando, setDescargando] = useState(false)
  const [entrandoEditor, setEntrandoEditor] = useState(false)
  const [error, setError] = useState('')
  const [borradorRestaurado, setBorradorRestaurado] = useState(!!borradorInicial)
  const [idGuardado, setPdcGuardadoId] = useState(borradorInicial?.pdcGuardadoId ?? null)
  // Si tras descargar cambia el curso, el N° o las materias, ya es OTRO PDC:
  // se guarda aparte y cobra, en vez de quedarse con el anterior. Ver identidadPDC.js.
  const [identidadGuardada, setIdentidadGuardada] = useState(() =>
    borradorInicial?.pdcGuardadoId
      ? (borradorInicial.identidadGuardada ?? identidadPDC(borradorInicial.datos))
      : null,
  )
  // Con los temas: cambiar la mayoría ya es otro plan (lib/identidadPDC.js).
  const identidadActual = identidadPDC(datos, undefined, temasDePDC(pdc))
  const pdcGuardadoId =
    idGuardado && sigueSiendoElMismo(identidadGuardada, identidadActual) ? idGuardado : null

  useEffect(() => {
    if (!datos.campo) return
    const t = setTimeout(() => {
      localStorage.setItem(
        STORAGE_KEY,
        JSON.stringify({
          datos,
          pdc,
          pdcGuardadoId: idGuardado,
          identidadGuardada,
          ts: Date.now(),
        }),
      )
    }, 1000)
    return () => clearTimeout(t)
  }, [datos, pdc, idGuardado, identidadGuardada])

  // Prellenar desde el perfil (solo campos vacíos), ajustado durante el render
  // en vez de en un efecto (ver NuevoPDC.jsx).
  const [prevProfile, setPrevProfile] = useState(null)
  if (profile && profile !== prevProfile) {
    setPrevProfile(profile)
    setDatos((prev) => ({
      ...prev,
      distrito: prev.distrito || profile.distrito || '',
      unidad_educativa: prev.unidad_educativa || profile.unidad_educativa || '',
      maestro: prev.maestro || profile.nombre_completo || '',
    }))
  }

  const setDato = (campo) => (e) => setDatos({ ...datos, [campo]: e.target.value })
  const areasDelCampo = CAMPOS_MODULAR[datos.campo] ?? []

  const elegirCampo = (campo) => {
    // Al cambiar de campo se reinician las áreas (pertenecen al campo).
    setDatos({ ...datos, campo, areas_iniciales: [] })
    setPdc({ ...PDC_INICIAL, adaptaciones: pdc.adaptaciones })
    setPdcGuardadoId(null)
  }

  const toggleArea = (area) => {
    const ya = datos.areas_iniciales.includes(area)
    setDatos({
      ...datos,
      areas_iniciales: ya
        ? datos.areas_iniciales.filter((a) => a !== area)
        : [...datos.areas_iniciales, area],
    })
  }

  const toggleAnio = (anio) => {
    const ya = datos.anios.includes(anio)
    const anios = ya ? datos.anios.filter((a) => a !== anio) : [...datos.anios, anio]
    anios.sort()
    setDatos({ ...datos, anios })
  }

  const irAPaso2 = async () => {
    if (!datos.campo) return setError('Elige el campo de saberes y conocimientos.')
    if (datos.areas_iniciales.length === 0)
      return setError('Marca al menos un área del campo para este rote.')
    if (datos.anios.length < 2)
      return setError('El aula multigrado une al menos 2 años de escolaridad.')
    setError('')
    setEntrandoEditor(true)
    const semanasCount = Number(datos.semanas_count) || SEMANAS_DEFAULT
    // Sincronizar áreas del editor preservando el trabajo previo; realinear
    // años/semanas de cada área si cambiaron en el paso 1.
    const realinear = (a) => ({
      ...a,
      porAnio: Object.fromEntries(
        datos.anios.map((anio) => [
          anio,
          {
            objetivo: a.porAnio?.[anio]?.objetivo ?? '',
            contenidos: Array.from(
              { length: semanasCount },
              (_, i) => a.porAnio?.[anio]?.contenidos?.[i] ?? '',
            ),
            saber: a.porAnio?.[anio]?.saber ?? '',
            hacer: a.porAnio?.[anio]?.hacer ?? '',
          },
        ]),
      ),
      semanas: Array.from({ length: semanasCount }, (_, i) => ({
        inicio: a.semanas?.[i]?.inicio ?? '',
        porAnio: Object.fromEntries(
          datos.anios.map((anio) => [anio, a.semanas?.[i]?.porAnio?.[anio] ?? '']),
        ),
        recursos: a.semanas?.[i]?.recursos ?? '',
        periodos: a.semanas?.[i]?.periodos ?? 2,
      })),
    })
    const conservar = pdc.areas.filter((a) => datos.areas_iniciales.includes(a.area)).map(realinear)
    const nuevosNombres = datos.areas_iniciales.filter(
      (area) => !conservar.some((a) => a.area === area),
    )
    // Pre-cargar el perfil de salida del catálogo (las áreas modulares son de
    // Secundaria). Editable; best-effort si el catálogo no lo tiene.
    const nuevas = await Promise.all(
      nuevosNombres.map(async (area) => {
        const base = areaModularVacia(area, datos.anios, semanasCount)
        try {
          const p = await fetchPerfilSalida({ nivel: 'Secundaria', area })
          if (p) base.perfilSalida = p
        } catch {
          // sin perfil por defecto: el maestro lo escribe
        }
        return base
      }),
    )
    setPdc({ ...pdc, areas: [...conservar, ...nuevas] })
    setAreaActiva(0)
    setEntrandoEditor(false)
    setPaso(2)
    track('pdc_modular_paso2', { campo: datos.campo })
  }

  const limpiarBorrador = async () => {
    const ok = await confirmar({
      titulo: 'Descartar el PDC modular',
      mensaje: '¿Descartar el PDC actual y empezar uno nuevo? Esta acción no se puede deshacer.',
      textoConfirmar: 'Descartar',
      peligro: true,
    })
    if (!ok) return
    localStorage.removeItem(STORAGE_KEY)
    setDatos(DATOS_INICIALES)
    setPdc(PDC_INICIAL)
    setAreaActiva(0)
    setPdcGuardadoId(null)
    setPaso(1)
    setBorradorRestaurado(false)
  }

  // Payload completo del documento modular (docx + guardado).
  const aFormatoModular = () => ({
    orientacion,
    ...datos,
    areasNombres: datos.areas_iniciales,
    objetivoHolistico: pdc.objetivoHolistico?.trim() || OBJETIVO_HOLISTICO_MODULAR,
    areas: pdc.areas,
    adaptaciones: pdc.adaptaciones ?? adaptacionesVacias(),
  })

  const construirPayloadGuardado = () => {
    const primera = pdc.areas[0]
    const primerAnio = datos.anios[0]
    return {
      user_id: user.id,
      nivel: NIVEL_MODULAR,
      area: datos.campo,
      grado: datos.anios.join(', '),
      trimestre: trimestreModular(datos),
      num_pdc: Number(datos.num_pdc),
      periodos_semana: 2,
      fecha_inicio: datos.fecha_inicio || null,
      fecha_fin: datos.fecha_fin || null,
      distrito: datos.distrito,
      unidad_educativa: datos.unidad_educativa,
      director: '',
      maestro: datos.maestro,
      objetivo_aprendizaje: primera?.porAnio?.[primerAnio]?.objetivo ?? '',
      semanas: null,
      criterios: null,
      adaptaciones: pdc.adaptaciones ?? null,
      texto_generado: '',
      origen: 'catalogo',
      // Payload modular completo: Historial lo usa para re-descargar el docx.
      pdc_areas: { modular: aFormatoModular() },
    }
  }

  const guardarUnaVez = async () => {
    if (pdcGuardadoId) return pdcGuardadoId
    const saved = await savePDC(construirPayloadGuardado())
    track('pdc_modular_guardado', { campo: datos.campo })
    setPdcGuardadoId(saved.id)
    setIdentidadGuardada(identidadActual)
    await refreshProfile()
    return saved.id
  }

  const manejarLimite = async (e) => {
    const msg = String(e?.message)
    if (
      !(
        msg.includes('sin_creditos') ||
        msg.includes('cuenta_no_activada') ||
        msg.includes('limite_free')
      )
    )
      return false
    await refreshProfile()
    toast('Te quedaste sin créditos. Recarga con QR para continuar.', 'error')
    abrirRecarga('sin-creditos')
    return true
  }

  const validar = () => {
    const vacia = pdc.areas.find(
      (a) => !datos.anios.some((anio) => a.porAnio?.[anio]?.objetivo?.trim()),
    )
    if (vacia) {
      const msg = `Falta el objetivo de aprendizaje en ${vacia.area} (al menos un año).`
      setError(msg)
      toast(msg, 'error')
      setAreaActiva(pdc.areas.indexOf(vacia))
      return false
    }
    setError('')
    return true
  }

  // La previa dibuja el documento REAL: lo genera con la misma función que
  // la descarga, así lo que se ve no puede diferir de lo que se baja.
  const generarPrevia = async (d) => {
    const { generarDocxModularBlob } = await import('../lib/docxGeneratorModular.js')
    return generarDocxModularBlob(d)
  }

  const onDescargar = async () => {
    if (profile && !puedeGenerar(profile, costoCreditos) && !pdcGuardadoId) {
      track('descarga_bloqueada', { motivo: 'sin_creditos', accion: 'descargar' })
      abrirRecarga('bloqueo-sin-creditos')
      return
    }
    if (!validar()) return
    setDescargando(true)
    try {
      await guardarUnaVez()
      const { generarYDescargarDocxModular } = await import('../lib/docxGeneratorModular.js')
      await generarYDescargarDocxModular(aFormatoModular())
      track('docx_modular_descargado', { campo: datos.campo })
      toast('⬇️ Descargando tu PDC modular (también quedó guardado en tu historial)', 'info')
    } catch (e) {
      if (!(await manejarLimite(e))) setError(`No se pudo descargar: ${traducirError(e)}`)
    } finally {
      setDescargando(false)
    }
  }

  const onGuardar = async () => {
    if (profile && !puedeGenerar(profile, costoCreditos) && !pdcGuardadoId) {
      track('descarga_bloqueada', { motivo: 'sin_creditos', accion: 'guardar' })
      abrirRecarga('bloqueo-sin-creditos')
      return
    }
    if (!validar()) return
    setGuardando(true)
    setError('')
    try {
      await guardarUnaVez()
      localStorage.removeItem(STORAGE_KEY)
      toast('✅ PDC modular guardado en tu historial')
      navigate('/historial')
    } catch (e) {
      if (!(await manejarLimite(e))) setError(`No se pudo guardar: ${traducirError(e)}`)
    } finally {
      setGuardando(false)
    }
  }

  // Cuesta según cuántas materias lleve el plan; el trigger
  // `limitar_pdc_free` cobra exactamente este mismo costo.
  const materiasEnPlan = pdc.areas?.length || (datos.areas_iniciales ?? []).length || 1
  const costoCreditos = costoCreditosPDC(materiasEnPlan)
  const generarOk = puedeGenerar(profile, costoCreditos)
  const ilimitado = esIlimitado(profile)
  const rote = ROTES.find((r) => r.n === Number(datos.rote))

  return (
    <div className="chat-buho -mx-4 -mt-6 min-h-[calc(100vh-3rem)] px-4 pt-4 md:mx-0 md:mt-0 md:rounded-3xl md:px-6 max-w-4xl space-y-5">
      <div className="flex items-end justify-between gap-2">
        <Buho tamano={48} />
        <div className="burbuja-del-buho min-w-0 flex-1 px-4 py-2.5">
          <h1 className="buho-tinta text-lg font-extrabold leading-tight">
            Nuevo PDC · Modular Multigrado
          </h1>
          <p className="text-xs text-slate-500">{ENCABEZADO_MODULAR}</p>
        </div>
        {borradorRestaurado && (
          <button
            type="button"
            onClick={limpiarBorrador}
            className="shrink-0 text-xs text-slate-500 hover:text-danger underline"
          >
            Descartar borrador
          </button>
        )}
      </div>

      {profile && !generarOk && <AvisoActivar variant="banner" />}

      <StepIndicator paso={paso} />

      {paso === 1 && (
        <div className="space-y-4">
          {borradorRestaurado && (
            <div className="rounded-xl bg-amber-50 border border-amber-200 p-3 text-sm text-amber-800">
              💾 Restauramos tu borrador anterior. Continúa donde lo dejaste.
            </div>
          )}

          <Card className="p-5 space-y-4">
            <div className="rounded-xl bg-primary/5 border border-primary/20 p-3 text-xs text-slate-600 leading-relaxed">
              <strong>Modalidad de Atención Modular Multigrado:</strong> un maestro por campo de
              saberes atiende varios años de escolaridad a la vez, rotando entre comunidades por
              bimestres (4 rotes por gestión).{' '}
              <Link to="/nuevo-pdc" className="inline-block py-1.5 text-primary underline">
                ¿Buscabas el PDC regular?
              </Link>
            </div>

            <div>
              <p className="text-sm font-medium text-slate-700 mb-2">
                Campo de saberes y conocimientos
              </p>
              <div className="grid grid-cols-1 sm:grid-cols-2 gap-2">
                {CAMPOS.map((c) => {
                  const sel = datos.campo === c
                  return (
                    <button
                      key={c}
                      type="button"
                      onClick={() => elegirCampo(c)}
                      className={`text-left rounded-xl border-2 p-2.5 text-sm font-medium transition-colors
                        ${sel ? 'border-primary bg-primary/10 text-primary' : 'border-border bg-card text-slate-700 hover:border-primary/50'}`}
                    >
                      <span className="block">{c}</span>
                      <span className="block text-[11px] font-normal text-slate-400">
                        {CAMPOS_MODULAR[c].join(' · ')}
                      </span>
                    </button>
                  )
                })}
              </div>
            </div>

            {datos.campo && (
              <div>
                <div className="flex items-center justify-between mb-2">
                  <p className="text-sm font-medium text-slate-700">
                    Áreas del campo que desarrollarás en este rote
                  </p>
                  <span className="text-xs text-slate-500">
                    {datos.areas_iniciales.length} seleccionada
                    {datos.areas_iniciales.length === 1 ? '' : 's'}
                  </span>
                </div>
                <div className="grid grid-cols-1 sm:grid-cols-2 gap-2">
                  {areasDelCampo
                    .filter((a) => !sinCatalogo(a))
                    .map((a) => {
                      const sel = datos.areas_iniciales.includes(a)
                      return (
                        <button
                          key={a}
                          type="button"
                          onClick={() => toggleArea(a)}
                          className={`text-left rounded-xl border-2 p-2.5 text-sm font-medium transition-colors
                          ${sel ? 'border-primary bg-primary/10 text-primary' : 'border-border bg-card text-slate-700 hover:border-primary/50'}`}
                        >
                          <span className="inline-block w-4 mr-1.5">{sel ? '✓' : '○'}</span>
                          {a}
                        </button>
                      )
                    })}
                </div>
                <AreasSinCatalogo
                  disponibles={areasDelCampo}
                  elegidas={datos.areas_iniciales}
                  onToggle={toggleArea}
                />
              </div>
            )}

            <div>
              <div className="flex items-center justify-between mb-2">
                <p className="text-sm font-medium text-slate-700">Años de escolaridad del aula</p>
                <div className="flex gap-1.5">
                  {BLOQUES_SUGERIDOS.map((b) => (
                    <button
                      key={b.etiqueta}
                      type="button"
                      onClick={() => setDatos({ ...datos, anios: [...b.anios] })}
                      className="rounded-full border border-border bg-card px-2.5 py-1 text-[11px] font-medium text-slate-500 hover:border-primary hover:text-primary"
                    >
                      {b.etiqueta}
                    </button>
                  ))}
                </div>
              </div>
              <div className="flex flex-wrap gap-2">
                {ANIOS_MODULAR.map((a) => {
                  const sel = datos.anios.includes(a)
                  return (
                    <button
                      key={a}
                      type="button"
                      aria-pressed={sel}
                      onClick={() => toggleAnio(a)}
                      className={`rounded-full px-4 py-2 text-sm font-medium border transition-colors
                        ${sel ? 'bg-primary text-white border-primary' : 'bg-card text-slate-600 border-border hover:border-primary/50'}`}
                    >
                      {a}
                    </button>
                  )
                })}
              </div>
              <p className="mt-1 text-xs text-slate-500">
                Marca los años que atiendes en el aula multigrado (según la matrícula real de la
                comunidad; p. ej. 1°, 2°, 4°, 5° y 6°).
              </p>
            </div>

            <div>
              <p className="text-sm font-medium text-slate-700 mb-2">Rote (bimestre)</p>
              <Pills
                opciones={ROTES.map((r) => r.n)}
                valor={Number(datos.rote)}
                onChange={(n) => setDatos({ ...datos, rote: n })}
                render={(n) => {
                  const r = ROTES.find((x) => x.n === n)
                  return `${r.nombre} · ${r.meses}`
                }}
              />
              {rote && (
                <p className="mt-1 text-xs text-slate-500">
                  Los temas del catálogo se sugieren del {trimestreModular(datos)}° trimestre (según
                  las fechas del rote).
                </p>
              )}
            </div>

            <div className="grid grid-cols-2 sm:grid-cols-4 gap-3">
              <Input
                label="Fecha inicio (Del)"
                name="fecha_inicio"
                type="date"
                value={datos.fecha_inicio}
                onChange={setDato('fecha_inicio')}
              />
              <Input
                label="Fecha fin (Al)"
                name="fecha_fin"
                type="date"
                value={datos.fecha_fin}
                onChange={setDato('fecha_fin')}
              />
              <div>
                <label
                  htmlFor={`${idBase}-semanas`}
                  className="mb-1 block text-sm font-medium text-slate-700"
                >
                  Semanas del rote
                </label>
                <select
                  id={`${idBase}-semanas`}
                  value={datos.semanas_count}
                  onChange={(e) => setDatos({ ...datos, semanas_count: Number(e.target.value) })}
                  className="w-full rounded-xl border border-border bg-surface p-2.5 text-sm text-slate-800 focus:border-primary focus:outline-none focus:ring-1 focus:ring-primary"
                >
                  {Array.from(
                    { length: SEMANAS_MAX - SEMANAS_MIN + 1 },
                    (_, i) => SEMANAS_MIN + i,
                  ).map((n) => (
                    <option key={n} value={n}>
                      {n} semanas
                    </option>
                  ))}
                </select>
              </div>
              <div>
                <label
                  htmlFor={`${idBase}-num-pdc`}
                  className="mb-1 block text-sm font-medium text-slate-700"
                >
                  N° de PDC
                </label>
                <select
                  id={`${idBase}-num-pdc`}
                  value={datos.num_pdc}
                  onChange={(e) => setDatos({ ...datos, num_pdc: Number(e.target.value) })}
                  className="w-full rounded-xl border border-border bg-surface p-2.5 text-sm text-slate-800 focus:border-primary focus:outline-none focus:ring-1 focus:ring-primary"
                >
                  {[1, 2].map((n) => (
                    <option key={n} value={n}>
                      PDC {n} del rote
                    </option>
                  ))}
                </select>
              </div>
            </div>

            <div>
              <label
                htmlFor={`${idBase}-zona`}
                className="mb-1 block text-sm font-medium text-slate-700"
              >
                Zona de intervención (comunidades de la ruta)
              </label>
              <textarea
                id={`${idBase}-zona`}
                value={datos.zona_intervencion}
                onChange={setDato('zona_intervencion')}
                rows={2}
                placeholder={'1. Palacios\n2. Mapajo\n3. Buena Vista'}
                className="w-full resize-y rounded-xl border border-border bg-surface p-2.5 text-sm text-slate-800 placeholder:text-slate-400 focus:border-primary focus:outline-none focus:ring-1 focus:ring-primary"
              />
            </div>

            <div className="grid grid-cols-1 sm:grid-cols-3 gap-3">
              <Input
                label="Distrito educativo"
                value={datos.distrito}
                onChange={setDato('distrito')}
              />
              <Input
                label="Unidad educativa"
                value={datos.unidad_educativa}
                onChange={setDato('unidad_educativa')}
              />
              <Input label="Maestra/o" value={datos.maestro} onChange={setDato('maestro')} />
            </div>
          </Card>

          {error && <p className="text-sm text-danger">{error}</p>}
          <Button size="lg" className="w-full" onClick={irAPaso2} loading={entrandoEditor}>
            Continuar al editor
          </Button>
        </div>
      )}

      {paso === 2 && (
        <div className="space-y-4">
          <EditorPDCModular
            datos={datos}
            pdc={pdc}
            onChange={setPdc}
            areaActiva={areaActiva}
            onAreaActiva={setAreaActiva}
          />

          {error && <p className="text-sm text-danger px-1">{error}</p>}

          <div className="sticky bottom-16 md:bottom-4 z-10 rounded-2xl bg-card border border-border shadow-lg p-3 flex flex-wrap gap-2">
            {profile && !ilimitado && (
              <p className="w-full text-center text-[11px] text-slate-500">
                {pdcGuardadoId
                  ? 'Este PDC ya está guardado: re-descargarlo no gasta créditos.'
                  : `Guardar o descargar este PDC usa ⚡${costoCreditos} ${
                      costoCreditos === 1 ? 'crédito' : 'créditos'
                    } (${materiasEnPlan} ${
                      materiasEnPlan === 1 ? 'materia' : 'materias'
                    }) · tienes ${creditosDe(profile)}`}
              </p>
            )}
            {/* Sin vista previa en este nivel, así que la elección se ofrece
                junto a la descarga, que es donde el maestro decide. */}
            <SelectorOrientacion valor={orientacion} onCambiar={setOrientacion} />
            <Button
              variant="secondary"
              className="flex-1 sm:flex-none"
              onClick={() => setVistaPreviaAbierta(true)}
            >
              <Icono nombre="ojo" /> Vista previa
            </Button>
            <Button variant="secondary" onClick={() => setPaso(1)}>
              ← Datos básicos
            </Button>
            <Button
              variant="secondary"
              className="flex-1 sm:flex-none"
              loading={descargando}
              onClick={onDescargar}
            >
              <Icono nombre="descargar" /> Descargar .docx
            </Button>
            <Button className="flex-1 sm:flex-none" loading={guardando} onClick={onGuardar}>
              <Icono nombre="guardar" /> Guardar en historial
            </Button>
          </div>
        </div>
      )}
      <VistaPreviaDocx
        open={vistaPreviaAbierta}
        onClose={() => setVistaPreviaAbierta(false)}
        datos={vistaPreviaAbierta ? aFormatoModular() : null}
        generarBlob={generarPrevia}
        onConfirmar={() => {
          setVistaPreviaAbierta(false)
          onDescargar()
        }}
        orientacion={orientacion}
        onCambiarOrientacion={setOrientacion}
        titulo="Vista previa de la planificación modular"
      />
    </div>
  )
}
