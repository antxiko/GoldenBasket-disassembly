"""El juego ejecutado (tools/maquina.py): lo que dice la web, comprobado. Necesita numpy, PIL y la BIOS de un MSX1."""
import os
import sys
import unittest

RAIZ = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
sys.path.insert(0, os.path.join(RAIZ, "tools"))
import escenas as E  # noqa: E402
import formatos as F  # noqa: E402
import partida as P  # noqa: E402

SEMILLAS = range(1, 60000, 1500)


class Clave(unittest.TestCase):
    def test_la_formula_es_la_del_juego(self):
        """Las 234: se le ponen la fila y la columna, y el juego saca los mismos cuatro simbolos que tools/formatos.py."""
        g = P.en_la_clave()
        base, mal = g.guarda(), 0
        for f in range(26):
            for c in range(9):
                g.vuelve(base)
                g.z.iff = 0
                g.mem[0x9D56], g.mem[0x9D57], g.mem[0x9D58], g.mem[0x9D59] = f, 0, c, 0
                g.z.iy, g.z.pc = P.TOCAN, 0x9C89
                g.z.sp -= 2
                g.mem[g.z.sp], g.mem[g.z.sp + 1] = 0xF6, 0xFF
                g.hasta_pc(0xFFF6)
                mal += tuple(g.mem[P.TOCAN:P.TOCAN + 4]) != F.clave(f, c)
        self.assertEqual(mal, 0)

    def test_con_la_buena_entra(self):
        g = P.en_la_clave()
        P.pon_clave(g, simbolos=F.clave(g.mem[0x9D56], g.mem[0x9D58]))
        P.cuadros(g, 200)
        self.assertEqual(g.w(P.MENU), 0x0F92)

    def test_con_una_mala_no(self):
        """Y vuelve a pedir la misma, sin limite"""
        g = P.en_la_clave()
        toca = F.clave(g.mem[0x9D56], g.mem[0x9D58])
        for _ in range(4):
            P.pon_clave(g, simbolos=tuple((x + 1) % 10 for x in toca))
            P.cuadros(g, 30)
            self.assertEqual((g.mem[0x9D53], tuple(g.mem[P.TOCAN:P.TOCAN + 4])), (0, toca))


class Dibujos(unittest.TestCase):
    def test_la_pista_es_la_del_juego(self):
        """Lo que monta el juego en 48 sitios de la ventana, contra tools/formatos.py: 0 puntos distintos."""
        import numpy as np
        pu, _co = F.pista()
        todo = np.zeros((600, 1600), np.uint8)
        for (y, x), v in pu.items():
            todo[y, x] = v
        g = P.en_juego(P.partido(0))
        g.vueltas(2)
        base, mal, n = g.guarda(), 0, 0
        for x in range(0x370, 0x540, 40):
            for y in range(0xE8, 0x148, 24):
                g.vuelve(base)
                g.z.iff = 0
                P.pon2(g, 0x774C, x)
                P.pon2(g, 0x774E, y)
                g.llama(0x7E43)
                g.z.iff = 0
                g.llama(0x7B70)
                g.mem[0x8B30] = 0
                g.llama(0x12AB)
                x0, y0 = g.w(0x8B1C), g.w(0x8B1E)
                b = np.unpackbits(np.frombuffer(bytes(g.mem[0xA000:0xB400]), np.uint8).reshape(160, 32), axis=1)
                mal += int((b != todo[y0:y0 + 160, x0:x0 + 256]).sum())
                n += 1
        self.assertEqual((n, mal), (48, 0))

    def test_los_colores_no_se_ven(self):
        """El juego prepara 640 colores en cada imagen y no los lee nadie."""
        g = P.en_juego(P.partido(0))
        g.vueltas(3)
        for t in (g.leida, g.escrita):
            t[0x84E8:0x8768] = bytes(0x280)
        g.vueltas(10)
        self.assertEqual((sum(map(bool, g.leida[0x84E8:0x8768])), sum(map(bool, g.escrita[0x84E8:0x8768]))), (0, 640))
        self.assertEqual(set(g.vram[0x2500:0x3800]), {0x0A})


