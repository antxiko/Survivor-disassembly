; ==========================================================================
; SURVIVOR - MSX (Topo Soft) - el programa, detras de lo que se baja
; ==========================================================================
; Generado por tools/mkasm.py a partir del trazado de flujo real.
; Los comentarios provienen de tools/../src/*.notes y estan anclados a
; direccion, de modo que sobreviven a un retrazado.
; ==========================================================================

	org 0x0ede2


; ----------------------------------------------------------------------
; DATOS efectos_2: Los del 13 en adelante, como los de 0x8A1A
;   0xede2..0xeed0  (238 bytes)
DATA_efectos_2:
	defb 00bh,058h,00ch,002h,00dh,001h,006h,006h,007h,007h,004h,00ah,010h,00bh,05ch,00ch	; ede2  .X............\.
	defb 003h,00dh,007h,006h,007h,002h,008h,010h,009h,011h,00bh,076h,00ch,005h,00dh,003h	; edf2  ...........v....
	defb 006h,000h,02fh,001h,002h,007h,008h,008h,010h,00bh,0c8h,00dh,001h,006h,006h,01fh	; ee02  ../.............
	defb 007h,001h,008h,010h,00bh,0f4h,00ch,001h,00dh,002h,005h,006h,001h,007h,001h,008h	; ee12  ................
	defb 010h,00bh,0c8h,00dh,009h,006h,006h,022h,007h,001h,008h,01ah,00bh,036h,00ch,01dh	; ee22  .......".....6..
	defb 00dh,001h,00dh,000h,05eh,001h,004h,002h,02fh,003h,002h,004h,077h,005h,001h,007h	; ee32  ....^.../...w...
	defb 038h,008h,010h,009h,010h,00ah,017h,00bh,020h,00ch,04eh,00dh,001h,007h,000h,003h	; ee42  8....... .N.....
	defb 001h,003h,007h,008h,008h,010h,00bh,0dch,00ch,005h,00dh,001h,007h,000h,03fh,001h	; ee52  ..............?.
	defb 001h,007h,008h,008h,010h,00bh,0f4h,00ch,001h,00dh,001h,006h,002h,0cbh,007h,010h	; ee62  ................
	defb 009h,010h,00bh,0c4h,00ch,009h,00dh,001h,007h,006h,001h,007h,002h,009h,010h,00bh	; ee72  ................
	defb 08ah,00ch,003h,00dh,001h,00ch,003h,004h,007h,001h,008h,010h,00bh,0fah,00dh,001h	; ee82  ................
	defb 00bh,000h,017h,001h,001h,002h,02fh,003h,002h,004h,00dh,007h,038h,008h,010h,009h	; ee92  ....../.....8...
	defb 010h,00ah,010h,00bh,010h,00ch,027h,005h,006h,001h,007h,001h,008h,010h,00bh,004h	; eea2  ......'.........
	defb 00dh,001h,005h,006h,001h,007h,001h,008h,010h,00bh,0c8h,00dh,00fh,008h,004h,017h	; eeb2  ................
	defb 005h,001h,006h,005h,007h,024h,00ah,010h,00bh,03ch,00ch,00fh,00dh,00eh	; eec2  .....$...<....

; ======================================================================
; CODIGO 0xeed0..0xef83  (179 bytes)
; ======================================================================


prepara_los_sprites:		; Los dibuja en la copia y los manda a la VRAM
	ld hl,03800h		;eed0
	ld a,000h		;eed3
prepara_los_sprites_1:
	push af			;eed5   ; guarda A y banderas mientras llama a un_dibujo_a_sprites
	ld b,a			;eed6
	ld c,000h		;eed7
	call un_dibujo_a_sprites		;eed9   ; de puntos por filas a sprites de 16 por 16
	pop af			;eedc   ; A y banderas otra vez, como en 0xEED5
	inc a			;eedd
	cp 00eh		;eede   ; 0x0E?
	jr nz,prepara_los_sprites_1		;eee0   ; no: atras, a 0xEED5: de puntos por filas a sprites de 16 por 16
	ld hl,03c00h		;eee2
	ld a,000h		;eee5
prepara_los_sprites_2:
	push af			;eee7   ; guarda A y banderas mientras llama a un_dibujo_a_sprites
	ld b,a			;eee8
	ld c,080h		;eee9
	call un_dibujo_a_sprites		;eeeb   ; de puntos por filas a sprites de 16 por 16
	pop af			;eeee   ; A y banderas otra vez, como en 0xEEE7
	inc a			;eeef
	cp 00eh		;eef0   ; 0x0E?
	jr nz,prepara_los_sprites_2		;eef2   ; no: atras, a 0xEEE7: de puntos por filas a sprites de 16 por 16
	ld hl,01c00h		;eef4
	ld c,000h		;eef7
	ld b,002h		;eef9   ; 2 vueltas
prepara_los_sprites_3:
	push bc			;eefb   ; guarda BC mientras llama a un_dibujo_a_sprites
	ld a,00fh		;eefc
prepara_los_sprites_4:
	push af			;eefe   ; guarda A y banderas mientras llama a un_dibujo_a_sprites
	ld b,a			;eeff
	call un_dibujo_a_sprites		;ef00   ; de puntos por filas a sprites de 16 por 16
	pop af			;ef03   ; A y banderas otra vez, como en 0xEEFE
	inc a			;ef04
	cp 011h		;ef05   ; 0x11?
	jr nz,prepara_los_sprites_4		;ef07   ; no: atras, a 0xEEFE: de puntos por filas a sprites de 16 por 16
	ld hl,01d00h		;ef09
	pop bc			;ef0c   ; BC otra vez, como en 0xEEFB
	ld c,080h		;ef0d
	djnz prepara_los_sprites_3		;ef0f   ; repite desde 0xEEFB, 2 vueltas: de puntos por filas a sprites de 16
	ret			;ef11   ; fin de prepara_los_sprites
un_dibujo_a_sprites:		; De puntos por filas a sprites de 16 por 16
	push bc			;ef12   ; guarda BC: el bucle lo gasta
	push hl			;ef13   ; guarda HL, que saldra en DE
	push bc			;ef14   ; guarda BC: el bucle lo gasta
	ld hl,00000h		;ef15
	ld b,005h		;ef18   ; 5 vueltas
un_dibujo_a_sprites_1:
	push bc			;ef1a   ; guarda BC: el bucle lo gasta
	push hl			;ef1b   ; guarda HL: el bucle lo gasta
	ld e,l			;ef1c
	ld d,h			;ef1d
	inc de			;ef1e   ; DE al byte siguiente, para la proxima
	ld (hl),000h		;ef1f
	ld bc,00020h		;ef21   ; 32 bytes
	ldir		;ef24   ; copia BC bytes de HL a DE
	pop hl			;ef26   ; HL otra vez, como en 0xEF1B
	inc h			;ef27
	pop bc			;ef28   ; BC otra vez, como en 0xEF1A
	djnz un_dibujo_a_sprites_1		;ef29   ; repite desde 0xEF1A, 5 vueltas
	pop bc			;ef2b   ; BC otra vez, como en 0xEF14
	ld h,001h		;ef2c
	ld de,00000h		;ef2e
	ld a,b			;ef31
	cp 003h		;ef32   ; 3?
	jr nc,un_dibujo_a_sprites_2		;ef34   ; no: adelante, a 0xEF37: B, en DE, con el color C
	dec d			;ef36
un_dibujo_a_sprites_2:
	ld a,c			;ef37
	ld c,000h		;ef38
	call 0e0e0h		;ef3a   ; B, en DE, con el color C
	ld hl,0d644h		;ef3d   ; el ancho del dibujo
	ld a,(hl)			;ef40   ; lee el ancho del dibujo
	add a,a			;ef41   ; x 8: el ancho del dibujo
	add a,a			;ef42   ; x 8: el ancho del dibujo
	add a,a			;ef43   ; x 8: el ancho del dibujo
	ld c,a			;ef44   ; el ancho del dibujo + el + el + el ancho del, a C
	ld a,b			;ef45
	ld b,000h		;ef46
	inc hl			;ef48   ; HL al byte siguiente de el ancho del dibujo
	cp 003h		;ef49   ; 3?
	jr nc,un_dibujo_a_sprites_3		;ef4b   ; no: adelante, a 0xEF4E
	dec (hl)			;ef4d   ; el ancho del dibujo - 1
un_dibujo_a_sprites_3:
	cp 006h		;ef4e   ; 6?
	jr nz,un_dibujo_a_sprites_4		;ef50   ; no: adelante, a 0xEF59
	ld a,004h		;ef52
	ld hl,00100h		;ef54
	jr un_dibujo_a_sprites_7		;ef57   ; adelante, a 0xEF70: BC bytes de HL a DE
un_dibujo_a_sprites_4:
	cp 00ah		;ef59   ; 0x0A?
	jr c,un_dibujo_a_sprites_5		;ef5b   ; si: adelante, a 0xEF65
	cp 00eh		;ef5d   ; 0x0E?
	jr nc,un_dibujo_a_sprites_5		;ef5f   ; no: adelante, a 0xEF65
	ld a,001h		;ef61
	jr un_dibujo_a_sprites_6		;ef63   ; adelante, a 0xEF6D
un_dibujo_a_sprites_5:
	ld a,(hl)			;ef65   ; lee el byte que toca
	dec a			;ef66   ; el ancho del dibujo - 1
	and 0f8h		;ef67   ; el ancho del dibujo: solo los bits de 0xF8
	rrca			;ef69   ; el ancho del dibujo: gira a la derecha
	rrca			;ef6a   ; el ancho del dibujo: gira a la derecha
	rrca			;ef6b   ; el ancho del dibujo: gira a la derecha
	inc a			;ef6c   ; el ancho del dibujo + 1
un_dibujo_a_sprites_6:
	ld hl,00000h		;ef6d
un_dibujo_a_sprites_7:
	pop de			;ef70   ; DE, con lo que habia en HL
un_dibujo_a_sprites_8:
	push af			;ef71   ; guarda A y banderas: hace falta para otra cosa (BC bytes de HL a DE)
	push hl			;ef72   ; guarda HL: hace falta para otra cosa (BC bytes de HL a DE)
	push bc			;ef73   ; guarda BC: hace falta para otra cosa (BC bytes de HL a DE)
	call 0dd50h		;ef74   ; BC bytes de HL a DE
	pop bc			;ef77   ; BC otra vez, como en 0xEF73
	add hl,bc			;ef78   ; HL + BC
	ex de,hl			;ef79   ; HL pasa a DE, y al reves
	pop hl			;ef7a   ; HL otra vez, como en 0xEF72
	inc h			;ef7b
	pop af			;ef7c   ; A y banderas otra vez, como en 0xEF71
	dec a			;ef7d
	jr nz,un_dibujo_a_sprites_8		;ef7e   ; no: atras, a 0xEF71: BC bytes de HL a DE
	pop bc			;ef80   ; BC otra vez, como en 0xEF12
	ex de,hl			;ef81   ; HL pasa a DE, y al reves
	ret			;ef82   ; fin de un_dibujo_a_sprites

; ----------------------------------------------------------------------
; DATOS resto_EF83: Lo que habia en la memoria al grabar la cinta
;   0xef83..0xef90  (13 bytes)
DATA_resto_EF83:
	defb 0bch,002h,050h,04fh,050h,020h,042h,043h,00dh,0c6h,002h,044h,04ah	; ef83  ..POP BC...DJ

; ======================================================================
; CODIGO 0xef90..0xefcd  (61 bytes)
; ======================================================================


menu:		; Teclado o palanca, y ESPACIO para jugar
	ei			;ef90   ; vuelven las interrupciones, y con ellas la musica
	ld a,002h		;ef91   ; 2, para que clase de sala es
	ld (0d73ch),a		;ef93   ; guarda que clase de sala es
	xor a			;ef96   ; A a cero, para si hay sombra en el suelo
	ld (0d7ach),a		;ef97   ; guarda si hay sombra en el suelo
	call 08ac0h		;ef9a   ; borra y escribe los cinco letreros
	ld bc,00190h		;ef9d
	ld hl,0d64ah		;efa0   ; si se juega con palanca
menu_1:
	ld a,008h		;efa3
	call 0dd00h		;efa5   ; Z si esta pulsada
	ret z			;efa8   ; sale de menu si la llamada vuelve con Z
	ld a,067h		;efa9
	call 0dd00h		;efab   ; Z si esta pulsada
	jr z,cambia_el_mando		;efae   ; si: de uno a otro
	ei			;efb0   ; vuelven las interrupciones, y con ellas la musica
	halt			;efb1
	dec bc			;efb2   ; BC, una vuelta menos
	ld a,b			;efb3   ; queda algo en BC?
	or c			;efb4   ; cero si los dos bytes de BC lo son
	jr nz,menu_1		;efb5   ; no: atras, a 0xEFA3: Z si esta pulsada
	di			;efb7   ; sin interrupciones: va a usar la pila o el VDP
	call 03f00h		;efb8
	ei			;efbb   ; vuelven las interrupciones, y con ellas la musica
	call 03900h		;efbc
	jr menu		;efbf   ; teclado o palanca, y ESPACIO para jugar
cambia_el_mando:		; De uno a otro
	ld a,(hl)			;efc1   ; lee el byte que toca
	inc a			;efc2
	and 001h		;efc3   ; A: solo los bits de 1
	ld (hl),a			;efc5   ; lo guarda donde apunta HL
	ld a,01bh		;efc6
	call 089bch		;efc8   ; efecto A
	jr menu		;efcb   ; teclado o palanca, y ESPACIO para jugar

; ----------------------------------------------------------------------
; DATOS resto_EFCD: Lo mismo
;   0xefcd..0xefd0  (3 bytes)
DATA_resto_EFCD:
	defb 034h,030h,035h	; efcd
