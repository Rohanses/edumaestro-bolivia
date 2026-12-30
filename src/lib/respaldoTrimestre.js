import { jsPDF } from 'jspdf'
import autoTable from 'jspdf-autotable'
import { claveEstudiante, esMarca } from './asistenciaCuaderno.js'
import { clasesDelPeriodo, idDelMes, rotulosDelRegistro } from './clasesDelMes.js'
import { textoDeMarca } from './notasDeClase.js'
import { evaluacionCualitativa } from './cuadernoPDC.js'
import { FORMAL } from './estiloFormalPdf.js'
import { marcaDeAguaEnTodasLasHojas } from './marcaDeAguaPdf.js'
import { limpioParaArchivo } from './copiaDeFotos.js'
import { todasLasFotos } from './fotosCuaderno.js'
import { crearZip } from './zipSimple.js'
import { descargarArchivo } from './descargarArchivo.js'

/**
 * «Respaldo del trimestre»: todo lo que sostiene las notas de la hoja única de
 * un curso, en una sola descarga (pedido del dueño, 30-12-2026: «todos los
 * registros y fotos deberían ir aparte como respaldo, sobre todo el trabajo de
 * los estudiantes con fecha y detalle»).
 *
 * POR QUÉ. La hoja del registro tiene unas 5 casillas por dimensión, y cada una
 * es el promedio de varios trabajos. El respaldo estaba en tres lugares: el
 * registro detallado (un PDF por mes, con los trabajos como «H1» o «Sa», sin su
 * nombre), las fotos de tareas (sólo en el celular) y los permisos. Aquí va, por
 * curso y trimestre, la lista de trabajos con fecha, nombre, dimensión y la
 * casilla de la hoja a la que va su nota; la nota de cada estudiante; los
 * comentarios; los permisos; y las fotos en carpetas que llevan el mismo número
 * del trabajo (T1, T2…) para encontrarlas desde el PDF.
 *
 * No guarda nada nuevo ni toca la cuenta: arma el .zip con lo que el cuaderno ya
 * tiene en este equipo.
 */

const M = 10
const DIMENSION = { ser: 'Ser', saber: 'Saber', hacer: 'Hacer' }
const ORDEN_DIMENSION = { ser: 0, saber: 1, hacer: 2 }

const ddmm = (iso) => {
  const [, m, d] = String(iso ?? '').split('-')
  return d && m ? `${d}/${m}` : ''
}

/** «Sí · En proceso · NP» o «sobre 20», o la prueba con sus preguntas. */
export function comoSeCalifica(t) {
  if (t?.prueba) return `Prueba escrita, sobre ${t.sobre ?? t.prueba.preguntas?.length ?? ''}`
  return t?.medicion === 'entrega' ? 'Entregó: Sí · En proceso · NP' : `Puntaje sobre ${t?.sobre ?? 10}`
}

/**
 * La casilla de la hoja única donde cae la nota: «SABER · casilla 2». En el
 * Ser, las dos primeras casillas son Asistencia y Participación; los criterios
 * del PDC empiezan en la tercera (ver disenoRegistro en cuadernoPdf.js).
 */
export function casillaEnLaHoja(producto, rotulos) {
  const k = producto?.criterio
  if (k === null || k === undefined || typeof k !== 'number') return null
  const numero = producto.dimension === 'ser' ? k + 3 : k + 1
  return {
    dimension: producto.dimension,
    numero,
    texto: `${(DIMENSION[producto.dimension] ?? producto.dimension).toUpperCase()} · casilla ${numero}`,
    criterio: rotulos?.[producto.dimension]?.[k] ?? '',
  }
}

/**
 * Los datos del respaldo de un curso en un periodo. Puro, para probarlo.
 *
 * @param periodo { id, label, plan, fechas } como los arma el cuaderno
 * @param fotos   las del equipo (fotosCuaderno.js), de cualquier curso
 */
