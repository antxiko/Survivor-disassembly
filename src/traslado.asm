; ==========================================================================
; SURVIVOR - MSX (Topo Soft) - el reparto del primer bloque
; ==========================================================================
; Generado por tools/mkasm.py a partir del trazado de flujo real.
; Los comentarios provienen de tools/../src/*.notes y estan anclados a
; direccion, de modo que sobreviven a un retrazado.
; ==========================================================================

	org 0x09000


; ======================================================================
; CODIGO 0x9000..0x9070  (112 bytes)
; ======================================================================


reparte_los_trozos:		; Busca la RAM de la pagina 0 y baja cada trozo a su sitio
	call 00072h		;9000   ; BIOS INIGRP - Switches to SCREEN 2 (high resolution screen with 256*192 pixels)
	di			;9003   ; sin interrupciones mientras: las ranuras de las cuatro paginas
	ld hl,01000h		;9004
	ld c,001h		;9007
	in a,(0a8h)		;9009   ; las ranuras de las cuatro paginas
	ld d,a			;900b
	ld (0f30fh),a		;900c
	call busca_ram		;900f   ; prueba las cuatro ranuras en una pagina
	ld hl,05000h		;9012
	ld c,004h		;9015
	call busca_ram		;9017   ; prueba las cuatro ranuras en una pagina
	ld a,d			;901a
	ld (0f310h),a		;901b
	out (0a8h),a		;901e   ; las ranuras de las cuatro paginas
	jp copia_los_trozos		;9020   ; musica, pantalla y lo demas
busca_ram:		; Prueba las cuatro ranuras en una pagina
	ld a,d			;9023
	ld b,004h		;9024   ; 4 vueltas
busca_ram_1:
	out (0a8h),a		;9026   ; las ranuras de las cuatro paginas
	ex af,af'			;9028   ; guarda A en el otro juego
	ld a,0aah		;9029
	ld (hl),a			;902b   ; lo guarda donde apunta HL: las ranuras de las cuatro paginas
	cp (hl)			;902c
	jr nz,ranura_siguiente		;902d   ; no: Y si no hay, error de memoria
	ld a,055h		;902f
	ld (hl),a			;9031   ; lo guarda donde apunta HL
	cp (hl)			;9032
	jr nz,ranura_siguiente		;9033   ; no: Y si no hay, error de memoria
	ex af,af'			;9035   ; recupera el A guardado
	or d			;9036
	ld d,a			;9037
	ret			;9038   ; fin de busca_ram
ranura_siguiente:		; Y si no hay, error de memoria
	ex af,af'			;9039   ; guarda A en el otro juego: las que habia
	add a,c			;903a
	djnz busca_ram_1		;903b   ; repite desde 0x9026, 4 vueltas: las ranuras de las cuatro paginas
	call repon_las_ranuras		;903d   ; las que habia
	ld e,007h		;9040
	jp 0406fh		;9042
copia_los_trozos:		; Musica, pantalla y lo demas
	ld hl,08a00h		;9045
	ld de,03900h		;9048
	ld bc,00600h		;904b
	ldir		;904e   ; copia BC bytes de HL a DE
	ld hl,09070h		;9050
	ld de,03f00h		;9053
	ld bc,00100h		;9056
	ldir		;9059   ; copia BC bytes de HL a DE
	ld hl,09100h		;905b
	ld de,04000h		;905e
	ld bc,03b0ch		;9061
	ldir		;9064   ; copia BC bytes de HL a DE
	call 03f00h		;9066
repon_las_ranuras:		; Las que habia
	ld a,(0f30fh)		;9069
	out (0a8h),a		;906c   ; las ranuras de las cuatro paginas
	ei			;906e   ; vuelven las interrupciones, y con ellas la musica
	ret			;906f   ; fin de repon_las_ranuras
