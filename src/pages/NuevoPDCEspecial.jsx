import { useEffect, useState } from 'react'
import { Link, useNavigate } from 'react-router-dom'
import { useAuth } from '../hooks/useAuth.js'
import { useRecarga } from '../hooks/recargaContext.js'
import { usePDC } from '../hooks/usePDC.js'
import { useToast } from '../components/ui/Toast.jsx'
import {
  AREAS_ATENCION,
  CURRICULOS_REFERENCIA,
  ESPECIALIDADES_TECNICA,
  GRADOS_DISCAPACIDAD_VISUAL,
  NIVEL_ESPECIAL,
  configAtencion,
  instrumentoPorDefecto,
  instrumentosDe,
  modulosDePrograma,
  periodosSemanaEspecial,
  resolverModalidad,
} from '../constants/especial.js'
import AnalisisTarea from '../components/AnalisisTarea.jsx'
import EditorPDCEspecial from '../components/EditorPDCEspecial.jsx'
import { areaEspecialVacia } from '../lib/pdcAreasVacias.js'
import EvaluacionEspecial from '../components/EvaluacionEspecial.jsx'
import { HABILIDADES_LINEA_BASE } from '../constants/evaluacionEspecial.js'
import { lineaBaseVacia, validarEvaluacionEspecial } from '../lib/evaluacionEspecial.js'
import { validarAnalisisTarea } from '../lib/analisisTarea.js'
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
import { useArribaAlCambiarPaso } from '../hooks/useArribaAlCambiarPaso.js'
import { identidadPDC, sigueSiendoElMismo, temasDePDC } from '../lib/identidadPDC.js'
import { traducirError } from '../lib/traducirError.js'
import { Buho } from '../components/buho/Buho.jsx'

const STORAGE_KEY = 'edumaestro:borrador-pdc-especial'

const DATOS_INICIALES = {
  nivel: NIVEL_ESPECIAL,
  area_atencion: AREAS_ATENCION[0],
  // Instrumento elegido dentro de la atención (las que ofrecen varios).
  instrumento: instrumentoPorDefecto(AREAS_ATENCION[0]),
  curriculos_referencia: '',
  programa: 'Independencia Personal',
  grado: '1°',
  trimestre: 1,
  num_pdc: 1,
  gestion: String(new Date().getFullYear()),
  num_estudiantes: '',
  semestre: 1,
  estudiante: '',
  fecha_nacimiento: '',
  diagnostico: '',
  turno: '',
  grado_visual: GRADOS_DISCAPACIDAD_VISUAL[0],
  modalidad: 'Individual',
  especialidad: '',
  horas_mensuales: '',
  departamento: '',
  distrito: '',
  unidad_educativa: '',
  director: '',
  maestro: '',
  areas_iniciales: [],
}

const PDC_INICIAL = {
  objetivoHolistico: '',
  objetivoTrimestre: '',
  areas: [],
  adaptaciones: adaptacionesVacias(),
  // Evaluación cualitativa de Modalidad Directa (sólo Discapacidad Intelectual;
  // ver `conEvaluacionCualitativa`). Se inicializa siempre para que el borrador
  // guardado no cambie de forma según el área elegida.
  lineaBase: lineaBaseVacia(HABILIDADES_LINEA_BASE),
  criteriosCualitativos: [],
  // Análisis de tarea por pasos: acompaña a la evaluación cualitativa y es
  // opcional (un PDC puede no desglosar ninguna rutina).
  analisisTarea: [],
}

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
 * PDC del ÁMBITO DE EDUCACIÓN ESPECIAL (modalidad directa en Centros de
 * Educación Especial). Cada área de atención define su INSTRUMENTO en
 * CONFIG_ATENCION (constants/especial.js): Discapacidad Intelectual → PDC
 * trimestral; Dificultades en el Aprendizaje → Plan Semestral Individual;
 * Discapacidad Visual → Plan Pedagógico Individual por Etapa. Guía 2026.
 */
