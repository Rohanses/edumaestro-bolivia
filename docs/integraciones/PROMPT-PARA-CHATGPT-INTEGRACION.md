# Cómo pedirle a ChatGPT el código listo para integrar en pdcfaster

Tu programa ya está hecho en ChatGPT. Para que yo (Claude) lo integre como una
pestaña dentro de pdcfaster **sin fricción**, necesito que ChatGPT te lo
re-entregue en un formato concreto que encaje con la plataforma.

**Qué hacer:** copia el bloque de abajo, pégalo en la conversación de ChatGPT
donde tienes tu programa, y mándalo. ChatGPT te devolverá el código adaptado.
Luego me pasas ESO (pegándolo en el chat o guardándolo en un archivo).

Repite el proceso por cada programa.

---

## 📋 PROMPT — pégalo tal cual en ChatGPT

````
Necesito que adaptes el programa que hicimos en esta conversación para
integrarlo dentro de una aplicación web existente. La app destino usa este
stack EXACTO:

- React 19 (componentes funcionales con hooks, sintaxis JSX moderna)
- Vite como bundler
- Tailwind CSS v4 para TODOS los estilos (clases utilitarias, NADA de CSS aparte
  ni styled-components ni archivos .css)
- react-router-dom v7 para las rutas

Quiero que reescribas TODO el programa como UN SOLO componente de página React,
autocontenido, siguiendo estas reglas al pie de la letra:

REGLAS DE SALIDA
1. Entrégame el componente como un único archivo .jsx con `export default`.
   Nombre sugerido del componente en PascalCase (ej. CalculadoraNotas).
2. Todos los estilos deben ser clases de Tailwind CSS v4 dentro del JSX. No
   generes archivos .css, no uses style-jsx, no uses librerías de UI externas.
3. Minimiza dependencias externas. Si NO puedes evitar una librería (ej. una de
   gráficas), decláralo claramente al final en una lista "DEPENDENCIAS NPM" con
   el nombre y versión exacta del paquete. Prefiere siempre solución sin
   dependencias si es razonable.
4. Todo el estado con useState/useEffect/useMemo de React. Nada de manipular el
   DOM con document.getElementById ni innerHTML. Todo declarativo en React.
5. Si el programa guarda datos en localStorage, mantenlo, pero deja MUY marcado
   con un comentario `// [PERSISTENCIA]` cada punto donde lee o escribe datos,
   para poder cambiarlo luego a una base de datos por usuario.
6. Textos de interfaz en español.
7. Código limpio, comentado en español donde ayude, sin console.log de sobra.
8. El componente NO debe traer su propia barra de navegación, header, logo ni
   footer: solo el contenido de la herramienta. La app destino ya pone el marco.
9. Usa colores neutros de Tailwind (slate/gray) y una sola clase de acento con
   `text-blue-600` / `bg-blue-600` donde haga falta resaltar. Yo reemplazaré
   esos acentos por la marca después.
10. Si el programa depende de datos (listas, tablas, constantes), inclúyelos
    dentro del mismo archivo como constantes al inicio.

ADEMÁS del código, respóndeme al final estas 7 preguntas en una sección
"FICHA PARA INTEGRACIÓN":
1. Nombre corto para la pestaña del menú.
2. Qué hace el programa en 1-2 frases.
3. ¿Guarda datos? (no / localStorage / debería guardar por usuario).
4. Lista de DEPENDENCIAS NPM externas que quedaron (nombre + versión), o
   "ninguna".
5. ¿Necesita alguna clave/API externa para funcionar? ¿Cuál?
6. ¿Hay algún límite o cosa que no se pudo resolver? (para saber qué revisar).
7. Un icono sugerido (descríbelo o dame el path SVG de un ícono estilo Heroicons
   outline de 24x24, ya que la app usa ese estilo).

Dame primero el archivo .jsx completo, y después la FICHA. No omitas ninguna
parte del código por longitud: si es largo, entrégalo completo igual.
````

---

## ✅ Qué hacer con lo que te devuelva ChatGPT

Tienes dos formas, la que prefieras:

**Opción A (la más simple):** copia TODO lo que te dé ChatGPT (el código `.jsx`
completo + la FICHA) y pégalo aquí en el chat conmigo. Aunque sea largo, pégalo
entero.

**Opción B:** guarda el código en un archivo. Por ejemplo:
```
C:\Users\king-\Desktop\programas-para-integrar\programa-1.jsx
```
y guarda la FICHA en otro archivo o pégamela en el chat. Luego dime la ruta.

Repite con el segundo programa (`programa-2.jsx`).

---

## Notas

- Si ChatGPT dice que usó **una librería externa** (ej. una de gráficas), no hay
  problema: yo la instalo en la plataforma. Solo necesito el nombre exacto, que
  ya te lo pide la ficha.
- Si el programa **debe guardar datos por usuario** (que cada docente vea lo
  suyo), yo lo conecto a la base de datos de pdcfaster (Supabase) durante la
  integración. Por eso el prompt pide marcar con `// [PERSISTENCIA]` esos puntos.
- Si algo del código no calza perfecto, **no te preocupes**: yo lo ajusto al
  integrarlo. Este prompt solo busca que llegue lo más cerca posible del formato
  final para ahorrarnos trabajo.
- Puedes mandarme **uno primero**, lo integramos y lo vemos en producción, y
  luego el segundo.
