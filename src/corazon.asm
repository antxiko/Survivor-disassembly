; ==========================================================================
; SURVIVOR - MSX (Topo Soft) - la que ensenia la pantalla de carga
; ==========================================================================
; Generado por tools/mkasm.py a partir del trazado de flujo real.
; Los comentarios provienen de tools/../src/*.notes y estan anclados a
; direccion, de modo que sobreviven a un retrazado.
; ==========================================================================

	org 0x03f00


; ======================================================================
; CODIGO 0x3f00..0x3f4d  (77 bytes)
; ======================================================================


ensenia_la_pantalla_de_carga:		; Colores traducidos y puntos
	ld hl,02000h		;3f00
	ld a,l			;3f03
	out (099h),a		;3f04   ; al VDP
	ld a,h			;3f06
	and 03fh		;3f07
	or 040h		;3f09
	out (099h),a		;3f0b   ; al VDP
	ex (sp),hl			;3f0d   ; tiempo muerto: el VDP no va mas deprisa
	ex (sp),hl			;3f0e   ; tiempo muerto: el VDP no va mas deprisa
	ld ix,05800h		;3f0f
	ld bc,00300h		;3f13
ensenia_la_pantalla_de_carga_1:
	push bc			;3f16   ; guarda BC: hace falta para otra cosa (a la VRAM)
	ld bc,00008h		;3f17
	ld h,(ix+000h)		;3f1a
ensenia_la_pantalla_de_carga_2:
	ld a,h			;3f1d
	out (098h),a		;3f1e   ; a la VRAM
	dec bc			;3f20
	ld a,c			;3f21
	or b			;3f22
	jr nz,ensenia_la_pantalla_de_carga_2		;3f23   ; no: atras, a 0x3F1D: a la VRAM
	inc ix		;3f25   ; IX al byte siguiente
	pop bc			;3f27   ; BC otra vez, como en 0x3F16
	dec bc			;3f28   ; BC, una vuelta menos
	ld a,b			;3f29   ; queda algo en BC?
	or c			;3f2a   ; cero si los dos bytes de BC lo son
	jr nz,ensenia_la_pantalla_de_carga_1		;3f2b   ; no: atras, a 0x3F16: a la VRAM
	ld de,00000h		;3f2d
	ld bc,01800h		;3f30
	ld hl,04000h		;3f33
	ex de,hl			;3f36   ; HL pasa a DE, y al reves
	ld a,l			;3f37
	out (099h),a		;3f38   ; al VDP
	ld a,h			;3f3a
	and 03fh		;3f3b
	or 040h		;3f3d
	out (099h),a		;3f3f   ; al VDP
	ex (sp),hl			;3f41   ; tiempo muerto: el VDP no va mas deprisa
	ex (sp),hl			;3f42   ; tiempo muerto: el VDP no va mas deprisa
ensenia_la_pantalla_de_carga_3:
	ld a,(de)			;3f43   ; lee el byte que toca: a la VRAM
	out (098h),a		;3f44   ; a la VRAM
	inc de			;3f46   ; DE al byte siguiente, para la proxima
	dec bc			;3f47
	ld a,c			;3f48
	or b			;3f49
	jr nz,ensenia_la_pantalla_de_carga_3		;3f4a   ; no: atras, a 0x3F43: a la VRAM
	ret			;3f4c   ; fin de ensenia_la_pantalla_de_carga

; ----------------------------------------------------------------------
; DATOS suelto_3F4D: Lo que habia en la memoria al grabar la cinta
;   0x3f4d..0x3f90  (67 bytes)
DATA_suelto_3F4D:
	defb 0f7h,0c9h,020h,00eh,023h,07eh,0fdh,0cbh,002h,09eh,0feh,02dh,0c0h,0fdh,0cbh,002h	; 3f4d  .. .#~.....-....
	defb 0deh,0c9h,0fdh,0cbh,001h,07eh,0c0h,0feh,044h,020h,00eh,023h,07eh,0fdh,0cbh,002h	; 3f5d  .....~..D .#~...
	defb 096h,0feh,02dh,0c8h,0fdh,0cbh,002h,0d6h,0c9h,0feh,04ch,020h,00eh,023h,07eh,0fdh	; 3f6d  ..-.......L .#~.
	defb 0cbh,001h,096h,0feh,02dh,0c0h,0fdh,0cbh,001h,0d6h,0c9h,0feh,04dh,020h,00eh,023h	; 3f7d  ....-.......M .#
	defb 07eh,0fdh,0cbh	; 3f8d
