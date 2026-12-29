#!/usr/bin/env python3
"""Las imagenes de la web: la nave entera, con cada sala montada por el propio juego, y las figuras, dibujadas desde la cinta.

Uso: imagenes.py carpeta
"""
import os
import sys

import numpy as np
from PIL import Image

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import formatos as F  # noqa: E402
import pantalla  # noqa: E402
import partida as P  # noqa: E402
from vdp import PALETA  # noqa: E402

SALA = 0x96                                                   # desde aqui, el numero del mapa no es una sala
HOJAS = {"monstruo": (0x00, 0x01, 0x02, 0x03, 0x06, 0x07, 0x08, 0x09, 0x17, 0x18), "monstruo_come_y_repta": (0x0F, 0x10, 0x11, 0x12, 0x13), "cabezas": (0x0A, 0x0B, 0x0C, 0x0D, 0x0E), "humanos": (0x1A, 0x1B), "los_altos": (0x20, 0x21, 0x22), "en_el_ascensor": (0x04, 0x05, 0x19),
         "vehiculo": (0x57, 0x58, 0x59, 0x5A, 0x5B, 0x5C), "nido": (0x2A, 0x2B, 0x2C, 0x1D, 0x1E), "bichos_1": tuple(range(0x30, 0x36)) + tuple(range(0x39, 0x3C)) + tuple(range(0x3F, 0x48)), "bichos_2": tuple(range(0x48, 0x57))}


def dibuja(i, s=1):
    return pantalla.a_imagen(i, s).convert("RGB")


def foto(g):
    return np.frombuffer(bytes(g.cuadro), np.uint8).reshape(192, 256).copy()


def tira(figs, s=3, hueco=6):
    al = max(f.shape[0] for f in figs)
    o = np.full((al + 8, sum(f.shape[1] + hueco for f in figs) + hueco), 1, np.uint8)
    x = hueco
    for f in figs:
        d = o[4 + al - f.shape[0]:4 + al, x:x + f.shape[1]]
        d[f == 1] = 15
        d[f == 0] = 1
        x += f.shape[1] + hueco
    return dibuja(o, s)


def salas():
    """{casilla del mapa: imagen}, sin el monstruo donde se puede: se le manda a la otra punta"""
    o = {}
    for k in range(F.COLUMNAS * F.PLANTAS):
        a = F.MAPA + k
        if 0 < F.M[a] < SALA:
            g = P.sala(a)
            P.cuadros(g, 45)
            o[k] = foto(g)
    return o


def pantalla_de_carga():
    from maquina import INICIO, Maquina
    P.BASE.clear()
    g = Maquina().carga(INICIO)
    g.hasta_pc(0x3900)
    P.cuadros(g, 3)
    return foto(g)


def main(d):
    os.makedirs(d, exist_ok=True)

    def pon(n, im):
        im.save(os.path.join(d, n + ".png"), optimize=True)
        print("%-24s %s" % (n, im.size), flush=True)
    pon("pantalla_carga", dibuja(pantalla_de_carga(), 2))
    s = salas()
    print(len(s), "salas")
    for t, (a, b) in enumerate(((0, 16), (16, 32)), 1):
        o = np.full(((b - a) * 196, F.COLUMNAS * 260), 1, np.uint8)
        for k, i in s.items():
            y, x = divmod(k, F.COLUMNAS)
            if a <= y < b:
                o[(y - a) * 196:(y - a) * 196 + 192, x * 260:x * 260 + 256] = i
        im = dibuja(o)
        pon("nave_%d" % t, im)
        pon("nave_%d_peq" % t, im.resize((im.width * 4 // 10, im.height * 4 // 10), Image.LANCZOS))
    g = P.sala(0x7426)                                        # la zona que no esta en el mapa
    P.cuadros(g, 45)
    pon("zona_oculta", dibuja(foto(g), 2))
    for n, f in HOJAS.items():
        pon(n, tira([F.figura(k) for k in f], 3 if len(f) < 14 else 2))


if __name__ == "__main__":
    main(sys.argv[1])
