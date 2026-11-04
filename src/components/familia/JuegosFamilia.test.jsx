// @vitest-environment happy-dom
import { afterEach, beforeEach, describe, expect, it, vi } from 'vitest'
import { act, cleanup, fireEvent, render, screen } from '../../test/domTesting.js'
import JuegosFamilia from './JuegosFamilia.jsx'

// El avance se guarda en la base (progreso.js crea el cliente de Supabase al
// cargar): aquí se sustituye por memoria para ver qué se guardaría.
let guardado = {}
vi.mock('../../lib/juegosFamilia/progreso.js', () => ({
  cargarProgreso: async () => ({ ...guardado }),
  guardarProgreso: vi.fn(async (_hijo, id, pr) => {
    guardado[id] = pr
  }),
  minutosHoy: () => 0,
  sumarSegundos: () => {},
}))

// La prueba de inicio saca 2 ejercicios de cada escalón; en ⭐ son problemas
// con texto. Para poder contestarlos aquí, los tres pares salen del primer
// escalón (sólo cambia la etiqueta del escalón).
vi.mock('../../lib/juegosFamilia/pruebaInicio.js', async (importOriginal) => {
  const real = await importOriginal()
  const { armarRonda } = await import('../../lib/juegosFamilia/generadores.js')
  return {
    ...real,
    armarPrueba: (id) =>
      real.NIVELES_PRUEBA.flatMap((n) =>
        armarRonda(id, 'N')
          .slice(0, 2)
          .map((e) => ({ ...e, nivelPrueba: n })),
      ),
  }
})

const hijo = {
  id: 'h1',
  apodo: 'Mateo',
  nivel: 'Primaria',
  grado: 3,
  paralelo: 'A',
  unidad_educativa: 'UE Prueba',
}
const Marco = ({ titulo, children }) => (
  <div>
    <h1>{titulo}</h1>
    {children}
  </div>
)

async function montar(pase) {
  render(
    <JuegosFamilia
      hijo={hijo}
      pase={pase}
      Marco={Marco}
      onVolver={() => {}}
      verActividad={() => <p>Actividad en casa</p>}
    />,
  )
  await act(async () => {})
}
/**
 * Ya hizo la prueba de inicio (lib/juegosFamilia/pruebaInicio.js) y quedó en
 * 🌱: así «Jugar» abre la ronda de siempre y no la prueba.
 */
function yaHizoLaPrueba(id = 'mat-3-n-f0') {
  guardado[id] = {
    nivel: 'N',
    dias: [],
    repasoEn: null,
    historial: [{ fecha: '2026-10-01', nivel: 'N', inicio: true, tipo: 'inicio' }],
  }
}
const boton = (texto) =>
  [...document.querySelectorAll('button')].find((b) => b.textContent.includes(texto))

/** Lee la operación de la pantalla y toca la respuesta correcta. */
function responderBien() {
  const op = document.querySelector('.pregunta').textContent
  const [, x, signo, y] = op.match(/(\d+)\s*([×÷])\s*(\d+)/)
  const r = signo === '×' ? Number(x) * Number(y) : Number(x) / Number(y)
  fireEvent.click([...document.querySelectorAll('.op')].find((b) => b.textContent === String(r)))
  act(() => vi.advanceTimersByTime(1100))
}

beforeEach(() => {
  guardado = {}
  // Cada aprendizaje rota entre sus juegos: estas pruebas juegan el de siempre.
  localStorage.clear()
})
afterEach(() => {
  cleanup()
  vi.useRealTimers()
})

