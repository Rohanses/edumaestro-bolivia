import { useEffect, useRef, useState } from 'react'
import {
  BOTES,
  COLOR_NOTA,
  FRECUENCIA,
  NOTAS,
  PARECIDO,
  aHex,
  distancia,
  guardarMarca,
  mezclarGotas,
  nombreNota,
  pistaColor,
} from '../../lib/juegosFamilia/practica.js'
import { DEMOS, decir, tono } from './practicaDibujos.js'
import './practica.css'

/**
 * Aprender haciendo (dueño, 30-12-2026): la mini clase de antes de jugar y
 * los moldes prácticos de Artes, Música, Ed. Física y Ciencias Naturales. La
 * lógica (colores, recetas, marcas) está en lib/juegosFamilia/practica.js.
 */

// ═════════════════════════ «Aprende primero» ═══════════════════════════════
export function Leccion({ leccion, chico, repaso, onListo }) {
  const [p, setP] = useState(0)
  const pag = leccion.paginas[p]
  const ultima = p >= leccion.paginas.length - 1
  useEffect(() => {
    if (!chico) return
    decir(
      [
        pag.titulo,
        ...pag.items.map((x) => [x.texto, x.oir ? null : x.detalle].filter(Boolean).join(': ')),
      ].join('. '),
    )
  }, [chico, pag])
  return (
    <div className="pr-leccion" aria-label="Aprende primero">
      <p className="pr-etiqueta">📖 {repaso ? 'Repasa' : 'Aprende primero'}</p>
      {p === 0 ? <p className="pr-intro">{leccion.intro}</p> : null}
      <h3 className="pr-titulo">{pag.titulo}</h3>
      {pag.intro ? <p className="pr-intro">{pag.intro}</p> : null}
      <ul className={`pr-items ${pag.numerada ? 'numerada' : ''}`}>
        {pag.items.map((x, k) => (
          <li key={k}>
            {pag.numerada ? <span className="pr-num">{k + 1}</span> : null}
            {x.emoji ? (
              <span className="pr-emoji" aria-hidden="true">
                {x.emoji}
              </span>
            ) : null}
            <span className="pr-texto">
              <b>{x.texto}</b>
              {x.detalle ? <span>{x.detalle}</span> : null}
            </span>
            {x.oir ? (
              <button
                type="button"
                className="pr-oir"
                aria-label={`Escuchar ${x.oir}`}
                onClick={() => decir(x.oir, x.lang)}
              >
                🔊
              </button>
            ) : null}
          </li>
        ))}
      </ul>
      <div className="pr-puntos" aria-label={`Página ${p + 1} de ${leccion.paginas.length}`}>
        {leccion.paginas.map((_, k) => (
          <span key={k} className={k === p ? 'aqui' : k < p ? 'hecho' : ''} />
        ))}
      </div>
      <div className="botones">
        {p > 0 ? (
          <button type="button" className="sec" onClick={() => setP(p - 1)}>
            ‹ Atrás
          </button>
        ) : (
          <button type="button" className="sec" onClick={onListo}>
            {repaso ? 'Volver al juego' : 'Ya lo sé, jugar'}
          </button>
        )}
        <button type="button" className="jugar" onClick={() => (ultima ? onListo() : setP(p + 1))}>
          {ultima ? (repaso ? 'Volver al juego ›' : '¡A practicar! ›') : 'Siguiente ›'}
        </button>
      </div>
    </div>
  )
}

