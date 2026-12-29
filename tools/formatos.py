"""Los formatos del juego, leidos de los binarios de work/: figuras, piezas, mapa, salas y textos."""
import os

try:
    import numpy as np
except ImportError:                                           # los tests del listado solo leen tablas
    np = None

W = os.path.join(os.path.dirname(os.path.dirname(os.path.abspath(__file__))), "work")
ORG = (("musica", 0x3900), ("corazon", 0x3F00), ("bajo", 0x4000), ("medio", 0x7B0C), ("juego", 0x849E), ("juego2", 0xEDE2))
M = bytearray(65536)                                          # la memoria, como queda al arrancar
for _m, _o in ORG:
    with open(os.path.join(W, _m + ".raw"), "rb") as _f:
        _d = _f.read()
    M[_o:_o + len(_d)] = _d
DIBUJOS, MAPA, SALAS, COLUMNAS, PLANTAS = 0xDAA8, 0x7360, 0x7468, 8, 32


def w(a):
    return M[a] | M[a + 1] << 8


def medidas(k):
    """(donde esta, bytes de ancho, lineas) del dibujo k"""
    a = DIBUJOS + 4 * k
    return w(a), M[a + 2] & 63, M[a + 3]


def figura(k):
    """Con mascara: 0 negro, 1 tinta, 255 transparente. Las lineas llevan primero la mascara y luego el dibujo"""
    p, an, al = medidas(k)
    d = np.frombuffer(bytes(M[p:p + 2 * an * al]), np.uint8).reshape(al, 2, an)
    s, t = np.unpackbits(d[:, 0], axis=1), np.unpackbits(d[:, 1], axis=1)
    return np.where(t, 1, np.where(s, 255, 0)).astype(np.uint8)


def mapa():
    return [list(M[MAPA + 8 * f:MAPA + 8 * f + 8]) for f in range(PLANTAS)]


def sala(n):
    """La descripcion de la sala n: la primera mide 19 bytes y cada una dice en su primer byte cuanto falta hasta la siguiente"""
    a = SALAS
    for _ in range(n):
        a += M[a] & 63
    return a, bytes(M[a:a + (M[a] & 63)])


def texto_final():
    """Las cuatro lineas del final: a cada letra le faltan 40"""
    a, o = 0xD5A9, []
    for n in (0x17, 0x1D, 9, 0x1F):
        o.append("".join(chr(x + 40 & 255) for x in M[a:a + n]).strip())
        a += n
    return o
