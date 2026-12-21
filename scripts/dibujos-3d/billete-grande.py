# Dueño, 21-12-2026: «agrandar el Bs 10». Antes de renderizar en 3D (bill.html),
# tapa el centro del billete de la tiendita (bNN.webp, 260×106) con una placa
# blanca y el valor bien grande. Salida: tex/bNN.png, que lee bill.html.
from PIL import Image, ImageDraw, ImageFont

F = '/usr/share/fonts/truetype/dejavu/DejaVuSans-Bold.ttf'
NOM = {10: 'DIEZ', 20: 'VEINTE', 50: 'CINCUENTA', 100: 'CIEN', 200: 'DOSCIENTOS'}
for b in NOM:
    im = Image.open(f'b{b}.webp').convert('RGB').resize((1040, 424), Image.LANCZOS)
    px = [p for p in im.crop((420, 160, 720, 250)).getdata() if sum(p) < 450]
    ink = tuple(sorted(px, key=sum)[len(px) // 3]) if px else (40, 90, 170)
    d = ImageDraw.Draw(im)
    d.rounded_rectangle((345, 52, 770, 322), radius=28, fill=(255, 255, 255), outline=ink, width=5)
    t, size = f'Bs {b}', 200
    while d.textlength(t, font=ImageFont.truetype(F, size)) > 400:
        size -= 4
    d.text((557, 175), t, font=ImageFont.truetype(F, size), fill=ink, anchor='mm')
    d.text((557, 290), f'{NOM[b]} BOLIVIANOS', font=ImageFont.truetype(F, 30), fill=(40, 40, 60), anchor='mm')
    im.save(f'tex/b{b}.png')
