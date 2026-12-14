// @vitest-environment happy-dom
import { afterEach, describe, expect, it, vi } from 'vitest'
import { act, cleanup, fireEvent, render, screen } from '../test/domTesting.js'

/**
 * Las adaptaciones curriculares, simplificadas.
 *
 * Lo que se sigue protegiendo:
 *  1) Un estudiante puede necesitar adaptación en VARIOS temas del trimestre.
 *  2) Las plantillas del curso se ven marcadas y aplican su texto.
 *
 * Lo nuevo: elegir la necesidad es la única decisión obligatoria. El resto se
 * llena solo desde el banco oficial y se marcan todos los temas del plan; los
 * nueve campos de la guía siguen en «Ver y editar detalles».
 */

const BANCO = [
  {
    id: 'g1',
    ambito: 'general',
    etiqueta: 'Más tiempo en las actividades',
    adaptacion: 'Se concede tiempo adicional para terminar las tareas de aula.',
  },
  {
    id: 'g2',
    ambito: 'general',
    etiqueta: 'Apoyo individualizado',
    adaptacion: 'Se acompaña de forma individual durante la práctica.',
  },
  {
    id: 's1',
    ambito: 'significativa',
    tipo_nee: 'TDAH',
    etiqueta: 'Consignas cortas',
    adaptacion: 'Se dan las consignas de a una y por escrito.',
    criterio: 'Completa la tarea con apoyo visual.',
    barrera: 'Pierde pasos con consignas largas.',
    indicador: 'Termina la tarea con una sola señal.',
    categoria: 'metodologia',
  },
  {
    id: 'v1',
    ambito: 'significativa',
    tipo_nee: 'Discapacidad',
    subtipo: 'Visual',
    categoria: 'acceso',
    orden: 10,
    etiqueta: 'Material en macrotipo o braille',
    adaptacion: 'Material en braille o macrotipo.',
    criterio: 'Accede al mismo contenido que el grupo.',
    barrera: 'El material impreso estándar no es legible.',
    indicador: 'Trabaja con el material desde el inicio.',
  },
  {
    id: 'v2',
    ambito: 'significativa',
    tipo_nee: 'Discapacidad',
    subtipo: 'Visual',
    categoria: 'priorizacion',
    orden: 11,
    etiqueta: 'Priorizar lo esencial',
    adaptacion: 'Se priorizan los aprendizajes esenciales.',
    criterio: 'Logra lo esencial.',
    barrera: 'No llega a todo el contenido del trimestre.',
    indicador: 'Logra los aprendizajes priorizados.',
  },
  {
    id: 'a1',
    ambito: 'significativa',
    tipo_nee: 'Discapacidad',
    subtipo: 'Auditiva',
    categoria: 'acceso',
    orden: 20,
    etiqueta: 'Lengua de Señas Boliviana',
    adaptacion: 'Intérprete de lengua de señas.',
    criterio: 'Accede a la explicación completa.',
    barrera: 'La explicación hablada no le llega.',
    indicador: 'Pregunta durante la clase.',
  },
]

vi.mock('../lib/catalogoQueries.js', () => ({
  fetchAdaptaciones: () => Promise.resolve(BANCO),
}))

const { default: AdaptacionesCurriculares } = await import('./AdaptacionesCurriculares.jsx')
const { adaptacionesVacias } = await import('../lib/adaptacionesVacias.js')

const PLAN = [
  { area: 'Matemática', titulo: 'La multiplicación' },
  { area: 'Matemática', titulo: 'La división' },
  { area: 'Matemática', titulo: 'Fracciones' },
]

afterEach(cleanup)