export function armarRespaldo({
  curso,
  periodo,
  area = '',
  notasCurso = {},
  marcasCurso = {},
  metas,
  trabajosCurso = [],
  proyectos = {},
  diasSinClases = {},
  cierresCurso = {},
  permisosConFoto = {},
  fotos = [],
}) {
  const fechas = [...(periodo?.fechas ?? [])].sort()
  const desde = fechas[0] ?? ''
  const hasta = fechas.at(-1) ?? ''
  const enElPeriodo = (f) => Boolean(f) && desde && f >= desde && f <= hasta
  const clases = periodo?.plan
    ? clasesDelPeriodo({
        plan: periodo.plan,
        fechas,
        curso,
        area,
        notasCurso,
        metas,
        trabajos: trabajosCurso,
        proyectos,
        diasSinClases,
      })
    : []
  const rotulos = rotulosDelRegistro(periodo?.plan, clases)
  const claveDe = (s) => claveEstudiante(s, curso)

  const lista = trabajosCurso
    .filter((t) => enElPeriodo(t.fecha))
    .sort((a, b) => String(a.fecha).localeCompare(String(b.fecha)) || ORDEN_DIMENSION[a.dimension] - ORDEN_DIMENSION[b.dimension])
  const trabajos = lista.map((t, i) => {
    const pid = `trabajo:${t.id}`
    const clase = clases.find((c) => c.fecha === t.fecha && c.productos?.some((p) => p.id === pid))
    const producto = clase?.productos.find((p) => p.id === pid) ?? {
      id: pid,
      dimension: t.dimension,
      medicion: t.medicion === 'puntaje' ? 'conteo' : 'cotejo',
      meta: Number(t.sobre) || 10,
      trabajo: true,
    }
    const casilla = clase ? casillaEnLaHoja(producto, rotulos) : null
    const confirmado = Boolean(clase?.num && cierresCurso?.[idDelMes(periodo.id, clase.num)])
    // Por qué una nota todavía no está en la hoja, dicho como lo diría el maestro.
    const estado = !fechas.includes(t.fecha)
      ? 'Su fecha no es día de clase de este curso: no va a la hoja.'
      : !clase?.num
        ? 'Ese día no tenía PDC conectado: no va a la hoja.'
        : !casilla
          ? 'No va a una casilla de la hoja.'
          : confirmado
            ? `Ya va a la hoja (PDC ${clase.num} confirmado).`
            : `Va a la hoja al confirmar el PDC ${clase.num}.`
    const notas = Object.fromEntries(
      curso.students.map((s) => [claveDe(s), textoDeMarca(producto, notasCurso?.[t.fecha]?.[claveDe(s)]?.[pid])]),
    )
    return {
      codigo: `T${i + 1}`,
      trabajo: t,
      producto,
      clase: clase ? { numero: clase.numero, num: clase.num, tema: clase.tema } : null,
      casilla,
      estado,
      notas,
      calificados: Object.values(notas).filter(Boolean).length,
      fotos: fotos.filter((f) => f.tipo === 'trabajo' && f.cursoId === curso.id && f.trabajoId === t.id).length,
    }
  })

  const comentarios = trabajos.flatMap((x) =>
    curso.students
      .map((s) => ({ s, texto: x.trabajo.recordatorios?.[claveDe(s)] }))
      .filter((c) => c.texto)
      .map((c) => ({ codigo: x.codigo, fecha: x.trabajo.fecha, titulo: x.trabajo.titulo, estudiante: c.s.name, texto: c.texto })),
  )

  const permisos = fechas.flatMap((f) =>
    curso.students
      .filter((s) => marcasCurso?.[f]?.[claveDe(s)] === 'L')
      .map((s) => ({
        fecha: f,
        estudiante: s.name,
        conFoto:
          Boolean(permisosConFoto?.[`${curso.id}|${f}|${claveDe(s)}`]) ||
          fotos.some((x) => x.tipo === 'permiso' && x.cursoId === curso.id && x.fecha === f && x.clave === claveDe(s)),
      })),
  )

  const asistencia = Object.fromEntries(
    curso.students.map((s) => {
      const lista = fechas.map((f) => marcasCurso?.[f]?.[claveDe(s)]).filter(esMarca)
      const n = (x) => lista.filter((m) => m === x).length
      return [claveDe(s), { clases: lista.length, A: n('A'), F: n('F'), L: n('L'), R: n('R') }]
    }),
  )

  return { curso, periodo: { id: periodo?.id, label: periodo?.label ?? '' }, desde, hasta, trabajos, comentarios, permisos, asistencia }
}

