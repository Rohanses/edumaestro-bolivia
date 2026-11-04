import { claveEstudiante } from './asistenciaCuaderno.js'
import { anotarCopia, todasLasFotos } from './fotosCuaderno.js'
import { crearZip } from './zipSimple.js'
import { descargarArchivo } from './descargarArchivo.js'

/**
 * «Guardar copia en mi celular»: todas las fotos del cuaderno en un .zip que
 * cae en Descargas, ordenado en carpetas como lo pidió el dueño (30-10-2026):
 *
 *   pdcfaster-fotos/4° B/Tareas/2026-10-27 Problemas con fracciones/Apaza Choque Ana.jpg
 *   pdcfaster-fotos/4° B/Permisos/2026-10-29 Mamani Quispe Luis.jpg
 *
 * Es la única defensa si el maestro pierde o cambia el celular: las fotos de
 * tareas no están en ningún servidor (ver fotosCuaderno.js).
 */

/** Sin los caracteres que Windows o Android no aceptan en un nombre de archivo. */
export const limpioParaArchivo = (s) =>
  String(s ?? '')
    .replace(/[\\/:*?"<>|]+/g, ' ')
    .replace(/[\s,]+/g, ' ')
    .trim()
    .slice(0, 80) || 'sin nombre'

/**
 * La ruta de cada foto dentro del .zip. Dos fotos no pueden tener la misma
 * ruta (dos estudiantes con el mismo nombre): la segunda lleva « (2)».
 */
export function rutasDeLaCopia({ fotos = [], cursos = [], trabajos = {} }) {
  const cursoDe = new Map(cursos.map((c) => [c.id, c]))
  const nombreDe = new Map()
  for (const c of cursos) {
    for (const s of c.students ?? []) nombreDe.set(`${c.id}|${claveEstudiante(s, c)}`, s.name)
  }
  const usadas = new Set()
  const salida = []
  const ordenadas = [...fotos].sort((a, b) => String(a.id).localeCompare(String(b.id)))
  for (const f of ordenadas) {
    const curso = cursoDe.get(f.cursoId)
    const carpetaCurso = limpioParaArchivo(curso?.label ?? 'Curso')
    const estudiante = limpioParaArchivo(nombreDe.get(`${f.cursoId}|${f.clave}`) ?? 'Estudiante')
    let ruta
    if (f.tipo === 'trabajo') {
      const t = (trabajos?.[f.cursoId] ?? []).find((x) => x.id === f.trabajoId)
      const carpetaTarea = limpioParaArchivo(`${t?.fecha ?? ''} ${t?.titulo ?? 'Tarea'}`)
      ruta = `pdcfaster-fotos/${carpetaCurso}/Tareas/${carpetaTarea}/${estudiante}`
    } else {
      ruta = `pdcfaster-fotos/${carpetaCurso}/Permisos/${limpioParaArchivo(`${f.fecha} ${estudiante}`)}`
    }
    let final = `${ruta}.jpg`
    for (let n = 2; usadas.has(final); n++) final = `${ruta} (${n}).jpg`
    usadas.add(final)
    salida.push({ foto: f, ruta: final })
  }
  return salida
}

const hoyISO = (d = new Date()) =>
  `${d.getFullYear()}-${String(d.getMonth() + 1).padStart(2, '0')}-${String(d.getDate()).padStart(2, '0')}`

/** Arma el .zip y lo descarga. Devuelve cuántas fotos llevó. */
export async function guardarCopiaDeFotos({ userId, cursos, trabajos }) {
  const fotos = await todasLasFotos(userId)
  if (!fotos.length) return 0
  const archivos = []
  for (const { foto, ruta } of rutasDeLaCopia({ fotos, cursos, trabajos })) {
    archivos.push({ nombre: ruta, datos: new Uint8Array(await foto.blob.arrayBuffer()) })
  }
  const zip = new Blob([crearZip(archivos)], { type: 'application/zip' })
  // Armar el .zip lleva varios segundos: si el toque caducó, sale el aviso con
  // su botón (lib/descargarArchivo.js) en vez de perderse en el celular.
  descargarArchivo(zip, `pdcfaster-fotos-${hoyISO()}.zip`)
  anotarCopia(userId)
  return fotos.length
}
