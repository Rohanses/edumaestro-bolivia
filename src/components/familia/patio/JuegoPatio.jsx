import { useEffect, useMemo, useState } from 'react'
import { RETOS_PATIO, cursosAbiertos } from '../../../lib/juegosFamilia/patio.js'
import { sumarSegundos } from '../../../lib/juegosFamilia/progreso.js'
import { img3d } from '../../../lib/juegosFamilia/imagenes3d.js'
import { CuadernoCuentas } from '../Columna.jsx'
import { BotonOir } from '../chiquito.jsx'
import { decir, sonidoPrendido, useChico, useKusiDice } from '../chiquitoVoz.js'
import './patio.css'

/**
 * El molde de los juegos del patio (dueño, 14-11-2026: «crea los juegos que
 * propusiste»). Todos se juegan igual que el ábaco: una portada para elegir el
 * modo y una ronda de retos. Resuelto al primer intento es «solo»; con pista o
 * al segundo intento, «con ayuda»; si se mira la respuesta, «no». Así cada
 * juego suma monedas y escalera en su aprendizaje del Anexo 1.
 *
 * Cada juego (components/familia/patio/juegos.jsx) da:
 *   modos(grado) → [{ k, nombre, d, ic }]   aprendizaje(grado, modo) → id
 *   armar(grado, nivel, modo) → retos        inicial(reto) → valor
 *   revisar(reto, valor) → { ok, msg }       pista(reto, valor) → texto
 *   respuesta(reto) → valor                  enunciado(reto) → { titulo, sub }
 *   Area({ reto, valor, setValor, listo, nivel }) → la parte para tocar
 */
/** El modo del juego que trabaja ese aprendizaje en ese curso (o null). */
function modoDelAprendizaje(juego, grado, aprendizaje) {
  if (!aprendizaje) return null
  return juego.modos(grado).find((m) => juego.aprendizaje(grado, m.k) === aprendizaje)?.k ?? null
}

export default function JuegoPatio({
  juego,
  inicio = null,
  hijo,
  prDe,
  animal,
  cabeza,
  compa,
  avance,
  onSalir,
  onTerminar,
}) {
  // Dueño, 14-11-2026: empieza en su curso, pero si ya puede, avanza. El curso
  // siguiente se abre al superar (✅) el de abajo; el suyo nunca se cierra.
  // Desde el reto de vacaciones (`inicio`) abre en el curso y el aprendizaje
  // del día, directo a la ronda.
  const [grado, setGrado] = useState(() => Number(inicio?.grado) || Number(hijo.grado))
  const [modo, setModo] = useState(() => modoDelAprendizaje(juego, Number(inicio?.grado) || Number(hijo.grado), inicio?.aprendizaje))
  // Un juego con tutorial lo muestra la primera vez (en este celular); después,
  // con «¿Cómo se usa?» en la portada.
  const claveTut = `familia-tutorial:${hijo.id}:${juego.id}`
  const [verTutorial, setVerTutorial] = useState(() => {
    if (!juego.Tutorial) return false
    try {
      return !localStorage.getItem(claveTut)
    } catch {
      return false
    }
  })
  useEffect(() => {
    if (!modo) return undefined
    const t = setInterval(() => sumarSegundos(hijo.id, 1), 1000)
    return () => clearInterval(t)
  }, [modo, hijo.id])
  if (verTutorial && juego.Tutorial) {
    const listo = () => {
      try {
        localStorage.setItem(claveTut, '1')
      } catch {
        /* sin almacenamiento: lo verá otra vez */
      }
      setVerTutorial(false)
    }
    return (
      <section className={`pt-juego juego-${juego.id}`} aria-label={juego.titulo}>
        {cabeza
          ? cabeza({ id: juego.aprendizaje(grado, juego.modos(grado)[0]?.k), onSalir })
          : null}
        <juego.Tutorial onListo={listo} />
      </section>
    )
  }
  if (!modo)
    return (
      <Portada
        onTutorial={juego.Tutorial ? () => setVerTutorial(true) : null}
        juego={juego}
        hijo={hijo}
        grado={grado}
        prDe={prDe}
        animal={animal}
        cabeza={cabeza}
        compa={compa}
        avance={avance}
        onGrado={setGrado}
        onSalir={onSalir}
        onElegir={setModo}
      />
    )
  const id = juego.aprendizaje(grado, modo)
  return (
    <Ronda
      key={`${grado}-${modo}`}
      juego={juego}
      hijo={hijo}
      grado={grado}
      modo={modo}
      id={id}
      nivel={prDe(id)?.nivel ?? 'N'}
      cabeza={cabeza}
      compa={compa}
      onSalir={() => setModo(null)}
      onTerminar={(fin) => onTerminar(fin, id)}
    />
  )
}