// ═════════════════════════ Taller de color ═════════════════════════════════
export function TallerColor({ paso, onListo }) {
  const [gotas, setGotas] = useState({})
  const [historia, setHistoria] = useState([])
  const [pista, setPista] = useState(null)
  const [pistas, setPistas] = useState(0)
  const mezcla = mezclarGotas(gotas)
  const llego = distancia(mezcla, paso.meta) <= PARECIDO
  const total = Object.values(gotas).reduce((a, b) => a + b, 0)
  const poner = (b) => {
    if (llego || total >= 16) return
    setGotas((g) => ({ ...g, [b]: (g[b] ?? 0) + 1 }))
    setHistoria((h) => [...h, b])
    setPista(null)
  }
  const quitar = () => {
    const b = historia.at(-1)
    if (!b || llego) return
    setGotas((g) => ({ ...g, [b]: g[b] - 1 }))
    setHistoria((h) => h.slice(0, -1))
    setPista(null)
  }
  const lavar = () => {
    setGotas({})
    setHistoria([])
    setPista(null)
  }
  const pedirPista = () => {
    setPistas((n) => n + 1)
    setPista(pistaColor(gotas, paso.meta, paso.receta))
  }
  return (
    <div className="pr-color">
      <p className="vl-dato">{paso.texto}</p>
      <div className="pr-muestras">
        <figure>
          <span className="pr-muestra" style={{ background: aHex(paso.meta) }} />
          <figcaption>El color pedido</figcaption>
        </figure>
        <figure>
          <span
            className={`pr-muestra ${llego ? 'ok' : ''}`}
            style={{ background: aHex(mezcla) }}
            aria-label="Tu mezcla"
          />
          <figcaption>Tu mezcla</figcaption>
        </figure>
      </div>
      <div className="pr-botes" role="group" aria-label="Pinturas">
        {paso.botes.map((b) => (
          <button
            key={b}
            type="button"
            className="pr-bote"
            onClick={() => poner(b)}
            disabled={llego}
            aria-label={`Una gota de ${BOTES[b].nombre}`}
          >
            <span className="pr-gota" style={{ background: BOTES[b].hex }} />
            <small>{BOTES[b].nombre}</small>
            {gotas[b] ? <b className="pr-cuenta">{gotas[b]}</b> : null}
          </button>
        ))}
      </div>
      {llego ? (
        <div className="pr-logro">
          <p>
            <b>¡Lo lograste!</b> {paso.explica}
          </p>
          <button type="button" className="jugar" onClick={() => onListo(pistas === 0)}>
            Siguiente ›
          </button>
        </div>
      ) : (
        <>
          {pista ? (
            <p className="vl-pista">
              {pista === 'lavar'
                ? 'Te pasaste un poco: quita una gota (↩) o lava el pincel y empieza otra vez.'
                : `Pon una gota de ${BOTES[pista].nombre.toLowerCase()}.`}
            </p>
          ) : (
            <p className="pr-ayuda">Toca una pintura para echar una gota. Mira cómo cambia.</p>
          )}
          <div className="botones">
            <button type="button" className="sec" onClick={quitar} disabled={!historia.length}>
              ↩ Quitar
            </button>
            <button type="button" className="sec" onClick={lavar} disabled={!total}>
              🧽 Lavar
            </button>
            <button type="button" className="sec" onClick={pedirPista}>
              💡 Pista
            </button>
          </div>
        </>
      )}
    </div>
  )
}

// ═════════════════════════ Técnicas de dibujo ══════════════════════════════
/** Antes de la práctica de una técnica: el ejemplo hecho y los pasos. */
export function ComoSeHace({ paso, onListo }) {
  return (
    <div className="pr-como">
      <h3 className="vl-titulo">{paso.titulo}</h3>
      {DEMOS[paso.demo] ? (
        <svg
          className="pr-demo"
          viewBox="0 0 300 200"
          aria-hidden="true"
          dangerouslySetInnerHTML={{ __html: DEMOS[paso.demo] }}
        />
      ) : null}
      <p className="pr-etiqueta">👀 Mira cómo se hace</p>
      <ol className="pr-pasos">
        {paso.como.map((t, k) => (
          <li key={k}>{t}</li>
        ))}
      </ol>
      <button type="button" className="jugar" onClick={onListo}>
        ¡Ahora tú! ›
      </button>
    </div>
  )
}

