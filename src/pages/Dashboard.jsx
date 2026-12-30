import { useEffect, useMemo, useState } from 'react'
import { Link, useNavigate } from 'react-router-dom'
import { useAuth } from '../hooks/useAuth.js'
import { usePDC } from '../hooks/usePDC.js'
import { Avatar } from '../components/FotoPerfil.jsx'
import { creditosDe, esIlimitado, puedeGenerar } from '../lib/planes.js'
import {
  PROMO_ILIMITADO,
  ULTIMO_DIA_TEXTO,
  VENCE_TEXTO,
  promoAbierta,
} from '../lib/promoIlimitado.js'
import { useRecarga } from '../hooks/recargaContext.js'
import { useCarga } from '../hooks/useCarga.js'
import { ICONOS } from '../components/iconosH.jsx'
import { Icono } from '../components/DisenoH.jsx'
import { contarRespuestasSinLeer } from '../lib/sugerenciasQueries.js'
import AvisoActivar from '../components/AvisoActivar.jsx'
import { AccionesChicas } from '../components/inicio/TarjetaProducto.jsx'
import { Buho } from '../components/buho/Buho.jsx'
import { botonesDelInicio, saludoDelBuho } from '../lib/inicioBuho.js'
import TarjetaHoy from '../components/inicio/TarjetaHoy.jsx'
import HorarioSemana from '../components/inicio/HorarioSemana.jsx'
import PendientesInicio from '../components/inicio/PendientesInicio.jsx'
import { leerPendientes } from '../lib/pendientesInicio.js'
import MasHerramientas from '../components/inicio/MasHerramientas.jsx'
import { hoySegunResumen, leerResumenHoy } from '../lib/resumenHoy.js'
import useAhora from '../hooks/useAhora.js'
import AvisoGraciasFundador from '../components/AvisoGraciasFundador.jsx'
import AvisoFinIlimitado from '../components/AvisoFinIlimitado.jsx'
import { areasDePDC, proximoPDC } from '../lib/misPDC.js'
import { useAbrirSiguientePDC } from '../hooks/useAbrirSiguientePDC.js'
import { leerBorrador, listarBorradores } from '../lib/pdcBorradoresQueries.js'
import { borradoresVigentes, hayBorradorDe } from '../lib/borradoresVigentes.js'
import { restaurarBorradorDeCuenta } from '../lib/borradorNuevoPDC.js'
import { useToast } from '../components/ui/Toast.jsx'