function Portada({
  juego,
  hijo,
  grado,
  prDe,
  animal,
  cabeza,
  compa,
  avance,
  onGrado,
  onSalir,
  onElegir,
  onTutorial,
}) {
  const modos = juego.modos(grado)
  const id = modos[0] ? juego.aprendizaje(grado, modos[0].k) : null
  const abiertos = cursosAbiertos(juego, hijo.grado, prDe)
  const sig = abiertos.at(-1) + 1
  const sigM = sig <= 6 ? juego.modos(sig)[0]?.k : null
  const haySig = Boolean(sigM && juego.aprendizaje(sig, sigM))
  const chico = useChico()
  // Modo chiquito: Kusi saluda y dice qué se puede jugar.
  const bienvenida = `${juego.saludo(hijo)} Puedes elegir: ${modos.map((m) => m.nombre).join(', ')}.`
  useKusiDice(bienvenida, `${juego.id}-${grado}`)
  return (
    <section
      className={`pt-juego pt-camino juego-${juego.id} ${chico ? 'chiquito' : ''}`}
      aria-label={juego.titulo}
    >
      {cabeza ? cabeza({ id, onSalir }) : null}
      <div className="escena">
        <div className="tipo-juego">
          <span className="chip-juego">
            {animal ? <img className="ic3d" src={img3d(animal)} alt="" /> : null} {juego.titulo}
          </span>
        </div>
        {abiertos.length > 1 || haySig ? (
          <div className="pt-cursos" role="group" aria-label="Curso">
            {abiertos.map((g) => (
              <button
                key={g}
                type="button"
                className="pt-curso"
                aria-pressed={g === grado}
                onClick={() => onGrado(g)}
              >
                {/* Dueño, 19-11-2026: «¿segundo de Inicial o de Primaria?». */}
                {g}.° Prim.
                {g === Number(hijo.grado) ? <small>Su curso</small> : <small>¡Abierto!</small>}
              </button>
            ))}
            {haySig ? (
              <span
                className="pt-curso cerrado"
                title={`Se abre al superar ${sig - 1}.° de Primaria`}
              >
                🔒 {sig}.° Prim.<small>Al superar {sig - 1}.°</small>
              </span>
            ) : null}
          </div>
        ) : null}
        {id && avance ? avance({ id, grado }) : null}
        <div className="pt-modos">
          {modos.map((m) => (
            <button
              key={m.k}
              type="button"
              className="pt-modo"
              onClick={() => {
                if (chico && sonidoPrendido()) decir(m.nombre)
                onElegir(m.k)
              }}
            >
              <span className="pt-ic" aria-hidden="true">
                {m.ic}
              </span>
              <span>
                <b>{m.nombre}</b>
                <span>{m.d}</span>
              </span>
              <span className="pt-jugar" aria-hidden="true">
                ▶
              </span>
            </button>
          ))}
        </div>
        <BotonOir texto={bienvenida} />
        <p className="pt-nota">
          {juego.nota ?? `${RETOS_PATIO} retos por ronda. Al final ves cómo te fue.`}
        </p>
        {onTutorial ? (
          <button type="button" className="pt-tutorial" onClick={onTutorial}>
            ❓ ¿Cómo se usa?
          </button>
        ) : null}
        {compa ? (
          compa({ estado: 'espera', texto: juego.saludo(hijo), clave: 'portada' })
        ) : (
          <div className="pt-globo">
            <p>{juego.saludo(hijo)}</p>
          </div>
        )}
      </div>
    </section>
  )
}

