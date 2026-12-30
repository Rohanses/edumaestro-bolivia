// @vitest-environment happy-dom
import { afterEach, describe, expect, it } from 'vitest'
import { act, cleanup, fireEvent, render, screen } from '../test/domTesting.js'
import VistaPreviaPDC from './VistaPreviaPDC.jsx'

// La regla que fija este archivo: la vista previa tiene que dibujar EL FORMATO
// ELEGIDO. Hasta ahora dibujaba siempre la columna «Períodos», así que quien
// pedía el formato B veía una previa que no era el documento que descargaba —y
// estos documentos se entregan firmados a la dirección—.

afterEach(() => {
  cleanup()
  document.body.style.overflow = ''
})

const semana = (n) => ({
  contenido: `Tema ${n}`,
  momentos: `Práctica, teoría, valoración y producción de la semana ${n}`,
  recursos: 'Aguayo, textos del Ministerio',
  periodos: '4',
})

const PERFIL = '• Identifica las Leyes de Exvinculación y su efecto en las comunidades'

const areaBase = {
  area: 'Ciencias Sociales',
  objetivoAprendizaje: 'Analizamos la historia comunitaria',
  objetivoHolistico: 'Asumimos principios comunitarios',
  semanas: [semana(1), semana(2), semana(3), semana(4)],
  criterios: { ser: ['Respeta a sus pares'], saber: ['Explica el proceso'], hacer: ['Elabora'] },
  perfilSalida: PERFIL,
}

const datosCon = (formato, areas = [areaBase]) => ({
  nivel: 'Primaria',
  grado: '3°',
  trimestre: 1,
  num_pdc: 1,
  periodos_semana: 4,
  formato,
  objetivoHolistico: 'Asumimos principios comunitarios',
  areas,
  adaptaciones: { general: '', significativas: [] },
})

describe('VistaPreviaPDC — la quinta columna sigue al formato elegido', () => {
  it('formato A (períodos): encabezado «Períodos» y los períodos de cada semana', () => {
    render(
      <VistaPreviaPDC
        open
        onClose={() => {}}
        datos={datosCon('periodos')}
        onConfirmar={() => {}}
      />,
    )
    expect(screen.queryByText('Períodos')).toBeTruthy()
    expect(screen.queryByText('Perfiles de salida')).toBeNull()
    expect(screen.queryByText(PERFIL)).toBeNull()
  })

  it('formato B (perfiles): encabezado «Perfiles de salida» y el perfil del año', () => {
    render(
      <VistaPreviaPDC
        open
        onClose={() => {}}
        datos={datosCon('perfiles')}
        onConfirmar={() => {}}
      />,
    )
    expect(screen.queryByText('Perfiles de salida')).toBeTruthy()
    expect(screen.queryByText('Períodos')).toBeNull()
    expect(screen.queryByText(PERFIL)).toBeTruthy()
  })

  it('el perfil va UNA vez por área, fusionado, y no repetido en las 4 semanas', () => {
    const { container } = render(
      <VistaPreviaPDC
        open
        onClose={() => {}}
        datos={datosCon('perfiles')}
        onConfirmar={() => {}}
      />,
    )
    const celdas = [...container.querySelectorAll('td')].filter(
      (td) => td.textContent.trim() === PERFIL,
    )
    expect(celdas).toHaveLength(1)
    expect(celdas[0].getAttribute('rowspan')).toBe('4')
  })

  it('sin formato en los datos usa el del prop, y si tampoco hay, el del nivel', () => {
    const { datos } = { datos: datosCon(undefined) }
    render(
      <VistaPreviaPDC
        open
        onClose={() => {}}
        datos={datos}
        formato="perfiles"
        onConfirmar={() => {}}
      />,
    )
    expect(screen.queryByText('Perfiles de salida')).toBeTruthy()
  })

  it('el formato se muestra rotulado para que no haya que adivinarlo', () => {
    render(
      <VistaPreviaPDC
        open
        onClose={() => {}}
        datos={datosCon('perfiles')}
        onConfirmar={() => {}}
      />,
    )
    expect(screen.queryByText(/Formato B/)).toBeTruthy()
  })
})

describe('VistaPreviaPDC — navegación', () => {
  const dos = [areaBase, { ...areaBase, area: 'Matemática' }]

  it('con varias áreas ofrece un salto por área', () => {
    render(
      <VistaPreviaPDC
        open
        onClose={() => {}}
        datos={datosCon('periodos', dos)}
        onConfirmar={() => {}}
      />,
    )
    expect(screen.queryByRole('button', { name: 'Ciencias Sociales' })).toBeTruthy()
    expect(screen.queryByRole('button', { name: 'Matemática' })).toBeTruthy()
  })

  it('con una sola área no hay saltos que ofrecer', () => {
    render(
      <VistaPreviaPDC
        open
        onClose={() => {}}
        datos={datosCon('periodos')}
        onConfirmar={() => {}}
      />,
    )
    expect(screen.queryByRole('button', { name: 'Ciencias Sociales' })).toBeNull()
  })
})

