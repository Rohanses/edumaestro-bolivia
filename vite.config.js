import { defineConfig } from 'vite'
import react from '@vitejs/plugin-react'
import tailwindcss from '@tailwindcss/vite'
import { VitePWA } from 'vite-plugin-pwa'

export default defineConfig({
  build: {
    rollupOptions: {
      output: {
        // Separa las librerías del código de la app. Antes viajaban en un mismo
        // chunk: al cambiar una línea propia, el usuario volvía a descargar
        // React + Supabase enteros. Ahora esos archivos conservan su hash entre
        // despliegues y se sirven desde la caché del navegador.
        manualChunks: {
          'vendor-react': ['react', 'react-dom', 'react-router-dom'],
          'vendor-supabase': ['@supabase/supabase-js'],
        },
      },
    },
  },
  plugins: [
    react(),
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
          { src: '/icons/pwa-192x192.png', sizes: '192x192', type: 'image/png' },
          { src: '/icons/pwa-512x512.png', sizes: '512x512', type: 'image/png' },
          {
            src: '/icons/pwa-512x512.png',
            sizes: '512x512',
            type: 'image/png',
            purpose: 'any maskable',
          },
        ],
      },
      workbox: {
        globPatterns: ['**/*.{js,mjs,css,html,png,svg,ico,woff2}'],
        globIgnores: ['ocr/**'],
        cleanupOutdatedCaches: true, // elimina precachés de versiones anteriores
        runtimeCaching: [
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
            // los comprobantes y el seguimiento educativo: respuestas
            // AUTENTICADAS que no pueden sobrevivir en una caché compartida —en
            // la sala de profesores o en un cibercafé, el siguiente en entrar
            // vería lo del anterior—.
            urlPattern: /^https:\/\/.*\.supabase\.co\/.*/i,
            handler: 'NetworkOnly',
          },
          {
            urlPattern: /\/ocr\//,
            handler: 'CacheFirst',
            options: { cacheName: 'ocr-assets-v1', expiration: { maxEntries: 20, maxAgeSeconds: 60 * 60 * 24 * 365 } },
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
      },
    }),
  ],
})
