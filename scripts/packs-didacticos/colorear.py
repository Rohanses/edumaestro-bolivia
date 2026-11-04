# Pinta los dibujos de línea (img/linea) para la versión a colores de los packs (img/color).
# Rellena cada zona cerrada con colores planos, como lo haría un niño con lápices: el trazo
# negro queda igual, así la hoja a colores y la de colorear muestran el mismo dibujo.
# Necesita numpy y scipy:  pip install numpy scipy
import os, sys, zlib
import numpy as np
from PIL import Image
from scipy import ndimage

D = os.path.dirname(os.path.abspath(__file__))
SRC, DST = D + '/img/linea/', D + '/img/color/'
# Colores del aguayo, suavizados para que el texto encima se siga leyendo.
AGUAYO = ['f48fb1', 'f7a35c', 'f9d66b', '8fd19e', '8fb8e8', 'c7a6e0']
PIEL = 'f2c29b'
PELO = '6b5446'
CARAS = {'feliz', 'triste', 'tranquilo', 'bajito'}
COLOR = {
    'naranja': ['f5a04a', '8fc46a'], 'choclo': ['f4cf4a', '8fc46a'], 'tomate': ['e8553e', '7cc46a'], 'papa': ['c9a173'],
    'platano': ['f6d65a'], 'pera': ['b9d86a', 'a0785a'], 'huevo': ['f7e7c4'], 'queso': ['f6d36b', 'f9e7a0'], 'pan': ['d9a35f', 'e9c08a'],
    'llama': ['e2c29b', 'f48fb1', 'f7a35c', '8fb8e8'], 'llama-cara': ['e2c29b', 'f48fb1'], 'dinero': ['8fd19e', 'f9d66b'],
    'sol': ['f9c74f', 'f7a35c'], 'luna': ['f9e79f'], 'arbol': ['7cc46a', 'a0785a', '9bd47f'], 'pino': ['5cab6a', 'a0785a'],
    'flor': ['f48fb1', 'f9d66b', '8fc46a'], 'hoja': ['8fc46a', 'a6d68a'], 'rama': ['a0785a', '8fc46a'], 'brote': ['8fc46a', 'c98b5e', 'a6d68a'],
    'pez': ['6fb7e8', 'f7a35c'], 'rana': ['8fd16a', 'c6e9a0'], 'zorro': ['e8894a', 'f7e7c4'], 'condor': ['6c6c7a', 'f2f2f2', 'f7a35c'],
    'gallina': ['f7e7c4', 'e8553e', 'f9d66b'], 'gato': ['f7b27a', 'f7e7c4'], 'perro': ['c9a173', 'e9d3b5'], 'pato': ['f9d66b', 'f7a35c'],
    'raton': ['b9b9c8', 'f4b6cd'], 'oso': ['6b5446', 'e9d3b5'], 'mono': ['a0785a', 'e9c08a'], 'conejo': ['eeeae4', 'f4b6cd'],
    'leon': ['f2b84b', 'd98b3a'], 'elefante': ['b9b9c8'], 'mariposa': ['f48fb1', '8fb8e8', 'f9d66b'], 'caracol': ['e9c46a', 'c9a173'],
    'hormiga': ['c0573a'], 'picaflor': ['5cbf8a', 'f48fb1', '8fb8e8'], 'piedra': ['b9b9b9'], 'hielo': ['bfe3f5', 'e3f3fb'],
    'vaso': ['d9eef8', '8fc8ec'], 'vela': ['f6f0d8', 'f9c74f', 'b9b9c8'], 'iman': ['e8553e', 'b9b9c8'], 'estrella': ['f9d66b'],
    'lupa': ['d9eef8', 'a0785a'], 'balanza': ['f2c94c', 'b9b9c8'], 'bolsa-mercado': ['f48fb1', 'f7a35c', '8fb8e8'],
    'puesto-feria': ['e8553e', 'f7e7c4', 'f9d66b', '8fc46a', 'f7a35c'], 'semaforo': None, 'luz': ['f9e79f', 'b9b9c8'],
    'campana': ['f2c94c'], 'taza': ['8fb8e8'], 'pelota': ['f48fb1', '8fb8e8', 'f9d66b'], 'zapato': ['c0573a', 'f7e7c4'],
    'casa': ['f7a35c', 'e8553e', 'f9e7a0', '8fb8e8'], 'casa-cerro': ['8fc46a', 'f7a35c', 'e8553e', '8fb8e8'], 'libro': ['8fb8e8', 'f7e7c4'],
    'libros': ['e8553e', '8fb8e8', '8fd19e', 'f9d66b'], 'cuaderno': ['f7e7c4', '8fb8e8'], 'lapiz': ['f9d66b', 'f48fb1'], 'rayuela': ['f9d66b', '8fb8e8', 'f48fb1', '8fd19e'],
}

