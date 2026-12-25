"""Genera la migración con las secuencias de los temas oficiales sin secuencia.

POR QUÉ. Los enunciados oficiales cargados el 18-08-2026 no traen secuencia.
Si no tienen «tema hermano» (src/lib/temaHermano.js), el PDC rellena la semana
con un momento neutro. Medido sobre el repositorio el 25-12-2026: ~953 temas de
Secundaria y ~128 de Primaria caían ahí (temas.json, sin Lengua Originaria,
que el dueño pidió no llenar).

Datos: datos/*.tsv, una línea por tema:
  ID|enfoque|título de la secuencia|Práctica|Teoría|Producción|Valoración|SER|SABER|HACER
enfoque: lud inv cre cul pro int. El sufijo «(Práctica)» etc. lo pone este script.

Cada bloque busca el tema por nivel+área+grado+trimestre+título y SÓLO inserta
si existe y no tiene ninguna secuencia: re-ejecutar no duplica, y un tema que
mientras tanto recibió secuencia no se toca. Momentos y criterios llevan el
contenido_id: así no entran al grupo de «genéricos» del área.

Uso: python3 scripts/secuencias-oficiales/generar.py
"""
import glob, json, os, sys

AQUI = os.path.dirname(os.path.abspath(__file__))
RAIZ = os.path.abspath(os.path.join(AQUI, '..', '..'))
SALIDA = os.path.join(RAIZ, 'supabase', 'migrations', '2026-12-25-secuencias-temas-oficiales.sql')
NOTA = 'Ampliación 2026-12: secuencia para enunciado oficial sin secuencia'
ENFOQUES = {'lud': 'ludica', 'inv': 'investigativa', 'cre': 'creativa', 'cul': 'cultural', 'pro': 'productiva', 'int': 'integrada'}
SUFIJO = {'P': 'Práctica', 'T': 'Teoría', 'R': 'Producción', 'V': 'Valoración'}


def q(s):
    return "'" + str(s).replace("'", "''") + "'"


def cargar():
    temas = {t['id']: t for t in json.load(open(os.path.join(AQUI, 'temas.json')))}
    filas, errores = {}, []
    for f in sorted(glob.glob(os.path.join(AQUI, 'datos', '*.tsv'))):
        for n, linea in enumerate(open(f, encoding='utf-8'), 1):
            linea = linea.strip()
            if not linea or linea.startswith('#'):
                continue
            partes = [p.strip() for p in linea.split('|')]
            if len(partes) != 10:
                errores.append(f'{os.path.basename(f)}:{n}: {len(partes)} campos')
                continue
            i, enf = partes[0], partes[1]
            if i not in temas:
                errores.append(f'{os.path.basename(f)}:{n}: id {i} desconocido')
            elif enf not in ENFOQUES:
                errores.append(f'{os.path.basename(f)}:{n}: enfoque {enf}')
            elif i in filas:
                errores.append(f'{os.path.basename(f)}:{n}: id {i} repetido')
            elif any(len(p) < 15 for p in partes[3:]):
                errores.append(f'{os.path.basename(f)}:{n}: campo demasiado corto')
            else:
                filas[i] = partes
    return temas, filas, errores


def momento(texto, tipo):
    texto = texto.rstrip()
    suf = f'({SUFIJO[tipo]})'
    return texto if texto.endswith(suf) else f'{texto} {suf}'


def bloque(t, p):
    _, enf, titulo, P, T, R, V, ser, saber, hacer = p
    niv, area = q(t['nivel']), q(t['area'])
    mom = lambda tipo, tx: (
        f"    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto, notas)\n"
        f"      VALUES ({niv},{area},{q(SUFIJO[tipo])},c,{q(momento(tx, tipo))},{q(NOTA)}) RETURNING id INTO m{tipo.lower()};\n")
    cri = lambda dim, tipo, tx, var: (
        f"    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas)\n"
        f"      VALUES ({niv},{area},{q(dim)},{q(tx)},{q(tipo)},c,{q(NOTA)}) RETURNING id INTO {var};\n")
    return (
        f"-- {t['id']} · {t['area']} {t['grado']} T{t['trimestre']} · {t['titulo'][:70]}\n"
        "DO $do$\nDECLARE c uuid; mp uuid; mt uuid; mr uuid; mv uuid; cs uuid; cb uuid; ch uuid;\nBEGIN\n"
        f"  SELECT id INTO c FROM public.cat_contenidos WHERE nivel={niv} AND area={area} AND grado={q(t['grado'])}\n"
        f"    AND trimestre={t['trimestre']} AND titulo={q(t['titulo'])} ORDER BY created_at LIMIT 1;\n"
        "  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = c) THEN\n"
        + mom('P', P) + mom('T', T) + mom('R', R) + mom('V', V)
        + cri('SER', 'actitudinal', ser, 'cs') + cri('SABER', 'conceptual', saber, 'cb') + cri('HACER', 'procedimental', hacer, 'ch')
        + "    INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,\n"
        "      practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen, notas)\n"
        f"      VALUES (c,{q(titulo)},{q(titulo)},{q(ENFOQUES[enf])},{int(t.get('periodos') or 4)},\n"
        f"      mp,mt,mr,mv,ARRAY[cs,cb,ch],ARRAY[]::uuid[],'oficial',{q(NOTA)});\n"
        "  END IF;\nEND $do$;\n\n")


def main():
    temas, filas, errores = cargar()
    if errores:
        print('\n'.join(errores))
        sys.exit(1)
    orden = [i for i in temas if i in filas]
    with open(SALIDA, 'w', encoding='utf-8') as f:
        f.write(
            '-- Secuencias para los enunciados oficiales (18-08-2026) que no tenían secuencia ni tema hermano.\n'
            '-- Generado por scripts/secuencias-oficiales/generar.py: NO editar a mano.\n'
            f'-- {len(orden)} de {len(temas)} temas. Idempotente: sólo inserta donde el tema existe y no tiene secuencia.\n'
            f"-- Revertir: borrar de cat_secuencias_didacticas, cat_momentos_formativos y cat_criterios_evaluacion WHERE notas = '{NOTA}'.\n\n")
        for i in orden:
            f.write(bloque(temas[i], filas[i]))
    print(f'{len(orden)} de {len(temas)} temas -> {os.path.relpath(SALIDA, RAIZ)}')


if __name__ == '__main__':
    main()
