// Helper mínimo de render para pruebas de componentes, sobre react-dom/client +
// el act() nativo de React 19 y happy-dom. Sustituye a @testing-library/react,
// que en este entorno (node_modules bajo OneDrive) cuelga al hacer
// require("react-dom/test-utils") durante su carga. Aquí solo tocamos
// react-dom/client, que sí se lee de forma fiable.
import { act } from 'react'
import { createRoot } from 'react-dom/client'

// React 19 exige esta marca para que act() no emita advertencias.
globalThis.IS_REACT_ACT_ENVIRONMENT = true

const montados = new Set()

export function render(ui) {
  const container = document.createElement('div')
  document.body.appendChild(container)
  let root
  act(() => {
    root = createRoot(container)
    root.render(ui)
  })
  const inst = {
    container,
    rerender(next) {
      act(() => root.render(next))
    },
    unmount() {
      act(() => root.unmount())
      container.remove()
      montados.delete(inst)
    },
  }
  montados.add(inst)
  return inst
}

// Desmonta todo lo montado en el test anterior (equivalente al cleanup de RTL).
export function cleanup() {
  for (const inst of [...montados]) inst.unmount()
}

function nombreAccesible(el) {
  return (el.getAttribute('aria-label') || el.textContent || '').trim()
}

function coincideNombre(el, name) {
  if (name == null) return true
  const n = nombreAccesible(el)
  return name instanceof RegExp ? name.test(n) : n === name
}

const SELECTOR_ROL = {
  button: 'button,[role="button"]',
  dialog: '[role="dialog"]',
  status: '[role="status"]',
  heading: 'h1,h2,h3,h4,h5,h6,[role="heading"]',
  checkbox: 'input[type="checkbox"],[role="checkbox"]',
}

function queryAllByRole(root, role, opts = {}) {
  const sel = SELECTOR_ROL[role] ?? `[role="${role}"]`
  return [...root.querySelectorAll(sel)].filter((el) => coincideNombre(el, opts.name))
}

// Texto «propio» del elemento (sus nodos de texto directos), para no encontrar
// también a los ancestros que lo contienen.
function textoPropio(el) {
  return [...el.childNodes]
    .filter((n) => n.nodeType === 3)
    .map((n) => n.textContent)
    .join('')
    .trim()
}

function queryAllByText(root, text) {
  return [...root.querySelectorAll('*')].filter((el) => {
    const t = textoPropio(el)
    return text instanceof RegExp ? text.test(t) : t === text
  })
}

function crearConsultas(getRoot) {
  const uno = (fn, role, opts, exigir) => {
    const els = fn(getRoot(), role, opts)
    if (exigir && els.length === 0) {
      throw new Error(`No se encontró un elemento con rol "${role}"${opts?.name ? ` y nombre ${opts.name}` : ''}`)
    }
    return els
  }
  return {
    getByRole: (role, opts) => uno(queryAllByRole, role, opts, true)[0],
    queryByRole: (role, opts) => uno(queryAllByRole, role, opts, false)[0] ?? null,
    getAllByRole: (role, opts) => uno(queryAllByRole, role, opts, true),
    getByText: (text) => {
      const els = queryAllByText(getRoot(), text)
      if (els.length === 0) throw new Error(`No se encontró texto ${text}`)
      return els[0]
    },
    queryByText: (text) => queryAllByText(getRoot(), text)[0] ?? null,
  }
}

// `screen` consulta todo el document.body (donde viven los contenedores montados),
// igual que en Testing Library.
export const screen = crearConsultas(() => document.body)

// Variante acotada a un contenedor concreto.
export function within(root) {
  return crearConsultas(() => root)
}

export const fireEvent = {
  click(el) {
    act(() => {
      el.dispatchEvent(new MouseEvent('click', { bubbles: true, cancelable: true }))
    })
  },
  // Escribir en un input controlado por React: hay que pasar por el setter
  // nativo, porque React guarda el valor anterior en el nodo y si no, ignora
  // el evento por considerar que nada cambió.
  change(el, { target: { value = '' } = {} } = {}) {
    act(() => {
      const setter = Object.getOwnPropertyDescriptor(
        el.constructor.prototype,
        'value',
      )?.set
      if (setter) setter.call(el, value)
      else el.value = value
      el.dispatchEvent(new Event('input', { bubbles: true }))
    })
  },
  keyDown(target, init = {}) {
    act(() => {
      target.dispatchEvent(new KeyboardEvent('keydown', { bubbles: true, ...init }))
    })
  },
}

// Re-exporta act para los tests que necesiten envolver actualizaciones manuales
// (p. ej. disparar el hook o avanzar temporizadores falsos).
export { act }
