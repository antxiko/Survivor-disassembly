; ==========================================================================
; SURVIVOR - MSX (Topo Soft) - el cargador
; ==========================================================================
; Generado por tools/mkasm.py a partir del trazado de flujo real.
; Los comentarios provienen de tools/../src/*.notes y estan anclados a
; direccion, de modo que sobreviven a un retrazado.
; ==========================================================================

	org 0x0ec00


; ----------------------------------------------------------------------
; DATOS letras_del_letrero: 128 dibujos de ocho lineas; en la memoria del
;   juego los pisa el programa
;   0xec00..0xf000  (1024 bytes)
DATA_letras_del_letrero:
	defb 007h,00fh,01ch,018h,030h,030h,030h,030h,0c0h,0e0h,070h,030h,018h,018h,018h,018h	; ec00  ....0000..p0....
	defb 030h,030h,030h,030h,030h,030h,030h,030h,018h,018h,018h,018h,018h,018h,018h,018h	; ec10  00000000........
	defb 03fh,03fh,030h,030h,030h,030h,030h,030h,0c0h,0e0h,070h,038h,018h,018h,018h,018h	; ec20  ??000000..p8....
	defb 00ch,00ch,00ch,00ch,00ch,00ch,00ch,00ch,001h,001h,001h,001h,001h,001h,001h,001h	; ec30  ................
	defb 080h,080h,080h,080h,080h,080h,080h,080h,0c0h,0c0h,0c0h,0c0h,0c0h,0c0h,0c0h,0c0h	; ec40  ................
	defb 0c0h,0c0h,0c0h,0c0h,0c0h,0c0h,0c0h,0c0h,018h,018h,018h,018h,018h,018h,018h,018h	; ec50  ................
	defb 007h,00fh,01ch,018h,030h,030h,030h,030h,0c0h,0e0h,070h,030h,018h,018h,018h,018h	; ec60  ....0000..p0....
	defb 03fh,03fh,030h,030h,030h,030h,030h,030h,0c0h,0e0h,070h,038h,018h,018h,018h,018h	; ec70  ??000000..p8....
	defb 030h,030h,030h,030h,030h,030h,030h,030h,018h,018h,018h,000h,000h,000h,000h,000h	; ec80  00000000........
	defb 030h,030h,030h,030h,030h,030h,030h,030h,018h,018h,018h,018h,018h,018h,018h,018h	; ec90  00000000........
	defb 030h,030h,030h,030h,030h,030h,030h,030h,018h,018h,018h,018h,018h,018h,018h,018h	; eca0  00000000........
	defb 006h,006h,006h,006h,006h,006h,006h,006h,003h,003h,003h,003h,003h,003h,003h,003h	; ecb0  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,0c0h,0c0h,0c0h,0c0h,0c0h,0c0h,0c0h,0c0h	; ecc0  ................
	defb 060h,060h,060h,060h,060h,060h,060h,060h,030h,030h,030h,030h,030h,030h,030h,030h	; ecd0  ````````00000000
	defb 030h,030h,030h,030h,030h,030h,030h,030h,018h,018h,018h,018h,018h,018h,018h,018h	; ece0  00000000........
	defb 030h,030h,030h,030h,030h,030h,030h,030h,018h,018h,018h,018h,018h,018h,018h,018h	; ecf0  00000000........
	defb 030h,030h,030h,030h,030h,030h,030h,030h,000h,000h,000h,000h,000h,000h,000h,000h	; ed00  00000000........
	defb 030h,030h,030h,030h,030h,030h,030h,030h,018h,018h,018h,018h,018h,018h,018h,018h	; ed10  00000000........
	defb 030h,030h,030h,030h,030h,030h,030h,030h,018h,018h,018h,018h,018h,018h,018h,018h	; ed20  00000000........
	defb 006h,006h,006h,006h,006h,003h,003h,003h,003h,003h,003h,003h,006h,006h,006h,006h	; ed30  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,0c0h,0c0h,0c0h,0c0h,0c0h,0c0h,0c0h,0c0h	; ed40  ................
	defb 060h,060h,060h,060h,060h,030h,030h,030h,030h,030h,030h,030h,060h,060h,060h,060h	; ed50  `````0000000````
	defb 030h,030h,030h,030h,030h,030h,030h,030h,018h,018h,018h,018h,018h,018h,018h,018h	; ed60  00000000........
	defb 030h,030h,030h,030h,030h,030h,030h,030h,018h,018h,018h,018h,018h,018h,018h,018h	; ed70  00000000........
	defb 018h,018h,00ch,00ch,006h,006h,003h,003h,000h,000h,000h,000h,000h,000h,000h,000h	; ed80  ................
	defb 030h,030h,030h,030h,030h,030h,030h,030h,018h,018h,018h,018h,018h,018h,018h,018h	; ed90  00000000........
	defb 030h,030h,030h,030h,030h,030h,030h,03fh,018h,018h,018h,018h,018h,038h,070h,0e0h	; eda0  0000000?.....8p.
	defb 003h,003h,003h,003h,003h,003h,003h,003h,006h,006h,006h,006h,006h,006h,006h,006h	; edb0  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,0c0h,0c0h,0c0h,0c0h,0c0h,0c0h,0c0h,0c0h	; edc0  ................
	defb 030h,030h,030h,030h,030h,030h,030h,030h,060h,060h,060h,060h,060h,060h,060h,060h	; edd0  00000000````````
	defb 030h,030h,030h,030h,030h,030h,030h,030h,018h,018h,018h,018h,018h,018h,018h,018h	; ede0  00000000........
	defb 030h,030h,030h,030h,030h,030h,030h,03fh,018h,018h,018h,018h,018h,038h,070h,0e0h	; edf0  0000000?.....8p.
	defb 001h,001h,000h,000h,000h,000h,000h,000h,080h,080h,0c0h,0c0h,060h,060h,030h,030h	; ee00  ............``00
	defb 030h,030h,030h,030h,030h,030h,030h,030h,018h,018h,018h,018h,018h,018h,018h,018h	; ee10  00000000........
	defb 03fh,033h,031h,031h,031h,031h,031h,031h,0c0h,000h,080h,080h,080h,080h,080h,080h	; ee20  ?3111111........
	defb 003h,001h,001h,001h,001h,001h,001h,001h,006h,08ch,08ch,08ch,08ch,08ch,08ch,08ch	; ee30  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,0c0h,0c0h,0c0h,0c0h,0c0h,0c0h,0c0h,0c0h	; ee40  ................
	defb 030h,018h,018h,018h,018h,018h,018h,018h,060h,0c0h,0c0h,0c0h,0c0h,0c0h,0c0h,0c0h	; ee50  0.......`.......
	defb 030h,030h,030h,030h,030h,030h,030h,030h,018h,018h,018h,018h,018h,018h,018h,018h	; ee60  00000000........
	defb 03fh,033h,031h,031h,031h,031h,031h,031h,0c0h,000h,080h,080h,080h,080h,080h,080h	; ee70  ?3111111........
	defb 000h,000h,000h,000h,000h,000h,000h,000h,018h,018h,018h,018h,018h,018h,018h,018h	; ee80  ................
	defb 030h,030h,030h,030h,030h,030h,030h,030h,018h,018h,018h,018h,018h,018h,018h,018h	; ee90  00000000........
	defb 030h,030h,030h,030h,030h,030h,030h,030h,0c0h,0c0h,0c0h,0c0h,0c0h,0c0h,060h,060h	; eea0  00000000......``
	defb 001h,001h,001h,001h,001h,001h,000h,000h,08ch,08ch,08ch,08ch,08ch,08ch,0d8h,0d8h	; eeb0  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,0c0h,0c0h,0c0h,0c0h,0c0h,0c0h,0c0h,0c0h	; eec0  ................
	defb 018h,018h,018h,018h,018h,018h,00dh,00dh,0c0h,0c0h,0c0h,0c0h,0c0h,0c0h,080h,080h	; eed0  ................
	defb 030h,030h,030h,030h,030h,030h,030h,030h,018h,018h,018h,018h,018h,018h,018h,018h	; eee0  00000000........
	defb 030h,030h,030h,030h,030h,030h,030h,030h,0c0h,0c0h,0c0h,0c0h,0c0h,0c0h,060h,060h	; eef0  00000000......``
	defb 000h,000h,000h,030h,030h,030h,030h,030h,018h,018h,018h,018h,018h,018h,018h,018h	; ef00  ...00000........
	defb 030h,030h,030h,030h,030h,030h,030h,030h,018h,018h,018h,018h,018h,018h,018h,018h	; ef10  00000000........
	defb 030h,030h,030h,030h,030h,030h,030h,030h,060h,060h,060h,060h,030h,030h,030h,030h	; ef20  00000000````0000
	defb 000h,000h,000h,000h,000h,000h,000h,000h,0d8h,0d8h,0d8h,0d8h,0d8h,0d8h,0d8h,0d8h	; ef30  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,0c0h,0c0h,0c0h,0c0h,0c0h,0c0h,0c0h,0c0h	; ef40  ................
	defb 00dh,00dh,00dh,00dh,00dh,00dh,00dh,00dh,080h,080h,080h,080h,080h,080h,080h,080h	; ef50  ................
	defb 030h,030h,030h,030h,030h,030h,030h,030h,018h,018h,018h,018h,018h,018h,018h,018h	; ef60  00000000........
	defb 030h,030h,030h,030h,030h,030h,030h,030h,060h,060h,060h,060h,030h,030h,030h,030h	; ef70  00000000````0000
	defb 030h,030h,030h,030h,018h,01ch,00fh,007h,018h,018h,018h,018h,030h,070h,0e0h,0c0h	; ef80  0000........0p..
	defb 030h,030h,030h,030h,018h,01ch,00fh,007h,018h,018h,018h,018h,030h,070h,0e0h,0c0h	; ef90  0000........0p..
	defb 030h,030h,030h,030h,030h,030h,030h,030h,030h,030h,018h,018h,018h,018h,018h,018h	; efa0  0000000000......
	defb 000h,000h,000h,000h,000h,000h,000h,000h,0d8h,0d8h,070h,070h,070h,070h,070h,070h	; efb0  ..........pppppp
	defb 000h,000h,000h,000h,000h,000h,000h,000h,0c0h,0c0h,0c0h,0c0h,0c0h,0c0h,0c0h,0c0h	; efc0  ................
	defb 00dh,00dh,007h,007h,007h,007h,007h,007h,080h,080h,000h,000h,000h,000h,000h,000h	; efd0  ................
	defb 030h,030h,030h,030h,018h,01ch,00fh,007h,018h,018h,018h,018h,030h,070h,0e0h,0c0h	; efe0  0000........0p..
	defb 030h,030h,030h,030h,030h,030h,030h,030h,030h,030h,018h,018h,018h,018h,018h,018h	; eff0  0000000000......

; ======================================================================
; CODIGO 0xf000..0xf0eb  (235 bytes)
; ======================================================================


lee_un_bloque:		; Los parametros, detras de la llamada; la LD-BYTES del Spectrum
	pop hl			;f000   ; saca HL, que se guardo antes de llegar aqui
	ld e,(hl)			;f001   ; E, byte bajo de la direccion leida
	inc hl			;f002   ; HL al byte siguiente, que es el que toca
	ld d,(hl)			;f003   ; D, byte alto de la direccion leida
	inc hl			;f004   ; HL al byte siguiente, que es el que toca
	push de			;f005   ; DE pasa a IX
	pop ix		;f006   ; y ya esta en IX
	ld e,(hl)			;f008   ; E, byte bajo de la direccion leida
	inc hl			;f009   ; HL al byte siguiente, que es el que toca
	ld d,(hl)			;f00a   ; D, byte alto: la rutina: Y vuelve por la pila
	inc hl			;f00b   ; HL al byte siguiente, para la proxima
	push hl			;f00c   ; guarda HL: se saca mas adelante, en otra parte
	ld hl,0f137h		;f00d   ; la rutina: Y vuelve por la pila
	push hl			;f010   ; guarda HL: se saca mas adelante, en otra parte
	ld a,008h		;f011
	out (0abh),a		;f013
	ld a,00eh		;f015
	out (0a0h),a		;f017   ; elige el registro del PSG
	ld a,004h		;f019
	ld (0f0ddh),a		;f01b   ; lo escribe dentro de la instruccion de 0xF0DC
	ld hl,0f0ebh		;f01e   ; los cuatro de leer la cinta, y un cero
	ld a,(hl)			;f021   ; lee los cuatro de leer la cinta, y un cero
	neg		;f022
	ld (0f082h),a		;f024   ; lo escribe dentro de la instruccion de 0xF081
	inc hl			;f027   ; HL al byte siguiente de los cuatro de leer la cinta, y un cero
	ld a,(hl)			;f028   ; lee los cuatro de leer la cinta, y un cero
	neg		;f029
	ld (0f09ch),a		;f02b   ; lo escribe dentro de la instruccion de 0xF09B
	inc hl			;f02e   ; HL al byte siguiente de los cuatro de leer la cinta, y un cero
	ld a,(hl)			;f02f   ; lee los cuatro de leer la cinta, y un cero
	neg		;f030
	ld (0f0a4h),a		;f032   ; lo escribe dentro de la instruccion de 0xF0A3
	inc hl			;f035   ; HL al byte siguiente de los cuatro de leer la cinta, y un cero
	ld a,(hl)			;f036   ; lee los cuatro de leer la cinta, y un cero
	neg		;f037
	ld (0f0b3h),a		;f039   ; lo escribe dentro de la instruccion de 0xF0B2
	scf			;f03c   ; acarreo: lee_un_bloque dice que no
	ld a,0ffh		;f03d
	inc d			;f03f
	ex af,af'			;f040   ; guarda A en el otro juego
	dec d			;f041
	di			;f042   ; sin interrupciones mientras: cuenta hasta que cambia la senial
	ld a,005h		;f043
	ld c,a			;f045
	cp a			;f046
lee_un_bloque_1:
	ret nz			;f047   ; sale de lee_un_bloque si no es igual
busca_el_tono:		; Espera un cambio en la senial
	call mide_un_cambio		;f048   ; cuenta hasta que cambia la senial
	jr nc,lee_un_bloque_1		;f04b   ; no: atras, a 0xF047: cuenta hasta que cambia la senial
	ld hl,00415h		;f04d
busca_el_tono_1:
	djnz busca_el_tono_1		;f050   ; repite desde 0xF050, B vueltas
	dec hl			;f052
	ld a,h			;f053   ; queda algo en HL?
	or l			;f054   ; cero si los dos bytes de HL lo son
	jr nz,busca_el_tono_1		;f055   ; no: atras, a 0xF050
	call mide_dos_cambios		;f057   ; un bit entero
	jr nc,lee_un_bloque_1		;f05a   ; no: atras, a 0xF047: cuenta hasta que cambia la senial
busca_el_tono_2:
	ld b,09ch		;f05c
	call mide_dos_cambios		;f05e   ; un bit entero
	jr nc,lee_un_bloque_1		;f061   ; no: atras, a 0xF047: cuenta hasta que cambia la senial
	ld a,0c6h		;f063
	cp b			;f065
	jr nc,busca_el_tono		;f066   ; no: espera un cambio en la senial
	inc h			;f068
	jr nz,busca_el_tono_2		;f069   ; no: atras, a 0xF05C: un bit entero
espera_la_sincronia:		; El pulso corto
	ld b,0c9h		;f06b
	call mide_un_cambio		;f06d   ; cuenta hasta que cambia la senial
	jr nc,lee_un_bloque_1		;f070   ; no: atras, a 0xF047: cuenta hasta que cambia la senial
	ld a,b			;f072
	cp 0d4h		;f073
	jr nc,espera_la_sincronia		;f075   ; no: el pulso corto
	call mide_un_cambio		;f077   ; cuenta hasta que cambia la senial
	ret nc			;f07a   ; sale de espera_la_sincronia si mide_un_cambio vuelve con NC
	ld a,c			;f07b
	xor 003h		;f07c
	ld c,a			;f07e
	ld h,000h		;f07f
	ld b,0b0h		;f081   ; el numero se escribe aqui desde 0xF024: los cuatro de leer la cinta, y un cero
	jr un_byte_leido_4		;f083   ; adelante, a 0xF09D: un bit entero
un_byte_leido:		; El primero es la marca
	ex af,af'			;f085   ; guarda A en el otro juego
	jr nz,un_byte_leido_1		;f086   ; no: adelante, a 0xF08D
	ld (ix+000h),l		;f088
	jr un_byte_leido_2		;f08b   ; adelante, a 0xF097
un_byte_leido_1:
	rr c		;f08d
	xor l			;f08f
	ret nz			;f090   ; sale de un_byte_leido si no es cero
	ld a,c			;f091
	rla			;f092
	ld c,a			;f093
	inc de			;f094   ; DE al byte siguiente, para la proxima
	jr un_byte_leido_3		;f095   ; adelante, a 0xF099: un bit entero
un_byte_leido_2:
	inc ix		;f097   ; IX al byte siguiente
un_byte_leido_3:
	dec de			;f099
	ex af,af'			;f09a   ; recupera el A guardado: un bit entero
	ld b,0b2h		;f09b   ; el numero se escribe aqui desde 0xF02B
un_byte_leido_4:
	ld l,001h		;f09d
un_bit:		; Largo o corto; el color del borde sigue a la cinta
	call mide_dos_cambios		;f09f   ; un bit entero
	ret nc			;f0a2   ; sale de un_bit si mide_dos_cambios vuelve con NC
	ld a,0cbh		;f0a3   ; el numero se escribe aqui desde 0xF032
	cp b			;f0a5
	ld a,004h		;f0a6
	jp c,un_bit_1		;f0a8   ; si: adelante, a 0xF0AD
	ld a,001h		;f0ab
un_bit_1:
	ld (0f0ddh),a		;f0ad   ; lo escribe dentro de la instruccion de 0xF0DC
	rl l		;f0b0
	ld b,0b0h		;f0b2   ; el numero se escribe aqui desde 0xF039
	jp nc,un_bit		;f0b4   ; no: largo o corto
	ld a,h			;f0b7
	xor l			;f0b8
	ld h,a			;f0b9
	ld a,d			;f0ba   ; DE es cero?
	or e			;f0bb   ; cero si los dos bytes de DE lo son
	jr nz,un_byte_leido		;f0bc   ; no: el primero es la marca
	ld a,h			;f0be
	cp 001h		;f0bf
	ret			;f0c1   ; sale con las banderas de esa comparacion de un_bit
mide_dos_cambios:		; Un bit entero
	call mide_un_cambio		;f0c2   ; cuenta hasta que cambia la senial
	ret nc			;f0c5   ; sale de mide_dos_cambios si mide_un_cambio vuelve con NC
mide_un_cambio:		; Cuenta hasta que cambia la senial
	ld a,016h		;f0c6
mide_un_cambio_1:
	dec a			;f0c8
	jr nz,mide_un_cambio_1		;f0c9   ; no: atras, a 0xF0C8
	and a			;f0cb   ; mira si A es cero
mide_un_cambio_2:
	inc b			;f0cc
	ret z			;f0cd   ; sale de mide_un_cambio si es cero
	ld a,000h		;f0ce
	in a,(0a2h)		;f0d0
	cpl			;f0d2
	xor c			;f0d3
	and 080h		;f0d4
	jp z,mide_un_cambio_2		;f0d6   ; si: atras, a 0xF0CC
	ld a,c			;f0d9
	cpl			;f0da
	ld c,a			;f0db
	and 004h		;f0dc   ; el numero se escribe aqui desde 0xF01B y 0xF0AD: elige el registro del PSG
	out (099h),a		;f0de   ; al VDP
	ld a,087h		;f0e0
	out (099h),a		;f0e2   ; al VDP
	ld a,c			;f0e4
	and 007h		;f0e5
	or 008h		;f0e7
	scf			;f0e9   ; acarreo: mide_un_cambio dice que no
	ret			;f0ea   ; sale con acarreo de mide_un_cambio

; ----------------------------------------------------------------------
; DATOS tiempos: Los cuatro de leer la cinta, y un cero
;   0xf0eb..0xf0f0  (5 bytes)
DATA_tiempos:
	defb 043h,041h,02ch,043h,000h	; f0eb

; ======================================================================
; CODIGO 0xf0f0..0xf120  (48 bytes)
; ======================================================================


letrero_de_carga:		; Pantalla de texto con letras grandes, y a leer
	ld a,001h		;f0f0
	ld (0f3ebh),a		;f0f2
	ld a,001h		;f0f5
	ld (0f3eah),a		;f0f7
	ld a,000h		;f0fa
	ld (0f3e9h),a		;f0fc
	call 00072h		;f0ff   ; BIOS INIGRP - Switches to SCREEN 2 (high resolution screen with 256*192 pixels)
	ld hl,0ec00h		;f102   ; 128 dibujos de ocho lineas
	ld de,00840h		;f105
	ld b,008h		;f108   ; 8 vueltas
letrero_de_carga_1:
	push bc			;f10a   ; guarda BC mientras llama a la BIOS
	ld bc,00080h		;f10b
	call 0005ch		;f10e   ; BIOS LDIRVM - Block transfers to VRAM from memory | LDIRVM: de la memoria a la VRAM
	ex de,hl			;f111   ; HL pasa a DE: LDIRVM: de la memoria a la VRAM
	inc d			;f112
	pop bc			;f113   ; BC otra vez: donde va y cuanto mide
	djnz letrero_de_carga_1		;f114   ; repite desde 0xF10A, 8 vueltas: LDIRVM: de la memoria a la VRAM
	ld sp,0f300h		;f116
	ld hl,0f120h		;f119   ; donde va y cuanto mide
pide_un_bloque:		; Los parametros van detras
	push hl			;f11c   ; guarda HL: se saca mas adelante, en otra parte
	jp lee_un_bloque		;f11d   ; los parametros, detras de la llamada

; ----------------------------------------------------------------------
; DATOS primer_bloque: Donde va y cuanto mide
;   0xf120..0xf124  (4 bytes)
DATA_primer_bloque:
	defb 000h,08ah,010h,042h	; f120

; ======================================================================
; CODIGO 0xf124..0xf154  (48 bytes)
; ======================================================================


tras_el_primer_bloque:		; Lo ejecuta en 0x9000
	ld bc,pide_el_segundo		;f124
	ld de,09000h		;f127
	push bc			;f12a   ; guarda BC: se saca mas adelante, en otra parte
	push de			;f12b   ; guarda DE: se saca mas adelante, en otra parte
	ret c			;f12c   ; sale de tras_el_primer_bloque si hay acarreo
pide_el_segundo:		; Con 0xE400 en la pila
	ld b,0e4h		;f12d
	ld hl,0f15ah		;f12f
	xor a			;f132   ; A a cero, y sin acarreo
	ld c,a			;f133
	push bc			;f134   ; guarda BC: se saca mas adelante, en otra parte
	jr $-25		;f135   ; los parametros van detras
motor_fuera:		; Y vuelve por la pila
	ld a,009h		;f137
	out (0abh),a		;f139
	ei			;f13b   ; vuelven las interrupciones, y con ellas la musica
	ret c			;f13c   ; sale de motor_fuera si hay acarreo
	ld hl,0849eh		;f13d
	ld d,h			;f140
	ld e,l			;f141
	inc de			;f142   ; DE al byte siguiente, para la proxima
	ld (hl),000h		;f143
	ld bc,06b31h		;f145
	ldir		;f148   ; copia BC bytes de HL a DE
	ld a,00ch		;f14a
	ld (0f3e9h),a		;f14c
	ld e,013h		;f14f
	jp 0406fh		;f151

; ----------------------------------------------------------------------
; DATOS segundo_bloque: Seis bytes sin uso, y donde va y cuanto mide
;   0xf154..0xf15e  (10 bytes)
DATA_segundo_bloque:
	defb 000h,07eh,080h,07eh,080h,07eh,09eh,084h,032h,06bh	; f154  .~.~.~..2k

; ======================================================================
; CODIGO 0xf15e..0xf164  (6 bytes)
; ======================================================================


tras_el_segundo_bloque:		; Entra en el juego
	ret c			;f15e   ; sale de tras_el_segundo_bloque si hay acarreo
	ld b,0c0h		;f15f
	jp 0c350h		;f161

; ----------------------------------------------------------------------
; DATOS resto_F164: Lo que habia en la memoria al grabar la cinta
;   0xf164..0xf171  (13 bytes)
DATA_resto_F164:
	defb 0c3h,07eh,000h,07eh,080h,07eh,06eh,0f1h,077h,0f2h,000h,07eh,081h	; f164  .~.~.~n.w..~.
