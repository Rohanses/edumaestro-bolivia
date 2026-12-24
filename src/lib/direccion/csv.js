import { descargarArchivo } from '../descargarArchivo.js'
import { enBolivia, nombreCompleto } from './reglas.js'

/**
 * Reportes en CSV (decisión del dueño, 24-12-2026: CSV primero, sin librería).
 *
 * POR QUÉ PUNTO Y COMA Y BOM. Excel en español (Bolivia) usa la coma para los
 * decimales y espera «;» entre columnas: con comas abre todo en una sola
 * columna. El BOM le avisa que es UTF-8; sin él, «Ñuflo» sale «Ã‘uflo».
 */
const SEP = ';'
const BOM = '\uFEFF'

function celda(v) {
  const s = v == null ? '' : String(v)
  // Una celda que empieza con = + - @ la ejecuta Excel como fórmula. Un
  // nombre escrito con mala intención no debe poder correr nada al abrirlo.
  const seguro = /^[=+\-@\t\r]/.test(s) ? `'${s}` : s
  return /[";\n\r]/.test(seguro) ? `"${seguro.replace(/"/g, '""')}"` : seguro
}

export function aCSV(columnas, filas) {
  const lineas = [columnas.map((c) => celda(c.titulo)).join(SEP)]
  for (const f of filas) lineas.push(columnas.map((c) => celda(c.valor(f))).join(SEP))
  return BOM + lineas.join('\r\n') + '\r\n'
}

const LETRA = { presente: 'P', atraso: 'A', falta: 'F', licencia: 'L' }

/** Los días hábiles (lunes a viernes) de un mes «AAAA-MM». */
export function diasHabiles(mes) {
  const [a, m] = mes.split('-').map(Number)
  const dias = []
  for (let d = 1; d <= 31; d++) {
    const f = new Date(Date.UTC(a, m - 1, d))
    if (f.getUTCMonth() !== m - 1) break
    const dow = f.getUTCDay()
    if (dow !== 0 && dow !== 6) dias.push(f.toISOString().slice(0, 10))
  }
  return dias
}

/**
 * El cuadro del mes de un curso: una fila por estudiante, una columna por día
 * hábil (P, A, F, L) y los totales. `filasPorDia` es { fecha: asistenciaDelDia }.
 * Los días futuros quedan en blanco: no son faltas.
 */
export function reporteMensualCSV({ mes, estudiantes, filasPorDia, hoy }) {
  const dias = diasHabiles(mes).filter((d) => !hoy || d <= hoy)
  const estado = new Map()
  for (const [fecha, filas] of Object.entries(filasPorDia)) {
    for (const f of filas) estado.set(`${f.estudiante.id}|${fecha}`, f.estado)
  }
  const columnas = [
    { titulo: 'N.°', valor: (f) => f.n },
    { titulo: 'Estudiante', valor: (f) => nombreCompleto(f.e) },
    ...dias.map((d) => ({
      titulo: d.slice(8),
      valor: (f) => LETRA[estado.get(`${f.e.id}|${d}`)] ?? '',
    })),
    ...['presente', 'atraso', 'falta', 'licencia'].map((k) => ({
      titulo: LETRA[k],
      valor: (f) => dias.filter((d) => estado.get(`${f.e.id}|${d}`) === k).length,
    })),
    {
      titulo: '% asistencia',
      valor: (f) => {
        const conDato = dias.filter((d) => estado.has(`${f.e.id}|${d}`))
        if (!conDato.length) return ''
        const vino = conDato.filter((d) =>
          ['presente', 'atraso'].includes(estado.get(`${f.e.id}|${d}`)),
        )
        return String(Math.round((100 * vino.length) / conDato.length))
      },
    },
  ]
  const filas = [...estudiantes]
    .sort((a, b) => nombreCompleto(a).localeCompare(nombreCompleto(b), 'es'))
    .map((e, i) => ({ n: i + 1, e }))
  return aCSV(columnas, filas)
}

/** Las marcas tal como llegaron, para quien quiera revisar en Excel. */
export function marcasCSV(marcas, nombreDe) {
  return aCSV(
    [
      { titulo: 'Fecha', valor: (m) => enBolivia(m.hora_celular).fecha },
      {
        titulo: 'Hora',
        valor: (m) => {
          const t = enBolivia(m.hora_celular).minutos
          return `${String(Math.floor(t / 60)).padStart(2, '0')}:${String(t % 60).padStart(2, '0')}`
        },
      },
      { titulo: 'Estudiante', valor: (m) => nombreDe(m.estudiante_id) },
      { titulo: 'Tipo', valor: (m) => m.tipo },
      { titulo: 'Método', valor: (m) => m.metodo },
    ],
    marcas,
  )
}

/**
 * Descarga el CSV por el mismo camino que todo archivo de la app
 * (descargarArchivo.js): en el celular, la segunda descarga no hacía nada
 * sin el aviso «Tu archivo está listo» (PR #64).
 */
export function bajarCSV(nombre, texto) {
  descargarArchivo(new Blob([texto], { type: 'text/csv;charset=utf-8' }), nombre)
}
