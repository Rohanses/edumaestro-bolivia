import { describe, expect, it } from 'vitest'
import { APRENDIZAJES } from '../familiaAprendizajesIndice.js'
import { MAPAS, paradasDelMapa, rutaHasta } from './mapas.js'

describe('mapa de aventura', () => {
  it('hay una zona del paisaje por cada aprendizaje del grado, en cada materia', () => {
    for (const area of ['mat', 'cyl'])
      for (let g = 1; g <= 6; g++) {
        const n = APRENDIZAJES.filter(
          (a) => a.nivel === 'Primaria' && a.grado === g && a.area === area,
        ).length
        expect(MAPAS[area].zonas.length).toBeGreaterThanOrEqual(n)
      }
    expect(MAPAS.mat.img).not.toBe(MAPAS.cyl.img)
  })

  it('las 24 paradas suben de abajo hacia arriba y quedan dentro de lo que se ve', () => {
    for (const { camino } of Object.values(MAPAS)) {
      const p = paradasDelMapa(camino, 24)
      expect(p).toHaveLength(24)
      expect(p[0].y).toBeGreaterThan(p[23].y)
      // El paisaje es el doble de ancho que la pantalla: se ve del 25 % al 75 %.
      for (const { x } of p) {
        expect(x).toBeGreaterThan(27)
        expect(x).toBeLessThan(73)
      }
    }
  })

  it('el trazo recorrido termina en la parada pedida', () => {
    const p = paradasDelMapa(MAPAS.mat.camino, 24)
    const fin = rutaHasta(MAPAS.mat.camino, p, 5).split(' ').at(-1).split(',').map(Number)
    expect(fin[0]).toBeCloseTo((p[5].x * 864) / 100, 0)
    expect(fin[1]).toBeCloseTo((p[5].y * 1536) / 100, 0)
  })
})