function Ronda({ juego, hijo, grado, modo, id, nivel, cabeza, compa, onSalir, onTerminar }) {
  const retos = useMemo(() => juego.armar(grado, nivel, modo), [juego, grado, nivel, modo])
  const [i, setI] = useState(0)
  const [valor, setValor] = useState(() => juego.inicial(retos[0]))
  const [res, setRes] = useState([])
  const [marca, setMarca] = useState({ fallos: 0, pista: false })
  const [msg, setMsg] = useState({ tipo: '', texto: '' })
  const [listo, setListo] = useState(false)
  const reto = retos[i]
  const conCuentas =
    typeof juego.cuentas === 'function' ? juego.cuentas(reto, grado) : Boolean(juego.cuentas)
  const { titulo, sub } = juego.enunciado(reto, nivel, valor)
  const chico = useChico()
  // Modo chiquito: cada reto se dice al aparecer, y también lo que responde
  // Kusi al revisar. Un juego que ya lee solo (las historietas) avisa con hablaSolo.
  const enVoz = juego.hablaSolo ? '' : `${titulo}. ${sub ?? ''}`
  useKusiDice(enVoz, `reto-${i}`)
  useEffect(() => {
    if (!chico || !msg.texto || !sonidoPrendido()) return undefined
    const t = setTimeout(() => decir(msg.texto), 300)
    return () => clearTimeout(t)
  }, [chico, msg.texto])

  const cambiar = (v) => {
    if (listo) return
    setValor(v)
    setMsg({ tipo: '', texto: '' })
  }
  const revisar = () => {
    const r = juego.revisar(reto, valor)
    // Un reto de varios pasos (el ábaco al multiplicar): pasa al siguiente.
    if (r.avanza) {
      setValor(r.avanza)
      setMsg({ tipo: 'bien', texto: r.msg })
      return
    }
    // Un reto que todavía no se puede revisar (el cronómetro lector sin
    // terminar de leer): avisa, pero no cuenta como intento fallido.
    if (r.espera) {
      setMsg({ tipo: 'pista', texto: r.msg })
      return
    }
    if (r.ok) {
      // El juego puede decir cómo contó (el cronómetro, por las palabras bien leídas).
      setRes((x) => [...x, r.res ?? (marca.fallos || marca.pista ? 'ayuda' : 'solo')])
      setListo(true)
      setMsg({ tipo: 'bien', texto: r.msg ?? '¡Muy bien!' })
      return
    }
    setMarca((m) => ({ ...m, fallos: m.fallos + 1 }))
    setMsg({ tipo: 'mal', texto: r.msg ?? 'Todavía no. Mira otra vez.' })
  }
  const darPista = () => {
    setMarca((m) => ({ ...m, pista: true }))
    setMsg({ tipo: 'pista', texto: juego.pista(reto, valor, nivel) })
  }
  const verRespuesta = () => {
    setValor(juego.respuesta(reto))
    setRes((x) => [...x, 'no'])
    setListo(true)
    setMsg({ tipo: 'pista', texto: juego.explicar?.(reto) ?? 'Así es. Mira bien para el próximo.' })
  }
  const siguiente = () => {
    if (i + 1 >= retos.length) return onTerminar({ res, errores: [], fallos: [], miniReto: false })
    setI(i + 1)
    setValor(juego.inicial(retos[i + 1]))
    setMarca({ fallos: 0, pista: false })
    setMsg({ tipo: '', texto: '' })
    setListo(false)
  }
  const { Area } = juego
  const nombreModo = juego.modos(grado).find((m) => m.k === modo)?.nombre
  const estado =
    msg.tipo === 'bien'
      ? 'bien'
      : msg.tipo === 'mal'
        ? 'mal'
        : msg.tipo === 'pista'
          ? 'piensa'
          : 'espera'
  const texto =
    msg.texto ||
    juego.ayuda?.(reto, nivel) ||
    (i === 0
      ? `¡Hola, ${hijo.apodo}! Si no te sale, pide una pista.`
      : 'Tú puedes. Piensa con calma.')
  return (
    <section
      className={`pt-juego pt-camino juego-${juego.id} ${chico ? 'chiquito' : ''}`}
      aria-label={juego.titulo}
    >
      {cabeza ? (
        cabeza({ id, res, total: retos.length, i, nivel, onSalir })
      ) : (
        <div className="pt-hud">
          <button type="button" className="pt-redondo" aria-label="Volver" onClick={onSalir}>
            ‹
          </button>
          <span className="pt-titulo">{nombreModo}</span>
        </div>
      )}
      <div className="escena">
        <div className="tipo-juego">
          <span className="chip-juego">
            {nombreModo}
            {grado !== Number(hijo.grado) ? ` · ${grado}.°` : ''} · {i + 1} de {retos.length}
          </span>
        </div>
        <div className="pt-enunciado">
          <strong>{titulo}</strong>
          {sub ? <small>{sub}</small> : null}
          {enVoz ? <BotonOir texto={enVoz}>Escuchar</BotonOir> : null}
        </div>
        <Area
          key={i}
          reto={reto}
          valor={valor}
          setValor={cambiar}
          listo={listo}
          nivel={nivel}
          hijo={hijo}
          grado={grado}
        />
        {conCuentas && !listo ? <CuadernoCuentas key={`cc-${i}`} /> : null}
        <div className="pt-botones">
          {listo ? (
            <button type="button" className="pt-btn" onClick={siguiente}>
              {i + 1 >= retos.length ? 'Ver cómo me fue ›' : 'Siguiente ›'}
            </button>
          ) : (
            <>
              <button type="button" className="pt-btn sec" onClick={darPista}>
                💡 Pista
              </button>
              {juego.deshacer ? (
                <button
                  type="button"
                  className="pt-btn sec"
                  disabled={!juego.deshacer(reto, valor)}
                  onClick={() => {
                    const v = juego.deshacer(reto, valor)
                    if (v) cambiar(v)
                  }}
                >
                  ↩ Borrar
                </button>
              ) : null}
              {marca.fallos >= 2 ? (
                <button type="button" className="pt-btn sec" onClick={verRespuesta}>
                  Ver cómo es
                </button>
              ) : null}
              {/* «Limpiar» siempre está: antes desaparecía al segundo error. */}
              <button
                type="button"
                className="pt-btn sec"
                onClick={() =>
                  cambiar(juego.limpiar ? juego.limpiar(reto, valor) : juego.inicial(reto))
                }
              >
                Limpiar
              </button>
              <button type="button" className="pt-btn" onClick={revisar}>
                Revisar
              </button>
            </>
          )}
        </div>
        {compa ? (
          compa({ estado, texto, clave: `${i}-${msg.tipo}-${msg.texto}` })
        ) : (
          <div className={`pt-msg ${msg.tipo}`} aria-live="polite">
            {texto}
          </div>
        )}
      </div>
    </section>
  )
}

/** Respuestas para elegir: varios juegos preguntan así. */
export function Opciones({ opciones, valor, setValor, listo, etiqueta = (o) => o }) {
  return (
    <div
      className={`pt-opciones opciones ${opciones.some((o) => String(etiqueta(o)).length > 14) ? 'largas' : ''}`}
      role="group"
      aria-label="Respuestas"
    >
      {opciones.map((o) => (
        <button
          key={String(o)}
          type="button"
          className={`pt-op op ${valor === o ? 'elegida' : ''}`}
          aria-pressed={valor === o}
          disabled={listo}
          onClick={() => setValor(o)}
        >
          {etiqueta(o)}
        </button>
      ))}
    </div>
  )
}