/** Tablas con muchas columnas de notas, partidas para que la letra siga legible. */
const POR_TABLA = 14

export function crearRespaldoPdf(datos, config = {}) {
  const { curso, periodo, trabajos, comentarios, permisos, asistencia } = datos
  const doc = new jsPDF({ orientation: 'landscape', unit: 'mm', format: 'letter' })
  const ancho = doc.internal.pageSize.getWidth()
  const titulo = (texto, sub) => {
    doc.setFont('times', 'bold')
    doc.setFontSize(13)
    doc.setTextColor(...FORMAL.texto)
    doc.text(texto, M, M + 3)
    doc.setFont('helvetica', 'normal')
    doc.setFontSize(7.5)
    doc.setTextColor(...FORMAL.suave)
    doc.text(sub, M, M + 8, { maxWidth: ancho - 2 * M })
    return M + 12
  }
  const base = {
    theme: 'grid',
    margin: { left: M, right: M, top: M + 4, bottom: 10 },
    showHead: 'everyPage',
    styles: { fontSize: 7, cellPadding: 0.8, lineColor: FORMAL.linea, lineWidth: 0.1, textColor: FORMAL.texto, valign: 'middle' },
    headStyles: { fillColor: FORMAL.cabecera, textColor: FORMAL.texto, fontStyle: 'bold', halign: 'center' },
  }
  const encabezado = [config.institucion, config.area, curso.label, config.gestion ? `Gestión ${config.gestion}` : '', periodo.label]
    .filter((x) => String(x ?? '').trim())
    .join(' · ')
  const rango = datos.desde ? `Del ${ddmm(datos.desde)} al ${ddmm(datos.hasta)}` : 'Sin fechas de clase'
  const hoy = new Date()
  const bajado = `Bajado el ${String(hoy.getDate()).padStart(2, '0')}/${String(hoy.getMonth() + 1).padStart(2, '0')}/${hoy.getFullYear()}`

  // 1. Qué se evaluó y a qué casilla de la hoja va.
  let y = titulo(`RESPALDO DEL TRIMESTRE · ${curso.label} · ${String(periodo.label).toUpperCase()}`, `${encabezado} · ${rango} · ${bajado}. Las fotos de cada trabajo van en la carpeta «Fotos» del .zip, con su mismo número (T1, T2…).`)
  autoTable(doc, {
    ...base,
    startY: y,
    head: [['N°', 'Fecha', 'Trabajo o evaluación', 'Dimensión', 'Cómo se califica', 'Casilla de la hoja', 'Criterio de esa casilla', 'Estado', 'Con nota', 'Fotos']],
    body: trabajos.length
      ? trabajos.map((x) => [
          x.codigo,
          ddmm(x.trabajo.fecha),
          x.trabajo.titulo,
          DIMENSION[x.trabajo.dimension] ?? x.trabajo.dimension,
          comoSeCalifica(x.trabajo),
          x.casilla?.texto ?? '—',
          x.casilla?.criterio ?? '',
          x.estado,
          `${x.calificados}/${curso.students.length}`,
          x.fotos || '',
        ])
      : [[{ content: 'Todavía no registraste trabajos ni pruebas en este trimestre (Cuaderno → «Tareas y fotos»).', colSpan: 10 }]],
    columnStyles: {
      0: { cellWidth: 9, halign: 'center', fontStyle: 'bold' },
      1: { cellWidth: 11, halign: 'center' },
      2: { cellWidth: 48 },
      3: { cellWidth: 15, halign: 'center' },
      4: { cellWidth: 30 },
      5: { cellWidth: 24, halign: 'center' },
      6: { cellWidth: 52 },
      7: { cellWidth: 38 },
      8: { cellWidth: 14, halign: 'center' },
      9: { cellWidth: 10, halign: 'center' },
    },
  })

  // 2. La nota de cada estudiante en cada trabajo, más su asistencia.
  const cualitativo = evaluacionCualitativa(curso)
  for (let desde = 0; desde < Math.max(trabajos.length, 1); desde += POR_TABLA) {
    const parte = trabajos.slice(desde, desde + POR_TABLA)
    doc.addPage('letter', 'landscape')
    y = titulo(
      `NOTAS POR TRABAJO · ${curso.label}${trabajos.length > POR_TABLA ? ` (${parte[0]?.codigo ?? ''} a ${parte.at(-1)?.codigo ?? ''})` : ''}`,
      `${encabezado}. Cada columna es un trabajo de la lista anterior. NP = no presentó · En proceso = entregó incompleto${cualitativo ? '' : ' · El número va sobre el puntaje del trabajo'}.`,
    )
    const ancho1 = ancho - 2 * M - 7 - 10 - 3 * 7
    const wNota = parte.length ? Math.min(14, (ancho1 - 55) / parte.length) : 14
    autoTable(doc, {
      ...base,
      startY: y,
      head: [['N°', 'APELLIDOS Y NOMBRES', ...parte.map((x) => `${x.codigo}\n${ddmm(x.trabajo.fecha)}`), 'Clases', 'F', 'L', 'R']],
      body: curso.students.map((s, i) => {
        const clave = claveEstudiante(s, curso)
        const a = asistencia[clave] ?? {}
        return [i + 1, s.name, ...parte.map((x) => x.notas[clave] || ''), a.clases || '', a.F || '', a.L || '', a.R || '']
      }),
      rowPageBreak: 'avoid',
      columnStyles: {
        0: { cellWidth: 7, halign: 'center' },
        1: { cellWidth: ancho1 - wNota * parte.length },
        ...Object.fromEntries(parte.map((_, k) => [k + 2, { cellWidth: wNota, halign: 'center' }])),
        ...Object.fromEntries([0, 1, 2, 3].map((k) => [parte.length + 2 + k, { cellWidth: k ? 7 : 10, halign: 'center' }])),
      },
    })
  }

  // 3. Comentarios y permisos: lo que no sale en la hoja pero explica una nota.
  doc.addPage('letter', 'landscape')
  y = titulo(`COMENTARIOS Y PERMISOS · ${curso.label}`, `${encabezado}. Los comentarios son los que anotaste en cada tarea («Trae el lunes», «Avisé a la familia»).`)
  autoTable(doc, {
    ...base,
    startY: y,
    head: [['Trabajo', 'Fecha', 'Estudiante', 'Comentario']],
    body: comentarios.length
      ? comentarios.map((c) => [`${c.codigo} ${c.titulo}`, ddmm(c.fecha), c.estudiante, c.texto])
      : [[{ content: 'Sin comentarios en este trimestre.', colSpan: 4 }]],
    columnStyles: { 0: { cellWidth: 70 }, 1: { cellWidth: 14, halign: 'center' }, 2: { cellWidth: 70 } },
  })
  autoTable(doc, {
    ...base,
    startY: (doc.lastAutoTable?.finalY ?? y) + 6,
    head: [['Fecha', 'Estudiante', 'Licencia']],
    body: permisos.length
      ? permisos.map((p) => [ddmm(p.fecha), p.estudiante, p.conFoto ? 'L* con foto del permiso (carpeta «Fotos/Permisos»)' : 'L sin foto del permiso'])
      : [[{ content: 'Sin licencias en este trimestre.', colSpan: 3 }]],
    columnStyles: { 0: { cellWidth: 14, halign: 'center' }, 1: { cellWidth: 84 } },
  })

  marcaDeAguaEnTodasLasHojas(doc, config.identidad)
  return doc
}

