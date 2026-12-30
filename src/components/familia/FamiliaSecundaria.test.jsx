// @vitest-environment happy-dom
import { afterEach, beforeEach, describe, expect, it, vi } from 'vitest'
import { act, cleanup, fireEvent, render } from '../../test/domTesting.js'
import FamiliaSecundaria from './FamiliaSecundaria.jsx'
import { LECTURAS } from '../../lib/familiaSecundaria/lecturas.js'
import { progresoVacio } from '../../lib/juegosFamilia/escalera.js'
import { POR_QUE_NO } from '../../lib/familiaSecundaria/porQueNo.js'

let guardado = {}
vi.mock('../../lib/juegosFamilia/progreso.js', () => ({
  sincronizarJugados: async () => null,
  cargarProgreso: async () => ({ ...guardado }),
  guardarProgreso: vi.fn(async (_hijo, id, pr) => {
    guardado[id] = pr
  }),
  minutosHoy: () => 0,
  metaDelCurso: async () => null,
  sumarSegundos: () => {},
}))

const hijo = { id: 'h2', apodo: 'Lucía', nivel: 'Secundaria', grado: 4, paralelo: 'A' }
const Marco = ({ titulo, children }) => (
  <div>
    <h1>{titulo}</h1>
    {children}
  </div>
)
const boton = (texto) =>
  [...document.querySelectorAll('button')].find((b) => b.textContent.includes(texto))

async function montar(verActividad = () => <p>Actividad en casa</p>) {
  render(
    <FamiliaSecundaria hijo={hijo} Marco={Marco} onVolver={() => {}} verActividad={verActividad} />,
  )
  await act(async () => {})
}

/** Busca la pregunta en las lecturas y toca la opción correcta. */
function responderBien() {
  const q = document.querySelector('.pregunta').textContent
  const p = LECTURAS.flatMap((l) => l.preguntas).find((x) => x.q === q)
  fireEvent.click([...document.querySelectorAll('.op')].find((b) => b.textContent === p.ops[p.ok]))
  act(() => vi.advanceTimersByTime(1100))
}

// Con la prueba de inicio ya hecha, para que «Jugar» abra una ronda normal.
const yaEmpezo = () => ({
  ...progresoVacio(),
  historial: [{ fecha: '2026-10-01', nivel: 'N', inicio: true, tipo: 'inicio' }],
})

beforeEach(() => {
  guardado = { 'sec-lec': yaEmpezo(), 'sec-log': yaEmpezo() }
  // La rotación de juegos vive en el celular: cada prueba empieza de cero.
  localStorage.clear()
  // La mayoría de las pruebas usan la lista; las del mapa la cambian.
  localStorage.setItem('familia-vista', 'lista')
})
afterEach(() => {
  cleanup()
  vi.useRealTimers()
})

