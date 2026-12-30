import { Buho } from '../components/buho/Buho.jsx'
import { useState } from 'react'
import Card from '../components/ui/Card.jsx'
import Modal from '../components/ui/Modal.jsx'
import Button from '../components/ui/Button.jsx'
import { useCarga } from '../hooks/useCarga.js'
import { useTour } from '../hooks/tourContext.js'
import {
  fetchTutoriales,
  etiquetaSeccion,
  urlEmbed,
  urlMiniatura,
} from '../lib/tutorialesQueries.js'

/**
 * Tutoriales en video: ayuda para el docente. Los videos son de YouTube y se
 * reproducen embebidos dentro de un modal (no se sale de la app).
 */
export default function Tutoriales() {
  const { iniciar } = useTour()
  const { data: filas, error, loading } = useCarga('tutoriales', fetchTutoriales)
  const [viendo, setViendo] = useState(null)

  // Agrupar por sección conservando el orden que trae la consulta.
  const secciones = []
  for (const t of filas ?? []) {
    let grupo = secciones.find((s) => s.id === t.seccion)
    if (!grupo) {
      grupo = { id: t.seccion, items: [] }
      secciones.push(grupo)
    }
    grupo.items.push(t)
  }

  return (
    <div className="chat-buho -mx-4 -mt-6 min-h-[calc(100vh-3rem)] space-y-4 px-4 pb-8 pt-4 md:mx-0 md:mt-0 md:rounded-3xl md:px-6">
      <div className="flex items-end gap-2">
        <Buho tamano={52} />
        <div className="burbuja-del-buho min-w-0 px-4 py-2.5">
          <h1 className="buho-tinta text-xl font-extrabold">Tutoriales y ayuda</h1>
          <p className="text-sm text-slate-500">
            Videos cortos para aprovechar la plataforma paso a paso.
          </p>
        </div>
      </div>

      {/* La guía en vivo complementa a los videos */}
      <Card className="flex flex-wrap items-center justify-between gap-3 p-4">
        <div className="min-w-0">
          <p className="text-sm font-semibold text-slate-800">¿Prefieres una guía interactiva?</p>
          <p className="text-xs text-slate-500">
            Te acompañamos dentro de la app para armar y descargar tu primer PDC.
          </p>
        </div>
        <Button variant="secondary" onClick={() => iniciar('pdc')}>
          Iniciar la guía
        </Button>
      </Card>

      {error && <Card className="p-4 text-sm text-danger">No se pudieron cargar los videos.</Card>}
      {loading && <Card className="p-4 text-sm text-slate-500">Cargando tutoriales…</Card>}

      {!loading && !error && secciones.length === 0 && (
        <div className="rounded-2xl border-2 border-dashed border-border bg-surface p-8 text-center">
          <p className="text-2xl" aria-hidden="true">
            🎬
          </p>
          <p className="mt-1 text-sm text-slate-600">Todavía no hay tutoriales publicados.</p>
          <p className="text-xs text-slate-400">Muy pronto subiremos videos de ayuda.</p>
        </div>
      )}

      {secciones.map((s) => (
        <section key={s.id} className="space-y-2">
          <h2 className="px-1 text-xs font-semibold uppercase tracking-wide text-slate-400">
            {etiquetaSeccion(s.id)}
          </h2>
          <div className="grid gap-3 sm:grid-cols-2">
            {s.items.map((t) => (
              <button
                key={t.id}
                type="button"
                onClick={() => setViendo(t)}
                className="group overflow-hidden rounded-2xl border border-border bg-card text-left transition-colors hover:border-primary"
              >
                <div className="relative aspect-video w-full overflow-hidden bg-slate-100">
                  <img
                    src={urlMiniatura(t.youtube_id)}
                    alt=""
                    loading="lazy"
                    className="h-full w-full object-cover"
                  />
                  <span className="absolute inset-0 flex items-center justify-center">
                    <span className="rounded-full bg-black/60 px-3 py-1.5 text-sm text-white transition-transform group-hover:scale-110">
                      ▶
                    </span>
                  </span>
                </div>
                <div className="p-3">
                  <p className="text-sm font-semibold text-slate-800">{t.titulo}</p>
                  {t.descripcion && (
                    <p className="line-clamp-2 text-xs text-slate-500">{t.descripcion}</p>
                  )}
                </div>
              </button>
            ))}
          </div>
        </section>
      ))}

      <Modal open={!!viendo} onClose={() => setViendo(null)} title={viendo?.titulo ?? ''} size="xl">
        {viendo && (
          <div className="space-y-2">
            <div className="aspect-video w-full overflow-hidden rounded-xl bg-black">
              <iframe
                src={urlEmbed(viendo.youtube_id)}
                title={viendo.titulo}
                allow="accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture"
                allowFullScreen
                className="h-full w-full"
              />
            </div>
            {viendo.descripcion && <p className="text-sm text-slate-600">{viendo.descripcion}</p>}
          </div>
        )}
      </Modal>
    </div>
  )
}
