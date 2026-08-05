import { useEffect } from 'react'
import { Link } from 'react-router-dom'
import { useAuth } from '../hooks/useAuth.js'
import { usePDC } from '../hooks/usePDC.js'
import Logo from '../components/Logo.jsx'
import Badge from '../components/ui/Badge.jsx'
import Button from '../components/ui/Button.jsx'
import Card from '../components/ui/Card.jsx'
import PDCCard from '../components/PDCCard.jsx'
import { creditosDe, esIlimitado, puedeGenerar } from '../lib/planes.js'
import AvisoActivar from '../components/AvisoActivar.jsx'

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
  }
}

export async function descargarPDCGuardado(pdc) {
  // PDC modular multigrado: su payload completo vive en pdc_areas.modular y usa
  // su propio generador (parrilla años × semanas, A4 apaisado).
  if (pdc.nivel === 'Especial' && pdc.pdc_areas?.especial) {
    const { generarYDescargarDocxEspecial } = await import('../lib/docxGeneratorEspecial.js')
    return generarYDescargarDocxEspecial(pdc.pdc_areas.especial)
  }
  if (pdc.nivel === 'Modular' && pdc.pdc_areas?.modular) {
    const { generarYDescargarDocxModular } = await import('../lib/docxGeneratorModular.js')
    return generarYDescargarDocxModular(pdc.pdc_areas.modular)
  }
  const { generarYDescargarDocx } = await import('../lib/docxGenerator.js')
  return generarYDescargarDocx(await pdcGuardadoAFormato(pdc))
}

export default function Dashboard() {
  const { profile } = useAuth()
  const { pdcs, loading, fetchPDCs } = usePDC()

  useEffect(() => {
    fetchPDCs({ limit: 6 })
  }, [fetchPDCs])

  const ilimitado = esIlimitado(profile)
  const creditos = creditosDe(profile)

  return (
    <div className="space-y-5">
      {/* Header */}
      <header className="flex items-center justify-between">
        <div className="flex items-center gap-3 md:hidden">
          <Logo size={36} />
        </div>
        <div>
          <h1 className="text-xl font-semibold text-slate-900">
            Hola, {profile?.nombre_completo?.split(' ')[0] || 'docente'} 👋
          </h1>
          <p className="text-sm text-slate-500">Tus planes de desarrollo curricular</p>
        </div>
        <Link to="/suscripcion" title="Mis créditos">
          <Badge variant={ilimitado ? 'green' : creditos > 0 ? 'amber' : 'gray'}>
            {ilimitado ? 'Ilimitado' : `⚡ ${creditos} crédito${creditos === 1 ? '' : 's'}`}
          </Badge>
        </Link>
      </header>

      <Link to="/nuevo-pdc" className="block">
        <Button size="lg" className="w-full" data-tour="crear-pdc">
          <svg
            className="h-5 w-5"
            fill="none"
            viewBox="0 0 24 24"
            stroke="currentColor"
            strokeWidth={2}
          >
            <path strokeLinecap="round" strokeLinejoin="round" d="M12 4.5v15m7.5-7.5h-15" />
          </svg>
          Crear nuevo PDC
        </Button>
      </Link>

      {/* Sin créditos ni plan vigente: no puede generar hasta recargar. */}
      {!puedeGenerar(profile) && <AvisoActivar variant="banner" />}

      <section>
        <div className="mb-3 flex items-center justify-between">
          <h2 className="text-sm font-semibold text-slate-700">Últimos PDCs</h2>
          {pdcs.length > 0 && (
            <Link to="/historial" className="text-sm font-medium text-primary hover:underline">
              Ver todo el historial →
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
            {pdcs.map((pdc) => (
              <PDCCard key={pdc.id} pdc={pdc} onDownload={descargarPDCGuardado} />
            ))}
          </div>
        )}
      </section>
    </div>
  )
}
