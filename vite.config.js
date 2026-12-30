import { execSync } from 'node:child_process'
import { defineConfig } from 'vite'
import react from '@vitejs/plugin-react'
import tailwindcss from '@tailwindcss/vite'
import { VitePWA } from 'vite-plugin-pwa'
import { copyFileSync, createReadStream, mkdirSync, readFileSync, writeFileSync } from 'node:fs'
import { dirname } from 'node:path'
import { htmlDeChispa } from './src/lib/marcaChispa.js'
import { archivosDeChispa } from './src/lib/swChispa.js'
import { ARCHIVOS_OCR } from './src/lib/archivosOcr.js'

// CHISPA (chispa.pdcfaster.com) se sirve desde dist/chispa.html: el mismo
// index.html con el título y la imagen de CHISPA para quien comparte el enlace.
// Va al final del build, cuando index.html ya tiene sus scripts y el manifest.
const paginaChispa = () => ({
  name: 'pagina-chispa',
  apply: 'build',
  closeBundle() {
    const html = readFileSync('dist/index.html', 'utf8')
    writeFileSync('dist/chispa.html', htmlDeChispa(html))
  },
})

// LEER LA LISTA DESDE UNA FOTO (src/lib/listaDesdeFoto.js): Tesseract necesita
// su worker, el motor en WebAssembly y el idioma, servidos desde el sitio. Se
// copian de node_modules en cada build en vez de versionarlos (~14 MB) y en
// desarrollo se sirven de ahí mismo. No van en ningún precaché (ver WORKBOX):
// se bajan sólo cuando un maestro toca «Leer de una foto».
const archivosOcr = () => ({
  name: 'archivos-ocr',
  configureServer(server) {
    server.middlewares.use((req, res, next) => {
      const ruta = req.url?.split('?')[0].replace(/^\/ocr\//, '')
      const par = ARCHIVOS_OCR.find(([, destino]) => destino === ruta)
      if (!req.url?.startsWith('/ocr/') || !par) return next()
      res.setHeader('Content-Type', ruta.endsWith('.js') ? 'text/javascript' : 'application/octet-stream')
      createReadStream(`node_modules/${par[0]}`).pipe(res)
    })
  },
  closeBundle() {
    if (this.meta?.watchMode) return
    for (const [origen, destino] of ARCHIVOS_OCR) {
      const a = `dist/ocr/${destino}`
      mkdirSync(dirname(a), { recursive: true })
      copyFileSync(`node_modules/${origen}`, a)
    }
  },
})

// Qué versión es ésta, para que se pueda VER en la app. Sin esto, «no me llegan
// los cambios» no se puede comprobar ni desmentir: el maestro mira la misma
// pantalla y no sabe si está viendo lo de hoy o lo de la semana pasada.
const versionApp = (() => {
  const fecha = new Date().toISOString().slice(0, 10).split('-').reverse().join('-')
  try {
    return `${fecha} · ${execSync('git rev-parse --short HEAD').toString().trim()}`
  } catch {
    return fecha
  }
})()

// Los archivos que sólo usan las familias (CHISPA). Fuera del precaché de PDCFast.
const SOLO_FAMILIAS = [
  'familia/**',
  'assets/Familia-*',
  'assets/FamiliaEntrar-*',
  'assets/JuegosFamilia-*',
  'assets/FamiliaSecundaria-*',
  'assets/JuegoCiencia-*',
  'assets/informeFamilia*',
  'assets/guiaFamiliaPdf-*',
  'assets/diplomaFamiliaPdf-*',
  // La prueba de Phaser (~1,5 MB sin comprimir): sólo quien abre la carrera de la llama.
  'assets/escenaLlama-*',
  // Lo de cada grado de Primaria (src/lib/juegosFamilia/porGrado.js).
  'assets/ciencia[1-6]-*',
  'assets/retos[1-6]-*',
  'assets/bancosCiencia-*',
]

/**
 * EL SERVICE WORKER DE CHISPA (22-12-2026). Antes CHISPA usaba el mismo sw.js
 * que PDCFast y cada celular de familia bajaba al instalar ~12 MB del maestro
 * (Cuaderno, Excel, lector de PDF…) que nunca abre. Éste guarda sólo lo que
 * usan las familias: la app, sus pantallas y lo que ellas cargan. El .htaccess
 * sirve este archivo cuando chispa.* pide /sw.js, así que el registro no cambia
 * y el precaché viejo se limpia solo al activarse.
 */
const swDeChispa = () => {
  let grafo = null
  return {
    name: 'sw-de-chispa',
    apply: 'build',
    generateBundle(_, bundle) {
      grafo = Object.values(bundle)
        .filter((f) => f.type === 'chunk')
        .map((f) => ({
          file: f.fileName,
          entrada: f.isEntry,
          modulos: Object.keys(f.modules).map((id) => id.replace(/\\/g, '/')),
          imports: f.imports,
          css: [...(f.viteMetadata?.importedCss ?? [])],
        }))
    },
    closeBundle: {
      order: 'post',
      sequential: true,
      async handler() {
        if (!grafo) return
        const archivos = archivosDeChispa(grafo)
        const { generateSW } = await import('workbox-build')
        const { warnings } = await generateSW({
          ...WORKBOX,
          globDirectory: 'dist',
          globPatterns: [...archivos, 'index.html', 'chispa.html', 'icons/*.png'],
          globIgnores: WORKBOX.globIgnores,
          swDest: 'dist/sw-chispa.js',
          // Los avisos al celular («¿10 minutos de CHISPA hoy?», 28-12-2026):
          // el service worker es quien los recibe aunque la app esté cerrada.
          importScripts: ['/push-chispa.js'],
          navigateFallback: 'index.html',
          dontCacheBustURLsMatching: /^assets\//,
          mode: 'production',
          sourcemap: false,
        })
        for (const w of warnings) console.warn('[sw-chispa]', w)
      },
    },
  }
}

// Lo que comparten el service worker de PDCFast (sw.js) y el de CHISPA
// (sw-chispa.js): todo menos qué archivos se guardan al instalar.
const WORKBOX = {
  globPatterns: ['**/*.{js,mjs,css,html,png,svg,ico,woff2}'],
  // La imagen que muestran WhatsApp y Facebook al compartir el enlace: la
  // app nunca la pinta, así que no vale 242 KB de datos en la primera visita.
  globIgnores: ['**/og-imagen.png', '**/marca-chispa/**', 'ocr/**'],
  cleanupOutdatedCaches: true, // elimina precachés de versiones anteriores
  // LOS ARCHIVOS DEL SITIO NO SON PANTALLAS DE LA APP (17-11-2026). Sin esto,
  // con la app instalada, abrir /aldea/01-casa-navidena.pdf (o un PDF de los
  // Packs) en una pestaña lo contestaba el service worker con index.html: se
  // abría la app —y te mandaba a /login— en vez del archivo.
  navigateFallbackDenylist: [/^\/(aldea|packs)\//, /\.(pdf|zip|docx|xlsx|webp|jpg|png)$/i],
  // EL SERVICE WORKER NUEVO SE ACTIVA SOLO, Y ESTO NO ES OPCIONAL.
  //
  // Con 'prompt' a secas, la versión nueva se instala y queda EN ESPERA
  // hasta que la app le manda la orden de tomar el mando. Pero esa orden la
  // manda código que viaja en la versión nueva: un equipo que no abrió la
  // app desde que se puso 'prompt' (13-09-2026) corre el código anterior,
  // que espera otra señal y nunca la manda. Resultado: baja la versión
  // nueva en cada visita, la deja en la sala de espera y no la estrena
  // NUNCA. Le pasó al celular del usuario (23-09-2026) y a todo maestro que
  // no hubiera entrado en esos diez días.
  //
  // `skipWaiting` lo arregla en el único lugar al que un equipo trabado
  // llega: el propio sw.js, que se vuelve a bajar siempre. Y va SIN
  // `clientsClaim` a propósito: el service worker nuevo manda desde la
  // siguiente carga, pero no le arrebata el control a una pestaña abierta,
  // así que nadie pierde el cuaderno ni el PDC a medias. Cuándo recargar lo
  // sigue decidiendo `src/lib/versionNueva.js`.
  skipWaiting: true,
  clientsClaim: false,
  runtimeCaching: [
    {
      // LOS TROZOS QUE NO VAN EN EL PRECACHÉ se guardan la primera vez que se
      // usan (22-12-2026): los de CHISPA en PDCFast y los del maestro en CHISPA.
      // Llevan hash en el nombre, así que nunca quedan viejos.
      urlPattern: ({ url }) =>
        url.origin === self.location.origin && /^\/assets\/.+\.(?:js|css)$/.test(url.pathname),
      handler: 'CacheFirst',
      options: {
        cacheName: 'trozos',
        expiration: { maxEntries: 120, maxAgeSeconds: 60 * 60 * 24 * 60 },
        cacheableResponse: { statuses: [200] },
      },
    },
    {
      // EL LECTOR DE QR (ZXing, ~1 MB, src/lib/lectorCodigos.js) se guarda
      // la PRIMERA vez que alguien abre la cámara, no en la instalación: así
      // no le cuesta datos a quien nunca pasa lista con QR, y quien sí, lo
      // tiene después sin señal. Su nombre lleva hash: nunca queda viejo.
      urlPattern: ({ url }) =>
        url.origin === self.location.origin && url.pathname.endsWith('.wasm'),
      handler: 'CacheFirst',
      options: {
        cacheName: 'lector-qr',
        expiration: { maxEntries: 3 },
        cacheableResponse: { statuses: [200] },
      },
    },
    {
      // EL CATÁLOGO SÍ SE GUARDA, y va primero: workbox aplica la primera
      // regla que case. Las tablas `cat_*` traen el currículo oficial —el
      // mismo para todas y todos— y son lo que el maestro nota sin señal:
      // sin esto, abrir el PDC con datos móviles flojos deja la ventana de
      // temas en blanco. No hay aquí ningún dato de nadie.
      urlPattern: /^https:\/\/.*\.supabase\.co\/rest\/v1\/cat_/i,
      handler: 'NetworkFirst',
      options: {
        cacheName: 'catalogo-sep',
        networkTimeoutSeconds: 10,
        expiration: { maxEntries: 100, maxAgeSeconds: 60 * 60 * 24 },
        cacheableResponse: { statuses: [0, 200] },
      },
    },
    {
      // TODO LO DEMÁS, NO. Aquí viajan los PDC, el perfil, los créditos,
      // los comprobantes y los cuadernos: respuestas
      // AUTENTICADAS que no pueden sobrevivir en una caché compartida —en
      // la sala de profesores o en un cibercafé, el siguiente en entrar
      // vería lo del anterior—.
      urlPattern: /^https:\/\/.*\.supabase\.co\/.*/i,
      handler: 'NetworkOnly',
    },
    {
      // LOS DIBUJOS DEL ESPACIO FAMILIA SE GUARDAN EN EL CELULAR (dueño,
      // 07-11-2026, idea de Kolibri: que funcione con poca señal). Son 64
      // imágenes 3D y mapas (~1,4 MB) que no entran en el precaché —son
      // .webp y no todos los maestros las necesitan—, así que sin esto se
      // bajaban de nuevo y con datos flojos el juego salía sin dibujos.
      // Son las mismas para todos: no hay ningún dato de nadie.
      urlPattern: /\/familia\/.+\.(?:webp|png|jpg|svg)$/i,
      handler: 'CacheFirst',
      options: {
        cacheName: 'familia-dibujos',
        expiration: { maxEntries: 200, maxAgeSeconds: 60 * 60 * 24 * 60 },
        cacheableResponse: { statuses: [0, 200] },
      },
    },
    {
      // Las ilustraciones de las preguntas de EF (~30 KB c/u) tampoco van al
      // precaché: sólo las usa quien imprime una prueba de EF. Una vez bajadas
      // quedan en el celular y la prueba se vuelve a imprimir sin señal.
      urlPattern: /\/evaluaciones\/.+\.jpg$/i,
      handler: 'CacheFirst',
      options: {
        cacheName: 'evaluaciones-dibujos',
        expiration: { maxEntries: 120, maxAgeSeconds: 60 * 60 * 24 * 60 },
        cacheableResponse: { statuses: [0, 200] },
      },
    },
    {
      urlPattern: /^https:\/\/fonts\.(googleapis|gstatic)\.com\/.*/i,
      handler: 'CacheFirst',
      options: {
        cacheName: 'google-fonts',
        expiration: { maxEntries: 30, maxAgeSeconds: 60 * 60 * 24 * 365 },
        cacheableResponse: { statuses: [0, 200] },
      },
    },
  ],
}

export default defineConfig({
  define: { __VERSION_APP__: JSON.stringify(versionApp) },
  // El servidor de desarrollo busca dependencias en TODOS los .html del repo. Los
  // dibujos de scripts/ (dibujos-3d, iconos-buho) importan «three», que no es
  // dependencia de la app: la búsqueda fallaba, Vite se saltaba el pre-armado y
  // descubría docx, jspdf… recién al usarlos, recargando la página en pleno uso.
  // En el E2E eso devolvía al paso 1 justo al pulsar «Sí, descargar» y el Word
  // nunca bajaba. Sólo afecta a `npm run dev`; el sitio publicado no cambia.
  optimizeDeps: { entries: ['index.html'] },
  build: {
    rolldownOptions: {
      output: {
        // Separa las librerías del código de la app. Antes viajaban en un mismo
        // chunk: al cambiar una línea propia, el usuario volvía a descargar
        // React + Supabase enteros. Ahora esos archivos conservan su hash entre
        // despliegues y se sirven desde la caché del navegador. (Vite 8 arma con
        // Rolldown, que ya no acepta `manualChunks` como objeto.)
        codeSplitting: {
          groups: [
            {
              name: 'vendor-react',
              test: /node_modules[\\/](react|react-dom|react-router|react-router-dom|scheduler)[\\/]/,
            },
            { name: 'vendor-supabase', test: /node_modules[\\/]@supabase[\\/]/ },
          ],
        },
      },
    },
  },
  plugins: [
    paginaChispa(),
    archivosOcr(),
    react(),
    // SIN React Compiler (28-12-2026). Se probó junto con Vite 8 y rompió el
    // editor del PDC en las pruebas E2E: en ModalTemas (PanelMaterias.jsx) el
    // compilador sacó `area.area` de dentro de una función a la comprobación de
    // su caché, que corre en cada render, y con el modal cerrado (`area` null)
    // la pantalla se caía. Con 300+ componentes no hay cómo revisar a mano
    // dónde más pasa; no vale el riesgo para lo que gana.
    tailwindcss(),
    VitePWA({
      // 'prompt' y no 'autoUpdate': con autoUpdate la versión nueva recargaba la
      // página en cuanto llegaba, aunque el maestro estuviera a mitad del cuaderno.
      // Cuándo aplicarla lo decide `src/lib/versionNueva.js`.
      registerType: 'prompt',
      includeAssets: ['icons/*.png'],
      manifest: {
        name: 'PDCFast Bolivia',
        short_name: 'PDCFast',
        description:
          'Generador de Planes de Desarrollo Curricular (PDC) del Sistema Educativo Plurinacional, alineados a la RM N°0001/2026.',
        theme_color: '#003DA5',
        background_color: '#ffffff',
        display: 'standalone',
        start_url: '/',
        icons: [
          { src: '/icons/buho-192.png', sizes: '192x192', type: 'image/png', purpose: 'any' },
          { src: '/icons/buho-512.png', sizes: '512x512', type: 'image/png', purpose: 'any' },
          // Aparte del «any»: el launcher recorta el maskable en círculo, así que el
          // búho y el rayo van más chicos, dentro de la zona segura (80 %).
          {
            src: '/icons/buho-maskable-512.png',
            sizes: '512x512',
            type: 'image/png',
            purpose: 'maskable',
          },
        ],
      },
      workbox: {
        ...WORKBOX,
        // LO DE LAS FAMILIAS NO VA EN EL PRECACHÉ DE PDCFAST (22-12-2026). Las
        // familias juegan en chispa.pdcfaster.com, que tiene su propio service
        // worker (sw-chispa.js, abajo): aquí sólo le costaban ~2 MB de datos a
        // cada maestro en cada versión nueva. Si alguien abre /familia en
        // pdcfaster igual funciona: los trozos se bajan y se guardan al usarlos.
        globIgnores: [...WORKBOX.globIgnores, ...SOLO_FAMILIAS],
      },
    }),
    swDeChispa(),
  ],
})
