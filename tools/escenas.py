#!/usr/bin/env python3
"""Los GIF: el juego ejecutado (tools/maquina.py) y las imagenes que pinta el haz, a su ritmo (50 cuadros por segundo).

En casi todas se coloca antes a un jugador con el balon escribiendo en la memoria; lo demas son teclas. TOCADO dice en cuales.
Uso: escenas.py carpeta [escena ...]
"""
import os
import sys

import numpy as np

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import pantalla  # noqa: E402
import partida as P  # noqa: E402
from maquina import VUELTA  # noqa: E402


class Camara:
    def __init__(self, g, borde=0):
        self.g, self.im, self.t, self.k, self.borde = g, [], [], 0, borde   # borde: puntos de borde que se ven alrededor

    def foto(self):
        i = np.frombuffer(bytes(self.g.cuadro), np.uint8).reshape(192, 256)
        if self.borde:
            i = np.pad(i, self.borde, constant_values=self.g.vr[7] & 15 or 1)
        if not self.im or (i != self.im[-1]).any():
            self.im.append(i.copy())
            self.t.append(self.k)
        self.k += 1

    def cuadros(self, n):
        for _ in range(n):
            self.g.un_cuadro()
            self.foto()

    def hasta(self, *pcs, tope=20000):
        """Hasta que el juego pase por una de esas direcciones."""
        for _ in range(tope):
            r = self.g.un_cuadro(*pcs)
            if r is not None and r in pcs:
                return r
            self.foto()
        raise RuntimeError("no llega a " + " ".join("%04X" % p for p in pcs))

    def vueltas(self, n=1):
        for _ in range(n):
            self.hasta(VUELTA)

    def guarda(self, ruta, escala=2, cola=1.0):
        """El GIF cuenta en centesimas y un cuadro son dos."""
        t = [2 * k for k in self.t] + [2 * self.k + int(100 * cola)]
        ims = [pantalla.a_imagen(i, escala) for i in self.im]
        ims[0].save(ruta, save_all=True, append_images=ims[1:], duration=[10 * (b - a) for a, b in zip(t, t[1:])], loop=0, disposal=1, optimize=False)
        print("%-26s %5d imagenes %6.1f s %6d KB" % (os.path.basename(ruta), len(ims), t[-1] / 100, os.path.getsize(ruta) // 1024), flush=True)


def jugando():
    """Un partido de uno, ya en juego"""
    if "juego" not in P.BASE:
        g = P.en_juego(P.partido(0))
        g.vueltas(6)
        P.BASE["juego"] = g.guarda()
    g = P.BASE["g"].vuelve(P.BASE["juego"])
    g.pulsa()
    return g


def asienta(g):
    """Que la pantalla ensenie ya la escena: cinco imagenes, y las fichas y las variables como estaban"""
    m = bytes(g.mem[0x8C40:0x8F12])
    g.vueltas(5)
    P.cuadros(g, 8)
    g.vueltas()
    g.mem[0x8C40:0x8F12] = m
    return g


def con(a, x, y, **k):
    def f():
        g = jugando()
        P.balon_a(g, a, x, y, **k)
        return asienta(g)
    return f


def salta_y_suelta(c, espera=2):
    """El boton, y otra vez cuando el salto esta arriba"""
    c.vueltas(4)
    c.g.pulsa("espacio")
    c.vueltas()
    c.g.pulsa()
    c.vueltas(espera)
    c.g.pulsa("espacio")
    c.vueltas()
    c.g.pulsa()


def tiro(c):
    salta_y_suelta(c)
    c.vueltas(26)


def pronto(c):
    """El boton, sin soltarlo: sale antes de tiempo"""
    c.vueltas(4)
    c.g.pulsa("espacio")
    c.vueltas(3)
    c.g.pulsa()
    c.vueltas(26)


def mate(c):
    c.g.pulsa("P")
    c.vueltas(5)
    c.g.pulsa()
    c.g.pulsa("espacio")
    c.vueltas()
    c.g.pulsa()
    c.vueltas(24)


def dobles(c):
    c.vueltas(4)
    c.g.pulsa("espacio")
    c.vueltas()
    c.g.pulsa()
    c.vueltas(9)
    c.cuadros(120)


def fuera(c):
    c.g.pulsa("A")
    for _ in range(30):
        c.vueltas()
        if c.g.mem[P.FASE] != 1:
            break
    c.g.pulsa()
    c.cuadros(100)
    c.vueltas(24)


def pon_robo(espalda, azar):
    """El que defiende, al lado del que lleva el balon: de cara o por la espalda. azar: la semilla"""
    def f():
        g = jugando()
        P.balon_a(g, 5, 0x4C0, 0x160, solo=False)
        a, b = P.FICHAS, P.FICHAS + 5 * P.PASO
        for k in range(1, 5):
            P.pon2(g, P.FICHAS + k * P.PASO + 0xE, 0x3E0 + 16 * k)
        P.pon2(g, a + 0xE, 0x4C0 + (24 if espalda else -24))
        P.pon2(g, a + 0xC, 0x160)
        g.mem[a + 3] = 4
        g.mem[b + 1] |= 4
        asienta(g)
        P.pon2(g, 0x8AF4, azar)
        return g
    return f


def roba(c, tope=40):
    """Se acerca y aprieta en cuanto lo tiene delante"""
    g, k = c.g, 0
    while g.mem[P.FASE] == 1 and g.mem[P.DONDE] == 2 and k < tope:
        a, b = P.ficha(g, 0), P.ficha(g, P.BALON)
        t = (["P"] if b["x"] > a["x"] + 8 else ["O"] if b["x"] < a["x"] - 8 else []) + (["A"] if b["y"] > a["y"] else ["Q"] if b["y"] < a["y"] else [])
        g.pulsa(*(t if t and k & 1 else ["espacio"] if not k & 1 else []))
        c.vueltas()
        k += 1
    g.pulsa()
    c.vueltas(4)
    g.pulsa()
    if g.mem[P.FASE] != 1:
        c.vueltas(4)
        c.cuadros(60)
    return k


def pon_libre():
    g = jugando()
    P.balon_a(g, 0, 0x518, 0x160)
    g.mem[P.DONDE], g.mem[P.BALON + 3] = 0, 0
    P.pon2(g, P.QUIEN, 0)
    P.pon2(g, P.BALON + 0xE, 0x518)
    g.mem[P.FASE], g.mem[0x8EB0] = 6, 0
    for k in range(10):
        g.mem[P.FICHAS + k * P.PASO + 3] = g.mem[P.FICHAS + k * P.PASO + 7] = 0
    for _ in range(200):
        if g.mem[P.DONDE] == 1:
            break
        g.vueltas()
    return g


def libres(c):
    """El segundo toque, una imagen despues del primero"""
    g = c.g
    for _ in range(2):
        for _ in range(90):
            f = next((P.ficha(g, k) for k in range(5) if P.ficha(g, k)["estado"] == 2), None)
            if g.mem[P.DONDE] == 1 and f:
                break
            c.vueltas()
        c.vueltas(4)
        g.pulsa("espacio")
        c.vueltas()
        g.pulsa()
        c.vueltas()
        g.pulsa("espacio")
        c.vueltas()
        g.pulsa()
        c.vueltas(14)
    c.vueltas(10)


def casi(parte, a=0, b=0):
    def f():
        g = jugando()
        P.balon_a(g, 2, 0x4A0, 0x160)
        g.mem[P.PARTE], g.mem[P.MINUTOS], g.mem[P.SEGUNDOS], g.mem[P.LOCAL], g.mem[P.VISITANTE], g.mem[P.PUNTOS] = parte, 0, 4, a, b, 0
        for r, q in ((0x13AA, 0), (0x13C8, 0), (0x1B28, 1), (0x1B28, 2)):   # y al marcador
            g.llama(r, a=q)
        return asienta(g)
    return f


def acaba(c):
    c.cuadros(700)


def clave(c):
    c.cuadros(50)
    P.pon_clave(c.g, c.cuadros)
    c.cuadros(60)


def menu(c):
    v = c.cuadros
    v(50)
    P.elige(c.g, 0, v)
    v(30)
    P.elige(c.g, 0, v)
    P.elige(c.g, 1, v)
    v(30)
    P.elige(c.g, 0, v)
    v(20)
    P.elige(c.g, 0, v)
    P.elige(c.g, 2, v)
    for _ in range(9):
        P.toca(c.g, "abajo", vuelta=v)
        v(10)
    P.toca(c.g, "espacio", vuelta=v)
    P.elige(c.g, 3, v)
    for _ in range(3):
        P.toca(c.g, "abajo", vuelta=v)
        v(10)
    P.toca(c.g, "espacio", vuelta=v)
    v(40)


def al_salto():
    g = P.partido(0)
    P.cuadros(g, 560)
    return g


def salto(c):
    for _ in range(400):
        c.g.pulsa(*(("espacio",) if P.ficha(c.g, 0)["altura"] >= 4 else ()))
        c.cuadros(1)
    c.g.pulsa()


def demo():
    g = P.en_juego(P.partido(2))
    g.vueltas(40)
    return g


NADA, SITIO = "nada", "quien tiene el balon, y donde"
ESCENAS = {
    "clave": (P.en_la_clave, clave, NADA), "menu": (P.en_el_menu, menu, NADA), "salto": (al_salto, salto, NADA), "demo": (demo, lambda c: c.cuadros(1100), NADA),
    "tiro": (con(2, 0x500, 0x160), tiro, SITIO), "triple": (con(2, 0x4B0, 0x140), tiro, SITIO), "pronto": (con(2, 0x500, 0x160), pronto, SITIO), "mate": (con(2, 0x528, 0x160), mate, SITIO),
    "lejos": (con(2, 0x450, 0x160), tiro, SITIO), "dobles": (con(2, 0x500, 0x160), dobles, SITIO), "fuera": (con(2, 0x500, 0x180), fuera, SITIO), "robo": (pon_robo(False, 1), roba, SITIO), "personal": (pon_robo(True, 12501), roba, SITIO),
    "libres": (pon_libre, libres, "que hay tiros libres"), "descanso": (casi(1, 24, 20), acaba, "el reloj y los puntos"), "final": (casi(2, 41, 38), acaba, "el reloj y los puntos"),
}
TOCADO = {k: v[2] for k, v in ESCENAS.items()}


def main(d, cuales):
    os.makedirs(d, exist_ok=True)
    for n in cuales or ESCENAS:
        monta, juega, _t = ESCENAS[n]
        c = Camara(monta())
        try:
            juega(c)
        except (AssertionError, RuntimeError, StopIteration) as e:
            print("MAL", n, repr(e))
        if c.im:
            c.guarda(os.path.join(d, n + ".gif"))


if __name__ == "__main__":
    main(sys.argv[1], sys.argv[2:])
