/**
 * Entrega un archivo generado en la app como descarga.
 *
 * POR QUÉ (08-10-2026): «no puedo descargar los documentos» desde el celular.
 * La app armaba el documento y registraba la descarga, pero el archivo no
 * llegaba. Los PDC en Word liberaban el archivo (revokeObjectURL) en el mismo
 * instante del clic, y el cuaderno unido al segundo: Android, sobre todo con la
 * app instalada, lee el archivo DESPUÉS del clic y lo encontraba ya liberado.
 * jsPDF y la librería del Excel esperan 40-60 s; aquí, lo mismo.
 *
 * POR QUÉ (04-11-2026): «descargué un PDC con membrete, quise bajarlo otra vez
 * sin membrete y ya no descarga» (celular). Entre el toque en «Descargar» y el
 * archivo listo pasan varios segundos (se guarda en la cuenta, se carga la
 * librería del Word y se arma el documento). Para entonces el navegador ya no
 * lo cuenta como un toque del maestro, y Chrome del celular sólo deja pasar UNA
 * descarga «automática» por página: la primera llega y las siguientes las
 * bloquea en silencio. Ahora, si el toque ya caducó, el archivo no se pierde:
 * aparece «Tu archivo está listo» con un botón, y ese toque nuevo sí descarga.
 */
export function descargarArchivo(blob, nombre) {
  const url = URL.createObjectURL(blob)
  const liberar = () => setTimeout(() => URL.revokeObjectURL(url), 60_000)
  if (toqueCaducado()) {
    mostrarArchivoListo(url, nombre, liberar)
    return
  }
  hacerClic(url, nombre)
  liberar()
}

/**
 * Un PDF armado con jsPDF (04-11-2026). `doc.save()` descarga directo, sin
 * mirar si el toque sigue vigente: en el celular, el segundo PDF del cuaderno
 * (o el Excel después del PDF) no llegaba. Por aquí pasa por el mismo aviso.
 */
export function descargarPdf(doc, nombre) {
  const conExt = /\.pdf$/i.test(nombre) ? nombre : `${nombre}.pdf`
  descargarArchivo(doc.output('blob'), conExt)
}

/**
 * Un archivo que ya está en el sitio (los PDF de los Packs didácticos). Si el
 * toque caducó —se cobró antes de bajarlo— sale el mismo aviso con su botón.
 */
export function descargarEnlace(url, nombre) {
  if (toqueCaducado()) {
    mostrarArchivoListo(url, nombre, () => {})
    return
  }
  hacerClic(url, nombre)
}

// `navigator.userActivation` dice si el último toque del usuario sigue vigente
// (unos 5 s). Donde no existe se descarga directo, como siempre.
function toqueCaducado() {
  const activacion = typeof navigator !== 'undefined' ? navigator.userActivation : undefined
  return !!activacion && activacion.isActive === false
}

function hacerClic(url, nombre) {
  const a = document.createElement('a')
  a.href = url
  a.download = nombre
  a.rel = 'noopener'
  a.style.display = 'none'
  document.body.appendChild(a)
  a.click()
  a.remove()
}

const ID_AVISO = 'archivo-listo-para-descargar'

/**
 * Aviso propio (sin React) para que sirva desde cualquier pantalla que
 * descargue: PDC, cuaderno, CEA, multigrado… El enlace es un <a download> de
 * verdad, así el toque del maestro es el que dispara la descarga.
 */
function mostrarArchivoListo(url, nombre, liberar) {
  document.getElementById(ID_AVISO)?.dispatchEvent(new Event('cerrar'))

  const fondo = document.createElement('div')
  fondo.id = ID_AVISO
  fondo.setAttribute('role', 'dialog')
  fondo.setAttribute('aria-modal', 'true')
  fondo.setAttribute('aria-label', 'Tu archivo está listo')
  Object.assign(fondo.style, {
    position: 'fixed',
    inset: '0',
    zIndex: '2147483000',
    background: 'rgba(15, 23, 42, 0.55)',
    display: 'flex',
    alignItems: 'center',
    justifyContent: 'center',
    padding: '16px',
  })

  const caja = document.createElement('div')
  Object.assign(caja.style, {
    background: '#fff',
    color: '#1e293b',
    borderRadius: '16px',
    padding: '20px',
    width: '100%',
    maxWidth: '360px',
    boxShadow: '0 10px 30px rgba(0,0,0,0.25)',
    textAlign: 'center',
    fontFamily: 'inherit',
  })

  const titulo = document.createElement('p')
  titulo.textContent = '✅ Tu archivo está listo'
  Object.assign(titulo.style, { fontSize: '18px', fontWeight: '700', margin: '0 0 6px' })

  const detalle = document.createElement('p')
  detalle.textContent = nombre
  Object.assign(detalle.style, {
    fontSize: '13px',
    color: '#64748b',
    margin: '0 0 16px',
    wordBreak: 'break-word',
  })

  // El archivo se libera recién un minuto después de cerrar el aviso (o de
  // tocar «Descargar»), no antes: el maestro puede tardar en verlo.
  let cerrado = false
  const cerrar = () => {
    if (cerrado) return
    cerrado = true
    fondo.remove()
    liberar()
  }

  const boton = document.createElement('a')
  boton.href = url
  boton.download = nombre
  boton.rel = 'noopener'
  boton.textContent = '⬇️ Descargar'
  Object.assign(boton.style, {
    display: 'block',
    background: 'var(--color-primary, #1e5bb8)',
    color: '#fff',
    fontWeight: '700',
    fontSize: '16px',
    padding: '14px',
    borderRadius: '12px',
    textDecoration: 'none',
  })
  // El <a download> hace la descarga solo; aquí sólo se cierra el aviso, un
  // instante después para no cortar el clic.
  boton.addEventListener('click', () => setTimeout(cerrar, 300))

  const otraVez = document.createElement('button')
  otraVez.type = 'button'
  otraVez.textContent = 'Cerrar'
  Object.assign(otraVez.style, {
    marginTop: '10px',
    background: 'none',
    border: 'none',
    color: '#64748b',
    fontSize: '14px',
    padding: '8px',
    cursor: 'pointer',
  })
  otraVez.addEventListener('click', cerrar)
  fondo.addEventListener('cerrar', cerrar)
  fondo.addEventListener('click', (e) => {
    if (e.target === fondo) cerrar()
  })

  caja.append(titulo, detalle, boton, otraVez)
  fondo.appendChild(caja)
  document.body.appendChild(fondo)
  boton.focus?.()
}
