import { useEffect, useMemo, useState } from 'react'
import { orientacionDe } from '../lib/formatoPreferido.js'
import { Link, useNavigate } from 'react-router-dom'
import { useAuth } from '../hooks/useAuth.js'
import { usePDC } from '../hooks/usePDC.js'
import Button from '../components/ui/Button.jsx'
import Card from '../components/ui/Card.jsx'
import { Avatar } from '../components/FotoPerfil.jsx'
import ProgresoPerfil from '../components/ProgresoPerfil.jsx'
import { creditosDe, esIlimitado, puedeGenerar } from '../lib/planes.js'
import {
  PROMO_ILIMITADO,
  ULTIMO_DIA_TEXTO,
  VENCE_TEXTO,
  promoAbierta,
} from '../lib/promoIlimitado.js'
import { useRecarga } from '../hooks/recargaContext.js'
import { useCarga } from '../hooks/useCarga.js'
import { fetchMisMovimientos } from '../lib/movimientosQueries.js'
import { ICONOS } from '../components/iconosH.jsx'
import { AccesoRedondo, Fila, Icono, ListaMovimientos } from '../components/DisenoH.jsx'
import { contarRespuestasSinLeer } from '../lib/sugerenciasQueries.js'
import AvisoActivar from '../components/AvisoActivar.jsx'
import HoyEnInicio from '../components/HoyEnInicio.jsx'
import BuscadorInicio from '../components/BuscadorInicio.jsx'
import MiCuadernoInicio from '../components/MiCuadernoInicio.jsx'
import AvisoGraciasFundador from '../components/AvisoGraciasFundador.jsx'
import { formatoGuardadoAlDocumento } from '../lib/formatoGuardado.js'
import { areasDePDC, nombreTrimestre, proximoPDC } from '../lib/misPDC.js'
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

  // El historial real del saldo: recargas y cobros (lib/movimientosQueries.js).
  const { data: movimientos } = useCarga(user?.id ? `movimientos:${user.id}` : null, () =>
    fetchMisMovimientos(4),
  )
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

  const hayPendientes = aMedias.length > 0 || toca

  return (
    <div className="space-y-5">
      {/* Cabecera azul: quién soy y cuánto tengo, como en la app del banco. En
          el celular llega de borde a borde; en la computadora es una tarjeta. */}
      <header className="cabecera-inicio -mx-4 -mt-6 rounded-b-[28px] px-5 pb-16 pt-5 md:mx-0 md:mt-0 md:rounded-3xl md:px-8">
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

        {/* Sin perfil no se pinta ningún número (ver SaldoCreditos.jsx). */}
        {profile && (
          <div className="mt-6">
            <p className="text-xs text-white/80">Tus créditos</p>
            <p className="font-display text-4xl font-black leading-tight text-white">
              <span aria-hidden="true">⚡ </span>
              {ilimitado ? '∞' : creditos}
            </p>
            <button
              type="button"
              onClick={() => abrirRecarga('inicio')}
              className="mt-2 rounded-full bg-white/20 px-3.5 py-1.5 text-left text-xs font-semibold text-white transition-colors hover:bg-white/30"
            >
              {alcance}
            </button>
          </div>
        )}
      </header>

      {/* Los accesos, flotando sobre el borde de la cabecera. */}
      <section className="relative -mt-14 rounded-3xl border border-border bg-card px-2 py-4 shadow-[0_14px_30px_-18px_rgba(13,63,143,0.45)]">
        <h2 className="sr-only">Accesos rápidos</h2>
        <div className="grid grid-cols-5 gap-1">
          <AccesoRedondo
            to="/nuevo-pdc"
            etiqueta="Crear PDC"
            icono={ICONOS.mas}
            tono="bg-primary/10 text-primary"
            data-tour="crear-pdc"
          />
          <AccesoRedondo
            to="/cuaderno"
            state={{ herramienta: 'lista' }}
            etiqueta="Pasar lista"
            icono={ICONOS.check}
            tono="bg-success/15 text-success"
          />
          <AccesoRedondo
            to="/historial"
            etiqueta="Mis PDC"
            icono={ICONOS.docs}
            tono="bg-primary-light/15 text-primary-light"
          />
          <AccesoRedondo
            to="/cuaderno"
            state={{ herramienta: 'notas' }}
            etiqueta="Notas"
            icono={ICONOS.lapiz}
            tono="bg-accent/15 text-accent-strong"
          />
          <AccesoRedondo
            to="/biblioteca"
            etiqueta="Formatos"
            icono={ICONOS.libro}
            tono="bg-slate-100 text-slate-600"
          />
        </div>
      </section>

      {/* Última promoción del año (lib/promoIlimitado.js): sólo a quien paga
          con créditos y mientras se pueda comprar. */}
      {profile && !ilimitado && promoAbierta() && (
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
      )}

      {/* Lo que sigue va primero, justo debajo de los accesos. POR QUÉ (31-10-2026):
          en el celular «Te toca: PDC N · Crear» quedaba tres pantallas abajo,
          detrás del buscador, el perfil y el cuaderno. */}
      {!loading && (pdcs.length > 0 || aMedias.length > 0) && (
          <Card className="p-5 border-primary/30">
            <div className="mb-2 flex items-baseline justify-between gap-3">
              <h2 className="text-base font-bold text-slate-900">Pendiente</h2>
              <Link to="/historial" className="py-1 text-xs font-bold text-primary hover:underline">
                Ver mis PDC
              </Link>
            </div>
            {/* Antes que nada, lo que quedó a medias: es trabajo ya hecho que
                se pierde si no se ve al entrar. */}
            {aMedias.map((b) => {
              const d = b.payload?.datos ?? {}
              const areas = (b.payload?.pdc?.areas ?? []).map((a) => a.area).filter(Boolean)
              return (
                <Fila
                  key={b.id}
                  icono="½"
                  tono="bg-accent/15 text-accent-strong"
                  titulo={`${d.num_pdc ? `PDC ${d.num_pdc} · ` : ''}${areas[0] ?? 'Tu PDC'}${areas.length > 1 ? ` +${areas.length - 1}` : ''}`}
                  detalle={[
                    'A medias',
                    d.anios?.length
                      ? `Multigrado ${d.anios.join(', ')}`
                      : d.grado && `${d.grado}${d.paralelo ? ` ${d.paralelo}` : ''}`,
                    d.trimestre && nombreTrimestre(d.trimestre),
                  ]
                    .filter(Boolean)
                    .join(' · ')}
                >
                  <Button
                    size="sm"
                    variant="secondary"
                    loading={abriendoBorrador === b.id}
                    onClick={() => seguirBorrador(b)}
                  >
                    Seguir
                  </Button>
                </Fila>
              )
            })}
            {toca && (
              <Fila
                icono={toca.siguiente.datos.num_pdc}
                tono="bg-primary/10 text-primary"
                titulo={`PDC ${toca.siguiente.datos.num_pdc} · ${areasDePDC(toca.fila.pdcs[0]).join(', ')}`}
                detalle={`Te toca · ${toca.fila.grado} · ${nombreTrimestre(toca.siguiente.datos.trimestre)}`}
              >
                <Button
                  size="sm"
                  onClick={() =>
                    abrirSiguientePDC(toca.siguiente, { desde: 'inicio', nivel: toca.fila.nivel })
                  }
                >
                  Crear
                </Button>
              </Fila>
            )}
            {!hayPendientes && (
              <p className="py-3 text-sm text-slate-500">
                Estás al día. Cuando quieras, crea el siguiente PDC desde «Crear PDC».
              </p>
            )}
          </Card>

      )}

      <AvisoGraciasFundador profile={profile} />

      {/* Sin créditos ni plan vigente: no puede generar hasta recargar. */}
      {!puedeGenerar(profile) && <AvisoActivar variant="banner" />}

      {/* Lo del día primero: al abrir la app, a pasar lista (ver lib/resumenHoy.js). */}
      <HoyEnInicio userId={profile?.id ?? user?.id} />

      <MiCuadernoInicio userId={profile?.id ?? user?.id} />

      {/* Entrada a los Packs didácticos. El fondo va con variables del tema:
          con los naranjas claros fijos, en modo oscuro el título (que sí cambia
          a claro) quedaba blanco sobre crema y no se leía. */}
      <Link
        to="/packs"
        className="flex items-center gap-3 overflow-hidden rounded-[20px] border border-border bg-gradient-to-r from-accent-soft to-accent/25 p-4"
      >
        <span className="flex h-12 w-12 shrink-0 items-center justify-center rounded-2xl bg-card text-2xl shadow-sm">🧰</span>
        <div className="min-w-0 flex-1">
          <p className="text-sm font-extrabold text-slate-900">
            Packs didácticos <span className="ml-1 rounded-full bg-accent px-1.5 py-0.5 text-[10px] text-white">NUEVO</span>
          </p>
          <p className="text-xs text-slate-600">Estrategias listas: guía, hojas para imprimir e ilustraciones.</p>
        </div>
        <span className="text-lg font-bold text-accent-strong">›</span>
      </Link>

      {/* Apoyo familiar en casa (dueño, 07-11-2026: «que sea algo visible»;
          08-11-2026 eligió la versión A). Lleva el dorado y gris de la portada
          de la Estrategia Nacional y su nombre completo, pero NO el sello del
          Ministerio: con el escudo un maestro podría creer que PDCFast es una
          página oficial. La brújula es la de «La Estrategia Nacional en casa». */}
      <Link
        to="/familia"
        className="relative block overflow-hidden rounded-3xl border-2 border-estrategia/50 bg-card shadow-md transition-colors hover:border-estrategia"
      >
        <svg
          viewBox="0 0 400 40"
          preserveAspectRatio="none"
          aria-hidden="true"
          className="absolute inset-x-0 top-0 h-6 w-full text-estrategia"
        >
          <path d="M0 0H400V22Q200 -8 0 22Z" fill="currentColor" />
        </svg>
        <span className="relative flex items-center gap-4 p-4 pt-7">
          <img
            src="/familia/3d/ic-brujula.webp"
            alt=""
            className="h-16 w-16 shrink-0 drop-shadow-lg sm:h-20 sm:w-20"
          />
          <span className="min-w-0 flex-1">
            <span className="block text-[10px] font-extrabold uppercase leading-tight tracking-wide text-estrategia-strong">
              Estrategia Nacional de
              <span className="block text-[11px] font-black text-slate-800 sm:text-xs">
                Fortalecimiento de Logro de Aprendizajes
              </span>
            </span>
            <span className="mt-1 block text-lg font-black leading-tight text-slate-900">
              Apoyo familiar en casa
            </span>
            <span className="mt-0.5 block text-xs text-slate-600">
              Juegos y actividades de los aprendizajes fundamentales, con tu misma cuenta.
            </span>
          </span>
        </span>
        <span className="flex items-center justify-between gap-2 border-t border-estrategia/20 bg-estrategia/5 px-4 py-2">
          <span className="text-[11px] font-bold italic text-estrategia-strong">
            Tercer trimestre · Gestión 2026
          </span>
          <span className="shrink-0 rounded-full bg-estrategia-strong px-3 py-1.5 text-sm font-bold text-card">
            Entrar ›
          </span>
        </span>
      </Link>

      <BuscadorInicio />
      <ProgresoPerfil compacto />

      {!loading && pdcs.length === 0 && aMedias.length === 0 ? (
        <Card className="p-8 text-center">
          <h3 className="mb-1 font-semibold text-slate-900">Crea tu primer PDC en minutos</h3>
          <p className="mb-5 text-sm text-slate-500">Así de simple:</p>
          <div className="mx-auto mb-6 grid max-w-lg gap-3 text-left sm:grid-cols-3">
            {[
              { n: 1, t: 'Elige', d: 'Nivel, grado y área de tu clase.' },
              { n: 2, t: 'Arma', d: 'Eliges los temas y la app sugiere el plan completo.' },
              { n: 3, t: 'Descarga', d: 'Revisa la vista previa y baja tu PDC en Word.' },
            ].map((p) => (
              <div key={p.n} className="rounded-xl border border-border bg-card/60 p-3">
                <span className="mb-1.5 flex h-7 w-7 items-center justify-center rounded-full bg-primary/10 text-sm font-semibold text-primary">
                  {p.n}
                </span>
                <p className="text-sm font-semibold text-slate-800">{p.t}</p>
                <p className="text-xs text-slate-500">{p.d}</p>
              </div>
            ))}
          </div>
          <Link to="/nuevo-pdc">
            <Button size="lg">Empezar ahora</Button>
          </Link>
        </Card>
      ) : (
        <div className="grid gap-5 md:grid-cols-2">
          <Card className="p-5">
            <div className="mb-2 flex items-baseline justify-between gap-3">
              <h2 className="text-base font-bold text-slate-900">Movimientos</h2>
              <Link
                to="/suscripcion"
                className="py-1 text-xs font-bold text-primary hover:underline"
              >
                Mis créditos
              </Link>
            </div>
            <ListaMovimientos
              movimientos={movimientos}
              vacio="Aquí verás tus recargas y lo que gastas en cada PDC."
            />
          </Card>

        </div>
      )}
    </div>
  )
}
