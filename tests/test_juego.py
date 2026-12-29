"""El juego ejecutado (tools/maquina.py): lo que dice la web, comprobado. Necesita numpy, PIL y la BIOS de un MSX1."""
import os
import sys
import unittest

RAIZ = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
sys.path.insert(0, os.path.join(RAIZ, "tools"))
import escenas as E  # noqa: E402
import partida as P  # noqa: E402

VITAL, ATAQUE, VAINAS = 0xD690, 0xD697, 0xD696


def niveles(g):
    return g.w(VITAL), g.w(ATAQUE), g.mem[VAINAS]


class Reglas(unittest.TestCase):
    def test_como_se_empieza(self):
        self.assertEqual(niveles(P.partida()), (5000, 999, 0))

    def test_escupir_gasta_43(self):
        g = P.partida()
        P.cuadros(g, 20)
        P.toca(g, "espacio", n=60, luego=12)
        self.assertEqual(niveles(g)[1], 999 - 43)

    def test_devorar_da_fuerza(self):
        g = P.partida()
        P.cuadros(g, 30)
        g.pon(VITAL, [0xE8, 3])
        g.pon(ATAQUE, [100, 0])
        g.pon(0xD6AE, [1, 0x80, 1, g.mem[P.X] + 14])
        P.cuadros(g, 200)
        v, a, _ = niveles(g)
        self.assertGreater(v, 1100)
        self.assertGreater(a, 200)

    def test_poner_una_vaina(self):
        g = E.al_nido()
        g.pon(VITAL, [0xE8, 3])
        g.pon(ATAQUE, [100, 0])
        for k in range(6):
            P.toca(g, ("derecha", "izquierda")[k % 2], n=12, luego=0)
        P.cuadros(g, 30)
        self.assertEqual(niveles(g), (1700, 999, 1))

    def test_la_sala_que_no_esta_en_el_mapa(self):
        """Andando a la derecha desde la zona de 0x7425 se entra en una casilla a cero, y en su nido se pone vaina."""
        g = P.sala(0x7425, y=0x40, x=0xE8)
        P.cuadros(g, 4)
        g.pulsa("derecha")
        for _ in range(150):
            g.un_cuadro()
        self.assertEqual((g.w(P.DONDE), g.mem[g.w(P.DONDE)]), (0x7426, 0))
        g = P.sala(0x7426)
        P.cuadros(g, 30)
        g.mem[P.X], g.mem[P.Y] = 0x12, 0x8C
        for k in range(8):
            P.toca(g, ("derecha", "izquierda")[k % 2], n=12, luego=0)
        self.assertEqual((g.mem[VAINAS], g.mem[0xD6C1]), (1, 1))

    def test_la_decima_acaba_el_juego(self):
        g = E.al_nido(9)
        for k in range(600):
            g.pulsa(("derecha", "izquierda")[k // 12 % 2])
            if g.un_cuadro(0xD4A8) == 0xD4A8:
                break
        self.assertEqual((g.pc, g.mem[VAINAS]), (0xD4A8, 10))
        g.pulsa()
        for _ in range(4000):
            if g.un_cuadro(0xEF90) == 0xEF90:
                break
        self.assertEqual(g.pc, 0xEF90)                        # y vuelve al menu

    def test_el_ascensor(self):
        g = P.sala(0x7364, x=0x69)
        P.cuadros(g, 20)
        P.toca(g, "abajo", n=40, luego=20)
        self.assertEqual(g.mem[P.ASCENSOR], 3)
        y = g.mem[P.Y]
        g.pulsa("arriba")
        P.cuadros(g, 100)
        self.assertLess(g.mem[P.Y], y)

    def test_todas_las_salas_se_montan(self):
        n = 0
        for k in range(256):
            if 0 < P.partida().mem[P.MAPA + k] < 0x96:
                P.sala(P.MAPA + k)
                n += 1
        self.assertEqual(n, 140)


if __name__ == "__main__":
    unittest.main()