// ═════════════════════════ Sesión guiada (Ed. Física) ══════════════════════
const FASE = {
  calienta: '🔥 Calentamiento',
  principal: '💪 Parte principal',
  calma: '🧘 Vuelta a la calma',
}

export function Sesion({ paso, juegoId, hijoId, primero, papa, onListo }) {
  const [etapa, setEtapa] = useState('como') // como → hacer → marca
  const [quedan, setQuedan] = useState(paso.seg ?? 0)
  const [parado, setParado] = useState(false)
  const [cuenta, setCuenta] = useState(0)
  const [antes, setAntes] = useState(undefined)
  useEffect(() => {
    if (etapa !== 'hacer' || !paso.seg || parado) return
    const t = setTimeout(() => {
      if (quedan <= 1) {
        tono(880, 0.6)
        decir('¡Tiempo! Muy bien.')
        setQuedan(0)
        setEtapa('marca')
        return
      }
      if (quedan <= 4) tono(660, 0.15)
      setQuedan(quedan - 1)
    }, 1000)
    return () => clearTimeout(t)
  }, [etapa, quedan, parado, paso.seg])
  const empezar = () => {
    setQuedan(paso.seg ?? 0)
    setCuenta(0)
    setEtapa('hacer')
    decir(paso.seg ? '¡Ya!' : 'Cuenta cada vez que lo hagas.')
  }
  const terminar = () => {
    if (paso.reps) setAntes(hijoId ? guardarMarca(hijoId, juegoId, paso.nombre, cuenta) : null)
    setEtapa('marca')
  }
  const total = paso.seg ?? 1
  return (
    <div className="pr-sesion">
      {paso.fase ? <p className="pr-etiqueta">{FASE[paso.fase] ?? paso.fase}</p> : null}
      <div className="pr-ejercicio">
        <span className="pr-grande" aria-hidden="true">
          {paso.emoji}
        </span>
        <h3 className="vl-titulo">{paso.nombre}</h3>
        <p className="pr-meta">{paso.seg ? `⏱️ ${paso.seg} segundos` : `🔁 ${paso.reps} veces`}</p>
      </div>
      {etapa === 'como' ? (
        <>
          {primero && papa ? (
            <p className="vl-pista">
              <b>Para la mamá o el papá:</b> {papa}
            </p>
          ) : null}
          <p className="pr-etiqueta">👀 Cómo se hace</p>
          <ol className="pr-pasos">
            {paso.como.map((t, k) => (
              <li key={k}>{t}</li>
            ))}
          </ol>
          <div className="botones">
            <button type="button" className="sec" onClick={() => decir(paso.como.join('. '))}>
              🔊 Escuchar
            </button>
            <button type="button" className="jugar" onClick={empezar}>
              ▶ Empezar
            </button>
          </div>
        </>
      ) : etapa === 'hacer' ? (
        paso.seg ? (
          <div className="pr-reloj">
            <svg viewBox="0 0 120 120" aria-hidden="true">
              <circle cx="60" cy="60" r="52" className="fondo" />
              <circle
                cx="60"
                cy="60"
                r="52"
                className="avance"
                strokeDasharray={`${(quedan / total) * 327} 327`}
              />
            </svg>
            <b aria-live="polite">{quedan}</b>
            <div className="botones">
              <button type="button" className="sec" onClick={() => setParado((p) => !p)}>
                {parado ? '▶ Seguir' : '⏸ Pausa'}
              </button>
              <button type="button" className="sec" onClick={() => setEtapa('marca')}>
                Terminé antes
              </button>
            </div>
          </div>
        ) : (
          <div className="pr-reps">
            <button
              type="button"
              className="pr-mas"
              onClick={() => {
                setCuenta((c) => c + 1)
                tono(520 + Math.min(cuenta, 12) * 30, 0.12)
              }}
            >
              <b aria-live="polite">{cuenta}</b>
              <small>Toca cada vez que lo hagas</small>
            </button>
            <p className="pr-meta">Meta: {paso.reps}</p>
            <button type="button" className="jugar" onClick={terminar}>
              Terminé ✓
            </button>
          </div>
        )
      ) : (
        <div className="pr-logro">
          {paso.reps ? (
            <p>
              <b>Hoy: {cuenta}.</b>{' '}
              {antes?.valor === undefined || antes === null
                ? 'Es tu primera marca: la próxima vez trata de superarla.'
                : cuenta > antes.valor
                  ? `La vez pasada: ${antes.valor}. ¡Mejoraste ${cuenta - antes.valor}! 🎉`
                  : cuenta === antes.valor
                    ? `Igual que la vez pasada (${antes.valor}). ¡Sigue así!`
                    : `La vez pasada: ${antes.valor}. Descansa bien y la próxima lo superas.`}
            </p>
          ) : (
            <p>
              <b>¡Bien hecho!</b> Respira hondo antes de seguir.
            </p>
          )}
          <button type="button" className="jugar" onClick={() => onListo(true)}>
            Siguiente ›
          </button>
        </div>
      )}
    </div>
  )
}

