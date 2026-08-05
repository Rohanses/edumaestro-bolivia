import { useEffect, useLayoutEffect, useRef, useState } from 'react'
import { useLocation, useNavigate } from 'react-router-dom'

// Relleno alrededor del elemento resaltado (px).
const PAD = 8
// Separación entre el globo y el elemento resaltado (px).
const GAP = 12
// Ancho máximo del globo.
const ANCHO = 340

// Mide un elemento y devuelve un rect sencillo, o null si no existe / no es visible.
function medir(sel) {
  if (!sel) return null
  const el = document.querySelector(sel)
  if (!el) return null
  const r = el.getBoundingClientRect()
  if (r.width === 0 && r.height === 0) return null
  return { top: r.top, left: r.left, width: r.width, height: r.height }
}

const casiIgual = (a, b) =>
  a &&
  b &&
  Math.abs(a.top - b.top) < 0.5 &&
  Math.abs(a.left - b.left) < 0.5 &&
  Math.abs(a.width - b.width) < 0.5 &&
  Math.abs(a.height - b.height) < 0.5

/**
 * Capa de guía: oscurece la pantalla dejando un "hueco" luminoso sobre el
 * elemento del paso actual (spotlight) y muestra un globo con la explicación.
 *
 * - La capa NO bloquea clics (pointer-events: none en el spotlight): el docente
 *   puede seguir usando la app real («aprender haciendo»). Sólo el globo captura
 *   clics para sus botones.
 * - El rect se re-mide en cada frame mientras la guía está activa, así el
 *   spotlight sigue al elemento aunque la página haga scroll o cambie de tamaño.
 *
 * Props:
 *   paso        { target, titulo, cuerpo, colocacion, interaccion, ruta }
 *   indice      índice del paso actual (0-based)
 *   total       número total de pasos
 *   targetSig   selector del paso SIGUIENTE (para autoavance en pasos de interacción)
 *   onSiguiente / onSaltar
 */
