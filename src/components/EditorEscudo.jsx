import { useEffect, useRef, useState } from 'react'
import Button from './ui/Button.jsx'
import {
  AJUSTES_INICIALES,
  FORMAS_ESCUDO,
  LADO_ESCUDO,
  canvasABlob,
  procesarEscudo,
} from '../lib/escudoImagen.js'

/**
 * El taller del escudo: la foto que subió el maestro a la izquierda, cómo
 * queda a la derecha, y debajo los arreglos. Todo corre en el celular.
 *
 * Devuelve con `onListo({ blob, dataUrl })` el PNG cuadrado que se guarda.
 */
const CUADROS =
  'bg-white [background-image:linear-gradient(45deg,#e5e5e5_25%,transparent_25%),linear-gradient(-45deg,#e5e5e5_25%,transparent_25%),linear-gradient(45deg,transparent_75%,#e5e5e5_75%),linear-gradient(-45deg,transparent_75%,#e5e5e5_75%)] [background-size:14px_14px] [background-position:0_0,0_7px,7px_-7px,-7px_0]'

function Deslizador({ etiqueta, valor, min, max, paso = 1, sufijo = '', onChange }) {
  return (
    <label className="block">
      <span className="flex justify-between text-xs font-semibold text-slate-600">
        {etiqueta}
        <span className="tabular-nums text-slate-400">
          {valor}
          {sufijo}
        </span>
      </span>
      <input
        type="range"
        min={min}
        max={max}
        step={paso}
        value={valor}
        onChange={(e) => onChange(Number(e.target.value))}
        className="mt-1 w-full accent-[var(--color-primary)]"
      />
    </label>
  )
}

export default function EditorEscudo({
  imagen,
  titulo,
  textosSello,
  colores,
  onListo,
  onCancelar,
}) {
  const [a, setA] = useState(AJUSTES_INICIALES)
  const lienzo = useRef(null)
  const ultimo = useRef(null)
  const poner = (cambio) => setA((prev) => ({ ...prev, ...cambio }))

  useEffect(() => {
    if (!imagen || !lienzo.current) return
    const hecho = procesarEscudo(imagen, a, { textos: textosSello, colores })
    ultimo.current = hecho
    const ctx = lienzo.current.getContext('2d')
    ctx.clearRect(0, 0, LADO_ESCUDO, LADO_ESCUDO)
    ctx.drawImage(hecho, 0, 0)
  }, [imagen, a, textosSello, colores])

  const usar = async () => {
    const canvas = ultimo.current
    if (!canvas) return
    onListo({ blob: await canvasABlob(canvas), dataUrl: canvas.toDataURL('image/png') })
  }

  return (
    <div className="rounded-2xl border border-primary/30 bg-primary/5 p-4">
      <p className="mb-3 text-sm font-bold text-slate-800">{titulo}</p>
      <div className="grid gap-4 sm:grid-cols-[minmax(0,220px)_minmax(0,1fr)]">
        <div className="space-y-2">
          <canvas
            ref={lienzo}
            width={LADO_ESCUDO}
            height={LADO_ESCUDO}
            aria-label="Cómo queda el escudo"
            className={`mx-auto aspect-square w-full max-w-[220px] rounded-xl border border-border ${CUADROS}`}
          />
          <p className="text-center text-xs text-slate-500">
            Los cuadritos son transparencia: ahí no se imprime nada.
          </p>
        </div>
        <div className="min-w-0 space-y-3">
          <div className="flex items-end gap-2">
            <div className="flex-1">
              <Deslizador
                etiqueta="Enderezar"
                valor={a.giro}
                min={-30}
                max={30}
                sufijo="°"
                onChange={(giro) => poner({ giro })}
              />
            </div>
            <Button
              type="button"
              size="sm"
              variant="secondary"
              onClick={() => poner({ cuarto: (a.cuarto + 90) % 360 })}
            >
              ↻ 90°
            </Button>
          </div>
          <Deslizador
            etiqueta="Acercar (recorta el borde)"
            valor={Math.round(a.zoom * 100)}
            min={60}
            max={250}
            sufijo="%"
            onChange={(v) => poner({ zoom: v / 100 })}
          />
          <div className="grid grid-cols-2 gap-3">
            <Deslizador
              etiqueta="Mover a los lados"
              valor={a.dx}
              min={-30}
              max={30}
              onChange={(dx) => poner({ dx })}
            />
            <Deslizador
              etiqueta="Mover arriba o abajo"
              valor={a.dy}
              min={-30}
              max={30}
              onChange={(dy) => poner({ dy })}
            />
          </div>
          <div className="grid grid-cols-2 gap-3">
            <Deslizador
              etiqueta="Brillo"
              valor={Math.round(a.brillo * 100)}
              min={60}
              max={150}
              sufijo="%"
              onChange={(v) => poner({ brillo: v / 100 })}
            />
            <Deslizador
              etiqueta="Contraste"
              valor={Math.round(a.contraste * 100)}
              min={60}
              max={170}
              sufijo="%"
              onChange={(v) => poner({ contraste: v / 100 })}
            />
          </div>
          <label className="flex cursor-pointer items-start gap-2.5 rounded-xl border border-border bg-card p-3">
            <input
              type="checkbox"
              checked={a.sinFondo}
              onChange={(e) => poner({ sinFondo: e.target.checked })}
              className="mt-0.5 h-5 w-5 shrink-0 accent-[var(--color-primary)]"
            />
            <span>
              <span className="block text-sm font-semibold text-slate-800">
                Quitar el fondo blanco
              </span>
              <span className="block text-xs text-slate-500">
                Borra sólo el blanco que toca el borde; el blanco de adentro del escudo se queda.
              </span>
            </span>
          </label>
          <div>
            <span className="text-xs font-semibold text-slate-600">Forma</span>
            <div className="mt-1 flex flex-wrap gap-1.5">
              {FORMAS_ESCUDO.map((f) => (
                <button
                  key={f.id}
                  type="button"
                  aria-pressed={a.forma === f.id}
                  onClick={() => poner({ forma: f.id })}
                  className={`rounded-full border px-3 py-1.5 text-sm font-semibold ${a.forma === f.id ? 'border-primary bg-primary/10 text-primary' : 'border-border bg-card text-slate-600'}`}
                >
                  {f.nombre}
                </button>
              ))}
              <button
                type="button"
                onClick={() => setA(AJUSTES_INICIALES)}
                className="px-2 text-sm font-medium text-primary hover:underline"
              >
                Deshacer todo
              </button>
            </div>
          </div>
          <div className="flex flex-wrap gap-2 pt-1">
            <Button type="button" onClick={usar}>
              Usar este escudo
            </Button>
            <Button type="button" variant="secondary" onClick={onCancelar}>
              Cancelar
            </Button>
          </div>
        </div>
      </div>
    </div>
  )
}