// ═════════════════════════ Xilófono ════════════════════════════════════════
export function Melodia({ paso, onListo }) {
  const [hecho, setHecho] = useState(0)
  const [errores, setErrores] = useState(0)
  const [mal, setMal] = useState(null)
  const [suena, setSuena] = useState(null)
  const tiempos = useRef([])
  const listo = hecho >= paso.notas.length
  const escuchar = () => {
    tiempos.current.forEach(clearTimeout)
    tiempos.current = paso.notas.map((n, k) =>
      setTimeout(() => {
        tono(FRECUENCIA[n], 0.5)
        setSuena(n)
        if (k === paso.notas.length - 1) setTimeout(() => setSuena(null), 450)
      }, k * 550),
    )
  }
  useEffect(() => () => tiempos.current.forEach(clearTimeout), [])
  const tocar = (n) => {
    tono(FRECUENCIA[n], 0.5)
    setSuena(n)
    setTimeout(() => setSuena((s) => (s === n ? null : s)), 250)
    if (listo) return
    if (n !== paso.notas[hecho]) {
      setMal(paso.notas[hecho])
      setErrores((e) => e + 1)
      setHecho(0)
      return
    }
    setMal(null)
    setHecho((h) => h + 1)
  }
  return (
    <div className="pr-melodia">
      <h3 className="vl-titulo">{paso.titulo}</h3>
      <div className="pr-partitura" aria-label="Las notas de la melodía">
        {paso.notas.map((n, k) => (
          <span
            key={k}
            className={k < hecho ? 'puesta' : ''}
            style={{ borderColor: COLOR_NOTA[n] }}
          >
            {nombreNota(n)}
          </span>
        ))}
      </div>
      <div className="pr-xilofono" role="group" aria-label="Xilófono">
        {NOTAS.map((n, k) => (
          <button
            key={n}
            type="button"
            className={suena === n ? 'suena' : ''}
            style={{ background: COLOR_NOTA[n], height: `${100 - k * 6}%` }}
            onClick={() => tocar(n)}
          >
            {nombreNota(n).replace(' agudo', '´')}
          </button>
        ))}
      </div>
      {listo ? (
        <div className="pr-logro">
          <p>
            <b>¡La tocaste completa!</b>{' '}
            {errores ? 'Tócala otra vez sin mirar las notas.' : 'Y sin equivocarte. ¡Eres músico!'}
          </p>
          <button type="button" className="jugar" onClick={() => onListo(errores === 0)}>
            Siguiente ›
          </button>
        </div>
      ) : (
        <>
          {mal ? (
            <p className="vl-pista">
              Tocaba «{nombreNota(mal)}». Escucha otra vez y empieza de nuevo.
            </p>
          ) : (
            <p className="pr-ayuda">Escucha la melodía y tócala nota por nota.</p>
          )}
          <button type="button" className="sec" onClick={escuchar}>
            🔊 Escuchar la melodía
          </button>
        </>
      )}
    </div>
  )
}

