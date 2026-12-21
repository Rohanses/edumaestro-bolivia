import { Fragment, useCallback, useEffect, useMemo, useRef, useState } from 'react'
import { pasoDeJuego, usePantallaFamilia } from '../../lib/historialFamilia.js'
import { APRENDIZAJES } from '../../lib/familiaAprendizajesIndice.js'
import { faltaParaInforme } from '../../lib/informeFamiliaFalta.js'
import {
  actividadDeAprendizaje,
  cargarActividadesAprendizaje,
  cursoDelHijo,
} from '../../lib/familiaHijos.js'
import {
  armarRonda,
  frac,
  juegosDe,
  nombreJuego,
  pick,
} from '../../lib/juegosFamilia/generadores.js'
import { SEP } from '../../lib/juegosFamilia/variantes.js'
import { APRENDIZAJE_TIENDITA, tieneTiendita } from '../../lib/juegosFamilia/tiendita.js'
import Tiendita from './Tiendita.jsx'
import Columna, { CuadernoCuentas } from './Columna.jsx'
import TortaFraccion from './TortaFraccion.jsx'
import CuadriculaPorcentaje from './CuadriculaPorcentaje.jsx'
import { porcentajeListo } from '../../lib/juegosFamilia/porcentajes.js'
import {
  adaptarPregunta,
  esChiquito,
  festejo,
  opcionParaOir,
  oirTextoEsAyuda,
  paraOir,
  recortarOpciones,
  textoAlAparecer,
} from '../../lib/juegosFamilia/modoChiquito.js'
import {
  MascotaCtx,
  guardarMascota,
  leerMascota,
  mascotaDe,
  useMascota,
} from '../../lib/juegosFamilia/mascota.js'
import { cuentaDe, sirveCuaderno } from '../../lib/juegosFamilia/columna.js'
import PatioEscena from './patio/PatioEscena.jsx'
import JuegoPatio from './patio/JuegoPatio.jsx'
import { JUEGOS_PATIO } from './patio/juegos.jsx'
import {
  PATIO,
  delArea as juegosDeArea,
  juegoDeHoy,
  juegosDelPatio,
  juegosParaAprendizaje,
} from '../../lib/juegosFamilia/patio.js'
import {
  ALBUM,
  ESCALON,
  MATERIAS,
  enTemporadaNavidad,
  minutosConMonedas,
  rondaSinMonedas,
  MONEDAS,
  albumDe,
  estrellasDe,
  monedasCasa,
  monedasRonda,
  sumarMonedas,
  tocaMiniReto,
  totalMonedas,
  MONEDAS_PARA_RETO,
  retoDelGrado,
  ORDEN,
  cambiarNivel,
  cerrarCasa,
  cerrarRonda,
  clasificar,
  comparacionRonda,
  diasDeLaSemana,
  fechaCorta,
  fechaLocal,
  icono,
  informe,
  insigniaDe,
  listaTablas,
  modoDe,
  porqueError,
  progresoVacio,
  resumenSemana,
  siguienteDe,
  superados,
  tocaRepaso,
  bienAprendido,
  numeroDeRepaso,
  rachaDeDias,
  repasosDeHoy,
  ultimasRondas,
  umbral,
} from '../../lib/juegosFamilia/escalera.js'
import {
  esRepasoDelAño,
  guardarPlan,
  leerPlan,
  planDeHoy,
} from '../../lib/juegosFamilia/planHoy.js'
import {
  retosConMonedasHoy,
  cargarProgreso,
  guardarProgreso,
  metaDelCurso,
  minutosHoy,
  retosHoy,
  sumarReto,
  sumarSegundos,
} from '../../lib/juegosFamilia/progreso.js'
import { retoAlAzar } from '../../lib/juegosFamilia/miniRetos.js'
import {
  QUE_SIGNIFICA,
  armarPrueba,
  cerrarPrueba,
  cerrarPruebaCierre,
  necesitaPrueba,
  pruebaDeCierre,
  tocaPruebaCierre,
} from '../../lib/juegosFamilia/pruebaInicio.js'
import {
  FIGURITA_3D,
  ICONO,
  ICONO_ESCALON,
  ICONO_MATERIA,
  img3d,
} from '../../lib/juegosFamilia/imagenes3d.js'
import {
  baseDe,
  baseDeLaBase,
  diasEnLeCuesta,
  porqueBase,
  trabado,
} from '../../lib/juegosFamilia/base.js'
import {
  MARCAS,
  guardarRevision,
  indicadoresDe,
  leerRevision,
  sugerencia,
  textoWhatsApp,
  tocaRevision,
} from '../../lib/juegosFamilia/revision.js'
import {
  MAPA_ALTO,
  MAPA_ANCHO,
  mapaDe,
  paradasDelMapa,
  rutaHasta,
} from '../../lib/juegosFamilia/mapas.js'
import GuiaFamilia, { TarjetaGuia } from './GuiaFamilia.jsx'
import { bajarGuiaPrimaria } from '../../lib/bajarGuiaFamilia.js'
import { encargoGratis, esGeneral } from '../../lib/refuerzoCasa.js'
import { traducirError } from '../../lib/traducirError.js'
import { gratisPorMateria, juegoConCandado } from '../../lib/paseFamilia.js'
import PaseFamilia, { TarjetaPase } from './PaseFamilia.jsx'
import Explorador, { TarjetaExplorador } from './Explorador.jsx'
import AldeaNavidena, { AvisoAldea, FiestaAldea, TarjetaAldea } from './AldeaNavidena.jsx'
import { figuraNuevaDeAldea } from '../../lib/aldeaNavidena.js'
import EscenaContar, { CajaHerramientas, TextoConLuz } from './EscenaContar.jsx'
import { BotonOir } from './chiquito.jsx'
import { ChicoCtx, useChico, useKusiDice } from './chiquitoVoz.js'
import {
  escenaDe,
  iniciosDePalabras,
  operacionDe,
  sirveMarco,
  sirveRecta,
} from '../../lib/juegosFamilia/escenas.js'
import Cartilla, { BotonCartilla } from './Cartilla.jsx'
import VozYLetras from './VozYLetras.jsx'
import { juegoVoz } from '../../lib/juegosFamilia/vozYLetras.js'
import { marcarJugado } from '../../lib/juegosFamilia/cartilla.js'
import JuegoCiencia from './JuegoCiencia.jsx'
import { juegoCiencia } from '../../lib/juegosFamilia/ciencias.js'
import './juegosFamilia.css'
import { conRelieve3d } from '../../lib/juegosFamilia/relieve3d.js'

/**
 * Los juegos del Espacio familia: el hijo elige Matemática o Lenguaje, sube
 * por el camino de sus 6 aprendizajes fundamentales (Anexo 1 de la Estrategia
 * Nacional) y en cada uno por la escalera 🌱 → 🌿 → ⭐ → ✅ (lib/juegosFamilia/
 * escalera.js). Juega en el celular del papá, sin cuenta propia, unos minutos
 * al día; al terminar, el papá lee un informe y hacen la actividad en casa.
 *
 * Sin IA: los ejercicios salen de reglas fijas y las lecturas están escritas
 * a mano (lib/juegosFamilia/generadores.js).
 *
 * `Marco` es la pantalla verde del Espacio familia y `verActividad` dibuja la
 * actividad en casa de siempre; vienen de la página para no duplicarlas.
 */
// `vez` sólo sirve de key para reiniciar el juego: un contador basta (Date.now
// dentro de los manejadores lo marca el compilador de React como impuro).
let contadorVez = 0
const nuevaVez = () => ++contadorVez

/** Los aprendizajes de Primaria de un grado, con su modo (juego o en casa). */
function aprendizajesDelGrado(grado) {
  return APRENDIZAJES.filter(
    (a) => a.nivel === 'Primaria' && a.grado === Number(grado) && MATERIAS[a.area],
  ).map((a) => ({
    ...a,
    texto: a.texto.replace(/\.$/, ''),
    modo: modoDe(a.id),
  }))
}

// También los del grado anterior: «Primero la base» (lib/juegosFamilia/base.js).
function buscarEn(aprendizajes, id) {
  const a = aprendizajes.find((x) => x.id === id)
  if (a) return a
  const b = APRENDIZAJES.find((x) => x.id === id && x.nivel === 'Primaria')
  return b ? { ...b, texto: b.texto.replace(/\.$/, ''), modo: modoDe(b.id), base: true } : undefined
}

// El QR de la hoja 8 del pack «La tiendita del curso» abre la tiendita directo
// (/familia?juego=tiendita), en el aprendizaje del grado del hijo. Si el pase
// está vencido, primero la pantalla del pase, como al tocar el juego.
function primeraPantalla(hijo, pase, encargo, inicio) {
  // Desde el Inicio familia se puede entrar directo al patio de juegos.
  if (inicio === 'patio') return { tipo: 'patio' }
  if (inicio === 'aldea') return { tipo: 'aldea' }
  // Desde «Todo para tu familia» (24-11-2026): la guía para papá y mamá.
  if (inicio === 'guia') return { tipo: 'guia' }
  let qr = false
  try {
    qr = new URLSearchParams(window.location.search).get('juego') === 'tiendita'
  } catch {
    qr = false
  }
  const id = APRENDIZAJE_TIENDITA[Number(hijo.grado)]
  const a = id && APRENDIZAJES.find((x) => x.id === id)
  // Con el aprendizaje que mandó el maestro (refuerzo en casa), se entra
  // directo a su camino.
  if (!qr || !a) {
    // «En general» (las dos materias): se entra a elegir la materia.
    const area = encargo?.id?.split('-')[0]
    return MATERIAS[area] ? { tipo: 'camino', area } : { tipo: 'materias' }
  }
  const lista = APRENDIZAJES.filter(
    (x) => x.nivel === 'Primaria' && x.grado === Number(hijo.grado) && MATERIAS[x.area],
  ).map((x) => ({ ...x, modo: modoDe(x.id) }))
  const cerrada = juegoConCandado(pase?.estado, { ...a, modo: modoDe(id) }, gratisPorMateria(lista))
  return cerrada ? { tipo: 'pase' } : { tipo: 'tiendita', id, vez: 0 }
}

/**
 * La mascota elegida (lib/juegosFamilia/mascota.js) llega a todas las pantallas
 * por contexto: Kusi aparece en el camino, los festejos y al lado de cada juego.
 */
export default function JuegosFamilia(props) {
  const hijoId = props.hijo.id
  const [elegida, setElegida] = useState(() => ({ hijoId, figurita: leerMascota(hijoId) }))
  const figurita = elegida.hijoId === hijoId ? elegida.figurita : leerMascota(hijoId)
  const valor = useMemo(
    () => ({
      ...mascotaDe(figurita),
      elegir: (f) => {
        guardarMascota(hijoId, f)
        setElegida({ hijoId, figurita: f })
      },
    }),
    [figurita, hijoId],
  )
  return (
    <MascotaCtx.Provider value={valor}>
      <ChicoCtx.Provider value={esChiquito(props.hijo.grado)}>
        <PantallasFamilia {...props} />
      </ChicoCtx.Provider>
    </MascotaCtx.Provider>
  )
}

