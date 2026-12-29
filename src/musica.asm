; ==========================================================================
; SURVIVOR - MSX (Topo Soft) - la musica del principio
; ==========================================================================
; Generado por tools/mkasm.py a partir del trazado de flujo real.
; Los comentarios provienen de tools/../src/*.notes y estan anclados a
; direccion, de modo que sobreviven a un retrazado.
; ==========================================================================

	org 0x03900


; ======================================================================
; CODIGO 0x3900..0x3a37  (311 bytes)
; ======================================================================


toca_la_musica:		; Tres voces, hasta que se pulse una tecla
	di			;3900   ; sin interrupciones: va a usar la pila o el VDP
	ld hl,(03a42h)		;3901
	ld (03a38h),hl		;3904
	ld hl,(03a44h)		;3907
	ld (03a3ah),hl		;390a
	ld hl,(03a46h)		;390d
	ld (03a3ch),hl		;3910
	ld hl,03a48h		;3913
	ld b,(hl)			;3916
	inc hl			;3917   ; HL al byte siguiente, que es el que toca
un_registro:		; Del chip, de la lista del principio
	push bc			;3918   ; guarda BC mientras llama a al_chip
	ld a,(hl)			;3919   ; lee el byte que toca
	inc hl			;391a   ; HL al byte siguiente, que es el que toca
	ld c,(hl)			;391b
	inc hl			;391c   ; HL al byte siguiente, para la proxima
	call al_chip		;391d   ; el registro A, con el valor C
	pop bc			;3920   ; BC otra vez: 9 vueltas
	djnz un_registro		;3921   ; repite desde 0x3918, B vueltas
un_paso:		; Las tres voces
	ld bc,(03a40h)		;3923
un_paso_1:
	push bc			;3927   ; guarda BC: el bucle lo gasta
	ld b,009h		;3928   ; 9 vueltas
	ld c,0f0h		;392a
mira_las_teclas:		; Nueve filas, mientras espera
	ld a,c			;392c
	out (0aah),a		;392d
	in a,(0a9h)		;392f
	cp 0ffh		;3931   ; es 0xFF?
	jp nz,se_ha_pulsado_una_tecla		;3933   ; no: calla las tres
	inc c			;3936
	djnz mira_las_teclas		;3937   ; repite desde 0x392C, 9 vueltas
	pop bc			;3939   ; BC otra vez, como en 0x3927
	dec bc			;393a   ; BC, una vuelta menos
	ld a,b			;393b   ; queda algo en BC?
	or c			;393c   ; cero si los dos bytes de BC lo son
	jr nz,un_paso_1		;393d   ; no: atras, a 0x3927: 9 vueltas
	ld hl,(03a38h)		;393f
	ld a,(03a37h)		;3942   ; la mezcla, donde va cada voz, los registros del principio, las notas y las tres voces
	or 001h		;3945
	ld (03a37h),a		;3947   ; la mezcla, donde va cada voz, los registros del principio, las notas y las tres voces
	ld c,a			;394a
	ld a,007h		;394b
	call al_chip		;394d   ; el registro A, con el valor C
	ld a,(hl)			;3950   ; lee el byte que toca
	cp 0feh		;3951
	jr nz,nota_de_la_primera_voz		;3953   ; no: 255 es la misma, 254 vuelve al principio
	ld hl,(03a42h)		;3955
	ld (03a38h),hl		;3958
	ld a,(hl)			;395b   ; lee el byte que toca
nota_de_la_primera_voz:		; 255 es la misma, 254 vuelve al principio
	cp 0ffh		;395c   ; es 0xFF?
	jr z,segunda_voz		;395e   ; si: lo mismo
	sla a		;3960
	ld d,000h		;3962
	ld e,a			;3964
	push hl			;3965   ; guarda HL mientras llama a al_chip
	ld hl,(03a3eh)		;3966
	add hl,de			;3969
	ld a,000h		;396a
	ld c,(hl)			;396c
	call al_chip		;396d   ; el registro A, con el valor C
	ld a,001h		;3970
	inc hl			;3972   ; HL al byte siguiente, que es el que toca
	ld c,(hl)			;3973
	call al_chip		;3974   ; el registro A, con el valor C
	ld a,(03a37h)		;3977   ; la mezcla, donde va cada voz, los registros del principio, las notas y las tres voces
	and 0feh		;397a
	ld (03a37h),a		;397c   ; la mezcla, donde va cada voz, los registros del principio, las notas y las tres voces
	ld c,a			;397f
	ld a,007h		;3980
	call al_chip		;3982   ; el registro A, con el valor C
	pop hl			;3985   ; HL otra vez: la mezcla
segunda_voz:		; Lo mismo
	inc hl			;3986   ; HL al byte siguiente, para la proxima
	ld (03a38h),hl		;3987
	ld hl,(03a3ah)		;398a
	ld a,(03a37h)		;398d   ; la mezcla, donde va cada voz, los registros del principio, las notas y las tres voces
	or 002h		;3990
	ld (03a37h),a		;3992   ; la mezcla, donde va cada voz, los registros del principio, las notas y las tres voces
	ld c,a			;3995
	ld a,007h		;3996
	call al_chip		;3998   ; el registro A, con el valor C
	ld a,(hl)			;399b   ; lee el byte que toca
	cp 0feh		;399c
	jr nz,nota_de_la_segunda_voz		;399e   ; no: de la tabla
	ld hl,(03a44h)		;39a0
	ld (03a3ah),hl		;39a3
	ld a,(hl)			;39a6   ; lee el byte que toca
nota_de_la_segunda_voz:		; De la tabla
	cp 0ffh		;39a7   ; es 0xFF?
	jr z,tercera_voz		;39a9   ; si: lo mismo
	sla a		;39ab
	ld d,000h		;39ad
	ld e,a			;39af
	push hl			;39b0   ; guarda HL mientras llama a al_chip
	ld hl,(03a3eh)		;39b1
	add hl,de			;39b4
	ld a,002h		;39b5
	ld c,(hl)			;39b7
	call al_chip		;39b8   ; el registro A, con el valor C
	ld a,003h		;39bb
	inc hl			;39bd   ; HL al byte siguiente, que es el que toca
	ld c,(hl)			;39be
	call al_chip		;39bf   ; el registro A, con el valor C
	ld a,(03a37h)		;39c2   ; la mezcla, donde va cada voz, los registros del principio, las notas y las tres voces
	and 0fdh		;39c5
	ld (03a37h),a		;39c7   ; la mezcla, donde va cada voz, los registros del principio, las notas y las tres voces
	ld c,a			;39ca
	ld a,007h		;39cb
	call al_chip		;39cd   ; el registro A, con el valor C
	pop hl			;39d0   ; HL otra vez: la mezcla
tercera_voz:		; Lo mismo
	inc hl			;39d1   ; HL al byte siguiente, para la proxima
	ld (03a3ah),hl		;39d2
	ld hl,(03a3ch)		;39d5
	ld a,(03a37h)		;39d8   ; la mezcla, donde va cada voz, los registros del principio, las notas y las tres voces
	or 004h		;39db
	ld (03a37h),a		;39dd   ; la mezcla, donde va cada voz, los registros del principio, las notas y las tres voces
	ld c,a			;39e0
	ld a,007h		;39e1
	call al_chip		;39e3   ; el registro A, con el valor C
	ld a,(hl)			;39e6   ; lee el byte que toca
	cp 0feh		;39e7
	jr nz,nota_de_la_tercera_voz		;39e9   ; no: de la tabla
	ld hl,(03a46h)		;39eb
	ld (03a3ch),hl		;39ee
	ld a,(hl)			;39f1   ; lee el byte que toca
nota_de_la_tercera_voz:		; De la tabla
	cp 0ffh		;39f2   ; es 0xFF?
	jr z,guarda_y_sigue		;39f4   ; si: otro paso
	sla a		;39f6
	ld d,000h		;39f8
	ld e,a			;39fa
	push hl			;39fb   ; guarda HL mientras llama a al_chip
	ld hl,(03a3eh)		;39fc
	add hl,de			;39ff
	ld a,004h		;3a00
	ld c,(hl)			;3a02
	call al_chip		;3a03   ; el registro A, con el valor C
	ld a,005h		;3a06
	inc hl			;3a08   ; HL al byte siguiente, que es el que toca
	ld c,(hl)			;3a09
	call al_chip		;3a0a   ; el registro A, con el valor C
	ld a,(03a37h)		;3a0d   ; la mezcla, donde va cada voz, los registros del principio, las notas y las tres voces
	and 0fbh		;3a10
	ld (03a37h),a		;3a12   ; la mezcla, donde va cada voz, los registros del principio, las notas y las tres voces
	ld c,a			;3a15
	ld a,007h		;3a16
	call al_chip		;3a18   ; el registro A, con el valor C
	pop hl			;3a1b   ; HL otra vez, como en 0x39FB
guarda_y_sigue:		; Otro paso
	inc hl			;3a1c   ; HL al byte siguiente, para la proxima
	ld (03a3ch),hl		;3a1d
	jp un_paso		;3a20   ; las tres voces
se_ha_pulsado_una_tecla:		; Calla las tres
	pop bc			;3a23   ; saca BC, que se guardo antes de llegar aqui
	ld a,03fh		;3a24
	ld (03a37h),a		;3a26   ; la mezcla, donde va cada voz, los registros del principio, las notas y las tres voces
	ld c,a			;3a29
	ld a,007h		;3a2a
	call al_chip		;3a2c   ; el registro A, con el valor C
	ei			;3a2f   ; vuelven las interrupciones, y con ellas la musica
	ret			;3a30   ; fin de se_ha_pulsado_una_tecla
al_chip:		; El registro A, con el valor C
	out (0a0h),a		;3a31   ; elige el registro del PSG
	ld a,c			;3a33
	out (0a1h),a		;3a34   ; su valor
	ret			;3a36   ; fin de al_chip

; ----------------------------------------------------------------------
; DATOS partituras_y_notas: La mezcla, donde va cada voz, los registros del
;   principio, las notas y las tres voces
;   0x3a37..0x3f00  (1225 bytes)
DATA_partituras_y_notas:
	defb 03fh,000h,000h,000h,000h,000h,000h,05eh,03ah,000h,003h,01eh,03bh,00fh,03ch,000h	; 3a37  ?......^:...;.<.
	defb 03dh,008h,007h,03fh,008h,00fh,009h,00eh,00ah,00ch,006h,000h,00bh,000h,00ch,000h	; 3a47  =..?............
	defb 00dh,000h,000h,000h,000h,000h,000h,05ch,00dh,09ch,00ch,0e7h,00bh,03ch,00bh,09ah	; 3a57  .......\.....<..
	defb 00ah,002h,00ah,072h,009h,0eah,008h,06ah,008h,0f1h,007h,07fh,007h,013h,007h,0aeh	; 3a67  ...r...j........
	defb 006h,04eh,006h,0f3h,005h,09eh,005h,04dh,005h,001h,005h,0b9h,004h,075h,004h,035h	; 3a77  .N.....M.....u.5
	defb 004h,0f8h,003h,0bfh,003h,089h,003h,057h,003h,027h,003h,0f9h,002h,0cfh,002h,0a6h	; 3a87  .......W.'......
	defb 002h,080h,002h,05ch,002h,03ah,002h,01ah,002h,0fch,001h,0dfh,001h,0c4h,001h,0abh	; 3a97  ...\.:..........
	defb 001h,093h,001h,07ch,001h,067h,001h,053h,001h,040h,001h,02eh,001h,01dh,001h,00dh	; 3aa7  ...|.g.S.@......
	defb 001h,0feh,000h,0efh,000h,0e2h,000h,0d5h,000h,0c9h,000h,0beh,000h,0b3h,000h,0a9h	; 3ab7  ................
	defb 000h,0a0h,000h,097h,000h,08eh,000h,086h,000h,07fh,000h,077h,000h,071h,000h,06ah	; 3ac7  ...........w.q.j
	defb 000h,064h,000h,05fh,000h,059h,000h,054h,000h,050h,000h,04bh,000h,047h,000h,043h	; 3ad7  .d._.Y.T.P.K.G.C
	defb 000h,03fh,000h,03bh,000h,038h,000h,035h,000h,032h,000h,02fh,000h,02ch,000h,02ah	; 3ae7  .?.;.8.5.2./.,.*
	defb 000h,028h,000h,025h,000h,023h,000h,021h,000h,01fh,000h,01dh,000h,01ch,000h,01ah	; 3af7  .(.%.#.!........
	defb 000h,019h,000h,017h,000h,016h,000h,015h,000h,014h,000h,012h,000h,011h,000h,010h	; 3b07  ................
	defb 000h,00fh,000h,00eh,000h,00eh,000h,02dh,0ffh,030h,0ffh,032h,0ffh,034h,02dh,0ffh	; 3b17  .......-.0.2.4-.
	defb 02dh,030h,0ffh,032h,0ffh,034h,0ffh,02dh,0ffh,030h,0ffh,032h,0ffh,034h,02dh,0ffh	; 3b27  -0.2.4.-.0.2.4-.
	defb 030h,02bh,02dh,028h,02bh,026h,028h,02bh,0ffh,02fh,0ffh,030h,0ffh,032h,02bh,0ffh	; 3b37  0+-(+&(+./.0.2+.
	defb 02bh,02fh,0ffh,030h,0ffh,032h,0ffh,02dh,02ch,02bh,02ah,029h,028h,027h,026h,02dh	; 3b47  +/.0.2.-,+*)('&-
	defb 02bh,02dh,02dh,030h,0ffh,032h,033h,033h,034h,0ffh,037h,0ffh,034h,039h,039h,02dh	; 3b57  +--0.2334.7.499-
	defb 02bh,02dh,02dh,030h,0ffh,032h,033h,033h,034h,0ffh,032h,032h,030h,02dh,02bh,02bh	; 3b67  +--0.2334.220-++
	defb 02bh,032h,02bh,030h,032h,032h,032h,02bh,032h,030h,02fh,030h,02fh,02bh,02ch,01ch	; 3b77  +2+0222+20/0/+,.
	defb 028h,019h,025h,01ah,026h,01bh,027h,02bh,030h,032h,034h,034h,034h,034h,034h,02bh	; 3b87  (.%.&.'+0244444+
	defb 030h,037h,036h,036h,036h,036h,036h,02dh,032h,034h,036h,036h,036h,036h,036h,02dh	; 3b97  0766666-2466666-
	defb 036h,034h,032h,034h,032h,02dh,032h,02bh,030h,032h,034h,034h,034h,034h,034h,02bh	; 3ba7  64242-2+0244444+
	defb 030h,037h,036h,036h,036h,036h,036h,02dh,032h,034h,036h,039h,036h,034h,036h,02dh	; 3bb7  0766666-2469646-
	defb 036h,034h,032h,039h,037h,036h,032h,034h,038h,03bh,034h,03eh,03bh,038h,03bh,034h	; 3bc7  642976248;4>;8;4
	defb 038h,03bh,034h,03eh,03bh,038h,03bh,032h,036h,039h,036h,03ch,039h,036h,039h,032h	; 3bd7  8;4>;8;2696<9692
	defb 036h,039h,036h,03ch,039h,036h,039h,034h,038h,036h,034h,02fh,02ch,02dh,02fh,034h	; 3be7  696<9694864/,-/4
	defb 038h,02fh,038h,036h,034h,028h,034h,032h,02dh,032h,02ah,02dh,026h,02ah,021h,026h	; 3bf7  8/864(42-2*-&*!&
	defb 02ah,02dh,032h,036h,03eh,039h,036h,0feh,015h,021h,01fh,021h,01ch,01fh,013h,01fh	; 3c07  *-26>96..!.!....
	defb 015h,021h,01fh,021h,01ah,01ch,013h,01fh,015h,021h,01fh,021h,01ah,01ch,013h,01fh	; 3c17  .!.!.....!.!....
	defb 015h,021h,01fh,021h,01ah,01ch,013h,01fh,013h,01fh,013h,023h,013h,024h,013h,026h	; 3c27  .!.!.......#.$.&
	defb 013h,01fh,013h,023h,013h,024h,013h,026h,015h,021h,012h,01eh,013h,01fh,014h,020h	; 3c37  ...#.$.&.!..... 
	defb 015h,021h,01fh,021h,01ah,01ch,013h,01fh,015h,021h,01fh,021h,01ah,01ch,013h,01fh	; 3c47  .!.!.....!.!....
	defb 015h,021h,01fh,021h,01ch,01fh,013h,01fh,015h,021h,01fh,021h,01ah,01ch,013h,01fh	; 3c57  .!.!.....!.!....
	defb 013h,01fh,013h,023h,013h,024h,013h,026h,013h,01fh,013h,023h,013h,024h,013h,026h	; 3c67  ...#.$.&...#.$.&
	defb 015h,021h,012h,01eh,013h,01fh,014h,020h,018h,01fh,024h,01fh,018h,01fh,024h,01fh	; 3c77  .!..... ..$...$.
	defb 018h,01fh,026h,01fh,018h,01fh,026h,01fh,01ah,021h,026h,021h,01ah,021h,028h,021h	; 3c87  ..&...&..!&!.!(!
	defb 01ah,021h,026h,021h,01ah,021h,02ah,021h,018h,01fh,026h,01fh,018h,01fh,026h,01fh	; 3c97  .!&!.!*!..&...&.
	defb 018h,01fh,024h,01fh,018h,01fh,028h,01fh,01ah,021h,026h,021h,01ah,021h,028h,021h	; 3ca7  ..$...(..!&!.!(!
	defb 01ah,021h,026h,021h,01ah,021h,02ah,021h,01ch,028h,023h,028h,01ch,028h,023h,028h	; 3cb7  .!&!.!*!.(#(.(#(
	defb 01ch,028h,023h,028h,01ch,028h,023h,028h,01ah,026h,021h,026h,01ah,026h,021h,026h	; 3cc7  .(#(.(#(.&!&.&!&
	defb 01ah,026h,021h,026h,01ah,026h,021h,026h,01ch,028h,023h,028h,01ch,02ch,023h,02ch	; 3cd7  .&!&.&!&.(#(.,#,
	defb 01ch,02ch,023h,02ch,01ch,02ch,023h,02ch,01ah,02ah,021h,02ah,01ah,02ah,021h,02ah	; 3ce7  .,#,.,#,.*!*.*!*
	defb 01ah,02ah,021h,02ah,01ah,02ah,021h,02ah,0feh,028h,0ffh,02dh,0ffh,02fh,0ffh,030h	; 3cf7  .*!*.*!*.(.-./.0
	defb 028h,0ffh,028h,02dh,0ffh,02fh,0ffh,030h,0ffh,028h,0ffh,02dh,0ffh,02fh,0ffh,030h	; 3d07  (.(-./.0.(.-./.0
	defb 028h,0ffh,030h,02fh,02dh,02fh,030h,02fh,02dh,026h,0ffh,02bh,0ffh,02dh,0ffh,02fh	; 3d17  (.0/-/0/-&.+.-./
	defb 026h,0ffh,026h,02bh,0ffh,02dh,0ffh,02fh,0ffh,034h,033h,032h,031h,030h,02fh,02eh	; 3d27  &.&+.-./.43210/.
	defb 02dh,030h,0ffh,02dh,0ffh,030h,0ffh,02dh,030h,0ffh,030h,02dh,0ffh,030h,0ffh,02dh	; 3d37  -0.-.0.-0.0-.0.-
	defb 0ffh,030h,0ffh,02dh,0ffh,030h,0ffh,02dh,030h,0ffh,030h,02dh,030h,02dh,030h,034h	; 3d47  .0.-.0.-0.0-0-04
	defb 030h,02bh,032h,02fh,032h,02bh,032h,02fh,032h,02bh,032h,02fh,032h,01fh,02bh,020h	; 3d57  0+2/2+2/2+2/2.+ 
	defb 02ch,024h,030h,021h,02dh,022h,02eh,023h,02fh,00ch,00ch,018h,018h,00ch,00ch,018h	; 3d67  ,$0!-".#/.......
	defb 018h,00ch,00ch,018h,018h,00ch,00ch,018h,018h,00eh,00eh,01ah,01ah,00eh,00eh,01ah	; 3d77  ................
	defb 01ah,00eh,00eh,01ah,01ah,00eh,00eh,01ah,01ah,00ch,00ch,018h,018h,00ch,00ch,018h	; 3d87  ................
	defb 018h,00ch,00ch,018h,018h,00ch,00ch,018h,018h,00eh,00eh,01ah,01ah,00eh,00eh,01ah	; 3d97  ................
	defb 01ah,00eh,00eh,01ah,01ah,00eh,00eh,01ah,01ah,010h,01ch,010h,01ch,010h,01ch,010h	; 3da7  ................
	defb 01ch,010h,01ch,010h,01ch,010h,01ch,010h,01ch,00eh,01ah,00eh,01ah,00eh,01ah,00eh	; 3db7  ................
	defb 01ah,00eh,01ah,00eh,01ah,00eh,01ah,00eh,01ah,010h,01ch,010h,01ch,010h,01ch,010h	; 3dc7  ................
	defb 01ch,010h,01ch,010h,01ch,010h,01ch,010h,01ch,00eh,01ah,00eh,01ah,00eh,01ah,00eh	; 3dd7  ................
	defb 01ah,00eh,01ah,00eh,01ah,00eh,015h,01ah,021h,0feh,0ffh,000h,0ffh,000h,0ffh,000h	; 3de7  ........!.......
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,0ffh,000h,0ffh,000h,0ffh,000h,0ffh	; 3df7  ................
	defb 000h,0ffh,000h,0ffh,060h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh	; 3e07  ....`...........
	defb 000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh	; 3e17  ................
	defb 000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh	; 3e27  ................
	defb 000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh	; 3e37  ................
	defb 000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh	; 3e47  ................
	defb 000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh	; 3e57  ................
	defb 000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh	; 3e67  ................
	defb 000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 3e77  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 3e87  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 3e97  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 3ea7  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 3eb7  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,004h,0ffh,000h,0ffh,000h	; 3ec7  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 3ed7  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 3ee7  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh	; 3ef7  .........
