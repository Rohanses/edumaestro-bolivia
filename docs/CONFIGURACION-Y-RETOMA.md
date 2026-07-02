# ⚙️ Configuración y retoma — EduMaestro Bolivia

Documento para **retomar el proyecto en cualquier conversación sin problemas** y para
**configurar** lo que puede cambiar. Léelo junto con [`GUIA-DESARROLLO.md`](GUIA-DESARROLLO.md).

> **App en producción:** https://pdcfaster.com
> **Repo:** https://github.com/Rohanses/edumaestro-bolivia (rama `main`)
> **Proyecto real en disco:** `C:\Users\king-\OneDrive\Documents\edubol\edumaestro-bolivia\`
> (¡ojo! el código NO está en la raíz `edubol`, sino en la subcarpeta `edumaestro-bolivia\`).

---

## 0. Cómo retomar (lo primero)
1. Abrir la carpeta del proyecto: `edubol\edumaestro-bolivia\`.
2. Leer este documento y `docs/GUIA-DESARROLLO.md`.
3. **Flujo de cualquier cambio de código:** editar `src/` → `git push origin main` → se publica solo
   en ~1–2 min. Los cambios **solo de base de datos** se aplican en Supabase (sección 3), no por push.

---

## 1. 🚀 Despliegue / Hostinger — LA RUTA CLARA (el problema de carpetas, resuelto)

Aquí está lo que costó horas; déjalo grabado.

| Cosa | Valor exacto |
|---|---|
| **Document root real (lo que sirve el sitio)** | `/home/u612828336/public_html` |
| **Cuenta FTP que usa el deploy** | `u612828336.pdcfaster.com` (aterriza DIRECTO en ese docroot) |
| **Servidor FTP (IP)** | `45.132.157.63` |
| **`server-dir` en `deploy.yml`** | `./` (porque la cuenta ya cae en el docroot) |
| **Secrets en GitHub** | `FTP_SERVER`, `FTP_USERNAME`, `FTP_PASSWORD` (Settings → Secrets → Actions) |

- **pdcfaster.com es el dominio PRINCIPAL**, por eso su raíz es `public_html` **directo**, NO bajo
  `domains/` ni `dominios/`.
- ⚠️ Si cambias la **contraseña FTP** de esa cuenta, **actualiza el secret `FTP_PASSWORD`** o el deploy
  deja de publicar.

### ⚠️ La trampa que tuvimos (para NO repetirla)
Había **varias cuentas FTP y carpetas duplicadas**:
- Una cuenta caía **enjaulada (chroot)** en un `public_html` **ANIDADO**:
  `/home/u612828336/public_html/public_html`.
- Existían duplicados `dominios/` (español) y `domains/` (inglés) además del `public_html` real.

**Síntoma engañoso:** el deploy salía **VERDE en GitHub Actions pero el sitio NO cambiaba** — los
archivos no llegaban al docroot servido.

### 🔎 Cómo diagnosticar si vuelve a pasar
1. **Compara el build servido con el tuyo:**
   ```sh
   curl -sI https://pdcfaster.com/        # mira "Last-Modified"
   curl -s https://pdcfaster.com/ | grep -oE '/assets/index-[^"]+\.js'  # hash del entry en vivo
   ```
   Compila local (`npm run build`) y compara el hash del `index-*.js`. Si el sitio sirve un hash
   **viejo**, no se publicó (o llegó a la carpeta equivocada).
2. **Verifica dónde aterriza el FTP:**
   ```sh
   curl -u USUARIO:CLAVE ftp://45.132.157.63/
   ```
   El login **debe** caer en el docroot servido: ahí mismo deben estar `index.html`, `assets/`, `sw.js`.
   Si ves subcarpetas `public_html/`, `home/`, `domains/`, `dominios/` con archivos recientes, es la
   trampa: el destino real no es el servido.

### Otras notas de deploy
- **Deploy "failure" transitorio:** a veces el paso FTP falla por un corte de red (no es la trampa).
  Re-lánzalo: `gh workflow run deploy.yml` (o Actions → “Desplegar a Hostinger” → Run workflow).
- **Caché / PWA en el móvil:** tras un deploy, el celular puede tardar en tomar la versión nueva. Ya se
  configuró auto-actualización (revisa cada hora) + `cleanupOutdatedCaches`; para forzar, cerrar y
  reabrir la PWA, o `Ctrl+Shift+R` en escritorio.

---

## 2. 🔧 Puntos de configuración (qué cambiar y dónde)

| Qué | Dónde | Cómo |
|---|---|---|
| **Modelo de acceso: CRÉDITOS** | migración `supabase/migrations/2026-07-02-creditos.sql` | 1 PDC nuevo = 1 crédito (derivados gratis); saldo sin caducidad; 2 de bienvenida; paquete 20 = Bs. 25. Legado: plan Pro vigente = ilimitado hasta vencer. |
| **Dar acceso manual a un docente** | Panel **/admin → Usuarios** | **Cambiar plan → Pro + N meses** = ilimitado ese período (legado). Para créditos: que pague por QR y aprueba el comprobante (suma 20/paquete). Solo el admin autenticado puede (trigger `proteger_rol_plan`). |
| **Quién es admin** | tabla `users.rol` | `rol='admin'`. Admin actual: **abogadexxx@gmail.com**. |
| **WhatsApp de activación / correo de contacto** | `src/constants/legal.js` | `CONTACTO_ADMIN.whatsapp` = `59169391337`; `LEGAL.contacto` = `abogadexxx@gmail.com`. Editar y `git push`. |
| **Textos legales (Términos / Privacidad)** | `src/pages/Terminos.jsx`, `src/pages/Privacidad.jsx`, `src/constants/legal.js` (`version`) | Son **borradores**; ajústalos con criterio legal. |
| **Materiales por área (apartado de recursos)** | tabla `cat_recursos_didacticos` · seed `supabase/seeds/recursos-materiales-areas.sql` (idempotente) | Editar el seed (agregar/quitar filas) y re-aplicarlo (sección 3), o insertar filas sueltas. Los materiales son **por área** (no por tema). |
| **Catálogo (contenidos, secuencias, objetivos, criterios)** | `supabase/seeds/*` | Ver `GUIA-DESARROLLO.md` §7 y la memoria del catálogo. |
| **Modelo de acceso (solo activados)** | trigger `limitar_pdc_free` · migración `supabase/migrations/2026-06-30-solo-cuentas-activadas.sql` | No activada → bloqueada (`cuenta_no_activada`); admin siempre permitido. |
| **Precio / QR de pago / instrucciones** | Panel **/admin → Pagos → Configuración** | Subir/reemplazar la **imagen del QR** (bucket `publico`), fijar el precio Bs/mes y las instrucciones. El docente lo ve en **/suscripcion** (con botón de descarga del QR). |
| **Aprobar pagos (comprobantes)** | Panel **/admin → Pagos → Comprobantes** | "Aprobar y activar Pro" activa la cuenta por los meses pagados; "Rechazar" avisa al docente. |

