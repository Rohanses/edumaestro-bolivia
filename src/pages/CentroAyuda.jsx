import { useEffect, useState } from 'react'
import { useTour } from '../hooks/tourContext.js'
import { useAyuda } from '../hooks/ayudaContext.js'
import {
  ESTADOS_REPORTE,
  TIPOS_SUGERENCIA,
  fetchHiloReporte,
  fetchMisReportes,
  marcarReporteLeido,
  responderReporte,
} from '../lib/sugerenciasQueries.js'
import { formatoFecha } from '../lib/planes.js'
import { hrefContactoAdmin } from '../constants/legal.js'
import Card from '../components/ui/Card.jsx'
import Badge from '../components/ui/Badge.jsx'
import Button from '../components/ui/Button.jsx'
import { useToast } from '../components/ui/Toast.jsx'
import { AccesoRedondo, CabeceraAzul } from '../components/DisenoH.jsx'
import { ICONOS } from '../components/iconosH.jsx'
import { traducirError } from '../lib/traducirError.js'

/**
 * Lo ya corregido, en la propia pantalla de ayuda.
 *
 * POR QUÉ. Lo que hace que un maestro escriba la segunda vez es haber visto que
 * la primera sirvió. Esta lista es corta y se mantiene a mano a propósito: en
 * cuanto se automatice desde los commits dejará de estar escrita para maestros.
 */
const YA_CORREGIDO = [
  {
    fecha: '2026-09-01',
    texto:
      'Los planes de CEA ya se descargan: decían «descargando» y el archivo no aparecía nunca.',
  },
  {
    fecha: '2026-09-01',
    texto:
      'Los módulos de CEA salen con sus contenidos mínimos y su objetivo holístico, que salían en blanco.',
  },
  {
    fecha: '2026-08-31',
    texto: 'Los créditos entran al instante al subir el comprobante, sin esperar la revisión.',
  },
  {
    fecha: '2026-08-27',
    texto: 'Se arregló el botón de descarga en el celular: tres de cada cuatro fallaban ahí.',
  },
]

