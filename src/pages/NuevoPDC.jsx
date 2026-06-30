import { useEffect, useState } from 'react'
import { useNavigate } from 'react-router-dom'
import { useAuth } from '../hooks/useAuth.js'
import { usePDC } from '../hooks/usePDC.js'
import { useToast } from '../components/ui/Toast.jsx'
import { areaAFormato } from '../lib/pdcFormato.js'
import {
  OBJETIVOS_HOLISTICOS,
  AREAS_POR_NIVEL,
  CARGAS_HORARIAS,
  GRADOS_POR_NIVEL,
  NIVELES,
  NIVEL_ES_MULTIAREA,
  NOMBRE_AREA_POR_NIVEL,
  NUMEROS_PDC,
  TRIMESTRES,
} from '../constants/sep.js'
import StepIndicator from '../components/StepIndicator.jsx'
import EditorPDCTabla, { areaVacia } from '../components/EditorPDCTabla.jsx'
import { adaptacionesVacias } from '../components/AdaptacionesCurriculares.jsx'
import VistaPreviaPDC from '../components/VistaPreviaPDC.jsx'
import EvaluacionModal from '../components/EvaluacionModal.jsx'
import Card from '../components/ui/Card.jsx'
import Button from '../components/ui/Button.jsx'
import Input from '../components/ui/Input.jsx'
import Select from '../components/ui/Select.jsx'
import { cuposRestantes, enLimiteFree, planEfectivo, LIMITE_FREE_PDC } from '../lib/planes.js'

