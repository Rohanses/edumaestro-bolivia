// El estado vacío de un área en cada editor del PDC (regular, modular y
// especial). Vive fuera de los componentes para que React pueda refrescarlos
// solos (react-refresh) y NuevoPDC* lo importe sin cargar el editor.

// ── Regular (EditorPDCTabla) ──────────────────────────────────────────────
const SEMANAS_VACIAS = () => [
  { contenido: null, secuencia: null, periodos: null },
  { contenido: null, secuencia: null, periodos: null },
  { contenido: null, secuencia: null, periodos: null },
  { contenido: null, secuencia: null, periodos: null },
]

export const areaVacia = (area) => ({
  area,
  objetivo: null,
  objetivoHolistico: '', // editable; se rellena del catálogo al autocompletar
  temas: [], // contenidos elegidos (1–3) que se desarrollan en el plan
  periodos: null, // períodos/semana del área (auto desde la carga horaria)
  semanas: SEMANAS_VACIAS(),
})

// ── Estado vacío del área modular ────────────────────────────────────────────
export const anioVacio = (semanasCount) => ({
  objetivo: '',
  contenidos: Array(semanasCount).fill(''),
  saber: '',
  hacer: '',
})

export const semanaModularVacia = (anios) => ({
  inicio: '',
  porAnio: Object.fromEntries(anios.map((a) => [a, ''])),
  recursos: '',
  periodos: 2,
})

export const areaModularVacia = (area, anios, semanasCount) => ({
  area,
  porAnio: Object.fromEntries(anios.map((a) => [a, anioVacio(semanasCount)])),
  semanas: Array.from({ length: semanasCount }, () => semanaModularVacia(anios)),
  ser: '',
  perfilSalida: '', // precargado del catálogo (perfil de salida de nivel del área)
})

// ── Estado vacío de una etapa del Plan Pedagógico Individual (Guía 2026,
// 1.3.1.2): cada etapa dura de 30 a 60 días calendario ────────────────────────
export const etapaVacia = () => ({
  objetivoProducto: '', // objetivo por producto (verbo infinitivo, operativo)
  contenido: '',
  tiempo: '', // fecha de inicio y fin de la etapa (máx. 60 días)
  actividades: '',
  resultados: '',
})

// ── Estado vacío del área según el instrumento de la atención ────────────────
export const areaEspecialVacia = (area, instrumento) =>
  instrumento === 'plan-pedagogico-etapas'
    ? { area, etapas: [etapaVacia()] }
    : instrumento === 'plan-anual-trimestralizado'
      ? {
          area,
          contenidos: '', // contenidos y ejes articuladores (uno por línea)
          objetivoHolistico: '', // objetivo holístico del área en el trimestre
          actividades: '',
        }
      : instrumento === 'plan-modular-semestral'
        ? {
            area, // nombre del MÓDULO
            objetivoHolistico: '', // objetivo holístico del módulo
            contenidos: '', // contenidos del módulo
            estrategias: '', // orientaciones metodológicas
            materiales: '', // recursos
            criterios: '', // criterios de evaluación
            producto: '', // producto del módulo
          }
        : {
            area,
            contenidos: '', // contenidos del trimestre (uno por línea)
            estrategias: '', // estrategias metodológicas
            materiales: '', // materiales educativos
            criterios: '', // criterios de evaluación
            resultados: '', // resultados (se llenan durante/al cierre del trimestre)
          }