export default function CentroAyuda() {
  const { abrirAyuda } = useAyuda()
  const { iniciar } = useTour()
  const { toast } = useToast()
  const [reportes, setReportes] = useState(null)
  const [abierto, setAbierto] = useState(null) // id del reporte desplegado
  const [hilo, setHilo] = useState([])
  const [respuesta, setRespuesta] = useState('')
  const [enviando, setEnviando] = useState(false)
  const [version, setVersion] = useState(0)

  useEffect(() => {
    fetchMisReportes()
      .then(setReportes)
      .catch(() => setReportes([]))
  }, [version])

  const abrirHilo = async (r) => {
    if (abierto === r.id) {
      setAbierto(null)
      return
    }
    setAbierto(r.id)
    setHilo(await fetchHiloReporte(r.id))
    // Al abrirlo se apaga el aviso de la cabecera: ya lo leyó.
    if (tieneRespuestaNueva(r)) {
      await marcarReporteLeido(r.id)
      setVersion((v) => v + 1)
    }
  }

  const enviarRespuesta = async (id) => {
    if (!respuesta.trim() || enviando) return
    setEnviando(true)
    try {
      await responderReporte(id, respuesta)
      setRespuesta('')
      setHilo(await fetchHiloReporte(id))
      toast('Enviado. Seguimos el hilo aquí mismo.')
    } catch (e) {
      toast(traducirError(e), 'error')
    } finally {
      setEnviando(false)
    }
  }

  return (
    <div className="chat-buho -mx-4 -mt-6 min-h-[calc(100vh-3rem)] space-y-5 px-4 pb-8 pt-4 md:mx-0 md:mt-0 md:rounded-3xl md:px-6">
      <CabeceraAzul
        buho
        titulo="Ayuda"
        subtitulo="Aprende a usar la app o escríbenos si algo no funciona. Te respondemos aquí mismo."
      />

      {/* Los tutoriales tenían su propia entrada en el menú; ahora se llega desde
          aquí, que es donde busca quien no sabe cómo hacer algo. */}
      <section className="relative grid grid-cols-4 gap-1 rounded-3xl border border-border bg-card px-2 py-4 shadow-[var(--glass-shadow)] sm:px-6">
        <AccesoRedondo
          to="/tutoriales"
          etiqueta="Videos"
          icono={ICONOS.play}
          tono="bg-primary/10 text-primary"
        />
        <AccesoRedondo
          onClick={() => iniciar('pdc')}
          etiqueta="Guía en vivo"
          icono={ICONOS.brujula}
          tono="bg-success/15 text-success"
        />
        <AccesoRedondo
          onClick={() => abrirAyuda({ tipo: 'problema' })}
          etiqueta="Algo no funciona"
          icono={ICONOS.alerta}
          tono="bg-danger/10 text-danger"
        />
        <AccesoRedondo
          onClick={() => abrirAyuda({ tipo: 'sugerencia' })}
          etiqueta="Sugerir una idea"
          icono={ICONOS.foco}
          tono="bg-accent-soft text-accent-strong"
        />
      </section>

      {/* Mis reportes */}
      <Card className="p-5">
        <h2 className="mb-2 text-base font-bold text-slate-900">Mis mensajes</h2>
        {!reportes ? (
          <div className="h-24 animate-pulse rounded-xl bg-slate-100" />
        ) : reportes.length === 0 ? (
          <p className="py-3 text-sm text-slate-500">
            Todavía no nos has escrito. Cuando lo hagas, la respuesta del equipo aparece aquí.
          </p>
        ) : (
          reportes.map((r) => {
            const estado = ESTADOS_REPORTE[r.estado] ?? ESTADOS_REPORTE.nuevo
            const nueva = tieneRespuestaNueva(r)
            return (
              <div
                key={r.id}
                className={`-mx-2 border-t border-border px-2 py-3 first-of-type:border-t-0 ${
                  nueva ? 'rounded-xl bg-primary/5' : ''
                }`}
              >
                <button
                  type="button"
                  onClick={() => abrirHilo(r)}
                  className="flex w-full items-start justify-between gap-3 text-left"
                >
                  <div className="min-w-0">
                    <p className="text-xs text-slate-500">
                      {TIPOS_SUGERENCIA[r.tipo] ?? r.tipo} ·{' '}
                      {formatoFecha(r.created_at?.slice(0, 10))}
                    </p>
                    <p className="truncate text-sm text-slate-700">{r.mensaje}</p>
                  </div>
                  <div className="flex shrink-0 flex-col items-end gap-1">
                    <Badge variant={estado.variant}>{estado.etiqueta}</Badge>
                    {nueva && (
                      <span className="text-[11px] font-semibold text-primary">
                        Respuesta nueva
                      </span>
                    )}
                  </div>
                </button>

                {abierto === r.id && (
                  <div className="mt-3 space-y-2 border-t border-border pt-3">
                    <Mensaje texto={r.mensaje} deEquipo={false} fecha={r.created_at} />
                    {hilo.map((m) => (
                      <Mensaje
                        key={m.id}
                        texto={m.mensaje}
                        deEquipo={m.es_admin}
                        fecha={m.created_at}
                      />
                    ))}
                    <div className="flex gap-2 pt-1">
                      <input
                        value={respuesta}
                        onChange={(e) => setRespuesta(e.target.value)}
                        placeholder="Escribe tu respuesta…"
                        className="min-w-0 flex-1 rounded-xl border border-border bg-card px-3 py-2 text-sm focus:border-primary focus:outline-none focus:ring-2 focus:ring-primary/40"
                      />
                      <Button
                        onClick={() => enviarRespuesta(r.id)}
                        loading={enviando}
                        disabled={!respuesta.trim()}
                      >
                        Enviar
                      </Button>
                    </div>
                  </div>
                )}
              </div>
            )
          })
        )}
      </Card>

      {/* Lo ya corregido: la prueba de que escribir sirve. */}
      <Card className="p-5">
        <h2 className="mb-3 text-base font-bold text-slate-900">✅ Ya corregido</h2>
        <ul className="space-y-2">
          {YA_CORREGIDO.map((m) => (
            <li key={m.texto} className="flex gap-2 text-sm text-slate-600">
              <span className="shrink-0 text-xs text-slate-400">{formatoFecha(m.fecha)}</span>
              <span>{m.texto}</span>
            </li>
          ))}
        </ul>
      </Card>

      <p className="text-center text-xs text-slate-500">
        ¿Prefieres WhatsApp?{' '}
        <a
          href={hrefContactoAdmin('Hola, tengo una consulta sobre PDCFast Bolivia.')}
          target="_blank"
          rel="noopener noreferrer"
          className="inline-block py-1.5 font-medium text-primary hover:underline"
        >
          Escríbenos por chat →
        </a>
      </p>
    </div>
  )
}

/** ¿Hay respuesta del equipo posterior a la última vez que el maestro miró? */
function tieneRespuestaNueva(r) {
  if (!r?.ultima_respuesta_at) return false
  return !r.leido_por_maestro_at || r.ultima_respuesta_at > r.leido_por_maestro_at
}

function Mensaje({ texto, deEquipo, fecha }) {
  return (
    <div
      className={`rounded-xl px-3 py-2 text-sm ${
        deEquipo
          ? 'border border-primary/30 bg-primary/5 text-slate-700'
          : 'bg-surface text-slate-600'
      }`}
    >
      <p className="mb-0.5 text-[11px] font-semibold text-slate-500">
        {deEquipo ? 'PDCFast' : 'Tú'} · {formatoFecha(fecha?.slice(0, 10))}
      </p>
      <p className="whitespace-pre-wrap">{texto}</p>
    </div>
  )
}
