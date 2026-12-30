import { useContext, useEffect, useMemo, useRef, useState } from 'react'
import { objetivoParaPdc } from '../lib/poa/poa.js'
import { TourContext } from '../hooks/tourContext.js'
import PreguntasPDC from '../components/nuevo-pdc/PreguntasPDC.jsx'
import PDCListo from '../components/nuevo-pdc/PDCListo.jsx'
import {
  numeroDePaso,
  pasoAnterior,
  PASOS_TERMINAR,
  terminarConPreguntas,
} from '../lib/terminarPDC.js'
import {
  abrirConPreguntas,
  indicePregunta,
  moverPregunta,
  pasosDelAsistente,
  preguntaQueFalta,
  prefiereFormulario,
  recordarFormulario,
  trimestreDeHoy,
} from '../lib/asistentePDC.js'
import { paralelosDe, textoParalelos } from '../lib/cuadernoPDC.js'
import { orientacionPreferida } from '../lib/formatoPreferido.js'
import { guardarOrientacionPreferida } from '../lib/preferenciasQueries.js'
import { useCarga } from '../hooks/useCarga.js'
import { fetchContenidos } from '../lib/catalogoQueries.js'
import {
  NUMEROS_MODULO,
  NUM_PLAN_SEMESTRAL,
  SEMESTRES_GESTION,
  esCeaTecnica,
  modulosDeEtapa,
  nombreDelNumero,
  romanoDelModulo,
  rotuloPeriodo,
  textoSemestre,
} from '../lib/ceaSemestral.js'
import {
  esCeaHumanistica,
  esPrimariaEpja,
  moduloHumanistica,
  modulosHumanistica,
  parDeArea,
  rotuloDocumento,
  semestreDelMif,
} from '../lib/ceaHumanistica.js'
import { fetchPerfilSalida } from '../lib/catalogoQueries.js'
import {
  formatoValido,
  formatosDeNivel,
  orientacionValida,
  puedeElegirOrientacion,
} from '../constants/formatosPDC.js'
import { formatoParaGuardar } from '../lib/formatoGuardado.js'
import {
  admiteSiguiente,
  borradorSiguiente,
  periodoSiguiente,
  rutaDelBorrador,
} from '../lib/siguientePDC.js'
import { useNavigate } from 'react-router-dom'
import { useAuth } from '../hooks/useAuth.js'
import { useRecarga } from '../hooks/recargaContext.js'
import { useAyuda } from '../hooks/ayudaContext.js'
import { usePDC } from '../hooks/usePDC.js'
import { useAbrirSiguientePDC } from '../hooks/useAbrirSiguientePDC.js'
import { proximoPDC, areasDePDC, nombreTrimestre } from '../lib/misPDC.js'
import { esPdcOtro } from '../lib/pdcEsOtro.js'
import { useToast } from '../components/ui/Toast.jsx'
import { areaAFormato, periodosDelArea } from '../lib/pdcFormato.js'
import { validarCoherenciaArea } from '../lib/coherenciaPDC.js'
import {
  adaptarSinInternet,
  agregarProductoIntegrador,
  arregloDe,
  arreglarTodo,
  puedeLlevarIntegrador,
  recursosEnLinea,
} from '../lib/arreglosPDC.js'
import { cargarBancosDeAreas } from '../lib/sentido/index.js'
import {
  agregarUnidadIntegrada,
  puedeLlevarUnidad,
  unidadesParaPdc,
} from '../lib/sentido/unidadIntegrada.js'
import {
  agregarMiniProyecto,
  MARCA_MINI_PROYECTO,
  proyectosDelArea,
  puedeLlevarMiniProyecto,
} from '../lib/sentido/miniProyecto.js'
import {
  claveDelTrimestre,
  proyectoRecordado,
  proyectosDelTrimestre,
  recordarProyecto,
} from '../lib/sentido/miniProyectoDelTrimestre.js'
import { descargarPdf } from '../lib/descargarArchivo.js'
import { siEsVersionVieja } from '../lib/recargaPorVersion.js'
import { CARGA_INICIAL } from '../lib/cargaHoraria.js'
import {
  OBJETIVOS_HOLISTICOS,
  AREAS_POR_NIVEL,
  AREAS_ESPECIALIDAD_POR_NIVEL,
  CARGAS_HORARIAS,
  gradosDe,
  NIVELES,
  NIVEL_ES_MULTIAREA,
  NOMBRE_AREA_POR_NIVEL,
  NUMEROS_PDC,
  TRIMESTRES,
  avisoSinCatalogo,
  sinCatalogo,
} from '../constants/sep.js'
import AreasSinCatalogo from '../components/AreasSinCatalogo.jsx'
import MembreteDelPDC from '../components/MembreteDelPDC.jsx'
import StepIndicator from '../components/StepIndicator.jsx'
import EditorPDCTabla from '../components/EditorPDCTabla.jsx'
import { areaVacia } from '../lib/pdcAreasVacias.js'
import {
  construirSemanasGlobalizado,
  resumenCampos,
  objetivosGlobalizado,
  perfilDeSalida,
} from '../lib/globalizado.js'
import { adaptacionesVacias } from '../lib/adaptacionesVacias.js'
import SelectorOrientacion from '../components/SelectorOrientacion.jsx'
import VistaPreviaPDC from '../components/VistaPreviaPDC.jsx'
import SelectorFormatoPDC from '../components/SelectorFormatoPDC.jsx'
import EvaluacionModal from '../components/EvaluacionModal.jsx'
import Card from '../components/ui/Card.jsx'
import Button from '../components/ui/Button.jsx'
import Input from '../components/ui/Input.jsx'
import Select from '../components/ui/Select.jsx'
import Icono from '../components/ui/Icono.jsx'
import { costoCreditosPDC, creditosDe, esIlimitado, puedeGenerar } from '../lib/planes.js'
import AvisoActivar from '../components/AvisoActivar.jsx'
import { track } from '../lib/analytics.js'
import { esErrorDeVersion } from '../lib/recargaPorVersion.js'
import { leerBorradorLocal } from '../lib/borradorLocal.js'
import { leerNivelInicial, olvidarNivelInicial } from '../lib/registroPasos.js'
import { borrarBorrador, guardarBorrador } from '../lib/pdcBorradoresQueries.js'
import { fetchObjetivosAprendizaje } from '../lib/catalogoQueries.js'
import { useArribaAlCambiarPaso } from '../hooks/useArribaAlCambiarPaso.js'
import { EVENTO_FALTA_ARMAR, areasSinPlan, pdcSinArmar } from '../lib/editorPlan.js'
import {
  identidadPDC,
  MOTIVO_OTRO_PDC,
  porQueEsOtro,
  sigueSiendoElMismo,
  temasDePDC,
} from '../lib/identidadPDC.js'
import { necesidadesDelCuaderno, useCuadernoGuardado } from '../hooks/useNeeDelCuaderno.js'
import { DESTINO_OTRO, conDestino, idsDelCuaderno, tieneCuaderno } from '../lib/pdcsDelCuaderno.js'
import { nombreUnidad } from '../lib/unidadesCuaderno.js'
import { paralelosDelGrado } from '../lib/neeCuaderno.js'
import { PREFIJO_CUADERNO } from '../lib/cuadernoPaquete.js'
import { documentosConElPdc } from '../lib/documentosVinculados.js'
import { CabeceraAzul } from '../components/DisenoH.jsx'
import { BuhoDice } from '../components/buho/Buho.jsx'
import { lineaDelBuho } from '../lib/chatBuho.js'
import { traducirError } from '../lib/traducirError.js'
import { NORMA } from '../lib/normaVigente.js'

// Modalidades que no son el PDC de aula de todos los días. Van detrás de
// «Otras modalidades»: juntas son menos del 5 % de los PDC.
const OTRAS_MODALIDADES = ['BTH', 'CEA', 'Multigrado', 'Modular', 'Especial']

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

