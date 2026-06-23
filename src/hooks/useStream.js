import { useCallback, useRef, useState } from 'react'
import { generarPDC } from '../lib/claude.js'

/**
 * Consume el ReadableStream SSE de la Edge Function (formato Anthropic Messages API)
 * y expone { text, done, error, streaming, start, reset }.
 */
export function useStream() {
  const [text, setText] = useState('')
  const [done, setDone] = useState(false)
  const [error, setError] = useState(null)
  const [streaming, setStreaming] = useState(false)
  const abortRef = useRef(null)

  const reset = useCallback(() => {
    abortRef.current?.abort()
    setText('')
    setDone(false)
    setError(null)
    setStreaming(false)
  }, [])

  const start = useCallback(async (f) => {
    setText('')
    setDone(false)
    setError(null)
    setStreaming(true)
    abortRef.current = new AbortController()

    try {
      const res = await generarPDC(f)
      const reader = res.body.getReader()
      const decoder = new TextDecoder()
      let buffer = ''

      while (true) {
        const { done: terminado, value } = await reader.read()
        if (terminado) break
        buffer += decoder.decode(value, { stream: true })

        // Los chunks pueden cortar líneas: procesar solo líneas completas
        const lineas = buffer.split('\n')
        buffer = lineas.pop()

        for (const linea of lineas) {
          const l = linea.trim()
          if (!l.startsWith('data:')) continue
          const dataStr = l.slice(5).trim()
          if (!dataStr || dataStr === '[DONE]') continue
          try {
            const evento = JSON.parse(dataStr)
            if (evento.type === 'content_block_delta' && evento.delta?.type === 'text_delta') {
              setText((prev) => prev + evento.delta.text)
            }
            if (evento.type === 'error') {
              throw new Error(evento.error?.message || 'Error del modelo')
            }
          } catch (e) {
            if (e instanceof SyntaxError) continue // JSON parcial — ignorar
            throw e
          }
        }
      }
      setDone(true)
    } catch (e) {
      if (e.name !== 'AbortError') setError(e)
    } finally {
      setStreaming(false)
    }
  }, [])

  return { text, done, error, streaming, start, reset }
}