describe('VistaPreviaPDC — plan sin armar', () => {
  // El síntoma que trajo esto: se eligen los temas, se abre la previa y la tabla
  // sale en blanco. Sin explicación, parece que la vista previa está rota.
  const semanaSoloTema = { contenido: 'Tema 1', momentos: '', recursos: '', periodos: '' }
  const areaSinArmar = { ...areaBase, semanas: [semanaSoloTema, semanaSoloTema] }

  it('avisa cuando hay temas elegidos pero ningún momento', () => {
    render(
      <VistaPreviaPDC
        open
        onClose={() => {}}
        datos={datosCon('perfiles', [areaSinArmar])}
        onConfirmar={() => {}}
      />,
    )
    expect(screen.queryByText(/el plan aún no está armado/)).toBeTruthy()
  })

  it('no avisa cuando el plan sí está armado', () => {
    render(
      <VistaPreviaPDC
        open
        onClose={() => {}}
        datos={datosCon('perfiles')}
        onConfirmar={() => {}}
      />,
    )
    expect(screen.queryByText(/el plan aún no está armado/)).toBeNull()
  })

  it('los temas elegidos se ven aunque falten los momentos', () => {
    const { container } = render(
      <VistaPreviaPDC
        open
        onClose={() => {}}
        datos={datosCon('perfiles', [areaSinArmar])}
        onConfirmar={() => {}}
      />,
    )
    expect(container.textContent).toContain('Tema 1')
  })
})

describe('VistaPreviaPDC — datos referenciales', () => {
  // La rejilla quedaba con 4 datos a la izquierda y 3 a la derecha en
  // Secundaria, que era el unico nivel sin Director/a.
  const conDirector = (nivel) => ({
    ...datosCon('periodos'),
    nivel,
    director: 'Prof. Juana Mamani',
    maestro: 'Prof. Carlos Quispe',
  })

  for (const nivel of ['Inicial', 'Primaria', 'Secundaria']) {
    it(`${nivel} lleva Director/a`, () => {
      render(
        <VistaPreviaPDC
          open
          onClose={() => {}}
          datos={conDirector(nivel)}
          onConfirmar={() => {}}
        />,
      )
      expect(screen.queryByText('Director/a')).toBeTruthy()
      expect(screen.queryByText('Prof. Juana Mamani')).toBeTruthy()
    })
  }

  it('las filas de datos van completas: cuatro etiquetas a cada lado', () => {
    const { container } = render(
      <VistaPreviaPDC
        open
        onClose={() => {}}
        datos={conDirector('Secundaria')}
        onConfirmar={() => {}}
      />,
    )
    // Las cuatro primeras filas son pares etiqueta/valor a dos columnas.
    const filas = [...container.querySelectorAll('table')][0].querySelectorAll('tr')
    for (const fila of [...filas].slice(0, 4)) {
      expect(fila.children).toHaveLength(4)
    }
  })
})

describe('VistaPreviaPDC — objetivo holístico como la plantilla oficial 2026', () => {
  it('arriba el «Objetivo holístico de nivel» oficial y debajo el del área, rotulado aparte', () => {
    render(
      <VistaPreviaPDC
        open
        onClose={() => {}}
        datos={datosCon('periodos')}
        onConfirmar={() => {}}
      />,
    )
    expect(screen.queryByText('Objetivo holístico de nivel')).toBeTruthy()
    expect(
      screen.queryByText(/^Fortalecemos la práctica de valores sociocomunitarios/),
    ).toBeTruthy()
    expect(screen.queryByText('Objetivo holístico del área')).toBeTruthy()
    expect(screen.queryByText('Asumimos principios comunitarios')).toBeTruthy()
  })
})

describe('VistaPreviaPDC — revisa antes de descargar', () => {
  // Sin Valoración metacognitiva y con un criterio por dimensión: dos faltas
  // que tienen arreglo de un toque.
  const sinValoracion = {
    ...areaBase,
    semanas: [1, 2, 3, 4].map((n) => ({ ...semana(n), momentos: `Práctica de la semana ${n}` })),
  }

  it('ofrece «Arreglar» y lo aplica con un toque', async () => {
    const llamadas = []
    render(
      <VistaPreviaPDC
        open
        onClose={() => {}}
        datos={datosCon('periodos', [sinValoracion])}
        onConfirmar={() => {}}
        etiquetaArreglo={(i, o) => (o.codigo === 'objetivo' ? null : 'Arreglar')}
        onArreglar={(i, o) => llamadas.push([i, o])}
      />,
    )
    // Valoración + SABER + HACER (SER ya trae 1 de 2 → también): las 4 tienen arreglo.
    const boton = screen.getByText(/Arreglar estas 4/)
    boton.click()
    expect(llamadas).toEqual([[null, null]])
  })

  it('sin arreglos disponibles no muestra el botón', () => {
    render(
      <VistaPreviaPDC
        open
        onClose={() => {}}
        datos={datosCon('periodos', [sinValoracion])}
        onConfirmar={() => {}}
      />,
    )
    expect(screen.queryByText(/✨ Arreglar/)).toBeNull()
  })
})

