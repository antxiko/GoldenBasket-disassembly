#!/usr/bin/env python3
"""La pista, las figuras, la clave y las tablas del juego, leidas de los datos de la cinta (work/juego.raw) igual que las lee el codigo."""
import os

RAIZ = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
with open(os.path.join(RAIZ, "work", "juego.raw"), "rb") as _f:
    M = bytes(0x100) + _f.read()
TIPOS, MEDIDAS, TROZOS, SIMBOLOS = 0x7F26, 0x0BE3, 0x7432, 0x9D16
JUGADOR, BALON, RED_1, RED_2, MARCA = 0, 10, 11, 12, 14
DIRECCIONES = ("de lado", "de lado y hacia abajo", "de lado y hacia arriba", "hacia arriba", "hacia abajo")   # de 48 en 48 posturas


def w(a):
    return M[a] | M[a + 1] << 8


def _s8(v):
    return v - 256 if v & 0x80 else v


def texto(a):
    r = ""
    while M[a]:
        if M[a] == 0xFF:
            a += 3
        else:
            r += chr(M[a])
            a += 1
    return r.strip()


def trozos():
    """[(que dibujo, X, Y)] de la pista, sin repetir"""
    r = []
    for k in range(2, 6):
        a = w(0x6F00 + 2 * k)
        for i in range(M[a]):
            t = w(a + 1 + 2 * i)
            v = (M[t], w(t + 1), w(t + 3))
            if v not in r:
                r.append(v)
    return r


def dibujo_de_la_pista(n):
    """(columnas, lineas, [una lista de bytes por linea], [un color por celda])"""
    d = w(TROZOS + 2 * n)
    an, al, c = (M[d] & 0x3F) // 2, M[d + 1] & 0x7F, w(d + 2)
    p = [M[d + 4 + y * an:d + 4 + y * an + an] for y in range(al)]
    if c & 0x8000:
        return an, al, p, [M[c & 0x7FFF]] * (an * al // 8)
    return an, al, p, list(M[c:c + an * al // 8])


def pista():
    """(X, Y, puntos {(y, x): 1}, colores {(fila, columna): color}) de la pista entera"""
    puntos, colores = {}, {}
    for n, x, y in trozos():
        an, al, p, c = dibujo_de_la_pista(n)
        for j in range(al):
            for i in range(an):
                for b in range(8):
                    puntos[y + j, x + 8 * i + b] = p[j][i] >> 7 - b & 1
        for j in range(al // 8):
            for i in range(an):
                colores[y // 8 + j, x // 8 + i] = c[j * an + i]
    return puntos, colores


def _simple(d, rev, g, y0, x0, claro):
    an, al = M[d] & 0x3F, M[d + 1] & 0x7F
    for y in range(al):
        for x in range(an):
            v = M[d + 2 + y * an + x]
            for k in range(4):
                tapa, tinta = v >> 7 - k & 1, v >> 3 - k & 1   # arriba lo que tapa, abajo la tinta
                if tapa | tinta:
                    g[y0 + y, x0 + (4 * an - 1 - 4 * x - k if rev else 4 * x + k)] = tinta & ~tapa & 1 if claro else tinta


def figura(z, altura=0, claro=False):
    """{(y, x): 1 si es tinta, que es negra, y 0 si tapa. altura: lo que se separa de su sombra, que es lo primero. claro: con la otra rutina, la del otro equipo"""
    g, rev, d = {}, z >> 15, z & 0x7FFF
    b = M[d]
    if not b & 0x80:
        _simple(d, rev, g, 0, 0, claro)
        return g
    q = w(d + 1)
    for i in range(b & 0x7F):
        y, x, p = _s8(M[q]), _s8(M[q + 2] if rev else M[q + 1]), w(q + 3)
        _simple(p & 0x7FFF, (p >> 15) ^ rev, g, y - (altura if i else 0), x, claro)
        q += 5
    return g


def posturas(t):
    a = w(TIPOS + 8 * t + 6)
    b = min([w(TIPOS + 8 * k + 6) for k in range(16) if w(TIPOS + 8 * k + 6) > a] or [0x81E0])
    return [w(x) for x in range(a, b, 2)]


def clave(fila, columna):
    """Los cuatro simbolos, de 0 a 9, que pide el juego en esa fila (0 es la A) y esa columna (0 es la 1). La formula, de 0x9C5F."""
    v = M[0x9D54]
    a = (16 * fila + 32 * columna + 8 * v) % 10
    b = (16 * (fila + 1) + columna + 8 + v) % 10
    c = 16 * (2 * fila + 2 * columna + 4 + 4 * v) % 10
    return a, b, c, (fila + c + 2 * columna + 3) % 10


def simbolo(n):
    """Las dieciseis lineas de uno de los diez simbolos, de 16 puntos"""
    d = w(SIMBOLOS + 2 * n)
    return [M[d + 2 + 2 * y] << 8 | M[d + 3 + 2 * y] for y in range(M[d + 1])]
