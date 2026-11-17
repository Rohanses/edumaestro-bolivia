import { useState } from 'react'
import { ALDEA, aldeaDe, monedasPara } from '../../lib/aldeaNavidena.js'
import './aldeaNavidena.css'

/** Tarjeta de inicio: lleva a la aldea y dice cuánto falta para la próxima figura. */
export function TarjetaAldea({ total, onAbrir }) {
  const a = aldeaDe(total)
  return (
    <button type="button" className="aldea-tarjeta" onClick={onAbrir}>
      <img src={ALDEA[a.abiertas - 1].img} alt="" loading="lazy" />
      <span>
        <b>🎄 Aldea navideña de papel</b>
        <small>
          {a.completa
            ? '¡Tienes las 20 figuras para armar!'
            : `${a.abiertas} de ${ALDEA.length} figuras · Faltan ${a.faltan} 🪙 para ${a.proxima.nombre}`}
        </small>
      </span>
      <i aria-hidden="true">›</i>
    </button>
  )
}

/** Las 20 figuras para imprimir y armar en familia; se abren con las monedas del niño. */
export default function AldeaNavidena({ hijo, total, onVolver }) {
  const a = aldeaDe(total)
  const [vista, setVista] = useState(null)
  return (
    <section className="aldea">
      <button type="button" className="salir" onClick={onVolver}>
        ‹ Volver
      </button>
      <header className="aldea-cab">
        {/* La imagen muestra la meta: la aldea entera armada en casa, hecha con las mismas figuras de los PDF */}
        <div className="aldea-portada">
          <img
            src="/aldea/portada.webp"
            alt="La aldea navideña de papel armada, de noche, con el árbol, las casas y el tren"
          />
          <div>
            <h2>Aldea navideña de papel</h2>
            <em>Una Navidad hecha a mano, en familia</em>
          </div>
        </div>
        <p>
          {a.abiertas} de {ALDEA.length} figuras de {hijo.apodo}. La casa es de regalo y cada 20
          monedas abren una figura más. Las monedas no se gastan.
        </p>
        <div className="aldea-barra" aria-hidden="true">
          <i style={{ width: `${(a.abiertas / ALDEA.length) * 100}%` }} />
        </div>
      </header>
      <div className="aldea-grid">
        {ALDEA.map((fig) => {
          const tiene = fig.n <= a.abiertas
          return (
            <button
              key={fig.n}
              type="button"
              className={`aldea-fig ${tiene ? '' : 'falta'} ${a.proxima?.n === fig.n ? 'prox' : ''}`}
              onClick={() => setVista(fig)}
              aria-label={
                tiene ? fig.nombre : `${fig.nombre}: se abre con ${monedasPara(fig.n)} monedas`
              }
            >
              <img src={fig.img} alt="" loading="lazy" />
              <small>
                {fig.n}. {fig.nombre}
              </small>
              {tiene ? null : <span className="aldea-candado">🔒 🪙 {monedasPara(fig.n)}</span>}
            </button>
          )
        })}
      </div>
      {vista ? (
        <div className="aldea-ficha" role="dialog" aria-label={vista.nombre}>
          <img src={vista.img} alt={vista.nombre} />
          <strong>
            {vista.n}. {vista.nombre}
          </strong>
          <p>
            {vista.hojas} {vista.hojas === 1 ? 'hoja' : 'hojas'} tamaño carta · {vista.armado}
          </p>
          {vista.n <= a.abiertas ? (
            <a
              className="jugar aldea-bajar"
              href={vista.pdf}
              target="_blank"
              rel="noopener noreferrer"
            >
              Descargar para imprimir
            </a>
          ) : (
            <p className="aldea-falta">
              Se abre con {monedasPara(vista.n)} monedas. Te faltan{' '}
              {monedasPara(vista.n) - Math.floor(total || 0)}: ¡a jugar!
            </p>
          )}
          <button type="button" className="aldea-cerrar" onClick={() => setVista(null)}>
            Cerrar
          </button>
        </div>
      ) : null}
      <div className="aldea-consejos">
        <strong>Para que salga bien</strong>
        <ul>
          <li>
            Imprime al 100 % (no «Ajustar a página»). Cada hoja trae una línea de 5 cm para
            comprobarlo.
          </li>
          <li>Usa cartulina de 180 a 220 g; la base del terreno va en papel normal.</li>
          <li>
            Recorta por la línea continua y dobla por la punteada. Las tijeras, con un adulto.
          </li>
        </ul>
      </div>
    </section>
  )
}