/** La misma planilla en .csv para abrir en Excel (con «;», como lo espera Excel en español). */
export function csvDelRespaldo(datos) {
  const celda = (v) => {
    const t = String(v ?? '')
    return /[;"\n]/.test(t) ? `"${t.replace(/"/g, '""')}"` : t
  }
  const filas = [['N°', 'Estudiante', ...datos.trabajos.map((x) => `${x.codigo} ${x.trabajo.fecha} ${x.trabajo.titulo} (${DIMENSION[x.trabajo.dimension] ?? ''}${x.casilla ? `, ${x.casilla.texto}` : ''})`)]]
  datos.curso.students.forEach((s, i) => {
    const clave = claveEstudiante(s, datos.curso)
    filas.push([i + 1, s.name, ...datos.trabajos.map((x) => x.notas[clave] || '')])
  })
  // El BOM hace que Excel lea bien las tildes y la ñ.
  return `\uFEFF${filas.map((f) => f.map(celda).join(';')).join('\r\n')}\r\n`
}

/** Dónde va cada foto del curso y trimestre dentro del .zip. */
export function rutasDeFotos(datos, fotos = []) {
  const { curso } = datos
  const nombreDe = new Map(curso.students.map((s) => [claveEstudiante(s, curso), s.name]))
  const porTrabajo = new Map(datos.trabajos.map((x) => [x.trabajo.id, x]))
  const fechasPermiso = new Set(datos.permisos.map((p) => p.fecha))
  const usadas = new Set()
  const salida = []
  for (const f of [...fotos].sort((a, b) => String(a.id).localeCompare(String(b.id)))) {
    if (f.cursoId !== curso.id) continue
    const estudiante = limpioParaArchivo(nombreDe.get(f.clave) ?? 'Estudiante')
    let ruta
    if (f.tipo === 'trabajo') {
      const x = porTrabajo.get(f.trabajoId)
      if (!x) continue
      ruta = `Fotos/Tareas/${limpioParaArchivo(`${x.codigo} ${x.trabajo.fecha} ${x.trabajo.titulo}`)}/${estudiante}`
    } else if (f.tipo === 'permiso') {
      if (!fechasPermiso.has(f.fecha) && !(f.fecha >= datos.desde && f.fecha <= datos.hasta)) continue
      ruta = `Fotos/Permisos/${limpioParaArchivo(`${f.fecha} ${estudiante}`)}`
    } else continue
    let final = `${ruta}.jpg`
    for (let n = 2; usadas.has(final); n++) final = `${ruta} (${n}).jpg`
    usadas.add(final)
    salida.push({ foto: f, ruta: final })
  }
  return salida
}

/** El nombre del .zip y de su carpeta: «Respaldo 5° A - Trimestre 3». */
export const nombreDelRespaldo = (datos) => limpioParaArchivo(`Respaldo ${datos.curso.label} - ${datos.periodo.label}`)

/**
 * Arma el .zip (PDF + planilla .csv + fotos de este equipo) y lo descarga.
 * Devuelve cuántos trabajos y fotos llevó, para el aviso.
 */
export async function descargarRespaldoTrimestre({ userId, config = {}, ...args }) {
  const fotos = userId ? await todasLasFotos(userId).catch(() => []) : []
  const datos = armarRespaldo({ ...args, fotos })
  const carpeta = nombreDelRespaldo(datos)
  const enc = new TextEncoder()
  const pdf = crearRespaldoPdf(datos, config)
  const archivos = [
    { nombre: `${carpeta}/Respaldo del trimestre.pdf`, datos: new Uint8Array(pdf.output('arraybuffer')) },
    { nombre: `${carpeta}/Notas por trabajo (Excel).csv`, datos: enc.encode(csvDelRespaldo(datos)) },
  ]
  const rutas = rutasDeFotos(datos, fotos)
  for (const { foto, ruta } of rutas) {
    archivos.push({ nombre: `${carpeta}/${ruta}`, datos: new Uint8Array(await foto.blob.arrayBuffer()) })
  }
  descargarArchivo(new Blob([crearZip(archivos)], { type: 'application/zip' }), `${carpeta}.zip`)
  return { trabajos: datos.trabajos.length, fotos: rutas.length }
}
