import { useEffect, useState } from 'react'
import {
  ALDEA,
  PAPELES,
  aldeaDe,
  monedasPara,
  nombreDescarga,
  pdfDe,
} from '../../lib/aldeaNavidena.js'
import { descargarEnlace } from '../../lib/descargarArchivo.js'
import './aldeaNavidena.css'

const CLAVE_PAPEL = 'aldea-papel'
function leerPapel() {
  try {
    return localStorage.getItem(CLAVE_PAPEL) === 'a4' ? 'a4' : 'carta'
  } catch {
    return 'carta'
  }
}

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
  const [papel, setPapelS] = useState(leerPapel)
  const setPapel = (p) => {
    setPapelS(p)
    try {
      localStorage.setItem(CLAVE_PAPEL, p)
    } catch {
      /* sin almacenamiento: vale para esta vez */
    }
  }
  const nombrePapel = PAPELES.find((p) => p.id === papel)?.nombre ?? 'Carta'
  useEffect(() => {
    if (!vista) return undefined
    const tecla = (e) => e.key === 'Escape' && setVista(null)
    window.addEventListener('keydown', tecla)
    return () => window.removeEventListener('keydown', tecla)
  }, [vista])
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
      {/* Antes de imprimir (dueño, 17-11-2026: «las sugerencias de impresión deben estar muy
          visibles»). Va arriba de las figuras para que se lea antes de descargar. */}
      <section className="aldea-imprimir" aria-label="Antes de imprimir">
        <strong>🖨️ Antes de imprimir</strong>
        <div className="aldea-papel" role="radiogroup" aria-label="Tamaño de tu hoja">
          <span>Tu hoja es:</span>
          {PAPELES.map((p) => (
            <button
              key={p.id}
              type="button"
              role="radio"
              aria-checked={papel === p.id}
              className={papel === p.id ? 'si' : ''}
              onClick={() => setPapel(p.id)}
            >
              {p.nombre}
            </button>
          ))}
        </div>
        <ol>
          <li>
            Imprime al <b>100 %</b> («Tamaño real»), nunca «Ajustar a página». Mide la línea de 5 cm
            de la hoja: si no mide 5 cm, la figura no encaja.
          </li>
          <li>
            Usa <b>cartulina de 180 a 220 g</b>. La base del terreno va en papel normal.
          </li>
          <li>
            Recorta por la línea continua y dobla por la punteada. Las tijeras, con un adulto.
          </li>
        </ol>
      </section>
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
        <>
          <button
            type="button"
            className="aldea-velo"
            aria-label="Cerrar"
            onClick={() => setVista(null)}
          />
          <div className="aldea-ficha" role="dialog" aria-modal="true" aria-label={vista.nombre}>
            <img src={vista.img} alt={vista.nombre} />
            <strong>
              {vista.n}. {vista.nombre}
            </strong>
            <p>
              {vista.hojas} {vista.hojas === 1 ? 'hoja' : 'hojas'} tamaño {nombrePapel} ·{' '}
              {vista.armado}
            </p>
            {vista.n <= a.abiertas ? (
              // Descarga de verdad (<a download>), no una pestaña nueva: con la app
              // instalada, abrir el PDF en otra pestaña lo atajaba el service worker
              // y mostraba la app en vez del archivo (17-11-2026).
              <>
                <p className="aldea-ficha-aviso">
                  Imprime al 100 % · hoja {nombrePapel} ·{' '}
                  {vista.n === 19 ? 'papel normal' : 'cartulina'}
                </p>
                <button
                  type="button"
                  className="jugar aldea-bajar"
                  onClick={() => descargarEnlace(pdfDe(vista, papel), nombreDescarga(vista, papel))}
                >
                  Descargar para imprimir ({nombrePapel})
                </button>
                <button
                  type="button"
                  className="aldea-cambiar"
                  onClick={() => setPapel(papel === 'a4' ? 'carta' : 'a4')}
                >
                  ¿Tu hoja es {papel === 'a4' ? 'Carta' : 'A4'}? Cambiar
                </button>
              </>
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
        </>
      ) : null}
    </section>
  )
}

/** Línea que se suma al festejo del álbum cuando la misma ronda abre una figura de la aldea. */
export function AvisoAldea({ fig, onVer }) {
  return (
    <button type="button" className="aldea-aviso" onClick={onVer}>
      <img src={fig.img} alt="" />
      <span>
        🎄 ¡Y en tu aldea navideña se abrió <b>{fig.nombre}</b> para imprimir!
      </span>
    </button>
  )
}

/** Festejo propio cuando ya no quedan figuritas del álbum y se abre una figura de la aldea. */
export function FiestaAldea({ fig, onCerrar, onVer }) {
  return (
    <div
      className="fiesta aldea-fiesta"
      role="dialog"
      aria-modal="true"
      aria-label="¡Figura nueva!"
    >
      <div className="nieve" aria-hidden="true">
        {Array.from({ length: 24 }, (_, i) => (
          <i key={i} style={{ left: `${(i * 41) % 100}%`, animationDelay: `${(i % 8) * 0.35}s` }} />
        ))}
      </div>
      <div className="f-caja super">
        <img className="aldea-fiesta-img" src={fig.img} alt="" />
        <h2>¡Figura nueva para tu aldea!</h2>
        <p className="f-ins">{fig.nombre}</p>
        <p>Ya la pueden descargar, imprimir y armar en familia.</p>
        <button
          type="button"
          className="jugar"
          onClick={() => {
            onCerrar()
            onVer?.()
          }}
        >
          🎄 Ver mi aldea
        </button>
        <button type="button" className="enlace" onClick={onCerrar}>
          Seguir jugando
        </button>
      </div>
    </div>
  )
}
