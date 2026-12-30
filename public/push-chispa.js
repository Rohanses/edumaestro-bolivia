/* Avisos al celular de CHISPA (28-12-2026). Lo carga sw-chispa.js con
   importScripts. El mensaje lo arma la función avisos-familia de Supabase:
   { titulo, cuerpo, url }. Sin datos, un recordatorio genérico. */
self.addEventListener('push', (event) => {
  let d = {}
  try {
    d = event.data ? event.data.json() : {}
  } catch {
    d = { cuerpo: event.data ? event.data.text() : '' }
  }
  const titulo = d.titulo || 'CHISPAS ✨'
  event.waitUntil(
    self.registration.showNotification(titulo, {
      body: d.cuerpo || '¿Jugamos 10 minutos hoy?',
      icon: '/marca-chispa/buho-192.png',
      badge: '/marca-chispa/buho-maskable-192.png',
      tag: 'chispa-recordatorio',
      data: { url: d.url || '/familia' },
    }),
  )
})

self.addEventListener('notificationclick', (event) => {
  event.notification.close()
  const url = (event.notification.data && event.notification.data.url) || '/familia'
  event.waitUntil(
    self.clients.matchAll({ type: 'window', includeUncontrolled: true }).then((ventanas) => {
      for (const v of ventanas) {
        if ('focus' in v) {
          v.navigate?.(url)
          return v.focus()
        }
      }
      return self.clients.openWindow(url)
    }),
  )
})