---

## 3. 🗄️ Base de datos (Supabase) — cómo aplicar cambios

- **Proyecto ref:** `rxoytgfxibpdzdxgynkb` · Dashboard: https://supabase.com/dashboard/project/rxoytgfxibpdzdxgynkb
- **Aplicar un SQL** (migración/seed):
  - **Opción A (simple):** Dashboard → **SQL Editor** → pegar el SQL → **Run**.
  - **Opción B (script):** `scripts/ejecutar-sql-archivo.ps1 -archivo <ruta.sql>` con la variable
    `$env:SUPABASE_ACCESS_TOKEN` (token personal de https://supabase.com/dashboard/account/tokens).
    **⚠️ REVOCAR el token después de usarlo.**
- Todas las migraciones/seeds están versionadas en `supabase/`.

---

## 4. 📦 Estado actual (qué está construido y vivo)

- **Marca: PDCFast Bolivia** (2026-07-01; la carpeta/repo siguen siendo `edumaestro-bolivia`).
  Logo = rayo con colores de la bandera sobre azul (`src/components/Logo.jsx`). Los íconos PWA se
  regeneran con `node scripts/generar-iconos.mjs` si cambia el diseño.
- **Landing pública** en `/` (`src/pages/Landing.jsx`): presenta la app, pasos de activación y botón
  de WhatsApp. Quien ya tiene sesión sigue yendo directo a /dashboard.
- **Acceso por activación:** solo cuentas activadas por el admin generan PDC (no self-service). El
  editor SÍ es explorable sin activación (se bloquea al guardar/descargar; backstop = trigger DB).
- **Legal:** páginas `/terminos` y `/privacidad`, consentimiento en el registro, aviso de no-afiliación
  al Ministerio, botón “Eliminar mi cuenta” (RPC `eliminar_mi_cuenta`). Contactos reales configurados.
- **UX:** Historial usable en móvil (tarjetas), Perfil en grupos (Cuenta · Estado de cuenta · Sesión),
  compartir el `.docx` real por WhatsApp (Web Share API), PWA auto-actualizable.
- **Google:** el registro con Google autocompleta el nombre (`handle_new_user` lee `full_name`/`name`).
- **Catálogo — arreglos:** Inicial ya no sale vacío al autocompletar (fallback con momentos/criterios
  del campo); el apartado de **recursos** muestra materiales concretos por área (conos, colchonetas, kits
  de laboratorio, instrumentos, etc.) para las 19 áreas que no los tenían.
- **Adaptaciones:** autocompletado desde el banco `cat_adaptaciones` al elegir la NEE.

---

## 5. 🔐 Credenciales — dónde viven (NUNCA en el repo)

| Qué | Dónde |
|---|---|
| Supabase URL + anon key (públicas) | `.env.local` (local) y `deploy.yml` (CI) |
| FTP de Hostinger | GitHub → Secrets (`FTP_*`). Cuenta `u612828336.pdcfaster.com` |
| `CLAUDE_API_KEY` | Supabase secrets (Edge Function; hoy sin uso) |
| `SUPABASE_ACCESS_TOKEN` | personal, temporal — **revocar tras usar** |
| `service_role` key | Supabase (server) — nunca en el cliente |

---

## 6. 📝 Pendientes / decisiones abiertas
- Revisar los **borradores legales** (Términos/Privacidad v1.1) con criterio de abogado.
- **Facturación / tributario** del cobro (NIT, factura SIAT) — decisión de negocio + tributarista.
- **Materiales por TEMA** (opción C): enganchar materiales a cada contenido (hoy son por área).
- **Secuencias reales de Inicial** (opción A): generar `cat_secuencias_didacticas` de Inicial.
- **Código de IA muerto** (`useStream`/`StreamBox`/`lib/claude.js`/Edge Function `generar-pdc`):
  decidir borrarlo o reactivar generación con IA.
- La pestaña **Pagos** del panel quedó sin uso tras retirar el self-service.

---
*Mantén este documento al día cuando cambien el despliegue, los contactos, el modelo de acceso o la
configuración. Es el mapa para retomar sin fricción.*
