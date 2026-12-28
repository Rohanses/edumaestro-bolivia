import { describe, expect, it } from 'vitest'
import { existsSync, readFileSync } from 'node:fs'
import { arreglarPalabra, listaDesdeTextoOcr, medidasParaLeer, RUTAS_OCR } from './listaDesdeFoto.js'
import { ARCHIVOS_OCR } from './archivosOcr.js'
import { cursoDesdeTexto } from './listaPegada.js'

// Nombres inventados: en el repositorio no van listas reales de estudiantes.
const HOJA = `UNIDAD EDUCATIVA LOS PINOS
LISTA DE ESTUDIANTES 3° A
N° | APELLIDOS Y NOMBRES | RUDE
1 | MAMAN1 QUISPE JUAN CARLOS | 8098012345678901
2 | CH0QUE FLORES ANA MARÍA
3 ___ VARGAS LIMA PEDRO
4
FIRMA
5 | MAMANI QUISPE JUAN CARLOS`

describe('listaDesdeTextoOcr', () => {
  it('deja sólo los estudiantes, sin títulos, números ni rayas de la tabla', () => {
    const r = listaDesdeTextoOcr(HOJA)
    expect(r.texto.split('\n')).toEqual([
      'MAMANI QUISPE JUAN CARLOS',
      'CHOQUE FLORES ANA MARÍA',
      'VARGAS LIMA PEDRO',
    ])
    expect(r.nombres).toBe(3)
  })

  it('el borde de la celda leído como letra no queda pegado al apellido', () => {
    expect(listaDesdeTextoOcr('L APAZA CHOQUE MARÍA\nI CRUZ VARGAS ANA').texto).toBe('APAZA CHOQUE MARÍA\nCRUZ VARGAS ANA')
  })

  it('una palabra suelta («FIRMA», «CURSO») no es un estudiante', () => {
    expect(listaDesdeTextoOcr('FIRMA\nCURSO\nSELLO').nombres).toBe(0)
  })

  it('lo leído entra al cuadro de pegar la lista y arma el curso igual que lo pegado', () => {
    const { texto } = listaDesdeTextoOcr(HOJA)
    const { grupo } = cursoDesdeTexto(texto, { nivel: 'Primaria', grado: '3', paralelo: 'A', turno: 'Mañana' })
    expect(grupo.students.map((s) => s.name)).toHaveLength(3)
  })

  it('texto vacío o nulo no rompe', () => {
    expect(listaDesdeTextoOcr(null)).toEqual({ texto: '', nombres: 0, descartadas: 0 })
  })
})

describe('arreglarPalabra', () => {
  it('cambia dígitos parecidos sólo dentro de palabras con letras', () => {
    expect(arreglarPalabra('Q0ISPE')).toBe('QOISPE')
    expect(arreglarPalabra('MAMAN1')).toBe('MAMANI')
  })
  it('no toca el N° de fila, el RUDE ni el carnet', () => {
    expect(arreglarPalabra('15')).toBe('15')
    expect(arreglarPalabra('8098012345678901')).toBe('8098012345678901')
    expect(arreglarPalabra('4567890-1B')).toBe('4567890-1B')
    expect(arreglarPalabra('8098O0O1Z27000')).toBe('8098O0O1Z27000')
  })
})

describe('medidasParaLeer', () => {
  it('achica una foto grande manteniendo la proporción', () => {
    expect(medidasParaLeer(4000, 3000)).toEqual({ ancho: 2000, alto: 1500 })
  })
  it('una foto chica queda igual: agrandarla la lee peor', () => {
    expect(medidasParaLeer(1036, 1240)).toEqual({ ancho: 1036, alto: 1240 })
  })
})

describe('archivos de Tesseract en el sitio', () => {
  it('cada archivo que copia el build existe en node_modules', () => {
    for (const [origen] of ARCHIVOS_OCR) expect(existsSync(`node_modules/${origen}`), origen).toBe(true)
  })

  it('el código pide los archivos donde el build los deja', () => {
    const destinos = ARCHIVOS_OCR.map(([, d]) => `/ocr/${d}`)
    expect(destinos).toContain(RUTAS_OCR.workerPath)
    expect(destinos.some((d) => d.startsWith(`${RUTAS_OCR.corePath}/`))).toBe(true)
    expect(destinos).toContain(`${RUTAS_OCR.langPath}/spa.traineddata.gz`)
  })

  // Si public/ocr desaparece, la acción de FTP intenta borrar la carpeta del
  // servidor, Hostinger responde 550 y todos los deploys fallan (public/ocr/LEEME.txt).
  it('la carpeta public/ocr sigue en el repositorio', () => {
    expect(existsSync('public/ocr/LEEME.txt')).toBe(true)
  })

  it('ningún service worker guarda el lector al instalar (pesa ~14 MB)', () => {
    expect(readFileSync('vite.config.js', 'utf8')).toMatch(/globIgnores: \[[^\]]*'ocr\/\*\*'/)
  })
})
