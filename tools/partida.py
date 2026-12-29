"""El juego en el emulador: el menu, una partida y cualquier sala."""
import os
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from maquina import Maquina  # noqa: E402

MAPA, COLUMNAS, PLANTAS = 0x7360, 8, 32
DONDE, ENTRA, VUELTA, MANDO, X, Y, ANCHO = 0xD692, 0xD800, 0xD883, 0xD677, 0xD679, 0xD67A, 0xD67B
CLASE, POSTURA, SENTIDO, QUE_PASA, ASCENSOR = 0xD73C, 0xD67F, 0xD678, 0xD681, 0xD682
BASE = {}


def cuadros(g, n):
    for _ in range(n):
        g.un_cuadro()


def toca(g, *t, n=12, luego=10):
    g.pulsa(*t)
    cuadros(g, n)
    g.pulsa()
    cuadros(g, luego)


def _pon(k):
    g = BASE["g"].vuelve(BASE[k])
    g.pulsa()
    return g


def menu():
    if "menu" not in BASE:
        g = Maquina().carga()
        BASE["g"] = g
        cuadros(g, 40)
        toca(g, "espacio", n=30, luego=60)                    # la musica del principio se corta con una tecla
        BASE["menu"] = g.guarda()
    return _pon("menu")


def partida():
    """Recien empezada, en la primera vuelta"""
    if "partida" not in BASE:
        g = menu()
        g.pulsa("espacio")
        for _ in range(3000):
            if g.un_cuadro(VUELTA) == VUELTA:
                break
        else:
            raise RuntimeError("no empieza: %04X" % g.pc)
        BASE["partida"] = g.guarda()
    return _pon("partida")


def sala(a, y=0x58, x=0x80):
    """La sala que hay en esa direccion del mapa, montada por el propio juego"""
    g = partida()
    g.mem[DONDE], g.mem[DONDE + 1] = a & 255, a >> 8
    g.mem[X], g.mem[Y], g.mem[ANCHO] = x, y, 1
    g.z.pc = ENTRA
    for _ in range(3000):
        if g.un_cuadro(VUELTA) == VUELTA:
            return g
    raise RuntimeError("no monta la sala %04X: %04X" % (a, g.pc))