/** Monta el componente con el banco ya cargado. Devuelve el estado vivo. */
async function montar(valorInicial, desdeCuaderno = [], { autoTraer = false } = {}) {
  const estado = { valor: valorInicial }
  let volverAPintar = () => {}
  const onChange = vi.fn((v) => {
    estado.valor = v
    volverAPintar()
  })
  const pintar = () => (
    <AdaptacionesCurriculares
      valor={estado.valor}
      onChange={onChange}
      contenidosDelPlan={PLAN}
      desdeCuaderno={desdeCuaderno}
      autoTraer={autoTraer}
    />
  )
  const { rerender } = render(pintar())
  volverAPintar = () => rerender(pintar())
  // El banco se pide al montar.
  await act(async () => {})
  return { estado, onChange }
}

const estudiante = (contenido = '', extra = {}) => ({
  contenido,
  tipo: '',
  tipoOtro: '',
  adaptacion: '',
  criterio: '',
  barrera: '',
  momento: '',
  responsable: '',
  indicador: '',
  ...extra,
})

const abrirDetalles = () =>
  fireEvent.click(screen.getByRole('button', { name: /Ver y editar detalles/i }))

describe('el recorrido corto', () => {
  it('sin adaptaciones muestra las plantillas del curso y el botón para un estudiante', async () => {
    await montar(adaptacionesVacias())
    // Las plantillas no se esconden detrás de ningún botón: así se perdieron una vez.
    expect(screen.getByRole('button', { name: /Más tiempo en las actividades/i })).toBeTruthy()
    expect(screen.getByRole('button', { name: /Apoyo individualizado/i })).toBeTruthy()
    expect(screen.queryByText(/necesita un apoyo propio/)).toBeTruthy()
    expect(screen.getByRole('button', { name: /Para un estudiante/i })).toBeTruthy()
  })

  it('elegir la necesidad llena la adaptación desde el banco y marca todos los temas', async () => {
    const { estado } = await montar(adaptacionesVacias())
    fireEvent.click(screen.getByRole('button', { name: /Para un estudiante/i }))
    fireEvent.click(screen.getByRole('button', { name: /TDAH/ }))

    const e = estado.valor.significativas[0]
    expect(e.tipo).toBe('TDAH')
    expect(e.adaptacion).toContain('consignas de a una')
    expect(e.criterio).toContain('apoyo visual')
    // La barrera y el indicador también: sin ellos no se puede comprobar.
    expect(e.barrera).toContain('consignas largas')
    expect(e.indicador).toContain('una sola señal')
    expect(e.contenido).toBe('La multiplicación\nLa división\nFracciones')
    // Y se resume sin tener que abrir nada.
    expect(screen.queryByText(/todos los temas del plan/)).toBeTruthy()
  })

  it('no pisa los temas que el maestro ya había marcado', async () => {
    const { estado } = await montar({
      ...adaptacionesVacias(),
      significativas: [estudiante('Fracciones')],
    })
    fireEvent.click(screen.getByRole('button', { name: /TDAH/ }))
    expect(estado.valor.significativas[0].contenido).toBe('Fracciones')
  })

  it('sin sugerencias para esa necesidad abre los detalles para escribirla', async () => {
    await montar({ ...adaptacionesVacias(), significativas: [estudiante()] })
    fireEvent.click(screen.getByRole('button', { name: /Talento extraordinario/ }))
    expect(screen.getByRole('button', { name: /Ocultar detalles/i })).toBeTruthy()
    expect(screen.getAllByRole('checkbox')).toHaveLength(PLAN.length)
  })
})

