# Arma la ilustración de la tarjeta de cada pack nuevo (public/packs/<id>.jpg, 900×600):
# los dibujos pintados de img/color sobre el degradado del pack, como en la app.
import json, os, re, sys
import numpy as np
from PIL import Image
from scipy import ndimage

D = os.path.dirname(os.path.abspath(__file__))
R = os.path.abspath(D + '/../..')
DIBUJOS = {
    'estaciones': ['bloques', 'nina-explica', 'lapiz'], 'roles': ['libros', 'nina-mano', 'lupa'], 'escribo': ['nino-escribe', 'lapiz'],
    'conversando': ['gallina', 'choclo'], 'hacemos': ['maestra-pizarra', 'nino-escribe'], 'poe': ['vela', 'vaso', 'brote'],
    'profe': ['nina-explica', 'estrella'], 'sale': ['estrella', 'nino-pulgar'], 'detectives': ['lupa', 'hormiga', 'hoja'],
    'cuento': ['cuaderno', 'zorro', 'llama'], 'tejo': ['rayuela', 'nino-salta'], 'mejora': ['cuaderno', 'lapiz', 'estrella'],
}

def recortado(nombre):
    """El dibujo sin el fondo blanco de afuera (lo blanco de adentro queda)."""
    im = Image.open(f'{D}/img/color/{nombre}.jpg').convert('RGB')
    g = np.array(im.convert('L'))
    lab, _ = ndimage.label(g > 235)
    fuera = np.isin(lab, np.unique(np.concatenate([lab[0], lab[-1], lab[:, 0], lab[:, -1]])))
    a = np.where(fuera, 0, 255).astype('uint8')
    rgba = np.dstack([np.array(im), a])
    return Image.fromarray(rgba, 'RGBA')

def portada(pid, tono):
    c1, c2 = [tuple(int(h[i:i + 2], 16) for i in (0, 2, 4)) for h in re.findall(r'#([0-9a-fA-F]{6})', tono)]
    W, H = 900, 600
    t = np.linspace(0, 1, W + H)
    grad = np.array([[np.array(c1) * (1 - t[x + y]) + np.array(c2) * t[x + y] for x in range(0, W, 30)] for y in range(0, H, 30)])
    fondo = Image.fromarray(grad.astype('uint8')).resize((W, H), Image.BILINEAR).convert('RGBA')
    ds = DIBUJOS[pid]
    tam = [430, 300, 260][:len(ds)] if len(ds) == 3 else [440, 340]
    xs = [70, 500, 640][:len(ds)] if len(ds) == 3 else [90, 470]
    ys = [100, 230, 40][:len(ds)] if len(ds) == 3 else [90, 200]
    for n, s, x, y in zip(ds, tam, xs, ys):
        fondo.alpha_composite(recortado(n).resize((s, s), Image.LANCZOS), (x, min(y, H - s - 10)))
    fondo.convert('RGB').save(f'{R}/public/packs/{pid}.jpg', quality=84)

if __name__ == '__main__':
    G = json.load(open(D + '/guias.json'))
    for pid in DIBUJOS:
        if len(sys.argv) < 2 or pid in sys.argv[1:]:
            portada(pid, G[pid]['pack']['tono'])
    print('Listo: public/packs/<id>.jpg')