describe('VistaPreviaPDC — aula sin internet', () => {
  it('sólo ofrece el cambio si el PDC trae recursos en línea', () => {
    let tocado = false
    render(
      <VistaPreviaPDC
        open
        onClose={() => {}}
        datos={datosCon('periodos')}
        onConfirmar={() => {}}
        enLinea={2}
        onSinInternet={() => (tocado = true)}
      />,
    )
    expect(screen.getByText(/2 recursos de este PDC necesitan internet/)).toBeTruthy()
    screen.getByText('Cambiar por material impreso').click()
    expect(tocado).toBe(true)
    cleanup()
    render(
      <VistaPreviaPDC
        open
        onClose={() => {}}
        datos={datosCon('periodos')}
        onConfirmar={() => {}}
        enLinea={0}
        onSinInternet={() => {}}
      />,
    )
    expect(screen.queryByText('Cambiar por material impreso')).toBeNull()
  })
})

describe('VistaPreviaPDC — mini proyecto comunitario', () => {
  // «No pude descargar el mini proyecto» (dueño, 30-12-2026): el botón tiene que
  // decir que está trabajando y, una vez puesto en la Producción, decir que ya
  // está en vez de desaparecer sin explicar nada.
  const proyectos = [
    { id: 'agua', titulo: 'El agua del barrio' },
    { id: 'basura', titulo: 'La basura del barrio' },
  ]
  const abrirIdeas = () => fireEvent.click(screen.getByText(/¿Quieres sumar algo más\?/))
  const esperar = () => act(async () => {})

  it('los dos botones usan el proyecto elegido', async () => {
    const agregados = []
    const hojas = []
    render(
      <VistaPreviaPDC
        open
        onClose={() => {}}
        datos={datosCon('periodos')}
        onConfirmar={() => {}}
        miniProyectos={proyectos}
        onMiniProyecto={(id) => agregados.push(id)}
        onFichaMiniProyecto={(id) => hojas.push(id)}
      />,
    )
    abrirIdeas()
    fireEvent.click(screen.getByText('Agregar a la Producción'))
    fireEvent.click(screen.getByText('Hoja aparte para el curso'))
    await esperar()
    expect(agregados).toEqual(['agua'])
    expect(hojas).toEqual(['agua'])
  })

  it('mientras arma la hoja dice «Preparando» y no se pide dos veces', async () => {
    let terminar
    let pedidos = 0
    render(
      <VistaPreviaPDC
        open
        onClose={() => {}}
        datos={datosCon('periodos')}
        onConfirmar={() => {}}
        miniProyectos={proyectos}
        onFichaMiniProyecto={() => {
          pedidos += 1
          return new Promise((r) => (terminar = r))
        }}
      />,
    )
    abrirIdeas()
    fireEvent.click(screen.getByText('Hoja aparte para el curso'))
    await esperar()
    fireEvent.click(screen.getByText('Preparando la hoja…'))
    expect(pedidos).toBe(1)
    await act(async () => terminar())
    expect(screen.getByText('Hoja aparte para el curso')).toBeTruthy()
  })

  it('ya puesto en la Producción lo dice, y la hoja aparte sigue', () => {
    render(
      <VistaPreviaPDC
        open
        onClose={() => {}}
        datos={datosCon('periodos')}
        onConfirmar={() => {}}
        miniProyectos={proyectos}
        miniProyectoPuesto
        onFichaMiniProyecto={() => {}}
      />,
    )
    abrirIdeas()
    expect(screen.getByText(/Ya está en la Producción de la última semana/)).toBeTruthy()
    expect(screen.queryByText('Agregar a la Producción')).toBeNull()
    expect(screen.getByText('Hoja aparte para el curso')).toBeTruthy()
  })

  it('propone el proyecto ya elegido en el trimestre y lo dice', () => {
    render(
      <VistaPreviaPDC
        open
        onClose={() => {}}
        datos={datosCon('periodos')}
        onConfirmar={() => {}}
        miniProyectos={[proyectos[1], proyectos[0]]}
        proyectoDelTrimestre="basura"
        onFichaMiniProyecto={() => {}}
      />,
    )
    abrirIdeas()
    expect(screen.getByText(/La basura del barrio \(el de este trimestre\)/)).toBeTruthy()
    expect(screen.queryByText(/sugerido por tus temas/)).toBeNull()
    expect(screen.getByText(/ya elegiste para este trimestre/)).toBeTruthy()
  })
})
