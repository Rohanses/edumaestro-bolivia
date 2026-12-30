import { useEffect, useMemo, useState } from 'react'
import { nombreOrientacion, orientacionDe, orientacionPreferida } from '../lib/formatoPreferido.js'
import { guardarOrientacionPreferida } from '../lib/preferenciasQueries.js'
import { siEsVersionVieja } from '../lib/recargaPorVersion.js'
import { Link, useNavigate } from 'react-router-dom'
import { usePDC } from '../hooks/usePDC.js'
import { useAuth } from '../hooks/useAuth.js'
import { track } from '../lib/analytics.js'
import { descargarPDCGuardado } from '../lib/pdcGuardado.js'
import { clonarPDCComoBorrador } from '../lib/clonarPDC.js'
import { agruparPDCs, areasDePDC, masReciente, nombreTrimestre } from '../lib/misPDC.js'
import { borrarBorrador, leerBorrador, listarBorradores } from '../lib/pdcBorradoresQueries.js'
import { nombreDelNumero } from '../lib/ceaSemestral.js'
import { borradoresVigentes, copiasDe } from '../lib/borradoresVigentes.js'
import { restaurarBorradorDeCuenta } from '../lib/borradorNuevoPDC.js'
import { useAbrirSiguientePDC } from '../hooks/useAbrirSiguientePDC.js'
import { compartirPDCPorWhatsApp } from '../lib/compartirWhatsApp.js'
import EvaluacionModal from '../components/EvaluacionModal.jsx'
import { useToast } from '../components/ui/Toast.jsx'
import Card from '../components/ui/Card.jsx'
import Modal from '../components/ui/Modal.jsx'
import Button from '../components/ui/Button.jsx'
import Badge from '../components/ui/Badge.jsx'
import { traducirError } from '../lib/traducirError.js'
import { ICONOS } from '../components/iconosH.jsx'
import { CabeceraAzul, Fila, Icono } from '../components/DisenoH.jsx'
import { useCuadernoGuardado } from '../hooks/useNeeDelCuaderno.js'
import { conDestino, esParaCuaderno, idsDelCuaderno, lineaDelPDC } from '../lib/pdcsDelCuaderno.js'
import { gradoLegible } from '../lib/chatBuho.js'

const COLOR_NIVEL = {
  Inicial: 'amber',
  Primaria: 'green',
  Secundaria: 'blue',
  Multigrado: 'green',
  Modular: 'purple',
  Especial: 'teal',
}

const TONO_ACCION = {
  primary: 'text-primary hover:bg-primary/10',
  slate: 'text-slate-600 hover:bg-slate-100',
  success: 'text-success hover:bg-success/10',
  danger: 'text-danger hover:bg-danger/10',
}

/** Acción del Historial: ícono + etiqueta visible (intuitiva sin depender de tooltip). */
function AccionBtn({ etiqueta, onClick, tono = 'primary', cargando = false, children }) {
  return (
    <button
      type="button"
      onClick={onClick}
      disabled={cargando}
      title={etiqueta}
      aria-label={etiqueta}
      className={`flex flex-col items-center gap-0.5 rounded-lg px-2 py-1 text-[10px] font-medium disabled:opacity-60 ${TONO_ACCION[tono]}`}
    >
      {cargando ? (
        <span className="h-4.5 w-4.5 rounded-full border-2 border-current border-t-transparent animate-spin" />
      ) : (
        children
      )}
      <span>{etiqueta}</span>
    </button>
  )
}

