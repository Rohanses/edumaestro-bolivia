# ⚙️ Configuración y retoma — EduMaestro Bolivia

Documento para **retomar el proyecto en cualquier conversación sin problemas** y para
**configurar** lo que puede cambiar. Léelo junto con [`GUIA-DESARROLLO.md`](GUIA-DESARROLLO.md).

> **App en producción:** https://pdcfaster.com
> **Repo:** https://github.com/Rohanses/edumaestro-bolivia (rama `main`)
> **Proyecto real en disco:** `C:\dev\edumaestro-bolivia\`
> (desde el 14-08-2026 el repo salió de OneDrive; esta es la única copia. El material
> fuente pesado vive en `_material-fuente\`, que está en `.gitignore`).

---

## 0. Cómo retomar (lo primero)
1. Abrir la carpeta del proyecto: `C:\dev\edumaestro-bolivia\`.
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
| **Biblioteca del maestro (formatos descargables)** | Panel **/admin → Biblioteca** · categorías en `src/constants/biblioteca.js` | Subir/editar/eliminar documentos (pdf/docx/xlsx/pptx, máx. 10 MB). Los docentes los ven y descargan gratis en **/biblioteca**. Requiere migración `2026-07-03-biblioteca-documentos.sql`. |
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
  Logo = el búho con el rayo tricolor de arcilla sobre lavanda (estilo «Conversación con el búho»,
  30-12-2026; `src/components/Logo.jsx`). El logo de la app y los íconos de PDCFast y CHISPA salen
  de `scripts/iconos-buho/` (ver su LEEME.md).
- **Landing pública** en `/` (`src/pages/Landing.jsx`): presenta la app, pasos de activación y botón
  de WhatsApp. Quien ya tiene sesión sigue yendo directo a /dashboard.
- **Modelo de CRÉDITOS (2026-07-02, VIVO y verificado end-to-end):** 1 PDC nuevo = 1 crédito
  (derivados gratis: re-descargas, evaluaciones, actividades, cuadernillo, WhatsApp); saldo SIN
  caducidad; paquete de 20 = Bs. 25; **2 de bienvenida, una sola vez por correo** (hash en
  `bienvenidas_otorgadas`; re-crear la cuenta NO los renueva). El editor es explorable sin saldo;
  guardar/descargar descuenta (backstop = trigger `limitar_pdc_free`, RAISE `sin_creditos`). Los
  planes Pro vigentes (legado) siguen ilimitados hasta vencer. Recarga del docente en
  **/suscripcion** (beneficios + QR descargable + comprobante); el admin aprueba en /admin → Pagos
  (suma 20×paquete) o carga manual en /admin → Usuarios → "Plan / créditos" (RPC
  `admin_sumar_creditos`, negativo descuenta). Migraciones `2026-07-02-creditos.sql` y
  `2026-07-02-creditos-admin-y-bienvenida-unica.sql`: **ambas APLICADAS en Supabase**.
- **Evaluaciones:** rúbrica/cotejo + autoevaluación + diagnóstico (modelo 2026) y **Actividades por
  tema** (10–15 por tema, plantillas sin IA) con dos Word: guía del maestro y cuadernillo imprimible
  del estudiante (`src/lib/actividadesEvaluativas.js`).
- **Promocional:** animación en `/promo.html` (grabable) + `scripts/grabar-promo.mjs` genera el MP4
  (el actual quedó en el Escritorio como `PDCFast-promo.mp4`). **Video tutorial REAL** (1:47, 9:16):
  `PDCFast-tutorial.mp4` en el Escritorio; guía de audio/publicación en
  `docs/MARKETING-VIDEO-TUTORIAL.md`.
- **Crecimiento (2026-07-05, VIVO y verificado):** SEO completo (OG + imagen social + sitemap +
  robots + JSON-LD; **Search Console verificado y sitemap enviado**), **referidos** (tarjeta
  "Invita y gana" en /suscripcion; +1 crédito al padrino con el 1er PDC del invitado) y
  **embudo de eventos propio** (tabla `eventos_uso`; panel en /admin → Métricas → "Embudo de uso").
- **Biblioteca del maestro (Fase 1 VIVA):** pestaña `/biblioteca` + gestión en /admin →
  Biblioteca (subir pdf/docx/xlsx/pptx). Falta poblarla; Fase 2 (contribuciones con crédito)
  diseñada en la memoria project-biblioteca.
- **Legal v1.2 (modelo de créditos):** páginas `/terminos` y `/privacidad` actualizadas (créditos,
  bienvenida única, pérdida de saldo al eliminar cuenta, hash de correo declarado), consentimiento en
  el registro, no-afiliación, botón “Eliminar mi cuenta” (RPC `eliminar_mi_cuenta`).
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

### ⏸️ EN PAUSA (2026-08-15) — Lengua Originaria: faltan 2 seeds
**Cargado en producción:** Primaria 1° T1, T2, T3 y 2° T1 (4 contenidos, 12
secuencias y 48 momentos cada uno, verificados).
**Falta:** `scripts/seed-lengua-originaria-primaria-2-trim2.sql` y `-2-trim3.sql`.
Cada seed trae guarda anti-duplicado, así que re-ejecutar es inofensivo: los ya
cargados se saltan solos. Dos vías:
- `.\scripts\cargar-seeds-lengua-originaria.ps1` (pide el token de forma segura).
- El conector MCP de Supabase, si está encendido en el chat.
⚠️ Al verificar, **recursos dará 51 y no 44**: la base ya tenía 7 recursos de esa
área de otro seed. Los demás contadores sí cuadran exactos.

### ⚠️ Deriva repo↔base detectada (2026-08-15)
`schema-secuencias.sql` decía `material_concreto` como enfoque, pero la base ya
lo había reemplazado por `creativa`. La app sólo conoce los seis de
`src/constants/enfoques.js`; un enfoque fuera de esa lista entra a la base pero
**sale sin etiqueta ni color** en pantalla. Ya corregido, pero conviene cotejar
el resto de `supabase/*.sql` contra la base antes de fiarse de ellos.

### Revisión del quechua (pendiente, decidido posponer)
El vocabulario quechua del catálogo de Lengua Originaria **no lo ha revisado un
hablante nativo**. Ya se corrigieron invenciones (`Pocem`, `qhill`, glosas
cambiadas). Quedan sin tocar a propósito: `ñawichi (gato - adaptación)` en 1° T2,
y en 2° T1 la glosa rota `waqaychay (cuchiy)` más la inconsistencia
`q'illay (sucio)` vs `qhilli (sucio)` de 1° T2.

- **Consistencia con la RM 0001/2026** (análisis 2026-07-05; la app está fuertemente alineada —
  ponderación, estructura del PDC, sin PSP, adaptaciones ✓). Quedan por aplicar:
  1) *Celular en aula (Art. 45)*: reformular a "computadora" 2 momentos de Práctica en
     `seeds/iteracion-2au-…tecnica-5grado.sql` y `2av-…6grado.sql` + UPDATE en prod.
  2) *Inicial 22 vs 25 h/sem (Art. 7.a)*: la RM fija 5 hp/día; verificar la fuente del "22
     urbana" de `cargaHoraria.js` antes de tocar.
  3) *Autocompletar fechas del trimestre (Art. 4)*: T1 02/02–08/05 · T2 11/05–31/08 · T3
     01/09–02/12 (editables) en NuevoPDC paso 1.
  4) *Nota de procesos del Art. 51* en el Word (lógico-matemático, lectura/escritura,
     científico, creatividad). 5) *Nombres oficiales de nivel* en el encabezado del docx.
  Fuente: `New project\edubolsep-bolivia-docs\pdf_to_markdown_files\resolucion ministerial-0001-educacion-regular 2026.md`.
- **Probar el referido end-to-end** (registro con ?ref= de otra cuenta → primer PDC → +1 crédito
  al padrino) y **poblar la Biblioteca** con los primeros formatos (/admin → Biblioteca).
- **Audio del video tutorial**: generar en ElevenLabs con `docs/MARKETING-VIDEO-TUTORIAL.md`
  (prompt + guía de sincronización) y montar en CapCut.
- Revisar los **borradores legales** (Términos/Privacidad **v1.2**, ya en modelo de créditos) con
  criterio de abogado; definir plazo de verificación de pagos si se quiere.
- **Facturación / tributario** del cobro (NIT, factura SIAT) — decisión de negocio + tributarista.
- **Texto de instrucciones del QR** en /admin → Pagos → Configuración: aún dice "Bs. 25 por cada mes
  de plan Pro" → cambiarlo a "Bs. 25 por paquete de 20 créditos" (es un campo de texto del panel).
- **Marketing:** publicar los videos — `PDCFast-promo.mp4` (animado 25 s) y `PDCFast-tutorial.mp4`
  (demo REAL 1:47, 9:16: de Google al Word descargado; se regenera con
  `node scripts/grabar-tutorial.mjs <carpeta>` — crea una cuenta demo con los créditos de
  bienvenida y hay que BORRARLA después: `DELETE FROM auth.users WHERE email LIKE
  'tutorial-demo-%'`). Siguientes piezas: versión 15 s para anuncios, testimonio docente.
- **Actividades evaluativas:** afinar plantillas por nivel (Inicial vs Secundaria) tras feedback;
  opción futura "mejorar con IA cacheada". Sweep de emojis→SVG en componentes secundarios
  (SemanaCard, AdaptacionesCurriculares, EditorSecuenciaPersonal, Admin).
- **Materiales por TEMA** (opción C): enganchar materiales a cada contenido (hoy son por área).
- **Secuencias reales de Inicial** (opción A): generar `cat_secuencias_didacticas` de Inicial.
- **Ampliación del catálogo (vía A, en curso):** subir de 3-4 a ~6 temas oficiales por
  contexto. Piloto HECHO: Matemática 1° Sec (`seeds/ampliacion-secundaria-matematica-1grado.sql`,
  patrón idempotente re-ejecutable; ⚠️ `semana_sugerida` = posición 1-4 en el PDC, CHECK).
  Fuente: PDFs de `sep-bolivia-docs/01-prioridad-b/` extraídos con pdf-parse. Cola: Mat 2°-6°,
  ComLen Sec, Primaria core (ver memoria project-ampliacion-catalogo).
- **Objetivo holístico por contexto: ✅ COMPLETO para todo el catálogo** (2026-07-06). 393
  contextos aplicados y verificados en Supabase: Inicial 24 (4 campos) + Primaria 162 (9 áreas)
  + Secundaria 207 (11 áreas core y complementarias; Técnica solo 1°-3° porque el catálogo
  llega hasta ahí). Seeds: `holisticos-primaria-core.sql`, `holisticos-secundaria-core.sql`,
  `holisticos-inicial.sql`, `holisticos-primaria-complementarias.sql`,
  `holisticos-secundaria-complementarias.sql`. Solo falta Lengua Originaria (sin seeds de
  catálogo). Todos validados con `src/lib/objetivoHolistico.js`.
- **Código de IA muerto** (`useStream`/`StreamBox`/`lib/claude.js`/Edge Function `generar-pdc`):
  decidir borrarlo o reactivarlo (candidato: actividades con IA cacheada).
- **Nivel 2 de estandarización:** ampliar tests/CI; lazy de EvaluacionModal/VistaPreviaPDC.

---
*Mantén este documento al día cuando cambien el despliegue, los contactos, el modelo de acceso o la
configuración. Es el mapa para retomar sin fricción.*
