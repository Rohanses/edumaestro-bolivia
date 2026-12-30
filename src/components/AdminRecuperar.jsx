import { useEffect, useState } from 'react'
import Card from './ui/Card.jsx'
import Badge from './ui/Badge.jsx'
import { useToast } from './ui/Toast.jsx'
import { fetchRecuperarMaestros, marcarContactado } from '../lib/adminQueries.js'
import { agruparPorMotivo, enlaceRecuperar, mensajeRecuperar } from '../lib/recuperarMaestros.js'

/** «hace 3 semanas», para ver de un vistazo cuánto lleva sin entrar. */
function haceCuanto(iso) {
  if (!iso) return '—'
  const dias = Math.floor((Date.now() - new Date(iso).getTime()) / 86400000)
  if (dias <= 0) return 'hoy'
  if (dias === 1) return 'ayer'
  if (dias < 14) return `hace ${dias} días`
  if (dias < 60) return `hace ${Math.floor(dias / 7)} semanas`
  return `hace ${Math.floor(dias / 30)} meses`
}

/**
 * /admin → Recuperar (29-12-2026): la lista de la semana de maestros que se
 * fueron, agrupada por motivo, con el mensaje de WhatsApp ya escrito. El dueño
 * lo manda él mismo y marca «Ya le escribí»: así no sale en la lista otros
 * 30 días y no recibe dos veces el mismo mensaje.
 */
export default function AdminRecuperar() {
  const { toast } = useToast()
  const [verEscritos, setVerEscritos] = useState(false)
  const [v, setV] = useState(0)
  const [estado, setEstado] = useState({ cargando: true })
  const [abierto, setAbierto] = useState(null)

  useEffect(() => {
    let vivo = true
    fetchRecuperarMaestros(verEscritos).then((r) => {
      if (vivo) setEstado({ ...r, cargando: false })
    })
    return () => {
      vivo = false
    }
  }, [verEscritos, v])

  const marcar = async (fila, deshacer = false) => {
    try {
      await marcarContactado(fila.id, fila.motivo, deshacer)
      toast(deshacer ? 'Marca quitada' : 'Listo: no vuelve a salir en 30 días')
      setEstado((e) => ({ ...e, cargando: true }))
      setV((x) => x + 1)
    } catch (e) {
      toast(e.message, 'error')
    }
  }

  const copiar = async (fila) => {
    try {
      await navigator.clipboard.writeText(mensajeRecuperar(fila))
      toast('Mensaje copiado')
    } catch {
      toast('No se pudo copiar', 'error')
    }
  }

  const grupos = agruparPorMotivo(estado.filas)

  return (
    <Card className="flex flex-col gap-4 p-5">
      <div className="flex flex-wrap items-start justify-between gap-2">
        <div>
          <h2 className="font-display text-lg font-extrabold text-slate-900">
            🔁 Recuperar maestros
          </h2>
          <p className="text-sm text-slate-500">
            Quién dejó de usar la app y por qué, con su mensaje de WhatsApp listo. Usted lo manda y
            toca «Ya le escribí»: así no vuelve a salir en 30 días. Conviene revisarla una vez por
            semana.
          </p>
        </div>
        <label className="flex items-center gap-2 text-sm text-slate-600">
          <input
            type="checkbox"
            checked={verEscritos}
            onChange={(e) => {
              setEstado((s) => ({ ...s, cargando: true }))
              setVerEscritos(e.target.checked)
            }}
          />
          Ver también a quienes ya les escribí
        </label>
      </div>

      {estado.cargando ? <p className="text-sm text-slate-500">Cargando…</p> : null}
      {estado.faltaMigracion ? (
        <p className="rounded-xl bg-surface p-3 text-sm text-slate-700">
          Falta el cambio en la base (migración 2026-12-29-recuperar-maestros.sql). Cuando se
          aplique, aquí aparece la lista.
        </p>
      ) : null}
      {estado.error ? <p className="text-sm text-danger">{estado.error}</p> : null}
      {!estado.cargando && !estado.faltaMigracion && !estado.error && !grupos.length ? (
        <p className="rounded-xl bg-success/10 p-3 text-sm text-slate-700">
          ✅ Nadie por recuperar esta semana.
        </p>
      ) : null}

      {grupos.map((g) => (
        <section key={g.clave} className="flex flex-col gap-2">
          <div>
            <h3 className="flex items-center gap-2 font-bold text-slate-800">
              {g.titulo} <Badge>{g.filas.length}</Badge>
            </h3>
            <p className="text-xs text-slate-500">{g.explica}</p>
          </div>
          <ul className="flex flex-col gap-2">
            {g.filas.map((f) => {
              const wa = enlaceRecuperar(f)
              const clave = `${g.clave}:${f.id}`
              return (
                <li key={f.id} className="rounded-xl border border-border p-3">
                  <div className="flex flex-wrap items-center justify-between gap-2">
                    <div className="min-w-0">
                      <p className="truncate font-semibold text-slate-800">
                        {f.nombre_completo || f.email}
                      </p>
                      <p className="truncate text-xs text-slate-500">
                        {[f.unidad_educativa, f.telefono || 'sin número', f.email]
                          .filter(Boolean)
                          .join(' · ')}
                      </p>
                      <p className="text-xs text-slate-500">
                        {f.pdcs_total} PDC · último uso {haceCuanto(f.ultimo_uso)} · ⚡ {f.creditos}
                        {f.creditos_comprados > 0 ? ` · compró ${f.creditos_comprados}` : ''}
                        {f.contactado ? ` · le escribió ${haceCuanto(f.contactado)}` : ''}
                      </p>
                    </div>
                    <div className="flex flex-wrap gap-1.5">
                      <a
                        href={wa.href}
                        target="_blank"
                        rel="noreferrer"
                        className="rounded-lg bg-success px-3 py-1.5 text-sm font-semibold text-white"
                        title={
                          wa.conNumero ? '' : 'No tiene número: WhatsApp le pide elegir el chat'
                        }
                      >
                        {wa.conNumero ? '💬 WhatsApp' : '💬 WhatsApp (elegir chat)'}
                      </a>
                      <button
                        type="button"
                        onClick={() => setAbierto(abierto === clave ? null : clave)}
                        className="rounded-lg bg-surface px-3 py-1.5 text-sm text-slate-700"
                      >
                        Ver mensaje
                      </button>
                      {f.contactado && verEscritos ? (
                        <button
                          type="button"
                          onClick={() => marcar(f, true)}
                          className="rounded-lg bg-surface px-3 py-1.5 text-sm text-slate-700"
                        >
                          Quitar marca
                        </button>
                      ) : (
                        <button
                          type="button"
                          onClick={() => marcar(f)}
                          className="rounded-lg border border-border px-3 py-1.5 text-sm font-semibold text-primary"
                        >
                          ✓ Ya le escribí
                        </button>
                      )}
                    </div>
                  </div>
                  {abierto === clave ? (
                    <div className="mt-2 flex flex-col gap-1.5">
                      <pre className="whitespace-pre-wrap rounded-lg bg-surface p-2 text-sm text-slate-700">
                        {mensajeRecuperar(f)}
                      </pre>
                      <button
                        type="button"
                        onClick={() => copiar(f)}
                        className="self-start text-sm font-semibold text-primary"
                      >
                        Copiar mensaje
                      </button>
                    </div>
                  ) : null}
                </li>
              )
            })}
          </ul>
        </section>
      ))}
    </Card>
  )
}
