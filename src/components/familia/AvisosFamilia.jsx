import { useEffect, useState } from 'react'
import { supabase } from '../../lib/supabase.js'
import {
  HORAS_AVISO,
  activarAvisos,
  apagarAvisos,
  avisosSoportados,
  clavePublica,
  etiquetaHora,
  suscripcionActual,
} from '../../lib/avisosPush.js'

/**
 * «🔔 ¿Les recordamos jugar?» en Papá y mamá (propuesta 2 de nuevas
 * tecnologías, 28-12-2026). Un aviso al día, a la hora que elija la familia, y
 * sólo si ese día todavía no jugaron. No aparece si el celular no recibe
 * avisos o si el servidor todavía no los tiene listos.
 */
export default function AvisosFamilia({ nombres = '' }) {
  // null cargando · 'oculto' · 'apagado' · 'activo' · 'negado'
  const [estado, setEstado] = useState(null)
  const [hora, setHora] = useState(18)
  const [ocupado, setOcupado] = useState(false)
  const [fallo, setFallo] = useState(false)

  useEffect(() => {
    let vivo = true
    ;(async () => {
      if (!avisosSoportados()) return 'oculto'
      if (!(await clavePublica(supabase))) return 'oculto'
      if (window.Notification.permission === 'denied') return 'negado'
      const sub = await suscripcionActual()
      if (!sub) return 'apagado'
      const { data } = await supabase
        .from('push_suscripciones')
        .select('hora, activa')
        .eq('endpoint', sub.endpoint)
        .maybeSingle()
      if (data?.hora != null && vivo) setHora(data.hora)
      return data?.activa ? 'activo' : 'apagado'
    })()
      .then((e) => vivo && setEstado(e))
      .catch(() => vivo && setEstado('oculto'))
    return () => {
      vivo = false
    }
  }, [])

  if (!estado || estado === 'oculto') return null

  const activar = async (h = hora) => {
    setOcupado(true)
    setFallo(false)
    try {
      const r = await activarAvisos(supabase, h)
      setEstado(r === 'ok' ? 'activo' : r === 'negado' ? 'negado' : 'oculto')
    } catch {
      setFallo(true)
    } finally {
      setOcupado(false)
    }
  }
  const apagar = async () => {
    setOcupado(true)
    try {
      await apagarAvisos(supabase)
      setEstado('apagado')
    } catch {
      setFallo(true)
    } finally {
      setOcupado(false)
    }
  }

  return (
    <section className="flex flex-col gap-2 rounded-2xl bg-card p-4 shadow-sm">
      <p className="font-display text-[15px] font-extrabold text-slate-900">
        🔔 {estado === 'activo' ? 'Avisos activados' : '¿Les recordamos jugar?'}
      </p>
      {estado === 'negado' ? (
        <p className="text-sm text-slate-600">
          Este celular tiene los avisos bloqueados para CHISPA. Para recibirlos, abra los ajustes
          del navegador, busque chispa.pdcfaster.com y permita las notificaciones.
        </p>
      ) : (
        <>
          <p className="text-sm text-slate-600">
            {estado === 'activo'
              ? `Le avisamos a las ${etiquetaHora(hora)} los días que todavía no jugaron${
                  nombres ? ` con ${nombres}` : ''
                }. Un solo aviso al día.`
              : 'Un aviso al día en este celular, a la hora que elija, sólo los días que todavía no jugaron. Puede apagarlo cuando quiera.'}
          </p>
          <div className="flex flex-wrap items-center gap-2">
            <label className="flex items-center gap-2 text-sm text-slate-700">
              Hora
              <select
                className="rounded-lg border border-slate-200 bg-surface px-2 py-1.5 text-sm"
                value={hora}
                disabled={ocupado}
                onChange={(e) => {
                  const h = Number(e.target.value)
                  setHora(h)
                  if (estado === 'activo') activar(h)
                }}
              >
                {HORAS_AVISO.map((h) => (
                  <option key={h} value={h}>
                    {etiquetaHora(h)}
                  </option>
                ))}
              </select>
            </label>
            {estado === 'activo' ? (
              <button
                type="button"
                className="rounded-xl px-3 py-2 text-sm font-bold text-slate-500 underline"
                disabled={ocupado}
                onClick={apagar}
              >
                Apagar avisos
              </button>
            ) : (
              <button
                type="button"
                className="rounded-xl bg-primary px-4 py-2 text-sm font-bold text-white disabled:opacity-60"
                disabled={ocupado}
                onClick={() => activar()}
              >
                Activar avisos
              </button>
            )}
          </div>
        </>
      )}
      {fallo ? (
        <p className="text-sm text-danger">
          No se pudo guardar. Revise su internet e intente otra vez.
        </p>
      ) : null}
    </section>
  )
}