function PantallasFamilia({
  hijo,
  Marco,
  verActividad,
  onVolver,
  pase,
  onPagado,
  cuenta,
  encargo = null,
  inicio,
  onPuente,
}) {
  const [prog, setProg] = useState(null)
  const [error, setError] = useState('')
  // Cada pantalla deja su paso en el historial: el atrás del celular vuelve a
  // la anterior (lib/historialFamilia.js). Un juego y lo que sale de él (su
  // resultado, el reto, la actividad siguiente) cuentan como un solo paso.
  const [pantalla, setPantalla] = usePantallaFamilia(
    1,
    () => primeraPantalla(hijo, pase, encargo, inicio),
    {
      reemplazar: pasoDeJuego,
    },
  )
  // Que el QR no vuelva a abrir la tiendita al recargar o al cambiar de hijo.
  useEffect(() => {
    try {
      const u = new URL(window.location.href)
      if (!u.searchParams.has('juego')) return
      u.searchParams.delete('juego')
      window.history.replaceState(window.history.state, '', u)
    } catch {
      /* sin historial: no pasa nada */
    }
  }, [])
  // Festejos en fila: subir de escalón y ganar una figurita pueden llegar juntos.
  const [fiestas, setFiestas] = useState([])
  const fiesta = fiestas[0] ?? null
  const [miniReto, setMiniReto] = useState(null)
  // «Jugar hoy»: los juegos del día en fila (lib/juegosFamilia/planHoy.js).
  const [plan, setPlanS] = useState(() => leerPlan(hijo.id, fechaLocal()))
  const setPlan = (p) => {
    setPlanS(p)
    guardarPlan(hijo.id, fechaLocal(), p)
  }
  const [, setActividadesListas] = useState(false)
  // Dónde quedó la cartilla (materia, trimestre, tema abierto): al volver de
  // un juego sigue en el mismo tema.
  const [vistaCartilla, setVistaCartilla] = useState(null)
  // El tema de la cartilla que se eligió: la franja lo muestra en vez del
  // aprendizaje suelto (dueño, 21-12-2026: «que muestre el tema correcto»).
  const [temaCartilla, setTemaCartilla] = useState(null)
  const hoy = fechaLocal()

  const aprendizajes = useMemo(() => aprendizajesDelGrado(hijo.grado), [hijo.grado])
  const mascota = useMascota()
  // El grado siguiente, para el reto que se abre con monedas (dueño, 10-11-2026).
  // Sólo se juega desde su mapa: el informe y la semana siguen siendo de su curso.
  const delSiguiente = useMemo(() => aprendizajesDelGrado(Number(hijo.grado) + 1), [hijo.grado])
  const todos = useMemo(() => [...aprendizajes, ...delSiguiente], [aprendizajes, delSiguiente])

  const buscar = (id) => buscarEn(todos, id)

  useEffect(() => {
    let vivo = true
    cargarProgreso(hijo.id)
      .then((p) => vivo && setProg(p))
      .catch((err) => {
        if (!vivo) return
        setError(traducirError(err))
        setProg({})
      })
    // Los títulos de las actividades en casa vienen en el archivo del curso.
    if (aprendizajes[0])
      cargarActividadesAprendizaje(aprendizajes[0].id)
        .then(() => vivo && setActividadesListas(true))
        // Sin los títulos el camino igual se juega; la actividad en casa se
        // vuelve a pedir al abrirla.
        .catch(() => {})
    return () => {
      vivo = false
    }
  }, [hijo.id, aprendizajes])

  const prDe = useCallback((id) => prog?.[id] ?? progresoVacio(), [prog])
  // Lo último guardado, para los que guardan desde una pantalla abierta antes
  // (la actividad en casa): así no pisan monedas ganadas mientras tanto.
  const progRef = useRef(prog)
  useEffect(() => {
    progRef.current = prog
  }, [prog])
  const prActual = (id) => progRef.current?.[id] ?? progresoVacio()

  const guardar = useCallback(
    (id, pr) => {
      const antes = totalMonedas(progRef.current)
      const despues = antes - (progRef.current?.[id]?.monedas ?? 0) + (pr.monedas ?? 0)
      progRef.current = { ...progRef.current, [id]: pr }
      setProg((p) => ({ ...p, [id]: pr }))
      guardarProgreso(hijo.id, id, pr).catch((err) => setError(traducirError(err)))
      const nueva = albumDe(despues).ganadas
      // La aldea navideña se abre con las mismas monedas: si la ronda trae
      // figurita, la figura nueva de la aldea va en el mismo festejo.
      const aldea = figuraNuevaDeAldea(antes, despues)
      if (nueva > albumDe(antes).ganadas)
        setFiestas((f) => [
          ...f,
          { tipo: 'figurita', figurita: ALBUM[nueva - 1], total: despues, aldea },
        ])
      else if (aldea) setFiestas((f) => [...f, { tipo: 'aldea', fig: aldea }])
    },
    [hijo.id],
  )

  const celebrar = (tipo, a, pr, msg) => {
    if (!msg || tipo === 'falta' || tipo === 'practica') return
    // El escalón va antes que la figurita que la misma ronda haya dado.
    setFiestas((f) => [{ tipo, a, pr, msg }, ...f])
  }

  if (!prog) {
    return (
      <Marco titulo={`Juegos de ${hijo.apodo}`} subtitulo={cursoDelHijo(hijo)}>
        <p className="py-10 text-center text-slate-500">Cargando…</p>
      </Marco>
    )
  }

  const delArea = (area, grado = Number(hijo.grado)) =>
    todos.filter((a) => a.area === area && a.grado === Number(grado))
  // Al volver al mapa desde un juego del reto, vuelve al mapa del reto.
  const alCamino = (area, grado) =>
    setPantalla(
      Number(grado) > Number(hijo.grado)
        ? { tipo: 'camino', area, grado }
        : { tipo: 'camino', area },
    )
  const total = totalMonedas(prog)
  const cerrarFiesta = () => setFiestas((f) => f.slice(1))
  const capa = (
    <>
      {fiesta ? (
        fiesta.tipo === 'figurita' ? (
          <FiestaFigurita
            {...fiesta}
            onCerrar={cerrarFiesta}
            onAldea={() => {
              cerrarFiesta()
              setPantalla({ tipo: 'aldea' })
            }}
          />
        ) : fiesta.tipo === 'aldea' ? (
          <FiestaAldea
            fig={fiesta.fig}
            onCerrar={cerrarFiesta}
            onVer={() => setPantalla({ tipo: 'aldea' })}
          />
        ) : (
          <Fiesta {...fiesta} onCerrar={cerrarFiesta} />
        )
      ) : null}
      {miniReto && !fiesta ? (
        <MiniReto
          {...miniReto}
          conMonedas={retosHoy(hijo.id) < retosConMonedasHoy()}
          onListo={(hecho) => {
            const { a } = miniReto
            setMiniReto(null)
            if (!hecho || retosHoy(hijo.id) >= retosConMonedasHoy()) return
            sumarReto(hijo.id)
            guardar(a.id, sumarMonedas(prActual(a.id), MONEDAS.miniReto))
          }}
          onOtro={() => setMiniReto((m) => ({ ...m, reto: retoAlAzar(m.a.id, m.reto) }))}
        />
      ) : null}
    </>
  )
  const abrirMiniReto = (a) => {
    const reto = retoAlAzar(a.id)
    if (reto) setMiniReto({ a, reto })
  }
  const aviso = error ? (
    <p className="rounded-xl bg-danger/10 p-3 text-sm text-danger">{error}</p>
  ) : null

  // Pase familia: con la prueba y el pase vencidos, cada juego (salvo el
  // primero de cada materia) abre la pantalla del pase en vez de jugar.
  const gratis = gratisPorMateria(aprendizajes)
  // El aprendizaje que mandó el maestro nunca lleva candado: es el refuerzo de
  // la escuela. «En general» sí, pasada la prueba (dueño, 09-11-2026).
  const conCandado = (a) =>
    !encargoGratis(encargo?.id, a.id) && juegoConCandado(pase?.estado, a, gratis)
  const abrirPase = () => setPantalla((p) => ({ tipo: 'pase', desde: p }))
  const delMaestro = encargoGratis(encargo?.id, encargo?.id) ? { docente: encargo.docente } : null
  const franjaPase = (
    <TarjetaPase hijo={hijo} pase={pase} onAbrir={abrirPase} delMaestro={delMaestro} />
  )
  // Varios juegos por aprendizaje (31-10-2026): «▶ Jugar» va rotando entre
  // ellos para que cada día toque una forma distinta; también se puede elegir.
  const jugar = (id, reto = false, variante, desde) => {
    const a = buscar(id)
    // La prueba de cierre del refuerzo en casa (pruebaInicio.js).
    if (variante === CIERRE)
      return setPantalla({ tipo: 'juego', id, prueba: 'cierre', vez: nuevaVez() })
    if (a && conCandado(a)) return abrirPase()
    // La tiendita va aparte de la rotación: es un juego largo que se elige.
    // `desde`: si se entró por el patio de juegos, al salir se vuelve al patio.
    if (variante === TIENDITA)
      return setPantalla({ tipo: 'tiendita', id, vez: nuevaVez(), desde: desde ?? null })
    const v = variante === undefined && !reto ? siguienteJuego(hijo.id, id) : (variante ?? null)
    // Paso 1 de la Estrategia: la primera vez, una prueba corta lo ubica en
    // su escalón (lib/juegosFamilia/pruebaInicio.js).
    if (a && !reto && a.modo === 'juego' && necesitaPrueba(prActual(id)))
      return setPantalla({ tipo: 'juego', id, prueba: true, vez: nuevaVez() })
    if (!reto) recordarJuego(hijo.id, id, v)
    setPantalla({ tipo: 'juego', id, reto, variante: v, vez: nuevaVez(), desde: desde ?? null })
  }
  const abrirCasa = (a, nivel) =>
    setPantalla({
      tipo: 'actividad',
      id: a.id,
      nivel,
      nivelAntes: prDe(a.id).nivel,
      vez: nuevaVez(),
      // En una parada «en casa», lo que el papá cuenta mueve la escalera. Si
      // la actividad viene después de un juego, sólo da sus monedas.
      alRegistrar: (r) => {
        if (a.modo === 'casa') {
          const cierre = monedasCasa(
            cerrarCasa(prActual(a.id), r.resultado, fechaLocal()),
            r.resultado,
          )
          guardar(a.id, cierre.pr)
          celebrar(cierre.tipo, a, cierre.pr, cierre.msg)
          setPantalla((p) => ({ ...p, monedas: cierre.monedas }))
          return
        }
        const n = MONEDAS.casa[r.resultado] ?? 0
        guardar(a.id, sumarMonedas(prActual(a.id), n))
        setPantalla((p) => ({ ...p, monedas: { ganadas: n, detalle: [['Actividad en casa', n]] } }))
      },
    })
  // Desde el final de un juego o de una actividad en casa: subir de nivel o
  // pasar al siguiente aprendizaje sin volver a buscarlo en el camino.
  const abrir = (x) => (x.modo === 'juego' ? jugar(x.id) : abrirCasa(x))
  const pasos = {
    onNivel: abrir,
    onAprendizaje: abrir,
    onCamino: (area, grado) => alCamino(area, grado),
  }
  const empezarPlan = () => {
    const items = planDeHoy(aprendizajes, prog, hoy, { conCandado })
    if (!items.length) return
    setPlan({ items, hecho: 0 })
    jugar(items[0].id)
  }
  const seguirPlan = () => {
    const sig = plan.items[plan.hecho]
    if (sig) jugar(sig.id)
  }
  // Al final de cada juego del plan: cuál terminó y qué sigue.
  const planEn = (id) =>
    plan && plan.hecho < plan.items.length && plan.items[plan.hecho].id === id
      ? {
          n: plan.hecho + 1,
          total: plan.items.length,
          sig: plan.items[plan.hecho + 1] ? buscar(plan.items[plan.hecho + 1].id) : null,
        }
      : null
  const pasarPlan = (n) => {
    setPlan({ ...plan, hecho: n })
    const sig = plan.items[n]
    if (sig) jugar(sig.id)
  }
  const terminarPlan = (n) => {
    setPlan({ ...plan, hecho: n })
    const a = buscar(plan.items[0].id)
    abrirCasa(a, prDe(a.id).nivel === 'OK' ? 'L' : prDe(a.id).nivel)
  }

  if (pantalla.tipo === 'actividad') {
    const { id, alRegistrar } = pantalla
    // La del nivel que se acaba de jugar, si viene del informe: es la que el
    // informe nombró. Si no, la de su nivel actual.
    const actual = prDe(id).nivel === 'OK' ? 'L' : prDe(id).nivel
    const nivel = pantalla.nivel ?? actual
    const a = buscar(id)
    return (
      <div className="juegos-familia">
        <Fragment key={pantalla.vez}>
          {verActividad({
            id,
            nivel,
            // Al guardar «cómo les fue», que no tenga que buscar la salida (dueño, 19-10-2026).
            pie: a ? (
              <SiguientePaso
                a={a}
                lista={delArea(a.area, a.grado)}
                pr={prDe(id)}
                nivelAntes={pantalla.nivelAntes}
                ganadas={pantalla.monedas}
                total={total}
                {...pasos}
              />
            ) : null,
            onVolver: () => alCamino(buscar(id)?.area ?? 'mat', buscar(id)?.grado),
            onRegistrado: alRegistrar,
          })}
        </Fragment>
        {capa}
      </div>
    )
  }

  // Cierre de una ronda de juego (también la de la tiendita): escalera,
  // monedas e informe, igual para todos.
  const cerrarJuego = (a, pr, fin) => {
    // Desde la cartilla: el juego queda marcado en su tema (medalla del tema).
    if (fin.desde === 'cartilla')
      marcarJugado(
        hijo.id,
        fin.patioJuego
          ? `patio:${fin.patioJuego}`
          : fin.tiendita
            ? 'patio:tiendita'
            : `${a.id}:${fin.variante ?? ''}`,
      )
    // La fecha del momento en que termina, no la del último dibujo:
    // una ronda que acaba pasada la medianoche cuenta para el día nuevo.
    const cierre = monedasRonda(cerrarRonda(pr, fin.res, fechaLocal(), fin.errores), {
      miniReto: fin.miniReto,
      sinMonedas: rondaSinMonedas(minutosHoy(hijo.id)),
    })
    guardar(a.id, cierre.pr)
    setPantalla({
      tipo: 'resultado',
      id: a.id,
      fin,
      cierre,
      nivelJugado: pr.nivel === 'OK' ? 'L' : pr.nivel,
    })
    celebrar(cierre.tipo, a, cierre.pr, cierre.msg)
  }

  if (pantalla.tipo === 'juego') {
    const a = buscar(pantalla.id)
    const pr = prDe(a.id)
    return (
      <div className="juegos-familia pantalla-juego min-h-screen bg-surface">
        <div className="mx-auto max-w-md px-4 pb-10">
          <Juego
            key={pantalla.vez}
            a={a}
            pr={pr}
            reto={pantalla.reto}
            prueba={pantalla.prueba}
            variante={pantalla.variante}
            hijo={hijo}
            desdeCartilla={pantalla.desde === 'cartilla'}
            tema={pantalla.desde === 'cartilla' ? temaCartilla : null}
            onSalir={() =>
              pantalla.desde === 'cartilla'
                ? setPantalla({ tipo: 'cartilla' })
                : alCamino(a.area, a.grado)
            }
            onSaltarPrueba={() => {
              // Prefiere empezar desde el primer escalón: se anota como prueba
              // hecha para no volver a ofrecerla.
              guardar(a.id, cerrarPrueba(pr, [], [], fechaLocal()).pr)
              jugar(a.id)
            }}
            onTerminar={(fin) => {
              if (fin.reto) return setPantalla({ tipo: 'reto', id: a.id, bien: fin.bien })
              if (fin.prueba === 'cierre') {
                const cierre = cerrarPruebaCierre(pr, fin.niveles, fin.res, fechaLocal())
                guardar(a.id, cierre.pr)
                return setPantalla({ tipo: 'cerrado', id: a.id, cierre })
              }
              if (fin.prueba) {
                const cierre = cerrarPrueba(pr, fin.niveles, fin.res, fechaLocal())
                guardar(a.id, cierre.pr)
                return setPantalla({ tipo: 'ubicado', id: a.id, cierre })
              }
              cerrarJuego(a, pr, {
                ...fin,
                desde: pantalla.desde ?? fin.desde,
                variante: pantalla.variante ?? null,
              })
            }}
          />
        </div>
        {capa}
      </div>
    )
  }

  if (pantalla.tipo === 'ubicado') {
    const a = buscar(pantalla.id)
    return (
      <div className="juegos-familia min-h-screen bg-surface">
        <div className="mx-auto max-w-md px-4 pb-10 pt-4">
          {planEn(pantalla.id) ? (
            <PlanBarra
              {...planEn(pantalla.id)}
              onSeguir={() => pasarPlan(planEn(pantalla.id).n)}
              onCasa={() => terminarPlan(planEn(pantalla.id).n)}
            />
          ) : null}
          <Ubicado
            a={a}
            hijo={hijo}
            cierre={pantalla.cierre}
            onJugar={() => jugar(a.id)}
            onCamino={() => alCamino(a.area, a.grado)}
          />
        </div>
        {capa}
      </div>
    )
  }

  if (pantalla.tipo === 'cerrado') {
    const a = buscar(pantalla.id)
    return (
      <div className="juegos-familia min-h-screen bg-surface">
        <div className="mx-auto max-w-md px-4 pb-10 pt-4">
          {aviso}
          {planEn(pantalla.id) ? (
            <PlanBarra
              {...planEn(pantalla.id)}
              onSeguir={() => pasarPlan(planEn(pantalla.id).n)}
              onCasa={() => terminarPlan(planEn(pantalla.id).n)}
            />
          ) : null}
          <Cerrado
            a={a}
            hijo={hijo}
            cierre={pantalla.cierre}
            docente={encargo?.docente}
            onCamino={() => alCamino(a.area, a.grado)}
          />
        </div>
        {capa}
      </div>
    )
  }

  if (pantalla.tipo === 'guia') {
    return (
      <div className="juegos-familia min-h-screen bg-surface">
        <div className="mx-auto max-w-md px-4 pb-10 pt-4">
          <GuiaFamilia
            hijo={hijo}
            nivel="Primaria"
            onVolver={() =>
              inicio === 'guia' && !pantalla.desde
                ? onVolver()
                : setPantalla(pantalla.desde ?? { tipo: 'materias' })
            }
            onActividad={(id) => abrirCasa(buscar(id), 'N')}
          />
        </div>
      </div>
    )
  }

  if (pantalla.tipo === 'reto') {
    const a = buscar(pantalla.id)
    return (
      <div className="juegos-familia min-h-screen bg-surface">
        <section className="resultado mx-auto max-w-md px-4 pb-10 pt-6">
          <div className="estrellas">
            <Ic n={ICONO.cronometro} className="grande" />
          </div>
          <h2>{pantalla.bien} bien en 60 segundos</h2>
          <p className="sub">El reto no cambia su nivel: es para divertirse con lo que ya sabe.</p>
          <div className="botones">
            <button type="button" className="jugar" onClick={() => jugar(a.id, true)}>
              Otra carrera
            </button>
            <button type="button" className="sec" onClick={() => alCamino(a.area, a.grado)}>
              Volver al camino
            </button>
          </div>
        </section>
      </div>
    )
  }

  if (pantalla.tipo === 'resultado') {
    const a = buscar(pantalla.id)
    return (
      <div className="juegos-familia min-h-screen bg-surface">
        <div className="mx-auto max-w-md px-4 pb-10 pt-4">
          {aviso}
          {planEn(pantalla.id) ? (
            <PlanBarra
              {...planEn(pantalla.id)}
              onSeguir={() => pasarPlan(planEn(pantalla.id).n)}
              onCasa={() => terminarPlan(planEn(pantalla.id).n)}
            />
          ) : null}
          <Resultado
            a={a}
            hijo={hijo}
            {...pantalla}
            pr={prDe(a.id)}
            lista={delArea(a.area, a.grado)}
            pasos={pasos}
            total={total}
            onCamino={() =>
              pantalla.fin?.desde === 'patio' || pantalla.fin?.desde === 'cartilla'
                ? setPantalla({ tipo: pantalla.fin.desde })
                : alCamino(a.area, a.grado)
            }
            alPatio={pantalla.fin?.desde === 'patio'}
            alCartilla={pantalla.fin?.desde === 'cartilla'}
            onOtra={() =>
              pantalla.fin?.patioJuego
                ? setPantalla({
                    tipo: 'patioJuego',
                    juego: pantalla.fin.patioJuego,
                    vez: nuevaVez(),
                    desde: pantalla.fin.desde === 'cartilla' ? 'cartilla' : null,
                  })
                : jugar(
                    a.id,
                    false,
                    pantalla.fin?.tiendita
                      ? TIENDITA
                      : // Desde la cartilla se repite el MISMO juego del tema.
                        pantalla.fin?.desde === 'cartilla'
                        ? (pantalla.fin.variante ?? null)
                        : undefined,
                    pantalla.fin?.desde ?? undefined,
                  )
            }
            onReto={() => jugar(a.id, true)}
            onCasa={() => abrirCasa(a, pantalla.nivelJugado)}
            onBajar={() => {
              guardar(
                a.id,
                cambiarNivel(
                  prDe(a.id),
                  ORDEN[Math.max(0, ORDEN.indexOf(pantalla.nivelJugado) - 1)],
                ),
              )
              setPantalla({ tipo: 'juego', id: a.id, vez: nuevaVez() })
            }}
          />
        </div>
        {capa}
      </div>
    )
  }

  if (pantalla.tipo === 'pase') {
    const volver = () =>
      setPantalla(
        ['camino', 'patio', 'cartilla'].includes(pantalla.desde?.tipo)
          ? pantalla.desde
          : { tipo: 'materias' },
      )
    return (
      <div className="juegos-familia min-h-screen bg-surface">
        <div className="mx-auto max-w-md px-4 pb-10">
          <PaseFamilia hijo={hijo} pase={pase} onVolver={volver} onPagado={onPagado} {...cuenta} />
        </div>
      </div>
    )
  }

  if (pantalla.tipo === 'tiendita') {
    const a = buscar(pantalla.id)
    const pr = prDe(a.id)
    // Fuera de .juegos-familia: la tienda tiene sus propias clases (.globo,
    // .mesa, .pregunta…) y las de los otros juegos se le pegaban.
    return (
      <div className="tiendita-pagina min-h-screen bg-surface">
        <div className="mx-auto max-w-md px-2 pb-10 pt-2">
          <Tiendita
            key={pantalla.vez}
            a={a}
            pr={pr}
            hijo={hijo}
            onSalir={() =>
              pantalla.desde === 'patio' || pantalla.desde === 'cartilla'
                ? setPantalla({ tipo: pantalla.desde })
                : alCamino(a.area, a.grado)
            }
            onTerminar={(fin) =>
              cerrarJuego(a, pr, { ...fin, tiendita: true, desde: pantalla.desde ?? null })
            }
          />
        </div>
        <div className="juegos-familia">{capa}</div>
      </div>
    )
  }

  if (pantalla.tipo === 'patioJuego' && JUEGOS_PATIO[pantalla.juego]) {
    // Dueño, 14-11-2026: «los juegos de la Estrategia tienen mucho mejor
    // acabado». Ahora van dentro de .juegos-familia con la misma barra, la
    // franja del aprendizaje, la meta en vivo y el compañero del camino.
    const animal = PATIO.find((x) => x.id === pantalla.juego)?.animal ?? mascota.img
    return (
      <div className="juegos-familia pantalla-juego min-h-screen bg-surface">
        <div className="mx-auto max-w-md px-4 pb-10">
          <JuegoPatio
            key={pantalla.vez}
            juego={JUEGOS_PATIO[pantalla.juego]}
            hijo={hijo}
            prDe={prDe}
            animal={animal}
            cabeza={(p) => <CabezaPatio a={buscar(p.id)} pr={prDe(p.id)} {...p} />}
            compa={(p) => <CompaPatio animal={animal} {...p} />}
            avance={(p) => <AvancePatio pr={prDe(p.id)} {...p} />}
            onSalir={() =>
              pantalla.desdeCamino
                ? setPantalla({ tipo: 'camino', area: pantalla.desdeCamino })
                : setPantalla({ tipo: pantalla.desde === 'cartilla' ? 'cartilla' : 'patio' })
            }
            onTerminar={(fin, id) => {
              const a = buscar(id)
              cerrarJuego(a, prDe(a.id), {
                ...fin,
                patioJuego: pantalla.juego,
                desde: pantalla.desde === 'cartilla' ? 'cartilla' : 'patio',
              })
            }}
          />
        </div>
        <div className="juegos-familia">{capa}</div>
      </div>
    )
  }

  if (pantalla.tipo === 'patio') {
    return (
      <Marco amplio titulo={`Patio de juegos de ${hijo.apodo}`} subtitulo={cursoDelHijo(hijo)}>
        <div className="juegos-familia flex flex-col gap-3">
          <button
            type="button"
            onClick={() => (inicio === 'patio' ? onVolver() : setPantalla({ tipo: 'materias' }))}
            className="self-start rounded-full bg-card px-3 py-1.5 text-sm font-semibold text-primary shadow-sm"
          >
            ← Volver
          </button>
          {aviso}
          <Patio
            hijo={hijo}
            total={total}
            buscar={buscar}
            conCandado={conCandado}
            prDe={prDe}
            prog={prog}
            onExplorador={() => setPantalla({ tipo: 'explorador' })}
            onJugar={(j) => {
              if (j.id === 'tiendita') return jugar(j.aprendizaje, false, TIENDITA, 'patio')
              const a = buscar(j.aprendizaje)
              if (a && conCandado(a)) return abrirPase()
              setPantalla({ tipo: 'patioJuego', juego: j.id, vez: nuevaVez() })
            }}
          />
        </div>
        {capa}
      </Marco>
    )
  }

  if (pantalla.tipo === 'explorador') {
    return (
      <div className="juegos-familia min-h-screen bg-surface">
        <div className="mx-auto max-w-md px-4 pb-10 pt-4">
          <Explorador
            hijo={hijo}
            onVolver={() => {
              if (pantalla.desde !== 'cartilla') return setPantalla({ tipo: 'patio' })
              marcarJugado(hijo.id, `explorador:${pantalla.cual}`)
              setPantalla({ tipo: 'cartilla' })
            }}
          />
        </div>
        {capa}
      </div>
    )
  }

  if (pantalla.tipo === 'aldea') {
    return (
      <div className="juegos-familia min-h-screen bg-surface">
        <div className="mx-auto max-w-md px-4 pb-10 pt-4">
          <AldeaNavidena
            hijo={hijo}
            total={total}
            onVolver={() => (inicio === 'aldea' ? onVolver() : setPantalla({ tipo: 'materias' }))}
          />
        </div>
        {capa}
      </div>
    )
  }

  if (pantalla.tipo === 'album') {
    return (
      <div className="juegos-familia min-h-screen bg-surface">
        <div className="mx-auto max-w-md px-4 pb-10 pt-4">
          <Album hijo={hijo} total={total} onVolver={() => setPantalla({ tipo: 'materias' })} />
        </div>
        {capa}
      </div>
    )
  }

  if (pantalla.tipo === 'ciencia' && juegoCiencia(pantalla.juego)) {
    const jc = juegoCiencia(pantalla.juego)
    return (
      <div className="juegos-familia pantalla-juego min-h-screen bg-surface">
        <div className="mx-auto max-w-md px-4 pb-10 pt-2">
          <JuegoCiencia
            key={pantalla.vez}
            juego={jc}
            chico={Number(hijo.grado) <= 2}
            volverTexto="A la cartilla"
            onSalir={() => setPantalla({ tipo: 'cartilla' })}
            onTerminar={() => marcarJugado(hijo.id, `ciencia:${jc.id}`)}
          />
        </div>
        {capa}
      </div>
    )
  }

  if (pantalla.tipo === 'voz' && juegoVoz(pantalla.juego)) {
    const jv = juegoVoz(pantalla.juego)
    const a = buscar(jv.aprendizaje)
    return (
      <div className="juegos-familia pantalla-juego min-h-screen bg-surface">
        <div className="mx-auto max-w-md px-4 pb-10 pt-2">
          <VozYLetras
            key={pantalla.vez}
            juego={jv}
            hijo={hijo}
            volverTexto="A la cartilla"
            onSalir={() => setPantalla({ tipo: 'cartilla' })}
            onTerminar={(resultado) => {
              // Como «¿Cómo les fue?» de la actividad en casa: lo que dice el
              // papá mueve la escalera de expresión oral, fluidez o escritura.
              const cierre = monedasCasa(
                cerrarCasa(prActual(a.id), resultado, fechaLocal()),
                resultado,
              )
              guardar(a.id, cierre.pr)
              celebrar(cierre.tipo, a, cierre.pr, cierre.msg)
              marcarJugado(hijo.id, `voz:${jv.id}`)
              return cierre
            }}
          />
        </div>
        {capa}
      </div>
    )
  }

  if (pantalla.tipo === 'cartilla') {
    return (
      <div className="juegos-familia min-h-screen bg-surface">
        <div className="mx-auto max-w-md px-4 pb-10 pt-4">
          {aviso}
          <Cartilla
            hijo={hijo}
            hoy={hoy}
            vista={vistaCartilla}
            onVista={setVistaCartilla}
            bloqueado={(j) => {
              // Naturales y Sociales no tienen aprendizaje: gratis el primer tema.
              if (j.ciencia) return pase?.estado === 'cerrado' && !j.libre
              const a = j.aprendizaje && buscar(j.aprendizaje)
              return Boolean(a && conCandado(a))
            }}
            onVolver={() => setPantalla({ tipo: 'materias' })}
            onJugar={(j, t) => {
              setTemaCartilla(t ? { titulo: t.titulo, n: t.n } : null)
              if (j.ciencia) {
                if (pase?.estado === 'cerrado' && !j.libre) return abrirPase()
                return setPantalla({ tipo: 'ciencia', juego: j.ciencia, vez: nuevaVez() })
              }
              if (j.explorador)
                return setPantalla({ tipo: 'explorador', desde: 'cartilla', cual: j.explorador })
              if (j.voz) {
                const a = buscar(j.aprendizaje)
                if (a && conCandado(a)) return abrirPase()
                return setPantalla({ tipo: 'voz', juego: j.voz, vez: nuevaVez() })
              }
              if (j.patio === 'tiendita') return jugar(j.aprendizaje, false, TIENDITA, 'cartilla')
              if (j.patio) {
                const a = buscar(j.aprendizaje)
                if (a && conCandado(a)) return abrirPase()
                return setPantalla({
                  tipo: 'patioJuego',
                  juego: j.patio,
                  vez: nuevaVez(),
                  desde: 'cartilla',
                })
              }
              jugar(j.aprendizaje, false, j.variante ?? null, 'cartilla')
            }}
          />
        </div>
        {capa}
      </div>
    )
  }

  if (pantalla.tipo === 'camino') {
    return (
      <div className="juegos-familia min-h-screen bg-surface">
        <div className="mx-auto max-w-md px-4 pb-10">
          <Camino
            area={pantalla.area}
            lista={delArea(pantalla.area, pantalla.grado)}
            prog={prog}
            hoy={hoy}
            hijo={pantalla.grado ? { ...hijo, grado: pantalla.grado } : hijo}
            reto={Boolean(pantalla.grado)}
            todoElCurso={aprendizajes}
            aviso={
              <>
                {aviso}
                {/* En el mapa la franja va en una línea: no tapa el camino. */}
                <TarjetaPase
                  hijo={hijo}
                  pase={pase}
                  onAbrir={abrirPase}
                  delMaestro={delMaestro}
                  corto
                />
              </>
            }
            candado={conCandado}
            encargo={encargo}
            onCierre={(a) => jugar(a.id, false, CIERRE)}
            onMaterias={() => setPantalla({ tipo: 'materias' })}
            areas={Object.keys(MATERIAS).filter((k) => delArea(k).length)}
            onCambiarArea={(area) => setPantalla({ tipo: 'camino', area })}
            onJugar={(a) => jugar(a.id)}
            onCasa={(x) => abrirCasa(x)}
            onPatio={(a, j) => {
              if (conCandado(a)) return abrirPase()
              setPantalla({
                tipo: 'patioJuego',
                juego: j.id,
                vez: nuevaVez(),
                desdeCamino: a.area,
              })
            }}
            onNivel={(a, nivel) => guardar(a.id, cambiarNivel(prDe(a.id), nivel))}
            onMiniReto={abrirMiniReto}
            onElegir={(a, clave) => jugar(a.id, false, clave)}
            onGuia={() => setPantalla((p) => ({ tipo: 'guia', desde: p }))}
          />
        </div>
        {capa}
      </div>
    )
  }

  return (
    <Marco amplio titulo={`¿Qué trabajamos hoy con ${hijo.apodo}?`} subtitulo={cursoDelHijo(hijo)}>
      <div className="juegos-familia flex flex-col gap-3">
        <button
          type="button"
          onClick={onVolver}
          className="self-start rounded-full bg-card px-3 py-1.5 text-sm font-semibold text-primary shadow-sm"
        >
          ← Volver
        </button>
        {aviso}
        {franjaPase}
        <JugarHoy
          plan={plan}
          propuesta={planDeHoy(aprendizajes, prog, hoy, { conCandado })}
          buscar={buscar}
          onEmpezar={empezarPlan}
          onSeguir={seguirPlan}
        />
        <Materias
          aprendizajes={aprendizajes}
          prog={prog}
          hoy={hoy}
          hijo={hijo}
          maestro={encargo?.docente ? `Prof. ${encargo.docente}` : ''}
          total={total}
          onAlbum={() => setPantalla({ tipo: 'album' })}
          onAldea={() => setPantalla({ tipo: 'aldea' })}
          onPatio={() => setPantalla({ tipo: 'patio' })}
          onCartilla={() => setPantalla({ tipo: 'cartilla' })}
          onArea={(area, grado) => alCamino(area, grado)}
          onPuente={onPuente}
          delSiguiente={delSiguiente}
          onGuia={() => setPantalla({ tipo: 'guia' })}
        />
      </div>
      {capa}
    </Marco>
  )
}

/**
 * «Jugar hoy» (dueño, 15-11-2026): un botón y el juego arma los 10 minutos
 * del día. Muestra qué toca y por qué, para que el papá sepa qué practican.
 */
function JugarHoy({ plan, propuesta, buscar, onEmpezar, onSeguir }) {
  const mascota = useMascota()
  const enCurso = plan && plan.hecho < plan.items.length
  const listo = plan && plan.hecho >= plan.items.length
  const items = enCurso ? plan.items : propuesta
  if (!items.length) return null
  // Todo superado: el plan pasa a repasar el año, lo más olvidado primero
  // (18-11-2026). Entre diciembre y enero se dice «de vacaciones».
  const repasoAño = esRepasoDelAño(items)
  const mes = new Date().getMonth()
  const vacaciones = mes === 11 || mes === 0
  return (
    <section className="jugar-hoy" aria-label="Jugar hoy">
      <div className="jh-cabeza">
        <Ic n={mascota.img} className="jh-kusi" />
        <div>
          <strong>
            {listo
              ? '¡Hoy ya jugaron!'
              : repasoAño
                ? vacaciones
                  ? 'Repaso de vacaciones'
                  : 'Repaso del año'
                : 'Jugar hoy'}
          </strong>
          <span>
            {listo
              ? enTemporadaNavidad()
                ? `Hicieron los juegos de hoy. 🎄 ¿Quiere seguir? Hasta ${minutosConMonedas()} minutos al día gana chispas para la aldea navideña.`
                : 'Hicieron los juegos de hoy. Si quieren, otra vuelta.'
              : repasoAño
                ? `¡Superó todo su curso! Cada día ${items.length} juegos de lo que hace más tiempo no practica, para no olvidar nada.`
                : `${items.length} juegos cortos, unos 10 minutos. Yo los elijo.`}
          </span>
        </div>
      </div>
      {listo ? null : (
        <ol className="jh-lista">
          {items.map((x, k) => {
            const a = buscar(x.id)
            if (!a) return null
            const hecho = enCurso && k < plan.hecho
            return (
              <li
                key={x.id}
                className={hecho ? 'hecho' : enCurso && k === plan.hecho ? 'ahora' : ''}
              >
                <span className="jh-n" aria-hidden="true">
                  {hecho ? '✓' : k + 1}
                </span>
                <span className="jh-txt">
                  <small>
                    {x.porque === 'repaso'
                      ? '🔁 Repaso que le toca hoy'
                      : x.porque === 'practica'
                        ? `${MATERIAS[a.area]?.nombre} · práctica`
                        : `${MATERIAS[a.area]?.nombre} · lo que sigue`}
                  </small>
                  {a.texto}
                </span>
              </li>
            )
          })}
        </ol>
      )}
      <button type="button" className="jugar jh-boton" onClick={enCurso ? onSeguir : onEmpezar}>
        {enCurso
          ? `▶ Seguir (${plan.hecho + 1} de ${plan.items.length})`
          : listo
            ? 'Otra vuelta'
            : '▶ Jugar hoy'}
      </button>
    </section>
  )
}