function Acordeon({ titulo, abierto, onToggle, children }) {
  return (
    <Card>
      <button
        type="button"
        onClick={onToggle}
        aria-expanded={abierto}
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
  // `zona` se conserva por compatibilidad con borradores y PDC ya guardados; desde
  // 2026-07-21 no afecta la carga horaria de Inicial (25 h/sem en ambas zonas).
  zona: 'urbana',
  periodos_semana: 4,
  // Objetivo General del POA del centro. En CEA encabeza la planificación
  // modular junto al objetivo holístico del módulo; en Regular va sólo si el
  // maestro recibió el del director (lib/poa/poa.js).
  objetivo_poa: '',
  // Los que pide la planificación SEMESTRAL POR MÓDULOS de la Guía Metodológica
  // y que no existen en el PDC de Regular. Los escribe el facilitador: salen del
  // diagnóstico de su centro, no del catálogo.
  objetivo_holistico_anual: '',
  // La columna «Actividades articuladas al POA». La clave conserva el nombre
  // viejo para no perder lo escrito en borradores ya guardados.
  actividades_psp: '',
  tema_generador: '',
  producto_modulo: '',
  // «Tiempo» en la modular es el mes en que se desarrolla; en la de aula/taller
  // es la duración. El ejemplo del centro pone «FEBRERO» y «Abril».
  tiempo_modulo: '',
  semestre: '',
  modulo_numero: '',
  fecha_inicio: '',
  fecha_fin: '',
  distrito: '',
  unidad_educativa: '',
  director: '',
  maestro: '',
}

const PDC_INICIAL = { areas: [], adaptaciones: adaptacionesVacias() }

const STORAGE_KEY = 'edumaestro:borrador-pdc'

// Lo que ya no es corregir (lib/identidadPDC.js): se avisa antes de cobrar.
const CAMBIO_GRANDE =
  'Otro maestro, otra unidad educativa o la mayoría de los temas nuevos ya cuentan como otro PDC.'

// Sanea el `grado` de un borrador para que coincida con el catálogo ('1°'..'6°').
// Borradores viejos guardaban "1° A" o solo "B" en grado, lo que rompía la
// búsqueda del catálogo. Separamos el número (grado) del paralelo.
const sanearGrado = (d) => {
  if (!d) return d
  const grados = gradosDe(d.nivel, d.areas_iniciales?.[0] ?? d.area)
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

/**
 * El grado como va en el documento: «4° A», o «4° A, B y C» si el PDC es para
 * varios paralelos (05-10-2026: un mismo plan para todos los paralelos del
 * grado; el cuaderno lo usa en cada uno). Lo que no se reconoce como paralelos
 * se deja tal cual.
 */
function gradoConParalelo(d) {
  const texto = String(d?.paralelo ?? '').trim()
  if (!texto) return d.grado
  const lista = paralelosDe(`1° ${texto}`)
  return `${d.grado} ${lista.length ? textoParalelos(lista) : texto}`
}

export default function NuevoPDC() {
  const { user, profile, refreshProfile } = useAuth()
  const { savePDC, updatePDC, pdcs, fetchPDCs } = usePDC()
  const abrirSiguientePDC = useAbrirSiguientePDC()
  // El PDC que le toca según sus PDC guardados (el mismo cálculo que el Inicio).
  const toca = useMemo(() => proximoPDC(pdcs), [pdcs])
  const { toast, confirmar } = useToast()

  // Las hojas aparte (mini proyecto, unidad integrada, oficios) se bajaban con
  // `doc.save()` de jsPDF (30-12-2026, «no pude descargar el mini proyecto»).
  // Ese camino no mira si el toque sigue vigente: entre el toque y la hoja lista
  // se carga la librería del PDF, y en el celular Chrome bloquea en silencio la
  // descarga sin toque, sobre todo si ya se bajó el Word en la misma pantalla.
  // Por `descargarPdf` sale «Tu archivo está listo» con su botón; y si algo
  // falla, el maestro lo ve en vez de quedarse tocando un botón mudo.
  const bajarHoja = async (armar) => {
    try {
      const hoja = await armar()
      if (hoja) descargarPdf(hoja.doc, hoja.nombre)
    } catch (e) {
      if (siEsVersionVieja(e, { avisar: (m) => toast(m, 'info') })) return
      console.error(e)
      toast('No se pudo preparar la hoja. Revisa tu internet y vuelve a tocar el botón.', 'error')
    }
  }
  const navigate = useNavigate()
  const { abrirRecarga } = useRecarga()
  const { abrirAyuda } = useAyuda()

  // El borrador se lee UNA vez como estado inicial (inicializador perezoso):
  // sin efecto de restauración no hay parpadeo del formulario vacío ni
  // setState síncrono en un efecto. leerBorradorLocal valida JSON y vigencia.
  const [borradorInicial] = useState(() => {
    const b = leerBorradorLocal(STORAGE_KEY)
    return b?.datos && b?.pdc ? b : null
  })

  const [paso, setPaso] = useState(1)

  useArribaAlCambiarPaso(paso)
  // Formato de salida del .docx. Arranca en el de siempre de cada nivel,
  // así que quien no toque nada recibe exactamente lo que ya recibía.
  const [formatoSalida, setFormatoSalida] = useState(borradorInicial?.formato ?? null)
  // Cómo va la hoja. Se elige en la VISTA PREVIA y no aquí: a diferencia del
  // formato, no decide qué se llena —es el mismo documento— así que el sitio
  // donde sirve es aquel donde se ve girar la hoja, justo antes de descargar.
  const [orientacion, setOrientacion] = useState(
    orientacionPreferida() ?? borradorInicial?.orientacion ?? 'vertical',
  )
  // Elegir la hoja aquí cambia la de TODOS los PDC (formatoPreferido.js).
  const cambiarOrientacion = (valor) => {
    setOrientacion(valor)
    guardarOrientacionPreferida(user?.id, valor)
      .then(() => refreshProfile?.())
      .catch(() => {})
  }
  // Quien viene de crear su cuenta ya dijo dónde enseña (/bienvenida): el
  // primer PDC arranca en ese nivel en vez de en Primaria. Se lee aquí y se
  // olvida en un efecto: el inicializador corre dos veces en modo estricto.
  const [nivelDeBienvenida] = useState(leerNivelInicial)
  useEffect(() => {
    if (nivelDeBienvenida) olvidarNivelInicial()
  }, [nivelDeBienvenida])
  const [datos, setDatos] = useState(() => {
    if (borradorInicial) return sanearGrado(borradorInicial.datos)
    if (['Inicial', 'Secundaria'].includes(nivelDeBienvenida)) {
      return {
        ...DATOS_INICIALES,
        nivel: nivelDeBienvenida,
        grado: gradosDe(nivelDeBienvenida)[0] ?? '1°',
        trimestre: trimestreDeHoy(),
      }
    }
    return { ...DATOS_INICIALES, trimestre: trimestreDeHoy() }
  })
  const [pdc, setPdc] = useState(() =>
    borradorInicial ? { adaptaciones: adaptacionesVacias(), ...borradorInicial.pdc } : PDC_INICIAL,
  )
  // Los bancos de «¿Para qué me sirve?» se bajan por área; al llegar, se
  // vuelve a dibujar para que la vista previa y el editor ya los muestren.
  const [, setBancosListos] = useState(0)
  const nombresDeAreas = pdc.areas.map((a) => a.area).join('|')
  useEffect(() => {
    let vivo = true
    cargarBancosDeAreas(
      nombresDeAreas.split('|').map((area) => ({ area })),
      { nivel: datos.nivel },
    )
      .then(() => vivo && setBancosListos((n) => n + 1))
      .catch(() => {})
    return () => {
      vivo = false
    }
  }, [nombresDeAreas, datos.nivel])
  const [areaActiva, setAreaActiva] = useState(0)
  const [acordeonEst, setAcordeonEst] = useState(false)
  const [guardando, setGuardando] = useState(false)
  const [descargando, setDescargando] = useState(false)
  // «Quitarlo sólo en este PDC»: no toca el membrete guardado en el Perfil.
  const [sinMembrete, setSinMembrete] = useState(false)
  // Blanco y negro o a color para ESTE PDC; parte de lo elegido en Perfil.
  const [colorPdc, setColorPdc] = useState(null)
  // BTH, CEA, multigrado, modular y especial suman menos del 5 % de los PDC:
  // quedan detrás de un toque para no llenar de siglas la primera decisión.
  const [verOtrasModalidades, setVerOtrasModalidades] = useState(false)
  const [entrandoEditor, setEntrandoEditor] = useState(false)
  const [error, setError] = useState('')
  // El siguiente PDC llega como borrador pero no es «un PDC sin terminar»: no se
  // ofrece descartarlo y el N° se sigue sugiriendo con el historial a la vista.
  const [borradorRestaurado, setBorradorRestaurado] = useState(
    !!borradorInicial && !borradorInicial.siguienteDe,
  )
  const [siguienteDe, setSiguienteDe] = useState(borradorInicial?.siguienteDe ?? null)
  // Tras descargar se ofrece el PDC que sigue.
  const [yaDescargado, setYaDescargado] = useState(false)
  const [vistaPreviaAbierta, setVistaPreviaAbierta] = useState(false)
  // Con la vista previa abierta se traen ya las hojas aparte: así el toque en
  // «Hoja aparte» arma el PDF al instante, con el toque todavía vigente, y en el
  // celular la descarga sale directa en vez de pedir un segundo toque.
  useEffect(() => {
    if (!vistaPreviaAbierta) return
    const t = setTimeout(() => {
      import('../lib/sentido/fichaMiniProyectoPdf.js').catch(() => {})
      import('../lib/sentido/fichaUnidadIntegradaPdf.js').catch(() => {})
    }, 1500)
    return () => clearTimeout(t)
  }, [vistaPreviaAbierta])
  // «Revisa antes de descargar»: lo que la revisión de coherencia marca y se
  // puede arreglar sin preguntar se arregla con un toque desde la vista previa.
  // Se aplica sobre el área DEL EDITOR, así que el arreglo queda en el borrador
  // y en el PDC guardado, no sólo en el documento de esta descarga.
  const opcionesArreglo = (a) => ({
    periodosSemana: periodosDelArea(a, {
      nivel: datos.nivel,
      grado: datos.grado,
      periodosSemana: datos.periodos_semana,
    }),
  })
  const etiquetaArreglo = (idx, obs) => {
    const a = pdc.areas[idx]
    return a ? (arregloDe(obs, a, opcionesArreglo(a))?.etiqueta ?? null) : null
  }
  const onArreglar = (idx, obs) =>
    setPdc((prev) => ({
      ...prev,
      areas: prev.areas.map((a, i) => {
        if (obs) return i === idx ? (arregloDe(obs, a, opcionesArreglo(a))?.aplicar(a) ?? a) : a
        const ctx = {
          nivel: datos.nivel,
          grado: datos.grado,
          periodosSemana: datos.periodos_semana,
        }
        const opciones = opcionesArreglo(a)
        const observaciones = validarCoherenciaArea(areaAFormato(a, ctx), opciones)
        return arreglarTodo(a, observaciones, opciones)
      }),
    }))
  const [evaluacionAbierta, setEvaluacionAbierta] = useState(false)
  // Id del PDC ya guardado para este borrador. Evita re-contar el cupo free al
  // guardar/descargar el MISMO PDC más de una vez (se cuenta una sola vez).
  const [idGuardado, setPdcGuardadoId] = useState(borradorInicial?.pdcGuardadoId ?? null)
  // Qué PDC es el que se guardó (curso, trimestre, N°, materias). Si el maestro
  // lo cambia después de descargar, ya es otro documento: se guarda aparte y
  // cobra, en vez de pisar el anterior en su historial. Ver identidadPDC.js.
  const [identidadGuardada, setIdentidadGuardada] = useState(() =>
    borradorInicial?.pdcGuardadoId
      ? (borradorInicial.identidadGuardada ?? identidadPDC(sanearGrado(borradorInicial.datos)))
      : null,
  )
  // El PDC a medias vive en la cuenta del maestro, gratis: así lo sigue desde
  // el celular o la computadora. Sólo entra al historial —y cobra— al descargar.
  const [borradorId, setBorradorId] = useState(borradorInicial?.borradorId ?? null)
  // Abierto desde el cuaderno para corregir uno de sus PDC (lib/pdcsDelCuaderno.js).
  const [desdeCuaderno] = useState(Boolean(borradorInicial?.desdeCuaderno))
  // Con preguntas, una por pantalla (lib/asistentePDC.js), salvo que el maestro
  // prefiera el formulario, venga a corregir uno guardado o siga la guía en vivo
  // (que señala los campos del formulario).
  const guiaEnVivo = useContext(TourContext)
  const [modoPreguntas, setModoPreguntas] = useState(() =>
    abrirConPreguntas({
      prefiereFormulario: prefiereFormulario(),
      hayBorrador: Boolean(borradorInicial?.siguienteDe || borradorInicial?.pdcGuardadoId),
      guiaActiva: false,
    }),
  )
  const [guardandoBorrador, setGuardandoBorrador] = useState(false)
  // El PDC con preguntas sigue después de «¿Qué PDC te toca?» (lib/terminarPDC.js):
  // 'temas' → 'sumar' → 'listo'. `null` = el editor entero, como siempre.
  const [terminar, setTerminar] = useState(null)
  // true cuando el docente eligió el N° de PDC a mano: deja de autosugerirse.
  const [numPdcTocado, setNumPdcTocado] = useState(false)

  // Los estudiantes con necesidades que el maestro anotó en su cuaderno para
  // este curso: la sección de adaptaciones ofrece traerlos (sin nombres).
  //
  // Sólo si el PDC es para SUS cursos (pedido del usuario, 05-11-2026): «cuando
  // creo nuevos planes de clase a veces no son para mi colegio, son para
  // terceros, y automáticamente se carga la lista». Con cuaderno, se pregunta
  // primero para quién es; sin respuesta, no se trae nada.
  const cuadernoGuardado = useCuadernoGuardado(profile?.id)
  const conCuaderno = tieneCuaderno(cuadernoGuardado)
  // La unidad educativa que el maestro tiene abierta en su cuaderno.
  const unidadDelCuaderno = conCuaderno ? (cuadernoGuardado?.unidades?.activa ?? 'u1') : null
  const paraMisCursos = datos.destino === 'mios'
  const cuadernoParaEste = paraMisCursos ? cuadernoGuardado : null
  const necesidadesCuaderno = necesidadesDelCuaderno(cuadernoParaEste, {
    nivel: datos.nivel,
    grado: datos.grado,
    paralelo: datos.paralelo,
    fechaInicio: datos.fecha_inicio,
    fechaFin: datos.fecha_fin,
  })

  // Un PDC para todos los paralelos del grado, solo (05-10-2026: «que de forma
  // automática sólo se elabore un PDC para todos los paralelos de un mismo
  // curso»). Si el cuaderno tiene 4° A, B y C y el paralelo está vacío —o es el
  // que se puso solo para otro grado—, se propone «A, B y C». Un paralelo
  // elegido a mano (o el de un PDC que se está corrigiendo) no se toca.
  const paralelosCuaderno = paralelosDelGrado(cuadernoParaEste, {
    nivel: datos.nivel,
    grado: datos.grado,
  })
  const paraTodos = paralelosCuaderno.length > 1 ? textoParalelos(paralelosCuaderno) : ''
  const [paraleloPuesto, setParaleloPuesto] = useState(null)
  if (paraTodos && paraTodos !== paraleloPuesto) {
    setParaleloPuesto(paraTodos)
    if (!String(datos.paralelo ?? '').trim() || datos.paralelo === paraleloPuesto)
      setDatos((prev) => ({ ...prev, paralelo: paraTodos }))
  }
  const unoPorParalelo = paralelosDe(`1° ${datos.paralelo ?? ''}`).length === 1

  // Cuántos abren «Nuevo PDC». Sin esto no había forma de saber cuántos se
  // quedaban en el paso 1: el primer evento del embudo era llegar al editor.
  useEffect(() => {
    track('pdc_nuevo_abierto')
  }, [])

  // Con los temas: cambiar la mayoría ya es otro plan (lib/identidadPDC.js).
  const identidadActual = identidadPDC(datos, undefined, temasDePDC(pdc))
  const mismoQueElGuardado =
    idGuardado && sigueSiendoElMismo(identidadGuardada, identidadActual) ? idGuardado : null
  // Un PDC que usa el cuaderno sólo se corrige desde el cuaderno (05-11-2026):
  // abierto por fuera, lo que se guarde es un PDC nuevo y el del cuaderno no
  // se toca. Ver lib/pdcsDelCuaderno.js.
  const delCuadernoProtegido =
    !!mismoQueElGuardado &&
    !desdeCuaderno &&
    idsDelCuaderno(cuadernoGuardado).has(String(mismoQueElGuardado))
  const pdcGuardadoId = delCuadernoProtegido ? null : mismoQueElGuardado
  // Ya se descargó uno, pero lo que hay en pantalla es otro PDC.
  const esOtroPdc = !!idGuardado && !mismoQueElGuardado

  // Auto-guardado debounced
  useEffect(() => {
    if (!datos.areas_iniciales?.length) return
    const t = setTimeout(() => {
      localStorage.setItem(
        STORAGE_KEY,
        JSON.stringify({
          datos,
          pdc,
          pdcGuardadoId: idGuardado,
          identidadGuardada,
          borradorId,
          ...(desdeCuaderno ? { desdeCuaderno: true } : {}),
          ts: Date.now(),
        }),
      )
    }, 1000)
    return () => clearTimeout(t)
  }, [datos, pdc, idGuardado, identidadGuardada, borradorId, desdeCuaderno])

  // Prellenar desde el perfil (solo campos vacíos, sin pisar lo editado).
  // Patrón oficial "ajustar estado cuando cambia una prop" durante el render:
  // https://react.dev/learn/you-might-not-need-an-effect
  const [prevProfile, setPrevProfile] = useState(null)
  if (profile && profile !== prevProfile) {
    setPrevProfile(profile)
    setDatos((prev) => ({
      ...prev,
      distrito: prev.distrito || profile.distrito || '',
      unidad_educativa: prev.unidad_educativa || profile.unidad_educativa || '',
      maestro: prev.maestro || profile.nombre_completo || '',
      // El objetivo del POA que mandó el director (lib/poa/poa.js): sólo si
      // el campo está vacío, para no pisar lo que el maestro ya escribió.
      objetivo_poa: prev.objetivo_poa || objetivoParaPdc(profile.id),
    }))
  }

  // Historial del docente: se usa para autosugerir el N° de PDC.
  useEffect(() => {
    fetchPDCs({ userId: user?.id })
  }, [fetchPDCs, user?.id])

  // PDCs previos del mismo nivel·grado·trimestre (el grado guardado puede
  // incluir paralelo: "1° A" → startsWith).
  const pdcsDelContexto = pdcs.filter(
    (p) =>
      p.nivel === datos.nivel &&
      String(p.trimestre) === String(datos.trimestre) &&
      String(p.grado).startsWith(datos.grado),
  )

  // El mini proyecto es uno por trimestre: si otro PDC de este trimestre ya lo
  // nombra (o se eligió en este equipo), se propone ése y no otro según los
  // temas de este PDC. Ver lib/sentido/miniProyectoDelTrimestre.js.
  const miniDelTrimestre = (() => {
    if (!vistaPreviaAbierta) return null
    const area = pdc.areas.find((x) => proyectosDelArea(x, { nivel: datos.nivel }).length)
    if (!area) return null
    const clave = claveDelTrimestre({ ...datos, area: area.area })
    const r = proyectosDelTrimestre(area, {
      nivel: datos.nivel,
      previos: pdcsDelContexto,
      numPdc: datos.num_pdc,
      recordado: proyectoRecordado(clave),
    })
    return { ...r, area, clave }
  })()

  // Autosugerir el N° de PDC: el siguiente al mayor ya guardado en ese contexto.
  // Solo mientras el docente no lo elija a mano ni venga de un borrador, y NUNCA
  // con este PDC ya guardado: al volver a «Datos básicos» para corregir algo
  // tras descargar, el propio PDC recién guardado contaba como «el mayor», el
  // N° saltaba de 1 a 2 y la siguiente descarga lo tomaba por otro PDC: cobraba
  // otro crédito y guardaba un PDC 2 que no existía (desde el 25-09-2026, cuando
  // se empezó a distinguir un PDC de otro; lo destapó el E2E, 30-09-2026).
  // Estado derivado ajustado durante el render (no en un efecto): converge
  // porque tras el setDatos, num_pdc === valido y la condición deja de cumplirse.
  if (!numPdcTocado && !borradorRestaurado && !idGuardado && paso === 1) {
    const numeros = esCeaTecnica(datos)
      ? NUMEROS_MODULO
      : esCeaHumanistica(datos)
        ? modulosHumanistica(datos.areas_iniciales[0], datos.grado).map((m) => m.num)
        : NUMEROS_PDC
    const usados = pdcsDelContexto
      .map((p) => Number(p.num_pdc))
      .filter((n) => Number.isFinite(n) && n !== NUM_PLAN_SEMESTRAL)
    const sugerido = usados.length > 0 ? Math.max(...usados) + 1 : 1
    const valido = numeros.includes(sugerido) ? sugerido : numeros[numeros.length - 1]
    if (datos.num_pdc !== valido) setDatos((prev) => ({ ...prev, num_pdc: valido }))
  }

  // Inicial arma su PDC integrado (tabla oficial de 5 columnas) al exportar; la
  // selección de campos/temas usa el editor normal (multi-área).
  const esInicial = datos.nivel === 'Inicial'
  const esMultiarea = NIVEL_ES_MULTIAREA[datos.nivel] ?? false
  const nombreSingular = NOMBRE_AREA_POR_NIVEL[datos.nivel] ?? 'Área'
  // Las áreas sin contenidos (Lengua Originaria) van al margen, no en la lista.
  const todasLasAreas = AREAS_POR_NIVEL[datos.nivel] ?? []
  const areasDelNivel = todasLasAreas.filter((a) => !sinCatalogo(a))
  const areasSinContenidos = todasLasAreas.filter(sinCatalogo)
  // Troncales y especialidad se muestran en grupos separados porque es la
  // división habitual (las troncales las lleva el maestro de aula, las de
  // especialidad un especialista), pero NO se excluyen entre sí: en muchas
  // unidades —sobre todo rurales y pequeñas— el mismo maestro dicta las
  // troncales y además Educación Física o Música. El docente arma su PDC
  // según su carga real y todo sale en un solo documento.
  const especialidades = AREAS_ESPECIALIDAD_POR_NIVEL[datos.nivel] ?? []
  const esEspecialidad = (a) => especialidades.includes(a)
  const troncales = areasDelNivel.filter((a) => !esEspecialidad(a))
  const hayEspecialidades = especialidades.length > 0
  const setDato = (campo) => (e) => setDatos({ ...datos, [campo]: e.target.value })

  // CEA técnico (06-10-2026): semestre de la gestión y módulo en vez de
  // trimestre y N° de PDC (lib/ceaSemestral.js, docs/CEA-PLAN-SEMESTRAL.md).
  const ceaTecnica = esCeaTecnica(datos)
  const carreraCEA = datos.areas_iniciales[0] ?? ''
  const { data: modulosCEA, loading: cargandoModulos } = useCarga(
    ceaTecnica && carreraCEA ? `cea-mod:${carreraCEA}|${datos.grado}` : null,
    async () =>
      modulosDeEtapa(
        await fetchContenidos({
          nivel: 'CEA',
          area: carreraCEA,
          grado: datos.grado,
          trimestre: [1, 2, 3],
        }),
      ),
  )
  // La humanística (06-10-2026): sus módulos vienen de los Planes y Programas
  // (lib/ceaHumanisticaDatos.js), no hay que pedirlos a la base.
  const ceaHumanistica = esCeaHumanistica(datos)
  const ceaPorModulo = ceaTecnica || ceaHumanistica
  const modulosHum = ceaHumanistica ? modulosHumanistica(carreraCEA, datos.grado) : []
  const irAlPlanSemestral = () => {
    try {
      localStorage.setItem(
        'edumaestro:borrador-cea-semestral',
        JSON.stringify({
          datos: {
            ...(ceaHumanistica
              ? {
                  formacion: 'humanistica',
                  carrera: '',
                  par: parDeArea(carreraCEA)?.id,
                  semestreEtapa: esPrimariaEpja(datos.grado) ? semestreDelMif(datos.num_pdc) : 1,
                }
              : { formacion: 'tecnica', carrera: carreraCEA }),
            etapa: datos.grado,
            semestre: Number(datos.trimestre) === 2 ? 2 : 1,
            distrito: datos.distrito,
            unidad_educativa: datos.unidad_educativa,
            director: datos.director,
            maestro: datos.maestro,
            objetivoPOA: datos.objetivo_poa,
          },
          ts: Date.now(),
        }),
      )
    } catch {
      /* sin almacenamiento: la página abre vacía */
    }
    navigate('/plan-semestral-cea')
  }

  const toggleAreaInicial = (area) => {
    const ya = datos.areas_iniciales.includes(area)
    const nuevas = ya
      ? datos.areas_iniciales.filter((a) => a !== area)
      : [...datos.areas_iniciales, area]
    setDatos({ ...datos, areas_iniciales: nuevas })
  }

  // Casilla de un área (multi-área). Helper para no duplicar el markup entre los
  // grupos "troncales" y "especialidad".
  const botonArea = (a) => {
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
  }

  const cambiarNivel = (nivel) => {
    // "Mod." = Modalidad de Atención Modular Multigrado (Secundaria): tiene su
    // propio flujo (campo → áreas → años múltiples → rote).
    if (nivel === 'Modular') {
      navigate('/nuevo-pdc-modular')
      return
    }
    // "Esp." = Ámbito de Educación Especial (Guía Metodológica 2026): flujo
    // propio (área de atención → nivel del currículo específico → áreas).
    if (nivel === 'Especial') {
      navigate('/nuevo-pdc-especial')
      return
    }
    // "Multi." = aula multigrado (multiaño) de Primaria: un maestro con varios
    // años en la misma aula. Flujo propio (años → áreas → núcleo común).
    if (nivel === 'Multigrado') {
      navigate('/nuevo-pdc-multigrado')
      return
    }
    const grados = gradosDe(nivel, datos.areas_iniciales?.[0] ?? datos.area)
    const grado = grados.includes(datos.grado) ? datos.grado : (grados[0] ?? '')
    setDatos({ ...datos, nivel, areas_iniciales: [], grado })
    setPdc({ areas: [], adaptaciones: adaptacionesVacias() })
    setAreaActiva(0)
    setPdcGuardadoId(null) // cambiar de nivel = PDC nuevo → vuelve a contar
  }

  const irAPaso2 = async ({ guiado = false } = {}) => {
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
    if (conCuaderno && !datos.destino) {
      setError('Elige arriba para quién es este PDC: para tus cursos o para otra persona.')
      return
    }
    setError('')
    setEntrandoEditor(true)
    // Sincronizar pdc.areas con las áreas elegidas, preservando trabajo previo
    const yaExisten = pdc.areas.map((a) => a.area)
    const conservar = pdc.areas.filter((a) => datos.areas_iniciales.includes(a.area))
    const nuevosNombres = datos.areas_iniciales.filter((a) => !yaExisten.includes(a))
    // Pre-cargar un objetivo de aprendizaje por defecto (editable) en cada área
    // nueva. Así un PDC multi-área no se bloquea al descargar por «falta objetivo»
    // en un área que el docente aún no abrió; puede cambiarlo con «Elegir el
    // objetivo». Best-effort: si el catálogo no lo tiene, queda en null.
    const nuevas = await Promise.all(
      nuevosNombres.map(async (a) => {
        const base = areaVacia(a)
        try {
          const objs = await fetchObjetivosAprendizaje({
            nivel: datos.nivel,
            area: a,
            grado: datos.grado,
            trimestre: Number(datos.trimestre),
          })
          if (objs[0]) base.objetivo = objs[0]
        } catch {
          // sin objetivo por defecto: el docente lo elige a mano
        }
        return base
      }),
    )
    setPdc({ ...pdc, areas: [...conservar, ...nuevas] })
    setAreaActiva(0)
    setEntrandoEditor(false)
    setSiguienteDe(null)
    const conPreguntasHastaElWord =
      guiado === true &&
      terminarConPreguntas({
        modoPreguntas,
        guiaActiva: guiaEnVivo?.activo,
        pdcGuardado: idGuardado,
      })
    setTerminar(conPreguntasHastaElWord ? 'temas' : null)
    setPaso(2)
    track('pdc_paso2', { nivel: datos.nivel, con_preguntas: conPreguntasHastaElWord })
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
    // El PDC ya está en el historial: el borrador de la cuenta sobra.
    if (borradorId) {
      borrarBorrador(borradorId).catch(() => {})
      setBorradorId(null)
    }
    setDatos({ ...DATOS_INICIALES, trimestre: trimestreDeHoy() })
    setPdc(PDC_INICIAL)
    setAreaActiva(0)
    setPdcGuardadoId(null)
    setPaso(1)
    setBorradorRestaurado(false)
  }

  // Perfiles de salida del catálogo, uno por área. Sólo se piden cuando el
  // formato los va a usar: son ~900 caracteres por área y no hacen falta en A.
  // Vienen a nivel de área (`grado` nulo en cat_perfiles_salida), así que no se
  // consulta por grado.
  const formatoActual = formatoValido(formatoSalida, datos.nivel)
  // La de la cuenta manda: todos los PDC con la misma hoja (formatoPreferido.js).
  const orientacionActual = orientacionValida(
    orientacionPreferida() ?? profile?.formato_pdc ?? orientacion,
    datos.nivel,
  )
  const areasDelPdc = pdc.areas.map((a) => a.area).filter(Boolean)
  const clavePerfiles =
    formatoActual === 'perfiles' && areasDelPdc.length
      ? // El grado va en la clave: el perfil es POR AÑO, y sin él 1° y 6°
        // compartirían el que se hubiera cargado primero.
        `perfiles:${datos.nivel}:${datos.grado}:${areasDelPdc.join('|')}`
      : null
  const { data: perfilesPorArea } = useCarga(clavePerfiles, async () => {
    const pares = await Promise.all(
      areasDelPdc.map(async (area) => [
        area,
        await fetchPerfilSalida({ nivel: datos.nivel, area, grado: datos.grado }),
      ]),
    )
    return Object.fromEntries(pares)
  })

  const MESES = [
    'ENERO',
    'FEBRERO',
    'MARZO',
    'ABRIL',
    'MAYO',
    'JUNIO',
    'JULIO',
    'AGOSTO',
    'SEPTIEMBRE',
    'OCTUBRE',
    'NOVIEMBRE',
    'DICIEMBRE',
  ]

  /** El mes de una fecha ISO, en mayúsculas, como lo escribe el documento del CEA. */
  function mesDe(fecha) {
    const m = /^(\d{4})-(\d{2})/.exec(String(fecha || ''))
    return m ? MESES[Number(m[2]) - 1] || '' : ''
  }

  /**
   * El momento de PRODUCCIÓN del plan, que describe lo que el participante
   * produce. Es lo que el documento de un CEA pone en la columna «Producto».
   * El catálogo los guarda en el orden Práctica · Teoría · Producción · Valoración.
   */
  function produccionDelPlan(areas) {
    for (const a of areas ?? []) {
      for (const s of a.semanas ?? []) {
        const partes = String(s?.momentos || '').split(String.fromCharCode(10, 10))
        if (partes[2]?.trim()) return partes[2].trim()
      }
    }
    return ''
  }

  // ── Conversión al formato esperado por docxGenerator (lib compartida) ──
  const aFormatoPDC = () => {
    const gradoDoc = gradoConParalelo(datos)
    // La carga horaria del área decide cuántos criterios de evaluación entran
    // en el documento (ver cupoCriterios): el grado va sin paralelo, que es
    // como lo conoce la tabla de carga oficial.
    const contextoArea = {
      nivel: datos.nivel,
      grado: datos.grado,
      periodosSemana: datos.periodos_semana,
    }
    // El formato elegido manda: Inicial puede salir en la tabla globalizada (C,
    // su formato de siempre) o en la de 6 columnas como el resto de niveles.
    const formatoElegido = formatoActual
    // Inicial los tiene en constantes y POR GRADO (perfilesInicial.js); Primaria
    // y Secundaria en cat_perfiles_salida, a nivel de área.
    const perfilDeArea = (area) =>
      esInicial ? perfilDeSalida(area, datos.grado) : (perfilesPorArea?.[area] ?? '')
    if (esInicial && formatoElegido === 'globalizado') {
      // Inicial → tabla oficial de 5 columnas. Regla: 1 campo = 4 semanas (sus
      // temas); varios campos = 1 semana por campo. Reusa la selección normal.
      const semanasGlobalizado = construirSemanasGlobalizado(pdc.areas, datos.grado)
      const { holistico, periodo } = objetivosGlobalizado(pdc.areas)
      const unir = (k) => [...new Set(semanasGlobalizado.flatMap((s) => s.criterios[k]))]
      const criterios = { ser: unir('ser'), saber: unir('saber'), hacer: unir('hacer') }
      const semanasCompat = semanasGlobalizado.map((s) => ({
        contenido: s.contenido,
        momentos: s.momentos,
        recursos: s.recursos,
        periodos: s.periodos,
      }))
      return {
        ...datos,
        grado: gradoDoc,
        area: pdc.areas.length === 1 ? pdc.areas[0].area : 'Educación Inicial (integrado)',
        // Campos elegidos, para la fila "Campo(s)" de datos referenciales.
        campos: pdc.areas.map((a) => a.area).join(' / '),
        esGlobalizado: true,
        objetivoHolistico: holistico,
        objetivoPeriodo: periodo,
        semanasGlobalizado, // lo que consume la tabla oficial
        camposGlobalizado: resumenCampos(semanasGlobalizado),
        objetivoAprendizaje: periodo,
        semanas: semanasCompat,
        criterios,
        orientacion: orientacionActual,
        // compat: evaluación y revisión de coherencia
        areas: pdc.areas.map((a) => areaAFormato(a, contextoArea)),
        adaptaciones: pdc.adaptaciones ?? adaptacionesVacias(),
        // Las actividades de fortalecimiento van en su propio apartado del documento.
        fortalecimiento: pdc.fortalecimiento ?? [],
        pruebas: pdc.pruebas ?? null,
      }
    }
    // Camino comun (Primaria, Secundaria e Inicial en formato A o B).
    const areasFormato = pdc.areas.map((a) => areaAFormato(a, contextoArea))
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
      grado: gradoConParalelo(datos),
      area: primera.area, // retrocompatibilidad
      // El holístico ahora es por área (viaja en `areas`); este nivel-PDC es
      // sólo respaldo para la ruta de una sola área / retrocompatibilidad.
      objetivoHolistico: primera.objetivoHolistico || (OBJETIVOS_HOLISTICOS[datos.nivel] ?? ''),
      objetivoAprendizaje: primera.objetivoAprendizaje,
      semanas: primera.semanas,
      criterios: primera.criterios,
      areas:
        formatoElegido === 'perfiles'
          ? areasFormato.map((a) => ({ ...a, perfilSalida: perfilDeArea(a.area) }))
          : areasFormato,
      adaptaciones: pdc.adaptaciones ?? adaptacionesVacias(),
      // Las actividades de fortalecimiento van en su propio apartado del documento.
      fortalecimiento: pdc.fortalecimiento ?? [],
      pruebas: pdc.pruebas ?? null,
      // El objetivo del POA: siempre en la planificación de CEA; en Regular sólo
      // si el maestro lo tiene (llega con el enlace del director, lib/poa/poa.js).
      objetivoPOA: datos.objetivo_poa || '',
      objetivoHolisticoAnual: datos.objetivo_holistico_anual || '',
      actividadesPSP: datos.actividades_psp || '',
      temaGenerador: datos.tema_generador || '',
      // Producto y Tiempo se DERIVAN cuando el facilitador no los escribe, para
      // que la planificación no salga con columnas en blanco:
      //   · el producto del módulo es lo que describe el momento de PRODUCCIÓN
      //     («elaboramos el recetario…»), que es exactamente lo que el documento
      //     del centro pone en esa columna;
      //   · el tiempo es el mes en que arranca el módulo, como en el ejemplo
      //     («FEBRERO»).
      // Lo que escriba el maestro manda siempre.
      productoModulo: datos.producto_modulo || produccionDelPlan(areasFormato),
      tiempoModulo: datos.tiempo_modulo || mesDe(datos.fecha_inicio),
      semestreTexto:
        datos.semestre ||
        (esCeaTecnica(datos) || esCeaHumanistica(datos) ? textoSemestre(datos.trimestre) : ''),
      moduloTexto:
        datos.modulo_numero ||
        (esCeaTecnica(datos)
          ? `MÓDULO ${romanoDelModulo(datos.grado, datos.num_pdc)}`
          : esCeaHumanistica(datos)
            ? rotuloDocumento(
                moduloHumanistica(datos.areas_iniciales[0], datos.grado, datos.num_pdc),
              )
            : ''),
      // Carga horaria REAL: la de las áreas del plan, no la global del
      // formulario. Con varias áreas de distinta carga se listan todas.
      carga_horaria_texto:
        [...new Set(areasFormato.map((a) => a.periodos).filter(Boolean))].join(' / ') ||
        String(datos.periodos_semana || ''),
      // Formato elegido: decide si la quinta columna trae períodos o perfiles.
      formato: formatoElegido,
      orientacion: orientacionActual,
      perfilSalida: formatoElegido === 'perfiles' ? perfilDeArea(primera.area) : '',
    }
  }

  // Valida que cada área tenga objetivo. Si falta en alguna, NOMBRA el área,
  // salta a su pestaña y desplaza la vista hasta la sección del objetivo (en
  // multi-área el docente puede estar mirando otra pestaña).
  const validarAreasCompletas = () => {
    if (pdc.areas.length === 0) {
      setError('Agrega al menos una área al PDC.')
      return false
    }
    if (pdcSinArmar(pdc.areas)) {
      const msg =
        'Todavía no armaste tu plan: pulsa «Armar mi plan», el botón que señala la manito.'
      setError(msg)
      toast(msg, 'error')
      // El panel de materias lleva la pantalla al botón y lo señala.
      window.dispatchEvent(new Event(EVENTO_FALTA_ARMAR))
      return false
    }
    const idx = pdc.areas.findIndex((a) => !a.objetivo)
    if (idx >= 0) {
      const msg = `Falta elegir el objetivo de aprendizaje en ${pdc.areas[idx].area}.`
      setError(msg)
      toast(msg, 'error')
      setAreaActiva(idx)
      setTimeout(() => {
        document
          .getElementById('sec-objetivo')
          ?.scrollIntoView({ behavior: 'smooth', block: 'center' })
      }, 100)
      return false
    }
    setError('')
    return true
  }

  // Áreas a las que aún les falta el objetivo (para avisar en la vista previa).
  const areasSinObjetivo = pdc.areas.filter((a) => !a.objetivo).map((a) => a.area)
  // Nadie armó el plan: el documento saldría en blanco.
  const sinArmar = pdcSinArmar(pdc.areas)

  // La vista previa se puede abrir con el plan A MEDIAS (para "ver cómo va"):
  // solo descargar exige que cada área tenga su objetivo.
  const onAbrirVistaPrevia = () => {
    if (pdc.areas.length === 0) {
      setError('Agrega al menos una área al PDC.')
      return
    }
    setError('')
    setVistaPreviaAbierta(true)
    // De los maestros nuevos que entran al editor, 1 de cada 5 se va sin armar
    // el plan y otro tanto lo arma y no descarga, sin dejar rastro de qué vio
    // último. Mirar un documento en blanco es la sospecha; esto la confirma.
    track('vista_previa_abierta', { nivel: datos.nivel, sin_plan: sinArmar })
  }

  const onAbrirEvaluacion = () => {
    if (validarAreasCompletas()) setEvaluacionAbierta(true)
  }

  // Arma la fila a insertar en `pdcs` a partir del borrador actual.
  const construirPayloadGuardado = () => {
    const formato = aFormatoPDC()
    return {
      user_id: user.id,
      nivel: datos.nivel,
      area: formato.area,
      grado: gradoConParalelo(datos),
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
      // Sin esto el historial re-descargaba SIEMPRE la tabla de siempre, aunque
      // el maestro hubiera elegido otra en la vista previa.
      // Con la marca «para otra persona u otro colegio»: el cuaderno no lo toma.
      // Con su unidad educativa: el cuaderno de otra unidad (la de prueba) no lo toma.
      formato_salida: conDestino(formatoParaGuardar(formato), datos.destino, unidadDelCuaderno),
    }
  }

  // Corregir un PDC deja viejos los papeles del cuaderno hechos con él
  // (cuadernillo, guía, evaluaciones): se avisa aquí mismo, al guardar, y el
  // cuaderno los ofrece para bajarlos de nuevo de un toque. Sólo lo guardado en
  // este equipo: sin red ni esperas.
  const avisarDocumentosDelCuaderno = (pdcId) => {
    let estado = null
    try {
      estado = JSON.parse(localStorage.getItem(PREFIJO_CUADERNO + profile?.id) ?? 'null')
    } catch {
      return
    }
    const n = documentosConElPdc(estado, pdcId).length
    if (n)
      toast(
        `Este PDC está en ${n === 1 ? '1 documento' : `${n} documentos`} del cuaderno que ya descargaste. En el cuaderno te aparecen${n === 1 ? '' : ' todos'} para bajarlos de nuevo con un toque.`,
        'info',
      )
  }

  // Guarda el PDC en el historial UNA sola vez por borrador. El trigger
  // `limitar_pdc_free` de la DB cuenta el cupo free y lanza 'limite_free' al
  // superarlo. Reusar (mismo borrador) no vuelve a insertar ni a contar.
  const guardarOActualizar = async () => {
    // Lo guardado y lo descargado deben traer el «¿Para qué me sirve?»: sin el
    // banco bajado, el formato deja el texto como está y no agrega las líneas.
    await cargarBancosDeAreas(pdc.areas, { nivel: datos.nivel }).catch(() => {})
    const payload = construirPayloadGuardado()
    // Ya guardado: se ACTUALIZA esa misma fila y no se cobra de nuevo, porque
    // los dos triggers de `pdcs` son sólo de INSERT. Antes no se actualizaba
    // nunca: el maestro corregía una semana, re-descargaba el .docx corregido y
    // en su historial seguía la primera versión, que es la que podía volver a
    // bajar después y llevar a su dirección.
    if (pdcGuardadoId) {
      try {
        await updatePDC(pdcGuardadoId, payload)
      } catch (e) {
        // La base dice que ya es otro PDC: el próximo intento lo guarda aparte.
        if (esPdcOtro(e)) setPdcGuardadoId(null)
        throw e
      }
      avisarDocumentosDelCuaderno(pdcGuardadoId)
      return pdcGuardadoId
    }
    const saved = await savePDC(payload)
    // Ya está en el historial: el borrador de la cuenta sobra. Antes quedaba y el
    // Inicio seguía diciendo «Lo dejaste a medias» por un PDC ya descargado.
    if (borradorId) {
      borrarBorrador(borradorId).catch(() => {})
      setBorradorId(null)
    }
    track('pdc_guardado', { nivel: datos.nivel, ...(esOtroPdc ? { tras_cambiar: true } : {}) })
    setPdcGuardadoId(saved.id)
    setIdentidadGuardada(identidadActual)
    await refreshProfile() // refresca el cupo (y, si lo agotó, activa el paywall)
    return saved.id
  }

  /**
   * La puerta antes de gastar. Desde 2026-09-23 sólo cobra DESCARGAR: guardar
   * es gratis (el PDC queda como borrador en la cuenta). Antes cobraban los dos
   * y 238 maestros pagaron por un PDC que nunca llegaron a llevarse.
   *
   * El costo NO es fijo, va por materias. Por eso el mensaje dice el número
   * real: si promete 1 crédito y la base descuenta 3, el maestro siente que le
   * cobraron de más, y con tan pocas recargas esa desconfianza sale cara.
   *
   * Sólo interrumpe cuando hay algo que decir: si el PDC ya está pagado, o la
   * cuenta no gasta créditos, y encima no hay ningún aviso pendiente, no se
   * pone un modal en medio por gusto.
   */
  const confirmarAntesDeGastar = async ({ accion, avisoExtra }) => {
    const yaPagado = !!pdcGuardadoId
    const cobra = !yaPagado && !ilimitado
    if (!cobra && !avisoExtra) return true

    const esDescarga = accion === 'descargar'
    const partes = []
    if (delCuadernoProtegido)
      partes.push(
        'Este PDC lo usa tu cuaderno pedagógico y sólo se corrige desde el cuaderno (✏️ Corregir). Aquí se guarda como un PDC nuevo; el del cuaderno queda tal cual.',
      )
    else if (esOtroPdc && cobra)
      partes.push(
        `${MOTIVO_OTRO_PDC[porQueEsOtro(identidadGuardada, identidadActual)] ?? MOTIVO_OTRO_PDC.curso} ` +
          'El que descargaste antes se queda tal cual en tu historial.',
      )
    if (avisoExtra) partes.push(avisoExtra)
    if (cobra) {
      partes.push(
        `Se usarán ⚡${costoCreditos} ${costoCreditos === 1 ? 'crédito' : 'créditos'} ` +
          `(${materiasEnPlan} ${materiasEnPlan === 1 ? 'materia' : 'materias'}). ` +
          `Te quedan ${creditosDe(profile)}.`,
      )
      partes.push(
        esDescarga
          ? 'Se descargará el documento y quedará guardado en tu historial. Corregirlo y volver a descargarlo después NO gasta más créditos. ' +
              CAMBIO_GRANDE
          : 'Quedará guardado en tu historial. Corregirlo y descargarlo después NO gasta más créditos. ' +
              CAMBIO_GRANDE,
      )
    } else if (yaPagado) {
      partes.push('Este PDC ya está pagado: se actualiza en tu historial sin gastar créditos.')
    }

    return confirmar({
      titulo: cobra
        ? `¿Usar ⚡${costoCreditos} ${costoCreditos === 1 ? 'crédito' : 'créditos'}?`
        : esDescarga
          ? '¿Descargar el PDC?'
          : '¿Guardar el PDC?',
      mensaje: partes.join('\n\n'),
      textoConfirmar: esDescarga ? 'Sí, descargar' : 'Sí, guardar',
    })
  }

  // Maneja el rechazo del gate freemium de forma uniforme. Devuelve true si era
  // el límite (ya redirigió al paywall); false si fue otro error.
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
    await refreshProfile() // refresca el saldo → el editor muestra el aviso
    toast('Te quedaste sin créditos. Recarga con QR para continuar.', 'error')
    abrirRecarga('sin-creditos')
    return true
  }

  const onDescargarDesdePrevia = async () => {
    // La vista previa sigue abierta mientras se genera el Word: un segundo toque
    // en «Descargar .docx» bajaba el documento dos veces.
    if (descargando) return
    // Cuenta sin activar: puede explorar y armar el plan, pero descargar
    // requiere activación (el trigger de la DB es el backstop real).
    if (profile && !puedeGenerar(profile, costoCreditos) && !pdcGuardadoId) {
      // Antes era sólo un aviso que mandaba a «Suscripción»: en un mes, 20
      // maestros tocaron «Descargar» sin saldo y la mitad nunca llegó a ver
      // cómo recargar (uno lo intentó 28 veces). La recarga se abre aquí, con
      // el PDC intacto detrás, y al volver con saldo basta tocar de nuevo.
      track('descarga_bloqueada', { motivo: 'sin_creditos', nivel: datos.nivel })
      setVistaPreviaAbierta(false)
      abrirRecarga('bloqueo-sin-creditos')
      return
    }
    // La vista previa acepta borradores a medias, pero descargar no: cerrar el
    // modal y llevar al docente al área que le falta el objetivo.
    if (sinArmar) {
      track('descarga_bloqueada', { motivo: 'sin_plan', nivel: datos.nivel })
      setVistaPreviaAbierta(false)
      validarAreasCompletas()
      return
    }
    if (areasSinObjetivo.length > 0) {
      // Se cuenta dónde se traba quien no llega a descargar: de 294 maestros
      // nuevos que entraron al editor con créditos, ninguno dejó rastro de por qué.
      track('descarga_bloqueada', { motivo: 'sin_objetivo', nivel: datos.nivel })
      setVistaPreviaAbierta(false)
      validarAreasCompletas()
      return
    }
    // El aviso de las secuencias que faltan viaja DENTRO de la confirmación del
    // cobro: encadenar dos modales seguidos hace que el segundo se conteste sin
    // leerlo, y el segundo es justo el que habla de dinero.
    const sinSecuencia = pdc.areas.some((a) => a.semanas.some((s) => !s.secuencia))
    // Una materia entera sin temas sale EN BLANCO. Sólo se bloquea cuando lo
    // están todas (Lengua Originaria se deja vacía a propósito), así que en los
    // PDC de varias materias se escapaba sin aviso: el 12 % de sus materias
    // desde el 13-09-2026 (medido el 28-09).
    const vacias = areasSinPlan(pdc.areas)
    const avisos = [
      vacias.length
        ? `${vacias.join(', ')} ${vacias.length === 1 ? 'va' : 'van'} sin temas: ${vacias.length === 1 ? 'saldrá' : 'saldrán'} en blanco. Si no fue a propósito, cancela, elige sus temas y pulsa «Armar mi plan».`
        : '',
      sinSecuencia ? 'Algunas semanas no tienen secuencia elegida.' : '',
    ].filter(Boolean)
    if (vacias.length)
      track('descarga_con_materia_vacia', { materias: vacias.length, nivel: datos.nivel })
    const ok = await confirmarAntesDeGastar({
      accion: 'descargar',
      avisoExtra: avisos.join(' '),
    })
    if (!ok) {
      track('cobro_cancelado', {
        accion: 'descargar',
        nivel: datos.nivel,
        sin_secuencia: sinSecuencia,
      })
      return
    }
    // Generar el .docx tarda (carga diferida de `docx`): el botón tiene que
    // decir que está trabajando, o se pulsa dos veces.
    setDescargando(true)
    try {
      await guardarYDescargar()
    } finally {
      setDescargando(false)
    }
  }

  const guardarYDescargar = async () => {
    // Descargar también GUARDA y CUENTA (cierra el hueco: antes se podía
    // descargar ilimitado sin guardar). Si el cupo free está agotado, el trigger
    // bloquea y NO se descarga.
    const eraNuevo = !pdcGuardadoId
    try {
      await guardarOActualizar()
    } catch (e) {
      setVistaPreviaAbierta(false)
      if (!(await manejarLimite(e))) setError(`No se pudo descargar: ${traducirError(e)}`)
      return
    }
    // El aviso va DESPUÉS de que el archivo exista, y el fallo se cuenta.
    // Antes esta llamada no se esperaba ni se atrapaba: cuando el generador
    // reventaba —y con CEA reventaba siempre— la promesa se rechazaba en
    // silencio y el maestro leía «Descargando tu PDC» habiendo pagado su
    // crédito, sin recibir nada. Un error al generar tiene que verse.
    try {
      const { generarYDescargarDocx } = await import('../lib/docxGenerator.js')
      await cargarBancosDeAreas(pdc.areas, { nivel: datos.nivel }).catch(() => {})
      await generarYDescargarDocx({ ...aFormatoPDC(), sinMembrete, documentos: colorPdc })
    } catch (e) {
      setVistaPreviaAbierta(false)
      // La página es de una versión que ya no está en el servidor (se publicó
      // otra mientras el maestro armaba): el PDC YA quedó guardado y pagado, y
      // reintentar aquí fallaba siempre. 7 descargas así el 07-10-2026. Se
      // actualiza la app y se baja desde «Mis PDC», que no vuelve a cobrar.
      if (esErrorDeVersion(e)) {
        track('docx_version_vieja', { nivel: datos.nivel })
        toast(
          'Tu PDC quedó guardado y no se cobra de nuevo. Hay una versión nueva de la app: la actualizamos y lo descargas desde «Mis PDC».',
          'info',
        )
        setTimeout(() => window.location.assign('/historial'), 3500)
        return
      }
      setError(`No se pudo generar el documento: ${traducirError(e)}`)
      toast(
        'No se pudo generar el documento. Tu plan quedó guardado; vuelve a intentarlo.',
        'error',
      )
      track('docx_error', { nivel: datos.nivel, mensaje: String(e?.message ?? e).slice(0, 120) })
      return
    }
    track('docx_descargado', { nivel: datos.nivel })
    setYaDescargado(true)
    setVistaPreviaAbierta(false)
    toast(
      eraNuevo
        ? '⬇️ Descargando tu PDC (también quedó guardado en tu historial)'
        : '⬇️ Descargando tu PDC (tu historial quedó actualizado con estos cambios)',
      'info',
    )
  }

  const irAlCuaderno = () => {
    track('cuaderno_desde_pdc', { nivel: datos.nivel })
    navigate('/cuaderno', {
      state: { desdePdc: { nivel: datos.nivel, grado: datos.grado, paralelo: datos.paralelo } },
    })
  }

  // El PDC que sigue a este, sin salir del editor: los mismos datos, áreas,
  // adaptaciones, formato y hoja; los temas y las semanas empiezan de cero.
  const numSiguiente = admiteSiguiente(datos) ? periodoSiguiente(datos) : null
  const irAlSiguiente = () => {
    const siguiente = borradorSiguiente({
      ...datos,
      grado: gradoConParalelo(datos),
      pdc_areas: pdc.areas.map((a) => ({ area: a.area })),
      adaptaciones: pdc.adaptaciones,
      formato_salida: { id: formatoActual, orientacion: orientacionActual },
    })
    if (!siguiente) return
    track('pdc_siguiente_abierto', { desde: 'descarga', nivel: datos.nivel })
    setDatos(sanearGrado({ ...datos, ...siguiente.datos }))
    setPdc(siguiente.pdc)
    setSiguienteDe(siguiente.siguienteDe)
    setPdcGuardadoId(null)
    setNumPdcTocado(false)
    setBorradorRestaurado(false)
    setYaDescargado(false)
    setAreaActiva(0)
    setPaso(1)
    window.scrollTo({ top: 0 })
  }

  // «Sigue donde quedaste»: el mismo borrador que abren «Mis PDC» y el Inicio.
  // Si es de este editor se aplica aquí mismo (navegar a la misma ruta no
  // volvería a leerlo); si es de otro (multigrado), se abre el suyo.
  const usarSiguiente = ({ siguiente, fila }) => {
    if (rutaDelBorrador(siguiente) !== '/nuevo-pdc') {
      abrirSiguientePDC(siguiente, { desde: 'nuevo-pdc', nivel: fila.nivel })
      return
    }
    track('pdc_siguiente_abierto', { desde: 'nuevo-pdc', nivel: fila.nivel })
    setDatos(sanearGrado(siguiente.datos))
    setPdc({ adaptaciones: adaptacionesVacias(), ...siguiente.pdc })
    if (siguiente.formato) setFormatoSalida(siguiente.formato)
    setSiguienteDe(siguiente.siguienteDe)
    window.scrollTo({ top: 0 })
  }

  /**
   * Guarda el PDC a medias en la cuenta. GRATIS.
   *
   * POR QUÉ. De 425 maestros que guardaban en 60 días, sólo 187 se llevaban el
   * Word: 238 creían haber terminado al guardar, y el crédito ya se les había
   * cobrado. Ahora guardar no cobra nada y el crédito se cobra al descargar.
   */
  const guardarEnMiCuenta = async ({ avisar = true } = {}) => {
    if (!profile?.id) return null
    // Si ya está en el historial (o sea, ya se descargó y se pagó), el borrador
    // no tiene sentido: ese PDC se actualiza en su propia fila.
    if (pdcGuardadoId) {
      if (avisar) toast('Este PDC ya está en tu historial: se guardan tus correcciones.', 'info')
      return pdcGuardadoId
    }
    const payload = { datos, pdc, formato: formatoSalida, orientacion, ts: Date.now() }
    const id = await guardarBorrador({ id: borradorId, userId: profile.id, payload })
    if (id !== borradorId) setBorradorId(id)
    return id
  }

  // Sube el borrador solo, unos segundos después de cada cambio, mientras el
  // maestro trabaja. Sin botones: lo que hace en el celular sigue en la PC.
  const firmaBorrador =
    paso === 2 && profile?.id && !pdcGuardadoId && pdc.areas?.length
      ? JSON.stringify({ datos, pdc })
      : ''
  useEffect(() => {
    if (!firmaBorrador) return undefined
    const id = setTimeout(() => {
      setGuardandoBorrador(true)
      guardarEnMiCuenta({ avisar: false })
        .catch(() => {
          /* sin red: queda el borrador local y se reintenta al siguiente cambio */
        })
        .finally(() => setGuardandoBorrador(false))
    }, 5000)
    return () => clearTimeout(id)
    // `guardarEnMiCuenta` se rehace en cada render; la firma es lo que decide.
    // eslint-disable-next-line react-hooks/exhaustive-deps
  }, [firmaBorrador])

  const onGuardar = async () => {
    if (!validarAreasCompletas()) return
    setGuardando(true)
    setError('')
    try {
      await guardarEnMiCuenta({ avisar: false })
      toast('Guardado. Puedes seguirlo desde tu celular o tu computadora.', 'exito')
      track('pdc_borrador_guardado', { nivel: datos.nivel })
      navigate('/historial')
    } catch (e) {
      setError(`No se pudo guardar: ${traducirError(e)}`)
    } finally {
      setGuardando(false)
    }
  }

  // Sin créditos: puede EXPLORAR el editor completo (elegir temas, ver
  // sugerencias, armar el plan), pero guardar/descargar un PDC NUEVO gasta
  // créditos según cuántas materias lleve. El backstop inviolable está en el
  // trigger `limitar_pdc_free`, que cobra exactamente este mismo costo.
  const materiasEnPlan = pdc.areas?.length || (datos.areas_iniciales ?? []).length || 1
  const costoCreditos = costoCreditosPDC(materiasEnPlan)
  const generarOk = puedeGenerar(profile, costoCreditos)
  const conPreguntas =
    modoPreguntas && !guiaEnVivo?.activo && !siguienteDe && !idGuardado && paso === 1
  const pasosPreguntas = pasosDelAsistente({
    conCuaderno: conCuaderno && !idGuardado,
    primeraVez: !pdcs.length,
    variosFormatos: formatosDeNivel(datos.nivel).length > 1,
    faltanDatos:
      !String(datos.unidad_educativa ?? '').trim() || !String(datos.maestro ?? '').trim(),
  })
  // «Sigue donde quedaste» ya trae todo respondido: con preguntas basta un botón.
  const [verTodoSiguiente, setVerTodoSiguiente] = useState(false)
  // La pregunta se sigue por su nombre: las preguntas cambian al llegar el
  // cuaderno de la cuenta y por número la maestra saltaba sin tocar nada.
  const [pregunta, setPregunta] = useState(null)
  const volverAlFinal = useRef(false)
  // La primera pregunta también se fija por su nombre en cuanto se ve: si el
  // cuaderno de la cuenta llega del respaldo un instante después, «¿Para
  // quién es?» se metía delante y la maestra que ya iba a tocar «Secundaria»
  // perdía la pantalla (E2E del 30-12-2026). Esa pregunta se hace al final
  // (preguntaQueFalta), como cualquier otra que aparece detrás.
  // Se ajusta durante el render (patrón de React para estado derivado): con
  // un efecto se alcanzaba a pintar una vez sin fijar.
  if (conPreguntas && !pregunta && pasosPreguntas.length)
    setPregunta({ nombre: pasosPreguntas[0], i: 0 })
  const preguntaActual = indicePregunta(pasosPreguntas, pregunta)
  const setPreguntaActual = (cambio) => {
    const pedido = typeof cambio === 'function' ? cambio(preguntaActual) : cambio
    setPregunta(moverPregunta(pasosPreguntas, pregunta, pedido, volverAlFinal.current))
    volverAlFinal.current = false
  }
  // Si al final falta una pregunta que apareció atrás, se la hace en vez de
  // mostrar un error que manda a un «arriba» que en las preguntas no existe.
  const armarDesdePreguntas = () => {
    const falta = preguntaQueFalta(pasosPreguntas, datos)
    if (falta) {
      volverAlFinal.current = true
      setPregunta({ nombre: falta, i: pasosPreguntas.indexOf(falta) })
      return
    }
    irAPaso2({ guiado: true })
  }
  const soloArmarSiguiente =
    modoPreguntas &&
    !guiaEnVivo?.activo &&
    !!siguienteDe &&
    !idGuardado &&
    paso === 1 &&
    !verTodoSiguiente
  const usarFormulario = (si) => {
    recordarFormulario(si)
    setModoPreguntas(!si)
    setError('')
  }
  const ilimitado = esIlimitado(profile)

  // Que se vea que su trabajo está a salvo y cuánto cuesta, en UNA línea:
  // eran dos renglones más el selector de hoja, y en el celular el panel
  // se comía media pantalla.
  const lineaGuardado = !profile
    ? ''
    : pdcGuardadoId
      ? 'Ya guardado: corregirlo y volver a descargarlo no gasta créditos.'
      : [
          guardandoBorrador
            ? 'Guardando…'
            : borradorId
              ? 'Guardado en tu cuenta'
              : 'Se guarda solo',
          !ilimitado &&
            `descargar usa ⚡${costoCreditos} (${materiasEnPlan} ${
              materiasEnPlan === 1 ? 'materia' : 'materias'
            }) · tienes ${creditosDe(profile)}`,
        ]
          .filter(Boolean)
          .join(' · ')
  // Después de descargar: el PDC que sigue y el puente al Cuaderno.
  const queSigue = (titulo = '✓ Tu PDC ya está descargado.') => (
    <div className="flex flex-col gap-2 rounded-xl bg-success/10 px-3 py-2 text-sm">
      <div className="flex flex-wrap items-center justify-between gap-2">
        <span className="text-slate-700">{titulo}</span>
        {numSiguiente && (
          <Button size="sm" onClick={irAlSiguiente}>
            {ceaPorModulo
              ? `Planificar ${nombreDelNumero(datos, numSiguiente.num_pdc)}`
              : `Crear el PDC N° ${numSiguiente.num_pdc}`}
            {numSiguiente.trimestre !== Number(datos.trimestre)
              ? ` del ${rotuloPeriodo({ ...datos, trimestre: numSiguiente.trimestre })}`
              : ''}{' '}
            →
          </Button>
        )}
      </div>
      {/* El puente al cuaderno. De 120 que bajaron su PDC en un mes, 30
                    abrieron el cuaderno y 4 cargaron su lista (15-10-2026): nada
                    les decía que el paso siguiente era ése. */}
      <button
        type="button"
        onClick={irAlCuaderno}
        className="flex items-center gap-3 rounded-lg border border-border bg-card px-3 py-2 text-left hover:border-primary"
      >
        <span className="text-xl" aria-hidden="true">
          📒
        </span>
        <span className="min-w-0 flex-1">
          <span className="block font-semibold text-slate-800">Sigue en tu Cuaderno</span>
          <span className="block text-xs text-slate-500">
            Pega la lista de tu curso y pasa lista con este PDC.
          </span>
        </span>
        <span className="text-slate-400" aria-hidden="true">
          ›
        </span>
      </button>
    </div>
  )

  // Lo mismo, como respuestas al búho: tras descargar, lo que sigue es otra
  // pregunta del chat y no un aviso aparte.
  const queSigueEnChat = () => (
    <div className="space-y-2.5">
      <BuhoDice flota={false}>
        <span className="text-[17px] font-extrabold">¿Qué hacemos ahora?</span>
      </BuhoDice>
      <div className="entra-burbuja space-y-2.5">
        {numSiguiente && (
          <button
            type="button"
            onClick={irAlSiguiente}
            className="arcilla-principal w-full px-5 text-base"
          >
            {ceaPorModulo
              ? `Planificar ${nombreDelNumero(datos, numSiguiente.num_pdc)}`
              : `Crear el PDC N° ${numSiguiente.num_pdc}`}
            {numSiguiente.trimestre !== Number(datos.trimestre)
              ? ` del ${rotuloPeriodo({ ...datos, trimestre: numSiguiente.trimestre })}`
              : ''}{' '}
            ›
          </button>
        )}
        <button type="button" onClick={irAlCuaderno} className="arcilla w-full px-5 text-base">
          📒 Sigue en tu Cuaderno
        </button>
        <p className="buho-suave px-2 text-center text-xs">
          Ahí pegas la lista de tu curso y pasas lista con este PDC.
        </p>
      </div>
    </div>
  )

  // ── PDC con preguntas hasta el Word (lib/terminarPDC.js) ──
  const pasoTerminar = paso === 2 && terminar ? terminar : null
  const irAPasoTerminar = (p) => {
    track('pdc_preguntas_paso', { paso: p ?? 'datos', nivel: datos.nivel })
    window.scrollTo({ top: 0 })
    if (p) setTerminar(p)
    else setPaso(1)
  }
  const verLaTabla = () => {
    track('pdc_preguntas_a_tabla', { desde: terminar, nivel: datos.nivel })
    setTerminar(null)
    window.scrollTo({ top: 0 })
  }
  // Si lo que impide descargar es el plan (no el saldo), se abre la tabla: ahí
  // está lo que falta y la validación lleva a ello.
  const descargarDesdeListo = () => {
    const sinSaldo = profile && !puedeGenerar(profile, costoCreditos) && !pdcGuardadoId
    if (!sinSaldo && (sinArmar || areasSinObjetivo.length > 0)) setTerminar(null)
    onDescargarDesdePrevia()
  }
  const TITULOS_TERMINAR = {
    temas: { detalle: 'Si te sirven, toca «Sí» y armo tu plan con ellos.' },
    sumar: { detalle: 'Es opcional. Sólo te muestro lo que va con tu curso.' },
  }

  // Resumen legible del borrador restaurado (nivel · grado · N áreas · % completo)
  // para el banner de «tienes un PDC sin terminar».
  const resumenBorrador = () => {
    const areas = pdc.areas ?? []
    const nAreas = areas.length || datos.areas_iniciales?.length || 0
    const partes = [
      datos.nivel,
      datos.grado,
      nAreas ? `${nAreas} área${nAreas === 1 ? '' : 's'}` : null,
    ]
    if (areas.length > 0) {
      const acum = areas.reduce((acc, a) => {
        const obj = a.objetivo ? 1 : 0
        const sem = (a.semanas ?? []).filter((s) => s.secuencia).length
        return acc + (obj + sem) / 5
      }, 0)
      partes.push(`${Math.round((acum / areas.length) * 100)}% completo`)
    }
    return partes.filter(Boolean).join(' · ')
  }

  // Con preguntas, la pantalla entera es la conversación con el búho: sin la
  // cabecera azul, que le quitaba medio celular a la primera pregunta.
  const enChat = conPreguntas || Boolean(pasoTerminar)

  return (
    <div
      // Desde el 30-12-2026 el editor completo y «Datos básicos» también van
      // sobre el fondo del búho (dueño: «todo al nuevo estilo»).
      className="chat-buho -mx-4 -mt-6 min-h-[calc(100vh-3rem)] max-w-4xl space-y-4 px-4 pb-8 pt-4 md:mx-0 md:mt-0 md:rounded-3xl md:px-6"
    >
      {enChat ? (
        <p className="buho-suave text-sm font-extrabold uppercase tracking-wide">Nuevo PDC</p>
      ) : (
        <CabeceraAzul
          buho
          titulo={paso === 1 ? 'Tus datos del PDC' : 'Revisa tu PDC'}
          subtitulo={
            conPreguntas || (paso === 2 && terminar)
              ? 'Te pregunto una cosa a la vez.'
              : paso === 1
                ? 'Después armamos el plan con el catálogo oficial.'
                : 'Ajusta lo que quieras y descárgalo.'
          }
          accion={
            // En el editor (paso 2) queda un acceso discreto para descartar; en el
            // paso 1 la decisión se toma en el banner de abajo con dos botones.
            borradorRestaurado &&
            paso === 2 && (
              <button
                type="button"
                onClick={limpiarBorrador}
                className="buho-suave shrink-0 text-xs font-semibold underline"
              >
                Descartar borrador
              </button>
            )
          }
        />
      )}

      {/* Los pasos, flotando sobre la cabecera como los accesos del Inicio. */}
      {!conPreguntas && !(paso === 2 && terminar) && (
        <Card className="relative px-5 pt-5">
          <StepIndicator paso={paso} />
        </Card>
      )}

      {profile && !generarOk && <AvisoActivar variant="banner" />}

      {/* ── PASO 1: Datos básicos ────────────────────────────────── */}
      {paso === 1 && (
        <div className="space-y-4">
          {/* El PDC que sigue, con un toque. POR QUÉ (31-10-2026): «Nuevo PDC» empezaba
              siempre en Primaria y con todo en blanco, aunque la maestra hiciera
              siempre Secundaria; el atajo sólo estaba en «Mis PDC» y el Inicio. */}
          {!siguienteDe &&
            !numPdcTocado &&
            !idGuardado &&
            toca &&
            (!conPreguntas || preguntaActual === 0) && (
              <div className="rounded-2xl border border-primary/30 bg-card p-4 shadow-sm">
                <p className="text-xs font-semibold uppercase tracking-wider text-primary">
                  Sigue donde quedaste
                </p>
                <div className="mt-2 flex items-center gap-3">
                  <span className="flex h-11 w-11 shrink-0 items-center justify-center rounded-xl bg-primary/10 text-lg font-bold text-primary">
                    {toca.siguiente.datos.num_pdc}
                  </span>
                  <span className="min-w-0 flex-1">
                    <span className="block font-bold text-slate-900">
                      PDC {toca.siguiente.datos.num_pdc} ·{' '}
                      {areasDePDC(toca.fila.pdcs[0]).join(', ')}
                    </span>
                    <span className="block text-xs text-slate-500">
                      {toca.fila.nivel} · {toca.fila.grado} ·{' '}
                      {nombreTrimestre(toca.siguiente.datos.trimestre)}
                    </span>
                  </span>
                </div>
                <Button className="mt-3 w-full" onClick={() => usarSiguiente(toca)}>
                  Armar el PDC {toca.siguiente.datos.num_pdc} →
                </Button>
                <p className="mt-2 text-center text-xs text-slate-500">
                  Mismo curso, áreas y formato. O elige otro abajo.
                </p>
              </div>
            )}
          {siguienteDe && (
            <div className="rounded-2xl border border-primary/30 bg-primary/5 p-4">
              <p className="text-sm font-semibold text-slate-900">
                {ceaPorModulo ? nombreDelNumero(datos) : `PDC N° ${datos.num_pdc}`} ·{' '}
                {rotuloPeriodo(datos)}
              </p>
              <p className="mt-0.5 text-xs text-slate-600">
                Copiamos tus datos, {datos.areas_iniciales.length === 1 ? 'tu área' : 'tus áreas'},
                tus adaptaciones y el formato del PDC N° {siguienteDe.num_pdc}. Revisa el número y
                el trimestre, pulsa «Armar mi plan» y elige los temas nuevos.
              </p>
            </div>
          )}

          {borradorRestaurado && (
            <div className="rounded-2xl border border-amber-300 bg-amber-50 p-4">
              <div className="flex items-start gap-2.5">
                <span className="text-xl leading-none" aria-hidden="true">
                  💾
                </span>
                <div className="min-w-0">
                  <p className="text-sm font-semibold text-amber-900">Tienes un PDC sin terminar</p>
                  <p className="mt-0.5 text-xs text-amber-800">{resumenBorrador()}</p>
                </div>
              </div>
              <div className="mt-3 flex flex-wrap gap-2">
                <Button
                  size="sm"
                  onClick={() => {
                    setBorradorRestaurado(false)
                    // Con preguntas, lo ya respondido no se vuelve a preguntar.
                    if (conPreguntas) irAPaso2()
                  }}
                >
                  Seguir donde quedé
                </Button>
                <Button size="sm" variant="secondary" onClick={limpiarBorrador}>
                  Empezar de nuevo
                </Button>
              </div>
            </div>
          )}

          {conPreguntas ? (
            borradorRestaurado ? null : (
              <PreguntasPDC
                pasos={pasosPreguntas}
                indice={preguntaActual}
                setIndice={setPreguntaActual}
                datos={datos}
                setDatos={setDatos}
                cambiarNivel={cambiarNivel}
                niveles={NIVELES}
                areas={{
                  todas: areasDelNivel,
                  multiarea: esMultiarea,
                  nombre: nombreSingular,
                  gradosDe: (a) => gradosDe(datos.nivel, a),
                }}
                grados={gradosDe(datos.nivel, datos.areas_iniciales[0] ?? '')}
                paraTodos={paraTodos}
                trimestres={TRIMESTRES}
                numeros={NUMEROS_PDC}
                alElegirNumero={(n) => {
                  setNumPdcTocado(true)
                  setDatos((prev) => ({ ...prev, num_pdc: n }))
                }}
                sugeridoPorHistorial={pdcsDelContexto.length > 0}
                formato={{ valor: formatoActual, onCambiar: setFormatoSalida }}
                onArmar={armarDesdePreguntas}
                armando={entrandoEditor}
                error={error}
                onFormulario={() => usarFormulario(true)}
                onOtrasModalidades={() => {
                  setVerOtrasModalidades(true)
                  usarFormulario(true)
                }}
              />
            )
          ) : soloArmarSiguiente ? (
            <div className="space-y-3">
              {error && <p className="text-sm text-danger">{error}</p>}
              <Button
                size="lg"
                className="w-full"
                onClick={() => irAPaso2({ guiado: true })}
                loading={entrandoEditor}
              >
                Armar mi plan →
              </Button>
              <button
                type="button"
                onClick={() => setVerTodoSiguiente(true)}
                className="block w-full text-center text-sm text-slate-500 underline underline-offset-2"
              >
                Cambiar algo antes
              </button>
            </div>
          ) : (
            <>
              {modoPreguntas || paso !== 1 ? null : (
                <button
                  type="button"
                  onClick={() => usarFormulario(false)}
                  className="block w-full rounded-2xl border border-primary/30 bg-primary/5 px-4 py-3 text-center text-sm font-semibold text-primary"
                >
                  ¿Más fácil? Hazlo con preguntas, una a la vez ›
                </button>
              )}
              {/* Para quién es (pedido del usuario, 05-11-2026): de eso depende si
              se trae algo del cuaderno y si el cuaderno lo puede usar. Sólo se
              pregunta a quien tiene cuaderno; un PDC que se corrige ya lo sabe. */}
              {conCuaderno && !idGuardado && (
                <Card className="p-4">
                  <p className="text-sm font-semibold text-slate-800">¿Para quién es este PDC?</p>
                  <div
                    className="mt-2 grid gap-2 sm:grid-cols-2"
                    role="group"
                    aria-label="¿Para quién es este PDC?"
                  >
                    {[
                      {
                        valor: 'mios',
                        titulo: '📒 Para mi Cuaderno',
                        detalle: `Para mis cursos de ${nombreUnidad(cuadernoGuardado)}. De aquí salen tus notas y pruebas.`,
                      },
                      {
                        valor: DESTINO_OTRO,
                        titulo: '👥 Para un colega, otro colegio o de prueba',
                        detalle: 'Queda aparte: no entra a tu Cuaderno ni trae tu lista.',
                      },
                    ].map((o) => (
                      <button
                        key={o.valor}
                        type="button"
                        aria-pressed={datos.destino === o.valor}
                        onClick={() => {
                          setError('')
                          setDatos((prev) => ({ ...prev, destino: o.valor }))
                        }}
                        className={`rounded-xl border-2 p-3 text-left transition-colors ${
                          datos.destino === o.valor
                            ? 'border-primary bg-primary/5'
                            : 'border-border bg-card hover:border-primary/50'
                        }`}
                      >
                        <span className="block text-sm font-semibold text-slate-900">
                          {o.titulo}
                        </span>
                        <span className="mt-0.5 block text-xs text-slate-500">{o.detalle}</span>
                      </button>
                    ))}
                  </div>
                </Card>
              )}

              <Card className="p-5 space-y-4">
                <div data-tour="nivel">
                  <p className="text-sm font-medium text-slate-700 mb-2">Nivel</p>
                  <Pills
                    opciones={
                      verOtrasModalidades || !NIVELES.includes(datos.nivel)
                        ? [...NIVELES, ...OTRAS_MODALIDADES]
                        : NIVELES
                    }
                    valor={datos.nivel}
                    onChange={cambiarNivel}
                  />
                  {verOtrasModalidades || !NIVELES.includes(datos.nivel) ? (
                    <p className="mt-1 text-xs text-slate-500">
                      «BTH» = Bachillerato Técnico Humanístico: la carrera técnica de 4° a 6° (tus
                      áreas humanísticas se planifican en Secundaria) · «CEA» = Centro de Educación
                      Alternativa · «Multigrado» = varios años de Primaria en la misma aula ·
                      «Modular» = Modalidad de Atención Modular Multigrado (Secundaria, por campo) ·
                      «Especial» = Centros de Educación Especial.
                    </p>
                  ) : (
                    <button
                      type="button"
                      onClick={() => setVerOtrasModalidades(true)}
                      className="mt-2 text-xs font-medium text-primary hover:underline"
                    >
                      Otras modalidades: BTH, CEA, multigrado, modular o especial
                    </button>
                  )}
                </div>

                <div data-tour="areas">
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
                    hayEspecialidades ? (
                      <div className="space-y-4">
                        <div>
                          <p className="mb-2 text-xs font-semibold uppercase tracking-wide text-slate-500">
                            Campos troncales{' '}
                            <span className="font-normal normal-case text-slate-400">
                              · los lleva el maestro de aula
                            </span>
                          </p>
                          <div className="grid grid-cols-1 sm:grid-cols-2 gap-2">
                            {troncales.map(botonArea)}
                          </div>
                        </div>
                        <div>
                          <p className="mb-2 text-xs font-semibold uppercase tracking-wide text-slate-500">
                            Áreas de especialidad{' '}
                            <span className="font-normal normal-case text-slate-400">
                              · súmalas si también las dictas
                            </span>
                          </p>
                          <div className="grid grid-cols-1 sm:grid-cols-2 gap-2">
                            {especialidades.map(botonArea)}
                          </div>
                          <p className="mt-2 text-xs text-slate-500">
                            Elige todas las que dictes: van juntas en un mismo documento.
                          </p>
                        </div>
                      </div>
                    ) : (
                      <div className="grid grid-cols-1 sm:grid-cols-2 gap-2">
                        {areasDelNivel.map(botonArea)}
                      </div>
                    )
                  ) : (
                    <Select
                      name="area"
                      value={datos.areas_iniciales[0] ?? ''}
                      onChange={(e) => {
                        const area = e.target.value
                        // En CEA las etapas dependen del área —técnica o
                        // humanística—, así que un grado de la otra rama dejaría el
                        // formulario en un estado imposible.
                        const posibles = gradosDe(datos.nivel, area)
                        setDatos({
                          ...datos,
                          areas_iniciales: area ? [area] : [],
                          grado: posibles.includes(datos.grado) ? datos.grado : (posibles[0] ?? ''),
                        })
                      }}
                      required
                    >
                      <option value="">Selecciona un área…</option>
                      {areasDelNivel.map((a) => (
                        <option key={a} value={a}>
                          {a}
                        </option>
                      ))}
                      {areasSinContenidos.length > 0 && (
                        <optgroup label="Casi sin contenidos">
                          {areasSinContenidos.map((a) => (
                            <option key={a} value={a}>
                              {a} (los temas los escribes tú)
                            </option>
                          ))}
                        </optgroup>
                      )}
                    </Select>
                  )}
                  {esMultiarea ? (
                    <AreasSinCatalogo
                      disponibles={todasLasAreas}
                      elegidas={datos.areas_iniciales}
                      onToggle={toggleAreaInicial}
                    />
                  ) : (
                    sinCatalogo(datos.areas_iniciales[0]) && (
                      <p className="mt-1 text-xs text-amber-700">
                        ⚠ {avisoSinCatalogo(datos.areas_iniciales[0])}
                      </p>
                    )
                  )}
                </div>

                <div className="grid grid-cols-[1fr_auto] gap-3 items-start" data-tour="grado">
                  <div>
                    <p className="text-sm font-medium text-slate-700 mb-2">Grado</p>
                    <Pills
                      opciones={gradosDe(datos.nivel, datos.areas_iniciales[0] ?? '')}
                      valor={datos.grado}
                      onChange={(g) => setDatos({ ...datos, grado: g })}
                    />
                  </div>
                  {paraTodos ? null : (
                    <div>
                      <Input
                        label="Paralelo"
                        name="paralelo"
                        placeholder="A"
                        value={datos.paralelo}
                        onChange={setDato('paralelo')}
                        className="w-28"
                      />
                      {/* Un plan para todos los paralelos del grado (05-10-2026). */}
                      <p className="mt-1 max-w-[9rem] text-[11px] leading-tight text-slate-500">
                        ¿Para varios? Escribe «A, B y C».
                      </p>
                    </div>
                  )}
                </div>
                {paraTodos ? (
                  // El cuaderno tiene varios paralelos de este grado: un PDC para
                  // todos (lo de siempre) o uno por paralelo, como antes.
                  <div
                    role="group"
                    aria-label="Paralelos"
                    className="rounded-xl border border-border p-3"
                  >
                    <p className="text-sm font-medium text-slate-700">Paralelos</p>
                    <div className="mt-2 flex flex-wrap gap-2">
                      <button
                        type="button"
                        aria-pressed={!unoPorParalelo}
                        onClick={() => setDatos({ ...datos, paralelo: paraTodos })}
                        className={`rounded-lg px-3 py-2 text-sm font-semibold ${!unoPorParalelo ? 'bg-primary text-white' : 'border border-border text-slate-700'}`}
                      >
                        Uno para {paraTodos}
                      </button>
                      <button
                        type="button"
                        aria-pressed={unoPorParalelo}
                        onClick={() =>
                          unoPorParalelo || setDatos({ ...datos, paralelo: paralelosCuaderno[0] })
                        }
                        className={`rounded-lg px-3 py-2 text-sm font-semibold ${unoPorParalelo ? 'bg-primary text-white' : 'border border-border text-slate-700'}`}
                      >
                        Por paralelo
                      </button>
                    </div>
                    {unoPorParalelo ? (
                      <div className="mt-2 flex flex-wrap items-center gap-1.5">
                        <span className="text-xs text-slate-600">¿Cuál?</span>
                        {paralelosCuaderno.map((l) => (
                          <button
                            key={l}
                            type="button"
                            aria-pressed={datos.paralelo.trim().toUpperCase() === l}
                            onClick={() => setDatos({ ...datos, paralelo: l })}
                            className={`h-8 w-8 rounded-md text-sm font-semibold ${datos.paralelo.trim().toUpperCase() === l ? 'bg-primary text-white' : 'border border-border text-slate-700'}`}
                          >
                            {l}
                          </button>
                        ))}
                      </div>
                    ) : (
                      <p className="mt-2 text-xs text-slate-600">
                        Un solo PDC: el cuaderno lo usa en los {paralelosCuaderno.length} paralelos.
                        Las notas y la asistencia siguen siendo de cada uno.
                      </p>
                    )}
                  </div>
                ) : null}

                {ceaPorModulo ? (
                  <div className="space-y-4">
                    <div className="rounded-xl border border-primary/30 bg-primary/5 p-3">
                      <p className="text-sm font-medium text-slate-800">¿Qué vas a planificar?</p>
                      <div className="mt-2 flex flex-wrap gap-2">
                        <span className="rounded-lg bg-primary px-3 py-2 text-sm font-semibold text-white">
                          {ceaTecnica
                            ? 'Un módulo (≈ 1 mes)'
                            : esPrimariaEpja(datos.grado)
                              ? 'Un módulo integrado'
                              : 'Un módulo (≈ 2 meses y medio)'}
                        </span>
                        <button
                          type="button"
                          onClick={irAlPlanSemestral}
                          className="rounded-lg border border-primary/50 bg-card px-3 py-2 text-sm font-semibold text-primary hover:bg-primary/10"
                        >
                          {ceaTecnica
                            ? 'El semestre completo (5 módulos) →'
                            : esPrimariaEpja(datos.grado)
                              ? 'El semestre completo (los módulos integrados) →'
                              : 'El semestre completo (las dos áreas) →'}
                        </button>
                      </div>
                    </div>
                    <div>
                      <p className="mb-2 text-sm font-medium text-slate-700">
                        Semestre de la gestión
                      </p>
                      <Pills
                        opciones={SEMESTRES_GESTION.map((x) => x.n)}
                        valor={Number(datos.trimestre) === 2 ? 2 : 1}
                        onChange={(n) =>
                          setDatos({ ...datos, trimestre: n, semestre: textoSemestre(n) })
                        }
                        render={(n) => SEMESTRES_GESTION.find((x) => x.n === n)?.corto}
                      />
                    </div>
                    <div>
                      <p className="mb-2 text-sm font-medium text-slate-700">Módulo</p>
                      {ceaHumanistica ? (
                        carreraCEA ? (
                          <div className="flex flex-col gap-1.5">
                            {modulosHum.map((m) => {
                              const sel = Number(datos.num_pdc) === m.num
                              return (
                                <button
                                  key={m.num}
                                  type="button"
                                  aria-pressed={sel}
                                  onClick={() => {
                                    setNumPdcTocado(true)
                                    // En primaria el MIF dice en qué semestre va: el 4
                                    // es del segundo. Si no, se queda el elegido.
                                    const t =
                                      m.tipo === 'integrado'
                                        ? semestreDelMif(m.num)
                                        : datos.trimestre
                                    setDatos({
                                      ...datos,
                                      num_pdc: m.num,
                                      trimestre: t,
                                      semestre: textoSemestre(t),
                                      modulo_numero: rotuloDocumento(m),
                                    })
                                  }}
                                  className={`rounded-xl border-2 p-2.5 text-left text-sm ${sel ? 'border-primary bg-primary/10 text-primary' : 'border-border bg-card text-slate-700 hover:border-primary/50'}`}
                                >
                                  <strong>{m.rotulo}</strong>
                                  {m.titulo ? ` · ${m.titulo}` : ' · lo define el centro'}
                                  {m.tipo === 'integrado' && (
                                    <span className="block text-xs text-slate-500">
                                      {m.horas} h · {m.semestreEtapa}.º semestre de la etapa ·{' '}
                                      {m.temas.length} contenidos de {carreraCEA}
                                    </span>
                                  )}
                                  {m.tipo === 'regular' && (
                                    <span className="block text-xs text-slate-500">
                                      100 períodos · {m.temas.length} unidades temáticas
                                    </span>
                                  )}
                                </button>
                              )
                            })}
                            {!esPrimariaEpja(datos.grado) && parDeArea(carreraCEA) && (
                              <p className="text-xs text-slate-500">
                                Los dos módulos de {carreraCEA} van en el mismo semestre, junto con{' '}
                                {parDeArea(carreraCEA).areas.find((a) => a !== carreraCEA)}; el otro
                                par de áreas va en el otro semestre ({NORMA.rm} Alternativa, art.
                                45).
                              </p>
                            )}
                          </div>
                        ) : (
                          <p className="text-xs text-slate-500">
                            Elige tu área para ver sus módulos.
                          </p>
                        )
                      ) : cargandoModulos ? (
                        <p className="text-xs text-slate-500">
                          Trayendo los módulos de la carrera…
                        </p>
                      ) : modulosCEA?.length ? (
                        <div className="flex flex-col gap-1.5">
                          {modulosCEA.map((m) => {
                            const romano = romanoDelModulo(datos.grado, m.pos)
                            const sel = Number(datos.num_pdc) === m.pos
                            return (
                              <button
                                key={m.pos}
                                type="button"
                                aria-pressed={sel}
                                onClick={() => {
                                  setNumPdcTocado(true)
                                  setDatos({
                                    ...datos,
                                    num_pdc: m.pos,
                                    modulo_numero: `MÓDULO ${romano}`,
                                  })
                                }}
                                className={`rounded-xl border-2 p-2.5 text-left text-sm ${sel ? 'border-primary bg-primary/10 text-primary' : 'border-border bg-card text-slate-700 hover:border-primary/50'}`}
                              >
                                <strong>Módulo {romano}</strong> · {m.contenido.titulo}
                              </button>
                            )
                          })}
                        </div>
                      ) : (
                        <p className="text-xs text-slate-500">
                          Elige tu carrera para ver sus módulos.
                        </p>
                      )}
                    </div>
                  </div>
                ) : (
                  <div>
                    <p className="text-sm font-medium text-slate-700 mb-2">Trimestre</p>
                    <Pills
                      opciones={TRIMESTRES}
                      valor={datos.trimestre}
                      onChange={(t) => setDatos({ ...datos, trimestre: t })}
                      render={(t) => `${t}°`}
                    />
                  </div>
                )}

                {!ceaPorModulo && (
                  <div>
                    <p className="text-sm font-medium text-slate-700 mb-2">N° de PDC</p>
                    <Pills
                      opciones={NUMEROS_PDC}
                      valor={datos.num_pdc}
                      onChange={(n) => {
                        setNumPdcTocado(true)
                        setDatos({ ...datos, num_pdc: n })
                      }}
                      render={(n) => `PDC ${n}`}
                    />
                    {!numPdcTocado && !borradorRestaurado && pdcsDelContexto.length > 0 && (
                      <p className="mt-1 text-xs text-slate-500">
                        Ya guardaste {pdcsDelContexto.length} PDC de {datos.grado} en este
                        trimestre: te sugerimos el siguiente número.
                      </p>
                    )}
                  </div>
                )}

                {datos.nivel === 'Inicial' && (
                  <div className="rounded-xl bg-primary/5 border border-primary/20 p-3 text-xs text-slate-600 leading-relaxed space-y-1.5">
                    <p>
                      <strong>Carga horaria de Inicial: {CARGA_INICIAL} horas semanales</strong> —
                      integrada (no por campo), 5 horas pedagógicas diarias según la {NORMA.rm}
                      (Art. 7.a), igual en área urbana y rural.
                    </p>
                    <p>
                      <strong>PDC integrado:</strong> tu documento sale en el formato oficial de
                      Inicial (una tabla, campos integrados). Si eliges{' '}
                      <strong>un solo campo</strong>, tendrás 4 semanas con sus temas; si eliges{' '}
                      <strong>varios campos</strong>, cada campo ocupa una semana.
                    </p>
                  </div>
                )}
              </Card>

              {/* Formato del documento. Va AQUÍ y no en la vista previa: el formato
              decide qué columnas se llenan, así que preguntarlo antes de armar
              la propuesta evita que el maestro descubra al final que su
              dirección distrital pedía la otra tabla. */}
              {formatosDeNivel(datos.nivel).length > 1 && (
                <Card className="p-5" data-tour="formato">
                  <SelectorFormatoPDC
                    nivel={datos.nivel}
                    valor={formatoActual}
                    onCambiar={setFormatoSalida}
                  />
                </Card>
              )}

              <Acordeon
                titulo="Datos del documento: fechas, unidad educativa y director (opcional)"
                abierto={acordeonEst}
                onToggle={() => setAcordeonEst(!acordeonEst)}
              >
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
                <Input label="Distrito" value={datos.distrito} onChange={setDato('distrito')} />
                <Input
                  label="Unidad educativa"
                  value={datos.unidad_educativa}
                  onChange={setDato('unidad_educativa')}
                />
                <Input label="Director/a" value={datos.director} onChange={setDato('director')} />
                <Input label="Maestra/o" value={datos.maestro} onChange={setDato('maestro')} />
                {/* En Regular el campo sólo aparece si llegó el objetivo del POA del
                    colegio (enlace del director, lib/poa/poa.js): a quien no lo
                    tiene, la pantalla y el PDC le quedan como siempre. */}
                {datos.nivel !== 'CEA' && datos.objetivo_poa?.trim() && (
                  <div>
                    <p className="mb-1 text-sm font-medium text-slate-700">
                      📋 Objetivo del POA de tu colegio
                    </p>
                    <textarea
                      rows={3}
                      value={datos.objetivo_poa}
                      onChange={setDato('objetivo_poa')}
                      className="w-full rounded-xl border border-border bg-card px-3 py-2 text-sm text-slate-700"
                    />
                    <div className="mt-1 flex items-start justify-between gap-2">
                      <p className="text-xs text-slate-500">
                        Te lo mandó tu director. Va en tu PDC antes del objetivo holístico.
                      </p>
                      <button
                        type="button"
                        onClick={() => setDatos({ ...datos, objetivo_poa: '' })}
                        className="shrink-0 text-xs text-primary underline"
                      >
                        Quitar de este PDC
                      </button>
                    </div>
                  </div>
                )}
                {datos.nivel === 'CEA' && (
                  <div className="space-y-3">
                    <div className="grid grid-cols-2 gap-3">
                      <Input
                        label="Semestre"
                        value={datos.semestre}
                        onChange={setDato('semestre')}
                        placeholder="Primer Semestre"
                      />
                      <Input
                        label="Módulo"
                        value={datos.modulo_numero}
                        onChange={setDato('modulo_numero')}
                        placeholder="MÓDULO I"
                      />
                    </div>
                    {/* Antes se pedía aquí el «PSP del centro», que no se imprimía y que
                    en 2026 ya no se maneja ({NORMA.rm} Art. 5). Lo que sí lleva
                    la planificación modular es esta columna, que salía en blanco. */}
                    <div>
                      <p className="mb-1 text-sm font-medium text-slate-700">
                        Actividades articuladas al POA
                      </p>
                      <textarea
                        rows={3}
                        value={datos.actividades_psp}
                        onChange={setDato('actividades_psp')}
                        placeholder={
                          'Feria productiva del centro\nVisita a la asociación de productores'
                        }
                        className="w-full rounded-xl border border-border bg-card px-3 py-2 text-sm text-slate-700"
                      />
                      <p className="mt-1 text-xs text-slate-500">
                        Una por línea: las actividades del POA de tu centro con las que se articula
                        este módulo.
                      </p>
                    </div>
                    <Input
                      label="Tema generador"
                      value={datos.tema_generador}
                      onChange={setDato('tema_generador')}
                      helper="La problemática o potencialidad del contexto que organiza el módulo."
                    />
                    <Input
                      label="Tiempo"
                      value={datos.tiempo_modulo}
                      onChange={setDato('tiempo_modulo')}
                      placeholder="FEBRERO"
                      helper="El mes en que se desarrolla el módulo, o su duración."
                    />
                    <Input
                      label="Producto del módulo"
                      value={datos.producto_modulo}
                      onChange={setDato('producto_modulo')}
                      helper="El resultado tangible o intangible con que cierra el módulo."
                    />
                    <div>
                      <p className="mb-1 text-sm font-medium text-slate-700">
                        Objetivo holístico anual
                      </p>
                      <textarea
                        rows={2}
                        value={datos.objetivo_holistico_anual}
                        onChange={setDato('objetivo_holistico_anual')}
                        className="w-full rounded-xl border border-border bg-card px-3 py-2 text-sm text-slate-700"
                      />
                    </div>
                    <p className="mb-1 text-sm font-medium text-slate-700">Objetivo General POA</p>
                    <textarea
                      rows={3}
                      value={datos.objetivo_poa}
                      onChange={setDato('objetivo_poa')}
                      placeholder="El objetivo general del POA de tu centro…"
                      className="w-full rounded-xl border border-border bg-card px-3 py-2 text-sm text-slate-700"
                    />
                    <p className="mt-1 text-xs text-slate-500">
                      Es el objetivo de tu centro, no del módulo: va en la planificación junto al
                      objetivo holístico y suele ser el mismo toda la gestión.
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
              </Acordeon>

              {error && <p className="text-sm text-danger">{error}</p>}
              <Button
                size="lg"
                className="w-full"
                onClick={irAPaso2}
                loading={entrandoEditor}
                data-tour="continuar"
              >
                Armar mi plan →
              </Button>
            </>
          )}
        </div>
      )}

      {/* ── PASO 2 con preguntas: temas → ¿sumar algo? → listo ───── */}
      {pasoTerminar && pasoTerminar !== 'listo' && (
        <div className="space-y-4">
          <div className="flex gap-1.5" aria-hidden="true">
            {PASOS_TERMINAR.map((p) => (
              <span
                key={p}
                className={`h-1.5 flex-1 rounded-full ${
                  numeroDePaso(p) <= numeroDePaso(pasoTerminar)
                    ? 'bg-[var(--buho-violeta)]'
                    : 'bg-[var(--buho-arcilla-sombra)]'
                }`}
              />
            ))}
          </div>
          <BuhoDice key={pasoTerminar}>
            <h2 className="text-[19px] font-extrabold leading-tight">
              {lineaDelBuho(pasoTerminar, {
                numero: ceaPorModulo ? nombreDelNumero(datos) : `PDC ${datos.num_pdc}`,
                area: pdc.areas[0]?.area,
                variasAreas: pdc.areas.length > 1,
                grado: datos.grado,
                paralelo: datos.paralelo,
                nivel: datos.nivel,
              })}
            </h2>
            <p className="buho-suave mt-1 text-sm font-semibold">
              {TITULOS_TERMINAR[pasoTerminar].detalle}
            </p>
          </BuhoDice>
          <EditorPDCTabla
            datos={datos}
            pdc={pdc}
            onChange={setPdc}
            pdcsDelMaestro={pdcs}
            pdcGuardadoId={pdcGuardadoId}
            areaActiva={areaActiva}
            onAreaActiva={setAreaActiva}
            necesidadesCuaderno={necesidadesCuaderno}
            guiado={{
              paso: pasoTerminar,
              onAtras: () => irAPasoTerminar(pasoAnterior(pasoTerminar)),
              onSeguir: () =>
                irAPasoTerminar(PASOS_TERMINAR[PASOS_TERMINAR.indexOf(pasoTerminar) + 1]),
              onTabla: verLaTabla,
            }}
          />
          {error && <p className="px-1 text-sm text-danger">{error}</p>}
          <button
            type="button"
            onClick={verLaTabla}
            className="block w-full text-center text-sm text-slate-500 underline underline-offset-2"
          >
            Prefiero ver todo en una sola pantalla
          </button>
        </div>
      )}
      {pasoTerminar === 'listo' && (
        <div>
          <PDCListo
            datos={datos}
            pdc={pdc}
            titulo={[
              ceaPorModulo ? nombreDelNumero(datos) : `PDC ${datos.num_pdc}`,
              pdc.areas.length === 1 ? pdc.areas[0].area : null,
              rotuloPeriodo(datos),
            ]
              .filter(Boolean)
              .join(' · ')}
            numero={ceaPorModulo ? nombreDelNumero(datos) : `PDC ${datos.num_pdc}`}
            lineaCosto={lineaGuardado}
            descargando={descargando}
            yaDescargado={yaDescargado}
            onDescargar={descargarDesdeListo}
            onVistaPrevia={onAbrirVistaPrevia}
            onTabla={verLaTabla}
            onAtras={() => irAPasoTerminar('sumar')}
            queSigue={yaDescargado ? queSigueEnChat() : null}
            opcionesWord={
              <>
                {puedeElegirOrientacion(datos.nivel) && (
                  <div className="flex justify-center">
                    <SelectorOrientacion valor={orientacionActual} onCambiar={cambiarOrientacion} />
                  </div>
                )}
                <MembreteDelPDC
                  sinMembrete={sinMembrete}
                  onCambiar={setSinMembrete}
                  documentos={colorPdc}
                  onDocumentos={setColorPdc}
                />
              </>
            }
          />
          {error && <p className="mt-2 px-1 text-sm text-danger">{error}</p>}
        </div>
      )}

      {/* ── PASO 2: Editor tabla viva multi-área ─────────────────── */}
      {paso === 2 && !pasoTerminar && (
        <div className="space-y-4">
          <EditorPDCTabla
            datos={datos}
            pdc={pdc}
            onChange={setPdc}
            pdcsDelMaestro={pdcs}
            pdcGuardadoId={pdcGuardadoId}
            areaActiva={areaActiva}
            onAreaActiva={setAreaActiva}
            necesidadesCuaderno={necesidadesCuaderno}
          />

          {error && (
            <div className="flex flex-wrap items-center justify-between gap-2 px-1">
              <p className="text-sm text-danger">{error}</p>
              {/* El único momento en que el maestro tiene el problema delante.
                  Antes de esto, avisar exigía bajar al pie de página: en un año
                  llegó un solo mensaje. */}
              <button
                type="button"
                onClick={() =>
                  abrirAyuda({
                    tipo: 'problema',
                    contexto: {
                      accion: 'guardar o descargar el PDC',
                      nivel: datos.nivel,
                      area: pdc.areas.map((a) => a.area).join(', '),
                      grado: datos.grado,
                      trimestre: datos.trimestre,
                      pdcId: pdcGuardadoId ?? '',
                      error,
                    },
                  })
                }
                className="text-xs font-medium text-primary underline hover:no-underline"
              >
                Avisar al equipo →
              </button>
            </div>
          )}

          {/* Sin plan armado, el panel ofrece SÓLO armarlo. En el celular el panel
              completo tapaba casi media pantalla —justo la pregunta «¿Con qué temas
              armamos tu plan?»— y lo único a la vista era «Descargar mi PDC»: 36
              maestros nuevos lo pulsaron con el plan vacío y 1 de cada 5 se fue sin
              armarlo (medido el 07-10-2026). */}
          {sinArmar ? (
            <div
              data-tour="acciones"
              className="tarjeta-buho sticky bottom-16 md:bottom-4 z-10 flex items-center gap-3 p-2.5 shadow-lg"
            >
              <button
                type="button"
                onClick={() => setPaso(1)}
                className="shrink-0 px-1 text-xs text-slate-500 hover:text-primary"
              >
                ← Datos
              </button>
              <Button
                className="flex-1"
                onClick={() => {
                  track('armar_desde_barra', { nivel: datos.nivel })
                  window.dispatchEvent(new Event(EVENTO_FALTA_ARMAR))
                }}
              >
                <Icono nombre="rayo" /> Siguiente: armar mi plan
              </Button>
            </div>
          ) : (
            /* Lo que el maestro vino a buscar es el Word, y el botón principal era
              «Guardar en historial»: la descarga vivía dentro de «Vista previa».
              Descargar ya guarda y cobra lo mismo, así que es el botón principal;
              guardar sin descargar queda como enlace. */
            <>
              {/* Sólo los botones quedan pegados abajo: con «ya descargado», «Crear el
                  PDC N° 2», el Cuaderno y el membrete, la barra fija tapaba más de
                  media pantalla del celular y no dejaba ver el plan (30-12-2026). */}
              <div className="tarjeta-buho space-y-2 p-3">
                {/* Que se vea que su trabajo está a salvo y cuánto cuesta, en UNA línea:
                eran dos renglones más el selector de hoja, y en el celular el panel
                se comía media pantalla. */}
                {lineaGuardado && (
                  <p className="text-center text-[11px] leading-snug text-slate-500">
                    {lineaGuardado}
                  </p>
                )}
                {/* La hoja se elegía sólo dentro de la vista previa: quien descargaba
                directo se llevaba siempre la vertical sin saber que había otra. */}
                {yaDescargado && queSigue()}
                {/* En el celular la hoja se elige dentro de la vista previa (también
                tiene el selector): aquí era otro renglón tapando el plan. */}
                {puedeElegirOrientacion(datos.nivel) && (
                  <div className="hidden justify-center md:flex">
                    <SelectorOrientacion valor={orientacionActual} onCambiar={cambiarOrientacion} />
                  </div>
                )}
                <MembreteDelPDC
                  sinMembrete={sinMembrete}
                  onCambiar={setSinMembrete}
                  documentos={colorPdc}
                  onDocumentos={setColorPdc}
                />
                <div className="flex items-center justify-between px-1 text-xs">
                  <button
                    type="button"
                    onClick={() => setPaso(1)}
                    className="text-slate-500 hover:text-primary"
                  >
                    ← Datos básicos
                  </button>
                  <button
                    type="button"
                    onClick={onGuardar}
                    disabled={guardando}
                    className="text-slate-500 hover:text-primary disabled:opacity-50"
                  >
                    {guardando ? 'Guardando…' : 'Guardar y seguir después'}
                  </button>
                </div>
              </div>
              <div
                data-tour="acciones"
                className="tarjeta-buho sticky bottom-16 md:bottom-4 z-10 p-2.5 shadow-lg md:p-3"
              >
                {/* En el celular «Descargar» va solo arriba y «Ver»/«Evaluar» debajo:
                  los tres en una fila no entraban y «Evaluar» se salía por la
                  derecha (30-12-2026). */}
                <div className="flex flex-wrap gap-2 sm:flex-nowrap">
                  <Button
                    className="basis-full sm:basis-auto sm:flex-1"
                    loading={descargando}
                    onClick={onDescargarDesdePrevia}
                    data-tour="descargar"
                  >
                    <Icono nombre="descargar" /> Descargar mi PDC
                  </Button>
                  <Button
                    variant="secondary"
                    className="flex-1 sm:flex-none"
                    onClick={onAbrirVistaPrevia}
                    data-tour="vista-previa"
                    aria-label="Vista previa"
                  >
                    <Icono nombre="ojo" /> <span className="sm:hidden">Ver</span>
                    <span className="hidden sm:inline">Vista previa</span>
                  </Button>
                  <Button
                    variant="secondary"
                    className="flex-1 sm:flex-none"
                    onClick={onAbrirEvaluacion}
                    aria-label="Evaluación"
                  >
                    <Icono nombre="portapapeles" /> <span className="sm:hidden">Evaluar</span>
                    <span className="hidden sm:inline">Evaluación</span>
                  </Button>
                </div>
              </div>
            </>
          )}
        </div>
      )}

      <VistaPreviaPDC
        open={vistaPreviaAbierta}
        onClose={() => setVistaPreviaAbierta(false)}
        datos={vistaPreviaAbierta ? aFormatoPDC() : null}
        advertencia={
          sinArmar
            ? 'Borrador vacío: todavía no armaste tu plan. Cierra la vista previa y pulsa «Armar mi plan».'
            : areasSinObjetivo.length > 0
              ? `Borrador incompleto: falta el objetivo de aprendizaje en ${areasSinObjetivo.join(', ')}. Podrás descargar cuando lo completes.`
              : ''
        }
        onConfirmar={onDescargarDesdePrevia}
        descargando={descargando}
        formato={formatoActual}
        orientacion={orientacionActual}
        onCambiarOrientacion={puedeElegirOrientacion(datos.nivel) ? cambiarOrientacion : null}
        etiquetaArreglo={etiquetaArreglo}
        onArreglar={onArreglar}
        enLinea={vistaPreviaAbierta ? pdc.areas.reduce((n, a) => n + recursosEnLinea(a), 0) : 0}
        onSinInternet={() =>
          setPdc((prev) => ({ ...prev, areas: prev.areas.map(adaptarSinInternet) }))
        }
        conIntegrador={vistaPreviaAbierta ? pdc.areas.filter(puedeLlevarIntegrador).length : 0}
        onIntegrador={() =>
          setPdc((prev) => ({ ...prev, areas: prev.areas.map(agregarProductoIntegrador) }))
        }
        miniProyectos={miniDelTrimestre?.proyectos ?? []}
        proyectoDelTrimestre={miniDelTrimestre?.delTrimestre ?? null}
        // Ya puesto en la Producción, no se ofrece de nuevo; la hoja aparte sí.
        onMiniProyecto={
          vistaPreviaAbierta &&
          pdc.areas.some((x) => puedeLlevarMiniProyecto(x, { nivel: datos.nivel }))
            ? (proyectoId) => {
                if (miniDelTrimestre) recordarProyecto(miniDelTrimestre.clave, proyectoId)
                setPdc((prev) => ({
                  ...prev,
                  areas: prev.areas.map((a) =>
                    agregarMiniProyecto(a, {
                      nivel: datos.nivel,
                      numPdc: datos.num_pdc,
                      proyectoId,
                    }),
                  ),
                }))
              }
            : null
        }
        miniProyectoPuesto={
          vistaPreviaAbierta &&
          pdc.areas.some((a) =>
            (a.semanas ?? []).some((s) =>
              String(s?.secuencia?.produccion?.texto ?? '').includes(MARCA_MINI_PROYECTO),
            ),
          )
        }
        onFichaMiniProyecto={(proyectoId) => {
          if (!miniDelTrimestre) return undefined
          const { area: a, proyectos: opciones, clave } = miniDelTrimestre
          const p = opciones.find((x) => x.id === proyectoId) ?? opciones[0]
          recordarProyecto(clave, p.id)
          return bajarHoja(async () => {
            const { fichaMiniProyectoPdf } = await import('../lib/sentido/fichaMiniProyectoPdf.js')
            const doc = fichaMiniProyectoPdf(p, {
              area: a.area,
              curso: [datos.grado, datos.nivel].filter(Boolean).join(' de '),
              unidadEducativa: datos.unidad_educativa,
            })
            return { doc, nombre: `mini-proyecto-${p.id}.pdf` }
          })
        }}
        unidades={vistaPreviaAbierta ? unidadesParaPdc(pdc.areas, { nivel: datos.nivel }) : []}
        onUnidad={
          vistaPreviaAbierta && pdc.areas.some(puedeLlevarUnidad)
            ? (fenomenoId) =>
                setPdc((prev) => ({
                  ...prev,
                  areas: prev.areas.map((a) => agregarUnidadIntegrada(a, { fenomenoId })),
                }))
            : null
        }
        onFichaUnidad={(fenomenoId) => {
          const f = unidadesParaPdc(pdc.areas, { nivel: datos.nivel }).find(
            (x) => x.id === fenomenoId,
          )
          if (!f) return undefined
          return bajarHoja(async () => {
            const { fichaUnidadIntegradaPdf } =
              await import('../lib/sentido/fichaUnidadIntegradaPdf.js')
            const doc = fichaUnidadIntegradaPdf(f, {
              curso: [datos.grado, datos.nivel].filter(Boolean).join(' de '),
              unidadEducativa: datos.unidad_educativa,
            })
            return { doc, nombre: `unidad-integrada-${f.id}.pdf` }
          })
        }}
        // Las fichas pesan: se bajan recién al pedir una. La lista sólo filtra el nivel.
        areasConOficios={
          vistaPreviaAbierta && /secundaria/i.test(String(datos.nivel ?? ''))
            ? [...new Set(pdc.areas.map((a) => a.area).filter(Boolean))]
            : []
        }
        onFichaOficios={(area) =>
          bajarHoja(async () => {
            const [{ fichaDeOficios }, { fichaOficiosPdf }] = await Promise.all([
              import('../lib/sentido/oficiosPorArea.js'),
              import('../lib/sentido/fichaOficiosPdf.js'),
            ])
            const ficha = fichaDeOficios({ nivel: datos.nivel, area })
            if (!ficha) {
              toast('Esta área todavía no tiene ficha de oficios y carreras.', 'info')
              return null
            }
            const doc = fichaOficiosPdf(ficha, {
              curso: [datos.grado, datos.nivel].filter(Boolean).join(' de '),
              unidadEducativa: datos.unidad_educativa,
            })
            return { doc, nombre: `oficios-y-carreras-${ficha.id}.pdf` }
          })
        }
      />
      <EvaluacionModal
        open={evaluacionAbierta}
        onClose={() => setEvaluacionAbierta(false)}
        pdc={evaluacionAbierta ? aFormatoPDC() : null}
      />
    </div>
  )
}
