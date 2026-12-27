import { describe, it, expect } from 'vitest'
import JSZip from 'jszip'
import { AREAS, cicloDeGrado, competencia } from './cneb.js'
import {
  EJEMPLOS,
  cargarEjemplo,
  criteriosDeLaSesion,
  faltantes,
  minutosTotales,
  nombreArchivo,
  sesionVacia,
} from './sesionPeru.js'
import { generarDocxSesionPeruBlob } from './docxSesionPeru.js'

async function xmlDe(s) {
  const { blob } = await generarDocxSesionPeruBlob(s)
  const zip = await JSZip.loadAsync(await blob.arrayBuffer())
  return zip.file('word/document.xml').async('string')
}

describe('CNEB: lo fijo de la prueba', () => {
  it('Comunicación tiene 3 competencias y Matemática 4, como en el CNEB', () => {
    expect(AREAS.Comunicación).toHaveLength(3)
    expect(AREAS.Matemática).toHaveLength(4)
  })

  it('cada grado cae en su ciclo (III: 1.º-2.º, IV: 3.º-4.º, V: 5.º-6.º)', () => {
    expect(['1.º', '2.º', '3.º', '4.º', '5.º', '6.º'].map(cicloDeGrado)).toEqual([
      'III',
      'III',
      'IV',
      'IV',
      'V',
      'V',
    ])
  })
})

describe('sesión de aprendizaje', () => {
  it('una sesión vacía pide título, competencia y los tres momentos', () => {
    const f = faltantes(sesionVacia())
    expect(f).toContain('Escribe el título de la sesión.')
    expect(f).toContain('Elige al menos una competencia.')
    expect(f.filter((x) => x.includes('actividades'))).toHaveLength(3)
  })

  it('los tres ejemplos del plan están completos y suman 90 minutos', () => {
    for (const e of EJEMPLOS) {
      const s = cargarEjemplo(e.id)
      expect(faltantes(s)).toEqual([])
      expect(minutosTotales(s)).toBe(90)
      for (const pr of s.propositos) {
        const c = competencia(s.datos.area, pr.competencia)
        expect(c).not.toBeNull()
        // Las capacidades elegidas son las de ESA competencia, no de otra.
        for (const cap of pr.capacidades) expect(c.capacidades).toContain(cap)
      }
    }
  })

  it('editar un ejemplo cargado no cambia el original', () => {
    const s = cargarEjemplo('feria-puno')
    s.titulo = 'Otro'
    expect(cargarEjemplo('feria-puno').titulo).toBe('Contamos lo que vendemos en la feria')
  })

  it('el nombre del archivo no lleva tildes ni signos', () => {
    expect(nombreArchivo(cargarEjemplo('tejidos-cusco'))).toBe(
      'Sesion_Matematica_5grado_Los_patrones_de_los_tejidos_de_Chinchero.docx',
    )
  })
})

describe('Word de la sesión', () => {
  it('lleva las partes de la plantilla en orden', async () => {
    const xml = await xmlDe(cargarEjemplo('feria-puno'))
    const partes = [
      'SESIÓN DE APRENDIZAJE',
      'I. DATOS INFORMATIVOS',
      'II. SITUACIÓN SIGNIFICATIVA',
      'III. PROPÓSITOS DE APRENDIZAJE',
      'IV. ENFOQUE TRANSVERSAL',
      'V. PREPARACIÓN DE LA SESIÓN',
      'VI. MOMENTOS DE LA SESIÓN',
      'VII. APOYO EN LENGUA ORIGINARIA (EIB)',
      'VIII. REFLEXIÓN DEL DOCENTE',
      'ANEXO: LISTA DE COTEJO',
    ]
    const pos = partes.map((x) => xml.indexOf(x))
    expect(pos.every((x) => x >= 0)).toBe(true)
    expect([...pos].sort((a, b) => a - b)).toEqual(pos)
  })

  it('pone la competencia con su nombre del CNEB, el ciclo y el tiempo de cada momento', async () => {
    const xml = await xmlDe(cargarEjemplo('feria-puno'))
    expect(xml).toContain('Resuelve problemas de gestión de datos e incertidumbre')
    expect(xml).toContain('3.º grado de Primaria (ciclo IV)')
    expect(xml).toContain('60 min')
  })

  it('la lista de cotejo tiene una columna por criterio', async () => {
    const s = cargarEjemplo('invitacion-puno')
    const xml = await xmlDe(s)
    const anexo = xml.slice(xml.indexOf('ANEXO: LISTA DE COTEJO'))
    for (const c of criteriosDeLaSesion(s)) expect(anexo).toContain(c)
  })

  it('es hoja A4 vertical', async () => {
    const xml = await xmlDe(cargarEjemplo('tejidos-cusco'))
    expect(xml).toMatch(/<w:pgSz w:w="11906" w:h="16838"/)
  })

  it('no habla de Ser/Saber/Hacer ni de PDC: es un documento peruano', async () => {
    const xml = await xmlDe(cargarEjemplo('tejidos-cusco'))
    expect(xml).not.toMatch(/\bPDC\b|SABER|Decidir/)
  })
})
