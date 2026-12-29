#!/usr/bin/env python3
"""EL CONTENIDO de la web de este juego: lo unico que es de este juego. Las cifras las comprueba tests/test_web.py."""

NOMBRE = 'Survivor'
EDITOR = 'Topo Soft'
ANIO = 1987
REPOSITORIO = 'https://github.com/antxiko/Survivor-disassembly'
SHA1 = '2125fa25bdcaf2deb9dad280d61ba67fb4643294'
TAM = 50001
CODIGO = 11206
DATOS = 38795
RUTINAS = 719
INSTRUCCIONES = 6286
COMENTARIOS = 4767


def densidad(idioma):
    """El porcentaje comentado, con la coma o el punto de cada idioma."""
    d = "%.1f" % (100.0 * COMENTARIOS / INSTRUCCIONES)
    return d.replace(".", ",") if idioma == "es" else d


PIE_LEGAL = {'es': '<em>Survivor</em> es un juego de Topo Soft de 1987 para MSX. Todos los derechos sobre el juego siguen siendo de sus '
       'titulares. Este trabajo es de preservaci&oacute;n, estudio y documentaci&oacute;n, y la imagen del original no se '
       'distribuye.',
 'en': '<em>Survivor</em> is a 1987 Topo Soft game for the MSX. All rights in the game remain with their holders. This is '
       'preservation, study and documentation work, and the image of the original is not distributed.'}

PORTADA = {'es': {'titulo': 'Survivor - desensamblado comentado',
        'claim': 'Aqu&iacute; <b>el monstruo eres t&uacute;</b>: deja diez vainas en una nave y c&oacute;mete a la '
                 'tripulaci&oacute;n. Con <b>la nave entera</b>, sala a sala, <b>la zona oculta</b> sin la que no se puede '
                 'acabar y <b>el final cifrado</b>.',
        'ficha': ['Topo Soft - <b>1987</b>',
                  '<b>un</b> jugador',
                  '<b>cinta</b>',
                  '<b>MSX</b>, 64 KB',
                  'Volcado <b>2125fa25...</b>'],
        'aviso': '<b>Aqu&iacute; no hay capturas de otro emulador.</b> Cada imagen sale de <b>los datos de la cinta</b> o de '
                 '<b>ejecutarla</b> en un emulador nuestro.'},
 'en': {'titulo': 'Survivor - commented disassembly',
        'claim': 'Here <b>you are the monster</b>: leave ten pods in a spaceship and eat the crew. With <b>the whole ship</b>, '
                 'room by room, <b>the hidden area</b> you cannot finish without, and <b>an encrypted ending</b>.',
        'ficha': ['Topo Soft - <b>1987</b>', '<b>one</b> player', '<b>tape</b>', '<b>MSX</b>, 64 KB', 'Dump <b>2125fa25...</b>'],
        'aviso': "<b>There are no screenshots from another emulator here.</b> Every picture comes from <b>the tape's own "
                 'data</b> or from <b>running it</b> on an emulator of ours.'}}

PAGINAS = [[('THE-GAME.html', 'EL-JUEGO.html', 'The game', 'El juego', 'keys, levels and pods', 'teclas, niveles y vainas'),
  ('THE-SHIP.html', 'LA-NAVE.html', 'The ship', 'La nave', 'the whole plan, room by room', 'el plano entero, sala a sala'),
  ('THE-CREATURES.html',
   'LOS-SERES.html',
   'The creatures',
   'Los seres',
   'you, them and what you eat',
   't&uacute;, ellos y lo que comes'),
  ('THE-SOUND.html', 'EL-SONIDO.html', 'The sound', 'El sonido', 'one tune and 25 effects', 'una m&uacute;sica y 25 efectos'),
  ('THE-TEXTS.html', 'LOS-TEXTOS.html', 'The texts', 'Los textos', 'everything it says, translated', 'todo lo que dice')],
 [('SECRETS-AND-CURIOSITIES.html',
   'SECRETOS-Y-FALLOS.html',
   'Secrets',
   'Secretos',
   'the hidden area and the encrypted ending',
   'la zona oculta y el final cifrado')],
 [('UNDER-THE-HOOD.html', 'POR-DENTRO.html', 'Under the hood', 'Por dentro', 'how it is made', 'c&oacute;mo est&aacute; hecho')]]

VIEJAS = {}

LOGOTIPO = 'pantalla_carga.png'