/** Al terminar cada juego del plan: «1 de 3 listo» y el siguiente con un toque. */
function PlanBarra({ n, total, sig, onSeguir, onCasa }) {
  return (
    <div className="plan-barra" role="status">
      <div className="pb-puntos" aria-label={`${n} de ${total} juegos de hoy`}>
        {Array.from({ length: total }, (_, k) => (
          <i key={k} className={k < n ? 'lleno' : ''} />
        ))}
      </div>
      {sig ? (
        <>
          <span>
            <b>
              Juego de hoy: {n} de {total} listo.
            </b>{' '}
            Sigue: {sig.texto}
          </span>
          <button type="button" className="jugar" onClick={onSeguir}>
            Siguiente juego ›
          </button>
        </>
      ) : (
        <>
          <span>
            <b>¡Terminaron los juegos de hoy! 🎉</b> Ahora, 5 minutos juntos con la actividad en
            casa.
          </span>
          <button type="button" className="jugar" onClick={onCasa}>
            Ver la actividad en casa ›
          </button>
        </>
      )}
    </div>
  )
}

// ── Íconos 3D (dueño, 04-11-2026): el mismo estilo de los Packs en todo ──────
/** Un ícono 3D del banco; `alt` vacío porque al lado siempre va el texto. */
export function Ic({ n, alt = '', className = '' }) {
  return <img className={`ic3d ${className}`} src={img3d(n)} alt={alt} loading="lazy" />
}
/** La figurita 3D del álbum; si un día falta la imagen, queda el emoji. */
function Figurita({ f, className = '' }) {
  const n = FIGURITA_3D[f.n]
  return n ? (
    <img className={`fig3d ${className}`} src={img3d(n)} alt={f.n} loading="lazy" />
  ) : (
    <span className={className}>{f.e}</span>
  )
}
const IcEscalon = ({ nivel, ...p }) => (
  <Ic n={ICONO_ESCALON[nivel] ?? ICONO_ESCALON.N} alt={ESCALON[nivel] ?? ''} {...p} />
)

// ── Resultado de la prueba de inicio ────────────────────────────────────────
function Ubicado({ a, hijo, cierre, onJugar, onCamino }) {
  const { nivel, cuenta } = cierre
  const q = QUE_SIGNIFICA[nivel]
  const filas = [
    ['N', 'Con objetos'],
    ['P', 'Con números'],
    ['L', 'Problemas'],
  ]
  return (
    <section className="ubicado">
      <span className="chip-juego">
        <Ic n={ICONO.brujula} /> Resultado de la prueba
      </span>
      <div className="u-anillo" aria-hidden="true">
        <IcEscalon nivel={nivel} className="grande" />
      </div>
      <h2>
        {hijo.apodo} empieza en {ESCALON[nivel]}
      </h2>
      <Escalera nivel={nivel} />
      <ul className="u-cuenta">
        {filas.map(([k, t]) =>
          cuenta[k]?.[1] ? (
            <li key={k}>
              <span>
                <IcEscalon nivel={k} /> {t}
              </span>
              <b>
                {cuenta[k][0]} de {cuenta[k][1]}
              </b>
            </li>
          ) : null,
        )}
      </ul>
      <div className="u-familia">
        <b>Para la familia:</b> en la Estrategia Nacional esto es «{q.estrategia}». {q.texto}
      </div>
      <div className="trabajo">
        <span className="eti">📌 Aprendizaje</span>
        <strong>{a.texto}</strong>
      </div>
      <div className="botones">
        <button type="button" className="jugar" onClick={onJugar}>
          <Ic n={ICONO.jugar} /> Jugar ahora
        </button>
        <button type="button" className="sec" onClick={onCamino}>
          Volver al camino
        </button>
      </div>
    </section>
  )
}

// ── Refuerzo en casa: lo que mandó el maestro ───────────────────────────────
const CIERRE = 'cierre'

/** Arriba del camino: el aprendizaje que pidió el maestro y su prueba de cierre. */
function AvisoEncargo({ encargo, a, pr, hoy, onAbrir, onCierre }) {
  if (!encargo || !a || !pr) return null
  const quien = encargo.docente ? `Prof. ${encargo.docente}` : 'Su maestro'
  const hecha = pruebaDeCierre(pr)
  if (a.modo === 'juego' && tocaPruebaCierre(pr, hoy))
    return (
      <button type="button" className="m-repaso" onClick={() => onCierre(a)}>
        🏁 {quien} pide la prueba de cierre: <b>{a.texto}</b> · 3 min
      </button>
    )
  return (
    <button type="button" className="m-repaso" onClick={() => onAbrir(a)}>
      {hecha
        ? `✅ Prueba de cierre hecha: ${QUE_SIGNIFICA[hecha.nivel]?.estrategia ?? ''}. Ya le llegó a su maestro.`
        : `📌 ${quien} pide reforzar: `}
      {hecha ? null : <b>{a.texto}</b>}
    </button>
  )
}

/** Resultado de la prueba de cierre. */
function Cerrado({ a, hijo, cierre, docente, onCamino }) {
  const { nivel, cuenta, subio } = cierre
  const filas = [
    ['N', 'Con objetos'],
    ['P', 'Con números'],
    ['L', 'Problemas'],
  ]
  return (
    <section className="ubicado">
      <span className="chip-juego">
        <Ic n={ICONO.brujula} /> Prueba de cierre
      </span>
      <div className="u-anillo" aria-hidden="true">
        <IcEscalon nivel={nivel} className="grande" />
      </div>
      <h2>
        {subio > 0
          ? `¡${hijo.apodo} avanzó ${subio === 1 ? 'un escalón' : `${subio} escalones`}!`
          : nivel === 'L'
            ? `¡${hijo.apodo} lo logra!`
            : `${hijo.apodo} terminó la prueba`}
      </h2>
      <ul className="u-cuenta">
        {filas.map(([k, t]) =>
          cuenta[k]?.[1] ? (
            <li key={k}>
              <span>
                <IcEscalon nivel={k} /> {t}
              </span>
              <b>
                {cuenta[k][0]} de {cuenta[k][1]}
              </b>
            </li>
          ) : null,
        )}
      </ul>
      <div className="u-familia">
        <b>Para la familia:</b> en la Estrategia Nacional esto es «{QUE_SIGNIFICA[nivel].estrategia}
        ». El resultado y todo su recorrido le llegan a su maestro
        {docente ? ` (Prof. ${docente})` : ''}. Pueden seguir jugando: lo aprendido se afirma con
        los repasos.
      </div>
      <div className="trabajo">
        <span className="eti">📌 Aprendizaje</span>
        <strong>{a.texto}</strong>
      </div>
      <div className="botones">
        <button type="button" className="jugar" onClick={onCamino}>
          Volver al camino
        </button>
      </div>
    </section>
  )
}

// ── Escalera 🌱 › 🌿 › ⭐ › ✅ ─────────────────────────────────────────────────
export function Escalera({ nivel, compacta }) {
  const actual = ORDEN.indexOf(nivel)
  return (
    <div
      className={`escalera ${compacta ? 'compacta' : ''}`}
      aria-label={`Nivel: ${ESCALON[nivel]}`}
    >
      {ORDEN.map((k, i) => (
        <Fragment key={k}>
          <span className={i < actual ? 'hecho' : i === actual ? 'aqui' : ''} title={ESCALON[k]}>
            <IcEscalon nivel={k} />
          </span>
          {i < 3 ? <i aria-hidden="true">›</i> : null}
        </Fragment>
      ))}
    </div>
  )
}

function Barra({ n, t }) {
  return (
    <div className="avance">
      <div className="barra">
        <i style={{ width: `${(n / t) * 100}%` }} />
      </div>
      <span>
        {n} de {t} superados
      </span>
    </div>
  )
}

// ── Materias: Matemática y Lenguaje, con su avance; abajo, lo del papá ─────────
/**
 * La entrada al patio de juegos (lib/juegosFamilia/patio.js): grande y con la
 * tiendita a la vista, porque como chip dentro del camino nadie la encontraba.
 */
function BotonPatio({ hijo, onAbrir }) {
  const juegos = juegosDelPatio(hijo.grado).filter((j) => j.listo)
  if (!juegos.length) return null
  return (
    <button type="button" className="patio-boton" onClick={onAbrir}>
      <span className="pb-dibujo" aria-hidden="true">
        <img src={juegos[0].imagen} alt="" loading="lazy" />
      </span>
      <span className="pb-cuerpo">
        <small>{juegos.length} juegos</small>
        <strong>🎠 Patio de juegos</strong>
        <span>
          {juegos.length > 2
            ? `${juegos[0].nombre}, ${juegos[1].nombre.replace(/^El /, 'el ')} y ${juegos.length - 2} juegos más`
            : juegos.map((j) => j.nombre).join(' · ')}
        </span>
      </span>
      <span className="m-flecha" aria-hidden="true">
        ›
      </span>
    </button>
  )
}

/**
 * El patio: juegos largos que se eligen. Cada uno dice para qué aprendizaje del
 * grado cuenta, porque suma monedas y escalera igual que el camino.
 */
function Patio({ hijo, total, prog, buscar, conCandado, prDe, onJugar, onExplorador }) {
  const juegos = juegosDelPatio(hijo.grado)
  // La montañita del escalón sólo cuando ya jugó ese aprendizaje.
  const nivelDe = (j) =>
    j.aprendizaje && prDe(j.aprendizaje).historial?.length ? prDe(j.aprendizaje).nivel : null
  const libre = (j) => {
    if (!PatioEscena.tieneDibujo(j.id)) return false
    const a = buscar(j.aprendizaje)
    return !(a && conCandado(a))
  }
  const dia = Math.floor(Date.parse(fechaLocal()) / 86400000)
  const hoyJuego = juegoDeHoy(juegos, prDe, dia, libre)
  return (
    <div className="patio">
      <Bolsa hijo={hijo} total={total} />
      <PatioEscena
        juegos={juegosDeArea(juegos, 'mat')}
        buscar={buscar}
        conCandado={conCandado}
        nivelDe={nivelDe}
        hoy={hoyJuego}
        onJugar={onJugar}
      />
      {/* Dueño, 18-11-2026: los juegos de Lenguaje, en su propio rincón. */}
      {juegosDeArea(juegos, 'cyl').some((j) => j.listo) ? (
        <PatioEscena
          rincon
          juegos={juegosDeArea(juegos, 'cyl')}
          buscar={buscar}
          conCandado={conCandado}
          nivelDe={nivelDe}
          hoy={hoyJuego}
          onJugar={onJugar}
        />
      ) : null}
      {/* Dueño, 19-11-2026: banderas y capitales. No es de la Estrategia: va
          aparte, sin chispas. En 1.° y 2.°, versión con voz y sin capitales. */}
      {onExplorador ? <TarjetaExplorador hijo={hijo} onAbrir={onExplorador} /> : null}
      <MetaCurso hijo={hijo} prog={prog} />
      {/* La lista sigue para el papá: qué hace cada juego y a qué aprendizaje suma. */}
      <details className="patio-detalle">
        <summary>¿Qué aprende en cada juego?</summary>
        <div className="patio-lista">
          {juegos.map((j) => {
            const a = j.aprendizaje ? buscar(j.aprendizaje) : null
            const candado = Boolean(a && conCandado(a))
            if (!j.listo)
              return (
                <div key={j.id} className="patio-juego pronto">
                  <span className="pj-dibujo emoji" aria-hidden="true">
                    {j.emoji}
                  </span>
                  <span className="pj-cuerpo">
                    <strong>{j.nombre}</strong>
                    <span>{j.texto}</span>
                    <em>Muy pronto</em>
                  </span>
                </div>
              )
            return (
              <button key={j.id} type="button" className="patio-juego" onClick={() => onJugar(j)}>
                <span className={`pj-dibujo ${j.imagen ? '' : 'emoji'}`} aria-hidden="true">
                  {j.imagen ? <img src={j.imagen} alt="" loading="lazy" /> : j.emoji}
                </span>
                <span className="pj-cuerpo">
                  <strong>{j.nombre}</strong>
                  <span>{j.texto}</span>
                  {a ? <small>Cuenta para: {a.texto}</small> : null}
                </span>
                <span className="pj-jugar">{candado ? '🔒' : '▶'}</span>
              </button>
            )
          })}
        </div>
      </details>
    </div>
  )
}

function Materias({
  aprendizajes,
  prog,
  hoy,
  hijo,
  maestro,
  total,
  onAlbum,
  onAldea,
  onPatio,
  onCartilla,
  onArea,
  onGuia,
  onPuente,
  delSiguiente = [],
}) {
  const min = minutosHoy(hijo.id)
  const semana = resumenSemana(aprendizajes, prog, hoy)
  const ganadas = aprendizajes.filter((a) => prog[a.id]?.nivel === 'OK')
  const dias = diasDeLaSemana(aprendizajes, prog, hoy)
  const ultimas = ultimasRondas(aprendizajes, prog)
  const chico = useChico()
  const nombresMaterias = Object.entries(MATERIAS)
    .filter(([area]) => aprendizajes.some((a) => a.area === area))
    .map(([, m]) => m.nombre)
  const saludo = `Hola${hijo.apodo ? ' ' + hijo.apodo : ''}. Toca Jugar hoy, el botón verde. O elige ${nombresMaterias.join(' o ')}.`
  useKusiDice(saludo, hijo.id)
  // En la computadora: a la izquierda lo del niño, a la derecha lo del papá.
  return (
    <>
      <div className="fam-cols">
        <div className="fam-col">
          <Bolsa hijo={hijo} total={total} onAlbum={onAlbum} />
          {onAldea ? <TarjetaAldea total={total} onAbrir={onAldea} /> : null}
          <p className="rounded-2xl bg-card p-4 text-sm leading-relaxed text-slate-700 shadow-sm">
            Primero juega en el celular, después hacen juntos la actividad en casa. Con 5 a 10
            minutos al día alcanza.
          </p>
          <BarraTiempo min={min} />
          <BotonOir texto={saludo} />
          <div className={`materias ${chico ? 'chiquito' : ''}`}>
            {Object.entries(MATERIAS).map(([area, m]) => {
              const lista = aprendizajes.filter((a) => a.area === area)
              if (!lista.length) return null
              const sig = siguienteDe(lista, prog)
              return (
                <button
                  key={area}
                  type="button"
                  className={`materia materia-${area}`}
                  onClick={() => onArea(area)}
                >
                  <span className="m-icono" aria-hidden="true">
                    <Ic n={ICONO_MATERIA[area]} className="grande" />
                  </span>
                  <span className="m-cuerpo">
                    <strong>{m.nombre}</strong>
                    <Barra n={superados(lista, prog)} t={lista.length} />
                    <span className="m-sig">
                      {sig ? `Siguiente: ${sig.texto}` : '¡Todo superado! 🎉'}
                    </span>
                  </span>
                  <span className="m-flecha" aria-hidden="true">
                    ›
                  </span>
                </button>
              )
            })}
            {onCartilla ? <BotonCartilla hijo={hijo} hoy={hoy} onAbrir={onCartilla} /> : null}
            {onPatio ? <BotonPatio hijo={hijo} onAbrir={onPatio} /> : null}
            {Object.keys(MATERIAS).map((area) => {
              const sig = delSiguiente.filter((a) => a.area === area)
              if (!sig.length) return null
              const g = Number(hijo.grado) + 1
              const r = retoDelGrado(
                aprendizajes.filter((a) => a.area === area),
                prog,
              )
              const m = MATERIAS[area]
              return r.abierto ? (
                <button
                  key={`reto-${area}`}
                  type="button"
                  className="reto-grado abierto"
                  onClick={() => onArea(area, g)}
                >
                  <Ic n={ICONO.cohete} />{' '}
                  <b>
                    Reto: {m.nombre} de {g}.°
                  </b>
                  <small>¡Lo abriste con tus chispas!</small>
                </button>
              ) : (
                <div key={`reto-${area}`} className="reto-grado">
                  <span aria-hidden="true">🔒</span>
                  <span>
                    <b>
                      {m.nombre} de {g}.°
                    </b>
                    <small>
                      Se abre con {MONEDAS_PARA_RETO} chispas de {m.nombre}. Te faltan {r.faltan}.
                    </small>
                    <i className="reto-barra">
                      <i
                        style={{
                          width: `${Math.min(100, (r.monedas * 100) / MONEDAS_PARA_RETO)}%`,
                        }}
                      />
                    </i>
                  </span>
                </div>
              )
            })}
            {Number(hijo.grado) === 6 && onPuente ? (
              <RetoSecundaria aprendizajes={aprendizajes} prog={prog} onAbrir={onPuente} />
            ) : null}
          </div>
        </div>
        <div className="fam-col">
          <div className="papa-titulo">Para la mamá o el papá</div>
          <TarjetaInforme
            hijo={hijo}
            aprendizajes={aprendizajes}
            prog={prog}
            hoy={hoy}
            maestro={maestro}
          />
          <TarjetaGuia hijo={hijo} onAbrir={onGuia} />
          <div className="semana">
            <div className="eti-s">
              Esta semana · {fechaCorta(semana.desde)} a {fechaCorta(hoy)}
            </div>
            <div
              className="dias"
              role="img"
              aria-label={`Practicó ${semana.dias} de los últimos 7 días`}
            >
              {dias.map((d) => (
                <span key={d.fecha} className={`${d.jugo ? 'si' : ''} ${d.hoy ? 'hoy' : ''}`}>
                  {d.letra}
                  <b />
                </span>
              ))}
            </div>
            {semana.dias ? (
              <>
                <p>
                  <strong>{hijo.apodo}</strong> practicó {semana.dias}{' '}
                  {semana.dias === 1 ? 'día' : 'días'}
                  {semana.subio
                    ? ` y subió ${semana.subio} ${semana.subio === 1 ? 'nivel' : 'niveles'}`
                    : ''}
                  .
                  {semana.superados.length
                    ? ` Superó en casa: ${semana.superados.map((a) => `${insigniaDe(a.id)} ${a.texto}`).join('; ')}.`
                    : ''}
                </p>
                {semana.solo + semana.ayuda ? (
                  <p className="mini">
                    En los juegos resolvió {semana.solo} solo y {semana.ayuda} con ayuda.
                  </p>
                ) : null}
              </>
            ) : (
              <p>Todavía no jugaron esta semana. Con 5 minutos al día alcanza.</p>
            )}
          </div>
          {ultimas ? <GraficoRondas {...ultimas} /> : null}
          <div className="insignias">
            <div className="eti-s">
              Insignias de {hijo.apodo} · {ganadas.length} de {aprendizajes.length}
            </div>
            <div className="ins-grid">
              {aprendizajes.map((a) => {
                const ok = prog[a.id]?.nivel === 'OK'
                return (
                  <span key={a.id} className={`ins ${ok ? 'ganada' : ''}`} title={a.texto}>
                    {/* Las que faltan se ven en gris: así sabe qué puede ganar
                        (antes eran puntos vacíos y no invitaban a nada). */}
                    {insigniaDe(a.id)}
                  </span>
                )
              })}
            </div>
          </div>
        </div>
      </div>
      <p className="pb-4 text-center text-xs text-slate-500">
        «Superado en casa» no es la nota de la escuela: esa la pone su maestro. Los juegos y las
        actividades son propuestas de pdcfaster, no del Ministerio.
      </p>
    </>
  )
}

/**
 * «Descargar informe» (dueño, 09-11-2026): el PDF de 3 hojas con todo lo que
 * hizo hasta hoy (lib/informeFamilia.js). Gratis y cuando quieran. jsPDF y los
 * dibujos se bajan recién al tocar, para no pesar al abrir el Espacio familia.
 */
export function TarjetaInforme({
  hijo,
  aprendizajes = [],
  prog,
  hoy,
  maestro = '',
  nivel = 'Primaria',
}) {
  const sec = nivel === 'Secundaria'
  const [estado, setEstado] = useState('')
  // Antes de bajarlo, cuánto le falta para que salga completo (dueño, 09-11-2026).
  const falta = useMemo(
    () => faltaParaInforme({ aprendizajes, prog, nivel }),
    [aprendizajes, prog, nivel],
  )
  const [avisar, setAvisar] = useState(false)
  const unidad = sec ? ['capacidad', 'capacidades'] : ['aprendizaje', 'aprendizajes']
  const cuantos = (n) => `${n} ${n === 1 ? unidad[0] : unidad[1]}`
  const descargar = async () => {
    if (estado === 'armando') return
    setAvisar(false)
    setEstado('armando')
    try {
      const [informe, pdf, { imagenesInforme }, { descargarPdf }, datosCasa] = await Promise.all([
        import('../../lib/informeFamilia.js'),
        import('../../lib/informeFamiliaPdf.js'),
        import('../../lib/informeFamiliaImagenes.js'),
        import('../../lib/descargarArchivo.js'),
        // Sin las actividades del curso, la columna «En casa» lleva un consejo
        // corto. Las de Secundaria ya vienen con el informe.
        sec ? null : cargarActividadesAprendizaje(aprendizajes[0]?.id).catch(() => null),
      ])
      const inf = informe.armarInformeFamilia({
        hijo: { ...hijo, curso: cursoDelHijo(hijo) },
        aprendizajes: sec ? informe.capacidadesComoAprendizajes() : aprendizajes,
        prog,
        hoy,
        maestro,
        datosCasa,
        nivel,
      })
      const imagenes = await imagenesInforme(inf.region, pdf.PROPORCION_BANDA)
      descargarPdf(pdf.crearInformeFamiliaPdf(inf, imagenes), pdf.nombreArchivoInforme(inf))
      setEstado('')
    } catch {
      setEstado('error')
    }
  }
  const lista = (l) =>
    l.length > 3 ? `${l.slice(0, 3).join(', ')} y ${l.length - 3} más` : l.join(', ')
  return (
    <div className="tarjeta-informe">
      <button
        type="button"
        className="tarjeta-guia"
        onClick={() => (falta.completo ? descargar() : setAvisar((v) => !v))}
        aria-busy={estado === 'armando'}
        aria-expanded={falta.completo ? undefined : avisar}
      >
        <img className="ic3d tg-ic" src={img3d(ICONO.trofeo)} alt="" loading="lazy" />
        <span>
          <strong>
            {estado === 'armando' ? 'Armando el informe…' : `Descargar el informe de ${hijo.apodo}`}
          </strong>
          <small>
            {estado === 'error'
              ? 'No se pudo armar el informe. Revisen la señal y vuelvan a tocar.'
              : 'PDF de 3 hojas: cuánto avanzó, sus días de práctica y cómo apoyarle en casa y en el aula. Gratis.'}
          </small>
          <span className={`ti-listo ${falta.completo ? 'ok' : ''}`}>
            {falta.completo
              ? `✅ Completo: ${falta.listos} de ${falta.total} ${unidad[1]} listos`
              : `Listos para el informe: ${falta.listos} de ${falta.total} ${unidad[1]}`}
          </span>
        </span>
        <span className="m-flecha" aria-hidden="true">
          ›
        </span>
      </button>
      {avisar && !falta.completo ? (
        <div className="ti-aviso" role="alert">
          <b>Para que el informe salga completo, le falta:</b>
          <ul>
            {falta.sinEmpezar.length ? (
              <li>
                Empezar {cuantos(falta.sinEmpezar.length)}: {lista(falta.sinEmpezar)}.
              </li>
            ) : null}
            {falta.sinCierre.length ? (
              <li>
                La prueba de cierre en {cuantos(falta.sinCierre.length)}: {lista(falta.sinCierre)}.
                Aparece al llegar a ⭐ «Ya lo hace» o a las dos semanas de la prueba de inicio.
              </li>
            ) : null}
          </ul>
          <p>Si lo descargan ahora, sale incompleto: sólo con lo que hizo hasta hoy.</p>
          <div className="ti-botones">
            <button type="button" className="ti-seguir" onClick={() => setAvisar(false)}>
              Seguir practicando
            </button>
            <button type="button" className="ti-igual" onClick={descargar}>
              Descargar igual
            </button>
          </div>
        </div>
      ) : null}
    </div>
  )
}