describe('elegir varios temas para adaptar', () => {
  it('ofrece una casilla por cada tema del plan, no una lista de uno', async () => {
    await montar({ ...adaptacionesVacias(), significativas: [estudiante()] })
    abrirDetalles()
    const casillas = screen.getAllByRole('checkbox')
    expect(casillas).toHaveLength(PLAN.length)
    expect(casillas.every((c) => !c.checked)).toBe(true)
    expect(screen.queryByText(/Todavía no marcaste ningún tema/)).toBeTruthy()
  })

  it('marcar un segundo tema no reemplaza al primero', async () => {
    const { estado } = await montar({
      ...adaptacionesVacias(),
      significativas: [estudiante('La multiplicación')],
    })
    abrirDetalles()
    fireEvent.click(screen.getAllByRole('checkbox')[1])
    expect(estado.valor.significativas[0].contenido).toBe('La multiplicación\nLa división')
  })

  it('cuenta los que llevas marcados', async () => {
    await montar({
      ...adaptacionesVacias(),
      significativas: [estudiante('La multiplicación\nFracciones')],
    })
    abrirDetalles()
    expect(screen.queryByText(/2 de 3 temas marcados/)).toBeTruthy()
  })

  it('desmarcar quita ese tema y deja los demás', async () => {
    const { estado } = await montar({
      ...adaptacionesVacias(),
      significativas: [estudiante('La multiplicación\nLa división')],
    })
    abrirDetalles()
    fireEvent.click(screen.getAllByRole('checkbox')[0])
    expect(estado.valor.significativas[0].contenido).toBe('La división')
  })
})

describe('las plantillas para todo el curso', () => {
  it('están a la vista y aplican su texto al tocarlas, sin lista que tape nada', async () => {
    const { estado } = await montar(adaptacionesVacias())

    const opcion = screen.getByRole('button', { name: /Más tiempo en las actividades/i })
    expect(opcion.getAttribute('aria-pressed')).toBe('false')
    fireEvent.click(opcion)

    expect(estado.valor.general).toContain('tiempo adicional')
    expect(
      screen
        .getByRole('button', { name: /Más tiempo en las actividades/i })
        .getAttribute('aria-pressed'),
    ).toBe('true')
  })

  it('la que ya está puesta se ve marcada al abrir', async () => {
    await montar({ ...adaptacionesVacias(), general: BANCO[0].adaptacion })
    const marcadas = screen
      .getAllByRole('button')
      .filter((b) => b.getAttribute('aria-pressed') === 'true')
    expect(marcadas).toHaveLength(1)
    expect(marcadas[0].textContent).toContain('Más tiempo en las actividades')
  })

  it('tocar otra vez la desmarca y quita su texto', async () => {
    const { estado } = await montar({ ...adaptacionesVacias(), general: BANCO[0].adaptacion })
    fireEvent.click(screen.getByRole('button', { name: /Más tiempo en las actividades/i }))
    expect(estado.valor.general).not.toContain('tiempo adicional')
  })
})

describe('se elige la barrera, no la etiqueta', () => {
  const barrera = (texto) => screen.getByRole('button', { name: new RegExp(texto) })

  it('discapacidad pregunta cuál antes de ofrecer nada', async () => {
    const { estado } = await montar({ ...adaptacionesVacias(), significativas: [estudiante()] })
    fireEvent.click(screen.getByRole('button', { name: /Discapacidad/ }))
    expect(screen.queryByText('¿Cuál?')).toBeTruthy()
    expect(screen.queryByText('¿Qué le cuesta en clase?')).toBeNull()
    expect(estado.valor.significativas[0].adaptacion).toBe('')
  })

  it('un estudiante con discapacidad visual no recibe lengua de señas', async () => {
    const { estado } = await montar({ ...adaptacionesVacias(), significativas: [estudiante()] })
    fireEvent.click(screen.getByRole('button', { name: /Discapacidad/ }))
    fireEvent.click(screen.getByRole('button', { name: 'Visual' }))
    const e = estado.valor.significativas[0]
    expect(e.subtipo).toBe('Visual')
    expect(e.adaptacion).toContain('braille')
    expect(e.adaptacion).not.toContain('señas')
    expect(barrera('material impreso estándar').getAttribute('aria-pressed')).toBe('true')
  })

  it('lo que cambia el alcance se ofrece aparte y sin marcar', async () => {
    const { estado } = await montar({ ...adaptacionesVacias(), significativas: [estudiante()] })
    fireEvent.click(screen.getByRole('button', { name: /Discapacidad/ }))
    fireEvent.click(screen.getByRole('button', { name: 'Visual' }))
    expect(screen.queryByText(/cambian el alcance/)).toBeTruthy()
    expect(barrera('No llega a todo el contenido').getAttribute('aria-pressed')).toBe('false')
    expect(estado.valor.significativas[0].adaptacion).not.toContain('priorizan')
  })

  it('tocar una barrera marcada la quita con sus textos', async () => {
    const { estado } = await montar({ ...adaptacionesVacias(), significativas: [estudiante()] })
    fireEvent.click(screen.getByRole('button', { name: /Discapacidad/ }))
    fireEvent.click(screen.getByRole('button', { name: 'Visual' }))
    fireEvent.click(barrera('material impreso estándar'))
    const e = estado.valor.significativas[0]
    expect(e.adaptacion).not.toContain('braille')
    expect(e.indicador).not.toContain('desde el inicio')
  })
})

