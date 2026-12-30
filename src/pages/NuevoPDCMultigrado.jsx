import { useEffect, useId, useState } from 'react'
import { Link, useNavigate } from 'react-router-dom'
import { useAuth } from '../hooks/useAuth.js'
import { useRecarga } from '../hooks/recargaContext.js'
import { usePDC } from '../hooks/usePDC.js'
import { useToast } from '../components/ui/Toast.jsx'
import {
  ANIOS_MULTIGRADO,
  EJES_DIFERENCIACION,
  EJE_POR_DEFECTO,
  ENCABEZADO_MULTIGRADO,
  MIN_ESTUDIANTES_RURAL,
  MODOS_AGRUPAMIENTO,
  NIVEL_MULTIGRADO,
  SEMANAS_MULTIGRADO,
} from '../constants/multigrado.js'
import { AREAS_POR_NIVEL, OBJETIVOS_HOLISTICOS, TRIMESTRES, sinCatalogo } from '../constants/sep.js'
import AreasSinCatalogo from '../components/AreasSinCatalogo.jsx'
import {
  columnasDeAnios,
  criteriosDeColumna,
  objetivoIntegralDeColumna,
  validarMultigrado,
} from '../lib/multigradoDiferenciacion.js'
import {
  autoCompletarMultigrado,
  momentosDeAnio,
  recursosDeAnio,
  periodosDeAnio,
} from '../lib/multigradoAutocompletar.js'
import EditorMultigrado from '../components/EditorMultigrado.jsx'
import { adaptacionesVacias } from '../lib/adaptacionesVacias.js'
import StepIndicator from '../components/StepIndicator.jsx'
import AvisoActivar from '../components/AvisoActivar.jsx'
import Card from '../components/ui/Card.jsx'
import VistaPreviaDocx from '../components/VistaPreviaDocx.jsx'
import Button from '../components/ui/Button.jsx'
import Input from '../components/ui/Input.jsx'
import Icono from '../components/ui/Icono.jsx'
import { costoCreditosPDC, creditosDe, esIlimitado, puedeGenerar } from '../lib/planes.js'
import { track } from '../lib/analytics.js'
import { leerBorradorLocal } from '../lib/borradorLocal.js'
import { useArribaAlCambiarPaso } from '../hooks/useArribaAlCambiarPaso.js'
import { identidadPDC, sigueSiendoElMismo, temasDePDC } from '../lib/identidadPDC.js'
import { borrarBorrador, guardarBorrador } from '../lib/pdcBorradoresQueries.js'
import { orientacionPreferida } from '../lib/formatoPreferido.js'
import { guardarOrientacionPreferida } from '../lib/preferenciasQueries.js'
import { siEsVersionVieja } from '../lib/recargaPorVersion.js'
import { numeroSiguiente, siguienteMultigrado } from '../lib/siguientePDC.js'
import { necesidadesDelCuaderno, useCuadernoGuardado } from '../hooks/useNeeDelCuaderno.js'
import { useCarga } from '../hooks/useCarga.js'
import { cuantosDelPlan, recordarCuantos } from '../lib/temasPorPdc.js'
import { cargarCatalogoMultigrado, cargarObjetivosMultigrado } from '../lib/multigradoCatalogo.js'
import { preseleccionar } from '../lib/multigradoSugerencias.js'
import { traducirError } from '../lib/traducirError.js'
import { esPdcOtro } from '../lib/pdcEsOtro.js'
import { Buho } from '../components/buho/Buho.jsx'

const STORAGE_KEY = 'edumaestro:borrador-pdc-multigrado'
// Fuera del componente: la regla de pureza de React no distingue un manejador del render.
const ahora = () => Date.now()

const DATOS_INICIALES = {
  nivel: NIVEL_MULTIGRADO,
  anios: [],
  matricula: {},
  areas_iniciales: [],
  modo_agrupamiento: 'anio',
  trimestre: 1,
  num_pdc: 1,
  fecha_inicio: '',
  fecha_fin: '',
  distrito: '',
  unidad_educativa: '',
  maestro: '',
  director: '',
  curriculo_regionalizado: '',
  lenguas: '',
}

const PDC_INICIAL = {
  nucleo: '',
  productoComun: '',
  objetivoHolistico: '',
  eje: EJE_POR_DEFECTO,
  areas: [],
  porColumna: {},
  adaptaciones: adaptacionesVacias(),
}

