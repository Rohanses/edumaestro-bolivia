import { useEffect, useMemo, useState } from 'react'
import { orientacionDe } from '../lib/formatoPreferido.js'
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
import TarjetaProducto, { AccionesChicas } from '../components/inicio/TarjetaProducto.jsx'
import TarjetaCuaderno from '../components/inicio/TarjetaCuaderno.jsx'
import TarjetaHoy from '../components/inicio/TarjetaHoy.jsx'
import PendientesInicio from '../components/inicio/PendientesInicio.jsx'
import { leerPendientes } from '../lib/pendientesInicio.js'
import MasHerramientas from '../components/inicio/MasHerramientas.jsx'
import { hoySegunResumen, leerResumenHoy } from '../lib/resumenHoy.js'
import { cuadernoPrimero } from '../lib/ordenInicio.js'
import useAhora from '../hooks/useAhora.js'
import AvisoGraciasFundador from '../components/AvisoGraciasFundador.jsx'
import { formatoGuardadoAlDocumento } from '../lib/formatoGuardado.js'
import { areasDePDC, proximoPDC } from '../lib/misPDC.js'
import { useAbrirSiguientePDC } from '../hooks/useAbrirSiguientePDC.js'
import { leerBorrador, listarBorradores } from '../lib/pdcBorradoresQueries.js'
import { borradoresVigentes, hayBorradorDe } from '../lib/borradoresVigentes.js'
import { restaurarBorradorDeCuenta } from '../lib/borradorNuevoPDC.js'
import { useToast } from '../components/ui/Toast.jsx'

// Convierte un PDC guardado (fila de la tabla `pdcs`) al formato que espera el
// generador de .docx. Reutilizado por la descarga y por el compartir por WhatsApp.
export async function pdcGuardadoAFormato(pdc) {
  // Carga diferida: `docx` (la dependencia más pesada) solo se carga al exportar.
  const { parsePDC } = await import('../lib/docxGenerator.js')
  const parseado =
    pdc.semanas && pdc.criterios
      ? {
          semanas: pdc.semanas,
          criterios: pdc.criterios,
          objetivoAprendizaje: pdc.objetivo_aprendizaje,
        }
      : parsePDC(pdc.texto_generado || '')
  return {
    ...pdc,
    objetivoAprendizaje: parseado.objetivoAprendizaje || pdc.objetivo_aprendizaje,
    objetivoHolistico: parseado.objetivoHolistico,
    semanas: parseado.semanas,
    criterios: parseado.criterios,
    // `pdc_areas` es como se llama la columna, pero el generador lee `areas`:
    // sin este puente, un PDC de varias áreas —los de Inicial traen cuatro
    // campos— se re-descargaba con UNA sola tabla, la de los campos planos.
    ...(Array.isArray(pdc.pdc_areas) && pdc.pdc_areas.length > 0 ? { areas: pdc.pdc_areas } : {}),
    // El formato elegido y lo que sólo él calcula. Va al final para que mande
    // sobre lo de arriba: es lo que el maestro vio en la vista previa.
    ...formatoGuardadoAlDocumento(pdc.formato_salida),
    // El formato de hoja de la cuenta manda sobre el guardado en el PDC: así
    // todos salen iguales (05-10-2026). Sin preferencia, el del PDC.
    orientacion: orientacionDe(pdc),
  }
}

