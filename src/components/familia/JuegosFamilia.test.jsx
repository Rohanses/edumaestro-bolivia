// @vitest-environment happy-dom
import { afterEach, beforeAll, beforeEach, describe, expect, it, vi } from 'vitest'
import { baseDe } from '../../lib/juegosFamilia/base.js'
import { act, cleanup, fireEvent, render, screen } from '../../test/domTesting.js'
import JuegosFamilia from './JuegosFamilia.jsx'
import { cargarGrado } from '../../lib/juegosFamilia/porGrado.js'
import { rachaDeDias } from '../../lib/juegosFamilia/escalera.js'

// El avance se guarda en la base (progreso.js crea el cliente de Supabase al
// cargar): aquí se sustituye por memoria para ver qué se guardaría.
let guardado = {}
const META_CHISPAS = { ninos: 14, jugaron_semana: 9, monedas: 1240, curso: '3.° A' }
let metaMock = META_CHISPAS
vi.mock('../../lib/juegosFamilia/progreso.js', () => ({
  sincronizarJugados: async () => null,
  cargarProgreso: async () => ({ ...guardado }),
  guardarProgreso: vi.fn(async (_hijo, id, pr) => {
    guardado[id] = pr
  }),
  minutosHoy: () => 0,
  metaDelCurso: async () => metaMock,
  sumarSegundos: () => {},
  retosHoy: () => 0,
  retosConMonedasHoy: () => 6,
  sumarReto: () => {},
}))

