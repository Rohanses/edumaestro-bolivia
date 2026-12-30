import { defineConfig } from 'vitest/config'

// Configuración propia de Vitest (no carga vite.config.js para evitar el plugin
// PWA en las pruebas). Entorno 'node' por defecto para los módulos de lógica pura
// (src/lib); los tests de componentes activan happy-dom con la directiva
// `// @vitest-environment happy-dom` en su cabecera.
export default defineConfig({
  // JSX con el runtime automático de React 19 (no hace falta importar React en los
  // .jsx). No usamos @vitejs/plugin-react para no cargar deps que en este entorno
  // (node_modules bajo OneDrive) fallan al leerse; esbuild basta para transformar.
  esbuild: {
    jsx: 'automatic',
    jsxImportSource: 'react',
  },
  test: {
    environment: 'node',
    include: ['src/**/*.test.{js,jsx}'],
    // Las pruebas que generan PDF (con QR y tablas) tardan 1-2 s solas, pero con
    // las ~100 suites en paralelo pasaban de los 5 s por defecto y fallaban al
    // azar. 15 s sigue cortando un test colgado.
    testTimeout: 15_000,
    // Los bancos de «¿Para qué me sirve?» se bajan aparte en la app (ver sentido/index.js).
    // Y las guías de clase de aula, sólo para Primaria (ver guiasClase/index.js).
    setupFiles: ['./src/lib/sentido/cargarEnPruebas.js', './src/lib/guiasClase/cargarEnPruebas.js'],
  },
})
