# EduMaestro Bolivia 🇧🇴

PWA para docentes bolivianos que genera **Planes de Desarrollo Curricular (PDC)** oficiales del
Sistema Educativo Plurinacional (SEP), alineados a la **RM N°0001/2026**, con IA en tiempo real
(Claude, streaming SSE) y exportación al formato Word oficial.

## Stack

| Capa | Tecnología |
|---|---|
| Frontend | React 19 · Vite 6 · Tailwind CSS v4 · React Router v7 |
| Backend | Supabase (PostgreSQL + Auth + Edge Functions) |
| IA | Claude API · `claude-sonnet-4-6` · streaming SSE |
| Documentos | `docx` v9 (generación del .docx en el navegador) |
| PWA | vite-plugin-pwa + Workbox (offline-first) |
| Deploy | Vercel (frontend) · Supabase (backend) |

## Puesta en marcha

### 1. Supabase

1. Crea un proyecto en [supabase.com](https://supabase.com).
2. Abre **SQL Editor** y ejecuta el contenido de [`supabase/schema.sql`](supabase/schema.sql)
   (tablas `users` y `pdcs`, RLS y trigger de perfil automático).
3. En **Settings → API** copia la URL del proyecto y la clave `anon`.

### 2. Variables de entorno (frontend)

Edita `.env.local`:

```env
VITE_SUPABASE_URL=https://TU-PROYECTO.supabase.co
VITE_SUPABASE_ANON_KEY=eyJ...
```

### 3. Edge Function (backend)

Requiere la [CLI de Supabase](https://supabase.com/docs/guides/cli):

```sh
supabase login
supabase link --project-ref TU-PROYECTO

# Secretos del backend — NUNCA van al frontend
supabase secrets set CLAUDE_API_KEY=sk-ant-xxxx
# SUPABASE_URL y SUPABASE_SERVICE_ROLE_KEY se inyectan automáticamente en las Edge Functions

# Desplegar (la función valida el JWT manualmente, por eso --no-verify-jwt
# para que el preflight OPTIONS de CORS no sea rechazado)
supabase functions deploy generar-pdc --no-verify-jwt
```

### 4. Frontend en local

```sh
npm install
npm run dev
```

### 5. Deploy en Vercel

```sh
npm i -g vercel
vercel
```

Configura en el dashboard de Vercel las variables `VITE_SUPABASE_URL` y
`VITE_SUPABASE_ANON_KEY`. El `vercel.json` ya incluye el rewrite SPA.

## Plan freemium

| Plan | Precio | Incluye |
|---|---|---|
| Free | Bs. 0/mes | 3 PDCs/mes · historial 30 días |
| Pro | Bs. 25/mes | PDCs ilimitados · historial completo · todos los niveles |
| Institucional | Bs. 150/mes | Toda la UE · panel del director · multiusuario |

El límite se controla **en la Edge Function** (status 429 → `{ error: "limite_free" }`); el
frontend abre automáticamente el modal de upgrade. El administrador activa planes manualmente
desde el Dashboard de Supabase (tabla `users`, campo `plan`).

## Flujo principal

registro → login → formulario Nuevo PDC (3 pasos) → generación con Claude en streaming →
descarga del `.docx` con formato oficial SEP → guardado en historial.