// ── Camino: las 6 paradas suben hasta la cumbre ────────────────────────────────
// ── El mapa de aventura (dueño, 04-11-2026) ──────────────────────────────────
// Toda la pantalla es el paisaje de la materia (lib/juegosFamilia/mapas.js):
// cada zona es un aprendizaje del Anexo 1 y cada zona tiene 4 paradas, que son
// sus escalones. Kusi está parada donde va el niño. Nada tiene candado de
// orden: cualquier parada se toca y abre la hoja con Jugar y En casa.
function Camino({
  area,
  lista,
  prog,
  hoy,
  hijo,
  aviso,
  candado = () => false,
  encargo = null,
  onCierre = () => {},
  onMaterias,
  onJugar,
  onCasa,
  onPatio = () => {},
  onNivel,
  onMiniReto,
  onElegir = () => {},
  onGuia = () => {},
  areas = [],
  onCambiarArea = () => {},
  reto = false,
  todoElCurso = [],
}) {
  const mascota = useMascota()
  const m = MATERIAS[area]
  const mapa = mapaDe(area)
  const sig = siguienteDe(lista, prog)
  const hechos = superados(lista, prog)
  const paradas = useMemo(() => paradasDelMapa(mapa.camino, lista.length * 4), [mapa, lista.length])
  const [abierta, setAbierta] = useState(null)
  const [vista, setVista] = useState(() => {
    try {
      return localStorage.getItem('familia-vista') === 'lista' ? 'lista' : 'mapa'
    } catch {
      return 'mapa'
    }
  })
  const [revisando, setRevisando] = useState(false)
  const [menuArea, setMenuArea] = useState(false)
  const cambiarVista = (v) => {
    setVista(v)
    try {
      localStorage.setItem('familia-vista', v)
    } catch {
      /* sin almacenamiento: vale para esta vez */
    }
  }
  const scroll = useRef(null)
  const mundo = useRef(null)
  const prDe = (a) => prog[a.id] ?? progresoVacio()
  // Kusi: en el escalón del aprendizaje que sigue; si terminaron todo, en la cumbre.
  const iSig = sig ? lista.findIndex((a) => a.id === sig.id) : lista.length - 1
  const kKusi = sig ? iSig * 4 + ORDEN.indexOf(prDe(sig).nivel) : paradas.length - 1
  // Kusi camina por el sendero desde donde la vieron la última vez (en este
  // celular) hasta donde está ahora: así se ve que subió de escalón.
  const claveKusi = `familia-kusi:${hijo.id}:${area}`
  const [paso, setPaso] = useState(() => {
    try {
      const v = localStorage.getItem(claveKusi)
      const n = v === null ? NaN : Number(v)
      return Number.isInteger(n) && n >= 0 && n < kKusi ? n : null
    } catch {
      return null
    }
  })
  useEffect(() => {
    try {
      localStorage.setItem(claveKusi, String(kKusi))
    } catch {
      /* sin almacenamiento: Kusi aparece directo en su parada */
    }
    if (paso === null) return undefined
    const quieto = window.matchMedia?.('(prefers-reduced-motion: reduce)')?.matches
    const t = setTimeout(
      () => setPaso((p) => (quieto || p === null || p + 1 >= kKusi ? null : p + 1)),
      paso === kKusi - 1 || quieto ? 450 : 520,
    )
    return () => clearTimeout(t)
  }, [paso, kKusi, claveKusi])
  const kVisto = paso ?? kKusi
  const kusi = paradas[kVisto]
  const caminando = paso !== null
  const rev = leerRevision(hijo.id, area)
  const tocaRev = tocaRevision(rev, prog, lista, hoy)
  const monedas = lista.reduce((t, a) => t + (prog[a.id]?.monedas ?? 0), 0)
  const repasosHoy = repasosDeHoy(lista, prog, hoy)
  // Lo que mandó el maestro. Con «En general» (toda la materia): primero el
  // que ya tiene prueba de cierre, si no, el siguiente del camino.
  const aEncargo = esGeneral(encargo?.id)
    ? (lista.find(
        (x) => x.modo === 'juego' && tocaPruebaCierre(prog[x.id] ?? progresoVacio(), hoy),
      ) ?? siguienteDe(lista, prog))
    : lista.find((x) => x.id === encargo?.id)

  const irAKusi = (suave) => {
    const el = scroll.current
    if (!el || !mundo.current || !kusi) return
    const y = (kusi.y / 100) * mundo.current.offsetHeight
    el.scrollTo?.({ top: y - el.clientHeight * 0.6, behavior: suave ? 'smooth' : 'auto' })
  }
  useEffect(() => {
    // Al entrar, el mapa baja solo hasta Kusi (después de que la imagen tenga alto).
    const t = setTimeout(() => irAKusi(false), 0)
    return () => clearTimeout(t)
    // eslint-disable-next-line react-hooks/exhaustive-deps
  }, [area])

  const a = abierta ? lista.find((x) => x.id === abierta.id) : null
  return (
    <div className={`mapa-pantalla mapa-${area}`}>
      <div className="m-scroll" ref={scroll}>
        <div
          className="mundo"
          ref={mundo}
          style={{ backgroundImage: `url(${img3d(mapa.img)})` }}
          role="list"
          aria-label={`${m.largo} ${hijo.grado}.°: ${mapa.nombre}`}
        >
          <svg
            viewBox={`0 0 ${MAPA_ANCHO} ${MAPA_ALTO}`}
            preserveAspectRatio="none"
            aria-hidden="true"
          >
            <polyline className="ruta-hecha" points={rutaHasta(mapa.camino, paradas, kVisto)} />
          </svg>
          {lista.map((ap, i) => {
            const pr = prDe(ap)
            const nivelI = ORDEN.indexOf(pr.nivel)
            const sup = pr.nivel === 'OK'
            const aqui = sig?.id === ap.id
            const primera = paradas[i * 4]
            const ultima = paradas[i * 4 + 3]
            const siguiente = paradas[i * 4 + 4]
            const izq = primera.x > 50
            return (
              <div
                key={ap.id}
                role="listitem"
                className={`zona ${aqui ? 'aqui' : ''} ${sup ? 'superado' : ''}`}
              >
                <button
                  type="button"
                  className={`letrero ${izq ? '' : 'der'} ${sup ? 'listo' : ''}`}
                  style={{ left: `${izq ? 26.5 : 73.5}%`, top: `${primera.y + 1.2}%` }}
                  onClick={() => setAbierta({ id: ap.id, k: pr.nivel })}
                >
                  <b>
                    {i + 1}. {mapa.zonas[i] ?? ap.dominio}
                  </b>
                  {aqui ? <span>{ap.texto}</span> : null}
                  {ap.modo === 'casa' ? <small>🏠 en casa</small> : null}
                  {trabado(pr) && baseDe(ap.id) ? <small>🧱 Primero la base</small> : null}
                </button>
                {pr.nivel === 'L' && (pr.dias ?? []).length === 1 ? (
                  // ⭐ pide dos días distintos: sin esto parecía que no avanzaba.
                  <span
                    className="medio-dia"
                    style={
                      paradas[i * 4 + 2].x > 55
                        ? {
                            right: `${100 - paradas[i * 4 + 2].x + 9}%`,
                            top: `${paradas[i * 4 + 2].y}%`,
                          }
                        : { left: `${paradas[i * 4 + 2].x + 9}%`, top: `${paradas[i * 4 + 2].y}%` }
                    }
                  >
                    {pr.dias[0] === hoy ? '✓ Hoy · falta otro día' : '1 de 2 días'}
                  </span>
                ) : null}
                {ORDEN.map((k, n) => {
                  const p = paradas[i * 4 + n]
                  const est = sup || n < nivelI ? 'hecho' : n === nivelI ? 'actual' : 'falta'
                  return (
                    <button
                      key={k}
                      type="button"
                      className={`parada ${est} ${aqui && est === 'actual' ? 'kusi-aqui' : ''}`}
                      style={{ left: `${p.x}%`, top: `${p.y}%` }}
                      aria-label={`${i + 1}. ${ap.texto}: ${ESCALON[k]}${est === 'actual' ? ' (aquí está)' : est === 'hecho' ? ' (ya pasó)' : ''}`}
                      onClick={() => setAbierta({ id: ap.id, k })}
                    >
                      <span className="piedra">
                        <IcEscalon nivel={k} />
                      </span>
                    </button>
                  )
                })}
                {siguiente ? (
                  <span
                    className={`cofre ${sup ? 'abierto' : ''}`}
                    style={{
                      left: `${(ultima.x + siguiente.x) / 2 + ((ultima.x + siguiente.x) / 2 > 50 ? -8 : 8)}%`,
                      top: `${(ultima.y + siguiente.y) / 2}%`,
                    }}
                    title={sup ? 'Cofre abierto' : 'Cofre: se abre al superar este aprendizaje'}
                  >
                    <Ic n={ICONO.cofre} />
                  </span>
                ) : null}
              </div>
            )
          })}
          {kusi ? (
            <>
              <img
                className="kusi3d m-kusi"
                src={img3d(mascota.img)}
                alt=""
                aria-hidden="true"
                style={{ left: `${kusi.x}%`, top: `${kusi.y - 2.2}%` }}
              />
              {caminando ? (
                <div
                  className="juega-aqui avanza"
                  style={{ left: `${kusi.x}%`, top: `${kusi.y - 6.8}%` }}
                >
                  ¡Subiendo!
                </div>
              ) : sig ? (
                <button
                  type="button"
                  className="juega-aqui"
                  style={{ left: `${kusi.x}%`, top: `${kusi.y - 6.8}%` }}
                  onClick={() => setAbierta({ id: sig.id, k: prDe(sig).nivel })}
                >
                  ¡Juega aquí!
                </button>
              ) : null}
            </>
          ) : null}
        </div>
      </div>

      <div className="m-hud">
        <button
          type="button"
          className="m-pill"
          onClick={onMaterias}
          aria-label="Volver a las materias"
        >
          <Ic n={ICONO.volver} />
        </button>
        {areas.length > 1 ? (
          // Cambiar de materia sin volver atrás (dueño, 10-11-2026): el título
          // del mapa abre la lista de materias.
          <button
            type="button"
            className="m-pill m-tit m-cambia"
            onClick={() => setMenuArea((v) => !v)}
            aria-expanded={menuArea}
            aria-label={`${m.nombre} ${hijo.grado}.°. Cambiar de materia`}
          >
            <Ic n={ICONO_MATERIA[area]} />
            {/* Sin el curso: con la flechita no entraba «Matemática · 1.°». */}
            <span className="m-tit-txt">{m.nombre}</span>
            <span className="m-cambia-a" aria-hidden="true">
              ▾
            </span>
          </button>
        ) : (
          <span className="m-pill m-tit">
            <Ic n={ICONO_MATERIA[area]} /> {m.nombre} · {hijo.grado}.°
          </span>
        )}
        <span className="m-pill m-mon" title="Chispas en esta materia">
          <Ic n={ICONO.moneda} /> {monedas}
        </span>
        <span className="m-pill" title={`${hechos} de ${lista.length} superados`}>
          <Ic n={ICONO.trofeo} /> {hechos}/{lista.length}
        </span>
      </div>
      {menuArea ? (
        <div className="m-menu-area" role="menu" aria-label="Cambiar de materia">
          <b>¿Qué materia quieres jugar?</b>
          {areas.map((k) => (
            <button
              key={k}
              type="button"
              role="menuitem"
              className={k === area ? 'actual' : ''}
              onClick={() => {
                setMenuArea(false)
                if (k !== area) onCambiarArea(k)
              }}
            >
              <Ic n={ICONO_MATERIA[k]} /> {MATERIAS[k].largo}
              {k === area ? <small>Aquí estás</small> : <span aria-hidden="true">›</span>}
            </button>
          ))}
        </div>
      ) : null}
      <div className="m-avisos">
        {reto ? (
          <div className="m-reto">
            <Ic n={ICONO.cohete} /> Reto de {hijo.grado}.°: un grado más arriba. Lo de su curso
            sigue primero.
          </div>
        ) : null}
        {aviso}
        <AvisoEncargo
          encargo={encargo}
          a={aEncargo}
          pr={aEncargo ? (prog[aEncargo.id] ?? progresoVacio()) : null}
          hoy={hoy}
          onAbrir={(x) => setAbierta({ id: x.id, k: prDe(x).nivel })}
          onCierre={onCierre}
        />
        {repasosHoy.length ? (
          // Lo ya superado no se ve en el camino (Kusi va adelante): sin esto,
          // el papá no se entera de que hoy toca repasar.
          <button
            type="button"
            className="m-repaso"
            onClick={() => setAbierta({ id: repasosHoy[0].id, k: 'OK' })}
          >
            🔁 Hoy toca repasar: <b>{repasosHoy[0].texto}</b>
            {repasosHoy.length > 1 ? ` y ${repasosHoy.length - 1} más` : ''} · 2 min
          </button>
        ) : null}
        {lista.length && hechos === lista.length ? (
          <RegaloFin
            hijo={hijo}
            area={area}
            reto={reto}
            sigueReto={!reto && Number(hijo.grado) < 6 && retoDelGrado(lista, prog).abierto}
            sigueSec={!reto && Number(hijo.grado) === 6 && retoDelGrado(todoElCurso, prog).abierto}
            diploma={
              !reto && Number(hijo.grado) === 6
                ? {
                    logros: Object.entries(MATERIAS).map(([ar, mm]) => {
                      const l = todoElCurso.filter((x) => x.area === ar)
                      return { nombre: mm.nombre, hechos: superados(l, prog), total: l.length }
                    }),
                    monedas: totalMonedas(prog),
                  }
                : null
            }
            onGuia={onGuia}
          />
        ) : null}
      </div>
      <div className="m-abajo">
        <button type="button" className="m-pill" onClick={() => cambiarVista('lista')}>
          ☰ Ver como lista
        </button>
        <button
          type="button"
          className={`m-pill ${tocaRev ? 'toca' : ''}`}
          onClick={() => setRevisando(true)}
        >
          <Ic n={ICONO.lupa} /> Revisión
          {tocaRev ? <i className="m-punto" aria-label="(toca)" /> : null}
        </button>
        <button type="button" className="m-ir" onClick={() => irAKusi(true)}>
          <img className="kusi3d" src={img3d(mascota.img)} alt="" /> Ir a {mascota.nombre}
        </button>
      </div>

      {vista === 'lista' ? (
        <div className="m-lista" role="dialog" aria-label="Los aprendizajes en lista">
          <div className="ml-cab">
            <b>
              Los {lista.length} aprendizajes de {hijo.grado}.° (Anexo 1)
            </b>
            <button type="button" className="m-pill" onClick={() => cambiarVista('mapa')}>
              Ver el mapa
            </button>
          </div>
          <ol>
            {lista.map((ap, i) => (
              <li key={ap.id}>
                <button type="button" onClick={() => setAbierta({ id: ap.id, k: prDe(ap).nivel })}>
                  <span className="ml-n">{i + 1}</span>
                  <span className="ml-t">
                    {ap.texto}
                    {sig?.id === ap.id ? <em> · sigue este</em> : null}
                  </span>
                  <Escalera nivel={prDe(ap).nivel} compacta />
                </button>
              </li>
            ))}
          </ol>
        </div>
      ) : null}

      {revisando ? (
        <Revision
          hijo={hijo}
          area={area}
          nombreArea={m.largo}
          lista={lista}
          prog={prog}
          hoy={hoy}
          onCerrar={() => setRevisando(false)}
          onMedir={(x) => {
            setRevisando(false)
            if (x.modo === 'juego') onJugar(x)
            else onCasa(x)
          }}
        />
      ) : null}

      {a ? (
        <>
          <button
            type="button"
            className="m-velo"
            aria-label="Cerrar"
            onClick={() => setAbierta(null)}
          />
          <div className="hoja-parada" role="dialog" aria-label={a.texto}>
            <div className="asa" aria-hidden="true" />
            <button
              type="button"
              className="h-cerrar"
              aria-label="Cerrar"
              onClick={() => setAbierta(null)}
            >
              ×
            </button>
            <TarjetaParada
              a={a}
              base={trabado(prDe(a)) ? baseDe(a.id) : null}
              baseMas={trabado(prDe(a)) ? baseDeLaBase(a.id, prog) : null}
              diasTrabado={diasEnLeCuesta(prDe(a))}
              i={lista.indexOf(a)}
              zona={mapa.zonas[lista.indexOf(a)]}
              tocado={abierta.k}
              pr={prDe(a)}
              hoy={hoy}
              aqui={sig?.id === a.id}
              candado={candado}
              onJugar={onJugar}
              onCasa={onCasa}
              onPatio={onPatio}
              onNivel={onNivel}
              onMiniReto={onMiniReto}
              onElegir={onElegir}
            />
          </div>
        </>
      ) : null}
    </div>
  )
}

/**
 * Revisión del trimestre (lib/juegosFamilia/revision.js): los indicadores del
 * Anexo 2 con sus tres casillas, sugeridas por los juegos, y el resumen para
 * la maestra por WhatsApp.
 */
function Revision({ hijo, area, nombreArea, lista, prog, hoy, onCerrar, onMedir = () => {} }) {
  const ind = indicadoresDe(area, hijo.grado)
  const antes = leerRevision(hijo.id, area)
  // Dueño, 10-11-2026: las marcas no se eligen a mano. Salen de cómo le fue en
  // los juegos y en las actividades en casa; donde todavía no hay datos, una
  // prueba corta (la de inicio del juego) o la actividad en casa los da.
  const marcas = sugerencia(area, hijo.grado, lista, prog)
  // Lo que todavía no se midió, con qué aprendizaje medirlo (primero los de juego).
  const paraMedir = (dominio) =>
    lista
      .filter((x) => x.id.split('-')[2] === dominio && !(prog[x.id]?.historial ?? []).length)
      .sort((x, y) => (x.modo === 'juego' ? 0 : 1) - (y.modo === 'juego' ? 0 : 1))[0]
  const [notas, setNotas] = useState(antes?.notas ?? '')
  const [listo, setListo] = useState(false)
  const texto = textoWhatsApp({ hijo, area, nombreArea, marcas, notas })
  const guardarla = () => {
    guardarRevision(hijo.id, area, { fecha: hoy, marcas, notas })
    setListo(true)
  }
  return (
    <div className="m-revision" role="dialog" aria-label="Revisión del trimestre">
      <div className="ml-cab">
        <b>Revisión del trimestre · {nombreArea}</b>
        <button type="button" className="h-cerrar" aria-label="Cerrar" onClick={onCerrar}>
          ×
        </button>
      </div>
      <p className="tipo">
        Son los indicadores del Anexo 2, los mismos que usa su maestra o maestro. Las marcas las
        pone la plataforma según cómo le fue en los juegos y en las actividades en casa: no se
        eligen a mano. Si alguna falta, hagan la prueba corta.
        {antes?.fecha ? ` Última revisión: ${fechaCorta(antes.fecha)}.` : ''}
      </p>
      <ul className="rv-lista">
        {ind.map((x, k) => {
          const cab = k === 0 || ind[k - 1].dominio !== x.dominio ? x.nombreDominio : null
          return (
            <li key={x.id}>
              {cab ? <span className="rv-dom">{cab}</span> : null}
              <span className="rv-txt">{x.texto}</span>
              {marcas[x.id] ? (
                <span
                  className="rv-marcas"
                  role="img"
                  aria-label={`${x.texto}: ${Object.fromEntries(MARCAS)[marcas[x.id]]}`}
                >
                  {MARCAS.map(([k, t]) => (
                    <span key={k} className={`rv-${k} ${marcas[x.id] === k ? 'on' : ''}`}>
                      {t}
                    </span>
                  ))}
                </span>
              ) : paraMedir(x.dominio) ? (
                <button
                  type="button"
                  className="rv-medir"
                  onClick={() => onMedir(paraMedir(x.dominio))}
                >
                  {paraMedir(x.dominio).modo === 'juego'
                    ? '🧭 Todavía sin datos · Hacer la prueba corta (3 min)'
                    : '🏠 Todavía sin datos · Hacer la actividad en casa'}
                </button>
              ) : (
                <span className="rv-sin">Todavía sin datos</span>
              )}
            </li>
          )
        })}
      </ul>
      <label className="rv-notas">
        Algo más para la maestra (opcional)
        <textarea value={notas} onChange={(e) => setNotas(e.target.value)} rows={2} />
      </label>
      <div className="rv-botones">
        <a
          className="jugar"
          href={`https://wa.me/?text=${encodeURIComponent(texto)}`}
          target="_blank"
          rel="noreferrer"
          onClick={guardarla}
        >
          Mandar a la maestra por WhatsApp
        </a>
        <button type="button" className="sec" onClick={guardarla}>
          Guardar en este celular
        </button>
      </div>
      {listo ? <p className="rv-ok">Guardada. La próxima toca en 3 meses.</p> : null}
    </div>
  )
}

