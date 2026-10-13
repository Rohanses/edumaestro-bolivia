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
import { useRecarga } from '../hooks/recargaContext.js'
import { useCarga } from '../hooks/useCarga.js'
import { fetchMisMovimientos } from '../lib/movimientosQueries.js'
import { describirMovimiento } from '../lib/movimientosCreditos.js'
import { contarRespuestasSinLeer } from '../lib/sugerenciasQueries.js'
import AvisoActivar from '../components/AvisoActivar.jsx'
import HoyEnInicio from '../components/HoyEnInicio.jsx'
import AvisoGraciasFundador from '../components/AvisoGraciasFundador.jsx'
import { formatoGuardadoAlDocumento } from '../lib/formatoGuardado.js'
import { areasDePDC, nombreTrimestre, proximoPDC } from '../lib/misPDC.js'
import { useAbrirSiguientePDC } from '../hooks/useAbrirSiguientePDC.js'
import { listarBorradores } from '../lib/pdcBorradoresQueries.js'
import { borradoresVigentes, hayBorradorDe } from '../lib/borradoresVigentes.js'
import { restaurarBorradorDeCuenta } from '../lib/borradorNuevoPDC.js'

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
const ICONOS = {
  mas: <path strokeLinecap="round" strokeLinejoin="round" d="M12 4.5v15m7.5-7.5h-15" />,
  check: <path strokeLinecap="round" strokeLinejoin="round" d="m4.5 12.75 6 6 9-13.5" />,
  docs: (
    <path
      strokeLinecap="round"
      strokeLinejoin="round"
      d="M19.5 14.25v-2.625a3.375 3.375 0 0 0-3.375-3.375h-1.5A1.125 1.125 0 0 1 13.5 7.125v-1.5a3.375 3.375 0 0 0-3.375-3.375H8.25m0 12.75h7.5m-7.5 3H12M10.5 2.25H5.625c-.621 0-1.125.504-1.125 1.125v17.25c0 .621.504 1.125 1.125 1.125h12.75c.621 0 1.125-.504 1.125-1.125V11.25a9 9 0 0 0-9-9Z"
    />
  ),
  lapiz: (
    <path
      strokeLinecap="round"
      strokeLinejoin="round"
      d="m16.862 4.487 1.687-1.688a1.875 1.875 0 1 1 2.652 2.652L10.582 16.07a4.5 4.5 0 0 1-1.897 1.13L6 18l.8-2.685a4.5 4.5 0 0 1 1.13-1.897l8.932-8.931Z"
    />
  ),
  libro: (
    <path
      strokeLinecap="round"
      strokeLinejoin="round"
      d="M12 6.042A8.967 8.967 0 0 0 6 3.75c-1.052 0-2.062.18-3 .512v14.25A8.987 8.987 0 0 1 6 18c2.305 0 4.408.867 6 2.292m0-14.25a8.966 8.966 0 0 1 6-2.292c1.052 0 2.062.18 3 .512v14.25A8.987 8.987 0 0 0 18 18a8.967 8.967 0 0 0-6 2.292m0-14.25v14.25"
    />
  ),
  campana: (
    <path
      strokeLinecap="round"
      strokeLinejoin="round"
      d="M14.857 17.082a23.848 23.848 0 0 0 5.454-1.31A8.967 8.967 0 0 1 18 9.75V9A6 6 0 0 0 6 9v.75a8.967 8.967 0 0 1-2.312 6.022c1.733.64 3.56 1.085 5.455 1.31m5.714 0a24.255 24.255 0 0 1-5.714 0m5.714 0a3 3 0 1 1-5.714 0"
    />
  ),
  baja: (
    <path
      strokeLinecap="round"
      strokeLinejoin="round"
      d="M12 4.5v12m-4.5-4.5L12 16.5l4.5-4.5M4.5 19.5h15"
    />
  ),
  sube: (
    <path
      strokeLinecap="round"
      strokeLinejoin="round"
      d="M12 19.5v-12M7.5 12 12 7.5l4.5 4.5M4.5 4.5h15"
    />
  ),
}

function Icono({ d, className = 'h-5 w-5' }) {
  return (
    <svg
      className={className}
      fill="none"
      viewBox="0 0 24 24"
      stroke="currentColor"
      strokeWidth={1.8}
      aria-hidden="true"
    >
      {d}
    </svg>
  )
}