describe('JuegosFamilia', () => {
  it('primero se elige la materia: Matemática o Lenguaje, cada una con su avance', async () => {
    await montar()
    expect(boton('Matemática')).toBeTruthy()
    expect(boton('Lenguaje')).toBeTruthy()
    expect(document.querySelectorAll('.materia .avance')[0].textContent).toContain(
      '0 de 6 superados',
    )
    expect(boton('Matemática').textContent).toContain('Siguiente: Multiplicación y división exacta')
  })

  it('el camino tiene los 6 aprendizajes del Anexo 1 y marca el siguiente', async () => {
    await montar()
    fireEvent.click(boton('Matemática'))
    expect(document.querySelectorAll('.parada')).toHaveLength(6)
    expect(document.querySelector('.parada.aqui').textContent).toContain(
      'Multiplicación y división',
    )
  })

  it('en Lenguaje, expresión oral, producción de textos y fluidez son paradas en casa', async () => {
    await montar()
    fireEvent.click(boton('Lenguaje'))
    const enCasa = [...document.querySelectorAll('.parada')].filter((p) =>
      p.textContent.includes('🏠 Hacer en casa'),
    )
    expect(enCasa).toHaveLength(3)
    for (const p of enCasa)
      expect(p.querySelector('.dom').textContent).toMatch(
        /Expresión oral|Producción de textos|Fluidez lectora/,
      )
  })

  it('la operación va primero; el material sólo aparece si lo pide, y tapa las respuestas hasta terminar', async () => {
    yaHizoLaPrueba()
    await montar()
    fireEvent.click(boton('Matemática'))
    fireEvent.click(document.querySelector('.parada.aqui .jugar'))
    expect(document.querySelector('.pregunta').textContent).toMatch(/[×÷]/)
    expect(document.querySelector('.opciones').hidden).toBe(false)
    expect(document.querySelector('.mesa')).toBeNull()
    fireEvent.click(boton('¿No te sale') ?? document.querySelector('.grande-ayuda'))
    expect(document.querySelector('.mesa')).toBeTruthy()
    expect(document.querySelector('.opciones').hidden).toBe(true)
  })

  it('6 de 6 solo: sube a 🌿, lo festeja y guarda el avance con el informe del día', async () => {
    vi.useFakeTimers()
    yaHizoLaPrueba()
    await montar()
    fireEvent.click(boton('Matemática'))
    fireEvent.click(document.querySelector('.parada.aqui .jugar'))
    for (let k = 0; k < 6; k++) responderBien()
    await act(async () => {})
    expect(guardado['mat-3-n-f0'].nivel).toBe('P')
    expect(guardado['mat-3-n-f0'].historial.at(-1)).toMatchObject({
      solo: 6,
      ayuda: 0,
      no: 0,
      tipo: 'sube',
    })
    expect(screen.getByRole('dialog', { name: '¡Subiste de nivel!' })).toBeTruthy()
    expect(document.querySelector('.papa').textContent).toContain('Mateo resolvió todo solo')
    fireEvent.click(boton('¡Seguir!'))
    expect(screen.queryByRole('dialog')).toBeNull()
    fireEvent.click(boton('Volver al camino'))
    expect(document.querySelector('.parada .nodo img')).toBeTruthy()
  })

  it('arriba del juego va el aprendizaje del Anexo 1; la meta se llena y al terminar se compara', async () => {
    vi.useFakeTimers()
    // La vez pasada, en 🌱, resolvió 2 solo.
    guardado['mat-3-n-f0'] = {
      nivel: 'N',
      dias: [],
      repasoEn: null,
      historial: [{ fecha: '2026-10-01', nivel: 'N', solo: 2, ayuda: 0, no: 4, tipo: 'falta' }],
    }
    await montar()
    fireEvent.click(boton('Matemática'))
    fireEvent.click(document.querySelector('.parada.aqui .jugar'))
    const franja = document.querySelector('.franja')
    expect(franja.textContent).toContain('Multiplicación y división exacta de números naturales')
    expect(franja.textContent).not.toContain('Anexo 1')
    fireEvent.click(franja)
    expect(franja.textContent).toContain('Anexo 1 de la Estrategia Nacional 2026 · Matemática 3.°')
    expect(document.querySelector('.meta-vivo').textContent).toContain('0 de 5 solo')
    responderBien()
    expect(document.querySelector('.meta-vivo').textContent).toContain('1 de 5 solo')
    for (let k = 0; k < 5; k++) responderBien()
    await act(async () => {})
    expect(document.querySelector('.trabajo').textContent).toContain('Hoy trabajaste')
    expect(document.querySelector('.compara').textContent).toContain('¡4 más que la vez pasada!')
    expect(document.querySelector('.subida')).toBeTruthy()
  })

  it('al terminar, el siguiente nivel y el siguiente aprendizaje están a un toque', async () => {
    vi.useFakeTimers()
    yaHizoLaPrueba()
    await montar()
    fireEvent.click(boton('Matemática'))
    fireEvent.click(document.querySelector('.parada.aqui .jugar'))
    for (let k = 0; k < 6; k++) responderBien()
    await act(async () => {})
    fireEvent.click(boton('¡Seguir!'))
    const sigue = document.querySelector('.que-sigue')
    expect(sigue.textContent).toContain('¿Qué sigue?')
    expect(boton('Jugar el siguiente nivel 🌿')).toBeTruthy()
    expect(boton('Jugar otra vez')).toBeUndefined()
    const sig = boton('Siguiente aprendizaje')
    expect(sig.textContent).toContain('fracciones homogéneas')
    fireEvent.click(sig)
    expect(document.querySelector('.franja').textContent).toContain('racci')
  })

  it('Pase familia vencido: un juego gratis por materia, el resto con candado, lo de casa abierto', async () => {
    await montar({ estado: 'cerrado' })
    expect(document.querySelector('.tarjeta-pase').textContent).toContain('Terminó el pase')
    fireEvent.click(boton('Matemática'))
    const jugar = [...document.querySelectorAll('.parada .jugar')]
    expect(jugar.filter((b) => !b.classList.contains('candado'))).toHaveLength(1)
    expect(jugar.filter((b) => b.textContent.includes('🔒'))).toHaveLength(5)
    fireEvent.click(jugar.find((b) => b.textContent.includes('🔒')))
    expect(document.querySelector('.pase-planes').textContent).toContain('Bs 5')
    expect(document.querySelector('.pase-planes').textContent).toContain('Bs 10')
  })

  it('en la prueba gratis no hay candados', async () => {
    await montar({ estado: 'prueba', dias: 2, hasta: Date.now() + 2 * 864e5 })
    expect(document.querySelector('.tarjeta-pase').textContent).toContain('quedan 2 días')
    fireEvent.click(boton('Matemática'))
    expect(document.querySelectorAll('.parada .jugar.candado')).toHaveLength(0)
  })

  it('la primera vez hay una prueba de inicio sin ayudas que lo ubica en su escalón', async () => {
    vi.useFakeTimers()
    await montar()
    fireEvent.click(boton('Matemática'))
    const empezar = document.querySelector('.parada.aqui .jugar')
    expect(empezar.textContent).toContain('prueba de 3 min')
    fireEvent.click(empezar)
    expect(document.querySelector('.chip-juego').textContent).toContain('¿Por dónde empezamos?')
    expect(document.querySelector('.grande-ayuda')).toBeNull()
    expect(document.querySelector('.modos')).toBeNull()
    for (let k = 0; k < 6; k++) responderBien()
    await act(async () => {})
    // Todo bien: salta a ⭐, nunca a ✅ (eso pide dos días distintos).
    expect(guardado['mat-3-n-f0'].nivel).toBe('L')
    expect(guardado['mat-3-n-f0'].historial[0]).toMatchObject({ inicio: true, nivel: 'L' })
    expect(document.querySelector('.ubicado h2').textContent).toContain('Mateo empieza en ⭐')
    expect(document.querySelector('.u-familia').textContent).toContain('Logrado')
    fireEvent.click(boton('Jugar ahora'))
    expect(document.querySelector('.meta-vivo')).toBeTruthy()
  })

  it('un error en la prueba no da otra oportunidad: pasa a la siguiente', async () => {
    vi.useFakeTimers()
    await montar()
    fireEvent.click(boton('Matemática'))
    fireEvent.click(document.querySelector('.parada.aqui .jugar'))
    const op = document.querySelector('.pregunta').textContent
    const [, x, signo, y] = op.match(/(\d+)\s*([×÷])\s*(\d+)/)
    const r = signo === '×' ? Number(x) * Number(y) : Number(x) / Number(y)
    fireEvent.click([...document.querySelectorAll('.op')].find((b) => b.textContent !== String(r)))
    expect(document.querySelector('.op.ok')).toBeTruthy()
    act(() => vi.advanceTimersByTime(2700))
    expect(document.querySelector('.chip-juego').textContent).toContain('2 de 6')
  })

  it('«empezar desde el primer escalón» salta la prueba y no la vuelve a pedir', async () => {
    await montar()
    fireEvent.click(boton('Matemática'))
    fireEvent.click(document.querySelector('.parada.aqui .jugar'))
    fireEvent.click(boton('Prefiero empezar desde el primer escalón'))
    await act(async () => {})
    expect(guardado['mat-3-n-f0']).toMatchObject({ nivel: 'N' })
    expect(document.querySelector('.meta-vivo')).toBeTruthy()
  })

  it('la guía para seguir en casa se abre desde las materias, gratis aunque venza el pase', async () => {
    await montar({ estado: 'cerrado' })
    fireEvent.click(boton('Guía para seguir en casa'))
    await act(async () => {})
    expect(document.querySelector('.guia-familia').textContent).toContain('5 reglas de oro')
    fireEvent.click(boton('Matemática'))
    const filas = document.querySelectorAll('.g-aprendizajes li')
    expect(filas).toHaveLength(6)
    expect(filas[0].textContent).toContain('Multiplicación y división exacta')
    expect(filas[0].textContent).toContain('Platos con la misma cantidad')
    expect(boton('Descargar PDF')).toBeTruthy()
  })
})
