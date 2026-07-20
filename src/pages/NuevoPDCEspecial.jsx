import { useEffect, useState } from 'react'
import { Link, useNavigate } from 'react-router-dom'
import { useAuth } from '../hooks/useAuth.js'
import { usePDC } from '../hooks/usePDC.js'
import { useToast } from '../components/ui/Toast.jsx'
import {
  AREAS_ATENCION,
  AREAS_DIFICULTADES,
  DETALLE_AREAS_DIFICULTADES,
  ENCABEZADO_DIFICULTADES,
  GRADO_DIFICULTADES,
  OBJETIVO_DIFICULTADES,
  SEMESTRES,
  ENCABEZADO_ESPECIAL,
  NIVEL_ESPECIAL,
  OBJETIVO_HOLISTICO_ESPECIAL,
  PROGRAMAS,
  PROGRAMAS_ESPECIAL,
  TRIMESTRES_ESPECIAL,
} from '../constants/especial.js'
import EditorPDCEspecial, { areaEspecialVacia } from '../components/EditorPDCEspecial.jsx'
import { adaptacionesVacias } from '../components/AdaptacionesCurriculares.jsx'
import StepIndicator from '../components/StepIndicator.jsx'
import AvisoActivar from '../components/AvisoActivar.jsx'
import Card from '../components/ui/Card.jsx'
import Button from '../components/ui/Button.jsx'
import Input from '../components/ui/Input.jsx'
import Icono from '../components/ui/Icono.jsx'
import { creditosDe, esIlimitado, puedeGenerar } from '../lib/planes.js'
import { track } from '../lib/analytics.js'

const STORAGE_KEY = 'edumaestro:borrador-pdc-especial'

const DATOS_INICIALES = {
  nivel: NIVEL_ESPECIAL,
  area_atencion: AREAS_ATENCION[0],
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
 * Educación Especial). v1: área de atención Discapacidad Intelectual con el
 * Currículo Específico de Independencia Personal (1°-2°) e Independencia
 * Social (1°-6°). Formato de la Guía Metodológica 2026.
 */
