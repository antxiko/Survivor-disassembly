#!/usr/bin/env python3
"""La musica y los efectos: se ejecutan las rutinas del juego, se apunta lo que escriben en el PSG y se sintetiza a su ritmo.

Uso: sonidos.py carpeta
"""
import os
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import partida as P  # noqa: E402
from maquina import HZ, INICIO, Maquina  # noqa: E402

PASO, VOCES, EFECTO = 0x3923, 0x3A38, 0x89C5
EFECTOS = list(range(1, 30))
MS = 100                                                      # pasos por segundo del MP3


def musica():
    """[(ciclo, registro, valor)], ciclos de la vuelta entera y donde empieza"""
    g = Maquina().carga(INICIO)
    P.BASE.clear()
    g.hasta_pc(0x3900)
    g.al_psg()
    vistos, k = {}, 0
    while True:
        g.hasta_pc(PASO)
        e = bytes(g.mem[VOCES:VOCES + 6])
        if e in vistos:
            return g.al_psg(), vistos[e], g.ciclos
        vistos[e] = g.ciclos


def a_pasos(v, t0, fin):
    n = round((fin - t0) * MS / HZ)
    o = [[] for _ in range(n)]
    for t, r, x in v:
        if r < 14 and t < fin:
            o[min(n - 1, max(0, int((t - t0) * MS / HZ)))].append((r, x))
    return o


def efecto(n):
    g = P.partida()
    g.z.iff = 0
    g.al_psg()
    g.llama(EFECTO, a=n)
    return [(r, x) for _t, r, x in g.al_psg() if r < 14]


def main(d):
    import numpy as np
    from psg_sintesis import MUESTREO, a_mp3, desarrolla, sintetiza
    os.makedirs(d, exist_ok=True)

    def pon(n, cu, v):
        todo, fundido = desarrolla(cu, v, hz=MS, fundido=4.0)
        w = sintetiza(todo, hz=MS, psg0={7: 0xB8})
        if len(w) < MUESTREO:
            w = np.concatenate([w, np.zeros(MUESTREO - len(w), np.int16)])
        a_mp3(w, os.path.join(d, n + ".mp3"), fundido, hz=MS)
        print("%-10s %6.2f s, maximo %d" % (n, len(cu) / MS, abs(w).max()))
    v, a, b = musica()
    t0 = v[0][0]
    pon("musica", a_pasos(v, t0, b), round((a - t0) * MS / HZ))
    for n in EFECTOS:
        e = efecto(n)
        r = dict(e)
        per = (r.get(11, 0) | r.get(12, 0) << 8) * 256 / 1789772.5
        pon("efecto_%02d" % n, [e] + [[]] * max(20, min(400, int(per * MS * 1.2))), None)


if __name__ == "__main__":
    main(sys.argv[1])
