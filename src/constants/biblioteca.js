/**
 * Biblioteca del maestro: categorías y reglas de archivos.
 * Las categorías viven aquí (no en la DB) para poder ajustarlas con un deploy;
 * la columna biblioteca_documentos.categoria guarda el `id`.
 */

export const CATEGORIAS_BIBLIOTECA = [
  { id: 'evaluaciones', etiqueta: 'Evaluaciones', emoji: '📝' },
  { id: 'cuadernos', etiqueta: 'Cuadernos pedagógicos', emoji: '📓' },
  { id: 'certificados', etiqueta: 'Certificados y actas', emoji: '🎓' },
  { id: 'planificacion', etiqueta: 'Planificación', emoji: '🗂️' },
  { id: 'comunicados', etiqueta: 'Comunicados y notas', emoji: '📢' },
  { id: 'otros', etiqueta: 'Otros', emoji: '📎' },
]

export const etiquetaCategoria = (id) =>
  CATEGORIAS_BIBLIOTECA.find((c) => c.id === id)?.etiqueta ?? id

export const emojiCategoria = (id) =>
  CATEGORIAS_BIBLIOTECA.find((c) => c.id === id)?.emoji ?? '📎'

// Reglas de subida: documentos de oficina, tamaño acotado (cuida el storage).
export const EXTENSIONES_PERMITIDAS = ['pdf', 'doc', 'docx', 'xls', 'xlsx', 'ppt', 'pptx']
export const TAMANO_MAXIMO_BYTES = 10 * 1024 * 1024 // 10 MB

export function formatoTamano(bytes) {
  const n = Number(bytes) || 0
  if (n >= 1024 * 1024) return `${(n / (1024 * 1024)).toFixed(1)} MB`
  if (n >= 1024) return `${Math.round(n / 1024)} KB`
  return `${n} B`
}