// La prueba de inicio saca 2 ejercicios de cada escalón; en ⭐ son problemas
// con texto. Para poder contestarlos aquí, los tres pares salen del primer
// escalón (sólo cambia la etiqueta del escalón).
vi.mock('../../lib/juegosFamilia/armarPrueba.js', async () => {
  const { NIVELES_PRUEBA } = await import('../../lib/juegosFamilia/pruebaInicio.js')
  const { armarRonda } = await import('../../lib/juegosFamilia/generadores.js')
  return {
    armarPrueba: (id) =>
      NIVELES_PRUEBA.flatMap((n) =>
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

async function montar(pase, encargo = null, h = hijo) {
  render(
    <JuegosFamilia
      hijo={h}
      pase={pase}
      encargo={encargo}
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
/** En el mapa: toca «¡Juega aquí!» sobre Kusi y abre la hoja del aprendizaje que sigue. */
function abrirSiguiente() {
  fireEvent.click(document.querySelector('.juega-aqui'))
  return document.querySelector('.hoja-parada')
}
const jugarDe = (hoja) => hoja.querySelector('.jugar:not(.casa-btn)')
function jugarSiguiente() {
  fireEvent.click(jugarDe(abrirSiguiente()))
}
/** Abre la hoja de cada zona del mapa y devuelve lo que pida `leer`. */
function cadaZona(leer) {
  return [...document.querySelectorAll('.zona')].map((z) => {
    fireEvent.click(z.querySelector('.letrero'))
    const hoja = document.querySelector('.hoja-parada')
    const r = leer(hoja)
    fireEvent.click(hoja.querySelector('.h-cerrar'))
    return r
  })
}
// El saludo del búho repite los nombres de las materias: sus botones se buscan aparte.
const boton = (texto) =>
  [...document.querySelectorAll('button')].find(
    (b) => b.textContent.includes(texto) && !b.closest('.buho-saluda'),
  )
const botonBuho = (texto) =>
  [...document.querySelectorAll('.buho-saluda button')].find((b) => b.textContent.includes(texto))

/** Lee la operación de la pantalla y toca la respuesta correcta. */
function responderBien() {
  const op = document.querySelector('.pregunta').textContent
  const [, x, signo, y] = op.match(/(\d+)\s*([×÷])\s*(\d+)/)
  const r = signo === '×' ? Number(x) * Number(y) : Number(x) / Number(y)
  fireEvent.click([...document.querySelectorAll('.op')].find((b) => b.textContent === String(r)))
  act(() => vi.advanceTimersByTime(1100))
}

// Lo de cada grado llega en su propio trozo; aquí ya está bajado.
beforeAll(() => Promise.all([1, 2, 3, 4, 5, 6].map(cargarGrado)))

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
  it('el búho saluda por el nombre y su materia abre la cartilla en esa materia', async () => {
    await montar()
    const buho = document.querySelector('.buho-saluda')
    expect(buho.textContent).toMatch(/¡Buen(os|as) (días|tardes|noches), /)
    expect(buho.textContent).toContain('¿Qué materia')
    await act(async () => fireEvent.click(botonBuho('Naturales')))
    expect(document.querySelector('.ca-materia.sel').textContent).toContain('Naturales')
  })

  it('primero se elige la materia: Matemática o Lenguaje, cada una con su avance', async () => {
    await montar()
    expect(boton('Matemática')).toBeTruthy()
    expect(boton('Lenguaje')).toBeTruthy()
    expect(document.querySelectorAll('.materia .avance')[0].textContent).toContain(
      '0 de 6 superados',
    )
    expect(boton('Matemática').textContent).toContain('Siguiente: Multiplicación y división exacta')
  })

  it('el mapa tiene una zona por aprendizaje del Anexo 1, con sus 4 escalones como paradas', async () => {
    await montar()
    fireEvent.click(boton('Matemática'))
    expect(document.querySelectorAll('.zona')).toHaveLength(6)
    expect(document.querySelectorAll('.mundo .parada')).toHaveLength(24)
    expect(document.querySelector('.zona.aqui .letrero').textContent).toContain(
      'Multiplicación y división',
    )
    // Kusi está en «Le cuesta» del primer aprendizaje; nada está cerrado.
    expect(document.querySelector('.parada.kusi-aqui').getAttribute('aria-label')).toContain(
      'Le cuesta',
    )
    expect(abrirSiguiente().textContent).toContain('Multiplicación y división exacta')
  })

  it('la familia puede ver los aprendizajes en lista y hacer la revisión del trimestre', async () => {
    yaHizoLaPrueba()
    await montar()
    fireEvent.click(boton('Matemática'))
    fireEvent.click(boton('Ver como lista'))
    expect(document.querySelectorAll('.m-lista li')).toHaveLength(6)
    fireEvent.click(document.querySelectorAll('.m-lista li button')[1])
    expect(document.querySelector('.hoja-parada').textContent).toContain('fracciones')
    fireEvent.click(document.querySelector('.hoja-parada .h-cerrar'))
    fireEvent.click(boton('Ver el mapa'))
    expect(document.querySelector('.m-lista')).toBeNull()
    // Ya jugó (la prueba): toca la revisión, con los 9 indicadores del Anexo 2.
    expect(document.querySelector('.m-punto')).toBeTruthy()
    fireEvent.click(boton('Revisión'))
    expect(document.querySelectorAll('.rv-lista li')).toHaveLength(9)
    const wa = document.querySelector('.rv-botones a')
    expect(decodeURIComponent(wa.href)).toContain('Anexo 2')
    fireEvent.click(boton('Guardar en este celular'))
    expect(document.querySelector('.rv-ok')).toBeTruthy()
  })

  it('si se traba 3 días en Le cuesta, la parada ofrece primero la base del grado anterior', async () => {
    guardado['mat-3-n-f0'] = {
      nivel: 'N',
      dias: [],
      repasoEn: null,
      historial: ['2026-10-01', '2026-10-02', '2026-10-03'].map((fecha) => ({
        fecha,
        nivel: 'N',
        solo: 1,
        ayuda: 2,
        no: 3,
        tipo: 'falta',
      })),
    }
    await montar()
    fireEvent.click(boton('Matemática'))
    expect(document.querySelector('.zona.aqui .letrero').textContent).toContain('Primero la base')
    const hoja = abrirSiguiente()
    expect(hoja.querySelector('.base-caja').textContent).toContain('3 días')
    fireEvent.click(boton('Practicar la base de 2.°'))
    expect(document.querySelector('.franja').textContent).toContain(
      baseDe('mat-3-n-f0').texto.slice(0, 20),
    )
  })

  it('cada materia tiene su propio paisaje', async () => {
    await montar()
    fireEvent.click(boton('Matemática'))
    const mat = document.querySelector('.mundo').style.backgroundImage
    fireEvent.click(document.querySelector('.m-hud .m-pill'))
    fireEvent.click(boton('Lenguaje'))
    expect(document.querySelector('.mundo').style.backgroundImage).not.toBe(mat)
    expect(document.querySelector('.zona .letrero').textContent).toContain('La playa')
  })

  it('en Lenguaje, expresión oral y producción de textos son paradas en casa; la fluidez tiene el cronómetro lector', async () => {
    await montar()
    fireEvent.click(boton('Lenguaje'))
    const enCasa = cadaZona((h) =>
      jugarDe(h) ? null : h.querySelector('.dom').textContent,
    ).filter(Boolean)
    expect(enCasa).toHaveLength(2)
    for (const t of enCasa) expect(t).toMatch(/Expresión oral|Producción de textos/)
    // Dueño, 18-11-2026: la fluidez se sigue leyendo en voz alta, con el celular midiendo.
    const fluidez = cadaZona((h) =>
      /Fluidez lectora/.test(h.querySelector('.dom').textContent)
        ? h.querySelector('.rincon-btn')?.textContent
        : null,
    ).filter(Boolean)
    expect(fluidez).toEqual(['⏱️ El cronómetro lector'])
  })

  it('la operación va primero; el material sólo aparece si lo pide, y tapa las respuestas hasta terminar', async () => {
    yaHizoLaPrueba()
    await montar()
    fireEvent.click(boton('Matemática'))
    jugarSiguiente()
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
    jugarSiguiente()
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
    fireEvent.click(boton('Al camino'))
    expect(document.querySelector('.mundo .parada .piedra img')).toBeTruthy()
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
    jugarSiguiente()
    const franja = document.querySelector('.franja')
    expect(franja.textContent).toContain('Multiplicación y división exacta de números naturales')
    expect(franja.textContent).not.toContain('Anexo 1')
    fireEvent.click(franja)
    expect(franja.textContent).toContain('Anexo 1 de la Estrategia Nacional 2026 · Matemática 3.°')
    expect(document.querySelector('.meta-vivo').textContent).toContain('0 de 5 sin ayuda')
    responderBien()
    expect(document.querySelector('.meta-vivo').textContent).toContain('1 de 5 sin ayuda')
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
    jugarSiguiente()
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

  it('el aprendizaje que mandó el maestro sigue gratis y la franja lo dice', async () => {
    await montar({ estado: 'cerrado' }, { id: 'mat-3-g-f0', docente: 'Rojas' })
    expect(document.querySelector('.tarjeta-pase').textContent).toContain(
      'Lo que mandó Prof. Rojas sigue gratis siempre',
    )
    // Con un aprendizaje de Matemática se entra directo a su camino.
    const jugar = cadaZona((h) => jugarDe(h)?.textContent ?? '')
    // El primero de la materia + el del maestro.
    expect(jugar.filter((t) => !t.includes('🔒'))).toHaveLength(2)
  })

  it('«En general» ya no abre todo el grado pasada la prueba (dueño, 09-11-2026)', async () => {
    await montar({ estado: 'cerrado' }, { id: 'pri-3-todo', docente: 'Rojas' })
    expect(document.querySelector('.tarjeta-pase').textContent).not.toContain('Lo que mandó')
    fireEvent.click(boton('Matemática'))
    const jugar = cadaZona((h) => jugarDe(h)?.textContent ?? '')
    expect(jugar.filter((t) => t.includes('🔒'))).toHaveLength(5)
  })

  it('Pase familia vencido: un juego gratis por materia, el resto con candado, lo de casa abierto', async () => {
    await montar({ estado: 'cerrado' })
    // Nunca pagó: terminó su prueba, no un pase.
    expect(document.querySelector('.tarjeta-pase').textContent).toContain(
      'Terminó la prueba gratis',
    )
    fireEvent.click(boton('Matemática'))
    const jugar = cadaZona((h) => jugarDe(h)?.textContent ?? '')
    expect(jugar.filter((t) => !t.includes('🔒'))).toHaveLength(1)
    expect(jugar.filter((t) => t.includes('🔒'))).toHaveLength(5)
    fireEvent.click(document.querySelectorAll('.zona .letrero')[1])
    fireEvent.click(jugarDe(document.querySelector('.hoja-parada')))
    expect(document.querySelector('.pase-planes').textContent).toContain('5 créditos')
    expect(document.querySelector('.pase-planes').textContent).toContain('10 créditos')
  })

  it('en la suma y resta / problemas del grado está «La tiendita de doña Rosa»', async () => {
    yaHizoLaPrueba()
    await montar()
    fireEvent.click(boton('Matemática'))
    const conTienda = cadaZona((h) => Boolean(h.querySelector('.chip-tienda')))
    expect(conTienda.filter(Boolean)).toHaveLength(1)
    fireEvent.click(document.querySelectorAll('.zona .letrero')[conTienda.indexOf(true)])
    fireEvent.click(document.querySelector('.hoja-parada .chip-tienda'))
    expect(document.querySelector('.tiendita').textContent).toContain('¿Qué quieres hacer hoy?')
  })

  it('el patio de juegos tiene la tiendita a la vista y al salir vuelve al patio', async () => {
    await montar()
    fireEvent.click(document.querySelector('.patio-boton'))
    expect(document.querySelector('h1').textContent).toBe('Patio de juegos de Mateo')
    const juegos = [...document.querySelectorAll('.patio-juego')]
    expect(juegos[0].textContent).toContain('La tiendita de doña Rosa')
    // Cuenta para el aprendizaje de su grado: suma monedas y escalera.
    expect(juegos[0].textContent).toContain('Cuenta para:')
    expect(juegos[1].textContent).toContain('El ábaco japonés')
    fireEvent.click(juegos[0])
    expect(document.querySelector('.tiendita')).toBeTruthy()
    fireEvent.click(document.querySelector('.tiendita [aria-label="Volver"]'))
    expect(document.querySelector('h1').textContent).toBe('Patio de juegos de Mateo')
  })

  it('el patio tiene el taller práctico del grado y la práctica vuelve al patio', async () => {
    await montar()
    fireEvent.click(document.querySelector('.patio-boton'))
    const taller = document.querySelector('.taller-patio')
    expect(taller.textContent).toContain('No necesitas la cartilla')
    for (const m of ['Artes', 'Educación Física', 'Musical', 'Ciencias Naturales'])
      expect(taller.textContent).toContain(m)
    fireEvent.click(taller.querySelector('.tp-juego'))
    expect(document.querySelector('.taller-patio')).toBeNull()
    fireEvent.click(screen.getAllByRole('button', { name: /Al patio/ })[0])
    expect(document.querySelector('h1').textContent).toBe('Patio de juegos de Mateo')
  })

  it('el tutorial del ábaco avanza sólo cuando el ábaco marca el número pedido', async () => {
    await montar()
    fireEvent.click(document.querySelector('.patio-boton'))
    fireEvent.click(document.querySelectorAll('.patio-juego')[1])
    const sig = () => screen.getByRole('button', { name: 'Siguiente ›' })
    fireEvent.click(sig())
    expect(document.querySelector('.ab-tut-texto').textContent).toContain('Sube una')
    expect(sig().disabled).toBe(true)
    const unidades = document.querySelectorAll('.ab-tutorial .ab-varilla')[1]
    fireEvent.click(unidades.querySelector('.ab-tierra .ab-cuenta'))
    expect(sig().disabled).toBe(false)
    fireEvent.click(sig())
    expect(document.querySelector('.ab-tut-texto').textContent).toContain('forma el 4')
  })

  it('el ábaco del patio cierra la ronda en su aprendizaje y vuelve al patio', async () => {
    await montar()
    fireEvent.click(document.querySelector('.patio-boton'))
    fireEvent.click(document.querySelectorAll('.patio-juego')[1])
    // La primera vez sale el tutorial; se puede saltar.
    expect(document.querySelector('.ab-tutorial')).toBeTruthy()
    fireEvent.click(screen.getByRole('button', { name: 'Saltar' }))
    // 3.°: formar, sumar y multiplicar sumando.
    expect(document.querySelectorAll('.pt-modo')).toHaveLength(3)
    fireEvent.click(document.querySelector('.pt-modo'))
    for (let k = 0; k < 6; k++) {
      // Sin saber la respuesta: mira cómo es tras dos fallos (cuenta como «no»).
      fireEvent.click(boton('Revisar'))
      fireEvent.click(boton('Revisar'))
      fireEvent.click(boton('Ver cómo es'))
      fireEvent.click(document.querySelector('.pt-botones .pt-btn'))
    }
    await act(async () => {})
    expect(guardado['mat-3-n-f0'].historial.at(-1)).toMatchObject({ solo: 0, no: 6 })
    expect(document.querySelector('.paso-fijo').textContent).toContain('Al patio')
  })

  it('el patio es un dibujo: cada juego con su juego de plaza y se abre al tocarlo', async () => {
    await montar()
    fireEvent.click(document.querySelector('.patio-boton'))
    const escena = [...document.querySelectorAll('.patio-escena:not(.rincon) .pe-juego')]
    // 3.°: los ocho juegos de Matemática menos el termómetro (6.°).
    expect(escena.map((b) => b.querySelector('.pe-cartel').textContent)).toEqual([
      'La tiendita',
      'El ábaco',
      'La balanza',
      'El geoplano',
      'Fracciones',
      'A medir',
      'La encuesta',
    ])
    // Los de Lenguaje, en el Rincón de lectura (sílabas, tren y órdenes son de 1.° y 2.°).
    const rincon = [...document.querySelectorAll('.patio-escena.rincon .pe-juego')]
    expect(rincon.map((b) => b.querySelector('.pe-cartel').textContent)).toEqual([
      'La radio',
      'Cronómetro',
    ])
    // Si la balanza es el juego del día, el rótulo suma «, el de hoy» (PR #184).
    expect(escena[2].getAttribute('aria-label')).toMatch(/^La balanza de la feria(, el de hoy)?$/)
    expect(escena[2].querySelector('svg')).toBeTruthy()
    fireEvent.click(escena[2])
    expect(document.querySelector('.juego-balanza')).toBeTruthy()
  })

  it('con la base al día, la meta del curso cuenta temas con medalla, sin ranking', async () => {
    metaMock = { ...META_CHISPAS, medallas: 37, con_medalla: 9, dias_reto: 0 }
    try {
      await montar()
      fireEvent.click(document.querySelector('.patio-boton'))
      await act(async () => {})
      const meta = document.querySelector('.meta-curso').textContent
      expect(meta).toContain('37 temas con medalla entre todos')
      expect(meta).toContain('Faltan 13 temas para llegar a 50 entre todos.')
      expect(meta).toContain('9 de 14 niños ya aportaron')
      expect(meta).not.toContain('chispas entre todos')
    } finally {
      metaMock = META_CHISPAS
    }
  })

  it('un juego del patio superado abre el curso siguiente; el suyo sigue abierto', async () => {
    guardado['mat-3-e-f1'] = { nivel: 'OK', dias: [], historial: [], repasoEn: null }
    await montar()
    fireEvent.click(document.querySelector('.patio-boton'))
    await act(async () => {})
    // Meta del curso: totales sin nombres.
    expect(document.querySelector('.meta-curso').textContent).toContain('Meta de 3.° A')
    expect(document.querySelector('.meta-curso').textContent).toContain('9 de 14 niños')
    fireEvent.click(document.querySelector('.pe-encuesta'))
    // Con la barra del camino: vuelve al patio y muestra el avance.
    expect(document.querySelector('.barra-juego').textContent).toContain('Al patio')
    expect(document.querySelector('.avance-patio').textContent).toContain('3.°')
    const cursos = [...document.querySelectorAll('.pt-curso')].map((b) => b.textContent)
    expect(cursos).toEqual([
      '3.° Prim.Su curso',
      '4.° Prim.¡Abierto!',
      '🔒 5.° Prim.Al superar 4.°',
    ])
    fireEvent.click(boton('4.° Prim.¡Abierto!'))
    fireEvent.click(document.querySelector('.pt-modo'))
    expect(document.querySelector('.chip-juego').textContent).toContain('· 4.°')
  })

  it('desde el Inicio se puede entrar directo al patio', async () => {
    render(
      <JuegosFamilia
        hijo={hijo}
        inicio="patio"
        Marco={Marco}
        onVolver={() => {}}
        verActividad={() => null}
      />,
    )
    await act(async () => {})
    expect(document.querySelector('.patio-lista')).toBeTruthy()
  })

  it('el QR del pack abre la tiendita directo y no la vuelve a abrir al recargar', async () => {
    window.history.replaceState(null, '', '/familia?juego=tiendita')
    await montar()
    expect(document.querySelector('.tiendita')).toBeTruthy()
    expect(window.location.search).toBe('')
  })

  it('en la prueba gratis no hay candados', async () => {
    await montar({ estado: 'prueba', dias: 2, hasta: Date.now() + 2 * 864e5 })
    expect(document.querySelector('.tarjeta-pase').textContent).toContain('quedan 2 días')
    fireEvent.click(boton('Matemática'))
    expect(cadaZona((h) => h.querySelector('.jugar.candado')).filter(Boolean)).toHaveLength(0)
  })

  it('la primera vez hay una prueba de inicio sin ayudas que lo ubica en su escalón', async () => {
    vi.useFakeTimers()
    await montar()
    fireEvent.click(boton('Matemática'))
    const empezar = jugarDe(abrirSiguiente())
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
    jugarSiguiente()
    const op = document.querySelector('.pregunta').textContent
    const [, x, signo, y] = op.match(/(\d+)\s*([×÷])\s*(\d+)/)
    const r = signo === '×' ? Number(x) * Number(y) : Number(x) / Number(y)
    fireEvent.click([...document.querySelectorAll('.op')].find((b) => b.textContent !== String(r)))
    expect(document.querySelector('.op.ok')).toBeTruthy()
    // Tras el error se explica por qué y se espera al niño: el tiempo solo no avanza.
    const explica = document.querySelector('.explica')
    expect(explica.textContent).toContain('Lo correcto es')
    expect(explica.textContent).toContain(String(r))
    act(() => vi.advanceTimersByTime(5000))
    expect(document.querySelector('.chip-juego').textContent).toContain('1 de 6')
    fireEvent.click(boton('Entendí'))
    expect(document.querySelector('.chip-juego').textContent).toContain('2 de 6')
  })

  it('«empezar desde el primer escalón» salta la prueba y no la vuelve a pedir', async () => {
    await montar()
    fireEvent.click(boton('Matemática'))
    jugarSiguiente()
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

describe('rachaDeDias', () => {
  it('cuenta los días seguidos de cualquier aprendizaje, desde hoy o desde ayer', () => {
    const prog = {
      a: { dias: ['2026-11-12', '2026-11-14'] },
      b: { dias: ['2026-11-13', '2026-11-10'] },
    }
    expect(rachaDeDias(prog, '2026-11-14')).toBe(3)
    // Hoy todavía no jugó: la racha de ayer sigue en pie.
    expect(rachaDeDias(prog, '2026-11-15')).toBe(3)
    expect(rachaDeDias(prog, '2026-11-17')).toBe(0)
    expect(rachaDeDias(null, '2026-11-14')).toBe(0)
  })
})

describe('Mi cartilla (19-12-2026)', () => {
  it('ordena los juegos por trimestre y tema, y al salir de un juego vuelve al mismo tema', async () => {
    yaHizoLaPrueba('mat-3-n-f0')
    await montar()
    fireEvent.click(boton('Mi cartilla'))
    expect(document.querySelector('.ca-cabeza h2').textContent).toBe('Mi cartilla')
    fireEvent.click(boton('2.º trimestre'))
    // Abre sola el primer tema del trimestre sin medalla: «Multiplicación».
    const abierto = document.querySelector('.ca-tema-cabeza[aria-expanded="true"]')
    expect(abierto.textContent).toContain('Multiplicación')
    fireEvent.click(
      [...document.querySelectorAll('.ca-juego')].find((b) =>
        b.textContent.includes('Salta por la tabla'),
      ),
    )
    const salir = document.querySelector('.barra-juego .salir')
    expect(salir.textContent).toContain('A la cartilla')
    fireEvent.click(salir)
    expect(document.querySelector('.ca-tris .sel').textContent).toContain('2.º trimestre')
    expect(document.querySelector('.ca-tema-cabeza[aria-expanded="true"]').textContent).toContain(
      'Multiplicación',
    )
  })

  it('los juegos nuevos de la cartilla ya se juegan: ningún tema queda «muy pronto»', async () => {
    yaHizoLaPrueba('cyl-3-cl-f0')
    await montar()
    fireEvent.click(boton('Mi cartilla'))
    fireEvent.click(boton('Lenguaje'))
    fireEvent.click(boton('3.er trimestre'))
    fireEvent.click(boton('Estudiar un texto'))
    expect(document.querySelector('.ca-pronto')).toBeNull()
    fireEvent.click(
      [...document.querySelectorAll('.ca-juego')].find((b) =>
        b.textContent.includes('Subraya lo importante'),
      ),
    )
    expect(document.querySelector('.barra-juego .salir').textContent).toContain('A la cartilla')
  })

  it('4.° a 6.° también tienen cartilla: un juego nuevo de 6.° se abre desde su tema', async () => {
    yaHizoLaPrueba('mat-6-g-f0')
    await montar(undefined, null, { ...hijo, grado: 6 })
    fireEvent.click(boton('Mi cartilla'))
    fireEvent.click(boton('Matemática'))
    fireEvent.click(boton('1.er trimestre'))
    fireEvent.click(boton('Ángulos'))
    expect(document.querySelector('.ca-pronto')).toBeNull()
    fireEvent.click(
      [...document.querySelectorAll('.ca-juego')].find((b) =>
        b.textContent.includes('El transportador'),
      ),
    )
    expect(document.querySelector('.barra-juego .salir').textContent).toContain('A la cartilla')
  })

  it('Naturales: un juego de canastas se juega entero y da el visto en su tema', async () => {
    await montar(undefined, null, { ...hijo, grado: 3 })
    fireEvent.click(boton('Mi cartilla'))
    fireEvent.click(boton('Naturales'))
    fireEvent.click(boton('2.º trimestre'))
    fireEvent.click(boton('Animales, materia y calor'))
    fireEvent.click(boton('¿Tiene huesos?'))
    // Aprender haciendo (30-12-2026): la primera vez sale la mini clase con las
    // mismas tarjetas del juego; se puede saltar.
    expect(document.querySelector('.pr-leccion').textContent).toContain('Aprende primero')
    expect(document.querySelector('.pr-leccion').textContent).toContain('Mira cada grupo')
    fireEvent.click(boton('Ya lo sé, jugar'))
    // Después, «Mírame primero» con el búho; también se puede saltar.
    expect(document.querySelector('.mirame').textContent).toContain('Mírame primero')
    fireEvent.click(boton('Saltar'))
    expect(document.querySelector('.vl-consigna').textContent).toContain('columna')
    // Ya no son preguntas (30-12-2026): cada tarjeta se lleva a su canasta.
    const { juegoCiencia, tarjetasDe } = await import('../../lib/juegosFamilia/ciencias.js')
    const grupo = new Map(
      tarjetasDe(juegoCiencia('huesos-3')).map(([t, g]) => [t.replace(/^\S+\s/, ''), g]),
    )
    let total = 0
    for (let mesa = 0; mesa < 3 && !document.querySelector('.vl-fin'); mesa++) {
      const tarjetas = [...document.querySelectorAll('.tb-tarjeta')]
      total += tarjetas.length
      for (const t of tarjetas) {
        const texto = t.querySelector('span:last-child').textContent
        fireEvent.click(t)
        const canasta = [...document.querySelectorAll('.tb-canasta')].find((c) =>
          c.querySelector('b').textContent.includes(grupo.get(texto)),
        )
        fireEvent.click(canasta)
        expect(document.querySelector('.tb-aviso').textContent).toContain('¡Sí!')
      }
      fireEvent.click(boton('Seguir'))
    }
    expect(document.querySelector('.vl-fin h2').textContent).toContain('¡Lo lograste!')
    expect(document.querySelector('.vl-fin').textContent).toContain(
      `${total} de ${total} a la primera`,
    )
    fireEvent.click(boton('A la cartilla'))
    expect(document.querySelector('.ca-juego.hecho').textContent).toContain('¿Tiene huesos?')
  })

  it('canastas: al poner mal una tarjeta el búho muestra la tabla «¿va aquí?» y a la segunda la pone', async () => {
    localStorage.setItem('familia-mirame:h1:huesos-3', '1')
    await montar(undefined, null, { ...hijo, grado: 3 })
    fireEvent.click(boton('Mi cartilla'))
    fireEvent.click(boton('Naturales'))
    fireEvent.click(boton('2.º trimestre'))
    fireEvent.click(boton('Animales, materia y calor'))
    fireEvent.click(boton('¿Tiene huesos?'))
    if (document.querySelector('.pr-leccion')) fireEvent.click(boton('Ya lo sé, jugar'))
    // Vista o saltada la lección, queda el botón para repasarla.
    expect(boton('📖 Aprender')).toBeTruthy()
    expect(document.querySelector('.mirame')).toBeNull()
    const { juegoCiencia, tarjetasDe } = await import('../../lib/juegosFamilia/ciencias.js')
    const grupo = new Map(
      tarjetasDe(juegoCiencia('huesos-3')).map(([t, g]) => [t.replace(/^\S+\s/, ''), g]),
    )
    // Falla a propósito: rebota, el búho muestra la tabla y a la segunda la pone él.
    const t = document.querySelector('.tb-tarjeta')
    const texto = t.querySelector('span:last-child').textContent
    const mala = [...document.querySelectorAll('.tb-canasta')].find(
      (c) => !c.querySelector('b').textContent.includes(grupo.get(texto)),
    )
    const nombreMala = mala.querySelector('b').textContent.replace(/^\S+\s/, '')
    fireEvent.click(t)
    fireEvent.click(mala)
    expect(document.querySelector('.tb-aviso.mal').textContent).toContain(
      `No va en «${nombreMala}»`,
    )
    expect(document.querySelector('.explica-dibujo .ed-tabla').textContent).toContain(
      `¿Va en «${nombreMala}»?✗ No`,
    )
    fireEvent.click(t)
    fireEvent.click(mala)
    expect(document.querySelector('.tb-aviso.mal').textContent).toContain('Ya la puse ahí')
    expect(document.querySelector('.tb-dentro .ayudada').textContent).toContain(texto)
  })

  it('Sociales: los temas con mapas abren el rincón del explorador y la lectura en familia no tiene juego', async () => {
    await montar(undefined, null, { ...hijo, grado: 5 })
    fireEvent.click(boton('Mi cartilla'))
    fireEvent.click(boton('Naturales'))
    fireEvent.click(boton('2.º trimestre'))
    fireEvent.click(boton('Los sistemas reproductores'))
    expect(document.querySelector('.ca-lectura').textContent).toContain('en familia')
    fireEvent.click(boton('Sociales'))
    fireEvent.click(boton('1.er trimestre'))
    expect(document.body.textContent).toContain('Guerras y pérdidas territoriales')
  })

  it('Inglés: «Escucha y toca» dice la palabra y se toca el dibujo; el reto lo marca la familia', async () => {
    await montar(undefined, null, { ...hijo, grado: 1 })
    fireEvent.click(boton('Mi cartilla'))
    fireEvent.click(boton('Inglés'))
    fireEvent.click(boton('1.er trimestre'))
    fireEvent.click(boton('Colores en inglés'))
    // La mini clase de Inglés: cada palabra con su 🔊 para oírla antes de jugar.
    expect(document.querySelectorAll('.pr-leccion .pr-oir').length).toBeGreaterThan(0)
    fireEvent.click(boton('Ya lo sé, jugar'))
    expect(document.querySelector('.jc-oir').textContent).toContain('Escuchar otra vez')
    expect(document.querySelectorAll('.jc-dibujos .vl-parte').length).toBe(4)
    fireEvent.click(boton('A la cartilla'))
    fireEvent.click(boton('2.º trimestre'))
    fireEvent.click(boton('Simon says'))
    fireEvent.click(boton('¡Lo hicimos!'))
    expect(document.querySelector('.vl-fin h2').textContent).toContain('¡Lo lograste!')
  })

  it('Técnica y Música: Kusi llega a casa con flechas y el ritmo se repite con palmadas', async () => {
    await montar(undefined, null, { ...hijo, grado: 1 })
    fireEvent.click(boton('Mi cartilla'))
    fireEvent.click(boton('Técnica'))
    fireEvent.click(boton('3.er trimestre'))
    fireEvent.click(boton('Lleva a Kusi a casa'))
    for (const f of ['➡️', '➡️', '⬇️', '⬇️'])
      fireEvent.click(document.querySelector(`[aria-label="Flecha ${f}"]`))
    fireEvent.click(boton('¡Vamos!'))
    expect(boton('¡Kusi llegó a casa!')).toBeTruthy()
    fireEvent.click(boton('A la cartilla'))
    fireEvent.click(boton('Música'))
    fireEvent.click(boton('2.º trimestre'))
    fireEvent.click(boton('Repite el ritmo'))
    const palma = () => [...document.querySelectorAll('.jc-dibujos .vl-parte')]
    for (const x of ['👏', '👏', '🤫', '👏'])
      fireEvent.click(palma().find((b) => b.textContent === x))
    expect(boton('¡Qué buen ritmo!')).toBeTruthy()
  })

  it('Artes: «Pinta» muestra el lienzo y la guía; al terminar los lienzos, el juego acaba', async () => {
    await montar(undefined, null, { ...hijo, grado: 1 })
    fireEvent.click(boton('Mi cartilla'))
    fireEvent.click(boton('Artes'))
    fireEvent.click(boton('1.er trimestre'))
    fireEvent.click(boton('Sigue la línea'))
    expect(document.querySelector('.jc-lienzo canvas')).toBeTruthy()
    for (let k = 0; k < 4; k++) fireEvent.click(boton('Siguiente ›'))
    expect(document.querySelector('.vl-fin h2').textContent).toContain('¡Lo lograste!')
  })

  it('un juego de hablar: el niño cuenta y la mamá o el papá dice cómo le fue', async () => {
    await montar(undefined, null, { ...hijo, grado: 1 })
    fireEvent.click(boton('Mi cartilla'))
    fireEvent.click(boton('Lenguaje'))
    fireEvent.click(boton('1.er trimestre'))
    fireEvent.click(boton('Escucho y hablo en familia'))
    fireEvent.click(boton('Mi saludo grabado'))
    expect(document.querySelector('.vl-consigna').textContent).toContain('Graba tu voz')
    fireEvent.click(boton('Lo conté sin grabar'))
    expect(document.querySelector('.vl-papa').textContent).toContain('Fíjense si')
    await act(async () => fireEvent.click(boton('Lo hizo bien')))
    expect(document.querySelector('.vl-fin h2').textContent).toContain('Gracias')
    // Cuenta como la actividad en casa: queda en el historial de expresión oral.
    expect(guardado['cyl-1-eo-f0'].historial.at(-1)).toMatchObject({ casa: true, resultado: 'si' })
    fireEvent.click(boton('A la cartilla'))
    expect(document.querySelector('.ca-juego.hecho').textContent).toContain('Mi saludo grabado')
  })

  it('un juego de escribir: arma la carta en orden y después la copia', async () => {
    await montar()
    fireEvent.click(boton('Mi cartilla'))
    fireEvent.click(boton('Lenguaje'))
    fireEvent.click(boton('3.er trimestre'))
    fireEvent.click(boton('Oraciones, tilde y carta'))
    fireEvent.click(boton('Arma la carta'))
    const etiquetas = ['Lugar y fecha', 'Saludo', 'Mensaje', 'Despedida', 'Firma']
    for (let k = 0; k < etiquetas.length; k++) {
      const hoja = [...document.querySelectorAll('.vl-hoja li')]
      expect(hoja[k].querySelector('small').textContent).toBe(etiquetas[k])
      // La buena es la que no hace temblar: se prueba cada parte hasta acertar.
      for (const b of [...document.querySelectorAll('.vl-parte')]) {
        fireEvent.click(b)
        if (document.querySelectorAll('.vl-hoja li.puesta').length > k) break
      }
    }
    fireEvent.click(boton('¡Quedó armada!'))
    expect(document.querySelector('.vl-tarea').textContent).toContain('cuaderno')
    fireEvent.click(boton('Ya lo escribí'))
    expect(document.querySelector('.vl-papa')).toBeTruthy()
  })
})