describe('lo anotado en el cuaderno', () => {
  // Pedido del usuario (25-09-2026): anotar una vez en el cuaderno quién tiene
  // una necesidad, y que el PDC de su curso lo traiga.
  it('ofrece traer las necesidades del curso y las agrega con el banco, sin nombres', async () => {
    const { estado } = await montar({ general: '', significativas: [] }, [
      {
        curso: 'Primaria 5° A',
        tipo: 'TDAH',
        subtipo: '',
        tipoOtro: '',
        apoyo: 'Se sienta adelante',
      },
    ])
    expect(screen.getByText(/En tu cuaderno, Primaria 5° A tiene 1 estudiante/)).toBeTruthy()
    fireEvent.click(screen.getByRole('button', { name: 'Traerlos a este PDC' }))
    const [e] = estado.valor.significativas
    expect(e.tipo).toBe('TDAH')
    expect(e.origen).toBe('cuaderno')
    expect(e.adaptacion).toContain('Se sienta adelante')
    expect(e.adaptacion).toContain('Se dan las consignas de a una')
    // Traídos una vez, el aviso ya no se ofrece de nuevo.
    expect(screen.queryByRole('button', { name: 'Traerlos a este PDC' })).toBeNull()
  })

  // Pedido del usuario (30-09-2026): en un curso real hay varios.
  it('con varios: acceso al curso entero, una fila por necesidad compartida', async () => {
    const n = (tipo, alcance, apoyo = '') => ({
      curso: 'Primaria 5° A',
      tipo,
      subtipo: '',
      tipoOtro: '',
      apoyo,
      alcance,
    })
    const { estado } = await montar({ general: 'Más tiempo', significativas: [] }, [
      n('TDAH', 'significativa', 'Consignas cortas'),
      n('TDAH', 'significativa'),
      n('TDAH', 'significativa'),
      n('Talento extraordinario', 'acceso', 'Retos extra'),
    ])
    expect(screen.getByText(/1 fila en la tabla, una por necesidad/)).toBeTruthy()
    fireEvent.click(screen.getByRole('button', { name: 'Traerlos a este PDC' }))
    expect(estado.valor.significativas).toHaveLength(1)
    expect(estado.valor.significativas[0]).toMatchObject({ tipo: 'TDAH', cantidad: 3 })
    expect(estado.valor.general).toMatch(/^Más tiempo\nApoyos de acceso —\n/)
    expect(estado.valor.general).toContain('(1 estudiante): Retos extra.')
    expect(screen.getByText(/3 estudiantes · TDAH/)).toBeTruthy()
    expect(screen.queryByRole('button', { name: 'Traerlos a este PDC' })).toBeNull()
  })

  // Pedido del usuario (01-10-2026): que se llenen solas, por curso, con lo que
  // ya está en la lista; y que entren los que trabajan a distancia.
  const n = (tipo, extra = {}) => ({
    curso: 'Primaria 5° A',
    tipo,
    subtipo: '',
    tipoOtro: '',
    apoyo: '',
    alcance: 'significativa',
    ...extra,
  })

  it('en un PDC nuevo se llena sola, en el orden de la norma, y se puede quitar', async () => {
    const { estado } = await montar(
      adaptacionesVacias(),
      [
        n('Situación temporal', { ausencia: true, reducida: true }),
        n('TDAH', { apoyo: 'Consignas cortas' }),
        n('Discapacidad', { subtipo: 'Visual' }),
      ],
      { autoTraer: true },
    )
    const tipos = estado.valor.significativas.map((e) => e.tipo)
    expect(tipos).toEqual(['Discapacidad', 'TDAH', 'Situación temporal'])
    expect(estado.valor.traidoSolo).toBe(true)
    const distancia = estado.valor.significativas[2]
    expect(distancia.adaptacion).toContain('Continuidad a distancia')
    expect(distancia.adaptacion).toContain('carga reducida')
    expect(distancia.criterio).toContain('entregas semanales')
    expect(screen.getByText(/Llenado solo desde tu cuaderno/)).toBeTruthy()
    fireEvent.click(screen.getByRole('button', { name: 'No lo quiero en este PDC' }))
    expect(estado.valor.significativas).toHaveLength(0)
    // Quitado una vez, no vuelve a llenarse solo; queda el botón para traerlo.
    await act(async () => {})
    expect(estado.valor.significativas).toHaveLength(0)
    expect(screen.getByRole('button', { name: 'Traerlos a este PDC' })).toBeTruthy()
  })

  it('no se llena sola encima de lo escrito, ni en un PDC ya guardado', async () => {
    const escrito = { general: 'Más tiempo', significativas: [] }
    const a = await montar(escrito, [n('TDAH')], { autoTraer: true })
    expect(a.estado.valor).toBe(escrito)
    cleanup()
    const b = await montar(adaptacionesVacias(), [n('TDAH')], { autoTraer: false })
    expect(b.estado.valor.significativas).toHaveLength(0)
  })

  it('los ausentes cuentan aparte y van en una sola fila de «Situación temporal»', async () => {
    await montar(adaptacionesVacias(), [
      n('TDAH'),
      n('Situación temporal', { ausencia: true }),
      n('Situación temporal', { ausencia: true }),
    ])
    expect(
      screen.getByText(
        /1 estudiante con necesidades educativas y 2 estudiantes trabajan a distancia/,
      ),
    ).toBeTruthy()
    expect(screen.getByText(/2 filas en la tabla/)).toBeTruthy()
  })

  // 05-10-2026: el PDC pasa a ser de «4° A, B y C» y 4° B tiene otra necesidad.
  it('ya traídas, ofrece sumar sólo las necesidades que el PDC todavía no cubre', async () => {
    const tdah = { curso: 'Primaria 4° A', tipo: 'TDAH', subtipo: '', tipoOtro: '', apoyo: '' }
    const otra = { curso: 'Primaria 4° B', tipo: 'TDAH', subtipo: '', tipoOtro: '', apoyo: '' }
    const { estado } = await montar({ general: '', significativas: [] }, [tdah])
    fireEvent.click(screen.getByRole('button', { name: 'Traerlos a este PDC' }))
    expect(screen.queryByText(/todavía no cubre/)).toBeNull()
    cleanup()
    const conDislexia = {
      curso: 'Primaria 4° B',
      tipo: 'Dificultades en el aprendizaje',
      subtipo: '',
      tipoOtro: '',
      apoyo: 'Lectura en voz alta',
    }
    const r = await montar(estado.valor, [tdah, otra, conDislexia])
    expect(screen.getByText(/todavía no cubre/)).toBeTruthy()
    expect(screen.getByText(/Primaria 4° B/)).toBeTruthy()
    const antes = r.estado.valor.significativas.length
    fireEvent.click(screen.getByRole('button', { name: 'Agregarlas a este PDC' }))
    // Sólo la que faltaba: el TDAH ya tenía su fila.
    expect(r.estado.valor.significativas).toHaveLength(antes + 1)
    expect(r.estado.valor.significativas.at(-1).tipo).toBe('Dificultades en el aprendizaje')
    expect(screen.queryByText(/todavía no cubre/)).toBeNull()
  })
})