/** Lo que antes era la tarjeta de cada parada: ahora va en la hoja que sube. */
function TarjetaParada({
  a,
  base,
  baseMas = null,
  diasTrabado,
  i,
  zona,
  tocado,
  pr,
  hoy,
  aqui,
  candado,
  onJugar,
  onCasa,
  onPatio = () => {},
  onNivel,
  onMiniReto,
  onElegir,
}) {
  const mascota = useMascota()
  const sup = pr.nivel === 'OK'
  // Juegos del Rincón de lectura que cuentan para esta parada (la fluidez era
  // «sólo en casa»; ahora tiene el cronómetro lector).
  const delRincon = juegosParaAprendizaje(a.id)
  const repaso = tocaRepaso(pr, hoy)
  const nivel = sup ? 'L' : pr.nivel
  const casa = actividadDeAprendizaje(a.id, nivel)
  const ultimo = pr.historial?.[pr.historial.length - 1]
  const dif = ORDEN.indexOf(tocado) - ORDEN.indexOf(pr.nivel)
  const sinEmpezar = !sup && !(pr.historial ?? []).length
  return (
    <div className="p-tarjeta">
      <div className="dom">
        {i + 1}. {zona ? `${zona} · ` : ''}
        {a.dominio}
        {a.modo === 'casa' ? (delRincon.length ? ' · 🎮 juego y casa' : ' · 🏠 en casa') : ''}
        {pr.monedas ? (
          <span className="p-mon">
            {' '}
            · <Ic n={ICONO.moneda} /> {pr.monedas}
          </span>
        ) : null}
      </div>
      <h3>{a.texto}</h3>
      <div className="h-nivel">
        <IcEscalon nivel={pr.nivel} />
        <span>
          {/* Sin haber jugado nunca no se le pone «No logrado»: todavía nadie lo midió. */}
          {sinEmpezar ? (
            <>
              <small>{aqui ? `Aquí está ${mascota.nombre} · ` : ''}Todavía no empezó</small>
              <b>
                {a.modo === 'juego'
                  ? 'Una prueba de 3 min dice dónde empieza'
                  : delRincon.length
                    ? 'Jueguen aquí o hagan la actividad en casa'
                    : 'Empiecen por la actividad en casa'}
              </b>
            </>
          ) : (
            <>
              <small>
                {aqui ? `Aquí está ${mascota.nombre} · ` : 'Está en · '}
                {QUE_SIGNIFICA[pr.nivel === 'OK' ? 'L' : pr.nivel]?.estrategia ?? ''}
              </small>
              <b>{ESCALON[pr.nivel]?.replace(/^\S+\s/, '')}</b>
            </>
          )}
        </span>
      </div>
      {dif > 0 && !sup ? (
        <div className="tipo">
          «{ESCALON[tocado]?.replace(/^\S+\s/, '')}» está más adelante: se llega jugando desde donde
          está ahora.
        </div>
      ) : null}
      <Escalera nivel={pr.nivel} />
      {base ? (
        <div className="base-caja">
          <b>🧱 Primero la base</b>
          <span>
            Lleva {diasTrabado} días en Le cuesta. La Estrategia dice que lo de {base.grado}.° es la
            base de este año: afirmen primero «{base.texto.replace(/\.$/, '')}».
          </span>
          {porqueBase(a.id) ? <span className="base-porque">💡 {porqueBase(a.id)}</span> : null}
          <button type="button" className="sec" onClick={() => onJugar({ ...base, base: true })}>
            Practicar la base de {base.grado}.°
          </button>
          {baseMas ? (
            // La base de 2.° también le cuesta: un escalón más atrás, sin dejarlos sin salida.
            <button
              type="button"
              className="sec"
              onClick={() => onJugar({ ...baseMas, base: true })}
            >
              Lo de {base.grado}.° también le cuesta: practicar lo de {baseMas.grado}.°
            </button>
          ) : null}
        </div>
      ) : null}
      {sup ? (
        <div className="ok-txt">
          {bienAprendido(pr) ? '🏆 Bien aprendido' : '✅ Superado en casa'} · insignia{' '}
          {insigniaDe(a.id)}
          {sup && !repaso && pr.repasoEn
            ? ` · ${numeroDeRepaso(pr)}: ${fechaCorta(pr.repasoEn)}`
            : ''}
        </div>
      ) : null}
      {repaso ? (
        <div className="aviso">
          🔁 Hoy toca el {numeroDeRepaso(pr).toLowerCase()}: un reto cortito para que no se le
          olvide.
        </div>
      ) : null}
      {a.modo === 'juego' ? (
        <button
          type="button"
          className={`jugar ${candado(a) ? 'candado' : sup && !repaso ? 'suave' : ''}`}
          onClick={() => onJugar(a)}
        >
          {candado(a) ? (
            '🔒 Jugar con el Pase familia'
          ) : repaso ? (
            '🔁 Hacer el repaso'
          ) : sup ? (
            'Jugar otra vez'
          ) : necesitaPrueba(pr) ? (
            <>
              <Ic n={ICONO.brujula} /> Empezar: prueba de 3 min
            </>
          ) : (
            <>
              <Ic n={ICONO.jugar} /> Jugar
            </>
          )}
        </button>
      ) : null}
      {delRincon.map((j) => (
        <button
          key={j.id}
          type="button"
          className={`jugar rincon-btn ${candado(a) ? 'candado' : a.modo === 'juego' || (sup && !repaso) ? 'suave' : ''}`}
          onClick={() => onPatio(a, j)}
        >
          {candado(a) ? '🔒 ' : `${j.emoji} `}
          {j.nombre}
        </button>
      ))}
      {a.modo === 'casa' || casa ? (
        <button
          type="button"
          className={`jugar casa-btn ${a.modo === 'juego' || (sup && !repaso) ? 'suave' : ''}`}
          onClick={() => onCasa(a)}
        >
          {repaso && a.modo === 'casa' ? '🔁 Repasar en casa' : '🏠 Hacer en casa'}
        </button>
      ) : null}
      {!sup ? (
        <div className="tipo">
          {a.modo === 'juego' ? (
            <>
              {juegosDe(a.id, nivel).length > 1 ? (
                `${juegosDe(a.id, nivel).length} juegos`
              ) : (
                <>
                  Juego: <strong>{nombreJuego(a.id, nivel)}</strong>
                </>
              )}
              {casa ? ' · ' : ''}
            </>
          ) : null}
          {casa ? `En casa: «${casa.titulo}»` : ''}
        </div>
      ) : null}
      <ListaJuegos a={a} nivel={nivel} candado={candado(a)} onElegir={onElegir} />
      {ultimo ? (
        <div className="tipo">
          Última vez ({fechaCorta(ultimo.fecha)}):{' '}
          {ultimo.inicio
            ? `prueba de inicio, empezó en ${ESCALON[ultimo.nivel] ?? ''}`
            : ultimo.casa
              ? `en casa, «${{ si: 'Lo hicimos', costo: 'Le costó', no: 'No pudimos' }[ultimo.resultado] ?? ''}»`
              : `✅ ${ultimo.solo} solo · 🤝 ${ultimo.ayuda} con ayuda · ❌ ${ultimo.no}`}
        </div>
      ) : null}
      <details className="mas">
        <summary>⋯ Más</summary>
        {retoAlAzar(a.id) ? (
          <button type="button" className="sec mini-btn" onClick={() => onMiniReto(a)}>
            <Ic n={ICONO.rayo} /> Mini reto de 2 minutos
          </button>
        ) : null}
        {a.modo === 'casa' && !sup ? (
          <div className="tipo">
            {/-fl-/.test(a.id)
              ? 'Se trabaja leyendo en voz alta: con el cronómetro lector o con la actividad en casa.'
              : /-(eo|pt)-/.test(a.id)
                ? 'Se trabaja hablando, leyendo en voz alta o escribiendo a mano.'
                : 'Por ahora se trabaja con la actividad en casa.'}{' '}
            Al final cuéntenos cómo le fue: eso lo hace subir.
          </div>
        ) : null}
        <details className="cambiar">
          <summary>¿Su maestro lo marcó distinto?</summary>
          <div className="niveles">
            {ORDEN.slice(0, 3).map((k) => (
              <button
                key={k}
                type="button"
                aria-pressed={k === pr.nivel}
                onClick={() => onNivel(a, k)}
              >
                {ESCALON[k]}
              </button>
            ))}
          </div>
        </details>
      </details>
    </div>
  )
}

// ── Qué aprendizaje se trabaja (dueño, 19-10-2026) ─────────────────────────────
// El texto es el oficial del Anexo 1, sin reescribir: es el mismo que lee la
// maestra, así el papá puede hablar con ella con las mismas palabras.
const fuenteDe = (a) =>
  `Anexo 1 de la Estrategia Nacional 2026 · ${MATERIAS[a.area]?.largo ?? ''} ${a.grado}.°`

function Franja({ a, tema = null }) {
  const [abierta, setAbierta] = useState(false)
  return (
    <button
      type="button"
      className="franja"
      aria-expanded={abierta}
      onClick={() => setAbierta((x) => !x)}
    >
      <span className="f-lin">
        <span className="f-eti">
          <Ic n={ICONO.diana} /> {tema ? `Tema ${tema.n} de la cartilla` : 'Aprendizaje'}
        </span>
        <span className="f-flecha" aria-hidden="true">
          ▾
        </span>
      </span>
      <span className="f-txt">{tema ? tema.titulo : a.texto}</span>
      {abierta ? (
        <span className="f-fuente">
          {tema ? (
            <>
              Aprendizaje: {a.texto}
              <br />
            </>
          ) : null}
          {fuenteDe(a)} · Lo mismo que trabaja su maestra o maestro en clase.
        </span>
      ) : null}
    </button>
  )
}

/** En vivo: cuántas lleva resueltas solo frente a las que necesita para subir. */
export function MetaEnVivo({ res, total, nivel, repaso, yaHoy = false }) {
  const solo = res.filter((r) => r === 'solo').length
  const meta = umbral(total)
  const sig = ORDEN[ORDEN.indexOf(nivel) + 1]
  // En ⭐ no sube con una ronda: necesita lograrlo dos días distintos.
  const titulo = repaso ? (
    '🔁 Repaso'
  ) : nivel === 'L' && yaHoy ? (
    // Hoy ya lo logró (dueño, 10-11-2026: «ayer trató de avanzar pero no pudo»):
    // la burbuja de ⭐ se llena recién otro día, y eso tiene que verse aquí.
    <>
      <IcEscalon nivel="L" /> Hoy ya lo logró · práctica
    </>
  ) : nivel === 'L' ? (
    <>
      <IcEscalon nivel="L" /> Meta de hoy
    </>
  ) : (
    <>
      {/* Dueño, 21-12-2026: «Camino a… 0 de 5 solo» no se entendía; dice qué
          cuenta (las que resuelve sin ayuda) y para qué (subir de escalón). */}
      Para subir a <IcEscalon nivel={sig} />
    </>
  )
  return (
    <div className="meta-vivo">
      <div className="mv-top">
        <span>{titulo}</span>
        <span className="mv-n">
          {Math.min(solo, meta)} de {meta} sin ayuda
        </span>
      </div>
      {nivel === 'L' && yaHoy && !repaso ? (
        <div className="mv-nota">
          La burbuja de <IcEscalon nivel="L" /> se llena cuando lo logra en OTRO día: vuelvan
          mañana.
        </div>
      ) : null}
      <div
        className="mv-pasos"
        style={{ gridTemplateColumns: `repeat(${total}, 1fr)` }}
        role="img"
        aria-label={`${solo} resueltas solo de ${meta} que necesita`}
      >
        {Array.from({ length: total }, (_, k) => (
          <i key={k} className={`${k < solo ? 'solo' : ''} ${k === meta - 1 ? 'meta' : ''}`} />
        ))}
      </div>
    </div>
  )
}

/** La carita sube del escalón anterior al nuevo. */
export function Subida({ nivel }) {
  const actual = ORDEN.indexOf(nivel)
  return (
    <div className="subida" aria-label={`Ahora: ${ESCALON[nivel]}`}>
      {ORDEN.map((k, i) => (
        <div key={k} className={`s-p ${i < actual ? 'hecho' : i === actual ? 'aqui' : ''}`}>
          {i === actual ? <span className="carita">{icono(k)}</span> : i > actual ? icono(k) : ''}
        </div>
      ))}
    </div>
  )
}

/** La ronda de hoy frente a la anterior del mismo nivel. */
export function Comparacion({ c }) {
  if (!c) return null
  const pct = (n) => `${Math.round((n / c.total) * 100)}%`
  return (
    <div className="compara">
      <div className="eti">Resueltas solo</div>
      <div className="c-f">
        <span>La vez pasada</span>
        <span className="c-b">
          <i style={{ width: pct(c.antes) }} />
        </span>
        <span className="c-n">
          {c.antes} de {c.total}
        </span>
      </div>
      <div className="c-f hoy">
        <span>Hoy</span>
        <span className="c-b">
          <i style={{ width: pct(c.hoy) }} />
        </span>
        <span className="c-n">
          {c.hoy} de {c.total}
        </span>
      </div>
      <div className={`c-msg ${c.dif > 0 ? 'mejoro' : ''}`}>{c.msg}</div>
    </div>
  )
}

/**
 * Sus últimas rondas del último aprendizaje que jugó, con la línea de la meta.
 * Las barras son de resueltas SOLO, que es lo que cuenta para subir.
 */
function GraficoRondas({ a, rondas }) {
  const total = Math.max(...rondas.map((r) => r.solo + (r.ayuda ?? 0) + (r.no ?? 0)), 1)
  const meta = umbral(total)
  const primera = rondas[0].solo
  const ultima = rondas.at(-1).solo
  return (
    <div className="grafico">
      <div className="eti-s">Sus últimas rondas · {a.texto}</div>
      <div
        className="g-barras"
        role="img"
        aria-label={`Resueltas solo: ${rondas.map((r) => r.solo).join(', ')}. Meta: ${meta}.`}
      >
        <span className="g-meta" style={{ bottom: `${(meta / total) * 100}%` }}>
          <em>meta {meta}</em>
        </span>
        {rondas.map((r, k) => (
          <div key={k}>
            <i style={{ height: `${Math.max(4, (r.solo / total) * 100)}%` }}>
              <small>{r.solo}</small>
            </i>
          </div>
        ))}
      </div>
      <div className="g-eje">
        {rondas.map((r, k) => (
          <span key={k}>{fechaCorta(r.fecha)}</span>
        ))}
      </div>
      {ultima > primera ? (
        <p className="mini">
          Empezó resolviendo {primera} solo y la última vez resolvió {ultima}.
        </p>
      ) : null}
    </div>
  )
}

// ── Qué sigue: al terminar, el siguiente paso a un toque ─────────────────────
/**
 * Si subió de escalón, el primer botón lo lleva directo al nivel nuevo; si no,
 * al siguiente aprendizaje del camino (en el orden del Anexo 1). Nada está
 * bloqueado, así que el siguiente se ofrece aunque éste no esté superado.
 */
function SiguientePaso({
  a,
  lista,
  pr,
  nivelAntes,
  ganadas,
  total,
  onNivel,
  onAprendizaje,
  onCamino,
  alPatio = false,
  alCartilla = false,
  children,
}) {
  const subio =
    nivelAntes != null && pr.nivel !== 'OK' && ORDEN.indexOf(pr.nivel) > ORDEN.indexOf(nivelAntes)
  const i = lista.findIndex((x) => x.id === a.id)
  const sig = i >= 0 ? lista[i + 1] : null
  return (
    <div className="que-sigue">
      {ganadas?.ganadas ? <MonedasGanadas m={ganadas} total={total} /> : null}
      <div className="eti">¿Qué sigue?</div>
      {subio ? (
        <button type="button" className="jugar" onClick={() => onNivel(a)}>
          {a.modo === 'juego' ? 'Jugar el siguiente nivel' : 'Actividad del siguiente nivel'}{' '}
          {icono(pr.nivel)} ›
        </button>
      ) : null}
      {sig ? (
        <button
          type="button"
          className={subio ? 'sec sig-apr' : 'jugar sig-apr'}
          onClick={() => onAprendizaje(sig)}
        >
          <span className="sa-top">Siguiente aprendizaje ›</span>
          <span className="sa-txt">
            {insigniaDe(sig.id)} {sig.texto}
          </span>
          <span className="sa-modo">{sig.modo === 'juego' ? '🎮 Con juego' : '🏠 En casa'}</span>
        </button>
      ) : (
        <p className="ficha">
          Es el último aprendizaje de {MATERIAS[a.area]?.nombre}. 🏔️ ¡Llegaron a la cima del camino!
        </p>
      )}
      {children}
      {/* Dueño, 07-11-2026: que volver al camino y avanzar «se noten». La barra
          queda fija abajo: el niño no tiene que bajar hasta el final del informe
          para encontrarlos, y cada botón dice adónde lleva. */}
      <nav className="paso-fijo" aria-label="Volver o avanzar">
        <button type="button" className="pf-camino" onClick={() => onCamino(a.area, a.grado)}>
          {alCartilla ? (
            <>
              <span aria-hidden="true">📚</span> <span>A la cartilla</span>
            </>
          ) : alPatio ? (
            <>
              <span aria-hidden="true">🎠</span> <span>Al patio</span>
            </>
          ) : (
            <>
              <Ic n={ICONO.mapa} /> <span>Al camino</span>
            </>
          )}
        </button>
        {subio ? (
          <button type="button" className="pf-sig" onClick={() => onNivel(a)}>
            Siguiente nivel {icono(pr.nivel)} <b aria-hidden="true">›</b>
          </button>
        ) : sig ? (
          <button type="button" className="pf-sig" onClick={() => onAprendizaje(sig)}>
            Siguiente paso <b aria-hidden="true">›</b>
          </button>
        ) : null}
      </nav>
    </div>
  )
}

// ── Monedas, álbum y mini retos (dueño, 19-10-2026) ───────────────────────────
function Bolsa({ hijo, total, onAlbum }) {
  const al = albumDe(total)
  return (
    <div className="monedero">
      <div className="b-fila">
        <span className="b-eti">Chispas de {hijo.apodo}</span>
        {onAlbum ? (
          <button type="button" className="b-album" onClick={onAlbum}>
            <Ic n={ICONO.medalla} /> Álbum · {al.ganadas} de {ALBUM.length}
          </button>
        ) : null}
      </div>
      <div className="b-fila">
        <span className="b-total">
          <Ic n={ICONO.moneda} /> {total}
        </span>
        <small>
          {al.completo
            ? '¡Álbum completo! 🎉'
            : `${al.faltan === 1 ? 'Falta 1' : `Faltan ${al.faltan}`} para la próxima figurita`}
        </small>
      </div>
      <div className="b-barra" aria-hidden="true">
        <i style={{ width: `${al.avance * 100}%` }} />
      </div>
    </div>
  )
}

/**
 * La barra de «Hoy»: los primeros 10 minutos como siempre. En la temporada navideña
 * (dueño, 18-11-2026), si el niño quiere seguir, un tiempo extra hasta 30 minutos con
 * monedas para la aldea. Se usa también en Secundaria.
 */
export function BarraTiempo({ min, base = 10, casa = 'la actividad en casa' }) {
  const tope = minutosConMonedas()
  const extra = min >= base && tope > base
  return (
    <div className={`tiempo${extra ? ' tiempo-extra' : ''}`}>
      <span>{extra ? '🎄' : 'Hoy'}</span>
      <div className="barra">
        <i style={{ width: `${Math.min(1, min / (extra ? tope : base)) * 100}%` }} />
      </div>
      <span>
        {!extra
          ? min >= base
            ? `¡${base} min! Ahora, ${casa}`
            : `${Math.floor(min)} de ${base} min`
          : min >= tope
            ? `¡${tope} min! Mañana gana más chispas`
            : `Tiempo extra navideño: ${Math.floor(min)} de ${tope} min con chispas`}
      </span>
    </div>
  )
}

/** Lo que dio cada moneda de la ronda o de la actividad. */
function MonedasGanadas({ m, total }) {
  if (!m) return null
  if (m.sinMonedas)
    return (
      <div className="ganadas-mon">
        <p className="mini">
          Hoy ya jugó sus {minutosConMonedas()} minutos con chispas. La ronda cuenta igual para su
          escalera; mañana gana más. 🌙
        </p>
      </div>
    )
  if (!m.ganadas) return null
  const al = albumDe(total)
  return (
    <div className="ganadas-mon">
      <div className="gm-num">+{m.ganadas} ✨</div>
      <div className="gm-det">
        {m.detalle.map(([t, n]) => (
          <div key={t}>
            <span>{t}</span>
            <b>+{n}</b>
          </div>
        ))}
      </div>
      <div className="b-fila">
        <span className="b-total chico">✨ {total}</span>
        <small>{al.completo ? '¡Álbum completo!' : `Faltan ${al.faltan} para la figurita`}</small>
      </div>
      <div className="b-barra" aria-hidden="true">
        <i style={{ width: `${al.avance * 100}%` }} />
      </div>
    </div>
  )
}

/**
 * Un mini reto de 2 minutos sin materiales, con mamá o papá. Sale de sorpresa
 * a mitad de una ronda o desde el camino; siempre se puede saltar.
 */
function MiniReto({ reto, sorpresa, conMonedas, onListo, onOtro }) {
  const [verRespuesta, setVerRespuesta] = useState(false)
  const chico = useChico()
  useKusiDice(`${reto.titulo}. ${reto.texto}`)
  return (
    <div className="velo-reto" role="dialog" aria-modal="true" aria-label={reto.titulo}>
      <div className={`reto-caja ${chico ? 'chiquito' : ''}`}>
        <div className="r-ic" aria-hidden="true">
          <Ic n={ICONO.rayo} className="grande" />
        </div>
        <span className="r-eti">{sorpresa ? 'Mini reto sorpresa' : 'Mini reto'}</span>
        <h2>{reto.titulo}</h2>
        <p className="r-txt">{reto.texto}</p>
        <button
          type="button"
          className="oir"
          onClick={() => hablar(`${reto.titulo}. ${reto.texto}`)}
        >
          <Ic n={ICONO.sonido} /> Escuchar
        </button>
        <div className="r-chips">
          <span>⏱ 2 minutos</span>
          <span>Sin materiales</span>
          <span>Con mamá o papá</span>
        </div>
        {reto.ayuda ? <p className="r-ayuda">👀 {reto.ayuda}</p> : null}
        {reto.respuesta ? (
          verRespuesta ? (
            <p className="r-resp">Respuesta: {reto.respuesta}</p>
          ) : (
            <button type="button" className="enlace" onClick={() => setVerRespuesta(true)}>
              Ver la respuesta (para mamá o papá)
            </button>
          )
        ) : null}
        <button type="button" className="jugar" onClick={() => onListo(true)}>
          ¡Lo hicimos!{conMonedas ? ` +${MONEDAS.miniReto} ✨` : ''}
        </button>
        {onOtro ? (
          <button type="button" className="sec" onClick={onOtro}>
            🔀 Otro reto
          </button>
        ) : null}
        <button type="button" className="sec" onClick={() => onListo(false)}>
          {sorpresa ? 'Ahora no, seguir jugando' : 'Ahora no'}
        </button>
        {!conMonedas ? (
          <p className="mini">Hoy ya ganó las chispas de los mini retos; igual vale jugarlo.</p>
        ) : null}
      </div>
    </div>
  )
}

// 6.° no tiene «grado siguiente» en Primaria: su reto es 1.° de Secundaria
// (dueño, 18-11-2026). Se abre igual que los otros, con 100 monedas, pero
// sumando las de Matemática y Lenguaje: allá las materias son capacidades
// (Lectura, Lógico…) y no una por una.
function RetoSecundaria({ aprendizajes, prog, onAbrir }) {
  const r = retoDelGrado(aprendizajes, prog)
  if (r.abierto)
    return (
      <button type="button" className="reto-grado abierto reto-sec" onClick={onAbrir}>
        <Ic n={ICONO.cohete} /> <b>Reto: 1.° de Secundaria</b>
        <small>Lectura, razonamiento lógico y más, como en el colegio el próximo año.</small>
      </button>
    )
  return (
    <div className="reto-grado reto-sec">
      <span aria-hidden="true">🔒</span>
      <span>
        <b>1.° de Secundaria</b>
        <small>
          Se abre con {MONEDAS_PARA_RETO} chispas de 6.°. Te faltan {r.faltan}.
        </small>
        <i className="reto-barra">
          <i style={{ width: `${Math.min(100, (r.monedas * 100) / MONEDAS_PARA_RETO)}%` }} />
        </i>
      </span>
    </div>
  )
}

// Al superar todo el recorrido (dueño, 10-11-2026): la primera vez, una caja
// de regalo que el niño abre y de la que sale la guía en PDF; después sólo
// queda el sello «¡Lo lograron todo!». Que ya se abrió se guarda en el
// celular: si se borra, lo peor es ver la caja otra vez.
const claveRegalo = (hijo, area) => `familia-regalo-${hijo.id ?? hijo.apodo}-${area}-${hijo.grado}`