class Tiros(unittest.TestCase):
    def tira(self, x, espera, semilla):
        g = E.jugando()
        P.balon_a(g, 2, x, 0x160)
        P.pon2(g, 0x8AF4, semilla)
        g.vueltas()
        g.pulsa("espacio")
        g.vueltas()
        g.pulsa()
        g.vueltas(espera) if espera else None
        g.pulsa("espacio")
        g.vueltas()
        g.pulsa()
        return g.mem[P.DONDE], g.mem[P.ENTRA], g.mem[P.PUNTOS]

    def test_de_dos(self):
        """Solo entra si se suelta en lo mas alto, y entonces entra siempre."""
        self.assertEqual({self.tira(0x500, 0, s) for s in SEMILLAS}, {(5, 0, 2)})
        self.assertEqual({self.tira(0x500, 1, s) for s in SEMILLAS}, {(5, 0, 2)})
        self.assertEqual({self.tira(0x500, 2, s) for s in SEMILLAS}, {(5, 1, 2)})
        self.assertEqual({self.tira(0x500, 3, s) for s in SEMILLAS}, {(1, 0, 0)})        # ya baja con el balon

    def test_de_tres(self):
        """En lo mas alto entran 150 de cada 256."""
        v = [self.tira(0x4B0, 2, s) for s in SEMILLAS]
        self.assertEqual({x[2] for x in v}, {3})
        self.assertTrue(0.45 < sum(x[1] for x in v) / len(v) < 0.72)
        self.assertEqual({self.tira(0x4B0, 1, s)[1] for s in SEMILLAS}, {0})

    def test_mate(self):
        self.assertEqual({self.tira(0x550, 2, s) for s in SEMILLAS}, {(10, 1, 2)})

    def test_el_msx(self):
        """Lo que mete el MSX: (dificultad + 200) / 2 de cada 256, y en los triples, 150 de cada 256 de esos."""
        g = E.jugando()
        P.balon_a(g, 5, 0x420, 0x160)
        f = P.FICHAS + 5 * P.PASO
        for nivel in (50, 140):
            n = 0
            g.mem[P.DIFICULTAD] = nivel
            for s in range(1, 65000, 65):
                P.pon2(g, 0x8AF4, s)
                g.mem[f + 0x13] = 0x10
                g.llama(0x204E, a=0, ix=f)
                n += g.mem[P.ENTRA]
            self.assertAlmostEqual(n / 1000, (nivel + 200) / 512, delta=0.05)

    def test_tiro_libre(self):
        """Solo entra si se suelta en la segunda imagen."""
        for espera, entra in ((0, 0), (1, 1), (2, 0)):
            g = E.pon_libre()
            g.vueltas(4)
            g.pulsa("espacio")
            g.vueltas()
            g.pulsa()
            g.vueltas(espera) if espera else None
            g.pulsa("espacio")
            g.vueltas()
            g.pulsa()
            for _ in range(5):
                if g.mem[P.DONDE] == 5:
                    break
                g.vueltas()
            self.assertEqual((g.mem[P.DONDE], g.mem[P.ENTRA], g.mem[P.PUNTOS]), (5, entra, 1), espera)


class Robos(unittest.TestCase):
    def test_robar(self):
        """De cara, siempre; por la espalda, PERSONAL en 50 de cada 256, y si no, nada."""
        for dx, sale in ((-8, {"robo"}), (8, {"personal", "nada"})):
            v = []
            for s in range(1, 60000, 300):
                g = E.jugando()
                P.balon_a(g, 5, 0x4C0, 0x160, solo=False)
                a, b = P.FICHAS, P.FICHAS + 5 * P.PASO
                for k in range(1, 5):
                    P.pon2(g, P.FICHAS + P.PASO * k + 0xE, 0x3B0)
                P.pon2(g, a + 0xE, 0x4C0 + dx)
                P.pon2(g, a + 0xC, 0x160)
                g.mem[a + 3], g.mem[a + 7] = 4, 0
                g.mem[b + 1] = g.mem[b + 1] & ~4 | (4 if dx < 0 else 0)
                P.pon2(g, 0x8AF4, s)
                g.mem[0x8C36], g.mem[P.MANDO_1] = 0, 0x10
                g.llama(0x2A9E, ix=a)
                v.append("robo" if g.mem[P.DONDE] == 1 else "personal" if g.mem[P.FASE] == 7 else "nada")
            self.assertEqual(set(v), sale)
            if dx > 0:
                self.assertTrue(0.12 < v.count("personal") / len(v) < 0.28)


class Partido(unittest.TestCase):
    def test_una_parte_dura_lo_que_dice(self):
        """Un segundo cada tres imagenes."""
        g = E.jugando()
        g.vueltas(1)
        a = g.mem[P.MINUTOS] * 60 + g.mem[P.SEGUNDOS]
        g.vueltas(30)
        self.assertEqual(a - (g.mem[P.MINUTOS] * 60 + g.mem[P.SEGUNDOS]), 10)

    def test_la_demo_deja_veinte_minutos(self):
        g = P.en_juego(P.partido(2))
        g.pulsa("BS")
        P.cuadros(g, 30)
        g.pulsa()
        P.cuadros(g, 150)
        for k in (0, 0, 4):                                   # JUGADORES, JUEGA 1 y PARTIDO
            P.elige(g, k)
        P.en_juego(g)
        self.assertEqual((g.mem[P.MINUTOS], g.mem[P.EQUIPO_1]), (20, 1))

    def test_un_boton_para_dos(self):
        """Con teclas los dos, el espacio es el disparo de ambos."""
        g = P.en_juego(P.partido(1))
        g.pulsa("espacio")
        g.vueltas(2)
        self.assertEqual((g.mem[P.MANDO_1], g.mem[P.MANDO_1 + 1]), (0x10, 0x10))

    def test_la_demo_hasta_el_final(self):
        """El MSX contra el MSX, las dos partes, sin tocar nada mas que la duracion: acaba, y vuelve al menu."""
        g = P.partido(2)
        g.mem[P.DURACION] = 2
        g.mem[P.MINUTOS] = 2
        partes = set()
        for _ in range(4000):
            r = g.hasta_pc(0x0116, 0x36CC)
            partes.add(g.mem[P.PARTE])
            if r == 0x36CC:
                break
        else:
            self.fail("no acaba")
        self.assertTrue({1, 2} <= partes)
        self.assertGreater(g.mem[P.LOCAL] + g.mem[P.VISITANTE], 0)
        print("demo:", g.mem[P.LOCAL], "a", g.mem[P.VISITANTE])


if __name__ == "__main__":
    unittest.main()