export default function NuevoPDCEspecial() {
  const { user, profile, refreshProfile } = useAuth()
  const { savePDC } = usePDC()
  const { toast, confirmar } = useToast()
  const navigate = useNavigate()

  const [paso, setPaso] = useState(1)
  const [datos, setDatos] = useState(DATOS_INICIALES)
  const [pdc, setPdc] = useState(PDC_INICIAL)
  const [areaActiva, setAreaActiva] = useState(0)
  const [guardando, setGuardando] = useState(false)
  const [descargando, setDescargando] = useState(false)
  const [error, setError] = useState('')
  const [borradorRestaurado, setBorradorRestaurado] = useState(false)
  const [pdcGuardadoId, setPdcGuardadoId] = useState(null)

  useEffect(() => {
    try {
      const raw = localStorage.getItem(STORAGE_KEY)
      if (raw) {
        const { datos: d, pdc: p, ts, pdcGuardadoId: gid } = JSON.parse(raw)
        if (d && p && Date.now() - ts < 7 * 24 * 60 * 60 * 1000) {
          setDatos({ ...DATOS_INICIALES, ...d })
          setPdc({ ...PDC_INICIAL, ...p })
          setPdcGuardadoId(gid ?? null)
          setBorradorRestaurado(true)
        }
      }
    } catch {
      /* ignorar */
    }
  }, [])

  useEffect(() => {
    if (datos.areas_iniciales.length === 0 && pdc.areas.length === 0) return
    const t = setTimeout(() => {
      localStorage.setItem(
        STORAGE_KEY,
        JSON.stringify({ datos, pdc, pdcGuardadoId, ts: Date.now() }),
      )
    }, 1000)
    return () => clearTimeout(t)
  }, [datos, pdc, pdcGuardadoId])

  useEffect(() => {
    if (profile) {
      setDatos((prev) => ({
        ...prev,
        distrito: prev.distrito || profile.distrito || '',
        unidad_educativa: prev.unidad_educativa || profile.unidad_educativa || '',
        maestro: prev.maestro || profile.nombre_completo || '',
      }))
    }
  }, [profile])

  const setDato = (campo) => (e) => setDatos({ ...datos, [campo]: e.target.value })
  const esDificultades = datos.area_atencion === 'Dificultades en el Aprendizaje'
  const programa = PROGRAMAS_ESPECIAL[datos.programa]
  const areasDelPrograma = esDificultades ? AREAS_DIFICULTADES : (programa?.areas ?? [])

  const elegirPrograma = (p) => {
    const grados = PROGRAMAS_ESPECIAL[p]?.grados ?? []
    setDatos({
      ...datos,
      programa: p,
      grado: grados.includes(datos.grado) ? datos.grado : (grados[0] ?? '1°'),
      areas_iniciales: [],
    })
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

  const irAPaso2 = () => {
    if (datos.areas_iniciales.length === 0)
      return setError('Marca al menos un área curricular del nivel para este PDC.')
    setError('')
    const conservar = pdc.areas.filter((a) => datos.areas_iniciales.includes(a.area))
    const nuevas = datos.areas_iniciales
      .filter((area) => !conservar.some((a) => a.area === area))
      .map((area) => areaEspecialVacia(area))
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
    ...datos,
    objetivoHolistico: pdc.objetivoHolistico?.trim() || OBJETIVO_HOLISTICO_ESPECIAL,
    objetivoTrimestre:
      pdc.objetivoTrimestre?.trim() ||
      (esDificultades ? OBJETIVO_DIFICULTADES : (programa?.objetivo ?? '')),
    areas: pdc.areas,
    adaptaciones: pdc.adaptaciones ?? adaptacionesVacias(),
  })

  const construirPayloadGuardado = () => ({
    user_id: user.id,
    nivel: NIVEL_ESPECIAL,
    area: esDificultades
      ? `${datos.area_atencion} · Atención Directa`
      : `${datos.area_atencion} · ${datos.programa}`,
    grado: esDificultades ? GRADO_DIFICULTADES : datos.grado,
    trimestre: Number(esDificultades ? datos.semestre : datos.trimestre),
    num_pdc: Number(datos.num_pdc),
    periodos_semana: 4,
    fecha_inicio: null,
    fecha_fin: null,
    distrito: datos.distrito,
    unidad_educativa: datos.unidad_educativa,
    director: datos.director,
    maestro: datos.maestro,
    objetivo_aprendizaje:
      pdc.objetivoTrimestre?.trim() ||
      (esDificultades ? OBJETIVO_DIFICULTADES : (programa?.objetivo ?? '')),
    semanas: null,
    criterios: null,
    adaptaciones: pdc.adaptaciones ?? null,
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
    navigate('/suscripcion')
    return true
  }

  const validar = () => {
    const vacia = pdc.areas.find((a) => !a.contenidos?.trim())
    if (vacia) {
      const msg = `Faltan los contenidos del trimestre en ${vacia.area}.`
      setError(msg)
      toast(msg, 'error')
      setAreaActiva(pdc.areas.indexOf(vacia))
      return false
    }
    setError('')
    return true
  }

  const onDescargar = async () => {
    if (profile && !puedeGenerar(profile) && !pdcGuardadoId) {
      toast('Te quedaste sin créditos. Recarga con QR en Suscripción para descargar.', 'error')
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
      if (!(await manejarLimite(e))) setError(`No se pudo descargar: ${e.message}`)
    } finally {
      setDescargando(false)
    }
  }

  const onGuardar = async () => {
    if (profile && !puedeGenerar(profile) && !pdcGuardadoId) {
      toast('Te quedaste sin créditos. Recarga con QR en Suscripción para guardar.', 'error')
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
      if (!(await manejarLimite(e))) setError(`No se pudo guardar: ${e.message}`)
    } finally {
      setGuardando(false)
    }
  }

  const generarOk = puedeGenerar(profile)
  const ilimitado = esIlimitado(profile)

  return (
    <div className="max-w-4xl space-y-5">
      <div className="flex items-center justify-between gap-2">
        <div>
          <h1 className="text-xl font-semibold text-slate-900">Nuevo PDC · Educación Especial</h1>
          <p className="text-xs text-slate-500">
            {esDificultades ? ENCABEZADO_DIFICULTADES : ENCABEZADO_ESPECIAL}
          </p>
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
              <strong>Ámbito de Educación Especial (modalidad directa):</strong> planificación
              para Centros de Educación Especial según la Guía Metodológica 2026, con el
              currículo específico del área de atención.{' '}
              <Link to="/nuevo-pdc" className="text-primary underline">
                ¿Buscabas el PDC regular?
              </Link>
            </div>

            <div>
              <p className="text-sm font-medium text-slate-700 mb-2">Área de atención</p>
              <Pills
                opciones={AREAS_ATENCION}
                valor={datos.area_atencion}
                onChange={(a) => {
                  setDatos({ ...datos, area_atencion: a, areas_iniciales: [] })
                  setPdc({ ...PDC_INICIAL, adaptaciones: pdc.adaptaciones })
                  setPdcGuardadoId(null)
                }}
              />
              <p className="mt-1 text-xs text-slate-500">
                {esDificultades
                  ? 'Plan Semestral INDIVIDUAL (Guía 2026): intervención en turno alterno al aula regular, máximo un año.'
                  : 'Las demás áreas (visual, auditiva, física-motora, TEA, talento extraordinario) se irán habilitando con sus guías curriculares.'}
              </p>
            </div>

            {!esDificultades && (
              <>
                <div>
                  <p className="text-sm font-medium text-slate-700 mb-2">
                    Nivel del currículo específico
                  </p>
                  <Pills opciones={PROGRAMAS} valor={datos.programa} onChange={elegirPrograma} />
                  {programa && (
                    <p className="mt-1 text-xs text-slate-500">
                      {datos.programa}: {programa.edades} · {programa.grados.length}{' '}
                      {programa.etiquetaGrado.toLowerCase()}s
                    </p>
                  )}
                </div>

                <div className="grid grid-cols-[1fr_auto] gap-3 items-start">
                  <div>
                    <p className="text-sm font-medium text-slate-700 mb-2">
                      {programa?.etiquetaGrado ?? 'Año'} de escolaridad
                    </p>
                    <Pills
                      opciones={programa?.grados ?? []}
                      valor={datos.grado}
                      onChange={(g) => setDatos({ ...datos, grado: g })}
                    />
                  </div>
                  <div>
                    <p className="text-sm font-medium text-slate-700 mb-2">Trimestre</p>
                    <Pills
                      opciones={TRIMESTRES_ESPECIAL}
                      valor={Number(datos.trimestre)}
                      onChange={(t) => setDatos({ ...datos, trimestre: t })}
                      render={(t) => `${t}°`}
                    />
                  </div>
                </div>
              </>
            )}

            {esDificultades && (
              <>
                <div>
                  <p className="text-sm font-medium text-slate-700 mb-2">Semestre</p>
                  <Pills
                    opciones={SEMESTRES}
                    valor={Number(datos.semestre)}
                    onChange={(s) => setDatos({ ...datos, semestre: s })}
                    render={(s) => `${s}° semestre`}
                  />
                </div>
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
                    label="Diagnóstico"
                    value={datos.diagnostico}
                    onChange={setDato('diagnostico')}
                    placeholder="Dislexia / discalculia / dificultad general…"
                  />
                  <Input
                    label="Turno y horario"
                    value={datos.turno}
                    onChange={setDato('turno')}
                    placeholder="Tarde · lun-mie-vie 14:30-16:00"
                  />
                </div>
              </>
            )}

            <div>
              <div className="flex items-center justify-between mb-2">
                <p className="text-sm font-medium text-slate-700">
                  Áreas curriculares de este PDC
                </p>
                <div className="flex items-center gap-2">
                  <span className="text-xs text-slate-500">
                    {datos.areas_iniciales.length} seleccionada
                    {datos.areas_iniciales.length === 1 ? '' : 's'}
                  </span>
                  <button
                    type="button"
                    onClick={() => setDatos({ ...datos, areas_iniciales: [...areasDelPrograma] })}
                    className="rounded-full border border-border bg-card px-2.5 py-1 text-[11px] font-medium text-slate-500 hover:border-primary hover:text-primary"
                  >
                    Todas
                  </button>
                </div>
              </div>
              <div className="grid grid-cols-1 sm:grid-cols-2 gap-2">
                {areasDelPrograma.map((a) => {
                  const sel = datos.areas_iniciales.includes(a)
                  const detalle = esDificultades ? DETALLE_AREAS_DIFICULTADES[a] : null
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
              {esDificultades ? (
                <p className="mt-1 text-xs text-slate-500">
                  Prioriza SOLO las áreas pertinentes al Plan de Atención Individual (PAI) del
                  estudiante — la Guía 2026 indica no abordar todas a la vez.
                </p>
              ) : (
                datos.programa === 'Independencia Social' && (
                  <p className="mt-1 text-xs text-slate-500">
                    Las Actividades de la Vida Diaria son transversales en este nivel: se trabajan
                    dentro de cada área, no como área propia.
                  </p>
                )
              )}
            </div>

            <div className="grid grid-cols-2 sm:grid-cols-4 gap-3">
              {!esDificultades && (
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

          {error && <p className="text-sm text-danger px-1">{error}</p>}

          <div className="sticky bottom-16 md:bottom-4 z-10 rounded-2xl bg-card border border-border shadow-lg p-3 flex flex-wrap gap-2">
            {profile && !ilimitado && (
              <p className="w-full text-center text-[11px] text-slate-500">
                {pdcGuardadoId
                  ? 'Este PDC ya está guardado: re-descargarlo no gasta créditos.'
                  : `Guardar o descargar este PDC usa 1 crédito · tienes ${creditosDe(profile)}`}
              </p>
            )}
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
    </div>
  )
}