function RegaloFin({ hijo, area, reto, sigueReto, sigueSec, diploma, onGuia }) {
  const clave = claveRegalo(hijo, area)
  const [visto, setVisto] = useState(() => {
    try {
      return localStorage.getItem(clave) === '1'
    } catch {
      return false
    }
  })
  const [abierto, setAbierto] = useState(false)
  const [estado, setEstado] = useState('')
  const materia = MATERIAS[area]?.nombre ?? ''

  const bajar = async () => {
    setEstado('Armando el PDF…')
    try {
      await bajarGuiaPrimaria(hijo)
      setEstado('¡Listo! Revisa tus descargas.')
    } catch (err) {
      setEstado(traducirError(err))
    }
  }
  // 6.°: además de la guía, el diploma «¡Terminé la Primaria!» (18-11-2026).
  const bajarDiploma = async () => {
    setEstado('Armando el diploma…')
    try {
      const [{ diplomaPrimariaPdf, nombreArchivoDiploma, cargarFondoDiploma }, { descargarPdf }] =
        await Promise.all([
          import('../../lib/diplomaFamiliaPdf.js'),
          import('../../lib/descargarArchivo.js'),
        ])
      const fondo = await cargarFondoDiploma()
      descargarPdf(
        diplomaPrimariaPdf({ apodo: hijo.apodo, ...diploma, fondo }),
        nombreArchivoDiploma(hijo.apodo),
      )
      setEstado('¡Listo! Revisa tus descargas.')
    } catch (err) {
      setEstado(traducirError(err))
    }
  }
  const botonDiploma = diploma ? (
    <button
      type="button"
      className="rf-diploma"
      onClick={bajarDiploma}
      disabled={estado === 'Armando el diploma…'}
    >
      🎓 Descargar el diploma «¡Terminé la Primaria!»
    </button>
  ) : null
  const cerrar = () => {
    try {
      localStorage.setItem(clave, '1')
    } catch {
      // Sin almacenamiento la caja vuelve a salir; no es grave.
    }
    setVisto(true)
  }

  const sello = (
    <div className="sello-fin">
      <img className="ic3d sf-ic" src={img3d(ICONO.trofeo)} alt="" loading="lazy" />
      <div>
        <strong>¡Lo lograron todo en {materia}!</strong>
        <small>
          {reto
            ? `Superaron el reto de ${hijo.grado}.°, un grado más arriba.`
            : `Todos los aprendizajes de ${hijo.grado}.°, superados uno por uno.`}
          {sigueReto
            ? ` Pueden seguir con el reto de ${Number(hijo.grado) + 1}.° en Materias.`
            : ''}
          {sigueSec ? ' Pueden seguir con el reto de 1.° de Secundaria en Materias.' : ''}
        </small>
        <button
          type="button"
          className="sf-link"
          onClick={bajar}
          disabled={estado === 'Armando el PDF…'}
        >
          ⬇ Bajar la guía otra vez
        </button>
        <button type="button" className="sf-link" onClick={onGuia}>
          Ver la guía en la app
        </button>
        {botonDiploma}
        {estado ? <span className="sf-estado">{estado}</span> : null}
      </div>
    </div>
  )

  if (visto) return sello
  return (
    <>
      {sello}
      <div className="fiesta" role="dialog" aria-modal="true" aria-label="¡Un regalo!">
        {abierto ? (
          <div className="confeti" aria-hidden="true">
            {Array.from({ length: 32 }, (_, i) => (
              <i
                key={i}
                style={{
                  left: `${(i * 37) % 100}%`,
                  animationDelay: `${(i % 8) * 0.1}s`,
                  background: COLORES_CONFETI[i % 5],
                }}
              />
            ))}
          </div>
        ) : null}
        <div className={`f-caja super regalo-fin ${abierto ? 'abierto' : ''}`}>
          {abierto ? (
            <>
              <img className="ic3d rf-trofeo" src={img3d(ICONO.trofeo)} alt="" />
              <h2>¡Lo lograron todo!</h2>
              <p>
                {hijo.apodo} superó los aprendizajes de {materia} de {hijo.grado}.°. De regalo, la
                guía para seguir en casa:
              </p>
              <div className="rf-pdf">
                <span className="rf-hoja" aria-hidden="true">
                  PDF
                </span>
                <span>
                  <b>Guía para seguir en casa</b>
                  <small>{hijo.grado}.° de Primaria · para imprimir</small>
                </span>
              </div>
              <button
                type="button"
                className="jugar"
                onClick={bajar}
                disabled={estado === 'Armando el PDF…'}
              >
                ⬇ Descargar mi regalo
              </button>
              {botonDiploma}
              {estado ? <p className="g-estado">{estado}</p> : null}
              <button type="button" className="sec" onClick={cerrar}>
                Listo
              </button>
            </>
          ) : (
            <>
              <h2>¡Un regalo para {hijo.apodo}!</h2>
              <p>Superaron todo el camino de {materia}. Toca la caja para abrirla.</p>
              <button
                type="button"
                className="rf-caja"
                onClick={() => setAbierto(true)}
                aria-label="Abrir el regalo"
              >
                <img className="ic3d" src={img3d(ICONO.regalo)} alt="" />
              </button>
            </>
          )}
        </div>
      </div>
    </>
  )
}

function FiestaFigurita({ figurita, aldea = null, onCerrar, onAldea }) {
  const mascota = useMascota()
  const chico = useChico()
  useKusiDice(`¡Figurita nueva! ${figurita.n}. ${figurita.d}`)
  return (
    <div className="fiesta" role="dialog" aria-modal="true" aria-label="¡Figurita nueva!">
      <div className="confeti" aria-hidden="true">
        {Array.from({ length: 28 }, (_, i) => (
          <i
            key={i}
            style={{
              left: `${(i * 37) % 100}%`,
              animationDelay: `${(i % 7) * 0.12}s`,
              background: COLORES_CONFETI[i % 5],
            }}
          />
        ))}
      </div>
      <div className={`f-caja super ${chico ? 'chiquito' : ''}`}>
        <div className="f-emoji f-rayos">
          <Figurita f={figurita} className="grande" />
        </div>
        <h2>¡Figurita nueva!</h2>
        <p className="f-ins">{figurita.n}</p>
        <p>{figurita.d}</p>
        <button type="button" className="jugar" onClick={onCerrar}>
          ¡A mi álbum!
        </button>
        {aldea ? <AvisoAldea fig={aldea} onVer={onAldea} /> : null}
        {mascota.figurita !== figurita.n ? (
          <button
            type="button"
            className="enlace f-mascota"
            onClick={() => {
              mascota.elegir(figurita.n === 'Llama' ? null : figurita.n)
              onCerrar()
            }}
          >
            Elegirla de mascota en los juegos
          </button>
        ) : null}
      </div>
    </div>
  )
}

function Album({ hijo, total, onVolver }) {
  const mascota = useMascota()
  const al = albumDe(total)
  const [abierta, setAbierta] = useState(null)
  const chico = useChico()
  useKusiDice(chico ? `Tu álbum. Tienes ${al.ganadas} figuritas. Toca una para oír su dato.` : '')
  return (
    <section className={`album ${chico ? 'chiquito' : ''}`}>
      <button type="button" className="salir" onClick={onVolver}>
        ‹ Volver
      </button>
      <h2>
        <Ic n={ICONO.medalla} /> Álbum de {hijo.apodo}
      </h2>
      <p className="mini">
        Animales de Bolivia · {al.ganadas} de {ALBUM.length}. Una figurita cada 20 chispas. Toquen
        una para leer su dato juntos y, si quieren, elegirla de mascota: los acompaña en los juegos
        en lugar de Kusi.
      </p>
      <Bolsa hijo={hijo} total={total} />
      <div className="a-grid">
        {ALBUM.map((f, i) => {
          const tiene = i < al.ganadas
          return (
            <button
              key={f.n}
              type="button"
              className={`a-fig ${tiene ? '' : 'falta'} ${i === al.ganadas ? 'prox' : ''}`}
              disabled={!tiene}
              aria-label={tiene ? f.n : `Figurita ${i + 1}: todavía no`}
              onClick={() => {
                setAbierta(f)
                if (chico) hablar(`${f.n}. ${f.d}`)
              }}
            >
              <Figurita f={f} />
              <small>{tiene ? f.n : i === al.ganadas ? `✨ ${(i + 1) * 20}` : '?'}</small>
              {tiene && (mascota.figurita ?? 'Llama') === f.n ? (
                <span className="a-mascota">Mascota</span>
              ) : null}
            </button>
          )
        })}
      </div>
      {abierta ? (
        <div className="a-dato">
          <strong>
            {abierta.e} {abierta.n}
          </strong>
          <p>{abierta.d}</p>
          <div className="a-botones">
            <button
              type="button"
              className="oir"
              onClick={() => hablar(`${abierta.n}. ${abierta.d}`)}
            >
              <Ic n={ICONO.sonido} /> Escuchar
            </button>
            {(mascota.figurita ?? 'Llama') === abierta.n ? (
              <span className="a-es-mascota">✓ Es tu mascota</span>
            ) : (
              <button
                type="button"
                className="jugar a-elegir"
                onClick={() => mascota.elegir(abierta.n === 'Llama' ? null : abierta.n)}
              >
                Elegir de mascota
              </button>
            )}
          </div>
        </div>
      ) : null}
      <p className="ficha">
        Las chispas nunca se pierden y no se comparan con otros niños. Son para motivar: no cambian
        la escalera ni la nota de la escuela.
      </p>
    </section>
  )
}

// ── Festejo: cada avance se nota ───────────────────────────────────────────────
const COLORES_CONFETI = ['#f2b53a', '#2f7d55', '#48a174', '#e0892b', '#7cc4f2']
function Fiesta({ tipo, a, pr, msg, onCerrar }) {
  const mascota = useMascota()
  const grande =
    tipo === 'super' ? (
      <Ic n={ICONO.trofeo} className="grande" />
    ) : tipo === 'sube' ? (
      <IcEscalon nivel={pr.nivel} className="grande" />
    ) : tipo === 'dia1' ? (
      <IcEscalon nivel="L" className="grande" />
    ) : tipo === 'repaso' ? (
      '🔁'
    ) : (
      <Ic n={ICONO.corazon} className="grande" />
    )
  const titulo =
    tipo === 'super'
      ? '¡Nueva insignia!'
      : tipo === 'sube'
        ? '¡Subiste de nivel!'
        : tipo === 'dia1'
          ? '¡Muy bien hoy!'
          : tipo === 'repaso'
            ? '¡No se te olvidó!'
            : 'A reforzar un poquito'
  const conConfeti = ['sube', 'super', 'repaso', 'dia1'].includes(tipo)
  const chico = useChico()
  useKusiDice(`${titulo} ${paraOir(msg ?? '')}`)
  return (
    <div className="fiesta" role="dialog" aria-modal="true" aria-label={titulo}>
      {conConfeti ? (
        <div className="confeti" aria-hidden="true">
          {Array.from({ length: 28 }, (_, i) => (
            <i
              key={i}
              style={{
                left: `${(i * 37) % 100}%`,
                animationDelay: `${(i % 7) * 0.12}s`,
                background: COLORES_CONFETI[i % 5],
              }}
            />
          ))}
        </div>
      ) : null}
      <div className={`f-caja ${tipo} ${chico ? 'chiquito' : ''}`}>
        <div className={`f-emoji ${conConfeti ? 'f-rayos' : ''}`}>
          {grande}
          {conConfeti ? (
            <img className="kusi3d bien f-kusi" src={img3d(mascota.img)} alt="" />
          ) : null}
        </div>
        <h2>{titulo}</h2>
        {tipo === 'super' ? <p className="f-ins">{a.texto}</p> : null}
        {tipo === 'sube' || tipo === 'super' ? (
          <Subida nivel={pr.nivel} />
        ) : (
          <Escalera nivel={pr.nivel} compacta />
        )}
        <p>{msg}</p>
        <button type="button" className="jugar" onClick={onCerrar}>
          ¡Seguir!
        </button>
      </div>
    </div>
  )
}

// ── El juego ───────────────────────────────────────────────────────────────────
const ETIQUETA_AYUDA = {
  reparte: [ICONO.caramelo, 'Resolver con caramelos'],
  maple: [ICONO.maple, 'Resolver con el maple'],
  saltos: ['rana', 'Resolver con saltos'],
  tabla: [ICONO.numeros, 'Ver la tabla'],
  porcentaje: [ICONO.numeros, 'Resolver con la cuadrícula de 100'],
}
const CON_QUE = {
  reparte: 'los caramelos',
  maple: 'el maple',
  saltos: 'los saltos',
  tabla: 'la tabla',
  porcentaje: 'la cuadrícula de 100',
}
const MARCA = { solo: 'ok', ayuda: 'ayu', no: 'mal' }
const esFraccion = (o) => typeof o === 'string' && /^\d+\/\d+$/.test(o)

function hablar(texto) {
  try {
    if (!('speechSynthesis' in window) || !texto) return
    window.speechSynthesis.cancel()
    const u = new SpeechSynthesisUtterance(String(texto).replace(/<[^>]+>/g, ' '))
    u.lang = 'es-ES'
    u.rate = 0.9
    window.speechSynthesis.speak(u)
  } catch {
    // Sin voz en este celular: el texto sigue en pantalla.
  }
}

/**
 * Lee un texto y avisa qué palabra suena, para prenderle la luz. Usa los
 * avisos de la voz (onboundary); si el celular no los da, va al paso de la
 * voz, más o menos. Al terminar avisa con -1.
 */
function hablarConLuz(texto, onPalabra) {
  let reloj = null
  try {
    if (!('speechSynthesis' in window) || !texto) return onPalabra(-1)
    window.speechSynthesis.cancel()
    const inicios = iniciosDePalabras(texto)
    const palabras = String(texto).split(/\s+/).filter(Boolean)
    const u = new SpeechSynthesisUtterance(String(texto))
    u.lang = 'es-ES'
    u.rate = 0.9
    let conAvisos = false
    u.onboundary = (ev) => {
      if (ev.name && ev.name !== 'word') return
      conAvisos = true
      clearTimeout(reloj)
      let k = 0
      while (k + 1 < inicios.length && inicios[k + 1] <= ev.charIndex) k += 1
      onPalabra(k)
    }
    u.onstart = () => {
      let k = 0
      const paso = () => {
        if (conAvisos || k >= palabras.length) return
        onPalabra(k)
        reloj = setTimeout(paso, 150 + 62 * palabras[k].length)
        k += 1
      }
      reloj = setTimeout(() => !conAvisos && paso(), 500)
    }
    u.onend = u.onerror = () => {
      clearTimeout(reloj)
      onPalabra(-1)
    }
    window.speechSynthesis.speak(u)
  } catch {
    clearTimeout(reloj)
    onPalabra(-1)
  }
}

/**
 * Lee varias cosas una tras otra (las respuestas en el modo chiquito) y avisa
 * cuál está sonando, para marcarla en pantalla. Al terminar avisa con -1.
 */
function hablarLista(textos, onCada) {
  try {
    if (!('speechSynthesis' in window) || !textos.length) return onCada(-1)
    window.speechSynthesis.cancel()
    textos.forEach((t, k) => {
      const u = new SpeechSynthesisUtterance(String(t))
      u.lang = 'es-ES'
      u.rate = 0.85
      u.onstart = () => onCada(k)
      if (k === textos.length - 1) u.onend = u.onerror = () => onCada(-1)
      window.speechSynthesis.speak(u)
    })
  } catch {
    onCada(-1)
  }
}

/** ¿Ya terminó de resolverlo con la herramienta? Recién ahí ve las respuestas. */
function listo(e) {
  if (e.ayudaTipo === 'reparte') return e.resto === 0 && e.platos.every((x) => x === e.platos[0])
  if (e.ayudaTipo === 'maple') return e.filas === e.f
  if (e.ayudaTipo === 'saltos') return e.modo === 'div' ? e.pos === e.p : e.n === e.b
  if (e.ayudaTipo === 'porcentaje') return porcentajeListo(e)
  return true
}

// ── Ronda a medias (07-11-2026) ──────────────────────────────────────────────
const hoyLocal = () => new Date().toLocaleDateString('sv')

function leerRonda(clave, { nivel, variante, prueba }) {
  try {
    const g = JSON.parse(localStorage.getItem(clave) || 'null')
    if (!g || g.fecha !== hoyLocal()) return null
    if (
      g.nivel !== nivel ||
      (g.variante ?? null) !== (variante ?? null) ||
      (g.prueba || false) !== (prueba || false)
    )
      return null
    const j = g.j
    if (!j || !Array.isArray(j.ronda) || j.i <= 0 || j.i >= j.ronda.length || j.fin) return null
    return { ...j, marca: null, pista: '' }
  } catch {
    return null
  }
}
function guardarRonda(clave, { nivel, variante, prueba, j }) {
  try {
    localStorage.setItem(
      clave,
      JSON.stringify({
        fecha: hoyLocal(),
        nivel,
        variante: variante ?? null,
        prueba: prueba || false,
        j,
      }),
    )
  } catch {
    /* sin almacenamiento: empezará de nuevo */
  }
}
function borrarRonda(clave) {
  try {
    localStorage.removeItem(clave)
  } catch {
    /* sin almacenamiento */
  }
}

/**
 * Lo que aprende de un error (dueño, 07-11-2026): qué eligió, cuál era y por
 * qué, en la prueba de inicio, en los juegos y en el repaso. Se queda en
 * pantalla hasta que toca «Entendí»: así el error enseña en vez de pasar.
 */
export function Explica({ elegida, correcta, porque, ordenar, ultima, onSeguir }) {
  const ver = (v) => (ordenar ? String(v).split(SEP).join(' → ') : String(v))
  const chico = useChico()
  const dicho = `Elegiste ${opcionParaOir(ver(elegida))}. Lo correcto es ${opcionParaOir(ver(correcta))}.${porque ? ' ' + paraOir(porque) : ''}`
  useKusiDice(dicho)
  return (
    <div className={`explica ${chico ? 'chiquito' : ''}`} role="status">
      <div className="ex-fila mal">
        <span aria-hidden="true">✗</span> Elegiste: <b>{ver(elegida)}</b>
      </div>
      <div className="ex-fila bien">
        <span aria-hidden="true">✓</span> Lo correcto es: <b>{ver(correcta)}</b>
      </div>
      {porque ? (
        <p className="ex-porque">
          <b>¿Por qué?</b> {porque}
        </p>
      ) : null}
      <BotonOir texto={dicho} />
      <button type="button" className="jugar ex-seguir" onClick={onSeguir}>
        {ultima ? 'Entendí, ver cómo me fue ›' : 'Entendí, sigamos ›'}
      </button>
    </div>
  )
}

