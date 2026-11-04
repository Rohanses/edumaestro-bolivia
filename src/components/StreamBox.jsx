import { useEffect, useRef } from 'react'

/**
 * Caja scrolleable que muestra el texto del PDC generándose en tiempo real,
 * con scroll automático al fondo y cursor parpadeante mientras transmite.
 */
export default function StreamBox({ text, streaming }) {
  const ref = useRef(null)

  useEffect(() => {
    const el = ref.current
    if (el) el.scrollTop = el.scrollHeight
  }, [text])

  return (
    <div
      ref={ref}
      className="h-80 overflow-y-auto rounded-xl border border-[#1e2a44] bg-[#0b1220] p-4 font-mono text-[13px] leading-relaxed text-[#e2e8f0] whitespace-pre-wrap"
      aria-live="polite"
    >
      {text || (streaming ? 'Generando PDC con IA…' : '')}
      {streaming && <span className="cursor-stream text-accent-strong">▋</span>}
    </div>
  )
}
