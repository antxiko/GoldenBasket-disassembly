"""Pasar la clave, elegir en los menus, y empezar un partido."""
import os
import sys

AQUI = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, AQUI)
from maquina import Maquina  # noqa: E402

FICHAS, PASO, BALON = 0x8C62, 0x22, 0x8E82
FASE, DONDE, ENTRA, PUNTOS, QUIEN, ALTURA = 0x8EAD, 0x8E85, 0x8EAE, 0x8EAF, 0x8EB3, 0x8E95
LOCAL, VISITANTE, PARTE, MINUTOS, SEGUNDOS, TREINTA = 0x8EB9, 0x8EBA, 0x8EBB, 0x8EBC, 0x8EBD, 0x8EBE
MANDO_1, EQUIPO_1, EQUIPO_2, DIFICULTAD, DURACION = 0x8C34, 0x8C3B, 0x8C3C, 0x8C3E, 0x8C3F
MENU, OPCION, TOCAN, PUESTOS, CURSOR = 0x8F0C, 0x8F0B, 0x9D5A, 0x9D5E, 0x9D52
BASE = {}


def cuadros(g, n):
    for _ in range(n):
        g.un_cuadro()


def toca(g, *t, n=8, vuelta=None):
    """Una tecla, y a soltarla"""
    v = vuelta or (lambda k: cuadros(g, k))
    g.pulsa(*t)
    v(n)
    g.pulsa()
    v(8)


def pon2(g, a, v):
    g.mem[a], g.mem[a + 1] = v & 255, v >> 8 & 255


def en_la_clave():
    """Recien cargado: pide la clave"""
    if "clave" not in BASE:
        BASE["g"] = Maquina()
        g = BASE["g"].carga()
        cuadros(g, 60)
        BASE["clave"] = g.guarda()
    g = BASE["g"].vuelve(BASE["clave"])
    g.pulsa()
    return g


def pon_clave(g, vuelta=None, simbolos=None):
    """Los cuatro simbolos, con los cursores y RETURN"""
    for k in range(4):
        s = (simbolos or bytes(g.mem[TOCAN:TOCAN + 4]))[k]
        while g.mem[CURSOR] != s:
            c = g.mem[CURSOR]
            toca(g, "abajo" if s // 5 > c // 5 else "arriba" if s // 5 < c // 5 else "derecha" if s > c else "izquierda", vuelta=vuelta)
        toca(g, "RETURN", vuelta=vuelta)


def en_el_menu():
    if "menu" not in BASE:
        g = en_la_clave()
        pon_clave(g)
        cuadros(g, 200)
        BASE["menu"] = g.guarda()
    g = BASE["g"] if "g" in BASE else en_la_clave()
    g = g.vuelve(BASE["menu"])
    g.pulsa()
    return g


def elige(g, cual, vuelta=None):
    """Baja hasta esa opcion del menu y la elige"""
    while g.mem[OPCION] != cual:
        toca(g, "abajo", vuelta=vuelta)
    toca(g, "espacio", vuelta=vuelta)
    (vuelta or (lambda k: cuadros(g, k)))(20)


def partido(modo=0, dificultad=None, minutos=None, vuelta=None):
    """JUEGA 1 (0), JUEGAN 2 (1) o MODO DEMO (2), y PARTIDO"""
    g = en_el_menu()
    if modo:
        elige(g, 0, vuelta)
        elige(g, modo, vuelta)
    if dificultad is not None:
        g.mem[DIFICULTAD] = dificultad
    if minutos is not None:
        g.mem[DURACION] = minutos
    if modo != 2:                                             # la demostracion empieza sola
        elige(g, 4, vuelta)
    return g


def ficha(g, a):
    """Lo que dice una ficha, por su direccion o su numero"""
    a = FICHAS + PASO * a if a < 64 else a
    m = g.mem
    return dict(dir=a, estado=m[a + 3], hace=m[a + 7], postura=m[a + 10], tipo=m[a + 11], y=g.w(a + 0xC), x=g.w(a + 0xE), altura=m[a + 0x13])


def en_juego(g, tope=3000, vuelta=None):
    """Hasta que se juega (0x8EAD vale 1)"""
    for _ in range(tope):
        if g.mem[FASE] == 1:
            return g
        (vuelta or (lambda k: cuadros(g, k)))(1)
    raise RuntimeError("no empieza")


def balon_a(g, a, x, y, solo=True):
    """El balon, en las manos de esa ficha y en ese sitio. solo: los del otro equipo, lejos."""
    m, f = g.mem, FICHAS + PASO * a
    m[FASE], m[DONDE], m[BALON + 3] = 1, 1 if a < 5 else 2, 1 if a < 5 else 2
    pon2(g, QUIEN, f)
    pon2(g, 0x8EB5, 0)
    m[f + 3], m[f + 7], m[f + 0x13] = 2, 0, 0
    pon2(g, f + 0xE, x)
    pon2(g, f + 0xC, y)
    pon2(g, BALON + 0xE, x + 8)
    pon2(g, BALON + 0xC, y)
    m[ALTURA] = 0x10
    m[TREINTA] = 30
    if solo:
        for k in range(5) if a >= 5 else range(5, 10):
            pon2(g, FICHAS + PASO * k + 0xE, 0x3B0 if a < 5 else 0x558)
            pon2(g, FICHAS + PASO * k + 0xC, 0x120 + 8 * (k % 5))
    return f