def hexa(c):
    return tuple(int(c[i:i + 2], 16) for i in (0, 2, 4))

def pintar(nombre):
    g = np.array(Image.open(SRC + nombre + '.jpg').convert('L'))
    blanco = g > 170
    lab, n = ndimage.label(blanco)
    borde = set(np.unique(np.concatenate([lab[0], lab[-1], lab[:, 0], lab[:, -1]])))
    area = ndimage.sum(np.ones_like(g), lab, range(n + 1))
    zonas = sorted([i for i in range(1, n + 1) if i not in borde and area[i] > 40], key=lambda i: -area[i])
    paleta = COLOR.get(nombre)
    if nombre == 'semaforo':
        # Cuerpo gris y las tres luces de arriba abajo: rojo, amarillo, verde.
        cy = ndimage.center_of_mass(np.ones_like(g), lab, zonas[:4])
        luces = sorted(zip(zonas[1:4], [c[0] for c in cy[1:4]]), key=lambda t: t[1])
        asign = {zonas[0]: '7d7d8a'} | {z: c for (z, _), c in zip(luces, ['e8553e', 'f9d66b', '5cbf8a'])}
        paleta = ['9a9aa6']
    else:
        asign = {}
        if paleta is None:  # personas y escenas: ropa de colores del aguayo, cara en tono piel
            k = zlib.crc32(nombre.encode()) % len(AGUAYO)
            paleta = AGUAYO[k:] + AGUAYO[:k]
            tinta = np.argwhere(g < 128)
            arriba, abajo = tinta[:, 0].min(), tinta[:, 0].max()
            for z, sl in zip(range(1, n + 1), ndimage.find_objects(lab)):
                if z not in zonas or sl is None:
                    continue
                h, w = sl[0].stop - sl[0].start, sl[1].stop - sl[1].start
                ry = ((sl[0].start + sl[0].stop) / 2 - arriba) / max(1, abajo - arriba)
                if nombre in CARAS:  # solo la cara: el pelo arriba, lo demás piel
                    asign[z] = PELO if ry < .3 else PIEL
                else:
                    # Una cara es la zona que encierra los ojos y la boca: dos o más manchas de tinta chicas.
                    m = lab[sl] == z
                    dentro = ndimage.binary_fill_holes(m) & ~m
                    manchas, k = ndimage.label(dentro)
                    if k >= 2 and area[z] > 250:
                        tam = ndimage.sum(np.ones_like(manchas), manchas, range(1, k + 1))
                        if (tam < area[z] * .06).sum() >= 2:
                            asign[z] = PIEL
    col = np.full(g.shape + (3,), 255.0)
    for k, z in enumerate(zonas):
        col[lab == z] = hexa(asign.get(z) or paleta[k % len(paleta)])
    # Los grises del borde del trazo toman el color de la zona vecina, para no dejar halo blanco.
    pintado = col.min(-1) < 255
    vecino = ndimage.grey_dilation(pintado, size=3) & ~pintado & (g > 100)
    if vecino.any():
        idx = ndimage.distance_transform_edt(~pintado, return_distances=False, return_indices=True)
        col[vecino] = col[idx[0][vecino], idx[1][vecino]]
    a = (g.astype(float) / 255.0)[..., None]
    sale = np.where((blanco | vecino)[..., None], col * np.clip((a - .35) / .65, 0, 1) ** .6 + 0 * a, np.stack([g] * 3, -1))
    sale = np.where((blanco | vecino)[..., None], np.maximum(sale, 0), sale)
    Image.fromarray(sale.clip(0, 255).astype('uint8')).save(DST + nombre + '.jpg', quality=90)

if __name__ == '__main__':
    os.makedirs(DST, exist_ok=True)
    for f in sorted(os.listdir(SRC)):
        if f.endswith('.jpg') and (len(sys.argv) < 2 or f[:-4] in sys.argv[1:]):
            pintar(f[:-4])
    print('Listo:', DST)
