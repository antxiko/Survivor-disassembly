# Por dentro

## Las cifras

| | |
|---|---|
| Volcado | sha1 `2125fa25bdcaf2deb9dad280d61ba67fb4643294` |
| Bytes en los listados | 50.001 |
| Código | 11.206 bytes |
| Datos, todos con nombre | 38.795 bytes |
| Instrucciones | 6.286, comentadas 4.767: el 75,8 % |

Reensamblados, los nueve listados dan **la cinta entera, byte a byte**.

A mano van los nombres de las rutinas, de las variables y de los datos. Casi todos los comentarios los escribe un programa nuestro a partir de esos nombres.

## Los listados

| | |
|---|---|
| `topo.asm` | la presentación de Topo Soft |
| `cargador.asm` | lee los dos bloques |
| `traslado.asm` | reparte el primero por la memoria |
| `musica.asm`, `corazon.asm` | la música, y la que enseña la pantalla de carga |
| `bajo.asm` | la pantalla de carga, las piezas de los decorados, el mapa y las salas |
| `medio.asm` | más dibujos y las zonas exteriores |
| `juego.asm`, `juego2.asm` | el programa |

![la presentación](../imagenes/presentacion.gif)

## Una sala son bandas

Cada sala normal se describe con **unos 19 bytes**. Los más importantes dicen qué bandas lleva: el techo, la pared, el suelo. Cada banda son ocho piezas de 32 por 32 puntos. El resto son los colores, los objetos, los personajes y a dónde llevan las rejillas y el ascensor.

El juego prepara la sala entera en una copia limpia. En cada vuelta la repone en otra copia, pinta encima estrellas y seres, y manda a la pantalla solo la parte que cambia.

## Los colores son del Spectrum

Se guardan como en el Spectrum y se traducen al MSX al mandarlos a la pantalla, con una tabla de 16.

## El cuerpo va en sprites

El cuerpo del monstruo es lo único que usa los sprites del MSX. El propio juego los fabrica al arrancar: pinta cada postura, la lee y la guarda en la memoria de vídeo.

| En `juego.asm` | |
|---|---|
| `mira_si_lo_pilla` (0x856A) | si pilla a un humano |
| `mueve_el_vehiculo` (0x8690) | el vehículo |
| `cuida_la_vaina` (0x8902) | los nidos y las vainas |
| `compara_con_la_rejilla` (0x92B0) | mirar si algo le toca, punto a punto |
| `ha_tocado_algo` (0x9357) | lo que le pasa entonces |
| `interrupcion` (0x9801) | la interrupción |
| `mueve_a_los_de_la_sala` (0x99E8) | los seres de la sala y sus listas de pasos |
| `banda_de_piezas` (0xC66B) | montar una banda del decorado |
| `lee_la_sala` (0xC738) | leer una sala |
| `mueve_al_monstruo` (0xC95E) | mover al monstruo |
| `el_final` (0xD4A8) | el final |
| `una_vuelta` (0xD883) | una vuelta entera de la partida |
| `pinta_el_dibujo` (0xE0E0) | pintar un dibujo |


## Comprobado

- Devorar, poner vainas, escupir, saltar y el ascensor, midiendo los dos niveles.
- La décima vaina y el final, hasta volver al menú.
- La zona oculta: se entra andando, y su nido cuenta.
- Que la nave se monta entera: todas las salas del mapa.
- El texto cifrado, contra lo que sale en la pantalla.

**Sin comprobar:** no lo hemos probado en un MSX de verdad, ni con joystick. No hemos jugado una partida entera: a cada sala se ha entrado directamente. No hemos mirado qué bicho hace cada tipo de muerte. Y nadie ha oído estos sonidos al lado de los originales.

## Rehacerlo

Pon tu cinta en la raíz como `survivor.tsx` y ejecuta `make`. Con la BIOS de un MSX1 en la variable `MSX_BIOS`, `make imagenes`, `make gif`, `make sonidos` y `make test_juego` rehacen lo demás.
