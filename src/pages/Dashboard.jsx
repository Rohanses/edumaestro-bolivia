import { useEffect, useMemo, useState } from 'react'
import { orientacionDe } from '../lib/formatoPreferido.js'
import { Link } from 'react-router-dom'
import { useAuth } from '../hooks/useAuth.js'
import { usePDC } from '../hooks/usePDC.js'
import Badge from '../components/ui/Badge.jsx'
import Button from '../components/ui/Button.jsx'
import Card from '../components/ui/Card.jsx'
import PDCCard from '../components/PDCCard.jsx'
import { Avatar } from '../components/FotoPerfil.jsx'
import ProgresoPerfil from '../components/ProgresoPerfil.jsx'
import { creditosDe, esIlimitado, puedeGenerar } from '../lib/planes.js'
import AvisoActivar from '../components/AvisoActivar.jsx'
import HoyEnInicio from '../components/HoyEnInicio.jsx'
import AvisoGraciasFundador from '../components/AvisoGraciasFundador.jsx'
import { formatoGuardadoAlDocumento } from '../lib/formatoGuardado.js'
import { areasDePDC, nombreTrimestre, proximoPDC } from '../lib/misPDC.js'
import { useAbrirSiguientePDC } from '../hooks/useAbrirSiguientePDC.js'
import { listarBorradores } from '../lib/pdcBorradoresQueries.js'
import { borradoresVigentes, hayBorradorDe } from '../lib/borradoresVigentes.js'
import { restaurarBorradorDeCuenta } from '../lib/borradorNuevoPDC.js'
import { useNavigate } from 'react-router-dom'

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

// Íconos de los accesos rápidos (trazo, heredan el color del contenedor).
const ICONOS = {
  mas: <path strokeLinecap="round" strokeLinejoin="round" d="M12 4.5v15m7.5-7.5h-15" />,
  cuaderno: (
    <path
      strokeLinecap="round"
      strokeLinejoin="round"
      d="M9 12h3.75M9 15h3.75M9 18h3.75m3 .75H18a2.25 2.25 0 0 0 2.25-2.25V6.108c0-1.135-.845-2.098-1.976-2.192a48.424 48.424 0 0 0-1.123-.08m-5.801 0c-.065.21-.1.433-.1.664 0 .414.336.75.75.75h4.5a.75.75 0 0 0 .75-.75 2.25 2.25 0 0 0-.1-.664m-5.8 0A2.251 2.251 0 0 1 13.5 2.25H15c1.012 0 1.867.668 2.15 1.586m-5.8 0c-.376.023-.75.05-1.124.08C9.095 4.01 8.25 4.973 8.25 6.108V8.25m0 0H4.875c-.621 0-1.125.504-1.125 1.125v11.25c0 .621.504 1.125 1.125 1.125h9.75c.621 0 1.125-.504 1.125-1.125V9.375c0-.621-.504-1.125-1.125-1.125H8.25Z"
    />
  ),
  libro: (
    <path
      strokeLinecap="round"
      strokeLinejoin="round"
      d="M12 6.042A8.967 8.967 0 0 0 6 3.75c-1.052 0-2.062.18-3 .512v14.25A8.987 8.987 0 0 1 6 18c2.305 0 4.408.867 6 2.292m0-14.25a8.966 8.966 0 0 1 6-2.292c1.052 0 2.062.18 3 .512v14.25A8.987 8.987 0 0 0 18 18a8.967 8.967 0 0 0-6 2.292m0-14.25v14.25"
    />
  ),
  play: (
    <path
      strokeLinecap="round"
      strokeLinejoin="round"
      d="M21 12a9 9 0 1 1-18 0 9 9 0 0 1 18 0Zm-12.5-3.6 6 3.6-6 3.6V8.4Z"
    />
  ),
}

