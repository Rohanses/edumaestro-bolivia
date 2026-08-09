# Instructivo — Cómo entregar un programa para integrarlo como pestaña en pdcfaster

Sigue estos pasos por **cada** programa que quieras añadir. Cuando termines,
solo dime *"listo, están en tal carpeta"* y yo hago la integración.

La plataforma es **React 19 + Vite + react-router-dom + Supabase + Tailwind 4**.
Una "pestaña" = una página + una ruta + un ítem en el menú. Yo me encargo de
enganchar esas 3 piezas; tú solo tienes que dejarme el código y la ficha.

---

## Paso 1 — Deja el código en una carpeta

Crea **una carpeta por programa** en un lugar accesible. Lo más cómodo:

```
C:\Users\king-\Desktop\programas-para-integrar\
├── programa-1\        <- todo el código del primer programa aquí dentro
└── programa-2\        <- todo el código del segundo aquí dentro
```

Reglas:

- Mete **TODOS** los archivos que hacen funcionar el programa: `.html`, `.js`,
  `.jsx`, `.css`, imágenes, datos, etc. Aunque sea un solo `index.html`, ponlo.
- Si el programa vino en un `.zip`, **descomprímelo** (deja los archivos
  sueltos, no el zip). Si no puedes, déjame el `.zip` y dime la ruta; yo lo abro.
- **NO** incluyas la carpeta `node_modules` (pesa mucho y no la necesito).
- Si tienes un `package.json`, déjalo (me dice qué librerías usa).

> No hace falta que lo subas a ningún lado ni me lo pegues en el chat. Yo leo
> tu disco directo: con que me des la ruta, lo leo entero.

---

## Paso 2 — Llena la ficha de cada programa

Copia esta ficha, pégala en un archivo `FICHA.md` **dentro de la carpeta del
programa** (o simplemente respóndeme en el chat con estos datos). Entre más
completa, mejor queda la integración.

```markdown
## Ficha del programa

1. NOMBRE que quieres que aparezca en la pestaña:
   (ej. "Calculadora de notas", "Generador de exámenes"...)

2. ¿EN QUÉ ESTÁ HECHO? (marca lo que aplique)
   [ ] HTML + JavaScript + CSS sueltos (sin framework)
   [ ] React
   [ ] Vue / Angular / Svelte / otro framework:  __________
   [ ] Python / backend:  __________
   [ ] No estoy seguro (lo hizo otra herramienta / IA)

3. ¿QUÉ HACE en una o dos frases?
   (para elegir bien el icono y dónde ubicarlo)

4. ¿GUARDA DATOS?
   [ ] No guarda nada (todo se calcula al momento)
   [ ] Guarda en el navegador (localStorage)
   [ ] Tiene su propia base de datos:  __________
   [ ] Debería guardar por usuario (que cada docente vea lo suyo)

5. ¿QUIÉN DEBE VER esta pestaña?
   [ ] Todos los usuarios con sesión
   [ ] Solo cuentas activadas
   [ ] Solo el admin (tú)
   [ ] Público, incluso sin iniciar sesión

6. ¿CONSUME CRÉDITOS al usarse, como los PDC?
   [ ] No, es gratis usarla
   [ ] Sí, cuesta ___ crédito(s) por uso
   [ ] No sé / lo decidimos después

7. ¿CÓMO SE ABRE hoy el programa? (para poder probarlo)
   (ej. "abro index.html en el navegador", "corro npm run dev", etc.)

8. NOTAS o pedidos especiales (opcional):
```

---

## Paso 3 — Avísame

Cuando tengas las carpetas y las fichas listas, escríbeme algo como:

> "Listo, los dos programas están en `C:\Users\king-\Desktop\programas-para-integrar`"

Y yo:

1. Leo el código de cada uno y lo pruebo.
2. Te confirmo el **camino de integración** de cada programa:
   - **Nativo** (recomendado): lo reescribo como página React → hereda tu
     diseño (tema claro/oscuro, glassmorphism, la marca), tu login y, si toca,
     Supabase. Se siente parte de la misma app.
   - **Embebido en iframe**: más rápido pero se ve "pegado" y no comparte
     estilo ni sesión. Solo si portarlo fuera muy costoso.
3. Hago la integración, la pruebo en local, y la desplegamos a pdcfaster.com.

---

## Preguntas frecuentes

**¿Y si mi programa es feo o está a medias?**
No importa. Yo puedo ajustar el diseño para que combine con la plataforma. Con
que la lógica funcione, alcanza.

**¿Se puede romper lo que ya existe?**
No. Cada pestaña nueva es código aislado (su propia página y ruta). No toca los
PDC, ni los créditos, ni el login existentes.

**¿Tengo que entender el código de mis programas?**
No. Solo necesito los archivos y la ficha. Del resto me encargo yo.

**¿Puedo mandarte solo uno primero?**
Sí. Podemos integrar uno, verlo funcionando en producción, y luego el segundo.
