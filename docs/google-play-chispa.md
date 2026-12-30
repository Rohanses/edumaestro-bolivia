# CHISPA en Google Play

CHISPA ya es una app instalable (manifest `public/chispa.webmanifest`, íconos
normales y *maskable*, capturas 1080×1920). Para Google Play se envuelve como
**Trusted Web Activity**: por dentro sigue siendo `chispa.pdcfaster.com`, así
que cada cambio publicado en el sitio llega solo a la app, sin subir versiones.

## Lo que ya está en el repositorio

- `/.well-known/assetlinks.json` en `chispa.*` se sirve desde
  `public/chispa-assetlinks.json` (regla en `public/.htaccess`). Hoy es `[]`.
  Mientras esté vacío, la app abre igual pero con una barra de dirección arriba.
- La política de privacidad (`/privacidad`) explica los datos del espacio de
  familias y el uso del micrófono: Play la pide para apps con niños.

## Pasos del dueño (una sola vez)

1. Crear la cuenta de desarrollador en <https://play.google.com/console>
   (pago único de 25 dólares, con documento de identidad).
2. Entrar a <https://www.pwabuilder.com>, escribir `https://chispa.pdcfaster.com`
   y elegir **Android → Generate package**. Datos sugeridos:
   - Package ID: `com.pdcfaster.chispa`
   - App name: `CHISPAS — Aprender jugando`, Short name: `CHISPAS`
   - Signing key: «Create new». **Guardar el .zip que descarga** (trae la
     llave `signing.keystore` y sus contraseñas): sin ella no se puede volver a
     actualizar la app. No subirla a GitHub ni mandarla por chat.
3. En Play Console: **Crear app** → gratis → app. Subir el `.aab` del .zip a
   **Pruebas cerradas** primero.
4. En Play Console → *Configuración → Integridad de la app → Firma de apps*,
   copiar la **huella SHA-256** de la «llave de firma de apps». Pasársela a
   Claude para ponerla en `public/chispa-assetlinks.json`:

   ```json
   [{
     "relation": ["delegate_permission/common.handle_all_urls"],
     "target": {
       "namespace": "android_app",
       "package_name": "com.pdcfaster.chispa",
       "sha256_cert_fingerprints": ["AA:BB:…"]
     }
   }]
   ```

5. Llenar en Play Console: política de privacidad
   `https://pdcfaster.com/privacidad`, **Público objetivo** (padres; si se marca
   menores de 13, aplica el programa *Familias* y su revisión), *Seguridad de
   los datos* (apodo y avance del niño guardados en la cuenta del padre, sin
   anuncios, sin compartir), clasificación de contenido, ícono 512×512
   (`public/marca-chispa/buho-512.png`), imagen destacada 1024×500 y capturas
   (`public/marca-chispa/captura-*.jpg`).
6. Cuando la prueba cerrada se vea bien (sin barra de dirección), pasarla a
   **Producción**. Google revisa antes de publicar.

Comprobar el archivo de enlace: <https://developers.google.com/digital-asset-links/tools/generator>.
