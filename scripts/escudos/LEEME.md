# Escudo de Bolivia incluido

`public/escudos/bolivia.png` es el escudo que llevan TODAS las cuentas en el membrete y en la
marca de agua cuando el maestro no subió uno propio (pedido del usuario, 08-11-2026).

- Fuente: `bolivia-fuente.svg`, el «Coat of arms of Bolivia.svg» de Wikimedia Commons
  (dominio público), copiado del repositorio dbabbitt/StatsByCountry porque el contenedor no
  llega a upload.wikimedia.org. Se le agregó el `viewBox` para poder escalarlo.
- Se publica cuadrado (420 × 420, fondo transparente): el membrete y el PDF lo dibujan con
  ancho = alto, igual que los escudos que suben los maestros.
- La marca de agua NO es otro archivo: `src/lib/marcaDeAgua.js` la arma en el navegador
  (gris, ~8,5 % de opacidad) con el escudo del colegio o, si no hay, con éste.
