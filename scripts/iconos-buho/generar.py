"""Íconos de la app al estilo «Conversación con el búho» (30-12-2026).

PDCFaster: el búho sobre lavanda (el fondo de la app) con el rayo tricolor de
arcilla, que es la marca de siempre. CHISPA: el búho sobre la noche de CHISPA
con sus letras de globo (dueño, 17-12-2026: «con las letras que ya tenemos»).

Entradas: public/buho.webp, scripts/iconos-buho/rayo.png (render de rayo.html,
ver LEEME.md) y las letras de scripts/iconos-buho/letras-chispa.png.
Uso, desde la raíz: python3 scripts/iconos-buho/generar.py
"""
import math
from PIL import Image, ImageFilter
import numpy as np

BUHO = Image.open('public/buho.webp').convert('RGBA')
RAYO = Image.open('scripts/iconos-buho/rayo.png').convert('RGBA')
RAYO = RAYO.crop(RAYO.getbbox())
LETRAS = Image.open('scripts/iconos-buho/letras-chispa.png').convert('RGBA')


def fondo(S, c1, c2, centro_y=0.38, alcance=0.85, curva=1.0):
    y, x = np.mgrid[0:S, 0:S]
    t = np.clip(np.hypot(x - S * 0.5, y - S * centro_y) / (S * alcance), 0, 1) ** curva
    c1, c2 = np.array(c1, float), np.array(c2, float)
    rgb = c1 + (c2 - c1) * t[..., None]
    return Image.fromarray(np.dstack([rgb, np.full((S, S), 255)]).astype(np.uint8), 'RGBA')


def sombra(img, radio, fuerza):
    a = img.split()[3].point(lambda v: int(v * fuerza))
    s = Image.new('RGBA', img.size, (40, 20, 90, 0))
    s.putalpha(a)
    return s.filter(ImageFilter.GaussianBlur(radio))


def a_lo_alto(img, alto):
    return img.resize((max(1, round(img.width * alto / img.height)), alto), Image.LANCZOS)


def buho_sin_piso():
    """El búho trae una elipse clara bajo las patas: sobre la noche de CHISPA se ve como un parche."""
    b = np.array(BUHO.crop(BUHO.getbbox())).astype(float)
    H = b.shape[0]
    mx, mn = b[..., :3].max(2), b[..., :3].min(2)
    sat = (mx - mn) / np.maximum(mx, 1)
    filas = np.arange(H)[:, None] * np.ones((1, b.shape[1]))
    b[..., 3] = np.where((filas > H * 0.80) & (sat < 0.12) & (mx > 140), 0, b[..., 3])
    img = Image.fromarray(b.astype(np.uint8), 'RGBA')
    img.putalpha(img.split()[3].filter(ImageFilter.MinFilter(3)).filter(ImageFilter.GaussianBlur(0.6)))
    return img.crop(img.getbbox())


def pdcfaster(S, escala=1.0):
    """`escala` < 1 deja todo dentro de la zona segura de los íconos «maskable»."""
    im = fondo(S, (247, 243, 255), (205, 192, 247))
    b = a_lo_alto(BUHO.crop(BUHO.getbbox()), round(S * 0.62 * escala))
    x = (S - b.width) // 2 - round(S * 0.04 * escala)
    y = round(S * 0.52 - b.height / 2)
    im.alpha_composite(sombra(b, S * 0.02, 0.30), (x, y + round(S * 0.02)))
    im.alpha_composite(b, (x, y))
    r = a_lo_alto(RAYO, round(S * 0.36 * escala))
    cx = 0.5 + 0.22 * escala
    cy = 0.5 + 0.19 * escala
    x, y = round(S * cx - r.width / 2), round(S * cy - r.height / 2)
    im.alpha_composite(sombra(r, S * 0.015, 0.45), (x + round(S * 0.01), y + round(S * 0.02)))
    im.alpha_composite(r, (x, y))
    return im


def chispa(S, escala=1.0):
    im = fondo(S, (58, 34, 128), (12, 10, 24), centro_y=0.42, alcance=0.62, curva=0.8)
    b = a_lo_alto(buho_sin_piso(), round(S * 0.50 * escala))
    top = round(S * (0.5 - 0.40 * escala))
    im.alpha_composite(b, ((S - b.width) // 2, top))
    lw = round(S * 0.66 * escala)
    l = LETRAS.resize((lw, round(LETRAS.height * lw / LETRAS.width)), Image.LANCZOS)
    im.alpha_composite(l, ((S - lw) // 2, top + b.height - round(S * 0.02 * escala)))
    return im


def guardar(img, ruta, S):
    # 256 colores: el de 512 pasa de ~145 KB a ~50 KB y van en el precaché de cada maestro.
    chico = img.resize((S, S), Image.LANCZOS).convert('RGB')
    chico.quantize(256, method=Image.Quantize.MEDIANCUT, dither=Image.Dither.FLOYDSTEINBERG).save(ruta, optimize=True)
    print('✓', ruta)


if __name__ == '__main__':
    p, pm = pdcfaster(1024), pdcfaster(1024, 0.8)
    guardar(p, 'public/icons/pwa-512x512.png', 512)
    guardar(p, 'public/icons/pwa-192x192.png', 192)
    guardar(pm, 'public/icons/pwa-maskable-512x512.png', 512)
    guardar(p, 'public/icons/apple-touch-icon.png', 180)
    guardar(p, 'public/icons/favicon-48.png', 48)
    # El logo de la app: la misma cara que el ícono, con las esquinas que pone el CSS.
    p.resize((192, 192), Image.LANCZOS).save('public/icons/logo-buho.webp', quality=90)
    print('✓ public/icons/logo-buho.webp')
    # El rayo solo, para cuando la app trabaja (gira en lugar del disco de carga).
    a_lo_alto(RAYO, 192).save('public/icons/rayo-arcilla.webp', quality=90)
    print('✓ public/icons/rayo-arcilla.webp')

    c, cm = chispa(1024), chispa(1024, 0.8)
    guardar(c, 'public/marca-chispa/app-512.png', 512)
    guardar(c, 'public/marca-chispa/app-192.png', 192)
    guardar(c, 'public/marca-chispa/app-gamer-192.png', 192)
    guardar(c, 'public/marca-chispa/app-apple-180.png', 180)
    guardar(cm, 'public/marca-chispa/app-maskable-512.png', 512)
    guardar(cm, 'public/marca-chispa/app-maskable-192.png', 192)
