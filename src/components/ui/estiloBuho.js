import { createContext } from 'react'

// Una pantalla entera con el estilo del búho (el Cuaderno) lo avisa una vez y
// todos sus paneles (Pasar lista, Notas, Tareas…) se abren con ese estilo, sin
// pasar `buho` a cada uno de los ~40 Modal que viven en sus herramientas.
export const EstiloBuho = createContext(false)