function Juego({
  desdeCartilla = false,
  tema = null,
  a,
  pr,
  reto,
  prueba = false,
  variante = null,
  hijo,
  onSalir,
  onSaltarPrueba,
  onTerminar,
}) {
  const repaso = pr.nivel === 'OK'
  const nivel = repaso ? 'L' : pr.nivel
  const chico = esChiquito(hijo.grado)
  // Seguir donde quedó (dueño, 07-11-2026, idea de Oppia): si una llamada o la
  // batería cortan la ronda, al volver el mismo día sigue en la misma pregunta
  // en vez de empezar de cero. La carrera de 60 s no se guarda: el reloj manda.
  const claveRonda = `familia-ronda:${hijo.id}:${a.id}`
  const [retomada] = useState(() =>
    reto ? null : leerRonda(claveRonda, { nivel, variante, prueba }),
  )
  const [j, setJ] = useState(() => {
    if (retomada) return retomada
    // Modo chiquito (1.° y 2.° de Primaria, 24-11-2026): 3 opciones, no 4.
    const ronda = (prueba ? armarPrueba(a.id) : armarRonda(a.id, nivel, reto, variante)).map(
      (y) => {
        return chico ? adaptarPregunta(recortarOpciones(y), nivel) : y
      },
    )
    return {
      ronda,
      i: 0,
      intentos: 0,
      res: [],
      errores: [],
      fallos: [],
      vioTexto: false,
      carrera: ronda[0]?.tipo === 'carrera',
      restante: 60,
      pista: '',
      marca: null,
      fin: false,
    }
  })
  const e = j.ronda[j.i]
  const terminado = useRef(false)
  useEffect(() => {
    if (reto || j.carrera) return
    if (j.fin || terminado.current) return borrarRonda(claveRonda)
    // Se guarda entre pregunta y pregunta, nunca con una respuesta a medio marcar.
    if (!j.marca && (j.i > 0 || j.res.length))
      guardarRonda(claveRonda, { nivel, variante, prueba, j })
  }, [j, reto, nivel, variante, prueba, claveRonda])
  const [sonido, setSonido] = useState(() => {
    try {
      return localStorage.getItem('familia-sonido') !== 'no'
    } catch {
      return true
    }
  })
  useEffect(() => {
    try {
      localStorage.setItem('familia-sonido', sonido ? 'si' : 'no')
    } catch {
      /* sin almacenamiento */
    }
  }, [sonido])
  useEffect(() => {
    if (j.marca && sonido) tocarSonido(j.marca.ok)
  }, [j.marca, sonido])
  // Modo chiquito: Kusi lee la pregunta sola al aparecer y festeja con voz.
  // Respeta el botón de sonido: apagado, no habla nada.
  const [leyendo, setLeyendo] = useState(-1)
  // La palabra que suena, de esta pregunta: al cambiar de pregunta se apaga sola.
  const [luzLectura, setLuzLectura] = useState({ i: -1, k: -1 })
  const luzTexto = luzLectura.i === j.i ? luzLectura.k : -1
  const setLuzTexto = (k) => setLuzLectura({ i: j.i, k })
  const ejercicio = j.ronda[j.i]
  useEffect(() => {
    if (!chico || !sonido || j.carrera || j.fin || !ejercicio) return
    const t = setTimeout(() => hablar(textoAlAparecer(ejercicio)), 350)
    return () => clearTimeout(t)
    // Sólo al cambiar de pregunta: no se repite al tocar la herramienta.
    // eslint-disable-next-line react-hooks/exhaustive-deps
  }, [j.i, chico, sonido])
  useEffect(() => {
    if (!chico || !sonido || !j.marca || j.carrera || !ejercicio) return
    const racha = Number(/¡(\d+) seguidas/.exec(j.marca.texto ?? '')?.[1] ?? 1)
    const dicho = j.marca.ok
      ? j.marca.esperar
        ? 'Mira cómo se hace.'
        : festejo(hijo.apodo, racha)
      : `Era ${opcionParaOir(ejercicio.correcta)}.`
    const t = setTimeout(() => hablar(dicho), 450)
    return () => clearTimeout(t)
    // eslint-disable-next-line react-hooks/exhaustive-deps
  }, [j.marca, chico, sonido])
  // «Globos» y «¿Verdad o mentira?» se quitaron (dueño, 24-11-2026: «los globos
  // están por demás y verdad o mentira no son de mucho apoyo»): se elige siempre.
  // Mini reto sorpresa: más o menos 1 de cada 3 rondas, a mitad de la ronda.
  const [sorpresa] = useState(() => (!reto && !prueba && tocaMiniReto() ? retoAlAzar(a.id) : null))
  const [sorpresaLista, setSorpresaLista] = useState(false)
  const retoHecho = useRef(false)

  const terminar = useCallback(
    (estado) => {
      if (terminado.current) return
      terminado.current = true
      if (reto)
        return onTerminar({ reto: true, bien: estado.res.filter((r) => r === 'solo').length })
      if (prueba)
        return onTerminar({
          prueba,
          niveles: estado.ronda.map((x) => x.nivelPrueba),
          res: estado.ronda.map((_, k) => estado.res[k] ?? 'no'),
        })
      onTerminar({
        res: estado.carrera ? estado.res : estado.ronda.map((_, k) => estado.res[k] ?? 'no'),
        errores: estado.errores,
        fallos: estado.fallos,
        miniReto: retoHecho.current,
      })
    },
    [reto, prueba, onTerminar],
  )

  // Minutos del día y reloj de la carrera.
  useEffect(() => {
    const t = setInterval(() => {
      sumarSegundos(hijo.id, 1)
      setJ((x) => (x.carrera && !x.fin ? { ...x, restante: x.restante - 1 } : x))
    }, 1000)
    return () => clearInterval(t)
  }, [hijo.id])
  useEffect(() => {
    if (j.carrera && j.restante <= 0 && !j.fin) Promise.resolve().then(() => terminar(j))
  }, [j, terminar])

  // Tras responder, pasa a la siguiente sola: no se traba al niño.
  const avanzar = useCallback(
    () =>
      setJ((x) => {
        const sig = {
          ...x,
          i: x.i + 1,
          intentos: 0,
          pista: '',
          marca: null,
          vioTexto: false,
          oyoTexto: false,
        }
        if (sig.i >= x.ronda.length) {
          Promise.resolve().then(() => terminar(sig))
          return { ...sig, i: x.i, fin: true }
        }
        return sig
      }),
    [terminar],
  )
  useEffect(() => {
    if (!j.marca) return
    // Dueño, 07-11-2026: cuando se equivoca, que aprenda por qué y cuál es lo
    // correcto. Antes la explicación pasaba sola en 2,6 s y no alcanzaba a
    // leerla; ahora espera a que toque «Entendí». Sólo la carrera sigue sola.
    if ((!j.marca.ok || j.marca.esperar) && !j.carrera) return
    const t = setTimeout(avanzar, j.carrera ? (j.marca.ok ? 450 : 1600) : 1000)
    return () => clearTimeout(t)
  }, [j.marca, j.carrera, avanzar])

  const cambiar = (patch) =>
    setJ((x) => ({ ...x, ronda: x.ronda.map((y, k) => (k === x.i ? { ...y, ...patch } : y)) }))

  if (!e) return null
  const conMesa = e.ayudaTipo && e.abierta
  const ocultas = conMesa && !listo(e)
  // Una respuesta larga («Perpendiculares») no entra en un botón grande y
  // empujaba la pantalla de costado en el celular (18-11-2026): va en lista.
  const largas =
    e.tipo === 'lectura' ||
    e.tipo === 'oral' ||
    e.largas ||
    (!e.imagenes && (e.ops ?? []).some((o) => String(o).length > 12))
  // Una palabra de 10 letras («Rectángulo», «centímetros») con la letra
  // grande de los botones empujaba la pantalla de costado (25-11-2026): la
  // letra baja según el largo de la respuesta más larga.
  const largoMax = Math.max(
    0,
    ...(e.ops ?? []).filter((o) => !esFraccion(o)).map((o) => String(o).length),
  )
  const tamOps =
    largas || e.imagenes ? '' : largoMax > 9 ? 'anchas' : largoMax > 5 ? 'medianas' : ''
  const textoPregunta = String(e.pregunta ?? '').replace(/<[^>]+>/g, '')
  // El cuaderno de cuentas sólo donde hay algo que calcular: dos números o
  // más en el enunciado. En «¿Cómo se llama esta figura?» o «¿Cuál es el
  // cinco?» estaba de más.
  const hayCuenta = sirveCuaderno(textoPregunta)
  const ordenar = e.tipo === 'ordena'
  // En columna (dueño, 15-11-2026): donde la cuenta lleva o presta, el niño la
  // escribe en vez de elegir. Las pruebas y la carrera siguen eligiendo.
  const cuenta = !reto && !prueba && !j.carrera && !e.sinColumna ? cuentaDe(e) : null
  // La escena que se toca y la caja de herramientas (dueño, 24-11-2026: «la
  // misma base en todos los juegos»). Sale del dibujo que ya trae el ejercicio.
  const escena = a.area === 'mat' && !j.carrera ? escenaDe(e) : null
  const opCuenta = a.area === 'mat' ? operacionDe(e, escena) : null
  const conCaja = !j.marca && !j.carrera && !prueba && !ordenar && !cuenta && !conMesa
  const decirCorto = (t) => {
    if (sonido) hablar(t)
  }
  const tipoTxt = reto
    ? 'Reto: carrera de 60 segundos'
    : prueba
      ? `${prueba === 'cierre' ? '¿Cuánto avanzaste?' : '¿Por dónde empezamos?'} · ${j.i + 1} de ${j.ronda.length}`
      : `${repaso ? 'Repaso · ' : ''}${
          juegosDe(a.id, nivel).find((x) => x.clave === variante)?.nombre ??
          nombreJuego(a.id, nivel)
        }`

  // La columna resuelta: sin errores es «solo»; si corrigió algo, «con ayuda»;
  // si miró cómo es, «no» y espera a que toque seguir.
  const terminarColumna = ({ fallos, vio }) => {
    if (j.marca || j.fin) return
    const r = vio ? 'no' : fallos || j.intentos || e.abierta || e.conHerramienta ? 'ayuda' : 'solo'
    let racha = r === 'solo' ? 1 : 0
    for (let k = j.i - 1; racha && k >= 0 && j.res[k] === 'solo'; k -= 1) racha += 1
    setJ((x) => ({
      ...x,
      ronda: x.ronda.map((z, k) => (k === x.i ? { ...z, enColumna: true } : z)),
      res: Object.assign([...x.res], { [x.i]: r }),
      marca: {
        ok: true,
        esperar: vio,
        elegida: String(e.correcta),
        texto: vio
          ? 'Mira cómo se hace y la próxima la haces tú.'
          : r === 'solo'
            ? racha >= 3
              ? `¡${racha} seguidas tú solo! 🔥`
              : '¡Lo resolviste tú, en columna!'
            : '¡Bien! Lo corregiste tú.',
      },
    }))
  }

  const responder = (o) => {
    if (j.marca || j.fin) return
    if (String(e.correcta) === String(o)) {
      const r =
        j.intentos === 0 &&
        !e.abierta &&
        !e.conHerramienta &&
        !((e.tipo === 'oral' || e.relato) && j.vioTexto) &&
        !j.oyoTexto
          ? 'solo'
          : 'ayuda'
      // Racha: las que va resolviendo solo, una tras otra (09-11-2026). No da
      // monedas ni se pierde nada al cortarla: sólo anima a seguir.
      let racha = r === 'solo' ? 1 : 0
      for (let k = j.i - 1; racha && k >= 0 && j.res[k] === 'solo'; k -= 1) racha += 1
      setJ((x) => ({
        ...x,
        res: Object.assign([...x.res], { [x.i]: r }),
        marca: {
          ok: true,
          elegida: String(o),
          texto:
            r !== 'solo'
              ? '¡Bien! Lo resolviste con ayuda.'
              : racha >= 3 && !prueba
                ? `¡${racha} seguidas tú solo! 🔥`
                : pick(['¡Muy bien!', '¡Eso es!', '¡Bien hecho!', '¡Genial!']),
        },
      }))
      return
    }
    // Si el ejercicio explica cada respuesta (porcentajes: «Bs. 160,00»), se
    // busca por el texto del botón; si no, por el número.
    const x = e.errores?.[String(o)] ? String(o) : Number(o)
    const tipoErr = clasificar(e, x)
    const porque = porqueError(e, x)
    const primera = j.intentos === 0
    const base = {
      intentos: j.intentos + 1,
      fallos: primera ? [...j.fallos, e] : j.fallos,
      errores:
        primera && tipoErr
          ? [...j.errores, { tipo: tipoErr, x, pregunta: e.pregunta, op: e.op, a: e.a, b: e.b }]
          : j.errores,
    }
    const descartadas = [...(e.descartadas ?? []), String(o)]
    if (j.carrera || prueba || j.intentos >= 1) {
      // En la carrera o al segundo error se muestra la correcta y se sigue.
      setJ((y) => ({
        ...y,
        ...base,
        ronda: y.ronda.map((z, k) => (k === y.i ? { ...z, descartadas } : z)),
        res: Object.assign([...y.res], { [y.i]: 'no' }),
        pista: '',
        marca: {
          ok: false,
          elegida: String(o),
          texto: `Era ${e.correcta}. ${porque || e.pista || ''}`,
          porque: porque || e.pista || '',
        },
      }))
      return
    }
    if (e.ayudaTipo) {
      // Primer error: la ayuda se abre sola para que no adivine.
      setJ((y) => ({
        ...y,
        ...base,
        ronda: y.ronda.map((z, k) => (k === y.i ? { ...z, descartadas, abierta: true } : z)),
        pista: `${porque} Vamos a resolverlo con ${CON_QUE[e.ayudaTipo]}.`,
      }))
      return
    }
    setJ((y) => ({
      ...y,
      ...base,
      ronda: y.ronda.map((z, k) => (k === y.i ? { ...z, descartadas } : z)),
      pista: `${porque || e.pista || ''} Intenta otra vez.`,
    }))
  }

  // Leer el texto de Lenguaje en voz alta: en 🌱 es gratis; en 🌿 y ⭐ cuenta
  // como ayuda, porque ahí se mide que lea él. Lo mismo las partes de ordenar
  // un cuento de comprensión lectora.
  // Al responder o cambiar de pregunta, la marca de «sonando» se apaga.
  const leyendoAhora = j.marca ? -1 : leyendo
  const leerEsAyuda = oirTextoEsAyuda(nivel) && /-cl-/.test(a.id)
  const oirTexto = () => {
    hablarConLuz(e.texto, setLuzTexto)
    if (oirTextoEsAyuda(nivel)) setJ((x) => ({ ...x, oyoTexto: true }))
  }
  const oirRespuestas = () => {
    const lista = ordenar ? e.items : e.ops
    if (ordenar && leerEsAyuda) setJ((x) => ({ ...x, oyoTexto: true }))
    hablarLista(lista.map(opcionParaOir), setLeyendo)
  }

  const total = j.carrera ? null : j.ronda.length
  const verSorpresa =
    sorpresa && !sorpresaLista && total && j.i === Math.floor(total / 2) && !j.marca
  return (
    <section className={`juego ${chico ? 'chiquito' : ''}`}>
      {verSorpresa ? (
        <MiniReto
          reto={sorpresa}
          sorpresa
          conMonedas
          onListo={(hecho) => {
            retoHecho.current = hecho
            setSorpresaLista(true)
          }}
        />
      ) : null}
      <div className="barra-juego">
        <button
          type="button"
          className="salir"
          onClick={() => {
            terminado.current = true
            onSalir()
          }}
        >
          {desdeCartilla ? (
            <>
              <Ic n={ICONO.libro} /> A la cartilla
            </>
          ) : (
            <>
              <Ic n={ICONO.mapa} /> Al camino
            </>
          )}
        </button>
        <div className="puntos">
          {total ? (
            Array.from({ length: total }, (_, k) => (
              <i key={k} className={`${MARCA[j.res[k]] ?? ''} ${k === j.i ? 'ahora' : ''}`} />
            ))
          ) : (
            <span className="font-bold">{j.res.filter((r) => r === 'solo').length} bien</span>
          )}
        </div>
        {j.carrera ? (
          <div className={`reloj ${j.restante <= 10 ? 'poco' : ''}`}>
            {Math.max(0, j.restante)} s
          </div>
        ) : (
          <div className="bolsa-juego">
            <button
              type="button"
              className="sonido"
              onClick={() => setSonido((v) => !v)}
              aria-label="Sonido"
            >
              {sonido ? <Ic n={ICONO.sonido} /> : '🔇'}
            </button>
            <span>
              <Ic n={ICONO.moneda} /> {(pr.monedas ?? 0) + j.res.filter((r) => r === 'solo').length}
            </span>
          </div>
        )}
      </div>
      <Franja a={a} tema={tema} />
      {prueba === 'cierre' ? (
        <div className="prueba-aviso">
          <span>
            <Ic n={ICONO.brujula} /> Prueba de cierre: sin ayudas, para ver cuánto avanzó. El
            resultado le llega a su maestro.
          </span>
        </div>
      ) : prueba ? (
        <div className="prueba-aviso">
          <span>
            <Ic n={ICONO.brujula} /> Prueba de inicio: sin ayudas, para saber dónde empieza.
          </span>
          <button type="button" className="enlace" onClick={onSaltarPrueba}>
            Prefiero empezar desde el primer escalón
          </button>
        </div>
      ) : total ? (
        <MetaEnVivo
          res={j.res}
          total={total}
          nivel={nivel}
          repaso={repaso}
          yaHoy={(pr.dias ?? []).includes(fechaLocal())}
        />
      ) : null}
      <div className="escena">
        <div className="tipo-juego">
          <span className="chip-juego">
            <Ic n={ICONO.mando} /> {tipoTxt}
          </span>
          {e.hablar ? (
            <button type="button" className="oir" onClick={() => hablar(e.hablar)}>
              <Ic n={ICONO.sonido} /> Escuchar
            </button>
          ) : null}
        </div>
        {e.tipo === 'lectura' ? (
          <div className="texto">
            <TextoConLuz texto={e.texto} luz={luzTexto} />
          </div>
        ) : null}
        {e.tipo === 'lectura' && !j.marca ? (
          <button type="button" className="sec oir-texto" onClick={oirTexto}>
            <Ic n={ICONO.sonido} /> Escuchar el texto
            {oirTextoEsAyuda(nivel) ? ' (cuenta como ayuda)' : ''}
          </button>
        ) : null}
        {e.tipo === 'oral' || e.relato ? (
          <div className="relato">
            <button
              type="button"
              className="jugar"
              onClick={() => hablarConLuz(e.texto, setLuzTexto)}
            >
              <Ic n={ICONO.sonido} /> Escuchar el relato
            </button>
            {j.vioTexto ? (
              <div className="texto">
                <TextoConLuz texto={e.texto} luz={luzTexto} />
              </div>
            ) : (
              <button
                type="button"
                className="enlace"
                onClick={() => setJ((x) => ({ ...x, vioTexto: true }))}
              >
                ¿No se escucha? Leer el texto (cuenta como ayuda)
              </button>
            )}
          </div>
        ) : null}
        {e.tipo === 'serie' ? (
          <div className="serie">
            {e.serie.map((v, k) =>
              v === '?' ? (
                <span key={k} className="hueco">
                  ?
                </span>
              ) : (
                <span key={k}>{v}</span>
              ),
            )}
          </div>
        ) : null}
        {e.tipo === 'lectura' || e.tipo === 'oral' ? (
          <div className="pregunta">{e.pregunta}</div>
        ) : (
          // Los enunciados y dibujos salen de los generadores (HTML propio, nunca del usuario).
          <div
            className={`pregunta ${(e.ayudaTipo || j.carrera) && textoPregunta.length <= 24 ? 'operacion' : ''}`}
            dangerouslySetInnerHTML={{ __html: e.pregunta }}
          />
        )}
        {e.contexto ? <div className="contexto">{e.contexto}</div> : null}
        {e.torta ? (
          <TortaFraccion key={`torta-${j.i}`} t={e.torta} resuelta={Boolean(j.marca)} />
        ) : escena ? (
          <EscenaContar
            key={`esc-${j.i}`}
            escena={escena}
            decir={decirCorto}
            resuelta={Boolean(j.marca)}
          />
        ) : e.visual ? (
          <div dangerouslySetInnerHTML={{ __html: conRelieve3d(e.visual) }} />
        ) : null}
        {j.pista ? (
          <div className="pista">
            <Ic n={ICONO.pista} /> <span>{j.pista}</span>
          </div>
        ) : null}
        {conMesa ? (
          <div className="mesa">
            <Herramienta e={e} cambiar={cambiar} />
          </div>
        ) : null}
        {ordenar ? (
          <Ordena
            key={j.i}
            e={e}
            marca={j.marca}
            leyendo={leyendoAhora >= 0 ? e.items[leyendoAhora] : null}
            onListo={(seq) => {
              responder(seq.join(SEP))
            }}
          />
        ) : null}
        {retomada && j.i === retomada.i && !j.marca ? (
          <div className="msg retomada" role="status">
            ▶ Seguimos donde quedaste: pregunta {j.i + 1} de {j.ronda.length}.
          </div>
        ) : null}
        {cuenta ? (
          <>
            <Columna
              key={`col-${j.i}`}
              cuenta={cuenta}
              porColumna={nivel !== 'L'}
              pistaOp={e.pista}
              onFin={terminarColumna}
            />
            {j.marca ? (
              j.marca.esperar ? (
                <button type="button" className="jugar ex-seguir" onClick={avanzar}>
                  {j.i + 1 >= j.ronda.length ? 'Entendí, ver cómo me fue ›' : 'Entendí, sigamos ›'}
                </button>
              ) : null
            ) : (
              <button
                type="button"
                className="columna-otra"
                onClick={() => cambiar({ sinColumna: true })}
              >
                Prefiero elegir la respuesta
              </button>
            )}
          </>
        ) : null}
        {conCaja ? (
          <CajaHerramientas
            key={`caja-${j.i}`}
            o={opCuenta}
            cosa={escena?.cosa}
            pista={e.pista}
            conMarco={sirveMarco(opCuenta)}
            conRecta={sirveRecta(opCuenta)}
            esAyuda={nivel !== 'N'}
            decir={decirCorto}
            onUsar={() => {
              // 🌱 libre; en 🌿 y ⭐ usar una herramienta cuenta como ayuda.
              if (nivel !== 'N') cambiar({ conHerramienta: true })
            }}
          />
        ) : null}
        {/* El cuaderno de cuentas: en las preguntas de Matemática con algo que
            calcular y que no van ya en columna, como el cuaderno al lado. */}
        {!cuenta &&
        !j.marca &&
        !j.carrera &&
        !prueba &&
        a.area === 'mat' &&
        !ordenar &&
        hayCuenta ? (
          <CuadernoCuentas key={`cc-${j.i}`} />
        ) : null}
        <div
          className={`opciones ${largas ? 'largas' : ''} ${tamOps} ${e.imagenes ? 'con-imagenes' : ''}`}
          hidden={ocultas || ordenar || Boolean(cuenta)}
        >
          {e.ops.map((o) => {
            const s = String(o)
            const marcada =
              j.marca && s === String(e.correcta)
                ? 'ok'
                : (j.marca && s === j.marca.elegida) || (e.descartadas ?? []).includes(s)
                  ? 'mal'
                  : j.marca
                    ? 'resto'
                    : ''
            return (
              <button
                key={s}
                type="button"
                className={`op ${marcada} ${leyendoAhora >= 0 && e.ops[leyendoAhora] === o ? 'leyendo' : ''}`}
                disabled={Boolean(j.marca) || (e.descartadas ?? []).includes(s)}
                onClick={() => responder(o)}
                aria-label={e.imagenes?.[s] ? s : undefined}
              >
                {e.imagenes?.[s] ? (
                  // El niño elige por la imagen; el nombre va chiquito debajo.
                  <span className="op-imagen">
                    <span
                      className="op-dibujo"
                      dangerouslySetInnerHTML={{ __html: e.imagenes[s] }}
                    />
                    <span className="op-nombre">{s}</span>
                  </span>
                ) : esFraccion(o) ? (
                  <span dangerouslySetInnerHTML={{ __html: frac(...s.split('/')) }} />
                ) : (
                  s
                )}
              </button>
            )
          })}
        </div>
        {chico && !j.marca && !ocultas && !cuenta && !j.carrera ? (
          <button type="button" className="sec oir-respuestas" onClick={oirRespuestas}>
            <Ic n={ICONO.sonido} /> {ordenar ? 'Escuchar las partes' : 'Escuchar las respuestas'}
          </button>
        ) : null}
        {ocultas ? (
          <div className="msg">Resuélvelo con la ayuda y después elige la respuesta.</div>
        ) : null}
        {e.ayudaTipo && !e.abierta && !j.marca && !prueba ? (
          <>
            <div className="o-ayuda">
              <Ic n={ICONO.pista} /> ¿No te sale?
            </div>
            <button
              type="button"
              className="ayuda grande-ayuda"
              onClick={() => cambiar({ abierta: true })}
            >
              <Ic n={ETIQUETA_AYUDA[e.ayudaTipo][0]} /> {ETIQUETA_AYUDA[e.ayudaTipo][1]}
            </button>
          </>
        ) : null}
        {j.marca && !j.marca.ok && !j.carrera ? (
          <Explica
            elegida={j.marca.elegida}
            correcta={e.correcta}
            porque={j.marca.porque}
            ordenar={ordenar}
            ultima={j.i + 1 >= j.ronda.length}
            onSeguir={avanzar}
          />
        ) : null}
        <Compa
          estado={j.marca ? (j.marca.ok ? 'bien' : 'mal') : j.pista ? 'piensa' : 'espera'}
          texto={
            j.marca
              ? j.marca.ok || j.carrera
                ? j.marca.texto
                : 'Equivocarse también enseña. Mira por qué y seguimos.'
              : j.pista
                ? 'Tranquilo, mira la pista y vuelve a intentar.'
                : prueba === 'cierre' && j.i === 0
                  ? `¡Hola, ${hijo.apodo}! Son ${j.ronda.length} preguntas sin ayuda, para ver todo lo que aprendiste.`
                  : prueba && j.i === 0
                    ? `¡Hola, ${hijo.apodo}! Son ${j.ronda.length} preguntas sin ayuda. Si no sabes, no pasa nada: así elijo tu juego.`
                    : prueba
                      ? 'Tranquilo, contesta lo que sepas.'
                      : cuenta
                        ? 'Escribe la cuenta en columna, como en el cuaderno.'
                        : j.i === 0
                          ? `¡Hola, ${hijo.apodo}! Elige la respuesta. Si no te sale, te ayudo.`
                          : pick(['Tú puedes 💪', 'Piensa con calma.', '¡Vamos por la siguiente!'])
          }
          clave={`${j.i}-${j.marca ? 'm' : j.pista ? 'p' : 'e'}`}
        />
      </div>
    </section>
  )
}

// ── Kusi, la llamita que acompaña el juego ────────────────────────────────────
// Un compañero que habla en vez de carteles: anima, celebra y explica el error
// con las mismas palabras de siempre. Desde el 04-11-2026 es la llama 3D del
// banco de imágenes (el mismo estilo de los Packs); el gesto de cada momento
// (salta, se inclina, piensa) lo hace la animación de juegosFamilia.css.
function Llama({ estado }) {
  const mascota = useMascota()
  return <img className={`kusi3d ${estado}`} src={img3d(mascota.img)} alt="" aria-hidden="true" />
}
/**
 * Meta del curso (dueño, 14-11-2026, eligió esto en vez de un ranking con
 * nombres): lo que juntó TODO el curso, sin nombres, y los récords propios del
 * niño. Nadie queda último: se compite con uno mismo y se suma con el curso.
 */
function MetaCurso({ hijo, prog }) {
  const [meta, setMeta] = useState(null)
  useEffect(() => {
    let vivo = true
    metaDelCurso(hijo.id).then((m) => vivo && setMeta(m))
    return () => {
      vivo = false
    }
  }, [hijo.id])
  const racha = rachaDeDias(prog)
  const superados = Object.values(prog ?? {}).filter((pr) => pr?.nivel === 'OK').length
  const conMeta = meta && !meta.pocos && meta.ninos >= 3
  const paso = (meta?.monedas ?? 0) < 1000 ? 250 : 1000
  const proxima = conMeta ? (Math.floor(meta.monedas / paso) + 1) * paso : 0
  return (
    <div className="meta-curso">
      {conMeta ? (
        <>
          <span className="mc-eti">
            <Ic n={ICONO.trofeo} /> Meta de {meta.curso || 'su curso'}
          </span>
          <strong className="mc-total">
            <Ic n={ICONO.moneda} /> {meta.monedas.toLocaleString('es-BO')}{' '}
            <small>chispas entre todos</small>
          </strong>
          <div className="mc-barra" aria-hidden="true">
            <i style={{ width: `${Math.min(100, (meta.monedas / proxima) * 100)}%` }} />
          </div>
          <small className="mc-sub">
            Próxima meta: {proxima.toLocaleString('es-BO')} · {meta.jugaron_semana} de {meta.ninos}{' '}
            niños jugaron esta semana
          </small>
        </>
      ) : null}
      <div className="mc-records">
        <span>
          <Ic n={ICONO.racha} /> <b>{racha}</b> {racha === 1 ? 'día seguido' : 'días seguidos'}
        </span>
        <span>
          <IcEscalon nivel="OK" /> <b>{superados}</b> {superados === 1 ? 'superado' : 'superados'}
        </span>
      </div>
      {meta?.pocos ? (
        <small className="mc-sub">
          Cuando jueguen más compañeros de {meta.curso || 'su curso'}, aquí verán cuánto juntan
          entre todos.
        </small>
      ) : null}
    </div>
  )
}