/**
 * PDC del AULA MULTIGRADO de Primaria (multiaño).
 *
 * Es el otro multigrado, no el modular de Secundaria: una maestra o maestro con
 * dos o más años en la misma aula. La diferencia de fondo con el PDC de
 * Primaria regular es que aquí NO se planifica un plan por año y se los junta:
 * se parte de un núcleo común y la app diferencia demanda, evidencia y criterios
 * por año de escolaridad (ver lib/multigradoDiferenciacion.js).
 */
export default function NuevoPDCMultigrado() {
  const { user, profile, refreshProfile } = useAuth()
  const { savePDC, updatePDC } = usePDC()
  const { toast, confirmar } = useToast()
  const navigate = useNavigate()
  const { abrirRecarga } = useRecarga()
  const idBase = useId()

  // Cómo va la hoja. Este documento nace horizontal; el maestro puede
  // girarlo porque su dirección distrital se lo pida. Viaja en el payload,
  // así que del historial baja igual que se descargó.
  const [vistaPreviaAbierta, setVistaPreviaAbierta] = useState(false)
  const [paso, setPaso] = useState(1)
  useArribaAlCambiarPaso(paso)
  const [borradorInicial] = useState(() => {
    const b = leerBorradorLocal(STORAGE_KEY)
    return b?.datos && b?.pdc ? b : null
  })
  // La hoja que el maestro eligió para TODOS sus PDC (formatoPreferido.js);
  // sin preferencia, la del borrador o la apaisada de siempre.
  const [orientacion, setOrientacion] = useState(
    () => orientacionPreferida() ?? borradorInicial?.orientacion ?? 'horizontal',
  )
  const cambiarOrientacion = (valor) => {
    setOrientacion(valor)
    guardarOrientacionPreferida(user?.id, valor)
      .then(() => refreshProfile?.())
      .catch(() => {})
  }
  // El PDC a medias en la cuenta del maestro, gratis (como en el regular).
  const [borradorId, setBorradorId] = useState(borradorInicial?.borradorId ?? null)
  const [siguienteDe, setSiguienteDe] = useState(borradorInicial?.siguienteDe ?? null)
  const [yaDescargado, setYaDescargado] = useState(false)
  const [datos, setDatos] = useState(() =>
    borradorInicial ? { ...DATOS_INICIALES, ...borradorInicial.datos } : DATOS_INICIALES,
  )
  const [pdc, setPdc] = useState(() =>
    borradorInicial ? { ...PDC_INICIAL, ...borradorInicial.pdc } : PDC_INICIAL,
  )
  const [guardando, setGuardando] = useState(false)
  const [descargando, setDescargando] = useState(false)
  const [armando, setArmando] = useState(false)
  const [error, setError] = useState('')
  // Se enciende con el primer intento de armar, guardar o descargar: antes de
  // eso, lo que falta todavía no es un error.
  const [intentado, setIntentado] = useState(false)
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
    if (datos.anios.length === 0) return
    const t = setTimeout(() => {
      localStorage.setItem(
        STORAGE_KEY,
        JSON.stringify({
          datos,
          pdc,
          pdcGuardadoId: idGuardado,
          identidadGuardada,
          borradorId,
          orientacion,
          siguienteDe,
          ts: Date.now(),
        }),
      )
    }, 1000)
    return () => clearTimeout(t)
  }, [datos, pdc, idGuardado, identidadGuardada, borradorId, orientacion, siguienteDe])

  // Los estudiantes con necesidades que el maestro anotó en su cuaderno para los
  // años de esta aula (sin nombres): las adaptaciones ofrecen traerlos.
  const cuadernoGuardado = useCuadernoGuardado(profile?.id)
  const necesidadesCuaderno = datos.anios.flatMap((anio) =>
    necesidadesDelCuaderno(cuadernoGuardado, {
      nivel: 'Primaria',
      grado: anio,
      paralelo: '',
      fechaInicio: datos.fecha_inicio,
      fechaFin: datos.fecha_fin,
    }),
  )

  // Prellenado desde el perfil, ajustado durante el render (ver NuevoPDC.jsx):
  // así no hace falta un efecto que dispare un segundo render.
  const [perfilAplicado, setPerfilAplicado] = useState(false)
  if (profile && !perfilAplicado) {
    setPerfilAplicado(true)
    setDatos((prev) => ({
      ...prev,
      distrito: prev.distrito || profile.distrito || '',
      unidad_educativa: prev.unidad_educativa || profile.unidad_educativa || '',
      maestro: prev.maestro || profile.nombre_completo || '',
    }))
  }

  const columnas = columnasDeAnios(datos.anios, datos.modo_agrupamiento)

  // Los temas ya propuestos al entrar al plan (05-10-2026): el catálogo de cada
  // área en cada año, y la ventana del N° de PDC (multigradoSugerencias.js).
  const claveCatalogo =
    paso === 2 && datos.anios.length > 0 && datos.areas_iniciales.length > 0
      ? `mg-cat:${[...datos.areas_iniciales].sort().join('+')}|${[...datos.anios].sort().join('+')}|${datos.trimestre}`
      : null
  const { data: catalogo, loading: cargandoCatalogo } = useCarga(claveCatalogo, () =>
    cargarCatalogoMultigrado({
      areas: datos.areas_iniciales,
      anios: datos.anios,
      trimestre: datos.trimestre,
    }),
  )
  const { data: objetivosCatalogo } = useCarga(
    claveCatalogo ? `${claveCatalogo}|obj|${datos.num_pdc}` : null,
    () =>
      cargarObjetivosMultigrado({
        areas: datos.areas_iniciales,
        anios: datos.anios,
        trimestre: datos.trimestre,
        numPdc: datos.num_pdc,
      }),
  )
  const cuantos = cuantosDelPlan(pdc)
  const clavePreseleccion = catalogo ? `${claveCatalogo}|${datos.num_pdc}|${cuantos}` : null
  const [preseleccionHecha, setPreseleccionHecha] = useState(null)
  if (clavePreseleccion && clavePreseleccion !== preseleccionHecha) {
    setPreseleccionHecha(clavePreseleccion)
    setPdc((prev) => ({
      ...prev,
      areas: preseleccionar(prev.areas, catalogo, datos.num_pdc, cuantos),
    }))
  }
  // Elegir a mano los temas de un área en un año: ésos ya no se proponen solos.
  const cambiarTemas = (area, anio, temas) => {
    setPdc((prev) => ({
      ...prev,
      areas: prev.areas.map((a) =>
        a.area === area
          ? {
              ...a,
              temasPorAnio: { ...(a.temasPorAnio ?? {}), [anio]: temas },
              elegidos: { ...(a.elegidos ?? {}), [anio]: true },
            }
          : a,
      ),
    }))
    if (Object.keys(pdc.porColumna ?? {}).length)
      toast(
        'Cambiaste los temas: vuelve a armar el plan para que el objetivo, los momentos y los criterios los tomen.',
        'info',
      )
  }
  const areasDisponibles = AREAS_POR_NIVEL.Primaria ?? []

  const set = (parcial) => setDatos((prev) => ({ ...prev, ...parcial }))

  const toggleAnio = (anio) => {
    const ya = datos.anios.includes(anio)
    set({ anios: ya ? datos.anios.filter((a) => a !== anio) : [...datos.anios, anio] })
  }

  const toggleArea = (area) => {
    const ya = datos.areas_iniciales.includes(area)
    set({
      areas_iniciales: ya
        ? datos.areas_iniciales.filter((a) => a !== area)
        : [...datos.areas_iniciales, area],
    })
  }

  const irAPaso2 = () => {
    if (datos.anios.length < 2)
      return setError('El aula multigrado une al menos 2 años de escolaridad.')
    if (datos.areas_iniciales.length === 0) return setError('Marca al menos un área para este PDC.')
    setError('')
    setPdc((prev) => ({
      ...prev,
      objetivoHolistico: prev.objetivoHolistico || OBJETIVOS_HOLISTICOS.Primaria,
      // Conserva lo ya trabajado de las áreas que siguen marcadas.
      areas: datos.areas_iniciales.map(
        (area) => prev.areas.find((a) => a.area === area) ?? { area, temasPorAnio: {} },
      ),
    }))
    setPaso(2)
    track('pdc_multigrado_paso2', { anios: datos.anios.length })
  }

  /** Trae el catálogo por área y año y redacta el plan diferenciado. */
  const armarPlan = async () => {
    if (armando) return
    setArmando(true)
    setError('')
    try {
      const enPantalla = Object.fromEntries(
        (pdc.areas ?? []).map((a) => [
          a.area,
          Object.fromEntries(
            Object.entries(a.temasPorAnio ?? {}).filter(([, t]) => (t ?? []).length > 0),
          ),
        ]),
      )
      const armadas = await autoCompletarMultigrado({
        areas: datos.areas_iniciales,
        anios: datos.anios,
        trimestre: datos.trimestre,
        semanas: SEMANAS_MULTIGRADO,
        numPdc: datos.num_pdc,
        temasElegidos: enPantalla,
        cuantos,
      })
      // Lo que el maestro eligió a mano sigue marcado después de armar.
      const areas = armadas.map((a) => {
        const antes = (pdc.areas ?? []).find((x) => x.area === a.area)
        return { ...a, elegidos: antes?.elegidos, ventanaDe: antes?.ventanaDe }
      })
      const porColumna = {}
      for (const c of columnas) {
        const mayor = c.anios[c.anios.length - 1]
        const temas = areas.flatMap((a) => a.temasPorAnio?.[mayor] ?? [])
        const previo = pdc.porColumna?.[c.etiqueta] ?? {}
        porColumna[c.etiqueta] = {
          // Respeta lo que el maestro ya escribió; solo llena lo vacío.
          objetivo:
            previo.objetivo?.trim() || objetivoIntegralDeColumna(c, { nucleo: pdc.nucleo, temas }),
          // Las columnas deciden cuánto se resume cada momento: el documento se
          // imprime y cada año repite la columna entera (ver topeAccion).
          momentos: previo.momentos?.trim() || momentosDeAnio(areas, mayor, columnas.length),
          recursos: previo.recursos?.length ? previo.recursos : recursosDeAnio(areas, mayor),
          periodos: previo.periodos ?? periodosDeAnio(areas, mayor),
          criterios: previo.criterios ?? criteriosDeColumna(c, temas) ?? {},
        }
      }
      setPdc((prev) => ({ ...prev, areas, porColumna }))
      const conTemas = areas.filter((a) =>
        Object.values(a.temasPorAnio ?? {}).some((t) => t.length > 0),
      ).length
      toast(
        conTemas > 0
          ? `Plan armado: ${conTemas} de ${areas.length} áreas con temas del catálogo.`
          : 'El catálogo aún no cubre estas áreas en estos años. Puedes llenar el plan a mano.',
        conTemas > 0 ? 'success' : 'info',
      )
      track('pdc_multigrado_armado', { areas: areas.length, anios: datos.anios.length })
    } catch (e) {
      console.error('Armar multigrado falló:', e)
      setError('No pudimos cargar el catálogo. Revisa tu conexión e intenta de nuevo.')
    } finally {
      setArmando(false)
    }
  }

  const limpiarBorrador = async () => {
    const ok = await confirmar({
      titulo: 'Descartar el PDC multigrado',
      mensaje: '¿Descartar el PDC actual y empezar uno nuevo? Esta acción no se puede deshacer.',
      textoConfirmar: 'Descartar',
      peligro: true,
    })
    if (!ok) return
    localStorage.removeItem(STORAGE_KEY)
    if (borradorId) borrarBorrador(borradorId).catch(() => {})
    setBorradorId(null)
    setSiguienteDe(null)
    setDatos(DATOS_INICIALES)
    setPdc(PDC_INICIAL)
    setPdcGuardadoId(null)
    setPaso(1)
  }

  // Payload completo del documento (docx + guardado para re-descarga).
  //
  // De las áreas solo viaja el título de cada tema: `planPorAnio` trae las
  // secuencias enteras del catálogo (momentos, criterios, recursos de cada
  // semana de cada año) y ya se volcaron a `porColumna`. Guardarlas duplicaría
  // cientos de KB por PDC en la fila de `pdcs` sin que nada las vuelva a leer.
  const aFormatoMultigrado = () => ({
    orientacion,
    ...datos,
    semanas: SEMANAS_MULTIGRADO,
    columnas,
    nucleo: pdc.nucleo,
    productoComun: pdc.productoComun,
    eje: pdc.eje,
    objetivoHolistico: pdc.objetivoHolistico?.trim() || OBJETIVOS_HOLISTICOS.Primaria,
    areas: (pdc.areas ?? []).map((a) => ({
      area: a.area,
      temasPorAnio: Object.fromEntries(
        Object.entries(a.temasPorAnio ?? {}).map(([anio, temas]) => [
          anio,
          (temas ?? []).map((t) => ({ id: t.id, titulo: t.titulo })),
        ]),
      ),
    })),
    porColumna: pdc.porColumna,
    adaptaciones: pdc.adaptaciones ?? adaptacionesVacias(),
  })

  const construirPayloadGuardado = () => ({
    user_id: user.id,
    nivel: NIVEL_MULTIGRADO,
    area: datos.areas_iniciales[0] ?? '',
    grado: datos.anios.join(', '),
    trimestre: Number(datos.trimestre),
    num_pdc: Number(datos.num_pdc),
    periodos_semana: 4,
    fecha_inicio: datos.fecha_inicio || null,
    fecha_fin: datos.fecha_fin || null,
    distrito: datos.distrito,
    unidad_educativa: datos.unidad_educativa,
    director: datos.director,
    maestro: datos.maestro,
    objetivo_aprendizaje: pdc.porColumna?.[columnas[0]?.etiqueta]?.objetivo ?? '',
    semanas: null,
    criterios: null,
    adaptaciones: pdc.adaptaciones ?? null,
    texto_generado: '',
    origen: 'catalogo',
    pdc_areas: { multigrado: aFormatoMultigrado() },
  })

  // La primera vez inserta (y el trigger cobra); después ACTUALIZA esa fila. Antes
  // devolvía el id sin guardar: el maestro corregía, re-descargaba el Word bueno
  // y en «Mis PDC» quedaba la primera versión (05-10-2026).
  // Si la base dice que ya es otro PDC, se olvida la fila pagada: el próximo
  // intento lo guarda aparte y cobra (lib/pdcEsOtro.js).
  const actualizarOlvidandoSiEsOtro = async () => {
    try {
      await updatePDC(pdcGuardadoId, construirPayloadGuardado())
    } catch (e) {
      if (esPdcOtro(e)) setPdcGuardadoId(null)
      throw e
    }
  }

  const guardarUnaVez = async () => {
    if (pdcGuardadoId) {
      await actualizarOlvidandoSiEsOtro()
      return pdcGuardadoId
    }
    const saved = await savePDC(construirPayloadGuardado())
    // Ya está en el historial: el borrador de la cuenta sobra.
    if (borradorId) {
      borrarBorrador(borradorId).catch(() => {})
      setBorradorId(null)
    }
    track('pdc_multigrado_guardado', { anios: datos.anios.length })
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

  const observaciones = validarMultigrado({
    anios: datos.anios,
    nucleo: pdc.nucleo,
    areas: pdc.areas,
    columnas,
    porColumna: pdc.porColumna,
  })
  const errores = observaciones.filter((o) => o.tipo === 'error')

  const validar = () => {
    setIntentado(true)
    if (errores.length > 0) {
      setError(errores[0].mensaje)
      toast(errores[0].mensaje, 'error')
      return false
    }
    const sinObjetivo = columnas.find((c) => !pdc.porColumna?.[c.etiqueta]?.objetivo?.trim())
    if (sinObjetivo) {
      const msg = `Falta el objetivo de aprendizaje de ${sinObjetivo.etiqueta}.`
      setError(msg)
      toast(msg, 'error')
      return false
    }
    setError('')
    return true
  }

  // La previa dibuja el documento REAL, con la misma función que la descarga.
  const generarPrevia = async (d) => {
    const { generarDocxMultigradoBlob } = await import('../lib/docxGeneratorMultigrado.js')
    return generarDocxMultigradoBlob(d)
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
      const { generarYDescargarDocxMultigrado } = await import('../lib/docxGeneratorMultigrado.js')
      await generarYDescargarDocxMultigrado(aFormatoMultigrado())
      track('docx_multigrado_descargado', { anios: datos.anios.length })
      toast('⬇️ Descargando tu PDC multigrado (también quedó en tu historial)', 'info')
      setYaDescargado(true)
    } catch (e) {
      if (siEsVersionVieja(e, { avisar: (m) => toast(m, 'info') })) return
      if (!(await manejarLimite(e))) setError(`No se pudo descargar: ${traducirError(e)}`)
    } finally {
      setDescargando(false)
    }
  }

  // Guardar es GRATIS, como en el PDC regular desde el 23-09: el PDC a medias
  // queda en la cuenta y se cobra sólo al descargar. Antes guardar cobraba y lo
  // mandaba al historial aunque estuviera a medias.
  const onGuardar = async () => {
    if (!profile?.id) return
    setGuardando(true)
    try {
      if (pdcGuardadoId) {
        await actualizarOlvidandoSiEsOtro()
        toast('Se guardaron tus correcciones en «Mis PDC».', 'exito')
      } else {
        const id = await guardarBorrador({
          id: borradorId,
          userId: profile.id,
          payload: { tipo: 'multigrado', datos, pdc, orientacion },
        })
        setBorradorId(id)
        // Al instante, no en el guardado de cada segundo: enseguida se sale a
        // «Mis PDC» y, al volver, hay que saber qué borrador borrar al descargar.
        try {
          localStorage.setItem(
            STORAGE_KEY,
            JSON.stringify({ datos, pdc, borradorId: id, orientacion, siguienteDe, ts: ahora() }),
          )
        } catch {
          /* sin almacenamiento: el borrador sigue en la cuenta */
        }
        toast('Guardado en tu cuenta, sin gastar créditos. Lo sigues desde «Mis PDC».', 'exito')
      }
      track('pdc_multigrado_guardado', { anios: datos.anios.length, en_cuenta: !pdcGuardadoId })
      navigate('/historial')
    } catch (e) {
      setError(`No se pudo guardar: ${traducirError(e)}`)
    } finally {
      setGuardando(false)
    }
  }

  // El PDC que sigue, con todo lo que no cambia (siguientePDC.js).
  const irAlSiguiente = () => {
    const b = siguienteMultigrado(aFormatoMultigrado(), numeroSiguiente(datos))
    if (!b) return
    setDatos({ ...DATOS_INICIALES, ...b.datos })
    setPdc({ ...PDC_INICIAL, ...b.pdc })
    setPdcGuardadoId(null)
    setIdentidadGuardada(null)
    setBorradorId(null)
    setSiguienteDe(b.siguienteDe)
    setYaDescargado(false)
    setIntentado(false)
    setPaso(1)
    track('pdc_siguiente_abierto', { desde: 'editor', nivel: NIVEL_MULTIGRADO })
  }
  const siguiente = numeroSiguiente(datos)

  // Cuesta según cuántas materias lleve el plan; el trigger
  // `limitar_pdc_free` cobra exactamente este mismo costo.
  const materiasEnPlan = pdc.areas?.length || (datos.areas_iniciales ?? []).length || 1
  const costoCreditos = costoCreditosPDC(materiasEnPlan)
  const generarOk = puedeGenerar(profile, costoCreditos)

  return (
    <div className="chat-buho -mx-4 -mt-6 min-h-[calc(100vh-3rem)] px-4 pt-4 md:mx-0 md:mt-0 md:rounded-3xl md:px-6 max-w-5xl space-y-4 pb-24">
      <div className="flex items-end justify-between gap-3">
        <Buho tamano={48} />
        <div className="burbuja-del-buho min-w-0 flex-1 px-4 py-2.5">
          <h1 className="buho-tinta text-lg font-extrabold leading-tight">
            Nuevo PDC · Multigrado
          </h1>
          <p className="buho-suave truncate text-xs font-semibold">{ENCABEZADO_MULTIGRADO}</p>
        </div>
        <Link to="/dashboard" className="shrink-0 px-2 py-2.5 text-sm text-primary hover:underline">
          Salir
        </Link>
      </div>

      <StepIndicator paso={paso} />
      {profile && !generarOk && <AvisoActivar variant="banner" />}

      {error && (
        <p className="rounded-xl border border-error bg-error/10 p-3 text-sm text-error">{error}</p>
      )}

      {paso === 1 ? (
        <div className="space-y-4">
          {siguienteDe ? (
            <div className="rounded-2xl border border-primary/30 bg-primary/5 p-4">
              <p className="text-sm font-semibold text-slate-900">
                PDC N° {datos.num_pdc} · {datos.trimestre}° trimestre
              </p>
              <p className="mt-0.5 text-xs text-slate-600">
                Copiamos los años, las áreas, tus datos y las adaptaciones del PDC N°{' '}
                {siguienteDe.num_pdc}. Revisa el número y el trimestre, y en el plan escribe el
                núcleo común nuevo.
              </p>
            </div>
          ) : null}
          <Card>
            <p className="mb-3 text-sm text-slate-600">
              <strong>Aula multigrado (multiaño):</strong> atiendes en la misma aula a dos o más
              años de escolaridad. El plan parte de un núcleo común y la app diferencia la demanda y
              la evidencia de cada año.
            </p>

            <p className="mb-1.5 text-sm font-medium text-slate-700">
              Años de escolaridad que atiendes
            </p>
            <div className="mb-2 flex flex-wrap gap-2">
              {ANIOS_MULTIGRADO.map((a) => (
                <button
                  key={a}
                  type="button"
                  aria-pressed={datos.anios.includes(a)}
                  onClick={() => toggleAnio(a)}
                  className={`rounded-full border px-4 py-2 text-sm font-medium transition-colors
                    ${
                      datos.anios.includes(a)
                        ? 'border-primary bg-primary text-white'
                        : 'border-border bg-card text-slate-600 hover:border-primary/50'
                    }`}
                >
                  {a}
                </button>
              ))}
            </div>

            {datos.anios.length > 0 && (
              <div className="mb-3 grid grid-cols-2 gap-2 sm:grid-cols-3">
                {[...datos.anios].sort().map((a) => (
                  <Input
                    key={a}
                    id={`${idBase}-mat-${a}`}
                    label={`Estudiantes en ${a}`}
                    type="number"
                    min="0"
                    value={datos.matricula?.[a] ?? ''}
                    onChange={(e) =>
                      set({ matricula: { ...datos.matricula, [a]: e.target.value } })
                    }
                  />
                ))}
              </div>
            )}
            <p className="text-xs text-slate-500">
              Referencia 2026: el mínimo rural es de {MIN_ESTUDIANTES_RURAL} estudiantes por año o
              aula multigrado; en población dispersa o de difícil acceso puede funcionar con menos
              mediante justificación distrital.
            </p>
          </Card>

          <Card>
            <p className="mb-1.5 text-sm font-medium text-slate-700">
              Áreas que desarrollas en este PDC
            </p>
            <div className="grid grid-cols-1 gap-2 sm:grid-cols-2">
              {areasDisponibles
                .filter((a) => !sinCatalogo(a))
                .map((a) => (
                  <button
                    key={a}
                    type="button"
                    aria-pressed={datos.areas_iniciales.includes(a)}
                    onClick={() => toggleArea(a)}
                    className={`rounded-xl border-2 p-3 text-left text-sm font-medium transition-colors
                    ${
                      datos.areas_iniciales.includes(a)
                        ? 'border-primary bg-primary/5 text-primary'
                        : 'border-border bg-card text-slate-700 hover:border-primary/40'
                    }`}
                  >
                    {datos.areas_iniciales.includes(a) ? '☑' : '☐'} {a}
                  </button>
                ))}
            </div>
            <AreasSinCatalogo
              disponibles={areasDisponibles}
              elegidas={datos.areas_iniciales}
              onToggle={toggleArea}
            />
          </Card>

          <Card>
            <p className="mb-1.5 text-sm font-medium text-slate-700">
              ¿Cómo presentas los años en el documento?
            </p>
            <div className="mb-3 grid gap-2 sm:grid-cols-2">
              {Object.entries(MODOS_AGRUPAMIENTO).map(([id, m]) => (
                <button
                  key={id}
                  type="button"
                  aria-pressed={datos.modo_agrupamiento === id}
                  onClick={() => set({ modo_agrupamiento: id })}
                  className={`rounded-xl border-2 p-3 text-left transition-colors
                    ${
                      datos.modo_agrupamiento === id
                        ? 'border-primary bg-primary/5'
                        : 'border-border bg-card hover:border-primary/40'
                    }`}
                >
                  <p className="text-sm font-semibold text-slate-900">{m.etiqueta}</p>
                  <p className="text-xs text-slate-500">{m.ayuda}</p>
                </button>
              ))}
            </div>
            {columnas.length > 0 && (
              <p className="text-xs text-slate-500">
                Saldrán {columnas.length} columna{columnas.length === 1 ? '' : 's'}:{' '}
                {columnas.map((c) => c.etiqueta).join(' · ')}
              </p>
            )}
          </Card>

          <Card>
            <div className="grid gap-3 sm:grid-cols-2">
              <div>
                <p className="mb-1.5 text-sm font-medium text-slate-700">Trimestre</p>
                <div className="flex gap-2">
                  {TRIMESTRES.map((t) => (
                    <button
                      key={t}
                      type="button"
                      aria-pressed={Number(datos.trimestre) === t}
                      onClick={() => set({ trimestre: t })}
                      className={`rounded-full border px-4 py-2 text-sm font-medium transition-colors
                        ${
                          Number(datos.trimestre) === t
                            ? 'border-primary bg-primary text-white'
                            : 'border-border bg-card text-slate-600 hover:border-primary/50'
                        }`}
                    >
                      {t}°
                    </button>
                  ))}
                </div>
              </div>
              <Input
                id={`${idBase}-num`}
                label="N° de PDC"
                type="number"
                min="1"
                max="9"
                value={datos.num_pdc}
                onChange={(e) => set({ num_pdc: e.target.value })}
              />
              <Input
                id={`${idBase}-ini`}
                label="Fecha de inicio"
                type="date"
                value={datos.fecha_inicio}
                onChange={(e) => set({ fecha_inicio: e.target.value })}
              />
              <Input
                id={`${idBase}-fin`}
                label="Fecha de conclusión"
                type="date"
                value={datos.fecha_fin}
                onChange={(e) => set({ fecha_fin: e.target.value })}
              />
              <Input
                id={`${idBase}-dis`}
                label="Distrito educativo"
                value={datos.distrito}
                onChange={(e) => set({ distrito: e.target.value })}
              />
              <Input
                id={`${idBase}-ue`}
                label="Unidad educativa"
                value={datos.unidad_educativa}
                onChange={(e) => set({ unidad_educativa: e.target.value })}
              />
              <Input
                id={`${idBase}-mae`}
                label="Maestra/o"
                value={datos.maestro}
                onChange={(e) => set({ maestro: e.target.value })}
              />
              <Input
                id={`${idBase}-dir`}
                label="Director/a"
                value={datos.director}
                onChange={(e) => set({ director: e.target.value })}
              />
            </div>
          </Card>

          {/* Sin PSP: la RM 0001/2026 (Art. 5) hace que el PDC sustituya y
              unifique la intencionalidad del Proyecto Socioproductivo y del
              Plan de Convivencia Pacífica y Armónica. En multigrado esa
              intencionalidad la carga el NÚCLEO COMÚN del paso 2, no un
              instrumento aparte. */}
          <Card>
            <p className="mb-2 text-sm font-medium text-slate-700">Contexto de la unidad</p>
            <div className="grid gap-3 sm:grid-cols-2">
              <Input
                id={`${idBase}-cur`}
                label="Currículo regionalizado"
                value={datos.curriculo_regionalizado}
                onChange={(e) => set({ curriculo_regionalizado: e.target.value })}
              />
              <Input
                id={`${idBase}-len`}
                label="Lenguas de trabajo"
                value={datos.lenguas}
                onChange={(e) => set({ lenguas: e.target.value })}
              />
            </div>
          </Card>

          <div className="flex items-center justify-between gap-3">
            <button
              type="button"
              onClick={limpiarBorrador}
              className="text-xs text-slate-500 hover:underline"
            >
              Descartar y empezar de nuevo
            </button>
            <Button onClick={irAPaso2}>
              <Icono nombre="rayo" /> Continuar al plan
            </Button>
          </div>
        </div>
      ) : (
        <EditorMultigrado
          datos={datos}
          pdc={pdc}
          columnas={columnas}
          ejes={EJES_DIFERENCIACION}
          observaciones={observaciones}
          intentado={intentado}
          armando={armando}
          onChange={setPdc}
          onArmar={armarPlan}
          onVolver={() => setPaso(1)}
          onGuardar={onGuardar}
          onDescargar={onDescargar}
          onVistaPrevia={() => setVistaPreviaAbierta(true)}
          orientacion={orientacion}
          onCambiarOrientacion={cambiarOrientacion}
          necesidadesCuaderno={necesidadesCuaderno}
          autoTraer={false /* nunca solo: puede ser para otro colegio (05-11-2026) */}
          catalogo={catalogo}
          cargandoCatalogo={cargandoCatalogo}
          onTemas={cambiarTemas}
          cuantos={cuantos}
          onCuantos={(n) => {
            recordarCuantos(n)
            setPdc((prev) => ({ ...prev, temasPorPdc: n }))
            if (Object.keys(pdc.porColumna ?? {}).length)
              toast(
                'Vuelve a armar el plan para repartir las semanas con los temas nuevos.',
                'info',
              )
          }}
          objetivosCatalogo={objetivosCatalogo}
          objetivoHolisticoBase={OBJETIVOS_HOLISTICOS.Primaria}
          guardando={guardando}
          descargando={descargando}
          bloqueado={!generarOk && !pdcGuardadoId}
          ilimitado={esIlimitado(profile)}
          avisoCreditos={
            !profile || esIlimitado(profile)
              ? ''
              : pdcGuardadoId
                ? 'Este PDC ya está guardado: re-descargarlo no gasta créditos.'
                : `Guardar es gratis. Descargar este PDC usa ⚡${costoCreditos} ${
                    costoCreditos === 1 ? 'crédito' : 'créditos'
                  } (${materiasEnPlan} ${
                    materiasEnPlan === 1 ? 'materia' : 'materias'
                  }) · tienes ${creditosDe(profile)}`
          }
        />
      )}
      {paso === 2 && yaDescargado && siguiente ? (
        <Card className="flex flex-wrap items-center justify-between gap-3 border-primary/30 bg-primary/5 p-4">
          <p className="text-sm text-slate-700">
            ¿Sigue el <strong>PDC {siguiente.num_pdc}</strong>? Copiamos los años, las áreas, tus
            datos y las adaptaciones; tú pones el núcleo común nuevo.
          </p>
          <Button onClick={irAlSiguiente}>Crear el PDC {siguiente.num_pdc} →</Button>
        </Card>
      ) : null}
      <VistaPreviaDocx
        open={vistaPreviaAbierta}
        onClose={() => setVistaPreviaAbierta(false)}
        datos={vistaPreviaAbierta ? aFormatoMultigrado() : null}
        generarBlob={generarPrevia}
        onConfirmar={() => {
          setVistaPreviaAbierta(false)
          onDescargar()
        }}
        orientacion={orientacion}
        onCambiarOrientacion={cambiarOrientacion}
        titulo="Vista previa del PDC multigrado"
      />
    </div>
  )
}
