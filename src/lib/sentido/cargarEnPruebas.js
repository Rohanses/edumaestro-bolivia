// Las pruebas llaman al formato del PDC de forma síncrona: los bancos de
// «¿Para qué me sirve?» (que en la app se bajan por área) se cargan antes.
import { cargarTodosLosBancos } from './index.js'

await cargarTodosLosBancos()
