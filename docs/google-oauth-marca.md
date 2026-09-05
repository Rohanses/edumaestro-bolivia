# «Ir a rxoytgfxibpdzdxgynkb.supabase.co» — cómo se cambia por PDCFast

## Qué ve hoy el maestro

Al pulsar **Ingresar con Google**, la pantalla de Google dice:

> Inicia sesión
> **Ir a rxoytgfxibpdzdxgynkb.supabase.co**

Verificado en producción el 2026-09-05 abriendo el flujo real desde pdcfaster.com.

## Por qué

Ese texto **no sale de nuestro código**. Google muestra ahí el dominio del
`redirect_uri`, que es el del proyecto Supabase (`rxoytgfxibpdzdxgynkb`, la
organización *ROHANSES*). Cambiar `signInWithOAuth` en `src/hooks/useAuth.js` no lo
toca: el `redirectTo` sólo dice a dónde volver DESPUÉS.

La regla de Google es explícita: **sin verificación de marca sólo se ve el dominio de
la aplicación**; el nombre y el logo aparecen únicamente cuando la marca está
verificada.

## Solución elegida: verificación de marca (gratis)

Se hace una sola vez en Google Cloud Console → **APIs y servicios → Pantalla de
consentimiento de OAuth → Branding**, con el mismo proyecto donde está el cliente
OAuth que usa Supabase.

| Campo | Valor |
|---|---|
| Nombre de la aplicación | `PDCFast Bolivia` |
| Logotipo | `public/icons/pwa-512x512.png` (cuadrado, 18 KB) |
| Página principal | `https://pdcfaster.com` |
| Política de privacidad | `https://pdcfaster.com/privacidad` |
| Términos del servicio | `https://pdcfaster.com/terminos` |
| Dominios autorizados | `pdcfaster.com` **y nada más** |

Después: **Verificar branding** → **Publicar branding**. Suele resolverse en minutos;
si cae en revisión manual, 2-3 días hábiles.

### Las tres trampas

1. **`supabase.co` NO va en «Dominios autorizados».** Google pide demostrar la
   propiedad de todo lo que esté en esa lista y ese dominio no es nuestro. Si el campo
   ya lo tiene, hay que **borrar el texto antes** de pulsar la papelera de esa fila.
2. **Si Google escribe pidiendo verificar `supabase.co`**, se responde al correo que es
   un servicio de terceros usado para autenticar. Es el procedimiento normal.
3. **El nombre debe coincidir con el de la página principal.** La home dice «PDCFast
   Bolivia»; el rechazo más común es poner otro nombre en la consola.

No hace falta la verificación *completa* (la del vídeo y la auditoría): Supabase sólo
pide `email`, `profile` y `openid`, que son ámbitos no sensibles.

### Requisito ya cumplido

`pdcfaster.com` está verificado ante Google desde el SEO —
`public/google457a3b97c6df3533.html` es el archivo de Search Console—, que es
justamente lo que exige este trámite. `/privacidad` y `/terminos` son rutas públicas,
fuera del bloque protegido de `src/App.jsx`: Google puede leerlas sin sesión.

### Qué se gana y qué no

El nombre y el logo pasan a ser lo que el maestro lee. El host de Supabase **puede
seguir apareciendo en letra pequeña**: la única forma de quitarlo del todo es el
dominio personalizado.

## La otra vía: dominio personalizado (descartada por precio, hoy)

`auth.pdcfaster.com` en lugar del host de Supabase. Exige el add-on de Custom Domain
(**$10/mes por proyecto**) y éste exige **plan de pago** (Pro, **$25/mes**): unos
**$35/mes ≈ Bs 240**. La organización está en plan **free**.

Con recargas de Bs 15-50, eso es entre 5 y 16 recargas mensuales dedicadas sólo a
esto. Se retoma cuando la conversión lo pague; entonces:

```sh
supabase domains create --project-ref rxoytgfxibpdzdxgynkb --custom-hostname auth.pdcfaster.com
supabase domains reverify --project-ref rxoytgfxibpdzdxgynkb
supabase domains activate --project-ref rxoytgfxibpdzdxgynkb
```

Antes de activar hay que dejar los **dos** callbacks (el viejo de `supabase.co` y el
nuevo) en el cliente OAuth de Google, o las sesiones en curso se rompen.