export default function NuevoPDCEspecial() {
  const { user, profile, refreshProfile } = useAuth()
  const { savePDC } = usePDC()
  const { toast, confirmar } = useToast()
  const navigate = useNavigate()
  const { abrirRecarga } = useRecarga()

  // Borrador leído una vez como estado inicial (ver NuevoPDC.jsx): sin efecto
  // de restauración, sin parpadeo del formulario vacío.
  // Cómo va la hoja. Este documento nace vertical; el maestro puede
  // girarlo porque su dirección distrital se lo pida. Viaja en el payload,
  // así que del historial baja igual que se descargó.
  const [vistaPreviaAbierta, setVistaPreviaAbierta] = useState(false)
  const [orientacion, setOrientacion] = useState('vertical')
  const [borradorInicial] = useState(() => {
    const b = leerBorradorLocal(STORAGE_KEY)
    return b?.datos && b?.pdc ? b : null
  })

  const [paso, setPaso] = useState(1)
  useArribaAlCambiarPaso(paso)
  const [datos, setDatos] = useState(() =>
    borradorInicial ? { ...DATOS_INICIALES, ...borradorInicial.datos } : DATOS_INICIALES,
  )
  const [pdc, setPdc] = useState(() =>
    borradorInicial ? { ...PDC_INICIAL, ...borradorInicial.pdc } : PDC_INICIAL,
  )
  const [areaActiva, setAreaActiva] = useState(0)
  const [guardando, setGuardando] = useState(false)
  const [descargando, setDescargando] = useState(false)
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
    if (datos.areas_iniciales.length === 0 && pdc.areas.length === 0) return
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

  const cfg = configAtencion(datos.area_atencion, datos.instrumento)
  const instrumentos = instrumentosDe(datos.area_atencion)
  const esEtapas = cfg.instrumento === 'plan-pedagogico-etapas'
  const { individual, conAdaptaciones } = resolverModalidad(cfg, datos.modalidad)
  const esModular = cfg.instrumento === 'plan-modular-semestral'
  // La evaluación cualitativa (N.A.O./A.O.C.A./A.O.S.A.) es de Modalidad
  // Directa y la guía que la desarrolla es la de Discapacidad Intelectual.
  // No se aplica al plan por etapas de Visual ni al modular de Técnica, que
  // tienen instrumentos propios.
  const conEvaluacionCualitativa =
    datos.area_atencion === 'Discapacidad Intelectual' && !esEtapas && !esModular
  const programa = cfg.programas?.[datos.programa]
  // En la planificación modular las «áreas» son los MÓDULOS del semestre
  // elegido (1-2 en el primer semestre, 3-4 en el segundo).
  const areasDelPrograma = esModular
    ? modulosDePrograma(datos.programa, datos.semestre)
    : (cfg.areas ?? programa?.areas ?? [])
  const objetivoPeriodoOficial = cfg.objetivoPeriodo ?? programa?.objetivo ?? ''
  const periodoNum = Number(cfg.periodo === 'semestre' ? datos.semestre : datos.trimestre)

  const elegirAtencion = (a) => {
    const inst = instrumentoPorDefecto(a)
    const c = configAtencion(a, inst)
    const progs = c.programas ? Object.keys(c.programas) : []
    setDatos({
      ...datos,
      area_atencion: a,
      instrumento: inst,
      programa: progs.includes(datos.programa) ? datos.programa : (progs[0] ?? datos.programa),
      modalidad: c.modalidades?.includes(datos.modalidad) ? datos.modalidad : 'Individual',
      areas_iniciales: [],
    })
    setPdc({ ...PDC_INICIAL, adaptaciones: pdc.adaptaciones })
    setPdcGuardadoId(null)
  }

  // Al cambiar de instrumento cambian las áreas/columnas: se reinicia la
  // selección para no arrastrar áreas que no existen en el nuevo formato.
  const elegirInstrumento = (id) => {
    const c = configAtencion(datos.area_atencion, id)
    const progs = c.programas ? Object.keys(c.programas) : []
    setDatos({
      ...datos,
      instrumento: id,
      programa: progs.includes(datos.programa) ? datos.programa : (progs[0] ?? datos.programa),
      areas_iniciales: [],
    })
    setPdc({ ...PDC_INICIAL, adaptaciones: pdc.adaptaciones })
    setPdcGuardadoId(null)
  }

  const elegirPrograma = (p) => {
    const grados = cfg.programas?.[p]?.grados ?? []
    setDatos({
      ...datos,
      programa: p,
      grado: grados.includes(datos.grado) ? datos.grado : (grados[0] ?? datos.grado),
      areas_iniciales: [],
    })
    setPdc({ ...PDC_INICIAL, adaptaciones: pdc.adaptaciones })
    setPdcGuardadoId(null)
  }

  const toggleArea = (area) => {
    const ya = datos.areas_iniciales.includes(area)
    setDatos({
      ...datos,
      areas_iniciales: cfg.seleccionUnica
        ? ya
          ? []
          : [area]
        : ya
          ? datos.areas_iniciales.filter((a) => a !== area)
          : [...datos.areas_iniciales, area],
    })
  }

  const irAPaso2 = () => {
    if (datos.areas_iniciales.length === 0)
      return setError(
        cfg.seleccionUnica
          ? 'Elige el área de aprendizaje de este plan.'
          : 'Marca al menos un área curricular del nivel para este PDC.',
      )
    setError('')
    const conservar = pdc.areas.filter((a) => datos.areas_iniciales.includes(a.area))
    const nuevas = datos.areas_iniciales
      .filter((area) => !conservar.some((a) => a.area === area))
      .map((area) => areaEspecialVacia(area, cfg.instrumento))
    setPdc({ ...pdc, areas: [...conservar, ...nuevas] })
    setAreaActiva(0)
    setPaso(2)
    track('pdc_especial_paso2', { programa: datos.programa })
  }

  const limpiarBorrador = async () => {
    const ok = await confirmar({
      titulo: 'Descartar el PDC',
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

  const aFormatoEspecial = () => ({
    orientacion,
    ...datos,
    objetivoHolistico: pdc.objetivoHolistico?.trim() || cfg.objetivoAnual,
    objetivoTrimestre: pdc.objetivoTrimestre?.trim() || objetivoPeriodoOficial,
    areas: pdc.areas,
    adaptaciones: pdc.adaptaciones ?? adaptacionesVacias(),
    // Sólo viaja donde corresponde: el resto de instrumentos no lleva estos
    // campos y no deben aparecer vacíos en su documento.
    ...(conEvaluacionCualitativa
      ? {
          lineaBase: pdc.lineaBase ?? [],
          criteriosCualitativos: pdc.criteriosCualitativos ?? [],
          analisisTarea: pdc.analisisTarea ?? [],
        }
      : {}),
  })

  const construirPayloadGuardado = () => ({
    user_id: user.id,
    nivel: NIVEL_ESPECIAL,
    area: cfg.sufijoArea
      ? `${datos.area_atencion} · ${cfg.sufijoArea}`
      : `${datos.area_atencion} · ${datos.programa}`,
    grado: cfg.grado ?? datos.grado,
    trimestre: periodoNum,
    num_pdc: Number(datos.num_pdc),
    periodos_semana: periodosSemanaEspecial(cfg, datos),
    fecha_inicio: null,
    fecha_fin: null,
    distrito: datos.distrito,
    unidad_educativa: datos.unidad_educativa,
    director: datos.director,
    maestro: datos.maestro,
    objetivo_aprendizaje: pdc.objetivoTrimestre?.trim() || objetivoPeriodoOficial,
    semanas: null,
    criterios: null,
    adaptaciones: conAdaptaciones ? (pdc.adaptaciones ?? null) : null,
    texto_generado: '',
    origen: 'catalogo',
    // Payload completo del formato especial (Historial re-descarga con esto).
    pdc_areas: { especial: aFormatoEspecial() },
  })

  const guardarUnaVez = async () => {
    if (pdcGuardadoId) return pdcGuardadoId
    const saved = await savePDC(construirPayloadGuardado())
    track('pdc_especial_guardado', { programa: datos.programa })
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
    const vacia = pdc.areas.find((a) =>
      esEtapas ? !(a.etapas ?? []).some((e) => e.contenido?.trim()) : !a.contenidos?.trim(),
    )
    if (vacia) {
      const msg = esEtapas
        ? `Añade al menos una etapa con contenido en ${vacia.area}.`
        : `Faltan los contenidos del trimestre en ${vacia.area}.`
      setError(msg)
      toast(msg, 'error')
      setAreaActiva(pdc.areas.indexOf(vacia))
      return false
    }
    if (conEvaluacionCualitativa) {
      const obs = [
        ...validarEvaluacionEspecial({
          lineaBase: pdc.lineaBase ?? [],
          criterios: pdc.criteriosCualitativos ?? [],
        }),
        ...validarAnalisisTarea(pdc.analisisTarea ?? []),
      ]
      const err = obs.find((o) => o.tipo === 'error')
      if (err) {
        setError(err.mensaje)
        toast(err.mensaje, 'error')
        return false
      }
    }
    setError('')
    return true
  }

  // La previa dibuja el documento REAL: lo genera con la misma función que
  // la descarga, así lo que se ve no puede diferir de lo que se baja.
  const generarPrevia = async (d) => {
    const { generarDocxEspecialBlob } = await import('../lib/docxGeneratorEspecial.js')
    return generarDocxEspecialBlob(d)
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
      const { generarYDescargarDocxEspecial } = await import('../lib/docxGeneratorEspecial.js')
      await generarYDescargarDocxEspecial(aFormatoEspecial())
      track('docx_especial_descargado', { programa: datos.programa })
      toast('⬇️ Descargando tu PDC (también quedó guardado en tu historial)', 'info')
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
      toast('✅ PDC guardado en tu historial')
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

  return (
    <div className="chat-buho -mx-4 -mt-6 min-h-[calc(100vh-3rem)] px-4 pt-4 md:mx-0 md:mt-0 md:rounded-3xl md:px-6 max-w-4xl space-y-5">
      <div className="flex items-end justify-between gap-2">
        <Buho tamano={48} />
        <div className="burbuja-del-buho min-w-0 flex-1 px-4 py-2.5">
          <h1 className="buho-tinta text-lg font-extrabold leading-tight">
            Nuevo PDC · Educación Especial
          </h1>
          <p className="text-xs text-slate-500">{cfg.encabezado}</p>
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
              <strong>Ámbito de Educación Especial (modalidad directa):</strong> planificación para
              Centros de Educación Especial según la Guía Metodológica 2026, con el currículo
              específico del área de atención.{' '}
              <Link to="/nuevo-pdc" className="inline-block py-1.5 text-primary underline">
                ¿Buscabas el PDC regular?
              </Link>
            </div>

            <div>
              <p className="text-sm font-medium text-slate-700 mb-2">Área de atención</p>
              <Pills
                opciones={AREAS_ATENCION}
                valor={datos.area_atencion}
                onChange={elegirAtencion}
              />
              <p className="mt-1 text-xs text-slate-500">{cfg.nota}</p>
            </div>

            {instrumentos.length > 1 && (
              <div>
                <p className="text-sm font-medium text-slate-700 mb-2">
                  Instrumento de planificación
                </p>
                <div className="grid grid-cols-1 sm:grid-cols-2 gap-2">
                  {instrumentos.map((i) => {
                    const sel = datos.instrumento === i.id
                    return (
                      <button
                        key={i.id}
                        type="button"
                        aria-pressed={sel}
                        onClick={() => elegirInstrumento(i.id)}
                        className={`text-left rounded-xl border-2 p-2.5 text-sm font-medium transition-colors
                          ${sel ? 'border-primary bg-primary/10 text-primary' : 'border-border bg-card text-slate-700 hover:border-primary/50'}`}
                      >
                        <span className="inline-block w-4 mr-1.5">{sel ? '✓' : '○'}</span>
                        {i.nombre}
                        <span className="block pl-5 text-[11px] font-normal text-slate-400">
                          {i.descripcion}
                        </span>
                      </button>
                    )
                  })}
                </div>
              </div>
            )}

            {cfg.conCurriculosReferencia && (
              <div>
                <Input
                  label="Currículos de referencia"
                  value={datos.curriculos_referencia}
                  onChange={setDato('curriculos_referencia')}
                  placeholder={CURRICULOS_REFERENCIA[0]}
                  list="curriculos-referencia"
                />
                <datalist id="curriculos-referencia">
                  {CURRICULOS_REFERENCIA.map((c) => (
                    <option key={c} value={c} />
                  ))}
                </datalist>
                <p className="mt-1 text-xs text-slate-500">
                  De dónde se priorizan y adecúan los objetivos y contenidos del itinerario (puedes
                  combinar varios).
                </p>
              </div>
            )}

            {cfg.programas && (
              <div>
                <p className="text-sm font-medium text-slate-700 mb-2">
                  {cfg.etiquetaProgramas ?? 'Nivel del currículo específico'}
                </p>
                <Pills
                  opciones={Object.keys(cfg.programas)}
                  valor={datos.programa}
                  onChange={elegirPrograma}
                />
                {programa && (
                  <p className="mt-1 text-xs text-slate-500">
                    {programa.grados
                      ? `${datos.programa}: ${programa.edades} · ${programa.grados.length} ${programa.etiquetaGrado.toLowerCase()}s`
                      : programa.edades}
                  </p>
                )}
              </div>
            )}

            {programa?.grados && (
              <div className="grid grid-cols-[1fr_auto] gap-3 items-start">
                <div>
                  <p className="text-sm font-medium text-slate-700 mb-2">
                    {programa.etiquetaGrado ?? 'Año'} de escolaridad
                  </p>
                  <Pills
                    opciones={programa.grados}
                    valor={datos.grado}
                    onChange={(g) => setDatos({ ...datos, grado: g })}
                  />
                </div>
                {cfg.periodo === 'trimestre' && (
                  <div>
                    <p className="text-sm font-medium text-slate-700 mb-2">Trimestre</p>
                    <Pills
                      opciones={cfg.periodos}
                      valor={Number(datos.trimestre)}
                      onChange={(t) => setDatos({ ...datos, trimestre: t })}
                      render={(t) => `${t}°`}
                    />
                  </div>
                )}
              </div>
            )}

            {cfg.periodo === 'semestre' && (
              <div>
                <p className="text-sm font-medium text-slate-700 mb-2">Semestre</p>
                <Pills
                  opciones={cfg.periodos}
                  valor={Number(datos.semestre)}
                  onChange={(s) =>
                    // Al cambiar de semestre en la planificación modular cambian
                    // los módulos disponibles, así que se limpia la selección.
                    setDatos({
                      ...datos,
                      semestre: s,
                      ...(esModular ? { areas_iniciales: [] } : {}),
                    })
                  }
                  render={(s) => `${s}° semestre`}
                />
                {esModular && (
                  <p className="mt-1 text-xs text-slate-500">
                    Cada semestre son 500 horas divididas en 2 módulos de 250 horas.
                  </p>
                )}
              </div>
            )}

            {cfg.modalidades && (
              <div>
                <p className="text-sm font-medium text-slate-700 mb-2">Modalidad de atención</p>
                <Pills
                  opciones={cfg.modalidades}
                  valor={datos.modalidad}
                  onChange={(m) => setDatos({ ...datos, modalidad: m })}
                />
                <p className="mt-1 text-xs text-slate-500">
                  {individual
                    ? 'Plan individual: un estudiante (con sus datos y diagnóstico).'
                    : 'Plan grupal: varios estudiantes, con adaptaciones curriculares por estudiante.'}
                </p>
              </div>
            )}

            {individual && (
              <div className="grid grid-cols-1 sm:grid-cols-2 gap-3">
                <Input
                  label="Nombres y apellidos del estudiante"
                  value={datos.estudiante}
                  onChange={setDato('estudiante')}
                />
                <Input
                  label="Fecha de nacimiento / edad"
                  value={datos.fecha_nacimiento}
                  onChange={setDato('fecha_nacimiento')}
                  placeholder="12/05/2016 · 10 años"
                />
                <Input
                  label={esEtapas ? 'Diagnóstico educativo (resumen)' : 'Diagnóstico'}
                  value={datos.diagnostico}
                  onChange={setDato('diagnostico')}
                  placeholder={
                    esEtapas
                      ? 'Resumen del diagnóstico de inicio de gestión…'
                      : 'Dislexia / discalculia / dificultad general…'
                  }
                />
                {esEtapas ? (
                  <Input
                    label="Horas pedagógicas mensuales"
                    value={datos.horas_mensuales}
                    onChange={setDato('horas_mensuales')}
                    placeholder="16"
                  />
                ) : (
                  <Input
                    label="Turno y horario"
                    value={datos.turno}
                    onChange={setDato('turno')}
                    placeholder="Tarde · lun-mie-vie 14:30-16:00"
                  />
                )}
              </div>
            )}

            {programa?.conEspecialidad && (
              <div>
                <p className="text-sm font-medium text-slate-700 mb-2">
                  Especialidad técnica acreditada del Centro
                </p>
                <Input
                  label=""
                  value={datos.especialidad}
                  onChange={setDato('especialidad')}
                  placeholder="Repostería y panadería"
                  list="especialidades-tecnica"
                />
                <datalist id="especialidades-tecnica">
                  {ESPECIALIDADES_TECNICA.map((e) => (
                    <option key={e} value={e} />
                  ))}
                </datalist>
                <p className="mt-1 text-xs text-slate-500">
                  Escribe la especialidad que oferta tu Centro (la lista sugiere las más
                  frecuentes).
                </p>
              </div>
            )}

            {esEtapas && (
              <div>
                <p className="text-sm font-medium text-slate-700 mb-2">
                  Grado de discapacidad visual
                </p>
                <Pills
                  opciones={GRADOS_DISCAPACIDAD_VISUAL}
                  valor={datos.grado_visual}
                  onChange={(g) => setDatos({ ...datos, grado_visual: g })}
                />
                <p className="mt-1 text-xs text-slate-500">
                  Según el carnet del Instituto Boliviano de la Ceguera; la discapacidad visual
                  múltiple requiere confirmación certificada.
                </p>
              </div>
            )}

            <div>
              <div className="flex items-center justify-between mb-2">
                <p className="text-sm font-medium text-slate-700">
                  {cfg.seleccionUnica
                    ? 'Área de aprendizaje de este plan (elige una)'
                    : (cfg.etiquetaAreas ?? 'Áreas curriculares de este PDC')}
                </p>
                <div className="flex items-center gap-2">
                  <span className="text-xs text-slate-500">
                    {datos.areas_iniciales.length} seleccionada
                    {datos.areas_iniciales.length === 1 ? '' : 's'}
                  </span>
                  {!cfg.seleccionUnica && (
                    <button
                      type="button"
                      onClick={() => setDatos({ ...datos, areas_iniciales: [...areasDelPrograma] })}
                      className="rounded-full border border-border bg-card px-2.5 py-1 text-[11px] font-medium text-slate-500 hover:border-primary hover:text-primary"
                    >
                      Todas
                    </button>
                  )}
                </div>
              </div>
              <div className="grid grid-cols-1 sm:grid-cols-2 gap-2">
                {areasDelPrograma.map((a) => {
                  const sel = datos.areas_iniciales.includes(a)
                  const detalle = cfg.detalleAreas?.[a] ?? null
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
                      {detalle && (
                        <span className="block pl-5 text-[11px] font-normal text-slate-400">
                          {detalle}
                        </span>
                      )}
                    </button>
                  )
                })}
              </div>
              {cfg.instrumento === 'plan-semestral-individual' && (
                <p className="mt-1 text-xs text-slate-500">
                  Prioriza SOLO las áreas pertinentes al Plan de Atención Individual (PAI) del
                  estudiante — la Guía 2026 indica no abordar todas a la vez.
                </p>
              )}
              {esEtapas && (
                <p className="mt-1 text-xs text-slate-500">
                  El Plan Pedagógico Individual es por Área – Programa: un plan por área de
                  aprendizaje y por estudiante.
                </p>
              )}
              {esModular && (
                <p className="mt-1 text-xs text-slate-500">
                  La Guía 2026 pide presentar el Plan Semestral Modular y las DOS planificaciones
                  modulares del semestre: marca ambos módulos.
                </p>
              )}
              {cfg.instrumento === 'pdc-trimestral' &&
                datos.programa === 'Independencia Social' && (
                  <p className="mt-1 text-xs text-slate-500">
                    Las Actividades de la Vida Diaria son transversales en este nivel: se trabajan
                    dentro de cada área, no como área propia.
                  </p>
                )}
            </div>

            <div className="grid grid-cols-2 sm:grid-cols-4 gap-3">
              {!individual && (
                <Input
                  label="N° de estudiantes"
                  value={datos.num_estudiantes}
                  onChange={setDato('num_estudiantes')}
                  placeholder="8"
                />
              )}
              <Input label="Gestión" value={datos.gestion} onChange={setDato('gestion')} />
              <Input
                label="Departamento"
                value={datos.departamento}
                onChange={setDato('departamento')}
              />
              <Input label="Distrito" value={datos.distrito} onChange={setDato('distrito')} />
            </div>
            <div className="grid grid-cols-1 sm:grid-cols-3 gap-3">
              <Input
                label="Centro de Educación Especial"
                value={datos.unidad_educativa}
                onChange={setDato('unidad_educativa')}
              />
              <Input label="Director/a" value={datos.director} onChange={setDato('director')} />
              <Input label="Maestra/o" value={datos.maestro} onChange={setDato('maestro')} />
            </div>
          </Card>

          {error && <p className="text-sm text-danger">{error}</p>}
          <Button size="lg" className="w-full" onClick={irAPaso2}>
            Continuar al editor
          </Button>
        </div>
      )}

      {paso === 2 && (
        <div className="space-y-4">
          <EditorPDCEspecial
            datos={datos}
            pdc={pdc}
            onChange={setPdc}
            areaActiva={areaActiva}
            onAreaActiva={setAreaActiva}
          />

          {/* El análisis de tarea va antes: de él salen los criterios. */}
          {conEvaluacionCualitativa && (
            <>
              <AnalisisTarea pdc={pdc} onChange={setPdc} />
              <EvaluacionEspecial pdc={pdc} onChange={setPdc} />
            </>
          )}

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
        datos={vistaPreviaAbierta ? aFormatoEspecial() : null}
        generarBlob={generarPrevia}
        onConfirmar={() => {
          setVistaPreviaAbierta(false)
          onDescargar()
        }}
        orientacion={orientacion}
        onCambiarOrientacion={setOrientacion}
        titulo="Vista previa del PDC de Educación Especial"
      />
    </div>
  )
}
