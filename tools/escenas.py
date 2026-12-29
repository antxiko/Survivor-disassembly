#!/usr/bin/env python3
"""Los GIF: el juego ejecutado (tools/maquina.py) y las imagenes que pinta el haz, a su ritmo (50 cuadros por segundo).

En algunas se escribe antes en la memoria para no esperar. TOCADO dice que.
Uso: escenas.py carpeta [escena ...]
"""
import os
import sys

import numpy as np

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import pantalla  # noqa: E402
import partida as P  # noqa: E402

TOCADO = {}
SALA = "se entra directamente en esa sala"


class Camara:
    def __init__(self, g, caja=(0, 0, 256, 192), cada=1):
        self.g, self.im, self.t, self.k, self.caja, self.cada = g, [], [], 0, caja, cada

    def cuadros(self, n, *pcs):
        for _ in range(n):
            r = self.g.un_cuadro(*pcs)
            if r is not None and r in pcs:
                return r
            if self.k % self.cada == 0:
                x, y, z, w = self.caja
                i = np.frombuffer(bytes(self.g.cuadro), np.uint8).reshape(192, 256)[y:w, x:z]
                if not self.im or (i != self.im[-1]).any():
                    self.im.append(i.copy())
                    self.t.append(self.k)
            self.k += 1
        return None

    def guarda(self, ruta, escala=2, cola=1.0):
        """El GIF cuenta en centesimas y un cuadro son dos."""
        t = [2 * k for k in self.t] + [2 * self.k + int(100 * cola)]
        ims = [pantalla.a_imagen(i, escala) for i in self.im]
        ims[0].save(ruta, save_all=True, append_images=ims[1:], duration=[10 * (b - a) for a, b in zip(t, t[1:])], loop=0, disposal=1, optimize=False)
        print("%-24s %5d imagenes %6.1f s %6d KB" % (os.path.basename(ruta), len(ims), t[-1] / 100, os.path.getsize(ruta) // 1024), flush=True)


def graba(nombre, tocado=None):
    def d(f):
        ESCENAS[nombre] = f
        if tocado:
            TOCADO[nombre] = tocado
        return f
    return d


ESCENAS = {}


def anda(c, *pasos):
    """pasos: (teclas, cuadros)"""
    for t, n in pasos:
        c.g.pulsa(*t)
        c.cuadros(n)
    c.g.pulsa()


@graba("presentacion")
def presentacion(r):
    P.BASE.clear()
    g = P.Maquina()
    g.carga(0x9470)
    c = Camara(g, cada=2)
    c.cuadros(3000, 0xF0F0, 0xE1)
    c.guarda(r)


@graba("menu")
def menu(r):
    g = P.menu()
    c = Camara(g)
    c.cuadros(40)
    for _ in range(2):
        g.pulsa((7, 6))
        c.cuadros(10)
        g.pulsa()
        c.cuadros(45)
    c.guarda(r)


@graba("entra_en_la_nave")
def entra(r):
    g = P.menu()
    g.pulsa("espacio")
    c = Camara(g)
    c.cuadros(20)
    g.pulsa()
    c.cuadros(1500, P.VUELTA)
    c.cuadros(60)
    c.guarda(r)


@graba("andar_y_saltar")
def andar(r):
    g = P.partida()
    P.cuadros(g, 40)
    c = Camara(g)
    anda(c, ((), 30), (("derecha",), 70), (("derecha", "arriba"), 60), (("izquierda",), 110), (("arriba",), 40), ((), 60), (("espacio",), 70), ((), 60), (("RETURN",), 10), ((), 90))
    c.guarda(r)


@graba("ascensor", SALA)
def ascensor(r):
    g = P.sala(0x7371, x=0x69)
    P.cuadros(g, 20)
    c = Camara(g)
    anda(c, ((), 20), (("abajo",), 40), ((), 30), (("abajo",), 260), ((), 40))
    c.guarda(r)


@graba("vehiculo", SALA)
def vehiculo(r):
    g = P.sala(0x7384)
    P.cuadros(g, 30)
    c = Camara(g)
    c.cuadros(420)
    c.guarda(r)


@graba("conducto", SALA)
def conducto(r):
    g = P.sala(0x7391)
    P.cuadros(g, 30)
    c = Camara(g)
    anda(c, ((), 20), (("izquierda",), 200), (("derecha",), 160))
    c.guarda(r)


def sala(nombre, a, *pasos, **k):
    @graba(nombre, SALA)
    def f(r):
        g = P.sala(a, **k)
        P.cuadros(g, 20)
        c = Camara(g)
        anda(c, *pasos)
        c.guarda(r)


sala("jardin", 0x73BA, (("derecha",), 90), (("izquierda",), 180), ((), 40))
sala("exterior", 0x7368, ((), 60), (("derecha",), 60), (("arriba",), 60), (("izquierda",), 60), ((), 60))
sala("a_la_zona_oculta", 0x7425, ((), 40), (("derecha",), 40), ((), 90), y=0x40, x=0xE0)
sala("tubos", 0x7423, (("derecha",), 100), (("arriba", "derecha"), 60), ((), 60), (("izquierda",), 100))


def cae(n, nombre):
    @graba(nombre, "se escribe en la memoria que le ha pasado eso")
    def f(r):
        g = P.partida()
        P.cuadros(g, 20)
        c = Camara(g)
        c.cuadros(20)
        g.mem[P.QUE_PASA], g.mem[0xD694], g.mem[0xD68E] = n, 0x2D, 8
        c.cuadros(170)
        c.guarda(r)


cae(1, "se_deshace")
cae(3, "pierde_la_cabeza")
cae(4, "sale_rodando")


def al_nido(vainas=0):
    """El monstruo, andando junto al nido de la sala 0x7361"""
    g = P.sala(0x7361)
    P.cuadros(g, 30)
    g.mem[P.X], g.mem[P.Y], g.mem[0xD696] = 0x12, 0x1C, vainas
    return g


@graba("devora", "se pone un humano al lado del monstruo, y a este se le quita fuerza")
def devora(r):
    g = P.partida()
    P.cuadros(g, 30)
    g.pon(0xD690, [0xE8, 3])
    g.pon(0xD697, [100, 0])
    c = Camara(g)
    anda(c, (("RETURN",), 10), ((), 50), (("RETURN",), 10), ((), 20))
    g.pon(0xD6AE, [1, 0x80, 1, g.mem[P.X] + 14])
    anda(c, ((), 130), (("RETURN",), 10), ((), 70))
    c.guarda(r)


@graba("pone_una_vaina", SALA + ", junto al nido, y al monstruo se le quita fuerza")
def vaina(r):
    g = al_nido()
    g.pon(0xD690, [0xE8, 3])
    g.pon(0xD697, [100, 0])
    c = Camara(g)
    c.cuadros(30)
    for k in range(6):
        anda(c, ((("derecha", "izquierda")[k % 2],), 12))
    c.cuadros(110)
    c.guarda(r)


@graba("el_final", "se dan por puestas nueve vainas; la decima la pone el monstruo")
def final(r):
    g = al_nido(9)
    c = Camara(g)
    for k in range(60):
        g.pulsa(("derecha", "izquierda")[k % 2])
        if c.cuadros(12, 0xD4A8):
            break
    g.pulsa()
    c.cuadros(4000, 0xEF90)
    print("   vuelve al menu tras %.1f s" % (c.k / 50))
    c.guarda(r)


if __name__ == "__main__":
    os.makedirs(sys.argv[1], exist_ok=True)
    for e in sys.argv[2:] or ESCENAS:
        ESCENAS[e](os.path.join(sys.argv[1], e + ".gif"))
