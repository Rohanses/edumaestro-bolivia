// @vitest-environment happy-dom
import { afterEach, describe, expect, it, vi } from 'vitest'
import { readFileSync, readdirSync } from 'node:fs'
import { descargarArchivo, descargarEnlace, descargarPdf } from './descargarArchivo.js'

describe('entregar un archivo como descarga', () => {
  afterEach(() => {
    vi.useRealTimers()
    vi.unstubAllGlobals()
  })

  it('no libera el archivo en el momento del clic: Android lo lee después (08-10-2026)', () => {
    vi.useFakeTimers()
    const enlace = { click: vi.fn(), remove: vi.fn(), style: {} }
    const revoke = vi.fn()
    vi.stubGlobal('document', { createElement: () => enlace, body: { appendChild: vi.fn() } })
    vi.stubGlobal('URL', { createObjectURL: () => 'blob:x', revokeObjectURL: revoke })
    descargarArchivo(new Blob(['x']), 'PDC.docx')
    expect(enlace.click).toHaveBeenCalled()
    expect(enlace.download).toBe('PDC.docx')
    vi.advanceTimersByTime(30_000)
    expect(revoke).not.toHaveBeenCalled()
    vi.advanceTimersByTime(30_000)
    expect(revoke).toHaveBeenCalledWith('blob:x')
  })
})

describe('cuando el toque del maestro ya caducó (04-11-2026)', () => {
  afterEach(() => {
    vi.useRealTimers()
    vi.unstubAllGlobals()
    document.body.innerHTML = ''
  })

  it('no dispara una descarga automática (Chrome del celular bloquea la 2.ª): muestra «Tu archivo está listo»', () => {
    vi.useFakeTimers()
    const revoke = vi.fn()
    vi.stubGlobal('navigator', { userActivation: { isActive: false } })
    vi.stubGlobal('URL', { createObjectURL: () => 'blob:y', revokeObjectURL: revoke })
    const clic = vi.spyOn(HTMLAnchorElement.prototype, 'click').mockImplementation(() => {})
    descargarArchivo(new Blob(['x']), 'PDC-sin-membrete.docx')
    expect(clic).not.toHaveBeenCalled()
    const aviso = document.getElementById('archivo-listo-para-descargar')
    expect(aviso.textContent).toContain('Tu archivo está listo')
    const boton = aviso.querySelector('a[download]')
    expect(boton.getAttribute('download')).toBe('PDC-sin-membrete.docx')
    expect(boton.getAttribute('href')).toBe('blob:y')
    // Mientras el aviso espera, el archivo no se libera aunque pase el minuto.
    vi.advanceTimersByTime(120_000)
    expect(revoke).not.toHaveBeenCalled()
    boton.dispatchEvent(new MouseEvent('click', { bubbles: true }))
    vi.advanceTimersByTime(300)
    expect(document.getElementById('archivo-listo-para-descargar')).toBeNull()
    vi.advanceTimersByTime(60_000)
    expect(revoke).toHaveBeenCalledWith('blob:y')
    clic.mockRestore()
  })

  it('con el toque vigente descarga directo, como siempre', () => {
    vi.stubGlobal('navigator', { userActivation: { isActive: true } })
    vi.stubGlobal('URL', { createObjectURL: () => 'blob:z', revokeObjectURL: vi.fn() })
    const clic = vi.spyOn(HTMLAnchorElement.prototype, 'click').mockImplementation(() => {})
    descargarArchivo(new Blob(['x']), 'PDC.docx')
    expect(clic).toHaveBeenCalledTimes(1)
    expect(document.getElementById('archivo-listo-para-descargar')).toBeNull()
    clic.mockRestore()
  })
})

describe('PDF del cuaderno, Packs y fotos pasan por el mismo aviso (04-11-2026)', () => {
  afterEach(() => {
    vi.unstubAllGlobals()
    document.body.innerHTML = ''
  })

  it('un PDF de jsPDF con el toque caducado muestra el aviso, no doc.save()', () => {
    vi.stubGlobal('navigator', { userActivation: { isActive: false } })
    vi.stubGlobal('URL', { createObjectURL: () => 'blob:pdf', revokeObjectURL: vi.fn() })
    const doc = { output: vi.fn(() => new Blob(['%PDF'])), save: vi.fn() }
    descargarPdf(doc, 'registro-detallado')
    expect(doc.save).not.toHaveBeenCalled()
    expect(doc.output).toHaveBeenCalledWith('blob')
    const boton = document.querySelector('#archivo-listo-para-descargar a[download]')
    expect(boton.getAttribute('download')).toBe('registro-detallado.pdf')
  })

  it('el PDF de un pack recién pagado: si el toque caducó, aviso con el enlace del sitio', () => {
    vi.stubGlobal('navigator', { userActivation: { isActive: false } })
    const clic = vi.spyOn(HTMLAnchorElement.prototype, 'click').mockImplementation(() => {})
    descargarEnlace('/packs/pdf/poe.pdf', 'Pack Predigo.pdf')
    expect(clic).not.toHaveBeenCalled()
    const boton = document.querySelector('#archivo-listo-para-descargar a[download]')
    expect(boton.getAttribute('href')).toBe('/packs/pdf/poe.pdf')
    clic.mockRestore()
  })

  it('ningún archivo de la app descarga con doc.save() ni XLSX.writeFile()', () => {
    const malos = []
    const recorrer = (dir) => {
      for (const e of readdirSync(dir, { withFileTypes: true })) {
        const ruta = `${dir}/${e.name}`
        if (e.isDirectory()) recorrer(ruta)
        else if (/\.(js|jsx)$/.test(e.name) && !/\.test\./.test(e.name)) {
          const codigo = readFileSync(ruta, 'utf8').replace(/^\s*(\/\/|\*).*$/gm, '')
          if (/\bdoc\.save\(|XLSX\.writeFile\(/.test(codigo)) malos.push(ruta)
        }
      }
    }
    recorrer('src')
    expect(malos).toEqual([])
  })
})

describe('/packs es pantalla y carpeta a la vez (04-11-2026)', () => {
  it('el .htaccess manda /packs a la app y no a la carpeta (daba 403)', () => {
    const htaccess = readFileSync('public/.htaccess', 'utf8')
    expect(htaccess).toMatch(/RewriteRule \^packs\/\?\$ \/index\.html \[L\]/)
    expect(htaccess.indexOf('^packs/?$')).toBeLessThan(htaccess.indexOf('!-d'))
  })
})