export default function Historial() {
  const { user, profile, refreshProfile } = useAuth()
  // La hoja de todos los PDC: la recién elegida o la de la cuenta.
  const [hojaElegida, setHojaElegida] = useState(null)
  const hoja = hojaElegida ?? orientacionPreferida() ?? profile?.formato_pdc ?? null
  const { pdcs, loading, fetchPDCs, updatePDC, deletePDC } = usePDC()
  const navigate = useNavigate()
  const { toast, confirmar } = useToast()
  const abrirSiguientePDC = useAbrirSiguientePDC()
  const [busqueda, setBusqueda] = useState('')
  // Qué PDC tiene sus acciones abiertas y qué trimestres están desplegados.
  // `null` = lo de entrada: el PDC más reciente y su trimestre.
  const [seleccionadoId, setSeleccionadoId] = useState(null)
  const [abiertos, setAbiertos] = useState(null)
  const [aEliminar, setAEliminar] = useState(null)
  const [eliminando, setEliminando] = useState(false)
  const [aClonar, setAClonar] = useState(null)
  const [aEvaluar, setAEvaluar] = useState(null)
  const [descargandoId, setDescargandoId] = useState(null)
  const [compartiendoId, setCompartiendoId] = useState(null)
  // Los PDC del cuaderno, protegidos, y los hechos para otros, aparte
  // (pedido del usuario, 05-11-2026; ver lib/pdcsDelCuaderno.js).
  const cuadernoGuardado = useCuadernoGuardado(user?.id)
  const delCuaderno = useMemo(() => idsDelCuaderno(cuadernoGuardado), [cuadernoGuardado])
  const enCuaderno = (p) => delCuaderno.has(String(p?.id))
  // Dos líneas de trabajo que no se mezclan (dueño, 30-12-2026): lo del
  // Cuaderno y lo hecho para colegas, otros colegios o de prueba.
  const linea = (p) => lineaDelPDC(p, delCuaderno)
  const [vista, setVista] = useState('cuaderno')
  const [moviendoId, setMoviendoId] = useState(null)
  const moverDeLinea = async (p, aCuaderno) => {
    setMoviendoId(p.id)
    try {
      await updatePDC(p.id, {
        formato_salida: conDestino(
          p.formato_salida,
          aCuaderno ? 'cuaderno' : '',
          aCuaderno ? (cuadernoGuardado?.unidades?.activa ?? 'u1') : null,
        ),
      })
      toast(aCuaderno ? 'Listo: pasó a Mi Cuaderno.' : 'Listo: quedó aparte, fuera de tu Cuaderno.', 'success')
      setSeleccionadoId(p.id)
      setVista(aCuaderno ? 'cuaderno' : 'otros')
      setAbiertos(null)
    } catch (e) {
      toast(traducirError(e), 'error')
    } finally {
      setMoviendoId(null)
    }
  }

  // Descarga con feedback: generar el .docx tarda (carga diferida de `docx`),
  // así que el botón muestra un spinner y avisa si algo falla.
  const onDescargar = async (p) => {
    if (descargandoId) return
    setDescargandoId(p.id)
    try {
      await descargarPDCGuardado(p)
      // Sin esto el embudo medía mal: quien guardaba y bajaba el Word después
      // desde aquí contaba como «guardó pero nunca descargó».
      track('docx_descargado_historial', { nivel: p.nivel })
      toast('⬇️ Descargando tu PDC en Word', 'info')
    } catch (e) {
      if (siEsVersionVieja(e, { avisar: (m) => toast(m, 'info') })) return
      toast(`No se pudo descargar: ${traducirError(e)}`, 'error')
    } finally {
      setDescargandoId(null)
    }
  }

  // Compartir por WhatsApp es GRATIS: el PDC ya gastó su crédito al guardarse
  // (modelo de créditos: los derivados no cuestan). En móvil envía el .docx por
  // la hoja nativa; en escritorio descarga y abre WhatsApp con el mensaje.
  const onCompartir = async (p) => {
    if (compartiendoId) return
    setCompartiendoId(p.id)
    try {
      const resultado = await compartirPDCPorWhatsApp(p)
      if (resultado === 'descargado') {
        toast('Se descargó el Word y abrimos WhatsApp: adjunta el archivo en el chat.', 'info')
      } else if (resultado === 'compartido') {
        toast('📄 Documento enviado a WhatsApp', 'exito')
      }
    } catch (e) {
      if (siEsVersionVieja(e, { avisar: (m) => toast(m, 'info') })) return
      toast(`No se pudo compartir: ${traducirError(e)}`, 'error')
    } finally {
      setCompartiendoId(null)
    }
  }

  const confirmarClonar = () => {
    if (!aClonar) return
    // PDC modular: su payload completo vive en pdc_areas.modular → se restaura
    // como borrador del editor modular (clave propia) y se abre ese flujo.
    if (aClonar.nivel === 'Modular' && aClonar.pdc_areas?.modular) {
      const m = aClonar.pdc_areas.modular
      localStorage.setItem(
        'edumaestro:borrador-pdc-modular',
        JSON.stringify({
          datos: m,
          pdc: {
            objetivoHolistico: m.objetivoHolistico ?? '',
            areas: m.areas ?? [],
            adaptaciones: m.adaptaciones ?? { general: '', significativas: [] },
          },
          ts: Date.now(),
        }),
      )
      setAClonar(null)
      navigate('/nuevo-pdc-modular')
      return
    }
    if (aClonar.nivel === 'Multigrado' && aClonar.pdc_areas?.multigrado) {
      const m = aClonar.pdc_areas.multigrado
      localStorage.setItem(
        'edumaestro:borrador-pdc-multigrado',
        JSON.stringify({
          datos: m,
          pdc: {
            nucleo: m.nucleo ?? '',
            productoComun: m.productoComun ?? '',
            objetivoHolistico: m.objetivoHolistico ?? '',
            eje: m.eje ?? 'pregunta',
            areas: m.areas ?? [],
            porColumna: m.porColumna ?? {},
            adaptaciones: m.adaptaciones ?? { general: '', significativas: [] },
          },
          ts: Date.now(),
        }),
      )
      setAClonar(null)
      navigate('/nuevo-pdc-multigrado')
      return
    }
    if (aClonar.nivel === 'Especial' && aClonar.pdc_areas?.especial) {
      const e = aClonar.pdc_areas.especial
      localStorage.setItem(
        'edumaestro:borrador-pdc-especial',
        JSON.stringify({
          datos: e,
          pdc: {
            objetivoHolistico: e.objetivoHolistico ?? '',
            objetivoTrimestre: e.objetivoTrimestre ?? '',
            areas: e.areas ?? [],
            adaptaciones: e.adaptaciones ?? { general: '', significativas: [] },
          },
          ts: Date.now(),
        }),
      )
      setAClonar(null)
      navigate('/nuevo-pdc-especial')
      return
    }
    clonarPDCComoBorrador(aClonar)
    setAClonar(null)
    navigate('/nuevo-pdc')
  }

  // Con lo guardado en el equipo la lista sale al instante; mientras, se baja
  // del servidor sólo lo nuevo (lib/sincronizarPDCs.js).
  useEffect(() => {
    fetchPDCs({ userId: user?.id, alInstante: true })
  }, [fetchPDCs, user?.id])

  // Los PDC sin terminar viven aparte (no cuestan créditos hasta descargarlos) y
  // se muestran arriba: son en los que el maestro estaba trabajando.
  const [borradores, setBorradores] = useState([])
  useEffect(() => {
    if (!user?.id) return
    listarBorradores()
      .then(setBorradores)
      .catch(() => {
        /* sin red: sólo se ven los PDC terminados */
      })
  }, [user?.id])

  // La lista trae sólo un resumen de cada borrador; el PDC completo se pide
  // aquí. Nunca se restaura el resumen: se guardaría encima del borrador.
  const [abriendoBorrador, setAbriendoBorrador] = useState(null)
  const seguirBorrador = async (b) => {
    if (abriendoBorrador) return
    setAbriendoBorrador(b.id)
    try {
      const completo = b._resumen ? await leerBorrador(b.id) : b
      navigate(restaurarBorradorDeCuenta({ id: completo.id, payload: completo.payload }))
    } catch (e) {
      toast(`${e.message} Revisa tu conexión e inténtalo de nuevo.`, 'error')
    } finally {
      setAbriendoBorrador(null)
    }
  }

  const descartarBorrador = async (b) => {
    const ok = await confirmar({
      titulo: 'Descartar este PDC',
      mensaje: '¿Borrar el PDC sin terminar? No se puede deshacer.',
      textoConfirmar: 'Descartar',
      peligro: true,
    })
    if (!ok) return
    // Con él se van sus copias viejas del mismo PDC, que no se muestran: si no,
    // la siguiente aparecería en su lugar.
    const fuera = [b, ...copiasDe(b, borradores)].map((x) => x.id)
    await Promise.all(fuera.map((id) => borrarBorrador(id).catch(() => {})))
    setBorradores((lista) => lista.filter((x) => !fuera.includes(x.id)))
  }

  // Sólo los de verdad a medias (lib/borradoresVigentes.js).
  const sinTerminar = borradoresVigentes(borradores, pdcs)

  // En la lista no cabe el nombre de seis áreas, así que se muestra la primera
  // y un contador; el detalle completo va en el tooltip.
  const etiquetaAreas = (p) => {
    const lista = areasDePDC(p)
    if (lista.length <= 1) return lista[0] ?? ''
    return (
      <span title={lista.join(' · ')}>
        {lista[0]} <span className="font-normal text-slate-500">+{lista.length - 1}</span>
      </span>
    )
  }

  // `_local` lo pone `respaldoLocal.leerPDCs()`: la lista vino del respaldo.
  const deRespaldo = pdcs.length > 0 && pdcs.every((p) => p._local)
  const guardadoEn =
    deRespaldo && pdcs[0]._guardadoEn
      ? new Date(pdcs[0]._guardadoEn).toLocaleDateString('es-BO', {
          day: 'numeric',
          month: 'long',
        })
      : null

  // La búsqueda sólo aparece con muchos PDC: con pocos, los grupos ya se ven.
  const termino = busqueda
    .normalize('NFD')
    .replace(/[\u0300-\u036f]/g, '')
    .toLowerCase()
    .trim()
  const coincide = (p) =>
    !termino ||
    [...areasDePDC(p), p.grado, p.nivel]
      .join(' ')
      .normalize('NFD')
      .replace(/[\u0300-\u036f]/g, '')
      .toLowerCase()
      .includes(termino)
  const cuantosCuaderno = pdcs.filter((p) => linea(p) === 'cuaderno').length
  const cuantosOtros = pdcs.length - cuantosCuaderno
  // Con una sola línea no hay nada que separar: se ve todo, sin pestañas.
  const conLineas = cuantosCuaderno > 0 && cuantosOtros > 0
  const lineaVista = conLineas ? vista : null
  const enLaVista = (p) => !lineaVista || linea(p) === lineaVista
  const bloques = useMemo(
    () => agruparPDCs(pdcs.filter((p) => enLaVista(p) && coincide(p))),
    [pdcs, termino, lineaVista, delCuaderno], // eslint-disable-line react-hooks/exhaustive-deps
  )
  const seleccionado =
    seleccionadoId ?? masReciente(pdcs.filter(enLaVista))?.id ?? null
  const abiertosAhora = abiertos ?? new Set(bloques[0] ? [bloques[0].clave] : [])
  const alternarBloque = (clave) => {
    const nuevo = new Set(abiertosAhora)
    if (nuevo.has(clave)) nuevo.delete(clave)
    else nuevo.add(clave)
    setAbiertos(nuevo)
  }

  const confirmarEliminar = async () => {
    if (!aEliminar) return
    setEliminando(true)
    try {
      await deletePDC(aEliminar.id)
      setAEliminar(null)
    } catch (e) {
      // Sin esto, si fallaba la red el botón dejaba de girar y el modal seguía
      // abierto sin decir nada: parecía que «Eliminar» no hacía caso.
      toast(`No se pudo eliminar: ${traducirError(e)}`, 'error')
    } finally {
      setEliminando(false)
    }
  }

  // Las 6 acciones de un PDC, reutilizadas en la tabla (escritorio) y en las
  // tarjetas (móvil) para mantener una sola fuente de verdad.
  const acciones = (p) => (
    <>
      <AccionBtn
        etiqueta="Descargar"
        cargando={descargandoId === p.id}
        onClick={() => onDescargar(p)}
      >
        <svg
          className="h-4.5 w-4.5"
          fill="none"
          viewBox="0 0 24 24"
          stroke="currentColor"
          strokeWidth={2}
        >
          <path
            strokeLinecap="round"
            strokeLinejoin="round"
            d="M3 16.5v2.25A2.25 2.25 0 0 0 5.25 21h13.5A2.25 2.25 0 0 0 21 18.75V16.5M16.5 12 12 16.5m0 0L7.5 12m4.5 4.5V3"
          />
        </svg>
      </AccionBtn>
      {/* La evaluación derivada aún no aplica a los formatos con parrilla propia */}
      {!['Modular', 'Especial', 'Multigrado'].includes(p.nivel) && (
        <AccionBtn etiqueta="Materiales" onClick={() => setAEvaluar(p)}>
          <svg
            className="h-4.5 w-4.5"
            fill="none"
            viewBox="0 0 24 24"
            stroke="currentColor"
            strokeWidth={2}
          >
            <path
              strokeLinecap="round"
              strokeLinejoin="round"
              d="M9 12h3.75M9 15h3.75M9 18h3.75m3 .75H18a2.25 2.25 0 0 0 2.25-2.25V6.108c0-1.135-.845-2.098-1.976-2.192a48.424 48.424 0 0 0-1.123-.08m-5.801 0c-.065.21-.1.433-.1.664 0 .414.336.75.75.75h4.5a.75.75 0 0 0 .75-.75 2.25 2.25 0 0 0-.1-.664m-5.8 0A2.251 2.251 0 0 1 13.5 2.25H15c1.012 0 1.867.668 2.15 1.586m-5.8 0c-.376.023-.75.05-1.124.08C9.095 4.01 8.25 4.973 8.25 6.108V8.25m0 0H4.875c-.621 0-1.125.504-1.125 1.125v11.25c0 .621.504 1.125 1.125 1.125h9.75c.621 0 1.125-.504 1.125-1.125V9.375c0-.621-.504-1.125-1.125-1.125H8.25Z"
            />
          </svg>
        </AccionBtn>
      )}
      <AccionBtn etiqueta="Clonar" tono="slate" onClick={() => setAClonar(p)}>
        <svg
          className="h-4.5 w-4.5"
          fill="none"
          viewBox="0 0 24 24"
          stroke="currentColor"
          strokeWidth={2}
        >
          <path
            strokeLinecap="round"
            strokeLinejoin="round"
            d="M15.75 17.25v3.375c0 .621-.504 1.125-1.125 1.125h-9.75a1.125 1.125 0 0 1-1.125-1.125V7.875c0-.621.504-1.125 1.125-1.125H6.75a9.06 9.06 0 0 1 1.5.124m7.5 10.376h3.375c.621 0 1.125-.504 1.125-1.125V11.25c0-4.46-3.243-8.161-7.5-8.876a9.06 9.06 0 0 0-1.5-.124H9.375c-.621 0-1.125.504-1.125 1.125v3.5m7.5 10.375H9.375a1.125 1.125 0 0 1-1.125-1.125v-9.25m12 6.625v-1.875a3.375 3.375 0 0 0-3.375-3.375h-1.5a1.125 1.125 0 0 1-1.125-1.125v-1.5a3.375 3.375 0 0 0-3.375-3.375H9.75"
          />
        </svg>
      </AccionBtn>
      <AccionBtn
        etiqueta="WhatsApp"
        tono="success"
        cargando={compartiendoId === p.id}
        onClick={() => onCompartir(p)}
      >
        <svg className="h-4.5 w-4.5" viewBox="0 0 24 24" fill="currentColor">
          <path d="M17.472 14.382c-.297-.149-1.758-.867-2.03-.967-.273-.099-.471-.148-.67.15-.197.297-.767.966-.94 1.164-.173.199-.347.223-.644.075-.297-.15-1.255-.463-2.39-1.475-.883-.788-1.48-1.761-1.653-2.059-.173-.297-.018-.458.13-.606.134-.133.298-.347.446-.52.149-.174.198-.298.298-.497.099-.198.05-.371-.025-.52-.075-.149-.669-1.612-.916-2.207-.242-.579-.487-.5-.669-.51-.173-.008-.371-.01-.57-.01-.198 0-.52.074-.792.372s-1.04 1.016-1.04 2.479 1.065 2.876 1.213 3.074c.149.198 2.096 3.2 5.077 4.487.709.306 1.262.489 1.694.626.712.226 1.36.194 1.872.118.571-.085 1.758-.719 2.006-1.413.248-.694.248-1.289.173-1.413-.074-.124-.272-.198-.57-.347m-5.421 7.403h-.004a9.87 9.87 0 0 1-5.031-1.378l-.361-.214-3.741.982.998-3.648-.235-.374a9.86 9.86 0 0 1-1.51-5.26c.001-5.45 4.436-9.884 9.888-9.884 2.64 0 5.122 1.03 6.988 2.898a9.825 9.825 0 0 1 2.893 6.994c-.003 5.45-4.437 9.884-9.885 9.884m8.413-18.297A11.815 11.815 0 0 0 12.05 0C5.495 0 .16 5.335.157 11.892c0 2.096.547 4.142 1.588 5.945L.057 24l6.305-1.654a11.882 11.882 0 0 0 5.683 1.448h.005c6.554 0 11.89-5.335 11.893-11.893a11.821 11.821 0 0 0-3.48-8.413Z" />
        </svg>
      </AccionBtn>
      <AccionBtn
        etiqueta="Eliminar"
        tono="danger"
        onClick={() =>
          enCuaderno(p)
            ? toast(
                'Este PDC lo usa tu cuaderno pedagógico: no se borra desde aquí. Si ya no lo quieres, en el cuaderno elige otro o «Ninguno» para ese PDC.',
                'info',
              )
            : setAEliminar(p)
        }
      >
        <svg
          className="h-4.5 w-4.5"
          fill="none"
          viewBox="0 0 24 24"
          stroke="currentColor"
          strokeWidth={2}
        >
          <path
            strokeLinecap="round"
            strokeLinejoin="round"
            d="m14.74 9-.346 9m-4.788 0L9.26 9m9.968-3.21c.342.052.682.107 1.022.166m-1.022-.165L18.16 19.673a2.25 2.25 0 0 1-2.244 2.077H8.084a2.25 2.25 0 0 1-2.244-2.077L4.772 5.79m14.456 0a48.108 48.108 0 0 0-3.478-.397m-12 .562c.34-.059.68-.114 1.022-.165m0 0a48.11 48.11 0 0 1 3.478-.397m7.5 0v-.916c0-1.18-.91-2.164-2.09-2.201a51.964 51.964 0 0 0-3.32 0c-1.18.037-2.09 1.022-2.09 2.201v.916m7.5 0a48.667 48.667 0 0 0-7.5 0"
          />
        </svg>
      </AccionBtn>
    </>
  )

  return (
    // Estilo del búho (30-12-2026): el mismo fondo y las tarjetas de arcilla
    // del Inicio y del PDC; los colores salen del puente de index.css.
    <div className="chat-buho -mx-4 -mt-6 min-h-[calc(100vh-3rem)] space-y-5 px-4 pb-8 pt-4 md:mx-0 md:mt-0 md:rounded-3xl md:px-6">
      <CabeceraAzul
        buho
        titulo="Mis PDC"
        subtitulo={
          pdcs.length
            ? `${pdcs.length} PDC guardado${pdcs.length === 1 ? '' : 's'} · ordenados por trimestre`
            : 'Ordenados por trimestre: en cada materia ves qué tienes y creas el que sigue.'
        }
        accion={
          <Link
            to="/nuevo-pdc"
            aria-label="Crear PDC"
            className="arcilla-principal flex h-12 w-12 shrink-0 items-center justify-center"
          >
            <Icono d={ICONOS.mas} />
          </Link>
        }
      />

      {/* El buscador queda arriba; la hoja de todos va plegada al final (2026-12-30):
          se elige una vez y estorbaba antes de la lista. */}
      {pdcs.length > 6 && (
        <input
          type="search"
          value={busqueda}
          onChange={(e) => setBusqueda(e.target.value)}
          placeholder="Buscar materia, grado o nivel"
          aria-label="Buscar en mis PDC"
          className="w-full rounded-xl border border-border bg-surface px-3.5 py-2.5 text-sm focus:border-primary focus:outline-none focus:ring-2 focus:ring-primary/40"
        />
      )}

      {conLineas && (
        <div className="flex gap-1.5" role="group" aria-label="Qué PDC ver">
          {[
            { valor: 'cuaderno', texto: `📒 Mi Cuaderno (${cuantosCuaderno})` },
            { valor: 'otros', texto: `👥 Colegas y pruebas (${cuantosOtros})` },
          ].map((o) => (
            <button
              key={o.valor}
              type="button"
              aria-pressed={o.valor === lineaVista}
              onClick={() => {
                setVista(o.valor)
                setSeleccionadoId(null)
                setAbiertos(null)
              }}
              className={`flex-1 rounded-xl border-2 px-3 py-2 text-sm font-semibold ${
                o.valor === lineaVista
                  ? 'border-primary bg-primary text-white'
                  : 'border-border bg-card text-slate-700'
              }`}
            >
              {o.texto}
            </button>
          ))}
        </div>
      )}

      {/* Lo que se está viendo salió del respaldo del equipo, no del servidor.
          Se dice para que nadie crea que perdió un PDC que guardó en otro lado:
          descargar funciona igual, y no vuelve a cobrar créditos. */}
      {deRespaldo && (
        <Card className="border-amber-200 bg-amber-50 p-3 text-sm text-amber-800">
          <strong className="font-semibold">Sin conexión.</strong> Estos son los PDC guardados en
          este equipo{guardadoEn ? ` el ${guardadoEn}` : ''}. Puedes descargarlos en Word; si
          creaste alguno desde otro equipo, aparecerá cuando vuelva la señal.
        </Card>
      )}

      {/* Sin terminar: gratis hasta que se descargan, y siguen desde cualquier
          equipo. Antes se cobraba al guardar y 238 maestros pagaron por un PDC
          que nunca se llevaron. */}
      {sinTerminar.length > 0 && (
        <Card className="p-5">
          <h2 className="text-base font-bold text-slate-900">Sin terminar</h2>
          <p className="mb-2 text-xs text-slate-500">
            Los tienes guardados en tu cuenta y no gastaron créditos. Sigue donde los dejaste.
          </p>
          {sinTerminar.map((b) => {
            const d = b.payload?.datos ?? {}
            const areas = (b.payload?.pdc?.areas ?? []).map((a) => a.area).filter(Boolean)
            return (
              <Fila
                key={b.id}
                icono="½"
                tono="bg-accent-soft text-accent-strong"
                titulo={`${areas[0] ?? 'PDC'}${areas.length > 1 ? ` +${areas.length - 1}` : ''}`}
                detalle={[
                  d.nivel,
                  d.anios?.length
                    ? d.anios.join(', ')
                    : d.grado && `${d.grado}${d.paralelo ? ` ${d.paralelo}` : ''}`,
                  d.trimestre && `${nombreTrimestre(d.trimestre)}`,
                  d.num_pdc && nombreDelNumero(d),
                ]
                  .filter(Boolean)
                  .join(' · ')}
              >
                <Button
                  size="sm"
                  loading={abriendoBorrador === b.id}
                  onClick={() => seguirBorrador(b)}
                >
                  Seguir
                </Button>
                <button
                  type="button"
                  onClick={() => descartarBorrador(b)}
                  className="rounded-lg px-2 py-1.5 text-xs text-slate-500 hover:text-danger"
                >
                  Descartar
                </button>
              </Fila>
            )
          })}
        </Card>
      )}

      {loading ? (
        <Card className="h-48 animate-pulse bg-slate-100" />
      ) : bloques.length === 0 ? (
        <Card className="p-10 text-center">
          <p className="font-medium text-slate-700 mb-1">
            {pdcs.length === 0 ? 'Aún no tienes ningún PDC' : 'Sin resultados'}
          </p>
          <p className="text-sm text-slate-500">
            {pdcs.length === 0
              ? 'Crea tu primer Plan de Desarrollo Curricular en minutos.'
              : 'Ningún PDC coincide con lo que buscaste.'}
          </p>
          {pdcs.length === 0 && (
            <Button className="mt-4" onClick={() => navigate('/nuevo-pdc')}>
              Crear mi primer PDC
            </Button>
          )}
        </Card>
      ) : (
        <div className="space-y-4">
          {bloques.map((b, iBloque) => {
            const abierto = abiertosAhora.has(b.clave)
            const conGestion = bloques.some((o) => o.gestion !== b.gestion)
            return (
              <Card key={b.clave} className="p-5">
                <button
                  type="button"
                  onClick={() => alternarBloque(b.clave)}
                  aria-expanded={abierto}
                  className="flex w-full items-center justify-between gap-2 text-left"
                >
                  <h2 className="text-base font-bold text-slate-900">
                    {nombreTrimestre(b.trimestre)}
                    {conGestion ? ` · ${b.gestion}` : ''}
                    {iBloque === 0 && !termino && (
                      <span className="ml-2 text-xs font-normal text-primary">el más reciente</span>
                    )}
                  </h2>
                  <span className="text-xs text-slate-500">
                    {b.total} PDC {abierto ? '▾' : '▸'}
                  </span>
                </button>

                {abierto &&
                  b.filas.map((f) => {
                    const elegido = f.pdcs.find((p) => p.id === seleccionado)
                    return (
                      <div key={f.clave} className="mt-3 border-t border-border pt-3">
                        <div className="flex flex-wrap items-start justify-between gap-2">
                          <div className="min-w-0">
                            <p className="font-semibold text-slate-800">
                              {etiquetaAreas(f.pdcs[0])}
                            </p>
                            {/* Siempre el nivel con el curso (regla del dueño, 24-11-2026). */}
                            <p className="text-xs text-slate-500">
                              {f.grado ? `${gradoLegible(f.grado)} de ${f.nivel}` : f.nivel}
                            </p>
                          </div>
                          <Badge variant={COLOR_NIVEL[f.nivel] ?? 'gray'}>{f.nivel}</Badge>
                        </div>

                        <div className="mt-2.5 flex flex-wrap items-center gap-1.5">
                          {f.numeros.map(({ num, versiones }) => {
                            const activo = versiones.some((p) => p.id === seleccionado)
                            return (
                              <button
                                key={num}
                                type="button"
                                aria-pressed={activo}
                                onClick={() => setSeleccionadoId(activo ? '' : versiones[0].id)}
                                className={`rounded-lg border-2 px-2.5 py-1 text-xs font-semibold transition-colors ${
                                  activo
                                    ? 'border-primary bg-primary text-white'
                                    : 'border-success/50 bg-success/5 text-success hover:border-success'
                                }`}
                              >
                                ✓ {nombreDelNumero(f.pdcs?.[0] ?? f, num)}
                                {versiones.length > 1 ? ` (${versiones.length})` : ''}
                                {versiones.some(enCuaderno) ? (
                                  <span className="ml-1" title="Lo usa tu cuaderno pedagógico">
                                    📒
                                  </span>
                                ) : null}
                              </button>
                            )
                          })}
                          {f.siguiente && (
                            <button
                              type="button"
                              onClick={() =>
                                abrirSiguientePDC(f.siguiente, { desde: 'mis_pdc', nivel: f.nivel })
                              }
                              className="rounded-lg border-2 border-dashed border-primary/50 px-2.5 py-1 text-xs font-semibold text-primary hover:bg-primary/10"
                            >
                              + Crear {nombreDelNumero(f.siguiente.datos)}
                              {f.siguiente.datos.trimestre !== b.trimestre
                                ? ` del ${nombreTrimestre(f.siguiente.datos.trimestre)}`
                                : ''}
                            </button>
                          )}
                        </div>

                        {elegido && (
                          <div className="mt-3 border-t border-border pt-3">
                            <p className="mb-2 text-xs text-slate-500">
                              PDC {elegido.num_pdc} · guardado el{' '}
                              {new Date(elegido.created_at).toLocaleDateString('es-BO')} · hoja{' '}
                              <strong>
                                {nombreOrientacion(orientacionDe(elegido, hoja)).toLowerCase()}
                              </strong>
                            </p>
                            {enCuaderno(elegido) && (
                              <p className="mb-2 rounded-lg bg-primary/5 px-2.5 py-1.5 text-xs text-slate-700">
                                📒 <strong>En tu cuaderno.</strong> Este PDC lo usa tu cuaderno
                                pedagógico y está protegido: sólo se corrige desde el cuaderno (✏️
                                Corregir). Aquí puedes descargarlo o clonarlo.
                              </p>
                            )}
                            {!enCuaderno(elegido) && (
                              <div className="mb-2 flex flex-wrap items-center gap-2 text-xs text-slate-600">
                                <span>
                                  {esParaCuaderno(elegido)
                                    ? '📒 Hecho para tu Cuaderno.'
                                    : '👥 Aparte: no entra a tu Cuaderno.'}
                                </span>
                                <button
                                  type="button"
                                  disabled={moviendoId === elegido.id}
                                  onClick={() => moverDeLinea(elegido, !esParaCuaderno(elegido))}
                                  className="rounded-lg border border-primary/40 px-2.5 py-1 font-semibold text-primary hover:bg-primary/10 disabled:opacity-50"
                                >
                                  {esParaCuaderno(elegido) ? 'Sacar de mi Cuaderno' : 'Pasar a mi Cuaderno'}
                                </button>
                              </div>
                            )}
                            {/* Si el mismo N° se guardó varias veces, se puede elegir la versión. */}
                            {(() => {
                              const versiones =
                                f.numeros.find((x) => x.num === Number(elegido.num_pdc))
                                  ?.versiones ?? []
                              return versiones.length > 1 ? (
                                <div className="mb-2 flex flex-wrap gap-1">
                                  {versiones.map((v, iv) => (
                                    <button
                                      key={v.id}
                                      type="button"
                                      aria-pressed={v.id === elegido.id}
                                      onClick={() => setSeleccionadoId(v.id)}
                                      className={`rounded-md px-2 py-0.5 text-[11px] ${
                                        v.id === elegido.id
                                          ? 'bg-slate-700 text-white'
                                          : 'bg-slate-100 text-slate-600 hover:bg-slate-200'
                                      }`}
                                    >
                                      {iv === 0
                                        ? 'La última'
                                        : new Date(v.created_at).toLocaleDateString('es-BO')}
                                    </button>
                                  ))}
                                </div>
                              ) : null
                            })()}
                            <div className="flex flex-wrap gap-1">{acciones(elegido)}</div>
                          </div>
                        )}
                      </div>
                    )
                  })}
              </Card>
            )
          })}
        </div>
      )}

      {/* Un solo formato de hoja para todos (05-10-2026): antes cada PDC salía
          como se guardó, unos verticales y otros horizontales. */}
      <details className="tarjeta-buho group p-4">
        <summary className="flex cursor-pointer list-none items-center justify-between gap-2 text-sm text-slate-700">
          <span>
            📄 <strong>Hoja de todos tus PDC:</strong>{' '}
            {hoja ? nombreOrientacion(hoja).toLowerCase() : 'como guardaste cada uno'}
          </span>
          <span className="text-xs font-semibold text-primary group-open:hidden">Cambiar</span>
        </summary>
        <div className="mt-3">
          <div className="flex flex-wrap items-center justify-between gap-2">
            <span className="text-xs text-slate-500">
              {hoja
                ? 'Todos se descargan así, también los ya guardados.'
                : 'Por ahora cada uno sale como lo guardaste. Elige una y todos saldrán igual.'}
            </span>
            <span className="flex gap-1" role="group" aria-label="Hoja de todos tus PDC">
              {['vertical', 'horizontal'].map((o) => (
                <button
                  key={o}
                  type="button"
                  aria-pressed={hoja === o}
                  onClick={() =>
                    (setHojaElegida(o), guardarOrientacionPreferida(user?.id, o))
                      .then(() => {
                        refreshProfile?.()
                        toast(
                          `Listo: todos tus PDC se descargan en hoja ${nombreOrientacion(o).toLowerCase()}.`,
                          'exito',
                        )
                      })
                      .catch((e) => toast(`No se pudo guardar: ${traducirError(e)}`, 'error'))
                  }
                  className={`rounded-lg border px-3 py-1.5 text-sm font-semibold ${
                    hoja === o
                      ? 'border-primary bg-primary text-white'
                      : 'border-border bg-card text-slate-600'
                  }`}
                >
                  {nombreOrientacion(o)}
                </button>
              ))}
            </span>
          </div>
        </div>
      </details>

      {/* Generar evaluación */}
      <EvaluacionModal open={!!aEvaluar} onClose={() => setAEvaluar(null)} pdc={aEvaluar} />

      {/* Confirmación de clonado */}
      <Modal open={!!aClonar} onClose={() => setAClonar(null)} title="Clonar PDC como borrador">
        <p className="text-sm text-slate-600 mb-2">
          Vamos a abrir un PDC nuevo con la estructura de:
        </p>
        <p className="text-sm font-semibold text-slate-900 mb-3">
          {aClonar?.area} · {aClonar?.grado} · T{aClonar?.trimestre} · PDC {aClonar?.num_pdc}
        </p>
        <p className="text-xs text-slate-500 mb-4">
          Las fechas del nuevo período las pones tú. Si tenías un borrador sin guardar, se
          reemplazará.
        </p>
        <div className="flex gap-2">
          <Button variant="secondary" className="flex-1" onClick={() => setAClonar(null)}>
            Cancelar
          </Button>
          <Button className="flex-1" onClick={confirmarClonar}>
            Abrir borrador
          </Button>
        </div>
      </Modal>

      {/* Confirmación de eliminación */}
      <Modal open={!!aEliminar} onClose={() => setAEliminar(null)} title="Eliminar PDC">
        <p className="text-sm text-slate-600 mb-4">
          ¿Seguro que quieres eliminar el PDC de <strong>{aEliminar?.area}</strong> (
          {aEliminar?.grado}, {aEliminar?.trimestre}° trimestre)? Esta acción no se puede deshacer.
        </p>
        <div className="flex gap-2">
          <Button variant="secondary" className="flex-1" onClick={() => setAEliminar(null)}>
            Cancelar
          </Button>
          <Button
            variant="danger"
            className="flex-1"
            loading={eliminando}
            onClick={confirmarEliminar}
          >
            Eliminar
          </Button>
        </div>
      </Modal>
    </div>
  )
}
