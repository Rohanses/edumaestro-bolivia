// Metadatos visuales para los 6 enfoques de secuencias didácticas + opción "crear"
export const ENFOQUES = {
  ludica: {
    nombre: 'Lúdica',
    emoji: '🟢',
    color: 'bg-success/10 text-success border-success/30',
    descripcion: 'Juegos, dinámicas y rondas',
  },
  investigativa: {
    nombre: 'Investigativa',
    emoji: '🔵',
    color: 'bg-primary/10 text-primary border-primary/30',
    descripcion: 'Preguntas, exploración y descubrimiento',
  },
  cultural: {
    nombre: 'Cultural',
    emoji: '🟣',
    color: 'bg-purple-100 text-purple-700 border-purple-300',
    descripcion: 'Saberes locales, tradiciones e identidad',
  },
  productiva: {
    nombre: 'Productiva',
    emoji: '🟠',
    color: 'bg-orange-100 text-orange-700 border-orange-300',
    descripcion: 'Elaborar algo útil para la comunidad',
  },
  creativa: {
    nombre: 'Creativa',
    emoji: '🎨',
    color: 'bg-pink-100 text-pink-700 border-pink-300',
    descripcion: 'Arte, expresión plástica y musical',
  },
  integrada: {
    nombre: 'Integrada',
    emoji: '⚪',
    color: 'bg-slate-100 text-slate-700 border-slate-300',
    descripcion: 'Mezcla equilibrada de varios enfoques',
  },
}

export const MATERIALES_LABEL = {
  basicos: 'Básicos del aula',
  naturales: 'Naturales del entorno',
  tecnologicos: 'Tecnológicos',
  mixto: 'Mixto',
}

export const COSTOS_LABEL = {
  bs_0_10: 'Bs. 0–10',
  bs_10_30: 'Bs. 10–30',
  bs_30_mas: 'Bs. 30+',
}

export const ORIGEN_LABEL = {
  oficial: { texto: 'Oficial', color: 'bg-primary text-white' },
  comunidad: { texto: '✨ Aportada por la comunidad', color: 'bg-accent/30 text-amber-800' },
  personal: { texto: 'Mi secuencia', color: 'bg-slate-200 text-slate-700' },
}

export const MESES_NOMBRE = [
  '',
  'Enero',
  'Febrero',
  'Marzo',
  'Abril',
  'Mayo',
  'Junio',
  'Julio',
  'Agosto',
  'Septiembre',
  'Octubre',
  'Noviembre',
  'Diciembre',
]
