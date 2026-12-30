// Las pruebas llaman a las guías de forma síncrona: las de aula (que en la app
// se bajan sólo para cursos de Primaria) se cargan antes.
import { cargarGuiasDeAula } from './index.js'

await cargarGuiasDeAula()
