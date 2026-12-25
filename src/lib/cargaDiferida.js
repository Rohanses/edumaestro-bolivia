import { Suspense, createElement, lazy } from "react";

// Las ventanas del Cuaderno (pasar lista, tareas, notas, pruebas…) sólo se
// abren con un toque, pero venían todas en el mismo archivo de la página: en
// un celular de gama baja el navegador tenía que leer ~780 KB antes de
// mostrar el día. Cada ventana se baja aparte, y `precargar` las trae cuando
// la página ya está quieta, para que el primer toque no espere a la red.
export function diferido(cargar) {
  const Componente = lazy(cargar);
  function Diferido(props) {
    return createElement(Suspense, { fallback: null }, createElement(Componente, props));
  }
  Diferido.precargar = () => cargar().catch(() => {});
  return Diferido;
}

// Cuando el navegador está libre (o a los 2 s, si no sabe decirlo).
export function precargarCuandoQuieto(componentes, { esperar = 2000 } = {}) {
  if (typeof window === "undefined") return () => {};
  const traer = () => componentes.forEach((c) => c.precargar?.());
  if (typeof window.requestIdleCallback === "function") {
    const id = window.requestIdleCallback(traer, { timeout: esperar });
    return () => window.cancelIdleCallback?.(id);
  }
  const id = window.setTimeout(traer, esperar);
  return () => window.clearTimeout(id);
}