function Pills({ opciones, valor, onChange, render = (o) => o }) {
  return (
    <div className="flex flex-wrap gap-2">
      {opciones.map((o) => (
        <button
          key={o}
          type="button"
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

function Acordeon({ titulo, abierto, onToggle, children }) {
  return (
    <Card>
      <button
        type="button"
        onClick={onToggle}
        className="flex w-full items-center justify-between px-4 py-3 text-sm font-medium text-slate-700"
      >
        {titulo}
        <svg
          className={`h-4 w-4 text-slate-400 transition-transform ${abierto ? 'rotate-180' : ''}`}
          fill="none"
          viewBox="0 0 24 24"
          stroke="currentColor"
          strokeWidth={2}
        >
          <path strokeLinecap="round" strokeLinejoin="round" d="m19.5 8.25-7.5 7.5-7.5-7.5" />
        </svg>
      </button>
      {abierto && <div className="px-4 pb-4 space-y-3">{children}</div>}
    </Card>
  )
}

const DATOS_INICIALES = {
  nivel: 'Primaria',
  areas_iniciales: [], // arreglo (multi-área) o length 1 (mono-área)
  grado: '1°', // '1°'..'6°' — coincide con el catálogo (sin paralelo)
  paralelo: '', // A/B/C… — solo para el documento, no para el catálogo
  trimestre: 1,
  num_pdc: 1,
  zona: 'urbana', // 'urbana' | 'rural' — define la carga horaria integrada en Inicial
  periodos_semana: 4,
  fecha_inicio: '',
  fecha_fin: '',
  distrito: '',
  unidad_educativa: '',
  director: '',
  maestro: '',
}

const PDC_INICIAL = { areas: [], adaptaciones: adaptacionesVacias() }

const STORAGE_KEY = 'edumaestro:borrador-pdc'

// Sanea el `grado` de un borrador para que coincida con el catálogo ('1°'..'6°').
// Borradores viejos guardaban "1° A" o solo "B" en grado, lo que rompía la
// búsqueda del catálogo. Separamos el número (grado) del paralelo.
const sanearGrado = (d) => {
  if (!d) return d
  const grados = GRADOS_POR_NIVEL[d.nivel] ?? GRADOS_POR_NIVEL.Primaria
  let grado = d.grado ?? ''
  let paralelo = d.paralelo ?? ''
  if (!grados.includes(grado)) {
    const m = String(grado).match(/[1-6]/)
    if (m) {
      const resto = String(grado)
        .replace(/[1-6]\s*°?/, '')
        .trim()
      if (resto && !paralelo) paralelo = resto
      grado = `${m[0]}°`
    } else {
      if (String(grado).trim() && !paralelo) paralelo = String(grado).trim()
      grado = grados[0] ?? '1°'
    }
  }
  return { ...d, grado, paralelo }
}

export default function NuevoPDC() {
  const { user, profile, refreshProfile } = useAuth()
  const { savePDC } = usePDC()
  const { toast, confirmar } = useToast()
  const navigate = useNavigate()

  const [paso, setPaso] = useState(1)
  const [datos, setDatos] = useState(DATOS_INICIALES)
  const [pdc, setPdc] = useState(PDC_INICIAL)
  const [acordeonEst, setAcordeonEst] = useState(false)
  const [guardando, setGuardando] = useState(false)
  const [error, setError] = useState('')
  const [borradorRestaurado, setBorradorRestaurado] = useState(false)
  const [vistaPreviaAbierta, setVistaPreviaAbierta] = useState(false)
  const [evaluacionAbierta, setEvaluacionAbierta] = useState(false)
  // Id del PDC ya guardado para este borrador. Evita re-contar el cupo free al
  // guardar/descargar el MISMO PDC más de una vez (se cuenta una sola vez).
  const [pdcGuardadoId, setPdcGuardadoId] = useState(null)

  // Auto-cargar borrador del localStorage
  useEffect(() => {
    try {
      const raw = localStorage.getItem(STORAGE_KEY)
      if (raw) {
        const { datos: d, pdc: p, ts, pdcGuardadoId: gid } = JSON.parse(raw)
        if (d && p && Date.now() - ts < 7 * 24 * 60 * 60 * 1000) {
          setDatos(sanearGrado(d))
          setPdc({ adaptaciones: adaptacionesVacias(), ...p })
          setPdcGuardadoId(gid ?? null) // conserva el dedupe del cupo tras recargar
          setBorradorRestaurado(true)
        }
      }
    } catch {
      /* ignorar */
    }
  }, [])

  // Auto-guardado debounced
  useEffect(() => {
    if (!datos.areas_iniciales?.length) return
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

  const esMultiarea = NIVEL_ES_MULTIAREA[datos.nivel] ?? false
  const nombreSingular = NOMBRE_AREA_POR_NIVEL[datos.nivel] ?? 'Área'
  const areasDelNivel = AREAS_POR_NIVEL[datos.nivel] ?? []
  const setDato = (campo) => (e) => setDatos({ ...datos, [campo]: e.target.value })

  const toggleAreaInicial = (area) => {
    const ya = datos.areas_iniciales.includes(area)
    const nuevas = ya
      ? datos.areas_iniciales.filter((a) => a !== area)
      : [...datos.areas_iniciales, area]
    setDatos({ ...datos, areas_iniciales: nuevas })
  }

  const cambiarNivel = (nivel) => {
    const grados = GRADOS_POR_NIVEL[nivel] ?? []
    const grado = grados.includes(datos.grado) ? datos.grado : (grados[0] ?? '')
    setDatos({ ...datos, nivel, areas_iniciales: [], grado })
    setPdc({ areas: [], adaptaciones: adaptacionesVacias() })
    setPdcGuardadoId(null) // cambiar de nivel = PDC nuevo → vuelve a contar
  }

  const irAPaso2 = () => {
    // Solo lo esencial es obligatorio. Las fechas son opcionales (se pueden
    // completar después o a mano en el documento).
    if (!datos.nivel || !datos.grado) {
      setError('Elige el nivel y el grado para continuar.')
      return
    }
    if (datos.areas_iniciales.length === 0) {
      setError(`Selecciona al menos una ${nombreSingular.toLowerCase()}.`)
      return
    }
    setError('')
    // Sincronizar pdc.areas con las áreas elegidas, preservando trabajo previo
    const yaExisten = pdc.areas.map((a) => a.area)
    const conservar = pdc.areas.filter((a) => datos.areas_iniciales.includes(a.area))
    const nuevas = datos.areas_iniciales
      .filter((a) => !yaExisten.includes(a))
      .map((a) => areaVacia(a))
    setPdc({ ...pdc, areas: [...conservar, ...nuevas] })
    setPaso(2)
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
    setPdcGuardadoId(null)
    setPaso(1)
    setBorradorRestaurado(false)
  }

  // ── Conversión al formato esperado por docxGenerator (lib compartida) ──
  const aFormatoPDC = () => {
    const areasFormato = pdc.areas.map(areaAFormato)
    const primera = areasFormato[0] ?? {
      area: '',
      objetivoAprendizaje: '',
      semanas: [],
      criterios: { ser: [], saber: [], hacer: [] },
    }
    return {
      ...datos,
      // Para el documento/vista previa combinamos grado + paralelo ("1° A").
      // (El catálogo usa datos.grado limpio aparte, vía EditorPDCTabla.)
      grado: datos.grado + (datos.paralelo?.trim() ? ` ${datos.paralelo.trim()}` : ''),
      area: primera.area, // retrocompatibilidad
      // El holístico ahora es por área (viaja en `areas`); este nivel-PDC es
      // sólo respaldo para la ruta de una sola área / retrocompatibilidad.
      objetivoHolistico: primera.objetivoHolistico || (OBJETIVOS_HOLISTICOS[datos.nivel] ?? ''),
      objetivoAprendizaje: primera.objetivoAprendizaje,
      semanas: primera.semanas,
      criterios: primera.criterios,
      areas: areasFormato, // nuevo: array completo
      adaptaciones: pdc.adaptaciones ?? adaptacionesVacias(),
    }
  }

  const onAbrirVistaPrevia = () => {
    if (pdc.areas.length === 0) return setError('Agrega al menos una área al PDC.')
    if (pdc.areas.some((a) => !a.objetivo))
      return setError('Elige el objetivo de aprendizaje en cada área antes.')
    setError('')
    setVistaPreviaAbierta(true)
  }

  const onAbrirEvaluacion = () => {
    if (pdc.areas.length === 0) return setError('Agrega al menos una área al PDC.')
    if (pdc.areas.some((a) => !a.objetivo))
      return setError('Elige el objetivo de aprendizaje en cada área antes.')
    setError('')
    setEvaluacionAbierta(true)
  }

  // Arma la fila a insertar en `pdcs` a partir del borrador actual.
  const construirPayloadGuardado = () => {
    const formato = aFormatoPDC()
    return {
      user_id: user.id,
      nivel: datos.nivel,
      area: formato.area,
      grado: datos.grado + (datos.paralelo?.trim() ? ` ${datos.paralelo.trim()}` : ''),
      trimestre: Number(datos.trimestre),
      num_pdc: Number(datos.num_pdc),
      periodos_semana: Number(datos.periodos_semana),
      fecha_inicio: datos.fecha_inicio || null,
      fecha_fin: datos.fecha_fin || null,
      distrito: datos.distrito,
      unidad_educativa: datos.unidad_educativa,
      director: datos.director,
      maestro: datos.maestro,
      objetivo_aprendizaje: formato.objetivoAprendizaje,
      semanas: formato.semanas,
      criterios: formato.criterios,
      adaptaciones: pdc.adaptaciones ?? null,
      texto_generado: '',
      origen: 'catalogo',
      pdc_areas: formato.areas,
    }
  }

  // Guarda el PDC en el historial UNA sola vez por borrador. El trigger
  // `limitar_pdc_free` de la DB cuenta el cupo free y lanza 'limite_free' al
  // superarlo. Reusar (mismo borrador) no vuelve a insertar ni a contar.
  const guardarUnaVez = async () => {
    if (pdcGuardadoId) return pdcGuardadoId
    const saved = await savePDC(construirPayloadGuardado())
    setPdcGuardadoId(saved.id)
    await refreshProfile() // refresca el cupo (y, si lo agotó, activa el paywall)
    return saved.id
  }

  // Maneja el rechazo del gate freemium de forma uniforme. Devuelve true si era
  // el límite (ya redirigió al paywall); false si fue otro error.
  const manejarLimite = async (e) => {
    if (!String(e?.message).includes('limite_free')) return false
    await refreshProfile()
    toast('Llegaste a tus PDC gratis del mes. Pásate a Pro para seguir.', 'error')
    navigate('/perfil')
    return true
  }

  const onDescargarDesdePrevia = async () => {
    const sinSecuencia = pdc.areas.some((a) => a.semanas.some((s) => !s.secuencia))
    if (sinSecuencia) {
      const ok = await confirmar({
        titulo: 'Faltan secuencias',
        mensaje: 'Algunas semanas no tienen secuencia elegida. ¿Quieres descargar el PDC igual?',
        textoConfirmar: 'Descargar igual',
      })
      if (!ok) return
    }
    // Descargar también GUARDA y CUENTA (cierra el hueco: antes se podía
    // descargar ilimitado sin guardar). Si el cupo free está agotado, el trigger
    // bloquea y NO se descarga.
    try {
      await guardarUnaVez()
    } catch (e) {
      setVistaPreviaAbierta(false)
      if (!(await manejarLimite(e))) setError(`No se pudo descargar: ${e.message}`)
      return
    }
    const { generarYDescargarDocx } = await import('../lib/docxGenerator.js')
    generarYDescargarDocx(aFormatoPDC())
    setVistaPreviaAbierta(false)
    toast('⬇️ Descargando tu PDC (también quedó guardado en tu historial)', 'info')
  }

  const onGuardar = async () => {
    if (pdc.areas.length === 0) return setError('Agrega al menos una área al PDC.')
    if (pdc.areas.some((a) => !a.objetivo)) return setError('Elige el objetivo en cada área.')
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

  // ── Gate freemium: el usuario free que agotó sus PDC del mes NO entra al
  // editor; ve el paywall. El backstop real e inviolable está en el trigger
  // `limitar_pdc_free` de la DB (este gate de UI solo evita la frustración). ──
  if (enLimiteFree(profile)) {
    return (
      <div className="max-w-2xl space-y-5">
        <h1 className="text-xl font-semibold text-slate-900">Nuevo PDC</h1>
        <Card className="p-6 text-center space-y-4">
          <p className="text-4xl" aria-hidden="true">
            🔒
          </p>
          <h2 className="text-lg font-semibold text-slate-800">
            Llegaste a tus {LIMITE_FREE_PDC} PDC gratis de este mes
          </h2>
          <p className="text-sm text-slate-600">
            El plan gratuito incluye {LIMITE_FREE_PDC} PDC al mes. Pásate a Pro para crear PDC
            ilimitados y seguir generando hoy mismo.
          </p>
          <div className="flex flex-wrap justify-center gap-2 pt-1">
            <Button onClick={() => navigate('/perfil')}>⭐ Pásate a Pro</Button>
            <Button variant="secondary" onClick={() => navigate('/historial')}>
              Ver mis PDC
            </Button>
          </div>
          <p className="text-xs text-slate-400">Tu cupo se renueva el día 1 del próximo mes.</p>
        </Card>
      </div>
    )
  }

  return (
    <div className="max-w-4xl space-y-5">
      <div className="flex items-center justify-between gap-2">
        <h1 className="text-xl font-semibold text-slate-900">Nuevo PDC</h1>
        {borradorRestaurado && (
          <button
            type="button"
            onClick={limpiarBorrador}
            className="text-xs text-slate-500 hover:text-danger underline"
          >
            Descartar borrador
          </button>
        )}
      </div>

      {planEfectivo(profile) === 'free' && (
        <div className="flex items-center justify-between gap-2 rounded-xl border border-amber-200 bg-amber-50 px-3 py-2 text-sm text-amber-800">
          <span>
            Plan gratuito: te {cuposRestantes(profile) === 1 ? 'queda' : 'quedan'}{' '}
            <strong>{cuposRestantes(profile)}</strong> de {LIMITE_FREE_PDC} PDC este mes.
          </span>
          <button
            type="button"
            onClick={() => navigate('/perfil')}
            className="shrink-0 font-semibold text-primary hover:underline"
          >
            Pásate a Pro
          </button>
        </div>
      )}

      <StepIndicator paso={paso} />

      {/* ── PASO 1: Datos básicos ────────────────────────────────── */}
      {paso === 1 && (
        <div className="space-y-4">
          {borradorRestaurado && (
            <div className="rounded-xl bg-amber-50 border border-amber-200 p-3 text-sm text-amber-800">
              💾 Restauramos tu borrador anterior. Continúa donde lo dejaste.
            </div>
          )}

          <Card className="p-5 space-y-4">
            <div>
              <p className="text-sm font-medium text-slate-700 mb-2">Nivel</p>
              <Pills opciones={NIVELES} valor={datos.nivel} onChange={cambiarNivel} />
            </div>

            <div>
              <div className="flex items-center justify-between mb-2">
                <p className="text-sm font-medium text-slate-700">
                  {esMultiarea ? `${nombreSingular}s del PDC` : nombreSingular}
                </p>
                {esMultiarea && (
                  <span className="text-xs text-slate-500">
                    {datos.areas_iniciales.length} seleccionada
                    {datos.areas_iniciales.length === 1 ? '' : 's'}
                  </span>
                )}
              </div>

              {esMultiarea ? (
                <div className="grid grid-cols-1 sm:grid-cols-2 gap-2">
                  {areasDelNivel.map((a) => {
                    const sel = datos.areas_iniciales.includes(a)
                    return (
                      <button
                        key={a}
                        type="button"
                        onClick={() => toggleAreaInicial(a)}
                        className={`text-left rounded-xl border-2 p-2.5 text-sm font-medium transition-colors
                          ${sel ? 'border-primary bg-primary/10 text-primary' : 'border-border bg-card text-slate-700 hover:border-primary/50'}`}
                      >
                        <span className="inline-block w-4 mr-1.5">{sel ? '✓' : '○'}</span>
                        {a}
                      </button>
                    )
                  })}
                </div>
              ) : (
                <Select
                  name="area"
                  value={datos.areas_iniciales[0] ?? ''}
                  onChange={(e) =>
                    setDatos({ ...datos, areas_iniciales: e.target.value ? [e.target.value] : [] })
                  }
                  required
                >
                  <option value="">Selecciona un área…</option>
                  {areasDelNivel.map((a) => (
                    <option key={a} value={a}>
                      {a}
                    </option>
                  ))}
                </Select>
              )}
            </div>

            <div className="grid grid-cols-[1fr_auto] gap-3 items-start">
              <div>
                <p className="text-sm font-medium text-slate-700 mb-2">Grado</p>
                <Pills
                  opciones={GRADOS_POR_NIVEL[datos.nivel] ?? []}
                  valor={datos.grado}
                  onChange={(g) => setDatos({ ...datos, grado: g })}
                />
              </div>
              <Input
                label="Paralelo"
                name="paralelo"
                placeholder="A"
                value={datos.paralelo}
                onChange={setDato('paralelo')}
                className="w-20"
              />
            </div>

            <div>
              <p className="text-sm font-medium text-slate-700 mb-2">Trimestre</p>
              <Pills
                opciones={TRIMESTRES}
                valor={datos.trimestre}
                onChange={(t) => setDatos({ ...datos, trimestre: t })}
                render={(t) => `${t}°`}
              />
            </div>

            <div>
              <p className="text-sm font-medium text-slate-700 mb-2">N° de PDC</p>
              <Pills
                opciones={NUMEROS_PDC}
                valor={datos.num_pdc}
                onChange={(n) => setDatos({ ...datos, num_pdc: n })}
                render={(n) => `PDC ${n}`}
              />
            </div>

            {datos.nivel === 'Inicial' && (
              <div>
                <p className="text-sm font-medium text-slate-700 mb-2">Área (carga horaria)</p>
                <Pills
                  opciones={['urbana', 'rural']}
                  valor={datos.zona}
                  onChange={(z) => setDatos({ ...datos, zona: z })}
                  render={(z) => (z === 'urbana' ? 'Urbana · 22 h/sem' : 'Rural · 25 h/sem')}
                />
                <p className="mt-1 text-xs text-slate-500">
                  En Inicial la carga es integrada y depende del área urbana o rural.
                </p>
              </div>
            )}

            <Select
              label="Carga horaria (global)"
              name="periodos_semana"
              helper="Respaldo: en Primaria/Secundaria cada área toma su carga oficial automáticamente."
              value={datos.periodos_semana}
              onChange={(e) => setDatos({ ...datos, periodos_semana: Number(e.target.value) })}
            >
              {CARGAS_HORARIAS.map((c) => (
                <option key={c} value={c}>
                  {c} períodos/semana
                </option>
              ))}
            </Select>

            <div className="grid grid-cols-2 gap-3">
              <Input
                label="Fecha inicio"
                name="fecha_inicio"
                type="date"
                value={datos.fecha_inicio}
                onChange={setDato('fecha_inicio')}
              />
              <Input
                label="Fecha fin"
                name="fecha_fin"
                type="date"
                value={datos.fecha_fin}
                onChange={setDato('fecha_fin')}
              />
            </div>
            <p className="text-xs text-slate-500">
              Las fechas son opcionales: puedes completarlas más tarde o escribirlas a mano en el
              documento.
            </p>
          </Card>

          <Acordeon
            titulo="Datos del establecimiento (opcional)"
            abierto={acordeonEst}
            onToggle={() => setAcordeonEst(!acordeonEst)}
          >
            <Input label="Distrito" value={datos.distrito} onChange={setDato('distrito')} />
            <Input
              label="Unidad educativa"
              value={datos.unidad_educativa}
              onChange={setDato('unidad_educativa')}
            />
            <Input label="Director/a" value={datos.director} onChange={setDato('director')} />
            <Input label="Maestra/o" value={datos.maestro} onChange={setDato('maestro')} />
          </Acordeon>

          {error && <p className="text-sm text-danger">{error}</p>}
          <Button size="lg" className="w-full" onClick={irAPaso2}>
            Continuar al editor
          </Button>
        </div>
      )}

      {/* ── PASO 2: Editor tabla viva multi-área ─────────────────── */}
      {paso === 2 && (
        <div className="space-y-4">
          <EditorPDCTabla datos={datos} pdc={pdc} onChange={setPdc} />

          {error && <p className="text-sm text-danger px-1">{error}</p>}

          <div className="sticky bottom-16 md:bottom-4 z-10 rounded-2xl bg-card border border-border shadow-lg p-3 flex flex-wrap gap-2">
            <Button variant="secondary" onClick={() => setPaso(1)}>
              ← Datos básicos
            </Button>
            <Button
              variant="secondary"
              className="flex-1 sm:flex-none"
              onClick={onAbrirVistaPrevia}
            >
              👁️ Vista previa
            </Button>
            <Button variant="secondary" className="flex-1 sm:flex-none" onClick={onAbrirEvaluacion}>
              📋 Evaluación
            </Button>
            <Button className="flex-1 sm:flex-none" loading={guardando} onClick={onGuardar}>
              💾 Guardar en historial
            </Button>
          </div>
        </div>
      )}

      <VistaPreviaPDC
        open={vistaPreviaAbierta}
        onClose={() => setVistaPreviaAbierta(false)}
        datos={vistaPreviaAbierta ? aFormatoPDC() : null}
        onConfirmar={onDescargarDesdePrevia}
      />
      <EvaluacionModal
        open={evaluacionAbierta}
        onClose={() => setEvaluacionAbierta(false)}
        pdc={evaluacionAbierta ? aFormatoPDC() : null}
      />
    </div>
  )
}
