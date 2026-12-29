# Under the hood

## The figures

| | |
|---|---|
| Dump | sha1 `2125fa25bdcaf2deb9dad280d61ba67fb4643294` |
| Bytes in the listings | 50,001 |
| Code | 11,206 bytes |
| Data, all of it named | 38,795 bytes |
| Instructions | 6,286, 4,767 of them commented: 75.8% |

Reassembled, the nine listings give **the whole tape, byte for byte**.

The names of the routines, the variables and the data were written by hand. Almost all the comments are written by a program of ours from those names. Names and comments are in Spanish.

## The listings

| | |
|---|---|
| `topo.asm` | the Topo Soft intro |
| `cargador.asm` | reads the two blocks |
| `traslado.asm` | shares the first one out across memory |
| `musica.asm`, `corazon.asm` | the music, and the part that shows the loading screen |
| `bajo.asm` | the loading screen, the scenery pieces, the map and the rooms |
| `medio.asm` | more drawings and the outside areas |
| `juego.asm`, `juego2.asm` | the program |

![the intro](imagenes/presentacion.gif)

## A room is made of bands

Each ordinary room is described in **about 19 bytes**. The most important ones say which bands it has: ceiling, wall, floor. Each band is eight pieces of 32 by 32 pixels. The rest is colours, objects, characters, and where the grilles and the lift lead.

The game prepares the whole room in a clean copy. On each turn it restores it into another copy, paints stars and creatures on top, and sends to the screen only the part that changes.

## The colours are the Spectrum's

They are stored as on the Spectrum and translated for the MSX on their way to the screen, with a table of 16.

## The body is made of sprites

The monster's body is the only thing that uses the MSX's sprites. The game makes them itself when it starts: it paints each posture, reads it back and stores it in video memory.

| In `juego.asm` | |
|---|---|
| `mira_si_lo_pilla` (0x856A) | whether it catches a human |
| `mueve_el_vehiculo` (0x8690) | the vehicle |
| `cuida_la_vaina` (0x8902) | the nests and the pods |
| `compara_con_la_rejilla` (0x92B0) | checking pixel by pixel whether something touches it |
| `ha_tocado_algo` (0x9357) | what happens then |
| `interrupcion` (0x9801) | the interrupt |
| `mueve_a_los_de_la_sala` (0x99E8) | the creatures of the room and their lists of steps |
| `banda_de_piezas` (0xC66B) | building one band of scenery |
| `lee_la_sala` (0xC738) | reading a room |
| `mueve_al_monstruo` (0xC95E) | moving the monster |
| `el_final` (0xD4A8) | the ending |
| `una_vuelta` (0xD883) | one whole turn of the game |
| `pinta_el_dibujo` (0xE0E0) | painting a drawing |


## Checked

- Devouring, laying pods, spitting, jumping and the lift, measuring both levels.
- The tenth pod and the ending, until it goes back to the menu.
- The hidden area: you can walk in, and its nest counts.
- That the whole ship builds: every room on the map.
- The encrypted text, against what appears on screen.

**Not checked:** we have not tried it on a real MSX, nor with a joystick. We have not played a whole game: each room was entered directly. We have not looked into which bug causes each kind of death. And nobody has heard these sounds next to the originals.

## Rebuilding it

Put your tape in the root as `survivor.tsx` and run `make`. With an MSX1 BIOS in the `MSX_BIOS` variable, `make imagenes`, `make gif`, `make sonidos` and `make test_juego` rebuild the rest.
