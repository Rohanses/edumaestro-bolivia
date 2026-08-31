import { describe, it, expect } from 'vitest'
import { AREAS_POR_NIVEL, ETAPAS_CEA_TECNICA, ETAPAS_CEA_HUMANISTICA, gradosDe } from './sep.js'

describe('CEA tiene dos rutas y no se mezclan', () => {
  // La técnica va por semestres correlativos y la humanística por años. Un
  // facilitador de Matemática no debe ver «Técnico Medio I» ni uno de
  // Gastronomía «Aprendizajes Avanzados»: son etapas de sistemas distintos.
  it('una carrera técnica ofrece las cuatro etapas por semestre', () => {
    expect(gradosDe('CEA', 'Gastronomía')).toEqual(ETAPAS_CEA_TECNICA)
    expect(gradosDe('CEA', 'Mecánica Automotriz')).toHaveLength(4)
  })

  it('un área humanística ofrece las cinco etapas por año', () => {
    expect(gradosDe('CEA', 'Matemática')).toEqual(ETAPAS_CEA_HUMANISTICA)
    expect(gradosDe('CEA', 'Ciencias Sociales')).toHaveLength(5)
  })

  it('sin área elegida cae en la técnica, que es la que CEA ya tenía', () => {
    expect(gradosDe('CEA')).toEqual(ETAPAS_CEA_TECNICA)
  })

  it('las dos rutas están en el selector: 20 carreras técnicas y 4 humanísticas', () => {
    // Eran tres técnicas hasta que se leyó entero el documento oficial: los
    // Planes y Programas de Educación Técnica EPJA 2023 desarrollan 20. Un
    // maestro de Parvularia o de Medicina Tradicional no encontraba la suya.
    expect(AREAS_POR_NIVEL.CEA).toContain('Gastronomía')
    expect(AREAS_POR_NIVEL.CEA).toContain('Parvularia')
    expect(AREAS_POR_NIVEL.CEA).toContain('Medicina Tradicional')
    expect(AREAS_POR_NIVEL.CEA).toContain('Ciencias Naturales')
    expect(AREAS_POR_NIVEL.CEA).toHaveLength(24)
  })

  it('las carreras técnicas nuevas van por semestres, no por años', () => {
    // El riesgo al sumarlas: que cayeran por descarte en la ruta humanística.
    for (const carrera of ['Parvularia', 'Turismo', 'Medicina Tradicional']) {
      expect(gradosDe('CEA', carrera)).toEqual(ETAPAS_CEA_TECNICA)
    }
  })

  it('a los demás niveles el área les da igual', () => {
    expect(gradosDe('Primaria', 'Matemática')).toEqual(gradosDe('Primaria', 'Música'))
  })
})