/** Acceso redondo de la fila de accesos (como los de la app del banco). */
function Acceso({ to, etiqueta, icono, tono, ...rest }) {
  return (
    <Link
      to={to}
      className="group flex flex-col items-center gap-2 rounded-2xl px-1 py-1 text-center text-xs font-semibold text-slate-600"
      {...rest}
    >
      <span
        className={`flex h-12 w-12 items-center justify-center rounded-full transition-transform group-hover:-translate-y-0.5 sm:h-14 sm:w-14 ${tono}`}
      >
        <Icono d={icono} />
      </span>
      {etiqueta}
    </Link>
  )
}

/** Una fila de lista «tipo movimiento»: ícono, qué es, y a la derecha la acción o el monto. */
function Fila({ icono, tono, titulo, detalle, children }) {
  return (
    <div className="flex items-center gap-3 border-t border-border py-3 first:border-t-0">
      <span
        className={`flex h-10 w-10 shrink-0 items-center justify-center rounded-xl font-bold ${tono}`}
      >
        {icono}
      </span>
      <div className="min-w-0 flex-1">
        <p className="truncate text-sm font-semibold text-slate-900">{titulo}</p>
        {detalle && <p className="truncate text-xs text-slate-500">{detalle}</p>}
      </div>
      {children}
    </div>
  )
}

const fechaCorta = (iso) =>
  new Date(iso).toLocaleDateString('es-BO', { weekday: 'short', day: 'numeric', month: 'short' })

export default function Dashboard() {
  const { user, profile, identidad } = useAuth()
  const { pdcs, loading, fetchPDCs } = usePDC()
  const abrirSiguientePDC = useAbrirSiguientePDC()
  const navigate = useNavigate()
  const { abrirRecarga } = useRecarga()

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

  const seguirBorrador = (b) => {
    navigate(restaurarBorradorDeCuenta({ id: b.id, payload: b.payload }))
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
          <Acceso
            to="/nuevo-pdc"
            etiqueta="Crear PDC"
            icono={ICONOS.mas}
            tono="bg-primary/10 text-primary"
            data-tour="crear-pdc"
          />
          <Acceso
            to="/cuaderno"
            etiqueta="Pasar lista"
            icono={ICONOS.check}
            tono="bg-success/15 text-success"
          />
          <Acceso
            to="/historial"
            etiqueta="Mis PDC"
            icono={ICONOS.docs}
            tono="bg-primary-light/15 text-primary-light"
          />
          <Acceso
            to="/cuaderno"
            etiqueta="Notas"
            icono={ICONOS.lapiz}
            tono="bg-accent/15 text-accent"
          />
          <Acceso
            to="/biblioteca"
            etiqueta="Formatos"
            icono={ICONOS.libro}
            tono="bg-slate-100 text-slate-600"
          />
        </div>
      </section>

      {/* Empujón para completar el perfil (se oculta solo cuando está al 100%) */}
      <ProgresoPerfil compacto />

      <AvisoGraciasFundador profile={profile} />

      {/* Sin créditos ni plan vigente: no puede generar hasta recargar. */}
      {!puedeGenerar(profile) && <AvisoActivar variant="banner" />}

      {/* Lo del día primero: al abrir la app, a pasar lista (ver lib/resumenHoy.js). */}
      <HoyEnInicio userId={profile?.id ?? user?.id} />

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
                  tono="bg-accent/15 text-accent"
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
                  <Button size="sm" variant="secondary" onClick={() => seguirBorrador(b)}>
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
            {movimientos?.length ? (
              movimientos.map((m) => {
                const { titulo, detalle, entra } = describirMovimiento(m)
                return (
                  <Fila
                    key={m.id}
                    icono={<Icono d={entra ? ICONOS.sube : ICONOS.baja} className="h-4 w-4" />}
                    tono={entra ? 'bg-success/15 text-success' : 'bg-slate-100 text-slate-600'}
                    titulo={titulo}
                    detalle={[fechaCorta(m.created_at), detalle].filter(Boolean).join(' · ')}
                  >
                    <span
                      className={`shrink-0 text-sm font-extrabold tabular-nums ${
                        m.cantidad > 0 ? 'text-success' : 'text-danger'
                      }`}
                    >
                      {m.cantidad > 0 ? `+${m.cantidad}` : `−${Math.abs(m.cantidad)}`}
                    </span>
                  </Fila>
                )
              })
            ) : (
              <p className="py-3 text-sm text-slate-500">
                Aquí verás tus recargas y lo que gastas en cada PDC.
              </p>
            )}
          </Card>
        </div>
      )}
    </div>
  )
}