/** Tarjeta de acceso rápido del Inicio. `destacada` = acción principal. */
function TarjetaAccion({ to, titulo, descripcion, icono, destacada = false, ...rest }) {
  return (
    <Link
      to={to}
      className={`flex items-start gap-3 rounded-2xl border p-4 transition-all duration-200 hover:-translate-y-0.5 hover:shadow-md ${
        destacada
          ? 'btn-grad border-transparent text-white shadow-sm'
          : 'border-border bg-card text-slate-800 hover:border-primary/50'
      }`}
      {...rest}
    >
      <span
        className={`flex h-10 w-10 shrink-0 items-center justify-center rounded-xl ${
          destacada ? 'bg-white/20' : 'bg-primary/10 text-primary'
        }`}
      >
        <svg
          className="h-5 w-5"
          fill="none"
          viewBox="0 0 24 24"
          stroke="currentColor"
          strokeWidth={1.8}
        >
          {icono}
        </svg>
      </span>
      <span className="min-w-0">
        <span className="block text-sm font-semibold">{titulo}</span>
        <span
          className={`block text-xs leading-snug ${destacada ? 'text-white/80' : 'text-slate-500'}`}
        >
          {descripcion}
        </span>
      </span>
    </Link>
  )
}

export default function Dashboard() {
  const { user, profile, identidad } = useAuth()
  const { pdcs, loading, fetchPDCs } = usePDC()
  const abrirSiguientePDC = useAbrirSiguientePDC()
  const navigate = useNavigate()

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

  // Lo primero que ve quien ya trabaja con la app: el PDC que le falta. Antes el
  // Inicio mostraba las mismas cuatro tarjetas a quien llegaba por primera vez y
  // a quien ya llevaba el trimestre a medias.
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

  return (
    <div className="space-y-5">
      {/* Cabecera personal: foto + saludo + créditos */}
      <header className="flex items-center gap-3">
        <Link to="/perfil" title="Mi perfil" className="shrink-0">
          <Avatar
            url={identidad?.avatar_url}
            nombre={identidad?.nombre_completo}
            email={identidad?.email}
            size={52}
          />
        </Link>
        <div className="min-w-0 flex-1">
          <h1 className="truncate text-xl font-semibold text-slate-900">Hola, {nombre} 👋</h1>
          <p className="truncate text-sm text-slate-500">
            {identidad?.unidad_educativa || 'Este es tu espacio de trabajo'}
          </p>
        </div>
        <Link to="/suscripcion" title="Mis créditos" className="shrink-0">
          <Badge variant={ilimitado ? 'green' : creditos > 0 ? 'amber' : 'gray'}>
            {ilimitado ? 'Ilimitado' : `⚡ ${creditos}`}
          </Badge>
        </Link>
      </header>

      {/* Empujón para completar el perfil (se oculta solo cuando está al 100%) */}
      <ProgresoPerfil compacto />

      <AvisoGraciasFundador profile={profile} />

      {/* Sin créditos ni plan vigente: no puede generar hasta recargar. */}
      {!puedeGenerar(profile) && <AvisoActivar variant="banner" />}

      {/* Antes que nada, lo que quedó a medias: es trabajo ya hecho que se
          pierde si no se ve al entrar. */}
      {aMedias.map((b) => {
        const d = b.payload?.datos ?? {}
        const areas = (b.payload?.pdc?.areas ?? []).map((a) => a.area).filter(Boolean)
        return (
          <Card key={b.id} className="border-amber-300 bg-amber-50 p-4">
            <p className="text-xs font-semibold uppercase tracking-wide text-amber-700">
              Lo dejaste a medias
            </p>
            <p className="text-base font-semibold text-slate-900">
              {areas[0] ?? 'Tu PDC'}
              {areas.length > 1 ? ` +${areas.length - 1}` : ''}
            </p>
            <p className="text-sm text-slate-600">
              {[
                d.anios?.length
                  ? `Multigrado ${d.anios.join(', ')}`
                  : d.grado && `${d.grado}${d.paralelo ? ` ${d.paralelo}` : ''}`,
                d.trimestre && nombreTrimestre(d.trimestre),
                d.num_pdc && `PDC ${d.num_pdc}`,
              ]
                .filter(Boolean)
                .join(' · ')}
            </p>
            <Button className="mt-3 w-full sm:w-auto" onClick={() => seguirBorrador(b)}>
              Seguir donde lo dejé →
            </Button>
          </Card>
        )
      })}

      {/* Lo del día primero: al abrir la app, a pasar lista (ver lib/resumenHoy.js). */}
      <HoyEnInicio userId={profile?.id ?? user?.id} />

      {toca && (
        <Card className="flex flex-wrap items-center justify-between gap-3 border-primary/30 bg-primary/5 p-4">
          <div className="min-w-0">
            <p className="text-xs font-semibold uppercase tracking-wide text-primary">Te toca</p>
            <p className="text-base font-semibold text-slate-900">
              PDC {toca.siguiente.datos.num_pdc} de {areasDePDC(toca.fila.pdcs[0]).join(', ')}
            </p>
            <p className="text-sm text-slate-500">
              {toca.fila.grado} · {nombreTrimestre(toca.siguiente.datos.trimestre)} · con tus datos
              y adaptaciones ya puestos
            </p>
          </div>
          <Button
            onClick={() =>
              abrirSiguientePDC(toca.siguiente, { desde: 'inicio', nivel: toca.fila.nivel })
            }
          >
            Crear PDC {toca.siguiente.datos.num_pdc} →
          </Button>
        </Card>
      )}

      {/* Las dos cosas que el maestro viene a hacer. Antes eran cuatro tarjetas
          del mismo tamaño —biblioteca y tutoriales incluidos— y en el celular
          empujaban abajo lo importante; ahora ésas viven en el menú. */}
      <section>
        <h2 className="sr-only">Herramientas</h2>
        <div className="grid gap-3 sm:grid-cols-2">
          <TarjetaAccion
            to="/nuevo-pdc"
            titulo="Crear PDC"
            descripcion="Armas tu plan y lo descargas en Word. Guardar no cuesta créditos."
            icono={ICONOS.mas}
            destacada
            data-tour="crear-pdc"
          />
          <TarjetaAccion
            to="/cuaderno"
            titulo="Cuaderno pedagógico"
            descripcion="Tu lista, tu horario, la asistencia y las notas."
            icono={ICONOS.cuaderno}
          />
        </div>
        <div className="mt-1 flex flex-wrap gap-x-5 text-sm">
          <Link
            to="/biblioteca"
            className="inline-block py-2 font-medium text-primary hover:underline"
          >
            Biblioteca de formatos →
          </Link>
          <Link
            to="/tutoriales"
            className="inline-block py-2 font-medium text-primary hover:underline"
          >
            Guías y tutoriales →
          </Link>
        </div>
      </section>

      <section>
        <div className="mb-3 flex items-center justify-between">
          <h2 className="text-sm font-semibold text-slate-700">Tus últimos PDC</h2>
          {pdcs.length > 0 && (
            <Link
              to="/historial"
              className="inline-block py-2 text-sm font-medium text-primary hover:underline"
            >
              Ver todos en Mis PDC →
            </Link>
          )}
        </div>

        {loading ? (
          <div className="grid grid-cols-1 sm:grid-cols-2 gap-3">
            {[1, 2, 3, 4].map((i) => (
              <Card key={i} className="h-32 animate-pulse bg-slate-100" />
            ))}
          </div>
        ) : pdcs.length === 0 ? (
          <Card className="p-10 text-center">
            <div className="mx-auto mb-4 flex h-16 w-16 items-center justify-center rounded-2xl bg-primary/10">
              <svg
                className="h-8 w-8 text-primary"
                fill="none"
                viewBox="0 0 24 24"
                stroke="currentColor"
                strokeWidth={1.5}
              >
                <path
                  strokeLinecap="round"
                  strokeLinejoin="round"
                  d="M19.5 14.25v-2.625a3.375 3.375 0 0 0-3.375-3.375h-1.5A1.125 1.125 0 0 1 13.5 7.125v-1.5a3.375 3.375 0 0 0-3.375-3.375H8.25m0 12.75h7.5m-7.5 3H12M10.5 2.25H5.625c-.621 0-1.125.504-1.125 1.125v17.25c0 .621.504 1.125 1.125 1.125h12.75c.621 0 1.125-.504 1.125-1.125V11.25a9 9 0 0 0-9-9Z"
                />
              </svg>
            </div>
            <h3 className="font-semibold text-slate-900 mb-1">Crea tu primer PDC en minutos</h3>
            <p className="text-sm text-slate-500 mb-5">Así de simple:</p>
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
          <div className="grid grid-cols-1 sm:grid-cols-2 gap-3">
            {pdcs.slice(0, 4).map((pdc) => (
              <PDCCard key={pdc.id} pdc={pdc} onDownload={descargarPDCGuardado} />
            ))}
          </div>
        )}
      </section>
    </div>
  )
}
