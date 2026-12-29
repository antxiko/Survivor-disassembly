#!/usr/bin/env python3
"""La cinta (TSX), en las dos direcciones.

  prepara   de los bloques a los binarios que se desensamblan, cada uno en la direccion donde se ejecuta:
              topo.raw      0x9470  la presentacion de Topo Soft
              cargador.raw  0xEC00  el cargador, con los puntos del letrero de carga
              traslado.raw  0x9000  lo que corre al acabar el primer bloque: busca RAM y reparte lo demas
              musica.raw    0x3900  viene en 0x8A00
              corazon.raw   0x3F00  viene en 0x9070
              bajo.raw      0x4000  viene en 0x9100
              medio.raw     0x7B0C  viene dentro del juego, en 0xE450, y el arranque lo baja
              juego.raw     0x849E  el programa
  monta     de lo ensamblado (work/monta/*.bin) y src/cinta.json a la cinta entera, y mira que su sha256 es el de la original
"""
import hashlib
import json
import os
import struct
import sys

RAIZ = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
W = os.path.join(RAIZ, "work")
SHA = "95c53f52bbe4f4f31c279a7b6f85f7e23d51940154ced74e4f56789d295c13f4"
NOMBRES = {4: b"\xEA" * 10 + b"SURVIV", 6: b"\xD0" * 10 + b"topo  ", 8: b"\xEA" * 10 + b"carga ", 10: b"\xD0" * 10 + b"LOADER"}
BINS = {7: ("topo", struct.pack("<HHH", 0x9470, 0xA50D, 0x9470)), 11: ("cargador", struct.pack("<HHH", 0xEC00, 0xF170, 0xF0F0))}
BASIC = {5: "autoejecutable.bas", 9: "carga.bas"}
P, J = 0x8A00, 0x849E                                         # donde carga cada bloque
MEDIO = 0xE450, 0xE450 + 0x992
# los trozos del primer bloque: (modulo, desde, hasta) en la direccion en que se cargan
TROZOS = (("musica", 0x8A00, 0x9000), ("traslado", 0x9000, 0x9070), ("corazon", 0x9070, 0x9100), ("bajo", 0x9100, 0xCC10))


def lee(*r):
    with open(os.path.join(*r), "rb") as f:
        return f.read()


def bloques():
    """{numero de bloque del TSX: datos}, los que llevan"""
    return {n: lee(W, "cinta", "block%02d.raw" % n) for n in range(4, 14)}


def cierra(marca, d):
    """Un bloque como los del Spectrum: la marca, los datos y el XOR de todo."""
    x = marca
    for v in d:
        x ^= v
    return bytes([marca]) + d + bytes([x])


def prepara():
    b, sale = bloques(), {}
    for n, x in NOMBRES.items():
        assert b[n] == x, n
    for n, (m, cab) in BINS.items():
        assert b[n][:6] == cab, m
        sale[m] = b[n][6:]
    for n in (12, 13):
        assert b[n] == cierra(0xFF, b[n][1:-1]), n
    p, j = b[12][1:-1], b[13][1:-1]
    for m, x, y in TROZOS:
        sale[m] = p[x - P:y - P]
    sale["medio"] = j[MEDIO[0] - J:MEDIO[1] - J]
    sale["juego"], sale["juego2"] = j[:MEDIO[0] - J], j[MEDIO[1] - J:]
    for m, d in sale.items():
        with open(os.path.join(W, m + ".raw"), "wb") as f:
            f.write(d)


def monta(d):
    def r(m):
        return lee(d, m + ".bin")
    datos = dict(NOMBRES)
    datos.update({n: cab + r(m) for n, (m, cab) in BINS.items()})
    for n, f in BASIC.items():
        with open(os.path.join(RAIZ, "src", f), encoding="ascii") as h:
            datos[n] = (h.read().rstrip("\n").replace("\n", "\r\n").encode("ascii") + b"\r\n").ljust(256, b"\x1A")
    datos[12] = cierra(0xFF, b"".join(r(m) for m, _x, _y in TROZOS))
    datos[13] = cierra(0xFF, r("juego") + r("medio") + r("juego2"))
    with open(os.path.join(RAIZ, "src", "cinta.json"), encoding="utf-8") as f:
        man = json.load(f)
    out = bytearray(b"ZXTape!\x1a" + bytes(man["version"]))
    for n, b in enumerate(man["blocks"]):
        head, pay = bytes.fromhex(b["head"]), datos.get(n, b"")
        out.append(b["id"])
        if b["id"] == 0x4B:
            out += struct.pack("<I", len(head) + len(pay))
        elif b["id"] == 0x10:
            head += struct.pack("<H", len(pay))
        out += head + pay
    return bytes(out)


def main():
    if sys.argv[1] == "prepara":
        prepara()
        return 0
    t = monta(sys.argv[2])
    h = hashlib.sha256(t).hexdigest()
    print("  la cinta: %d bytes  %s  %s" % (len(t), h, "IDENTICA a la original" if h == SHA else "DISTINTA"))
    return h != SHA


if __name__ == "__main__":
    sys.exit(main())