describe('FamiliaSecundaria', () => {
  it('muestra las cinco capacidades: dos con juego y tres en casa', async () => {
    await montar()
    expect(document.querySelectorAll('.cap')).toHaveLength(5)
    expect(document.querySelectorAll('.cap .cap-botones')).toHaveLength(2)
    expect(boton('Lugares · 0 de 12')).toBeTruthy()
  })

  it('una ronda de Lectura toda bien sube a 🌿 y da monedas', async () => {
    vi.useFakeTimers()
    await montar()
    fireEvent.click(document.querySelectorAll('.cap')[0].querySelector('.jugar'))
    expect(document.querySelector('.texto-sec')).toBeTruthy()
    for (let k = 0; k < 6; k++) responderBien()
    await act(async () => {})
    expect(guardado['sec-lec'].nivel).toBe('P')
    expect(guardado['sec-lec'].monedas).toBe(8)
    expect(document.querySelector('.resultado h2').textContent).toBe('¡Lo lograste!')
  })

  it('la pista cuenta como ayuda', async () => {
    vi.useFakeTimers()
    await montar()
    fireEvent.click(document.querySelectorAll('.cap')[0].querySelector('.jugar'))
    fireEvent.click(boton('Ver una pista'))
    expect(document.querySelector('.pista')).toBeTruthy()
    responderBien()
    expect(document.querySelector('.puntos i').className).toContain('ayu')
  })

  it('si falla dos veces, explica cuál era la buena y espera a que toque «Entendí»', async () => {
    vi.useFakeTimers()
    await montar()
    fireEvent.click(document.querySelectorAll('.cap')[0].querySelector('.jugar'))
    const q = document.querySelector('.pregunta').textContent
    const p = LECTURAS.flatMap((l) => l.preguntas).find((x) => x.q === q)
    const malas = () =>
      [...document.querySelectorAll('.op')].filter(
        (b) => b.textContent !== p.ops[p.ok] && !b.disabled,
      )
    fireEvent.click(malas()[0])
    fireEvent.click(malas()[0])
    const explica = document.querySelector('.explica')
    expect(explica.textContent).toContain('Lo correcto es')
    expect(explica.textContent).toContain(p.ops[p.ok])
    act(() => vi.advanceTimersByTime(8000))
    expect(document.querySelector('.pregunta').textContent).toBe(q)
    fireEvent.click(boton('Entendí'))
    expect(document.querySelector('.explica')).toBeNull()
    expect(document.querySelector('.pregunta').textContent).not.toBe(q)
  })

  it('al equivocarse, el mensaje habla de la opción que eligió (no la misma pista para todas)', async () => {
    vi.useFakeTimers()
    await montar()
    fireEvent.click(document.querySelectorAll('.cap')[0].querySelector('.jugar'))
    const q = document.querySelector('.pregunta').textContent
    const lectura = LECTURAS.find((l) => l.preguntas.some((x) => x.q === q))
    const k = lectura.preguntas.findIndex((x) => x.q === q)
    const p = lectura.preguntas[k]
    const malas = () =>
      [...document.querySelectorAll('.op')].filter(
        (b) => b.textContent !== p.ops[p.ok] && !b.disabled,
      )
    const primera = malas()[0].textContent
    fireEvent.click(malas()[0])
    expect(document.querySelector('.pista').textContent).toContain(
      POR_QUE_NO[`${lectura.id}.${k}`][primera],
    )
    const segunda = malas()[0].textContent
    fireEvent.click(malas()[0])
    expect(document.querySelector('.explica').textContent).toContain(
      POR_QUE_NO[`${lectura.id}.${k}`][segunda],
    )
  })

  it('en Escritura, lo que cuenta la familia mueve la escalera', async () => {
    await montar(({ onRegistrado }) => (
      <button type="button" onClick={() => onRegistrado({ resultado: 'si' })}>
        Guardar cómo les fue
      </button>
    ))
    fireEvent.click(document.querySelectorAll('.cap')[2].querySelector('.jugar'))
    fireEvent.click(boton('Guardar cómo les fue'))
    await act(async () => {})
    expect(guardado['sec-esc']).toMatchObject({ nivel: 'P', monedas: 8 })
  })

  it('cada vez toca otro juego de la capacidad, y se puede elegir uno', async () => {
    await montar()
    const lec = () => document.querySelectorAll('.cap')[0]
    fireEvent.click(lec().querySelector('.jugar'))
    expect(document.querySelector('.tipo-juego').textContent).toContain('Detective de textos')
    fireEvent.click(boton('Salir'))
    fireEvent.click(lec().querySelector('.jugar'))
    expect(document.querySelector('.tipo-juego').textContent).toContain('Sinónimos en la oración')
    fireEvent.click(boton('Salir'))
    const chips = lec().querySelectorAll('.sec-chip')
    expect(chips.length).toBeGreaterThanOrEqual(20)
    fireEvent.click([...chips].find((b) => b.textContent.includes('Lee el cuadro')))
    expect(document.querySelector('.tipo-juego').textContent).toContain('Lee el cuadro')
    expect(document.querySelectorAll('.op').length).toBeGreaterThanOrEqual(3)
  })

  it('por defecto se ve el mapa del altiplano: 5 zonas y 20 paradas', async () => {
    localStorage.removeItem('familia-vista')
    await montar()
    expect(document.querySelector('.mapa-pantalla.mapa-sec')).toBeTruthy()
    expect(document.querySelectorAll('.zona')).toHaveLength(5)
    expect(document.querySelectorAll('.parada')).toHaveLength(20)
    fireEvent.click(document.querySelector('.juega-aqui'))
    expect(document.querySelector('.hoja-parada h3').textContent).toMatch(/Lectura|lectora/i)
    fireEvent.click(boton('Ver como lista'))
    expect(document.querySelectorAll('.cap')).toHaveLength(5)
    expect(localStorage.getItem('familia-vista')).toBe('lista')
  })

  it('la primera vez, una prueba de inicio sin pistas lo ubica en su escalón', async () => {
    vi.useFakeTimers()
    guardado = {}
    await montar()
    const lec = document.querySelectorAll('.cap')[0]
    expect(lec.querySelector('.jugar').textContent).toContain('prueba de 3 min')
    fireEvent.click(lec.querySelector('.jugar'))
    expect(document.querySelector('.prueba-aviso')).toBeTruthy()
    expect(boton('Ver una pista')).toBeFalsy()
    for (let k = 0; k < 6; k++) responderBien()
    await act(async () => {})
    expect(guardado['sec-lec'].nivel).toBe('L')
    expect(guardado['sec-lec'].historial.at(-1)).toMatchObject({ inicio: true })
    expect(document.querySelector('.ubicado h2').textContent).toContain('Ya lo hace')
  })

  it('«Mi cartilla»: temas por materia y trimestre; la medalla pide todos los juegos del tema', async () => {
    await montar()
    fireEvent.click(boton('Mi cartilla'))
    expect(document.querySelector('.cartilla h2').textContent).toBe('Mi cartilla')
    expect(document.querySelector('.cartilla').textContent).toContain('4.° de Secundaria')
    fireEvent.click(boton('Matemática'))
    fireEvent.click(boton('1.er trimestre'))
    fireEvent.click(boton('Números complejos'))
    fireEvent.click(boton('Las potencias de i'))
    expect(document.querySelector('.juego-ciencia')).toBeTruthy()
    if (document.querySelector('.pr-leccion')) fireEvent.click(boton('Ya lo sé, jugar'))
    // Parejas ya no son preguntas (30-12-2026): se unen tocando las dos.
    expect(document.querySelector('.tb-une')).toBeTruthy()
    for (let mesa = 0; mesa < 3 && !document.querySelector('.vl-fin'); mesa++) {
      const [izq, der] = document.querySelectorAll('.tb-col')
      for (const a of izq.querySelectorAll('.tb-tarjeta')) {
        for (const b of der.querySelectorAll('.tb-tarjeta:not(:disabled)')) {
          fireEvent.click(a)
          fireEvent.click(b)
          if (a.disabled) break
        }
      }
      fireEvent.click(boton('Seguir'))
    }
    expect(document.querySelector('.vl-fin h2').textContent).toBe('¡Lo lograste!')
    fireEvent.click(boton('A la cartilla'))
    // Desde el paquete CHISPA (30-12-2026) el tema trae 3 juegos: uno solo no da medalla.
    expect(document.querySelector('.ca-tema.con-medalla')).toBeNull()
    expect(document.querySelector('.cartilla').textContent).toContain('1 de 3 juegos')
  })

  it('desde la cartilla, un juego de lectura de siempre vuelve a la cartilla', async () => {
    await montar()
    fireEvent.click(boton('Mi cartilla'))
    fireEvent.click(boton('Lenguaje'))
    fireEvent.click(boton('1.er trimestre'))
    // «Argumentar» es el primer tema: ya viene abierto.
    fireEvent.click(boton('Razones que convencen'))
    expect(document.querySelector('.pregunta')).toBeTruthy()
    fireEvent.click(boton('Salir') ?? document.querySelector('.salir'))
    expect(document.querySelector('.cartilla')).toBeTruthy()
  })
})