// ═════════════════════════ Experimento en casa ═════════════════════════════
export function Experimento({ paso, onListo }) {
  const [etapa, setEtapa] = useState(0)
  const [dije, setDije] = useState(null)
  const [malas, setMalas] = useState([])
  const [ok, setOk] = useState(false)
  return (
    <div className="pr-experimento">
      <h3 className="vl-titulo">🔬 {paso.titulo}</h3>
      <ol className="pr-etapas" aria-label="Etapas">
        {['Prepara', 'Predice', 'Hazlo', 'Observa', 'Entiende'].map((t, k) => (
          <li key={t} className={k < etapa ? 'hecho' : k === etapa ? 'aqui' : ''}>
            {t}
          </li>
        ))}
      </ol>
      {etapa === 0 ? (
        <>
          <p className="pr-etiqueta">🧺 Necesitas</p>
          <ul className="pr-pasos">
            {paso.materiales.map((m) => (
              <li key={m}>{m}</li>
            ))}
          </ul>
          {paso.cuidado ? (
            <p className="vl-pista">
              <b>⚠️ Con un adulto:</b> {paso.cuidado}
            </p>
          ) : null}
          <button type="button" className="jugar" onClick={() => setEtapa(1)}>
            Lo tengo todo ›
          </button>
        </>
      ) : etapa === 1 ? (
        <>
          <p className="pr-etiqueta">🤔 Antes de empezar, ¿qué crees?</p>
          <p className="vl-dato">{paso.prediccion.pregunta}</p>
          <div className="vl-partes">
            {paso.prediccion.ops.map((o) => (
              <button
                key={o}
                type="button"
                className="vl-parte"
                onClick={() => {
                  setDije(o)
                  setEtapa(2)
                }}
              >
                {o}
              </button>
            ))}
          </div>
          <p className="pr-ayuda">
            No hay respuesta mala: los científicos también adivinan primero.
          </p>
        </>
      ) : etapa === 2 ? (
        <>
          <p className="pr-etiqueta">🧪 Hazlo así</p>
          <ol className="pr-pasos">
            {paso.pasos.map((t, k) => (
              <li key={k}>{t}</li>
            ))}
          </ol>
          <button type="button" className="jugar" onClick={() => setEtapa(3)}>
            ¡Ya lo hicimos! ›
          </button>
        </>
      ) : etapa === 3 ? (
        <>
          <p className="pr-etiqueta">👀 ¿Qué pasó?</p>
          <p className="vl-dato">{paso.observa.pregunta}</p>
          <div className="vl-partes">
            {paso.observa.ops.map((o) => (
              <button
                key={o}
                type="button"
                className={`vl-parte ${malas.includes(o) ? 'mal' : ''} ${ok && o === paso.observa.correcta ? 'ok' : ''}`}
                disabled={malas.includes(o) || ok}
                onClick={() => {
                  if (o !== paso.observa.correcta) return setMalas((m) => [...m, o])
                  setOk(true)
                  setEtapa(4)
                }}
              >
                {o}
              </button>
            ))}
          </div>
          {malas.length ? (
            <p className="vl-pista">Mira otra vez tu experimento con calma. ¿Qué pasó de verdad?</p>
          ) : null}
        </>
      ) : (
        <div className="pr-logro">
          <p className="pr-etiqueta">💡 ¿Por qué pasó?</p>
          <p>{paso.explica}</p>
          <p className="pr-ayuda">
            Tú pensabas: «{dije}».{' '}
            {dije === paso.observa.correcta
              ? '¡Acertaste!'
              : 'Ahora ya sabes lo que pasa de verdad.'}
          </p>
          <button type="button" className="jugar" onClick={() => onListo(malas.length === 0)}>
            Siguiente ›
          </button>
        </div>
      )}
    </div>
  )
}
