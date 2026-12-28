import { useCallback, useEffect, useRef, useState } from 'react'
import { reconocedor } from '../../../lib/juegosFamilia/patio/escucha.js'

/**
 * El micrófono del cronómetro lector. Chrome en Android corta el
 * reconocimiento cada vez que el niño hace una pausa larga, así que mientras
 * siga «escuchando» se vuelve a encender solo, y lo ya entendido se guarda.
 *
 * Devuelve `oido` (todo lo entendido hasta ahora), `escuchando`, `error`
 * ('permiso' si negaron el micrófono, 'otro' si el servicio falló) y
 * empezar/parar.
 */
export function useEscucha() {
  const Rec = reconocedor()
  const [oido, setOido] = useState('')
  const [escuchando, setEscuchando] = useState(false)
  const [error, setError] = useState(null)
  const rec = useRef(null)
  const activo = useRef(false)
  const finales = useRef('')

  const parar = useCallback(() => {
    activo.current = false
    setEscuchando(false)
    try {
      rec.current?.stop()
    } catch {
      /* ya estaba parado */
    }
  }, [])

  const empezar = useCallback(() => {
    if (!Rec) return
    finales.current = ''
    setOido('')
    setError(null)
    activo.current = true
    setEscuchando(true)
    const encender = () => {
      if (!activo.current) return
      const r = new Rec()
      // Español de Bolivia; si el servicio no lo tiene, usa el español general.
      r.lang = 'es-BO'
      r.continuous = true
      r.interimResults = true
      r.maxAlternatives = 1
      r.onresult = (e) => {
        let parcial = ''
        for (let i = e.resultIndex; i < e.results.length; i++) {
          const t = e.results[i][0]?.transcript ?? ''
          if (e.results[i].isFinal) finales.current += ' ' + t
          else parcial += ' ' + t
        }
        setOido((finales.current + ' ' + parcial).trim())
      }
      r.onerror = (e) => {
        if (e.error === 'no-speech' || e.error === 'aborted') return
        activo.current = false
        setEscuchando(false)
        setError(
          e.error === 'not-allowed' || e.error === 'service-not-allowed' ? 'permiso' : 'otro',
        )
      }
      r.onend = encender
      rec.current = r
      try {
        r.start()
      } catch {
        activo.current = false
        setEscuchando(false)
        setError('otro')
      }
    }
    encender()
  }, [Rec])

  useEffect(() => () => parar(), [parar])

  return { disponible: Boolean(Rec), oido, escuchando, error, empezar, parar }
}
