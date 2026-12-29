# Secretos y curiosidades

## La zona que no está en el mapa

Hacen falta diez vainas y en el mapa del juego solo hay **nueve nidos**. El décimo está en una zona que el mapa no marca:

![la zona oculta](../imagenes/zona_oculta.png)

*Las casillas vacías del mapa guardan un cero. Y el cero no es "nada": es la descripción de esta zona.*

Se llega saliendo de una zona exterior **hacia donde parece que no hay nada**. Nosotros hemos entrado, andando, por la derecha de la zona de la planta 25, columna 6:

![entrando en la zona oculta](../imagenes/a_la_zona_oculta.gif)

*Se entra directamente en la zona de la planta 25; el resto, con las teclas.*

El nido está abajo a la izquierda. **Sin él, el juego no se puede acabar.**

## El final está cifrado

![el final](../imagenes/el_final.gif)

*Se dan por puestas nueve vainas, y la décima la pone el monstruo con las teclas.*

Si alguien curiosea la cinta buscando textos, encuentra el menú, pero **no el final**. Cada letra está guardada con 40 menos de lo que vale. Así no se podía leer sin acabar el juego.

Dice: **LA ODISEA HA TERMINADO, LA NAVE ACABA DE SER SOMETIDA Y LA RAZA VUELVE A IMPERAR EN EL UNIVERSO**.

## Los números del panel engañan

El nivel vital máximo no es 50.000: es 5.000, con un cero pintado detrás que no cambia nunca. Y el ataque no es un porcentaje: es un número hasta 999 al que se le tapa la última cifra con el signo %.

## Cuenta los humanos, y no lo dice

El juego lleva la cuenta de cuántos has devorado (0xD6D0). **Nadie la lee**: ni el panel, ni el final.

## El cargador salta sin decir a dónde

El cargador no usa variables para saber dónde poner cada bloque: escribe los datos **detrás de la propia instrucción de llamada** y los saca de la pila, donde el Z80 había guardado por dónde volver. Y si la lectura sale bien, sigue por otro camino metido también en la pila.

## El reloj, en modo 2

En vez de usar el gancho del sistema, llena 257 bytes seguidos con el mismo número, 0x84. Es un truco clásico para que el Z80 salte **siempre al mismo sitio** (0x8484) pase lo que pase. Allí hay un único salto a la rutina de verdad.

## Rutinas remendadas

Entre rutina y rutina quedan huecos llenos con un dibujo que se repite. Muchos trozos mínimos, de dos o tres instrucciones, viven en esos huecos. Parece una conversión hecha **parcheando el programa del Spectrum** ya montado, en vez de volver a ensamblarlo. *Es nuestra impresión, no lo dice en ninguna parte.*
