#!/usr/bin/env python3
"""Las imagenes de la web, dibujadas desde los datos de la cinta (tools/formatos.py): la pista, los jugadores, los carteles y la tarjeta de la clave.

Uso: imagenes.py carpeta
"""
import os
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import formatos as F  # noqa: E402
from vdp import PALETA  # noqa: E402
from PIL import Image  # noqa: E402

P = [tuple(c) for c in PALETA]
FONDO, CIAN = P[10], P[7]
TIRAS = {"anda": (0, 2, 1, 4, 6), "bota": (8, 10, 12, 14), "tira": (0x10, 0x12), "tira_lejos": (0x14, 0x16), "mate": (0x18, 0x1A, 0x1C), "bandeja": (0x22, 0x12), "pasa": (0x1E, 0x20), "a_la_desesperada": (0x2C, 0x2E)}


def pinta(im, g, x, y, s=1, tinta=P[10]):
    for (j, i), v in g.items():
        a, b = x + i * s, y + j * s
        im.paste(P[1] if v else tinta, (a, b, a + s, b + s))


def tira(gs, s=3):
    c = [(min(x for _y, x in g), min(y for y, _x in g), max(x for _y, x in g) + 1, max(y for y, _x in g) + 1) for g in gs]
    al = max(k[3] - k[1] for k in c) + 6
    im = Image.new("RGB", (sum(k[2] - k[0] + 6 for k in c) * s, al * s), FONDO)
    x = 0
    for g, k in zip(gs, c):
        pinta(im, g, (x + 3 - k[0]) * s, (al - 3 - k[3]) * s, s)
        x += k[2] - k[0] + 6
    return im


def pista(como_se_ve=True):
    """Como se ve, negro sobre amarillo; o con los colores que lleva en la cinta y que el juego no llega a poner"""
    pu, co = F.pista()
    y0, x0, y1, x1 = min(y for y, _x in pu), min(x for _y, x in pu), max(y for y, _x in pu) + 1, max(x for _y, x in pu) + 1
    im = Image.new("RGB", (x1 - x0, y1 - y0), P[1])
    px = im.load()
    for y in range(y0, y1):
        for x in range(x0, x1):
            c = 0x0A if como_se_ve else co.get((y // 8, x // 8), 0x11)
            px[x - x0, y - y0] = P[(c >> 4 if pu.get((y, x)) else c & 15) or 1]
    return im


def panel(d):
    """Columnas y lineas, los puntos fila a fila y un color por celda"""
    an, al = F.M[d], F.M[d + 1]
    im = Image.new("RGB", (8 * an, al))
    for y in range(al):
        for x in range(8 * an):
            c = F.M[d + 2 + an * al + y // 8 * an + x // 8]
            im.putpixel((x, y), P[(c >> 4 if F.M[d + 2 + y * an + x // 8] & 0x80 >> (x & 7) else c & 15) or 1])
    return im


def titulo(s=2):
    a, b = panel(0x6D28), panel(0x6E14)
    im = Image.new("RGB", (a.width + b.width + 24, 16), P[1])
    im.paste(a, (0, 0))
    im.paste(b, (a.width + 24, 0))
    return im.resize((im.width * s, 16 * s), 0)


def pon_simbolo(im, n, x, y, tinta, s=1):
    for j, v in enumerate(F.simbolo(n)):
        for i in range(16):
            if v >> 15 - i & 1:
                im.paste(tinta, (x + i * s, y + j * s, x + i * s + s, y + j * s + s))


def pon_letra(im, c, x, y, tinta, s=1):
    d = 0x012B + 8 * (ord(c) - 48) if c.isdigit() else 0x017B + 8 * (ord(c) - 65)
    for j in range(8):
        for i in range(8):
            if not F.M[d + j] >> 7 - i & 1:
                im.paste(tinta, (x + i * s, y + j * s, x + i * s + s, y + j * s + s))


def simbolos(s=3):
    im = Image.new("RGB", (5 * 20 * s, 2 * 20 * s), P[1])
    for n in range(10):
        pon_simbolo(im, n, (n % 5 * 20 + 2) * s, (n // 5 * 20 + 2) * s, CIAN, s)
    return im


def tarjeta():
    """Las 234 claves: las filas de la A a la Z y las columnas de la 1 a la 9"""
    an, al, m = 78, 20, 24
    im = Image.new("RGB", (m + 9 * an, m + 26 * al), P[1])
    for c in range(9):
        im.paste((24, 24, 40) if c & 1 else (8, 8, 16), (m + c * an, m, m + c * an + an, im.height))
        pon_letra(im, str(c + 1), m + c * an + 32, 6, P[15], 1)
    for f in range(26):
        im.paste((60, 60, 90), (0, m + f * al, im.width, m + f * al + 1))
        pon_letra(im, chr(65 + f), 6, m + f * al + 6, P[15])
        for c in range(9):
            for k, n in enumerate(F.clave(f, c)):
                pon_simbolo(im, n, m + c * an + 5 + 17 * k, m + f * al + 3, CIAN)
    return im


def carga():
    with open(os.path.join(F.RAIZ, "work", "pantalla.raw"), "rb") as f:
        m = f.read()
    im = Image.new("RGB", (256, 192))
    px = im.load()
    for a in range(6144):
        for i in range(8):
            px[(a >> 3 & 31) * 8 + i, (a >> 8) * 8 + (a & 7)] = P[(m[6144 + a] >> 4 if m[a] & 0x80 >> i else m[6144 + a] & 15) or 1]
    return im.resize((512, 384), 0)


def main(c):
    os.makedirs(c, exist_ok=True)

    def g(n, im):
        im.quantize(64, dither=Image.Dither.NONE).save(os.path.join(c, n + ".png"), optimize=True)
    p = F.posturas(F.JUGADOR)
    for n, v in TIRAS.items():
        g("fig_" + n, tira([F.figura(p[k]) for k in v]))
    g("fig_direcciones", tira([F.figura(p[48 * k + 1]) for k in range(5)]))
    g("fig_red", tira([F.figura(z) for z in F.posturas(F.RED_1)]))
    g("fig_balon", tira([F.figura(F.posturas(F.BALON)[0], a) for a in (0, 24)], 4))
    g("fig_marca", tira([F.figura(F.posturas(F.MARCA)[0])], 4))
    g("pista", pista())
    g("pista_colores", pista(False))
    g("fig_equipos", tira([F.figura(p[k], claro=c) for c in (False, True) for k in (1, 0, 0x12)]))
    g("marcador", panel(0x8F12).resize((512, 64), 0))
    g("titulo", titulo())
    g("simbolos", simbolos())
    g("tarjeta", tarjeta())
    carga().save(os.path.join(c, "pantalla_carga.png"), optimize=True)


if __name__ == "__main__":
    main(sys.argv[1])
