/**
 * Todo lo que el maestro puede hacer en la app, para el buscador de Inicio
 * (components/BuscadorInicio.jsx).
 *
 * POR QUÉ. El usuario pidió (14-10-2026) un Inicio «que maneje de mejor manera
 * todo». Las herramientas del Cuaderno vivían a cuatro toques: Más, Cuaderno,
 * bajar, encontrar el botón. Aquí cada una es una acción con su ruta y, si es
 * del Cuaderno, con la herramienta que se abre al llegar (`state.herramienta`,
 * ver pages/CuadernoPedagogico.jsx).
 */
export const ACCIONES = [
  { id: 'crear-pdc', grupo: 'PDC', icono: '➕', titulo: 'Crear un PDC', que: 'Nivel, grado y área: la app arma el plan completo.', claves: 'nuevo plan desarrollo curricular hacer', a: '/nuevo-pdc' },
  { id: 'mis-pdc', grupo: 'PDC', icono: '📂', titulo: 'Mis PDC', que: 'Los que hiciste: descargar, copiar o seguir uno a medias.', claves: 'historial descargar word copiar clonar', a: '/historial' },
  { id: 'multigrado', grupo: 'PDC', icono: '🏫', titulo: 'PDC multigrado', que: 'Varios años en una sola aula, con núcleo común.', claves: 'multigrado combinado', a: '/nuevo-pdc-multigrado' },
  { id: 'especial', grupo: 'PDC', icono: '🧩', titulo: 'PDC de Educación Especial', que: 'Evaluación cualitativa, modalidad directa.', claves: 'especial discapacidad', a: '/nuevo-pdc-especial' },
  { id: 'lista', grupo: 'Cuaderno', icono: '📋', titulo: 'Pasar lista', que: 'Asistencia de hoy: A · F · L · R.', claves: 'asistencia faltas atrasos licencia', a: '/cuaderno', herramienta: 'lista' },
  { id: 'evaluar', grupo: 'Cuaderno', icono: '✍️', titulo: 'Evaluar la clase', que: 'Lo que evaluaste hoy, estudiante por estudiante.', claves: 'calificar evaluacion', a: '/cuaderno', herramienta: 'evaluar' },
  { id: 'tareas', grupo: 'Cuaderno', icono: '📷', titulo: 'Tareas y fotos', que: 'Quién entregó la tarea y la foto de cada trabajo.', claves: 'tarea tareas trabajo maqueta exposicion foto fotos entrega camara', a: '/cuaderno', herramienta: 'tareas' },
  { id: 'notas', grupo: 'Cuaderno', icono: '📊', titulo: 'Notas del trimestre', que: 'Ser · Saber · Hacer · Autoevaluación de cada estudiante.', claves: 'nota final promedio registro', a: '/cuaderno', herramienta: 'notas' },
  { id: 'ruta', grupo: 'Cuaderno', icono: '🧭', titulo: 'Ruta de refuerzo', que: 'Quién no logró cada indicador y qué hacer con ellos.', claves: 'refuerzo fortalecimiento estaciones nivelacion', a: '/cuaderno', herramienta: 'ruta' },
  { id: 'diagnostico', grupo: 'Cuaderno', icono: '🧪', titulo: 'Diagnóstico de inicio 2027', que: 'La prueba del primer día de lectura, escritura y matemática, y la nivelación.', claves: 'diagnostico inicio 2027 nivelacion lectura escritura matematica prueba', a: '/cuaderno', herramienta: 'diagnostico' },
  { id: 'nee', grupo: 'Cuaderno', icono: '🧩', titulo: 'Estudiantes con NEE', que: 'Marca a quienes necesitan adaptaciones curriculares.', claves: 'necesidades educativas adaptaciones inclusion', a: '/cuaderno', herramienta: 'nee' },
  { id: 'ausencias', grupo: 'Cuaderno', icono: '✈️', titulo: 'Estudiantes que faltan', que: 'Licencia y tareas por WhatsApp a quien falta varios días.', claves: 'ausente viaje hospital whatsapp', a: '/cuaderno', herramienta: 'ausencias' },
  { id: 'cierre', grupo: 'Cuaderno', icono: '✅', titulo: 'Cierre del PDC', que: 'Lo que falta de cada clase del mes y confirmar sus notas.', claves: 'cerrar mes pdc confirmar pendientes', a: '/cuaderno', herramienta: 'cierre' },
  { id: 'cuaderno-pdf', grupo: 'Cuaderno', icono: '📘', titulo: 'Descargar mi cuaderno', que: 'El PDF para firmar y el Excel para llenar.', claves: 'pdf excel exportar imprimir', a: '/cuaderno', herramienta: 'descargar' },
  { id: 'abrir-cuaderno', grupo: 'Cuaderno', icono: '📒', titulo: 'Abrir mi Cuaderno', que: 'Lista de estudiantes, horario, clases y evaluación.', claves: 'cuaderno pedagogico estudiantes horario', a: '/cuaderno' },
  { id: 'recargar', grupo: 'Cuenta', icono: '⚡', titulo: 'Recargar créditos', que: 'Con QR: los créditos llegan al subir el comprobante.', claves: 'creditos pagar qr comprar saldo', recargar: true },
  { id: 'creditos', grupo: 'Cuenta', icono: '🧾', titulo: 'Mis créditos y movimientos', que: 'Cuánto tienes y en qué se gastó.', claves: 'saldo movimientos suscripcion', a: '/suscripcion' },
  { id: 'formatos', grupo: 'Cuenta', icono: '📚', titulo: 'Formatos y biblioteca', que: 'Plantillas y documentos de apoyo.', claves: 'biblioteca plantillas formatos', a: '/biblioteca' },
  { id: 'tutoriales', grupo: 'Cuenta', icono: '🎬', titulo: 'Tutoriales', que: 'Videos cortos de cómo se usa cada parte.', claves: 'videos aprender ayuda como', a: '/tutoriales' },
  { id: 'ayuda', grupo: 'Cuenta', icono: '💬', titulo: 'Ayuda y soporte', que: 'Escríbenos: te respondemos aquí mismo.', claves: 'soporte problema error contacto whatsapp', a: '/ayuda' },
  { id: 'escudo', grupo: 'Cuenta', icono: '🏫', titulo: 'Escudo y membrete de mi colegio', que: 'Sale solo en tus PDC y en la carátula del Cuaderno.', claves: 'escudo membrete logo insignia caratula colegio unidad educativa identidad', a: '/perfil#identidad' },
  { id: 'perfil', grupo: 'Cuenta', icono: '👤', titulo: 'Mi perfil', que: 'Tu nombre, unidad educativa y foto para los documentos.', claves: 'datos unidad educativa nombre foto tema oscuro', a: '/perfil' },
]