/** El compañero de un juego del patio: el animal de ese juego, con el globo de Kusi. */
function CompaPatio({ animal, estado, texto, clave }) {
  return (
    <div className={`compa ${estado}`}>
      <img className={`kusi3d ${estado}`} src={img3d(animal)} alt="" aria-hidden="true" />
      <div key={clave} className="globo" role="status">
        {estado === 'bien' ? (
          <span className="mas-moneda">
            +<Ic n={ICONO.moneda} />
          </span>
        ) : null}
        {texto}
      </div>
    </div>
  )
}

/** La barra de arriba de los juegos del patio: la misma del camino, pero vuelve al patio. */
function CabezaPatio({ a, pr, res = [], total = 0, i = 0, nivel, onSalir }) {
  const solo = res.filter((r) => r === 'solo').length
  return (
    <>
      <div className="barra-juego">
        <button type="button" className="salir" onClick={onSalir}>
          <Ic n={ICONO.mando} /> Al patio
        </button>
        <div className="puntos">
          {Array.from({ length: total }, (_, k) => (
            <i key={k} className={`${MARCA[res[k]] ?? ''} ${k === i ? 'ahora' : ''}`} />
          ))}
        </div>
        <div className="bolsa-juego">
          <span>
            <Ic n={ICONO.moneda} /> {(pr.monedas ?? 0) + solo}
          </span>
        </div>
      </div>
      {a ? <Franja a={a} /> : null}
      {total ? (
        <MetaEnVivo
          res={res}
          total={total}
          nivel={nivel ?? pr.nivel}
          repaso={false}
          yaHoy={(pr.dias ?? []).includes(fechaLocal())}
        />
      ) : null}
    </>
  )
}

/**
 * El avance del juego en la portada: los cuatro escalones de la montaña, como
 * en las paradas del camino, y qué falta para el próximo.
 */
function AvancePatio({ pr, grado }) {
  const k = ORDEN.indexOf(pr.nivel ?? 'N')
  return (
    <div className="avance-patio">
      <span className="ap-eti">
        Su avance en {grado}.° de Primaria · {ESCALON[pr.nivel ?? 'N']}
      </span>
      <span className="ap-escalones">
        {ORDEN.map((n, x) => (
          <span key={n} className={`ap-esc ${x < k ? 'hecho' : x === k ? 'aqui' : ''}`}>
            <IcEscalon nivel={n} />
          </span>
        ))}
      </span>
      <small>
        {pr.nivel === 'OK'
          ? '¡Superado! Ya puede jugar el curso siguiente.'
          : 'Cada ronda bien resuelta lo sube un escalón. Al llegar a la cumbre se abre el curso siguiente.'}
      </small>
    </div>
  )
}

function Compa({ estado, texto, clave }) {
  return (
    <div className={`compa ${estado}`}>
      <Llama estado={estado} />
      <div key={clave} className="globo" role="status">
        {estado === 'bien' ? (
          <span className="mas-moneda">
            +<Ic n={ICONO.moneda} />
          </span>
        ) : null}
        {texto}
      </div>
    </div>
  )
}
let audioCtx = null
function tocarSonido(ok) {
  try {
    audioCtx ??= new (window.AudioContext || window.webkitAudioContext)()
    const notas = ok ? [660, 880] : [330, 262]
    notas.forEach((f, k) => {
      const o = audioCtx.createOscillator()
      const g = audioCtx.createGain()
      o.type = 'sine'
      o.frequency.value = f
      const t = audioCtx.currentTime + k * 0.12
      g.gain.setValueAtTime(0.0001, t)
      g.gain.exponentialRampToValueAtTime(0.18, t + 0.02)
      g.gain.exponentialRampToValueAtTime(0.0001, t + 0.22)
      o.connect(g).connect(audioCtx.destination)
      o.start(t)
      o.stop(t + 0.25)
    })
  } catch {
    /* sin audio */
  }
}

// ── Herramientas: caramelos, maple, saltos y tabla ─────────────────────────────
const Caramelos = ({ n }) => (
  <div className="car-pila">
    {Array.from({ length: n }, (_, k) => (
      <i key={k} className="car" />
    ))}
  </div>
)

function Herramienta({ e, cambiar }) {
  if (e.ayudaTipo === 'reparte') {
    const igual = listo(e)
    const msg = igual
      ? '¡Todos los platos tienen lo mismo! Cuenta un plato.'
      : e.resto === 0
        ? 'Hay platos con más que otros. Toca un plato con más para devolver un caramelo al montón.'
        : 'Toca un plato para darle un caramelo.'
    const tocar = (i) => {
      const platos = [...e.platos]
      const min = Math.min(...platos)
      if (e.resto > 0) {
        platos[i]++
        cambiar({ platos, resto: e.resto - 1 })
      } else if (platos[i] > min) {
        platos[i]--
        cambiar({ platos, resto: e.resto + 1 })
      }
    }
    return (
      <>
        <div className="monton">
          <Caramelos n={e.resto} />
          <span>{e.resto ? `Montón: ${e.resto} caramelos` : 'Se acabó el montón'}</span>
        </div>
        <button
          type="button"
          className="ayuda"
          disabled={e.resto < e.a}
          onClick={() => cambiar({ platos: e.platos.map((x) => x + 1), resto: e.resto - e.a })}
        >
          🔁 Dar uno a cada plato
        </button>
        <div className="platos">
          {e.platos.map((x, i) => (
            <button
              key={i}
              type="button"
              className="plato"
              aria-label={`Plato ${i + 1}, tiene ${x}`}
              onClick={() => tocar(i)}
            >
              <Caramelos n={x} />
              <b>{x}</b>
            </button>
          ))}
        </div>
        <div className={`msg ${igual ? 'msg-ok' : ''}`}>{msg}</div>
      </>
    )
  }
  if (e.ayudaTipo === 'maple') {
    const cuenta = Array.from({ length: e.filas }, (_, k) => (k + 1) * e.c)
    const msg =
      e.filas < e.f
        ? `Pon ${e.f} filas de ${e.c} huevos.`
        : e.filas === e.f
          ? `¡Listo, ${e.f} filas! Cuenta de ${e.c} en ${e.c}.`
          : `Pusiste filas de más: quita ${e.filas - e.f}.`
    return (
      <>
        <div className="maple">
          {e.filas ? (
            cuenta.map((n, k) => (
              <div key={k} className="fila-h">
                {Array.from({ length: e.c }, (_, h) => (
                  <i key={h} className="huevo" />
                ))}
                <span>{n}</span>
              </div>
            ))
          ) : (
            <div className="vacio">El maple está vacío</div>
          )}
        </div>
        <div className="fila-botones">
          <button
            type="button"
            className="ayuda"
            disabled={!e.filas}
            onClick={() => cambiar({ filas: e.filas - 1 })}
          >
            − Quitar fila
          </button>
          <button
            type="button"
            className="ayuda fuerte"
            disabled={e.filas >= 6}
            onClick={() => cambiar({ filas: e.filas + 1 })}
          >
            ＋ Poner fila de {e.c}
          </button>
        </div>
        <div className={`msg ${e.filas === e.f ? 'msg-ok' : ''}`}>
          Filas: {e.filas} de {e.f}
          {cuenta.length ? ` · ${cuenta.join(' → ')}` : ''}
          <br />
          {msg}
        </div>
      </>
    )
  }
  if (e.ayudaTipo === 'saltos') return <Saltos e={e} cambiar={cambiar} />
  if (e.ayudaTipo === 'porcentaje') return <CuadriculaPorcentaje e={e} cambiar={cambiar} />
  if (e.ayudaTipo === 'tabla') {
    return (
      <>
        <div className="tabla">
          {Array.from({ length: 10 }, (_, k) => (
            <span key={k}>
              {e.a} × {k + 1} = {e.a * (k + 1)}
            </span>
          ))}
        </div>
        <div className="msg">
          Busca en la tabla del {e.a} el número {e.p}.
        </div>
      </>
    )
  }
  return null
}

function Saltos({ e, cambiar }) {
  const max = e.p
  const w = 340
  const x0 = 14
  const xs = (v) => x0 + (v / max) * (w - 2 * x0)
  const acabado = listo(e)
  const tope = e.modo === 'div' ? e.pos >= e.p : e.n >= e.b
  const saltar = (d) => {
    const n = Math.max(0, e.n + d)
    cambiar({ n, pos: n * e.a })
  }
  const msg =
    e.modo === 'div'
      ? acabado
        ? `¡Llegaste a ${e.p} con ${e.n} saltos!`
        : `Saltos: ${e.n}. Llega hasta la bandera.`
      : acabado
        ? `Diste ${e.b} saltos de ${e.a}: ¿a qué número llegaste?`
        : `Saltos: ${e.n} de ${e.b}.`
  return (
    <>
      <svg
        className="recta"
        viewBox={`0 0 ${w} 100`}
        role="img"
        aria-label={`Recta numérica de 0 a ${max}`}
      >
        <line x1={x0} y1="70" x2={w - x0} y2="70" stroke="var(--ink)" strokeWidth="2" />
        {Array.from({ length: max + 1 }, (_, v) => (
          <line
            key={v}
            x1={xs(v)}
            y1="66"
            x2={xs(v)}
            y2="74"
            stroke="var(--muted)"
            strokeWidth="1"
          />
        ))}
        {e.modo === 'div' ? (
          <>
            <text x={xs(max)} y="40" textAnchor="middle" fontSize="18">
              🚩
            </text>
            <text
              x={xs(max)}
              y="92"
              textAnchor="middle"
              fontSize="12"
              fontWeight="700"
              fill="var(--ink)"
            >
              {max}
            </text>
          </>
        ) : null}
        {Array.from({ length: e.n }, (_, k) => {
          const a1 = xs(k * e.a)
          const a2 = xs((k + 1) * e.a)
          const mid = (a1 + a2) / 2
          return (
            <g key={k}>
              <path
                d={`M${a1} 66 Q${mid} ${Math.max(10, 66 - (a2 - a1) * 0.9)} ${a2} 66`}
                fill="none"
                stroke="var(--fam)"
                strokeWidth="2.5"
              />
              {!(e.modo === 'div' && (k + 1) * e.a === max) ? (
                <text
                  x={a2}
                  y="92"
                  textAnchor="middle"
                  fontSize="12"
                  fontWeight="700"
                  fill="var(--ink)"
                >
                  {(k + 1) * e.a}
                </text>
              ) : null}
            </g>
          )
        })}
        <text x={x0} y="92" textAnchor="middle" fontSize="12" fill="var(--muted)">
          0
        </text>
        <text x={xs(Math.min(e.pos, max))} y="60" textAnchor="middle" fontSize="20">
          🐸
        </text>
      </svg>
      <div className="fila-botones">
        <button type="button" className="ayuda" disabled={!e.n} onClick={() => saltar(-1)}>
          ↩ Volver
        </button>
        <button type="button" className="ayuda fuerte" disabled={tope} onClick={() => saltar(1)}>
          🐸 Saltar {e.a}
        </button>
      </div>
      <div className={`msg ${acabado ? 'msg-ok' : ''}`}>{msg}</div>
      {e.verCaramelos ? (
        <>
          <div className="bolsas">
            {Array.from({ length: e.b }, (_, k) => (
              <span key={k} className="bolsa">
                <Caramelos n={e.a} />
              </span>
            ))}
          </div>
          <div className="msg">
            {e.b} bolsitas de {e.a} caramelos.
          </div>
        </>
      ) : (
        <button type="button" className="ayuda" onClick={() => cambiar({ verCaramelos: true })}>
          🍬 Todavía no puedo: ayuda con caramelos
        </button>
      )}
    </>
  )
}

// ── Resultado: estrellas, escalera e informe para el papá ──────────────────────
function Resultado({
  a,
  hijo,
  fin,
  cierre,
  nivelJugado,
  pr,
  lista,
  pasos,
  total: monedasTotal,
  onCamino,
  alPatio = false,
  alCartilla = false,
  onOtra,
  onReto,
  onCasa,
  onBajar,
}) {
  const { solo, ayuda, no, total } = cierre.cuenta
  const estrellas = estrellasDe(cierre.cuenta)
  const inf = informe(a.id, fin.errores, cierre.cuenta)
  const casa = actividadDeAprendizaje(a.id, nivelJugado)
  const hist = (pr.historial ?? []).slice(-5).reverse()
  const comparacion = comparacionRonda(cierre.pr, cierre.cuenta)
  const mostrar = (e) =>
    e.tipo === 'lectura' || e.tipo === 'oral'
      ? e.pregunta
      : e.tipo === 'serie'
        ? e.serie.join(', ')
        : e.pregunta.replace(/<[^>]+>/g, '').replace('= ?', '')
  const chico = useChico()
  const titulo =
    estrellas === 3 ? '¡Lo lograste!' : estrellas === 2 ? '¡Vas muy bien!' : '¡Buen intento!'
  // Al niño se le dice lo suyo; el informe de abajo es para la mamá o el papá.
  const paraElNino = `${titulo} ${hijo.apodo ? hijo.apodo + ', r' : 'R'}esolviste ${solo} de ${total} solito. ${
    cierre.tipo === 'sube' ? '¡Subiste un escalón!' : ''
  }`
  useKusiDice(paraElNino)
  return (
    <section className={`resultado ${chico ? 'chiquito' : ''}`}>
      <div className="estrellas" aria-label={`${estrellas} de 3 estrellas`}>
        {[0, 1, 2].map((k) => (
          <Ic key={k} n="ic-estrella" className={`grande ${k < estrellas ? '' : 'apagada'}`} />
        ))}
      </div>
      <h2>{titulo}</h2>
      <BotonOir texto={paraElNino} />
      <div className="trabajo">
        <span className="eti">📌 Hoy trabajaste</span>
        <strong>{a.texto}</strong>
        <small>
          {fuenteDe(a)} · {solo} solo{ayuda ? `, ${ayuda} con ayuda` : ''}
        </small>
      </div>
      <Comparacion c={comparacion} />
      <MonedasGanadas m={cierre.monedas} total={monedasTotal} />
      <div className={`progreso ${cierre.tipo}`}>
        <Escalera nivel={pr.nivel} compacta />
        <div>{cierre.msg}</div>
        {cierre.bajar ? (
          <button type="button" className="sec" onClick={onBajar}>
            Mejor practicar unos días en {ESCALON[ORDEN[ORDEN.indexOf(nivelJugado) - 1]]}
          </button>
        ) : null}
      </div>
      <div className="papa">
        <div className="eti">Informe para la mamá o el papá · {fechaCorta(fechaLocal())}</div>
        <div className="conteo">
          <span className="c-ok">
            <b>{solo}</b>solo
          </span>
          <span className="c-ayu">
            <b>{ayuda}</b>con ayuda
          </span>
          <span className="c-mal">
            <b>{no}</b>no le salió
          </span>
        </div>
        <p className="mini">Para subir de nivel necesita {umbral(total)} resueltas solo.</p>
        {solo === total ? <p>{hijo.apodo} resolvió todo solo. 👏</p> : null}
        {ayuda ? (
          <p>Con ayuda resolvió {ayuda}: va entendiendo, pero todavía necesita apoyo.</p>
        ) : null}
        {fin.fallos.length ? (
          <>
            <div className="sub-eti">Dónde se trabó</div>
            <ul>
              {fin.fallos.slice(0, 3).map((e, k) => (
                <li key={k}>
                  {mostrar(e)} →{' '}
                  <strong>
                    {esFraccion(e.correcta) ? (
                      <span dangerouslySetInnerHTML={{ __html: frac(...e.correcta.split('/')) }} />
                    ) : (
                      String(e.correcta)
                    )}
                  </strong>
                </li>
              ))}
            </ul>
          </>
        ) : null}
        {inf.que.length ? (
          <>
            <div className="sub-eti">Qué le pasa</div>
            <ul>
              {inf.que.map((t) => (
                <li key={t}>{t}</li>
              ))}
            </ul>
          </>
        ) : null}
        {inf.tablas.length ? (
          <p>Se le hace más difícil la tabla {listaTablas(inf.tablas)}.</p>
        ) : null}
        {inf.consejos.length ? (
          <>
            <div className="sub-eti">Cómo ayudarle esta semana</div>
            <ul>
              {inf.consejos.map((t) => (
                <li key={t}>{t}</li>
              ))}
            </ul>
          </>
        ) : null}
      </div>
      {casa ? (
        <div className="casa">
          <div className="eti">Ahora, sin pantalla</div>
          <h3>
            «{casa.titulo}» · {casa.minutos} min
          </h3>
          <div className="ficha">
            Es la actividad en casa de este nivel. El juego calienta; la actividad con usted es la
            que consolida.
          </div>
          <button type="button" className="jugar" onClick={onCasa}>
            Ir a la actividad en casa
          </button>
        </div>
      ) : null}
      {hist.length ? (
        <div className="papa">
          <div className="eti">Cómo le fue los últimos días</div>
          <div className="tabla-hist">
            <table>
              <thead>
                <tr>
                  <th>Día</th>
                  <th>Nivel</th>
                  <th>Solo</th>
                  <th>Ayuda</th>
                  <th>No</th>
                </tr>
              </thead>
              <tbody>
                {hist.map((h, k) => (
                  <tr key={k}>
                    <td>{fechaCorta(h.fecha)}</td>
                    <td>{h.nivel === 'R' ? '🔁 Repaso' : icono(h.nivel)}</td>
                    {h.casa ? (
                      <td colSpan={3}>
                        🏠{' '}
                        {{ si: 'Lo hicimos', costo: 'Le costó', no: 'No pudimos' }[h.resultado] ??
                          ''}
                      </td>
                    ) : (
                      <>
                        <td>{h.solo}</td>
                        <td>{h.ayuda}</td>
                        <td>{h.no}</td>
                      </>
                    )}
                  </tr>
                ))}
              </tbody>
            </table>
          </div>
        </div>
      ) : null}
      <SiguientePaso
        a={a}
        lista={lista}
        pr={pr}
        nivelAntes={nivelJugado}
        {...pasos}
        onCamino={onCamino}
        alPatio={alPatio}
        alCartilla={alCartilla}
      >
        {pr.nivel !== 'OK' && cierre.tipo !== 'sube' ? (
          <button type="button" className="sec" onClick={onOtra}>
            Jugar otra vez
          </button>
        ) : null}
        {a.id === 'mat-3-n-f0' && nivelJugado === 'L' ? (
          <button type="button" className="sec" onClick={onReto}>
            <Ic n={ICONO.cronometro} /> Reto: carrera de 60 segundos
          </button>
        ) : null}
      </SiguientePaso>
      <p className="ficha mt-3.5 text-center">
        «Superado en casa» no reemplaza la evaluación de la escuela: esa la pone su maestro.
      </p>
    </section>
  )
}

// ── Ordenar: el niño toca las cosas en orden ─────────────────────────────────
// «2/4» escrito con raya, como en los botones de respuesta (25-11-2026: al
// ordenar fracciones salían «2/4» en una línea y en las respuestas apiladas).
function Trozo({ t }) {
  return esFraccion(t) ? <span dangerouslySetInnerHTML={{ __html: frac(...t.split('/')) }} /> : t
}

function Ordena({ e, marca, leyendo = null, onListo }) {
  const [seq, setSeq] = useState([])
  const tocar = (it) => {
    if (marca || seq.includes(it)) return
    const nueva = [...seq, it]
    // Completo: se responde y se vacía. Si estaba bien, la marca muestra el
    // orden bueno; si no, queda vacío para volver a probar con la pista.
    if (nueva.length === e.items.length) {
      onListo(nueva)
      setSeq([])
    } else setSeq(nueva)
  }
  const final = marca ? String(e.correcta).split(SEP) : seq
  return (
    <div className="ordena">
      <div className="ordena-fila" aria-label="Tu orden">
        {e.items.map((_, k) => (
          <span key={k} className={`ordena-hueco ${final[k] ? 'lleno' : ''} ${marca ? 'ok' : ''}`}>
            {final[k] ? <Trozo t={final[k]} /> : k + 1}
          </span>
        ))}
      </div>
      <div className="ordena-items">
        {e.items.map((it) => (
          <button
            key={it}
            type="button"
            className={`op ${seq.includes(it) ? 'usado' : ''} ${leyendo === it ? 'leyendo' : ''}`}
            disabled={Boolean(marca) || seq.includes(it)}
            onClick={() => tocar(it)}
          >
            <Trozo t={it} />
          </button>
        ))}
      </div>
      {seq.length > 0 && !marca ? (
        <button type="button" className="sec ordena-borrar" onClick={() => setSeq([])}>
          ↺ Empezar de nuevo
        </button>
      ) : null}
    </div>
  )
}

// Qué juego de cada aprendizaje tocó la última vez, para rotar. Sólo en el
// celular: si se pierde, vuelve a empezar por el primero y no pasa nada.
function claveRotacion(hijoId, id) {
  return `familia-juego-${hijoId}-${id}`
}
function siguienteJuego(hijoId, id) {
  const lista = juegosDe(id)
  if (lista.length < 2) return null
  let ultimo
  try {
    ultimo = localStorage.getItem(claveRotacion(hijoId, id))
  } catch {
    ultimo = undefined
  }
  if (ultimo == null) return lista[0].clave
  const k = lista.findIndex((x) => String(x.clave) === ultimo)
  return lista[(k + 1) % lista.length].clave
}
function recordarJuego(hijoId, id, clave) {
  try {
    localStorage.setItem(claveRotacion(hijoId, id), String(clave))
  } catch {
    // sin almacenamiento, sin rotación
  }
}

const TIENDITA = 'tiendita'
/** Los juegos de un aprendizaje, para elegir uno en vez del que toca. */
function ListaJuegos({ a, nivel, candado, onElegir }) {
  const lista = a.modo === 'juego' ? juegosDe(a.id, nivel) : []
  const tienda = a.modo === 'juego' && tieneTiendita(a.id)
  const chico = useChico()
  const [suena, setSuena] = useState(-1)
  if (lista.length < 2 && !tienda) return null
  const nombres = [
    ...(tienda ? ['La tiendita de doña Rosa'] : []),
    ...(lista.length > 1 ? lista.map((x) => x.nombre) : []),
  ]
  const marca = (k) => (suena === k ? 'leyendo' : '')
  const desde = tienda ? 1 : 0
  return (
    <div className={`lista-juegos ${chico ? 'chiquito' : ''}`}>
      {chico ? (
        <button
          type="button"
          className="oir oir-chico"
          onClick={() => hablarLista(['Puedes elegir', ...nombres], (k) => setSuena(k - 1))}
        >
          🔊 Escuchar los juegos
        </button>
      ) : null}
      {tienda ? (
        <button
          type="button"
          className={`chip-elige chip-tienda ${marca(0)}`}
          onClick={() => onElegir(a, TIENDITA)}
        >
          {candado ? '🔒 ' : '🏪 '}
          La tiendita de doña Rosa
        </button>
      ) : null}
      {(lista.length > 1 ? lista : []).map((x, k) => (
        <button
          key={String(x.clave)}
          type="button"
          className={`chip-elige ${marca(k + desde)}`}
          onClick={() => onElegir(a, x.clave)}
        >
          {candado ? '🔒 ' : <Ic n={ICONO.mando} />}
          {x.nombre}
        </button>
      ))}
    </div>
  )
}