// Íconos de trazo; heredan el color del círculo que los contiene.
export default function Dashboard() {
  const { user, profile, identidad } = useAuth()
  const { pdcs, loading, fetchPDCs } = usePDC()
  const abrirSiguientePDC = useAbrirSiguientePDC()
  const navigate = useNavigate()
  const { abrirRecarga } = useRecarga()
  const { toast } = useToast()

  // Lo primero que quiere ver quien dejó algo a medias: el PDC sin terminar.
  // Guardar dejó de cobrar (2026-09-23) y estos borradores viven en su cuenta.
  const [borradores, setBorradores] = useState([])
  useEffect(() => {
    if (!user?.id) return
    listarBorradores()
      .then(setBorradores)
      .catch(() => {
        /* sin red: el Inicio sigue mostrando lo demás */
      })
  }, [user?.id])

  // La lista trae sólo un resumen de cada borrador; el PDC completo se pide
  // aquí. Nunca se restaura el resumen: se guardaría encima del borrador.
  const [abriendoBorrador, setAbriendoBorrador] = useState(null)
  // «Mi horario» (dueño, 29-12-2026: «quizá un pequeño botón»): el horario de
  // la semana a un toque, sin que ocupe el Inicio cuando no se busca.
  const [verHorario, setVerHorario] = useState(false)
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

  // Doce alcanzan para saber qué le toca: se mira sólo el trimestre más reciente.
  useEffect(() => {
    fetchPDCs({ limit: 12, userId: user?.id })
  }, [fetchPDCs, user?.id])

  // La campanita: hoy sus avisos son las respuestas de soporte. En el Inicio
  // reemplaza a la tira «Respondimos tu mensaje» del Layout.
  const { data: sinLeer } = useCarga(user ? `soporte-sin-leer:${user.id}` : null, () =>
    contarRespuestasSinLeer(),
  )

  // Sólo los de verdad a medias: no los ya descargados ni las copias del mismo
  // PDC (lib/borradoresVigentes.js). Y si el que «toca» ya está empezado, se
  // ofrece seguirlo, no crearlo otra vez.
  const aMedias = borradoresVigentes(borradores, pdcs).slice(0, 2)
  const tocaSinBorrador = useMemo(() => proximoPDC(pdcs), [pdcs])
  const toca =
    tocaSinBorrador && !hayBorradorDe(aMedias, tocaSinBorrador.siguiente.datos)
      ? tocaSinBorrador
      : null

  const ilimitado = esIlimitado(profile)
  const creditos = creditosDe(profile)
  const nombre = identidad?.nombre_completo?.split(' ')[0] || 'docente'
  // Un PDC de una sola área cuesta 1 crédito: es la cuenta que el maestro
  // entiende sin abrir la tabla de precios.
  const alcance = ilimitado
    ? 'Acceso ilimitado'
    : creditos === 0
      ? 'Sin créditos · Recargar con QR'
      : `Alcanzan para ${creditos} PDC de un área · Recargar`

  // El Cuaderno vive en este equipo: Inicio sólo lee el resumen que deja al
  // guardarse (lib/resumenHoy.js). La hora avanza sola para que «Ahora» cambie.
  const ahora = useAhora()
  const resumenCuaderno = leerResumenHoy(profile?.id ?? user?.id)
  const hoy = hoySegunResumen(resumenCuaderno, ahora)
  // Con clases hoy, la línea de tiempo reemplaza a la tarjeta del Cuaderno: el
  // botón «Pasar lista» ya está ahí (dueño, 21-11-2026).
  const conClasesHoy = Boolean(hoy?.items?.length)
  const pendientesCuaderno = leerPendientes(profile?.id ?? user?.id)

  // Lo que toca del PDC, en orden: lo que quedó a medias (trabajo ya hecho que
  // se pierde si no se ve) y después el siguiente que le toca.
  const tituloBorrador = (b) => {
    const d = b.payload?.datos ?? {}
    const areas = (b.payload?.pdc?.areas ?? []).map((x) => x.area).filter(Boolean)
    return `${d.num_pdc ? `PDC ${d.num_pdc} · ` : ''}${areas[0] ?? 'Tu PDC'}${areas.length > 1 ? ` +${areas.length - 1}` : ''}`
  }
  const crearToca = () =>
    abrirSiguientePDC(toca.siguiente, { desde: 'inicio', nivel: toca.fila.nivel })
  const tituloToca = toca
    ? `PDC ${toca.siguiente.datos.num_pdc} · ${areasDePDC(toca.fila.pdcs[0]).join(', ')}`
    : ''
  // Con cuaderno, sus PDC salen del Cuaderno (#321): el «te toca» de Mis PDC
  // mira también los libres y armaría uno que el Cuaderno no toma. Lo a medias
  // sí se ofrece: es trabajo ya hecho (revisión de botones, 30-12-2026).
  const conCuaderno = (resumenCuaderno?.cursos?.length ?? 0) > 0
  const pendientes = [
    ...aMedias.map((b) => ({
      clave: b.id,
      texto: `${tituloBorrador(b)} · a medias`,
      boton: 'Seguir',
      abrir: () => seguirBorrador(b),
    })),
    ...(toca && !conCuaderno
      ? [{ clave: 'toca', texto: `${tituloToca} · te toca`, boton: 'Crear', abrir: crearToca }]
      : []),
  ]
  const principalPDC = pendientes[0] ?? null
  const otrosPendientes = pendientes.slice(1)
  const sinPDC = !loading && pdcs.length === 0 && aMedias.length === 0
  const accionPDC = principalPDC
    ? principalPDC.abrir
    : conCuaderno
      ? () => navigate('/cuaderno', { state: { herramienta: 'crear-pdc' } })
      : () => navigate('/nuevo-pdc')
  const enlaceChico = 'buho-suave font-bold underline underline-offset-2'

  // «¿Qué necesitas hoy?» como conversación con el búho (dueño, 29-12-2026):
  // las mismas decisiones de antes (lo urgente primero, UN botón por tarea),
  // ahora como cuatro respuestas grandes que se reconocen por el dibujo.
  const saludo = saludoDelBuho({
    nombre,
    hoy,
    aMedias: aMedias.length,
    tocaNum: conCuaderno ? null : (toca?.siguiente?.datos?.num_pdc ?? null),
    ue: identidad?.unidad_educativa,
  })
  const detalleCorto = aMedias[0]
    ? 'Sigue el que dejaste'
    : conCuaderno
      ? 'Desde tu Cuaderno'
      : toca
      ? `Te toca el PDC ${toca.siguiente.datos.num_pdc}`
      : sinPDC
        ? 'Yo lo armo contigo'
        : 'Un PDC nuevo'
  const botones = botonesDelInicio({
    hoy,
    cursos: resumenCuaderno?.cursos?.length ?? 0,
    detallePDC: detalleCorto,
  })
  const FONDO = {
    pdc: 'bg-[var(--buho-burbuja)]',
    clase: 'bg-[var(--buho-azul)]',
    notas: 'bg-[var(--buho-naranja)]',
    imprimir: 'bg-[var(--buho-verde)]',
  }
  const tocar = (b) => {
    if (b.id === 'pdc') return accionPDC()
    if (b.id === 'clase')
      return navigate('/cuaderno', {
        state: b.cursoId ? { pasarLista: b.cursoId } : { herramienta: 'lista' },
      })
    // «Poner notas» abría «Notas del trimestre», que sólo muestra los totales:
    // la nota de la clase se pone en «Evaluar la clase» (revisión 30-12-2026).
    if (b.id === 'notas') return navigate('/cuaderno', { state: { herramienta: 'evaluar' } })
    return navigate('/cuaderno', { state: { herramienta: 'descargar' } })
  }
  // «Martes 29»: con el mes, la fecha se cortaba en el celular.
  const fechaHoy = `${ahora.toLocaleDateString('es-BO', { weekday: 'long' })} ${ahora.getDate()}`

  return (
    <div className="chat-buho -mx-4 -mt-6 min-h-[calc(100vh-3rem)] space-y-5 px-4 pb-8 pt-4 md:mx-0 md:mt-0 md:rounded-3xl md:px-8">
      {/* Arriba, lo de la cuenta en chico: quién soy, el saldo y los avisos. */}
      <div className="flex items-center gap-2.5">
        <Link to="/perfil" title="Mi perfil" className="shrink-0 rounded-full">
          <Avatar
            url={identidad?.avatar_url}
            nombre={identidad?.nombre_completo}
            email={identidad?.email}
            size={40}
          />
        </Link>
        <span className="buho-suave min-w-0 flex-1 truncate text-sm font-bold first-letter:uppercase">
          {fechaHoy}
        </span>
        {resumenCuaderno?.cursos?.length > 0 && (
          <button
            type="button"
            onClick={() => setVerHorario((v) => !v)}
            aria-expanded={verHorario}
            className="arcilla shrink-0 px-3.5 text-sm"
            style={{ minHeight: 40 }}
          >
            🗓️ Mi horario
          </button>
        )}
        {/* Sin perfil no se pinta ningún número (ver SaldoCreditos.jsx). */}
        {profile && (
          <button
            type="button"
            onClick={() => abrirRecarga('inicio')}
            title={alcance}
            // En el celular el saldo ya está en la barra de arriba (Layout).
            className="arcilla hidden max-w-[45%] truncate px-3.5 text-xs text-[color:var(--buho-violeta)] md:block"
            style={{ minHeight: 36 }}
          >
            <span aria-hidden="true">⚡ </span>
            {ilimitado ? 'Ilimitado' : `${creditos} de saldo`}
          </button>
        )}
        <Link
          to="/ayuda"
          title={sinLeer ? 'Te respondimos en Ayuda' : 'Avisos'}
          aria-label={
            sinLeer
              ? `${sinLeer} respuesta${sinLeer === 1 ? '' : 's'} de soporte sin leer`
              : 'Avisos'
          }
          className="arcilla relative flex h-10 w-10 shrink-0 items-center justify-center"
          style={{ minHeight: 40 }}
        >
          <Icono d={ICONOS.campana} />
          {sinLeer > 0 && (
            <span className="absolute -right-0.5 -top-0.5 flex h-5 min-w-5 items-center justify-center rounded-full bg-accent px-1 text-[11px] font-bold text-white">
              {sinLeer}
            </span>
          )}
        </Link>
      </div>

      <div className="flex flex-col items-center gap-1.5">
        <Buho tamano={96} flota />
        <div className="burbuja-del-buho entra-burbuja buho-tinta px-5 py-4 text-center">
          <p className="buho-suave text-[15px] font-bold">
            {saludo.hola}
            {saludo.linea ? ` ${saludo.linea}` : ''}
            {saludo.curso ? (
              <>
                {' '}
                <span className="whitespace-nowrap">{saludo.curso}</span>.
              </>
            ) : null}
          </p>
          <h1 className="mt-1 font-display text-[26px] font-extrabold leading-tight">
            ¿Qué necesitas hoy?
          </h1>
        </div>
      </div>

      {verHorario && (
        <section className="tarjeta-buho entra-burbuja p-4">
          <div className="flex items-center justify-between gap-2">
            <h2 className="buho-tinta text-lg font-extrabold">Mi horario de la semana</h2>
            <button
              type="button"
              onClick={() => setVerHorario(false)}
              aria-label="Cerrar el horario"
              className="arcilla h-9 w-9 shrink-0 text-sm"
              style={{ minHeight: 36 }}
            >
              ✕
            </button>
          </div>
          <HorarioSemana resumen={resumenCuaderno} ahora={ahora} />
        </section>
      )}

      <AvisoGraciasFundador profile={profile} />
      <AvisoFinIlimitado profile={profile} />

      {/* Sin créditos ni plan vigente: no puede generar hasta recargar. */}
      {!puedeGenerar(profile) && <AvisoActivar variant="banner" />}

      <div className="grid grid-cols-2 gap-3 md:grid-cols-4">
        {botones.map((b) => (
          <button
            key={b.id}
            type="button"
            data-tour={b.id === 'pdc' ? 'crear-pdc' : undefined}
            disabled={b.id === 'pdc' && Boolean(abriendoBorrador)}
            onClick={() => tocar(b)}
            className={`tarjeta-respuesta buho-tinta flex flex-col items-center justify-center gap-2 px-3 pb-4 pt-3.5 text-center disabled:opacity-60 ${FONDO[b.id]}`}
          >
            <img
              src={b.icono}
              alt=""
              width="64"
              height="64"
              decoding="async"
              className="h-16 w-16"
            />
            <span className="font-display text-lg font-extrabold leading-tight">
              {b.id === 'pdc' && abriendoBorrador ? 'Abriendo…' : b.titulo}
            </span>
            {b.detalle ? (
              <span className="buho-suave text-xs font-bold leading-snug">{b.detalle}</span>
            ) : null}
          </button>
        ))}
      </div>

      {/* Con clases hoy, la línea de tiempo y lo pendiente van debajo de las
          respuestas: el botón para pasar lista ya está arriba. */}
      {conClasesHoy && <TarjetaHoy hoy={hoy} resumen={resumenCuaderno} ahora={ahora} />}
      <PendientesInicio pendientes={pendientesCuaderno} />

      {otrosPendientes.map((p) => (
        <button
          key={p.clave}
          type="button"
          onClick={p.abrir}
          className="tarjeta-buho buho-tinta flex w-full items-center justify-between gap-2 px-4 py-3 text-left text-sm"
        >
          <span className="min-w-0 truncate">{p.texto}</span>
          <span className="shrink-0 font-extrabold text-[color:var(--buho-violeta)]">
            {p.boton} ›
          </span>
        </button>
      ))}
      {(principalPDC || conCuaderno || pdcs.length > 0) && (
        <AccionesChicas>
          {(principalPDC || conCuaderno) && (
            <Link to="/nuevo-pdc" className={enlaceChico}>
              {conCuaderno ? 'Un PDC libre (para un colega o de prueba)' : 'Hacer otro PDC'}
            </Link>
          )}
          {(principalPDC || conCuaderno) && pdcs.length > 0 && '·'}
          {pdcs.length > 0 && (
            <Link to="/historial" className={enlaceChico}>
              Ver mis PDC
            </Link>
          )}
        </AccionesChicas>
      )}

      <MasHerramientas />

      {/* UNA novedad a la vez, en una línea. La promoción manda mientras se
          pueda comprar (lib/promoIlimitado.js). El Apoyo en casa ya no se ofrece al
          maestro: es de las familias, en CHISPAS (dueño, 17-12-2026). */}
      {profile && !ilimitado && promoAbierta() ? (
        <button
          type="button"
          onClick={() => abrirRecarga('promo-inicio')}
          className="flex w-full items-center gap-3 rounded-2xl border-2 border-accent/50 bg-accent/5 p-3.5 text-left transition-colors hover:border-accent"
        >
          <img src="/promo/ic-infinito.webp" alt="" className="h-9 w-auto shrink-0" />
          <span className="min-w-0 flex-1">
            <span className="block text-sm font-bold text-slate-900">
              Todo ilimitado hasta el {VENCE_TEXTO} por Bs. {PROMO_ILIMITADO.precio}
            </span>
            <span className="block text-xs text-slate-600">
              Última promoción del año · se compra hasta el {ULTIMO_DIA_TEXTO}
            </span>
          </span>
          <span className="shrink-0 text-sm font-semibold text-accent-strong">Ver →</span>
        </button>
      ) : null}
    </div>
  )
}