export async function descargarPDCGuardado(pdc) {
  // Los niveles con formato propio guardan su payload completo en `pdc_areas`
  // bajo su clave y usan su propio generador (parrillas A4 apaisado). El resto
  // pasa por el generador estándar.
  if (pdc.nivel === 'Especial' && pdc.pdc_areas?.especial) {
    const { generarYDescargarDocxEspecial } = await import('../lib/docxGeneratorEspecial.js')
    return generarYDescargarDocxEspecial(pdc.pdc_areas.especial)
  }
  if (pdc.nivel === 'Modular' && pdc.pdc_areas?.modular) {
    const { generarYDescargarDocxModular } = await import('../lib/docxGeneratorModular.js')
    return generarYDescargarDocxModular(pdc.pdc_areas.modular)
  }
  if (pdc.nivel === 'CEA' && pdc.pdc_areas?.cea_semestral) {
    const { generarYDescargarDocxCEASemestral } = await import('../lib/docxCEASemestral.js')
    return generarYDescargarDocxCEASemestral(pdc.pdc_areas.cea_semestral)
  }
  if (pdc.nivel === 'Multigrado' && pdc.pdc_areas?.multigrado) {
    const { generarYDescargarDocxMultigrado } = await import('../lib/docxGeneratorMultigrado.js')
    return generarYDescargarDocxMultigrado(pdc.pdc_areas.multigrado)
  }
  const { generarYDescargarDocx } = await import('../lib/docxGenerator.js')
  return generarYDescargarDocx(await pdcGuardadoAFormato(pdc))
}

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
  const pendientes = [
    ...aMedias.map((b) => ({
      clave: b.id,
      texto: `${tituloBorrador(b)} · a medias`,
      boton: 'Seguir',
      abrir: () => seguirBorrador(b),
    })),
    ...(toca
      ? [{ clave: 'toca', texto: `${tituloToca} · te toca`, boton: 'Crear', abrir: crearToca }]
      : []),
  ]
  const principalPDC = pendientes[0] ?? null
  const otrosPendientes = pendientes.slice(1)
  const sinPDC = !loading && pdcs.length === 0 && aMedias.length === 0
  const accionPDC = principalPDC ? principalPDC.abrir : () => navigate('/nuevo-pdc')
  const textoPDC = aMedias[0]
    ? 'Seguir mi PDC ›'
    : toca
      ? `Crear el PDC ${toca.siguiente.datos.num_pdc} ›`
      : sinPDC
        ? 'Crear mi primer PDC ›'
        : 'Crear un PDC ›'
  const detallePDC = aMedias[0] ? (
    <>
      A medias: <b>{tituloBorrador(aMedias[0])}</b>
    </>
  ) : toca ? (
    <>
      Te toca: <b>{tituloToca}</b> · {toca.fila.grado}
    </>
  ) : sinPDC ? (
    'Elige nivel, grado y área: la app arma el plan y lo bajas en Word.'
  ) : loading ? (
    'Revisando tus PDC…'
  ) : (
    'Estás al día con tus PDC.'
  )
  const enlaceChico = 'font-semibold text-slate-600 underline underline-offset-2 hover:text-primary'

  return (
    <div className="space-y-5">
      {/* Cabecera azul: quién soy y cuánto tengo, como en la app del banco. En
          el celular llega de borde a borde; en la computadora es una tarjeta. */}
      <header className="cabecera-inicio -mx-4 -mt-6 rounded-b-[28px] px-5 pb-6 pt-5 md:mx-0 md:mt-0 md:rounded-3xl md:px-8">
        <div className="flex items-center gap-3">
          <Link
            to="/perfil"
            title="Mi perfil"
            className="shrink-0 rounded-full ring-2 ring-white/30"
          >
            <Avatar
              url={identidad?.avatar_url}
              nombre={identidad?.nombre_completo}
              email={identidad?.email}
              size={44}
            />
          </Link>
          <div className="min-w-0 flex-1">
            <h1 className="truncate text-lg font-bold text-white">Hola, {nombre}</h1>
            <p className="truncate text-xs text-white/80">
              {identidad?.unidad_educativa || 'Este es tu espacio de trabajo'}
            </p>
          </div>
          <Link
            to="/ayuda"
            title={sinLeer ? 'Te respondimos en Ayuda' : 'Avisos'}
            aria-label={
              sinLeer
                ? `${sinLeer} respuesta${sinLeer === 1 ? '' : 's'} de soporte sin leer`
                : 'Avisos'
            }
            className="relative flex h-10 w-10 shrink-0 items-center justify-center rounded-full bg-white/15 text-white transition-colors hover:bg-white/25"
          >
            <Icono d={ICONOS.campana} />
            {sinLeer > 0 && (
              <span className="absolute -right-0.5 -top-0.5 flex h-5 min-w-5 items-center justify-center rounded-full bg-accent px-1 text-[11px] font-bold text-white">
                {sinLeer}
              </span>
            )}
          </Link>
        </div>

        {/* Sin perfil no se pinta ningún número (ver SaldoCreditos.jsx). El
            saldo era un ⚡ gigante que ocupaba un tercio de la pantalla del
            celular; ahora es una etiqueta que abre la recarga (21-11-2026). */}
        {profile && (
          <button
            type="button"
            onClick={() => abrirRecarga('inicio')}
            className="mt-4 rounded-full bg-white/15 px-3.5 py-1.5 text-left text-xs font-semibold text-white transition-colors hover:bg-white/25"
          >
            <span aria-hidden="true">⚡ </span>
            {alcance}
          </button>
        )}
      </header>

      <AvisoGraciasFundador profile={profile} />

      {/* Sin créditos ni plan vigente: no puede generar hasta recargar. */}
      {!puedeGenerar(profile) && <AvisoActivar variant="banner" />}

      {/* «¿Qué necesitas hoy?» (dueño, 21-11-2026: «con demasiadas opciones se
          atrofian»). Inicio tenía 28 botones y «Crear PDC» repetido cuatro
          veces; ahora son los dos productos, cada uno con UN botón que ya sabe
          qué toca. Si hoy queda una lista por pasar, el Cuaderno sube solo. */}
      {conClasesHoy && <TarjetaHoy hoy={hoy} resumen={resumenCuaderno} ahora={ahora} />}
      <PendientesInicio pendientes={pendientesCuaderno} />
      <h2 className="px-1 pt-1 text-xl font-extrabold text-slate-900">
        {conClasesHoy || pendientesCuaderno.length ? '¿Qué más necesitas?' : '¿Qué necesitas hoy?'}
      </h2>
      <div className="flex flex-col gap-4 md:grid md:grid-cols-2 md:items-start">
        {!conClasesHoy && cuadernoPrimero(hoy) && <TarjetaCuaderno resumen={resumenCuaderno} hoy={hoy} />}
        <TarjetaProducto
          imagen="/familia/3d/ic-escribir.webp"
          eyebrow="Planificar"
          tono="text-primary"
          titulo="Mi PDC"
          detalle={detallePDC}
        >
          <button
            type="button"
            data-tour="crear-pdc"
            disabled={Boolean(abriendoBorrador)}
            onClick={accionPDC}
            className="block w-full rounded-2xl bg-primary px-4 py-3.5 text-center text-base font-bold text-white transition-colors hover:bg-primary-dark active:scale-[0.98] disabled:opacity-60"
          >
            {abriendoBorrador ? 'Abriendo…' : textoPDC}
          </button>
          {otrosPendientes.map((p) => (
            <button
              key={p.clave}
              type="button"
              onClick={p.abrir}
              className="mt-2 flex w-full items-center justify-between gap-2 rounded-xl bg-primary/5 px-3 py-2 text-left text-sm text-slate-700 hover:bg-primary/10"
            >
              <span className="min-w-0 truncate">{p.texto}</span>
              <span className="shrink-0 font-bold text-primary">{p.boton} ›</span>
            </button>
          ))}
          {(principalPDC || pdcs.length > 0) && (
            <AccionesChicas>
              o
              {principalPDC && (
                <Link to="/nuevo-pdc" className={enlaceChico}>
                  hacer otro PDC
                </Link>
              )}
              {principalPDC && pdcs.length > 0 && '·'}
              {pdcs.length > 0 && (
                <Link to="/historial" className={enlaceChico}>
                  ver mis PDC
                </Link>
              )}
            </AccionesChicas>
          )}
        </TarjetaProducto>
        {!conClasesHoy && !cuadernoPrimero(hoy) && <TarjetaCuaderno resumen={resumenCuaderno} hoy={hoy} />}
      </div>

      <MasHerramientas />

      {/* UNA novedad a la vez, en una línea. La promoción manda mientras se
          pueda comprar (lib/promoIlimitado.js); si no, el Apoyo en casa, que el
          dueño pidió «que sea algo visible» (07-11-2026). */}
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
      ) : (
        <Link
          to="/familia"
          className="flex items-center gap-3 rounded-2xl border border-estrategia/40 bg-estrategia/5 px-4 py-3 text-sm text-slate-700 transition-colors hover:border-estrategia"
        >
          <img src="/familia/3d/ic-brujula.webp" alt="" className="h-8 w-8 shrink-0" />
          <span className="min-w-0 flex-1">
            <b className="text-slate-900">Apoyo en casa</b> · Estrategia Nacional, con tu misma cuenta
          </span>
          <span className="shrink-0 font-bold text-estrategia-strong">Entrar ›</span>
        </Link>
      )}
    </div>
  )
}