export default function TourOverlay({
  paso,
  indice,
  total,
  targetSig,
  onSiguiente,
  onAnterior,
  onSaltar,
}) {
  const navigate = useNavigate()
  const location = useLocation()
  const [rect, setRect] = useState(() => medir(paso?.target))
  const globoRef = useRef(null)
  const [tamGlobo, setTamGlobo] = useState({ w: ANCHO, h: 160 })
  // Revela el «porqué no avanza» tras unos segundos atascado. Guardamos el índice
  // para el que la ayuda ya "venció": así al cambiar de paso se oculta sola (queda
  // derivada) sin un setState síncrono dentro del efecto.
  const [ayudaEnIndice, setAyudaEnIndice] = useState(-1)

  // Si el paso vive en otra ruta, llévanos allí (una vez por cambio de ruta/paso).
  useEffect(() => {
    if (paso?.ruta && location.pathname !== paso.ruta) navigate(paso.ruta)
    // eslint-disable-next-line react-hooks/exhaustive-deps
  }, [indice, paso?.ruta])

  // Al cambiar de paso, espera a que el target monte y desplázalo al centro.
  useEffect(() => {
    if (!paso?.target) return
    let cancelado = false
    let intentos = 0
    const buscar = () => {
      if (cancelado) return
      const el = document.querySelector(paso.target)
      if (el) {
        el.scrollIntoView({ behavior: 'smooth', block: 'center', inline: 'nearest' })
      } else if (intentos++ < 60) {
        setTimeout(buscar, 120) // sigue montando (cambio de ruta / paso 2)
      }
    }
    const t = setTimeout(buscar, 80)
    return () => {
      cancelado = true
      clearTimeout(t)
    }
  }, [indice, paso?.target])

  // Seguimiento del rect en cada frame mientras el paso está activo.
  useEffect(() => {
    let raf
    const tick = () => {
      const nuevo = medir(paso?.target)
      setRect((prev) => (casiIgual(prev, nuevo) ? prev : nuevo))
      raf = requestAnimationFrame(tick)
    }
    raf = requestAnimationFrame(tick)
    return () => cancelAnimationFrame(raf)
  }, [paso?.target])

  // Autoavance en pasos de interacción: cuando aparece el target del paso
  // siguiente (porque el docente hizo la acción esperada), avanza solo.
  useEffect(() => {
    if (!paso?.interaccion || !targetSig) return
    let cancelado = false
    const chequear = () => {
      if (cancelado) return
      if (document.querySelector(targetSig)) {
        onSiguiente()
        return
      }
      setTimeout(chequear, 220)
    }
    const t = setTimeout(chequear, 220)
    return () => {
      cancelado = true
      clearTimeout(t)
    }
  }, [indice, paso?.interaccion, targetSig, onSiguiente])

  // Cerrar con Escape.
  useEffect(() => {
    const onEsc = (e) => e.key === 'Escape' && onSaltar()
    document.addEventListener('keydown', onEsc)
    return () => document.removeEventListener('keydown', onEsc)
  }, [onSaltar])

  // Ayuda contextual: si el paso se queda "atascado" (elemento ausente porque
  // falta un dato del paso anterior, o paso de interacción esperando la acción),
  // tras unos segundos revelamos el porqué. Se reinicia en cada paso.
  useEffect(() => {
    const t = setTimeout(() => setAyudaEnIndice(indice), paso?.interaccion ? 5000 : 2600)
    return () => clearTimeout(t)
  }, [indice, paso?.interaccion])

  // Mide el globo para colocarlo sin que se salga de la pantalla.
  useLayoutEffect(() => {
    if (!globoRef.current) return
    const r = globoRef.current.getBoundingClientRect()
    setTamGlobo((prev) =>
      Math.abs(prev.h - r.height) < 1 && Math.abs(prev.w - r.width) < 1
        ? prev
        : { w: r.width, h: r.height },
    )
  }, [indice, rect])

  if (!paso) return null

  const vw = window.innerWidth
  const vh = window.innerHeight

  // Posición del globo. Sin rect (target aún no montado): centrado.
  let globo
  if (!rect) {
    globo = { left: Math.max(12, (vw - tamGlobo.w) / 2), top: Math.max(12, (vh - tamGlobo.h) / 2) }
  } else {
    const preferArriba =
      paso.colocacion === 'top' ||
      (paso.colocacion !== 'bottom' && rect.top > vh - (rect.top + rect.height))
    let top = preferArriba ? rect.top - GAP - tamGlobo.h : rect.top + rect.height + GAP
    // Si no cabe por ese lado, prueba el contrario.
    if (top < 12) top = rect.top + rect.height + GAP
    if (top + tamGlobo.h > vh - 12) top = Math.max(12, rect.top - GAP - tamGlobo.h)
    top = Math.min(Math.max(12, top), vh - tamGlobo.h - 12)
    let left = rect.left + rect.width / 2 - tamGlobo.w / 2
    left = Math.min(Math.max(12, left), vw - tamGlobo.w - 12)
    globo = { left, top }
  }

  const esUltimo = indice >= total - 1

  // Aviso de "por qué no avanza". En pasos de interacción se muestra si hay un
  // texto de bloqueo definido; en pasos normales, sólo cuando el elemento no
  // aparece (señal de que falta completar algo del paso anterior).
  const textoAyuda =
    paso.bloqueo ||
    'Parece que falta completar un dato del paso anterior. Pulsa «← Anterior» para volver y revisarlo.'
  const ayuda = ayudaEnIndice === indice
  const mostrarAyuda = ayuda && (paso.interaccion ? !!paso.bloqueo : !rect)

  return (
    // El contenedor NO captura clics (pointer-events-none): así el docente puede
    // pulsar el elemento real resaltado («aprender haciendo»). Sólo el globo,
    // más abajo, vuelve a activar los eventos para sus botones.
    <div className="pointer-events-none fixed inset-0 z-[45]" aria-live="polite">
      {/* Spotlight: hueco luminoso sobre el elemento. El enorme box-shadow crea
          el oscurecido del resto. pointer-events:none → los clics pasan a la app. */}
      {rect ? (
        <div
          className="pointer-events-none absolute rounded-xl transition-all duration-300 ease-out"
          style={{
            top: rect.top - PAD,
            left: rect.left - PAD,
            width: rect.width + PAD * 2,
            height: rect.height + PAD * 2,
            boxShadow: '0 0 0 9999px rgba(2, 12, 40, 0.62)',
            outline: '3px solid var(--color-primary-light)',
            outlineOffset: '2px',
          }}
        />
      ) : (
        // Sin target: oscurecido plano de toda la pantalla.
        <div
          className="pointer-events-none absolute inset-0"
          style={{ background: 'rgba(2, 12, 40, 0.62)' }}
        />
      )}

      {/* Globo explicativo */}
      <div
        ref={globoRef}
        role="dialog"
        aria-modal="false"
        aria-label={paso.titulo}
        className="glass glass-strong animar-entrada pointer-events-auto absolute rounded-2xl p-4 shadow-xl"
        style={{ left: globo.left, top: globo.top, width: 'min(340px, calc(100vw - 24px))' }}
      >
        <div className="mb-1.5 flex items-center justify-between">
          <span className="text-[11px] font-semibold uppercase tracking-wide text-primary">
            Paso {indice + 1} de {total}
          </span>
          <button
            type="button"
            onClick={onSaltar}
            className="rounded-lg px-1.5 py-0.5 text-[11px] font-medium text-slate-500 hover:bg-slate-100 hover:text-slate-700"
          >
            Saltar guía
          </button>
        </div>

        <h3 className="text-sm font-semibold text-slate-900">{paso.titulo}</h3>
        <p className="mt-1 text-[13px] leading-relaxed text-slate-600">{paso.cuerpo}</p>

        {/* Por qué no puede avanzar: aparece si el docente se queda atascado
            (target ausente por un dato pendiente, o esperando la acción). */}
        {mostrarAyuda && (
          <p className="mt-2 rounded-lg border border-amber-300 bg-amber-50 px-2.5 py-1.5 text-[12px] font-medium text-amber-800">
            ⚠️ {textoAyuda}
          </p>
        )}

        {/* Barra de progreso */}
        <div className="mt-3 h-1 w-full overflow-hidden rounded-full bg-slate-200">
          <div
            className="h-full rounded-full bg-primary transition-all duration-300"
            style={{ width: `${((indice + 1) / total) * 100}%` }}
          />
        </div>

        {paso.interaccion && (
          <p className="mt-3 flex items-center gap-1 text-[12px] font-medium text-primary">
            <span aria-hidden="true">👆</span> {paso.interaccion}
          </p>
        )}

        <div className="mt-3 flex items-center justify-between gap-2">
          {indice > 0 ? (
            <button
              type="button"
              onClick={onAnterior}
              className="rounded-xl px-3 py-2 text-sm font-medium text-slate-600 hover:bg-slate-100 hover:text-slate-800"
            >
              ← Anterior
            </button>
          ) : (
            <span />
          )}
          <button
            type="button"
            onClick={onSiguiente}
            className="btn-grad shrink-0 rounded-xl px-4 py-2 text-sm font-semibold text-white transition-transform hover:scale-[1.03]"
          >
            {esUltimo ? '¡Entendido!' : 'Siguiente'}
          </button>
        </div>
      </div>
    </div>
  )
}
