// Config temporal: corre los mismos E2E contra pdcfaster.com en vivo, sin dev
// server. Sirve para verificar un despliegue de verdad, no el Action.
import base from './playwright.config.js'

export default {
  ...base,
  webServer: undefined,
  retries: 1,
  use: { ...base.use, baseURL: 'https://pdcfaster.com' },
}
