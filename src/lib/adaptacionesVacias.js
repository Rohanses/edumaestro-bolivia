// Datos de las adaptaciones curriculares que usan varias pantallas; fuera del
// componente para que React pueda refrescarlo solo (react-refresh).

// Los grupos que nombra la RM 0001/2026: discapacidad (art. 34), talento
// extraordinario (art. 36), dificultades de aprendizaje generales y específicas
// (art. 35), TEA (art. 37) y vulnerabilidad o desventaja social (art. 38). Las
// situaciones temporales —enfermedad, embarazo, duelo, movilidad— también
// generan necesidades educativas y faltaban en la lista.
export const TIPOS_NEE = [
  'Discapacidad',
  'Dificultad de aprendizaje',
  'TEA',
  'TDAH',
  'Talento extraordinario',
  'Vulnerabilidad',
  'Situación temporal',
  'Otro',
]

// La sección de adaptaciones de un PDC nuevo, vacía.
export const adaptacionesVacias = () => ({ general: '', significativas: [] })
