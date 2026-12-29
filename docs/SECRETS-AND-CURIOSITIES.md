# Secrets and curiosities

## The area that is not on the map

You need ten pods, and on the game's map there are only **nine nests**. The tenth is in an area the map does not mark:

![the hidden area](imagenes/zona_oculta.png)

*The empty squares of the map hold a zero. And zero does not mean "nothing": it is the description of this area.*

You get there by leaving an outside area **towards where there seems to be nothing**. We walked in from the right side of the area on deck 25, column 6:

![entering the hidden area](imagenes/a_la_zona_oculta.gif)

*We went straight into the area on deck 25; the rest, with the keys.*

The nest is at the bottom left. **Without it, the game cannot be finished.**

## The ending is encrypted

![the ending](imagenes/el_final.gif)

*Nine pods are taken as laid, and the monster lays the tenth with the keys.*

Anyone poking through the tape for texts will find the menu, but **not the ending**. Each letter is stored 40 below its value, so it could not be read without finishing the game.

It says: *LA ODISEA HA TERMINADO, LA NAVE ACABA DE SER SOMETIDA Y LA RAZA VUELVE A IMPERAR EN EL UNIVERSO*. In English: **the odyssey is over, the ship has just been conquered, and the race rules the universe again**.

## The numbers on the panel mislead

The top vital level is not 50,000: it is 5,000, with a zero painted behind it that never changes. And the attack is not a percentage: it is a number up to 999 whose last digit is covered by the % sign.

## It counts the humans, and does not say so

The game keeps count of how many you have devoured (0xD6D0). **Nothing reads it**: not the panel, not the ending.

## The loader jumps without saying where

The loader uses no variables for where to put each block: it writes the data **right behind the call instruction itself** and takes it from the stack, where the Z80 had stored the way back. And if the read goes well, it carries on along another path that was also tucked into the stack.

## The clock, in mode 2

Instead of using the system's hook, it fills 257 bytes in a row with the same number, 0x84. It is a classic trick that makes the Z80 **always jump to the same place** (0x8484) whatever happens. There it finds a single jump to the real routine.

## Patched routines

Between routines there are gaps filled with a repeating pattern, and many tiny pieces, two or three instructions long, live in those gaps. It looks like a conversion made by **patching the finished Spectrum program** rather than assembling it again. *That is our impression; nothing in the tape says so.*
