import { grupoDe, mensajePorcentaje } from '../../lib/juegosFamilia/porcentajes.js'

const coma = (x) => String(Math.round(x * 100) / 100).replace('.', ',')

/**
 * La cuadrícula de 100 de la ayuda de porcentajes (6.°). El total ocupa los
 * 100 cuadritos; el niño pinta partes (columnas de 10 %, cuartos de 25 % o
 * medias columnas de 5 %) hasta llegar al porcentaje. Recién entonces aparecen
 * las respuestas, igual que con el maple o los caramelos.
 */
export default function CuadriculaPorcentaje({ e, cambiar }) {
  const pintadas = new Set(e.pintadas)
  const valor = e.total / e.partes
  const alternar = (g) => {
    const nuevas = pintadas.has(g) ? e.pintadas.filter((x) => x !== g) : [...e.pintadas, g]
    cambiar({ pintadas: nuevas })
  }
  const siguiente = () => {
    for (let g = 0; g < e.partes; g++)
      if (!pintadas.has(g)) return cambiar({ pintadas: [...e.pintadas, g] })
  }
  const quitar = () => cambiar({ pintadas: e.pintadas.slice(0, -1) })
  const m = mensajePorcentaje(e)
  const celdas = []
  for (let f = 0; f < 10; f++)
    for (let c = 0; c < 10; c++) {
      const g = grupoDe(f, c, e.partes)
      // Partes vecinas con tono distinto (en damero cuando son cuartos o medias).
      const par = e.partes === 10 ? g % 2 : ((g % 2) + Math.floor(g / 2)) % 2
      celdas.push(
        // Tocar un cuadrito pinta su parte; con teclado están los botones de abajo.
        <button
          type="button"
          tabIndex={-1}
          aria-hidden="true"
          key={`${f}-${c}`}
          className={`pc-celda g${e.partes} ${pintadas.has(g) ? 'pintada' : ''} ${par ? 'par' : ''}`}
          onClick={() => alternar(g)}
        />,
      )
    }
  return (
    <div className="pc-ayuda">
      <div className="pc-total">
        Los 100 cuadritos son el <b>100 %</b> = <b>{coma(e.total)}</b>
        {e.modoPorc === 'descuento' ? ' (el precio)' : ''}
      </div>
      <div
        className={`pc-cuadricula g${e.partes}`}
        role="img"
        aria-label={`Cuadrícula de 100 en ${e.partes} partes`}
      >
        {celdas}
      </div>
      <div className="pc-parte">
        Cada {e.partes === 10 ? 'columna' : e.partes === 4 ? 'cuadrado' : 'media columna'} es el{' '}
        <b>{coma(100 / e.partes)} %</b> = <b>{coma(valor)}</b>
        {e.partes === 10
          ? ` (${coma(e.total)} ÷ 10)`
          : e.partes === 4
            ? ` (${coma(e.total)} ÷ 4)`
            : ` (${coma(e.total)} ÷ 20)`}
      </div>
      <div className="fila-botones">
        <button type="button" className="ayuda" disabled={!e.pintadas.length} onClick={quitar}>
          − Quitar
        </button>
        <button
          type="button"
          className="ayuda fuerte"
          disabled={e.pintadas.length >= e.partes}
          onClick={siguiente}
        >
          ＋ Pintar {coma(100 / e.partes)} %
        </button>
      </div>
      <div className={`msg ${m.ok ? 'msg-ok' : ''}`}>{m.texto}</div>
    </div>
  )
}
