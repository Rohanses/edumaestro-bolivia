/**
 * «La semana de Ana» en Papá y mamá (paquete CHISPA, parte 5, 30-12-2026).
 * Maqueta: https://claude.ai/artifact/29Q5Bj9mwkHuShNws4oHC8 (pantalla Semana).
 * Los datos salen de lib/juegosFamilia/semanaFamilia.js: lo de la cuenta más
 * el diario de este celular.
 */
import { useMemo } from 'react'
import { ICONO, img3d } from '../../lib/juegosFamilia/imagenes3d.js'
import { totalMonedas } from '../../lib/juegosFamilia/escalera.js'
import {
  chispasDeLaSemana,
  hoyLocal,
  resumenSemana,
  textoWhatsApp,
} from '../../lib/juegosFamilia/semanaFamilia.js'
import { esChispa } from '../../lib/sitio.js'
import './semanaFamilia.css'

const DIAS = ['L', 'M', 'M', 'J', 'V', 'S', 'D']
const MEDALLA = {
  oro: { emoji: '🥇', nombre: 'Oro' },
  plata: { emoji: '🥈', nombre: 'Plata' },
  bronce: { emoji: '🥉', nombre: 'Bronce' },
}

/**
 * `onTema(vista)` abre la cartilla en el tema que más le cuesta (Primaria);
 * sin él, `onJugar` abre sus juegos.
 */
export default function SemanaFamilia({ hijo, prog, hoy = hoyLocal(), onTema, onJugar }) {
  const r = useMemo(() => resumenSemana(hijo.id, prog, hoy), [hijo.id, prog, hoy])
  const chispas = useMemo(
    () => (prog ? chispasDeLaSemana(hijo.id, totalMonedas(prog), hoy) : 0),
    [hijo.id, prog, hoy],
  )
  const sitio = esChispa() ? 'chispa.pdcfaster.com' : 'pdcfaster.com'
  const texto = textoWhatsApp(hijo.apodo, r, chispas, sitio)
  const abrirTema =
    r.cuesta?.vista && onTema ? () => onTema(r.cuesta.vista) : onJugar ? () => onJugar() : null

  return (
    <section className="semana-familia" aria-label={`La semana de ${hijo.apodo}`}>
      <div className="sf-cabeza">
        <img src="/buho.webp" alt="" className="sf-buho" />
        <div className="min-w-0">
          <p className="sf-para">Para papá y mamá · de lunes a domingo</p>
          <h3 className="sf-titulo">La semana de {hijo.apodo}</h3>
        </div>
      </div>

      <div className="sf-tarjeta">
        <div className="sf-fila">
          <span>Días que jugó</span>
          <b className="sf-cuantos">
            <img src={img3d(ICONO.racha)} alt="" /> {r.diasJugados} de 7
          </b>
        </div>
        <div className="sf-dias">
          {DIAS.map((d, i) => (
            <div key={`${d}${i}`}>
              {r.dias[i] ? (
                <img src={img3d(ICONO.jugar)} alt="Jugó" />
              ) : (
                <span className="sf-vacio" aria-label="No jugó" />
              )}
              {d}
            </div>
          ))}
        </div>
        <div className="sf-numeros">
          <div className="sf-azul">
            <img src={img3d(ICONO.mando)} alt="" />
            <b>{r.juegos}</b>
            <span>{r.juegos === 1 ? 'juego' : 'juegos'}</span>
          </div>
          <div className="sf-amarillo">
            <img src={img3d(ICONO.medalla)} alt="" />
            <b>{r.medallas.length}</b>
            <span>{r.medallas.length === 1 ? 'medalla' : 'medallas'}</span>
          </div>
          <div className="sf-verde">
            <img src={img3d(ICONO.moneda)} alt="" />
            <b>{chispas}</b>
            <span>chispas</span>
          </div>
        </div>
        {r.medallas.slice(0, 3).map((m) => (
          <p key={m.clave} className="sf-medalla">
            <span aria-hidden="true">{MEDALLA[m.medalla].emoji}</span>
            {MEDALLA[m.medalla].nombre} en «{m.tema}»
          </p>
        ))}
        {!r.diasJugados ? (
          <p className="sf-nada">
            Esta semana {hijo.apodo} todavía no jugó. Con 10 minutos al día alcanza.
          </p>
        ) : null}
      </div>

      {r.cuesta ? (
        <div className="sf-cuesta">
          <p className="sf-para">Lo que más le cuesta</p>
          <p className="sf-cuesta-tema">
            {r.cuesta.tema}: {r.cuesta.aciertos} de {r.cuesta.total} en la prueba
          </p>
          {abrirTema ? (
            <button type="button" className="sf-boton sf-principal" onClick={abrirTema}>
              Jugar ese tema juntos
            </button>
          ) : null}
        </div>
      ) : null}

      <a
        className="sf-boton sf-whatsapp"
        href={`https://wa.me/?text=${encodeURIComponent(texto)}`}
        target="_blank"
        rel="noopener noreferrer"
      >
        Compartir por WhatsApp
      </a>
      <p className="sf-nota">
        Los juegos de la cartilla y las pruebas se anotan en este celular: si cambian de celular,
        esa parte de la semana empieza de cero.
      </p>
    </section>
  )
}
