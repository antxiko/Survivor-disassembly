; ==========================================================================
; SURVIVOR - MSX (Topo Soft) - el programa
; ==========================================================================
; Generado por tools/mkasm.py a partir del trazado de flujo real.
; Los comentarios provienen de tools/../src/*.notes y estan anclados a
; direccion, de modo que sobreviven a un retrazado.
; ==========================================================================

	org 0x0849e


; ----------------------------------------------------------------------
; Direcciones que solo aparecen como VALOR -en un `ld`, no en
; un salto-: son punteros que el codigo se pasa o numeros que
; casualmente coinciden con una direccion. No hay nada que
; trazar en ellas; el equ existe para que el listado ensamble.
; ----------------------------------------------------------------------
l9307h:	equ 0x09307
l932dh:	equ 0x0932d
l9336h:	equ 0x09336
le23ch:	equ 0x0e23c

; ======================================================================
; CODIGO 0x849e..0x8569  (203 bytes)
; ======================================================================


pinta_todo_lo_que_se_mueve:		; Con A=255, solo prepara la sala
	cp 0ffh		;849e   ; es 0xFF?
	jp z,busca_a_los_vecinos		;84a0   ; si: si en esta sala hay un humano o un enemigo de los que persiguen
	ld a,(0d73ch)		;84a3   ; que clase de sala es
	cp 002h		;84a6   ; que clase de sala es: 2?
	call z,mueve_a_los_de_la_sala		;84a8   ; con A=255, prepara sus fichas
	call mueve_a_los_dos		;84ab   ; el vehiculo y el monstruo
	xor a			;84ae   ; A a cero, para el mando
	ld (0d677h),a		;84af   ; guarda el mando
	ld a,(0d73ch)		;84b2   ; que clase de sala es
	cp 002h		;84b5   ; que clase de sala es: 2?
	jr z,pinta_todo_lo_que_se_mueve_1		;84b7   ; si: adelante, a 0x84C2: con A=255, prepara sus fichas
	call pinta_al_que_patrulla		;84b9   ; el de la primera lista
	call mueve_la_bomba		;84bc   ; cae, revienta y desaparece
	call choca_con_los_de_la_sala		;84bf   ; los personajes
pinta_todo_lo_que_se_mueve_1:
	ld a,001h		;84c2
	call mueve_a_los_de_la_sala		;84c4   ; con A=255, prepara sus fichas
	call choca_con_el_monstruo		;84c7   ; los que le hacen danio o se come
	ld hl,(0d655h)		;84ca   ; por donde va el que patrulla
	ld de,00008h		;84cd   ; 8: para sumarlo
	add hl,de			;84d0   ; por donde va el que patrulla + 8: para sumarlo
	ld (0d655h),hl		;84d1   ; guarda por donde va el que patrulla
	ld hl,(0d653h)		;84d4   ; por donde va el vehiculo
	inc hl			;84d7   ; HL al byte siguiente de por donde va el vehiculo
	ld (0d653h),hl		;84d8   ; guarda por donde va el vehiculo
	ld a,(0d73ch)		;84db   ; que clase de sala es
	cp 002h		;84de   ; que clase de sala es: 2?
	ret z			;84e0   ; sale de pinta_todo_lo_que_se_mueve si es igual (que clase de sala es)
	call mueve_al_humano		;84e1   ; sale a veces y cruza la sala corriendo
	jp deja_pintar_el_vehiculo		;84e4   ; cambia una instruccion
mueve_al_humano:		; Sale a veces y cruza la sala corriendo
	ld hl,0d6aeh		;84e7   ; el humano que corre
	push hl			;84ea   ; HL pasa a IX
	pop ix		;84eb   ; y ya esta en IX
	ld a,(0d73ch)		;84ed   ; que clase de sala es
	and a			;84f0   ; es cero? (que clase de sala es)
	jr z,mueve_al_humano_1		;84f1   ; si: adelante, a 0x84F6
	ld (hl),000h		;84f3   ; 0, en el humano que corre
	ret			;84f5   ; fin de mueve_al_humano
mueve_al_humano_1:
	ld a,(hl)			;84f6   ; lee el byte que toca
	and a			;84f7   ; mira si A es cero
	jr nz,humano_corriendo		;84f8   ; no: avanza y mira si ya ha salido
	ld a,r		;84fa   ; un numero al azar: el registro R
	and 07fh		;84fc   ; un numero al azar: solo los bits de 0x7F
	ret nz			;84fe   ; sale de mueve_al_humano si no es cero
	ld a,(0d691h)		;84ff   ; el nivel vital, byte alto
	cp 01ah		;8502   ; el nivel vital, byte alto: 0x1A?
	ret nc			;8504   ; sale de mueve_al_humano si es mayor o igual (el nivel vital, byte alto)
	push hl			;8505   ; guarda HL: hace falta para otra cosa (un numero que cambia en cada)
	ld (hl),001h		;8506   ; 1, en el humano que corre
	inc hl			;8508   ; HL al byte siguiente, para la proxima
	ld a,(0d64eh)		;8509   ; un numero que cambia en cada interrupcion
	and 080h		;850c   ; un numero que cambia en cada interrupcion: solo los bits de 0x80
	ld e,000h		;850e
	ld (hl),a			;8510   ; lo guarda donde apunta HL: un numero que cambia en cada
	jr z,mueve_al_humano_2		;8511   ; si: adelante, a 0x8517
	ld a,002h		;8513   ; 2, para guardarloa donde apunta HL
	ld e,0f0h		;8515   ; 0xF0, para E en el humano que corre
mueve_al_humano_2:
	inc hl			;8517   ; HL al byte siguiente, que es el que toca
	ld (hl),a			;8518   ; lo guarda donde apunta HL
	inc hl			;8519   ; HL al byte siguiente, que es el que toca
	ld (hl),e			;851a   ; guarda E en el humano que corre
	pop hl			;851b   ; HL otra vez: el efecto A
	ld a,016h		;851c
	call suena_guardando_IX		;851e   ; el efecto A
	ld a,(hl)			;8521   ; lee el byte que toca
humano_corriendo:		; Avanza y mira si ya ha salido
	dec a			;8522
	jr z,humano_corriendo_1		;8523   ; si: adelante, a 0x8527
	ld (hl),000h		;8525   ; 0, en el humano que corre
humano_corriendo_1:
	inc hl			;8527   ; HL al byte siguiente, para la proxima
	bit 7,(hl)		;8528   ; bit 7 del humano que corre?
	inc hl			;852a   ; HL al byte siguiente, que es el que toca
	ld d,(hl)			;852b   ; D, del humano que corre
	inc hl			;852c   ; HL al byte siguiente, que es el que toca
	ld e,(hl)			;852d   ; E, del humano que corre
	ld a,(0d679h)		;852e   ; la X del monstruo
	ld l,a			;8531   ; la X del monstruo, a L
	ld a,(0d67bh)		;8532   ; en que pantalla de la sala esta
	ld h,a			;8535   ; en que pantalla de la sala esta, a H
	ld bc,00080h		;8536   ; 128: para restarlo
	push hl			;8539   ; guarda HL mientras llama a da_la_vuelta
	jr nz,humano_corriendo_2		;853a   ; no: adelante, a 0x8549
	sbc hl,bc		;853c   ; HL - 128: para restarlo
	inc de			;853e   ; DE al byte siguiente, para la proxima
	inc de			;853f   ; DE al byte siguiente, para la proxima
	ld c,000h		;8540
	sbc hl,de		;8542   ; HL - DE
	call c,da_la_vuelta		;8544   ; ha llegado al borde
	jr humano_corriendo_3		;8547   ; adelante, a 0x8553: pantalla del humano
humano_corriendo_2:
	add hl,bc			;8549   ; HL + 128: para restarlo
	dec de			;854a   ; DE, al byte de antes
	dec de			;854b   ; DE, al byte de antes
	ld c,080h		;854c
	sbc hl,de		;854e   ; 128: para restarlo - DE
	call nc,da_la_vuelta		;8550   ; ha llegado al borde
humano_corriendo_3:
	ld (ix+002h),d		;8553   ; guarda pantalla del humano
	ld (ix+003h),e		;8556   ; guarda X del humano
	pop hl			;8559   ; HL otra vez: si hay humano
	ld a,d			;855a
	cp 003h		;855b   ; 3?
	jr c,$+13		;855d   ; si: el monstruo, a su lado y en el suelo, lo devora
humano_corriendo_4:
	ld a,(ix+000h)		;855f   ; si hay humano
	and a			;8562   ; es cero? (si hay humano)
	ret z			;8563   ; sale de humano_corriendo si es cero: si hay humano
	ld (ix+000h),002h		;8564   ; si hay humano: 2
	ret			;8568   ; fin de humano_corriendo

; ----------------------------------------------------------------------
; DATOS suelto_8569: Un byte que nadie usa
;   0x8569..0x856a  (1 bytes)
DATA_suelto_8569:
	defb 0c9h	; 8569

; ======================================================================
; CODIGO 0x856a..0x87d6  (620 bytes)
; ======================================================================


mira_si_lo_pilla:		; El monstruo, a su lado y en el suelo, lo devora
	ld a,h			;856a
	xor d			;856b
	jr nz,pinta_al_humano		;856c   ; no: alterna dos dibujos
	ld a,l			;856e
	ld hl,0d678h		;856f   ; hacia donde mira y si esta en el aire
	bit 7,(hl)		;8572   ; bit 7 de hacia donde mira y si esta en el aire?
	jr z,mira_si_lo_pilla_1		;8574   ; no: adelante, a 0x8580
	cp e			;8576
	jr c,pinta_al_humano		;8577   ; si: alterna dos dibujos
	sub 010h		;8579   ; A - 0x10
	cp e			;857b
	jr c,mira_si_lo_pilla_2		;857c   ; si: adelante, a 0x8595
	jr pinta_al_humano		;857e   ; alterna dos dibujos
mira_si_lo_pilla_1:
	cp e			;8580
	jr nc,pinta_al_humano		;8581   ; no: alterna dos dibujos
	add a,010h		;8583   ; A + 0x10
	cp e			;8585
	jr c,pinta_al_humano		;8586   ; si: alterna dos dibujos
	ld a,(0d67ah)		;8588   ; la Y del monstruo
	cp 058h		;858b   ; la Y del monstruo: 0x58?
	jr nz,pinta_al_humano		;858d   ; no: alterna dos dibujos
	ld a,(0d681h)		;858f   ; lo que le pasa al monstruo
	and a			;8592   ; es cero? (lo que le pasa al monstruo)
	jr nz,pinta_al_humano		;8593   ; no: alterna dos dibujos
mira_si_lo_pilla_2:
	bit 1,(hl)		;8595   ; bit 1 de hacia donde mira y si esta en el aire?
	jr nz,pinta_al_humano		;8597   ; si: alterna dos dibujos
	call humano_corriendo_4		;8599   ; atras, a 0x855F: si hay humano
	jr z,pinta_al_humano		;859c   ; si: alterna dos dibujos
	push hl			;859e   ; guarda HL: hace falta para otra cosa (los humanos devorados, que nadie lee)
	ld hl,0d6d0h		;859f   ; los humanos devorados, que nadie lee
	inc (hl)			;85a2   ; los humanos devorados, que nadie lee + 1
	pop hl			;85a3   ; HL otra vez: la cuenta de devorar
	ld a,010h		;85a4   ; 0x10, para la cuenta de devorar
	ld (0d7aah),a		;85a6   ; guarda la cuenta de devorar
	set 5,(hl)		;85a9   ; pone el bit 5 de lo que hay en HL
pinta_al_humano:		; Alterna dos dibujos
	ld hl,0d6b2h		;85ab   ; el dibujo del humano
	ld a,(hl)			;85ae   ; lee el dibujo del humano
	ld b,01ah		;85af   ; 26 vueltas
	cp b			;85b1   ; el dibujo del humano, contra 26 vueltas
	jr nz,pinta_al_humano_1		;85b2   ; no: adelante, a 0x85B5
	inc b			;85b4   ; 26 vueltas + 1
pinta_al_humano_1:
	ld (hl),b			;85b5   ; guarda 26 vueltas en el dibujo del humano
	ld h,d			;85b6
	ld d,06ch		;85b7
	ld a,c			;85b9
	ld c,000h		;85ba
	call pinta_si_se_ve		;85bc   ; si esta en esta pantalla
	ret			;85bf   ; fin de pinta_al_humano
da_la_vuelta:		; Ha llegado al borde
	ld a,(ix+001h)		;85c0   ; hacia donde corre
	bit 0,a		;85c3   ; bit 0 de hacia donde corre?
	ret nz			;85c5   ; sale de da_la_vuelta si no es cero: hacia donde corre
	xor 081h		;85c6   ; hacia donde corre, con los bits de 0x81 del reves
	ld (ix+001h),a		;85c8   ; guarda hacia donde corre
	ret			;85cb   ; fin de da_la_vuelta
busca_a_los_vecinos:		; Si en esta sala hay un humano o un enemigo de los que persiguen
	ld hl,(0d692h)		;85cc   ; en que sala del mapa esta
	ld bc,07360h		;85cf   ; 29536: para restarlo
	sbc hl,bc		;85d2   ; en que sala del mapa esta - 29536: para restarlo
	ld a,l			;85d4   ; en que sala del mapa esta, byte bajo, a A
	ld (0d6b3h),a		;85d5   ; guarda donde empieza esta fila del mapa
	and 0f8h		;85d8   ; en que sala del mapa esta, byte bajo: solo los bits de 0xF8
	ld c,a			;85da   ; en que sala del mapa esta, byte bajo, a C
	ld hl,087deh		;85db   ; diez
	ld b,010h		;85de   ; 16 vueltas
	call busca_en_la_lista		;85e0   ; diez u ocho entradas de cuatro bytes, por la direccion de la sala
	ld (0d6b4h),hl		;85e3   ; guarda el que patrulla
	ld hl,0733ch		;85e6
	ld b,008h		;85e9   ; 8 vueltas
	call busca_en_la_lista		;85eb   ; diez u ocho entradas de cuatro bytes, por la direccion de la sala
	ld (0d6b6h),hl		;85ee   ; guarda el vehiculo
	xor a			;85f1   ; A a cero, para si se ve el vehiculo
	ld (0d6c0h),a		;85f2   ; guarda si se ve el vehiculo
	ret			;85f5   ; fin de busca_a_los_vecinos
busca_en_la_lista:		; Diez u ocho entradas de cuatro bytes, por la direccion de la sala
	ld de,00004h		;85f6   ; 4: para sumarlo
busca_en_la_lista_1:
	ld a,(hl)			;85f9   ; lee el byte que toca
	and 0f8h		;85fa   ; A: solo los bits de 0xF8
	cp c			;85fc
	ret z			;85fd   ; sale de busca_en_la_lista si es igual
	add hl,de			;85fe   ; HL + 4: para sumarlo
	djnz busca_en_la_lista_1		;85ff   ; repite desde 0x85F9, B vueltas
	ld hl,00000h		;8601
	ret			;8604   ; fin de busca_en_la_lista
donde_anda:		; HL, por donde va el que patrulla
	push hl			;8605   ; guarda HL: hace falta para otra cosa (su sentido y cuanto anda)
	ld a,(ix+001h)		;8606   ; su sentido y cuanto anda
	and 007h		;8609   ; su sentido y cuanto anda: solo los bits de 7
	add a,a			;860b   ; su sentido y cuanto anda + su sentido y cuanto anda
	ld b,a			;860c   ; su sentido y cuanto anda + su sentido y cuanto, a B
	ld e,(ix+002h)		;860d   ; por donde iba
	ld d,(ix+003h)		;8610   ; por donde iba, byte alto
	and a			;8613   ; quita el acarreo antes de restar
	sbc hl,de		;8614   ; HL - DE
	ld a,h			;8616
donde_anda_1:
	sub b			;8617   ; A - su sentido y cuanto anda + su sentido y
	jr nc,donde_anda_1		;8618   ; no: atras, a 0x8617
	add a,b			;861a   ; A + su sentido y cuanto anda + su sentido y
	srl b		;861b   ; su sentido y cuanto anda + su sentido y cuanto: entre 2
	cp b			;861d   ; A, contra su sentido y cuanto anda + su sentido y
	ld h,a			;861e
	call nc,donde_anda_4		;861f   ; adelante, a 0x865E: su sentido y cuanto anda
	ex de,hl			;8622   ; HL pasa a DE, y al reves
	pop hl			;8623   ; HL otra vez: por donde iba
	and a			;8624   ; quita el acarreo antes de restar
	sbc hl,de		;8625   ; HL - DE
	ld (ix+002h),l		;8627   ; guarda por donde iba
	ld (ix+003h),h		;862a   ; guarda por donde iba, byte alto
	ld hl,00080h		;862d
	sbc hl,de		;8630   ; HL - DE
	jr nc,donde_anda_2		;8632   ; no: adelante, a 0x863C: en que pantalla empieza
	dec b			;8634
	ld h,b			;8635
	ld l,080h		;8636
	sbc hl,de		;8638   ; HL - DE
	jr nc,donde_anda_2		;863a   ; no: adelante, a 0x863C: en que pantalla empieza
donde_anda_2:
	ld b,(ix+000h)		;863c   ; en que pantalla empieza
	ld c,000h		;863f
	ex de,hl			;8641   ; HL pasa a DE: en que pantalla empieza
	ld a,(ix+001h)		;8642   ; su sentido y cuanto anda
	bit 7,a		;8645   ; bit 7 de su sentido y cuanto anda?
	push hl			;8647   ; guarda HL, que saldra en BC
	jr z,donde_anda_3		;8648   ; si: adelante, a 0x8652: donde empieza esta fila del mapa
	and 007h		;864a   ; su sentido y cuanto anda: solo los bits de 7
	ld d,a			;864c   ; su sentido y cuanto anda, a D
	ld e,000h		;864d
	ex de,hl			;864f   ; HL pasa a DE, y al reves
	sbc hl,de		;8650   ; HL - DE
donde_anda_3:
	add hl,bc			;8652   ; HL + BC
	pop bc			;8653   ; BC, con lo que habia en HL
	ld a,(0d6b3h)		;8654   ; donde empieza esta fila del mapa
	ld e,a			;8657   ; donde empieza esta fila del mapa, a E
	ld a,h			;8658
	inc a			;8659
	sub e			;865a   ; A - donde empieza esta fila del mapa
	ld h,a			;865b
	ld e,l			;865c
	ret			;865d   ; fin de donde_anda
donde_anda_4:
	sub b			;865e
	ld h,a			;865f
	ld a,(ix+001h)		;8660   ; su sentido y cuanto anda
	xor 080h		;8663   ; su sentido y cuanto anda, con los bits de 0x80 del reves
	ld (ix+001h),a		;8665   ; guarda su sentido y cuanto anda
	ret			;8668   ; fin de donde_anda
pinta_al_que_patrulla:		; El de la primera lista
	ld ix,(0d6b4h)		;8669   ; el que patrulla
	push ix		;866d   ; IX pasa a A y banderas
	pop af			;866f   ; y ya esta en A y banderas
	or a			;8670   ; A es cero?
	ret z			;8671   ; sale de pinta_al_que_patrulla si es cero
	ld a,(0d73ch)		;8672   ; que clase de sala es
	cp 002h		;8675   ; que clase de sala es: 2?
	ret z			;8677   ; sale de pinta_al_que_patrulla si es igual (que clase de sala es)
	ld hl,(0d655h)		;8678   ; por donde va el que patrulla
	call donde_anda		;867b   ; HL, por donde va el que patrulla
	ld d,058h		;867e
	ld b,01fh		;8680
	ld c,000h		;8682
	ld a,h			;8684
	cp 003h		;8685   ; 3?
	ret nc			;8687   ; sale de pinta_al_que_patrulla si es mayor o igual
	ld a,(ix+001h)		;8688   ; su sentido y cuanto anda
	and 080h		;868b   ; su sentido y cuanto anda: solo los bits de 0x80
	jp pinta_si_se_ve		;868d   ; si esta en esta pantalla
mueve_el_vehiculo:		; El de la segunda lista: va hacia el monstruo
	ld ix,(0d6b6h)		;8690   ; el vehiculo
	push ix		;8694   ; IX pasa a A y banderas
	pop af			;8696   ; y ya esta en A y banderas
	or a			;8697   ; A es cero?
	ret z			;8698   ; sale de mueve_el_vehiculo si es cero
	ld hl,(0d653h)		;8699   ; por donde va el vehiculo
	call donde_anda		;869c   ; HL, por donde va el que patrulla
	ex de,hl			;869f   ; HL pasa a DE: HL, por donde va el que patrulla
	ld a,(0d67bh)		;86a0   ; en que pantalla de la sala esta
	ld h,a			;86a3   ; en que pantalla de la sala esta, a H
	ld a,(0d679h)		;86a4   ; la X del monstruo
	ld l,a			;86a7   ; la X del monstruo, a L
	xor a			;86a8   ; A a cero, y sin acarreo
	push bc			;86a9   ; guarda BC: hace falta para otra cosa
	ld bc,00030h		;86aa   ; 48: para sumarlo
	sbc hl,de		;86ad   ; HL - DE
	jr nc,mueve_el_vehiculo_1		;86af   ; no: adelante, a 0x86B4: por donde va el vehiculo
	ld a,080h		;86b1
	add hl,bc			;86b3   ; HL + 48: para sumarlo
mueve_el_vehiculo_1:
	sbc hl,bc		;86b4   ; 48: para sumarlo - 48: para sumarlo
	pop bc			;86b6   ; BC otra vez: por donde va el vehiculo
	jr nc,mueve_el_vehiculo_2		;86b7   ; no: adelante, a 0x86BF: su sentido y cuanto anda
	ld hl,(0d653h)		;86b9   ; por donde va el vehiculo
	dec hl			;86bc   ; HL, al byte de antes de por donde va el vehiculo
	jr mueve_el_vehiculo_3		;86bd   ; adelante, a 0x86D8: por donde va el vehiculo
mueve_el_vehiculo_2:
	ld h,a			;86bf
	ld a,(ix+001h)		;86c0   ; su sentido y cuanto anda
	and 080h		;86c3   ; su sentido y cuanto anda: solo los bits de 0x80
	xor h			;86c5   ; su sentido y cuanto anda, comparado, bit a bit, con H
	jr z,pinta_el_vehiculo		;86c6   ; si: tres dibujos de ruedas por turno, y el canion
	ld a,(ix+001h)		;86c8   ; su sentido y cuanto anda
	and 007h		;86cb   ; su sentido y cuanto anda: solo los bits de 7
	ld h,a			;86cd   ; su sentido y cuanto anda, a H
	ld l,000h		;86ce
	sbc hl,bc		;86d0   ; HL - BC
	add hl,hl			;86d2   ; x 2: su sentido y cuanto anda
	ld bc,(0d653h)		;86d3   ; por donde va el vehiculo
	add hl,bc			;86d7   ; HL + por donde va el vehiculo
mueve_el_vehiculo_3:
	ld (0d653h),hl		;86d8   ; guarda por donde va el vehiculo
pinta_el_vehiculo:		; Tres dibujos de ruedas por turno, y el canion
	ld hl,087ddh		;86db   ; que dibujo de rueda toca; esta instruccion es un ret cuando no hay que pintarlo
	ld a,(hl)			;86de   ; lee uno de tres
	inc a			;86df   ; uno de tres + 1
	cp 05ah		;86e0   ; uno de tres: 0x5A?
	jr nz,pinta_el_vehiculo_1		;86e2   ; no: adelante, a 0x86E6
	ld a,057h		;86e4   ; 0x57, para guardarloa en uno de tres
pinta_el_vehiculo_1:
	ld b,a			;86e6   ; 0x57, para guardarloa en uno de tres, a B
	ld (hl),a			;86e7   ; lo guarda en uno de tres
	ld c,000h		;86e8
	ex de,hl			;86ea   ; HL pasa a DE: uno de tres
	ld a,h			;86eb
	cp 003h		;86ec   ; 3?
	ld e,l			;86ee
	jr nc,dispara_el_vehiculo		;86ef   ; no: A veces, una bomba
	ld d,072h		;86f1
	ld a,(ix+001h)		;86f3   ; su sentido y cuanto anda
	and 080h		;86f6   ; su sentido y cuanto anda: solo los bits de 0x80
	call 0722eh		;86f8   ; las piezas del vehiculo
	and a			;86fb   ; es cero? (las piezas del vehiculo)
	jr z,pinta_el_vehiculo_2		;86fc   ; si: adelante, a 0x8703: las piezas del vehiculo
	ld de,00010h		;86fe   ; 16: para restarlo
	sbc hl,de		;8701   ; HL - 16: para restarlo
pinta_el_vehiculo_2:
	ld e,l			;8703
	ld b,05ah		;8704
	ld d,05ah		;8706
	call 0722eh		;8708   ; las piezas del vehiculo
	ld a,001h		;870b   ; 1, para si se ve el vehiculo
	ld (0d6c0h),a		;870d   ; guarda si se ve el vehiculo
dispara_el_vehiculo:		; A veces, una bomba
	ld a,(0d6c0h)		;8710   ; si se ve el vehiculo
	and a			;8713   ; es cero? (si se ve el vehiculo)
	ret z			;8714   ; sale de dispara_el_vehiculo si es cero: si se ve el vehiculo
	ld d,(ix+001h)		;8715   ; Y de la bomba
	ld ix,0d6b8h		;8718   ; la bomba
	ld a,(ix+001h)		;871c   ; Y de la bomba
	and a			;871f   ; es cero? (Y de la bomba)
	ret nz			;8720   ; sale de dispara_el_vehiculo si no es cero: Y de la bomba
	ld a,r		;8721   ; un numero al azar: el registro R
	ld c,a			;8723   ; un numero al azar, a C
	and 00fh		;8724   ; un numero al azar: solo los bits de 0x0F
	ret nz			;8726   ; sale de dispara_el_vehiculo si no es cero
	ld a,c			;8727   ; un numero al azar, a A
	and 0c0h		;8728   ; un numero al azar: solo los bits de 0xC0
	rlca			;872a   ; un numero al azar: gira a la izquierda
	rlca			;872b   ; un numero al azar: gira a la izquierda
	ld (ix+003h),a		;872c   ; guarda la velocidad de la bomba
	ld l,e			;872f
	ld bc,00024h		;8730   ; 36: para restarlo
	xor a			;8733   ; A a cero, y sin acarreo
	bit 7,d		;8734   ; bit 7 de Y de la bomba?
	jr z,dispara_el_vehiculo_1		;8736   ; no: adelante, a 0x873E: X de la bomba
	sbc hl,bc		;8738   ; HL - 36: para restarlo
	ld a,080h		;873a
	jr dispara_el_vehiculo_2		;873c   ; adelante, a 0x873F: X de la bomba
dispara_el_vehiculo_1:
	add hl,bc			;873e   ; HL + 36: para restarlo
dispara_el_vehiculo_2:
	ld (ix+000h),l		;873f   ; guarda X de la bomba
	ld (ix+004h),a		;8742   ; guarda si ha reventado
	ld (ix+001h),058h		;8745   ; Y de la bomba: 0x58
	ld (ix+002h),h		;8749   ; guarda pantalla de la bomba
	ld a,014h		;874c
	jp suena_guardando_IX		;874e   ; el efecto A
mueve_la_bomba:		; Cae, revienta y desaparece
	ld ix,0d6b8h		;8751   ; la bomba
	ld a,(ix+001h)		;8755   ; Y de la bomba
	and a			;8758   ; es cero? (Y de la bomba)
	ret z			;8759   ; sale de mueve_la_bomba si es cero: Y de la bomba
	ld de,(0d6b8h)		;875a   ; la bomba
	ld h,(ix+002h)		;875e   ; pantalla de la bomba
	ld a,h			;8761   ; pantalla de la bomba, a A
	cp 003h		;8762   ; pantalla de la bomba: 3?
	jr nc,revienta_1		;8764   ; no: adelante, a 0x87C0: Y de la bomba, a cero
	ld c,000h		;8766
	ld a,(ix+004h)		;8768   ; si ha reventado
	and 080h		;876b   ; si ha reventado: solo los bits de 0x80
	ld l,a			;876d   ; si ha reventado, a L
	bit 0,(ix+004h)		;876e   ; mira el bit 0: si ha reventado
	jr nz,revienta		;8772   ; no: sigue la lista de dibujos hasta el 255
	ld a,(ix+005h)		;8774   ; el dibujo de la bomba
	ld a,r		;8777   ; un numero al azar: el registro R
	and 001h		;8779   ; un numero al azar: solo los bits de 1
	add a,05bh		;877b   ; un numero al azar + 0x5B
	ld b,a			;877d   ; un numero al azar, a B
	ld (ix+005h),a		;877e   ; guarda el dibujo de la bomba
	ld a,l			;8781   ; si ha reventado, a A
	call 0722eh		;8782   ; las piezas del vehiculo
	ld l,(ix+000h)		;8785   ; X de la bomba
	ld bc,00008h		;8788   ; 8: para restarlo
	and a			;878b   ; es cero? (las piezas del vehiculo)
	jr z,mueve_la_bomba_1		;878c   ; si: adelante, a 0x8792: la velocidad de la bomba
	sbc hl,bc		;878e   ; HL - 8: para restarlo
	jr mueve_la_bomba_2		;8790   ; adelante, a 0x8793: la velocidad de la bomba
mueve_la_bomba_1:
	add hl,bc			;8792   ; HL + 8: para restarlo
mueve_la_bomba_2:
	ld a,d			;8793
	cp 075h		;8794   ; 0x75?
	jr nc,mueve_la_bomba_3		;8796   ; no: adelante, a 0x87A5: pone el bit 0: si ha reventado
	add a,(ix+003h)		;8798   ; la velocidad de la bomba
	ld d,a			;879b
	ld e,l			;879c   ; 8: para restarlo, byte bajo, a E
	ld (0d6b8h),de		;879d   ; guarda la bomba
	ld (ix+002h),h		;87a1   ; guarda pantalla de la bomba
	ret			;87a4   ; fin de mueve_la_bomba
mueve_la_bomba_3:
	set 0,(ix+004h)		;87a5   ; pone el bit 0: si ha reventado
	ld hl,087d6h		;87a9   ; la lista de dibujos, hasta un 255
	ld (0d6beh),hl		;87ac   ; guarda por donde va el reventon de la bomba
	jr mueve_la_bomba		;87af   ; cae, revienta y desaparece
revienta:		; Sigue la lista de dibujos hasta el 255
	push hl			;87b1   ; guarda HL: hace falta para otra cosa (que sonidos de fondo hay)
	ld hl,0d69fh		;87b2   ; que sonidos de fondo hay
	set 1,(hl)		;87b5   ; pone el bit 1 de que sonidos de fondo hay
	ld hl,(0d6beh)		;87b7   ; por donde va el reventon de la bomba
	ld a,(hl)			;87ba   ; lee por donde va el reventon de la bomba
	cp 0ffh		;87bb   ; es 0xFF?
	jr nz,revienta_2		;87bd   ; no: adelante, a 0x87CA: por donde va el reventon de la bomba
	pop hl			;87bf   ; HL otra vez: Y de la bomba, a cero
revienta_1:
	ld (ix+001h),000h		;87c0   ; Y de la bomba, a cero
	ld hl,0d69fh		;87c4   ; que sonidos de fondo hay
	res 1,(hl)		;87c7   ; quita el bit 1 de que sonidos de fondo hay
	ret			;87c9   ; fin de revienta
revienta_2:
	inc hl			;87ca   ; HL al byte siguiente, para la proxima
	ld (0d6beh),hl		;87cb   ; guarda por donde va el reventon de la bomba
	pop hl			;87ce   ; saca HL, que se guardo antes de llegar aqui
	ld b,a			;87cf   ; por donde va el reventon de la bomba, a B
	ld a,l			;87d0
	ld d,076h		;87d1
	jp 0722eh		;87d3   ; las piezas del vehiculo

; ----------------------------------------------------------------------
; DATOS reventon_de_la_bomba: La lista de dibujos, hasta un 255
;   0x87d6..0x87dd  (7 bytes)
DATA_reventon_de_la_bomba:
	defb 05dh,05eh,05dh,05eh,05fh,060h,0ffh	; 87d6

; ----------------------------------------------------------------------
; DATOS dibujo_del_vehiculo: Uno de tres
;   0x87dd..0x87de  (1 bytes)
DATA_dibujo_del_vehiculo:
	defb 057h	; 87dd

; ----------------------------------------------------------------------
; DATOS patrullas: Diez: la fila del mapa, la pantalla en que empieza y cuanto
;   anda
;   0x87de..0x8822  (68 bytes)
DATA_patrullas:
	defb 012h,002h,000h,000h,019h,003h,000h,000h,030h,003h,000h,000h,042h,005h,000h,000h	; 87de  ........0...B...
	defb 058h,003h,000h,000h,061h,004h,000h,000h,070h,002h,000h,000h,08dh,002h,000h,000h	; 87ee  X...a...p.......
	defb 090h,004h,000h,000h,0a1h,005h,000h,000h,0b0h,003h,000h,000h,0c2h,004h,000h,000h	; 87fe  ................
	defb 0c8h,004h,000h,000h,0d3h,003h,000h,000h,0e4h,004h,000h,000h,0e9h,006h,000h,000h	; 880e  ................
	defb 0c9h,000h,000h,000h	; 881e

; ======================================================================
; CODIGO 0x8822..0x888e  (108 bytes)
; ======================================================================


revienta_3:
	jr $+114		;8822   ; los que tenga la lista
mete_los_objetos_de_la_sala:		; A objetos de tres bytes, de HL a la lista
	ld (0d742h),a		;8824   ; guarda cuantos objetos hay
	and a			;8827   ; mira si A es cero
	ret z			;8828   ; sale de mete_los_objetos_de_la_sala si es cero: cuantos objetos hay
	push bc			;8829   ; guarda BC mientras llama a marca_su_estorbo
	ld b,a			;882a
	ld de,0d743h		;882b   ; los objetos de la sala
mete_los_objetos_de_la_sala_1:
	push bc			;882e   ; guarda BC mientras llama a marca_su_estorbo
	push hl			;882f   ; guarda HL mientras llama a marca_su_estorbo
	push de			;8830   ; guarda DE mientras llama a marca_su_estorbo
	ld e,(hl)			;8831   ; E, byte bajo de la direccion leida
	inc hl			;8832   ; HL al byte siguiente, que es el que toca
	ld d,(hl)			;8833   ; D, byte alto de la direccion leida
	inc hl			;8834   ; HL al byte siguiente, que es el que toca
	ld a,(hl)			;8835   ; lee el byte que toca
	bit 7,d		;8836   ; bit 7 de D?
	jr z,mete_los_objetos_de_la_sala_2		;8838   ; no: adelante, a 0x8841
	and 003h		;883a   ; A: solo los bits de 3
	res 7,d		;883c   ; quita el bit 7 de D
	call marca_su_estorbo		;883e   ; un objeto ancho cierra el paso
mete_los_objetos_de_la_sala_2:
	pop de			;8841   ; DE otra vez, como en 0x8830
	pop hl			;8842   ; HL otra vez, como en 0x882F
	ld bc,00003h		;8843   ; 3 bytes
	ldir		;8846   ; copia BC bytes de HL a DE
	pop bc			;8848   ; BC otra vez, como en 0x882E
	djnz mete_los_objetos_de_la_sala_1		;8849   ; repite desde 0x882E, B vueltas
	pop bc			;884b   ; BC otra vez, como en 0x8829
	ret			;884c   ; fin de mete_los_objetos_de_la_sala
marca_su_estorbo:		; Un objeto ancho cierra el paso: lo apunta en la rejilla
	ld l,a			;884d
	ld h,000h		;884e   ; H a cero, para multiplicar solo L
	ld bc,0888eh		;8850
	add hl,hl			;8853   ; HL x 2, y ya esta
	add hl,bc			;8854   ; HL + que casillas cierra cada objeto ancho
	ld a,e			;8855
	and 007h		;8856   ; A: solo los bits de 7
	ld b,a			;8858
	ld a,(hl)			;8859   ; lee el byte que toca
	jr z,marca_su_estorbo_2		;885a   ; si: adelante, a 0x885F: la fila por cuatro
marca_su_estorbo_1:
	rrca			;885c   ; que casillas cierra cada objeto ancho: gira a la derecha
	djnz marca_su_estorbo_1		;885d   ; repite desde 0x885C, B vueltas
marca_su_estorbo_2:
	ex af,af'			;885f   ; guarda A en el otro juego
	inc hl			;8860   ; HL al byte siguiente, que es el que toca
	ld b,(hl)			;8861   ; B, de que casillas cierra cada objeto ancho
	ld a,d			;8862
	add a,a			;8863   ; la fila por cuatro: cuatro casillas de rejilla por byte
	add a,a			;8864   ; y ya es la fila por cuatro
	ld d,a			;8865
	ld a,e			;8866
	and 018h		;8867   ; A: solo los bits de 0x18
	rrca			;8869   ; A: gira a la derecha
	rrca			;886a   ; A: gira a la derecha
	rrca			;886b   ; A: gira a la derecha
	add a,d			;886c
	ld l,a			;886d
	ld h,000h		;886e
	ld de,09984h		;8870   ; un bit por casilla
	add hl,de			;8873   ; HL + un bit por casilla
	ex af,af'			;8874   ; recupera el A guardado
marca_su_estorbo_3:
	push af			;8875   ; guarda A y banderas: hace falta para otra cosa
	push af			;8876   ; guarda A y banderas: hace falta para otra cosa
	jr nc,marca_su_estorbo_4		;8877   ; no: adelante, a 0x887B
	and 007h		;8879   ; que casillas cierra cada objeto ancho: solo los bits de 7
marca_su_estorbo_4:
	or (hl)			;887b   ; que casillas cierra cada objeto, junto con un bit por casilla
	ld (hl),a			;887c   ; lo guarda donde apunta HL
	pop af			;887d   ; A y banderas otra vez, como en 0x8876
	jr nc,marca_su_estorbo_5		;887e   ; no: adelante, a 0x8886
	inc hl			;8880   ; HL al byte siguiente, que es el que toca
	and 0e0h		;8881   ; A: solo los bits de 0xE0
	or (hl)			;8883   ; A, junto con un bit por casilla
	ld (hl),a			;8884   ; lo guarda donde apunta HL
	dec hl			;8885   ; HL, al byte de antes de un bit por casilla
marca_su_estorbo_5:
	inc hl			;8886   ; HL al byte siguiente, para la proxima
	inc hl			;8887   ; HL al byte siguiente, para la proxima
	inc hl			;8888   ; HL al byte siguiente, para la proxima
	inc hl			;8889   ; HL al byte siguiente, para la proxima
	pop af			;888a   ; A y banderas otra vez, como en 0x8875
	djnz marca_su_estorbo_3		;888b   ; repite desde 0x8875, B vueltas
	ret			;888d   ; fin de marca_su_estorbo

; ----------------------------------------------------------------------
; DATOS estorbos: Que casillas cierra cada objeto ancho
;   0x888e..0x8894  (6 bytes)
DATA_estorbos:
	defb 0e0h,002h,0e0h,001h,080h,003h	; 888e

; ======================================================================
; CODIGO 0x8894..0x88df  (75 bytes)
; ======================================================================


pinta_los_objetos:		; Los que tenga la lista
	ld a,(0d742h)		;8894   ; cuantos objetos hay
	and a			;8897   ; es cero? (cuantos objetos hay)
	ret z			;8898   ; sale de pinta_los_objetos si es cero: cuantos objetos hay
	ld b,a			;8899
	ld hl,0d743h		;889a   ; los objetos de la sala
pinta_los_objetos_1:
	push bc			;889d   ; guarda BC mientras llama a pinta_una_figura
	ld a,(hl)			;889e   ; lee los objetos de la sala
	add a,a			;889f   ; x 8: los objetos de la sala
	add a,a			;88a0   ; x 8: los objetos de la sala
	add a,a			;88a1   ; x 8: los objetos de la sala
	ld e,a			;88a2   ; los objetos de la sala + los + los objetos de la, a E
	inc hl			;88a3   ; HL al byte siguiente de los objetos de la sala
	ld a,(hl)			;88a4   ; lee los objetos de la sala
	and 01fh		;88a5   ; los objetos de la sala: solo los bits de 0x1F
	add a,a			;88a7   ; los objetos de la sala + los objetos de la sala
	add a,a			;88a8   ; los objetos de la sala + los objetos de + los objetos de la sala + los objetos de
	add a,a			;88a9   ; los objetos de la sala + los + los + los objetos de la sala + los + los
	ld d,a			;88aa   ; los objetos de la sala + los + los objetos de la, a D
	ld a,(hl)			;88ab   ; lee los objetos de la sala
	and 040h		;88ac   ; los objetos de la sala: solo los bits de 0x40
	rlca			;88ae   ; los objetos de la sala: gira a la izquierda
	rlca			;88af   ; los objetos de la sala: gira a la izquierda
	ld c,a			;88b0   ; los objetos de la sala, a C
	bit 7,(hl)		;88b1   ; bit 7 de los objetos de la sala?
	inc hl			;88b3   ; HL al byte siguiente de los objetos de la sala
	jr z,pinta_los_objetos_2		;88b4   ; si: adelante, a 0x88BC
	ld a,(0d719h)		;88b6   ; si los objetos estan pintados
	and a			;88b9   ; es cero? (si los objetos estan pintados)
	jr nz,pinta_los_objetos_3		;88ba   ; no: adelante, a 0x88DA
pinta_los_objetos_2:
	ld a,(hl)			;88bc   ; lee los objetos de la sala
	and 003h		;88bd   ; los objetos de la sala: solo los bits de 3
	add a,036h		;88bf   ; los objetos de la sala + 0x36
	ld b,a			;88c1   ; los objetos de la sala, a B
	ld a,(hl)			;88c2   ; lee los objetos de la sala
	and 0c0h		;88c3   ; los objetos de la sala: solo los bits de 0xC0
	ex af,af'			;88c5   ; guarda A en el otro juego
	ld a,(hl)			;88c6   ; lee los objetos de la sala
	push hl			;88c7   ; guarda HL mientras llama a pinta_una_figura
	ld l,a			;88c8   ; los objetos de la sala, a L
	and 01ch		;88c9   ; los objetos de la sala: solo los bits de 0x1C
	rrca			;88cb   ; los objetos de la sala: gira a la derecha
	rrca			;88cc   ; los objetos de la sala: gira a la derecha
	ld h,c			;88cd   ; los objetos de la sala, a H
	ld c,a			;88ce   ; los objetos de la sala, a C
	ld a,l			;88cf   ; los objetos de la sala, a A
	and 020h		;88d0   ; los objetos de la sala: solo los bits de 0x20
	add a,a			;88d2   ; los objetos de la sala + los objetos de la sala
	or c			;88d3   ; los objetos de la sala + los, junto con los objetos de la sala
	ld c,a			;88d4   ; los objetos de la sala + los objetos de la sala, a C
	ex af,af'			;88d5   ; recupera el A guardado: el dibujo B en DE
	call pinta_una_figura		;88d6   ; el dibujo B en DE
	pop hl			;88d9   ; HL otra vez, como en 0x88C7
pinta_los_objetos_3:
	inc hl			;88da   ; HL al byte siguiente, para la proxima
	pop bc			;88db   ; BC otra vez, como en 0x889D
	djnz pinta_los_objetos_1		;88dc   ; repite desde 0x889D, B vueltas
	ret			;88de   ; fin de pinta_los_objetos

; ----------------------------------------------------------------------
; DATOS suelto_88DF: Un byte que nadie usa
;   0x88df..0x88e0  (1 bytes)
DATA_suelto_88DF:
	defb 0c9h	; 88df

; ======================================================================
; CODIGO 0x88e0..0x895f  (127 bytes)
; ======================================================================


pinta_los_objetos_4:
	jr cuida_la_vaina		;88e0   ; pinta el nido y, si el monstruo deja una vaina, la apunta
busca_el_sitio_de_la_vaina:		; Una por cada zona exterior
	ld hl,(0d692h)		;88e2   ; en que sala del mapa esta
	ld a,(hl)			;88e5   ; lee en que sala del mapa esta
	cp 00fh		;88e6   ; en que sala del mapa esta: 0x0F?
	ret nc			;88e8   ; sale de busca_el_sitio_de_la_vaina si es mayor o igual
	ld l,a			;88e9   ; en que sala del mapa esta, a L
	ld h,000h		;88ea   ; H a cero, para multiplicar solo L
	push hl			;88ec   ; guarda HL: hace falta para otra cosa
	ld bc,0898ch		;88ed
	add hl,hl			;88f0   ; HL x 2, y ya esta
	add hl,bc			;88f1   ; HL + X e Y, uno por zona exterior
	ld e,(hl)			;88f2   ; E, byte bajo: donde esta el nido
	inc hl			;88f3   ; HL al byte siguiente, que es el que toca
	ld d,(hl)			;88f4   ; D, byte alto: donde esta el nido
	ld (0d70ah),de		;88f5   ; guarda donde esta el nido
	pop hl			;88f9   ; HL otra vez: que nidos tienen vaina
	ld bc,0d6c1h		;88fa   ; que nidos tienen vaina
	add hl,bc			;88fd   ; HL + que nidos tienen vaina
	ld (0d6ach),hl		;88fe   ; guarda el nido de esta zona
	ret			;8901   ; fin de busca_el_sitio_de_la_vaina
cuida_la_vaina:		; Pinta el nido y, si el monstruo deja una vaina, la apunta
	ld de,(0d70ah)		;8902   ; donde esta el nido
	ld a,d			;8906   ; donde esta el nido, byte alto, a A
	and a			;8907   ; mira si A es cero
	ret z			;8908   ; sale de cuida_la_vaina si es cero
	ld hl,089b9h		;8909   ; que dibujo toca y por donde va
	ld a,(hl)			;890c   ; lee que dibujo toca y por donde va
	ld b,07bh		;890d   ; 0x7B, para B en que dibujo toca y por donde va
	cp b			;890f   ; que dibujo toca y por donde va, contra B
	jr nz,cuida_la_vaina_1		;8910   ; no: adelante, a 0x8913: por donde va la animacion del nido
	inc b			;8912   ; 0x7B, para B en que dibujo toca y por donde va + 1
cuida_la_vaina_1:
	ld (hl),b			;8913   ; guarda B en que dibujo toca y por donde va
	ld hl,(089bah)		;8914   ; por donde va la animacion del nido
	ld a,(hl)			;8917   ; lee por donde va la animacion del nido
	cp 0ffh		;8918   ; es 0xFF?
	jr nz,cuida_la_vaina_2		;891a   ; no: adelante, a 0x8920: por donde va la animacion del nido
	ld hl,089aah		;891c   ; dibujos, hasta un 255
	ld a,(hl)			;891f   ; lee dibujos, hasta un 255
cuida_la_vaina_2:
	and 07fh		;8920   ; dibujos, hasta un 255: solo los bits de 0x7F
	ld c,a			;8922   ; dibujos, hasta un 255, a C
	ld a,(hl)			;8923   ; lee dibujos, hasta un 255
	inc hl			;8924   ; HL al byte siguiente de dibujos, hasta un 255
	ld (089bah),hl		;8925   ; guarda por donde va la animacion del nido
	and 080h		;8928   ; dibujos, hasta un 255: solo los bits de 0x80
	call pinta_una_figura		;892a   ; el dibujo B en DE
	ld hl,(0d6ach)		;892d   ; el nido de esta zona
	ld a,(hl)			;8930   ; lee el nido de esta zona
	and a			;8931   ; mira si A es cero
	ld b,01dh		;8932
	jr z,hay_vaina_o_no		;8934   ; si: con vaina puesta, el dibujo cambia
	inc b			;8936
	ld a,d			;8937
	add a,003h		;8938   ; A + 3
	ld d,a			;893a
hay_vaina_o_no:		; Con vaina puesta, el dibujo cambia
	xor a			;893b   ; A a cero, para el dibujo B en DE
	ld c,a			;893c
	push hl			;893d   ; guarda HL mientras llama a pinta_una_figura
	ld h,001h		;893e
	call pinta_una_figura		;8940   ; el dibujo B en DE
	pop hl			;8943   ; HL otra vez: si acaba de dejar una vaina
	ld ix,0d71ah		;8944   ; si acaba de dejar una vaina
	ld a,(ix+000h)		;8948   ; si acaba de dejar una vaina
	and a			;894b   ; es cero? (si acaba de dejar una vaina)
	jr z,$+22		;894c   ; si: si puede dejarla
	inc (hl)			;894e
	ld hl,0d696h		;894f   ; las vainas puestas
	inc (hl)			;8952   ; las vainas puestas + 1
	ld (ix+000h),000h		;8953   ; si acaba de dejar una vaina, a cero
	ld a,01bh		;8957
	push af			;8959   ; guarda A y banderas mientras llama a come_o_suelta
	call come_o_suelta		;895a   ; suena y guarda
	pop af			;895d   ; A y banderas otra vez, como en 0x8959
	ret			;895e   ; fin de hay_vaina_o_no

; ----------------------------------------------------------------------
; DATOS suelto_895F: 3 bytes que nadie usa
;   0x895f..0x8962  (3 bytes)
DATA_suelto_895F:
	defb 020h,0f8h,0c9h	; 895f

; ======================================================================
; CODIGO 0x8962..0x898c  (42 bytes)
; ======================================================================


cerca_del_nido:		; Si puede dejarla
	ld a,(hl)			;8962   ; lee el byte que toca
	and a			;8963   ; mira si A es cero
	ret nz			;8964   ; sale de cerca_del_nido si no es cero
	ld a,(0d67fh)		;8965   ; la postura
	cp 003h		;8968   ; la postura: 3?
	ret nc			;896a   ; sale de cerca_del_nido si es mayor o igual (la postura)
	ld bc,(0d679h)		;896b   ; la X del monstruo
	ld a,b			;896f   ; la X del monstruo, byte alto, a A
	cp d			;8970   ; la X del monstruo, byte alto, contra D
	ret nc			;8971   ; sale de cerca_del_nido si es mayor o igual
	add a,014h		;8972   ; la X del monstruo, byte alto + 0x14
	cp d			;8974   ; la X del monstruo, byte alto, contra D
	ret c			;8975   ; sale de cerca_del_nido si es menor
	ld a,e			;8976
	sub 020h		;8977   ; A - 0x20
	jr c,cerca_del_nido_1		;8979   ; si: adelante, a 0x897D: hacia donde mira y si esta en el aire
	cp c			;897b   ; A, contra la X del monstruo, byte bajo
	ret nc			;897c   ; sale de cerca_del_nido si es mayor o igual
cerca_del_nido_1:
	add a,03ch		;897d   ; A + 0x3C
	cp c			;897f   ; A, contra la X del monstruo, byte bajo
	ret c			;8980   ; sale de cerca_del_nido si es menor
	ld a,(0d678h)		;8981   ; hacia donde mira y si esta en el aire
	bit 1,a		;8984   ; bit 1 de hacia donde mira y si esta en el aire?
	ret nz			;8986   ; sale de cerca_del_nido si no es cero: hacia donde mira y si esta en el aire
	ld (ix+000h),001h		;8987   ; si acaba de dejar una vaina: 1
	ret			;898b   ; fin de cerca_del_nido

; ----------------------------------------------------------------------
; DATOS sitios_de_los_nidos: X e Y, uno por zona exterior
;   0x898c..0x89aa  (30 bytes)
DATA_sitios_de_los_nidos:
	defb 010h,090h,010h,020h,000h,000h,000h,000h,010h,020h,000h,000h,000h,000h,010h,020h	; 898c  ... ..... ..... 
	defb 0e0h,090h,010h,068h,000h,000h,000h,040h,0b8h,048h,0e0h,018h,0c0h,020h	; 899c  ...h...@.H... 

; ----------------------------------------------------------------------
; DATOS animacion_del_nido: Dibujos, hasta un 255
;   0x89aa..0x89b9  (15 bytes)
DATA_animacion_del_nido:
	defb 047h,087h,0c5h,005h,043h,083h,0c1h,001h,002h,0c2h,084h,044h,086h,046h,0ffh	; 89aa  G...C......D.F.

; ----------------------------------------------------------------------
; DATOS estado_del_nido: Que dibujo toca y por donde va
;   0x89b9..0x89bc  (3 bytes)
DATA_estado_del_nido:
	defb 07bh,0aah,089h	; 89b9

; ======================================================================
; CODIGO 0x89bc..0x8a1a  (94 bytes)
; ======================================================================


suena:		; Efecto A; con 255, lo que toque de fondo
	cp 0ffh		;89bc   ; es 0xFF?
	jr z,sonido_de_fondo		;89be   ; si: A veces, el del disparo o el de lo que cae
	call prepara_el_efecto		;89c0   ; calla el chip y escribe los registros de la tabla
	ei			;89c3   ; vuelven las interrupciones, y con ellas la musica
	ret			;89c4   ; fin de suena
prepara_el_efecto:		; Calla el chip y escribe los registros de la tabla
	di			;89c5   ; sin interrupciones mientras: 13 vueltas
	push hl			;89c6   ; guarda HL: el bucle lo gasta
	push de			;89c7   ; guarda DE: el bucle lo gasta
	push bc			;89c8   ; guarda BC: el bucle lo gasta
	push af			;89c9   ; guarda A y banderas: el bucle lo gasta
	ld b,00dh		;89ca   ; 13 vueltas
prepara_el_efecto_1:
	ld a,b			;89cc   ; 13 vueltas, a A
	out (0a0h),a		;89cd   ; elige el registro del PSG
	xor a			;89cf   ; A a cero, y sin acarreo
	out (0a1h),a		;89d0   ; su valor
	djnz prepara_el_efecto_1		;89d2   ; repite desde 0x89CC, 13 vueltas: elige el registro del PSG
	pop af			;89d4   ; A y banderas otra vez: los del 1 al 12
	cp 00dh		;89d5   ; 0x0D?
	ld hl,08a1ah		;89d7   ; los del 1 al 12
	jr c,prepara_el_efecto_2		;89da   ; si: adelante, a 0x89E1
	ld hl,0edd0h		;89dc
	sub 00dh		;89df   ; A - 0x0D
prepara_el_efecto_2:
	and a			;89e1   ; mira si A es cero
	jr z,prepara_el_efecto_4		;89e2   ; si: adelante, a 0x89EE
	ld b,a			;89e4
prepara_el_efecto_3:
	ld e,(hl)			;89e5
	ld d,000h		;89e6   ; D a cero: solo cuenta E
	ex de,hl			;89e8   ; HL pasa a DE, y al reves
	add hl,hl			;89e9   ; HL x 2, y ya esta
	inc hl			;89ea   ; HL al byte siguiente, que es el que toca
	add hl,de			;89eb   ; HL + DE
	djnz prepara_el_efecto_3		;89ec   ; repite desde 0x89E5, B vueltas
prepara_el_efecto_4:
	ld b,(hl)			;89ee
	inc hl			;89ef   ; HL al byte siguiente, que es el que toca
prepara_el_efecto_5:
	ld a,(hl)			;89f0   ; lee el byte que toca
	inc hl			;89f1   ; HL al byte siguiente, que es el que toca
	ld c,(hl)			;89f2
	inc hl			;89f3   ; HL al byte siguiente, para la proxima
	out (0a0h),a		;89f4   ; elige el registro del PSG
	ld a,c			;89f6
	out (0a1h),a		;89f7   ; su valor
	djnz prepara_el_efecto_5		;89f9   ; repite desde 0x89F0, B vueltas: elige el registro del PSG
	pop bc			;89fb   ; BC otra vez, como en 0x89C8
	pop de			;89fc   ; DE otra vez, como en 0x89C7
	pop hl			;89fd   ; HL otra vez, como en 0x89C6
	ret			;89fe   ; fin de prepara_el_efecto
sonido_de_fondo:		; A veces, el del disparo o el de lo que cae
	ld a,(0d69fh)		;89ff   ; que sonidos de fondo hay
	and a			;8a02   ; es cero? (que sonidos de fondo hay)
	ret z			;8a03   ; sale de sonido_de_fondo si es cero: que sonidos de fondo hay
	ld d,a			;8a04
	ld a,r		;8a05   ; un numero al azar: el registro R
	and 00fh		;8a07   ; un numero al azar: solo los bits de 0x0F
	rra			;8a09   ; un numero al azar: a la derecha: el bit 0 sale al acarreo
	jr c,sonido_de_fondo_1		;8a0a   ; si: adelante, a 0x8A12
	bit 0,d		;8a0c   ; bit 0 de D?
	ret z			;8a0e   ; sale de sonido_de_fondo si es cero
	jp prepara_el_efecto		;8a0f   ; calla el chip y escribe los registros de la tabla
sonido_de_fondo_1:
	bit 1,d		;8a12   ; bit 1 de D?
	ret z			;8a14   ; sale de sonido_de_fondo si es cero
	add a,008h		;8a15   ; un numero al azar + 8
	jp prepara_el_efecto		;8a17   ; calla el chip y escribe los registros de la tabla

; ----------------------------------------------------------------------
; DATOS efectos: Los del 1 al 12: registros del chip y su valor
;   0x8a1a..0x8ac0  (166 bytes)
DATA_efectos:
	defb 005h,006h,00ah,007h,002h,009h,010h,00bh,0c8h,00dh,000h,005h,006h,001h,007h,002h	; 8a1a  ................
	defb 009h,010h,00bh,064h,00dh,001h,005h,006h,005h,007h,002h,009h,010h,00bh,096h,00dh	; 8a2a  ...d............
	defb 000h,006h,006h,003h,007h,002h,009h,010h,00bh,08ah,00ch,002h,00dh,001h,006h,006h	; 8a3a  ................
	defb 00ch,007h,002h,009h,010h,00bh,0b0h,00ch,004h,00dh,000h,005h,006h,006h,007h,002h	; 8a4a  ................
	defb 009h,010h,00bh,0ffh,00dh,001h,006h,006h,01fh,007h,002h,009h,010h,00bh,090h,00ch	; 8a5a  ................
	defb 001h,00dh,001h,006h,006h,002h,007h,002h,009h,010h,00bh,020h,00ch,003h,00dh,001h	; 8a6a  ........... ....
	defb 006h,006h,00ch,007h,004h,00ah,010h,00bh,084h,00ch,003h,00dh,001h,006h,006h,008h	; 8a7a  ................
	defb 007h,004h,00ah,010h,00bh,018h,00ch,001h,00dh,001h,006h,006h,00ah,007h,004h,00ah	; 8a8a  ................
	defb 010h,00bh,020h,00ch,003h,00dh,000h,005h,006h,007h,007h,004h,00ah,010h,00bh,050h	; 8a9a  .. ............P
	defb 00dh,001h,006h,006h,00dh,007h,004h,00ah,010h,00bh,0eeh,00ch,002h,00dh,001h,0c9h	; 8aaa  ................
	defb 00dh,001h,0c9h,0cdh,033h,00bh	; 8aba

; ======================================================================
; CODIGO 0x8ac0..0x8b0f  (79 bytes)
; ======================================================================


pantalla_de_inicio:		; Borra y escribe los cinco letreros
	ld a,000h		;8ac0
	call limpia_la_copia		;8ac2   ; puntos a cero y colores a A
	ld a,015h		;8ac5
	call suena		;8ac7   ; efecto A
	ld de,0040ch		;8aca
	ld hl,08bf8h		;8acd   ; con ordenes de color
	ld b,008h		;8ad0
	ld a,(0d64ah)		;8ad2   ; si se juega con palanca
	and a			;8ad5   ; es cero? (si se juega con palanca)
	call escribe_grande		;8ad6   ; letras de doble alto, con ordenes de color
	ld d,007h		;8ad9
	ld b,005h		;8adb
	dec a			;8add
	call escribe_grande		;8ade   ; letras de doble alto, con ordenes de color
	ld b,014h		;8ae1
	ld d,00ah		;8ae3
	ld e,006h		;8ae5
	xor a			;8ae7   ; A a cero, para letras de doble alto, con ordenes de color
	dec a			;8ae8
	call escribe_grande		;8ae9   ; letras de doble alto, con ordenes de color
	ld b,018h		;8aec
	ld d,011h		;8aee
	ld e,002h		;8af0
	dec a			;8af2
	call escribe_grande		;8af3   ; letras de doble alto, con ordenes de color
	ld b,01ch		;8af6
	ld d,014h		;8af8
	dec a			;8afa
	call escribe_grande		;8afb   ; letras de doble alto, con ordenes de color
	ld a,002h		;8afe   ; 2, para que clase de sala es
	ld (0d73ch),a		;8b00   ; guarda que clase de sala es
	dec a			;8b03   ; 2, para que clase de sala es - 1
	call pide_ensenarlo		;8b04   ; para que la interrupcion lo mande a la pantalla
	halt			;8b07
	ld b,080h		;8b08
	ld e,l			;8b0a
	ld d,h			;8b0b
	ldir		;8b0c   ; copia BC bytes de HL a DE
	ret			;8b0e   ; fin de pantalla_de_inicio

; ----------------------------------------------------------------------
; DATOS resto_8B0F: Sin uso visto
;   0x8b0f..0x8b2a  (27 bytes)
DATA_resto_8B0F:
	defb 000h,018h,00ah,009h,042h,04bh,0d1h,0d5h,0cdh,096h,006h,0ebh,0d1h,0c1h,0d5h,011h	; 8b0f  ....BK..........
	defb 071h,0f4h,0ebh,0d5h,0edh,0b0h,0ebh,0d1h,0e5h,02ah,063h	; 8b1f  q........*c

; ======================================================================
; CODIGO 0x8b2a..0x8bf8  (206 bytes)
; ======================================================================


escribe_grande:		; Letras de doble alto, con ordenes de color
	push af			;8b2a   ; guarda A y banderas: se saca mas adelante, en otra parte
	push de			;8b2b   ; guarda DE: se saca mas adelante, en otra parte
	push bc			;8b2c   ; guarda BC: se saca mas adelante, en otra parte
	push hl			;8b2d   ; HL pasa a IX
	pop ix		;8b2e   ; y ya esta en IX
	di			;8b30   ; sin interrupciones mientras: para la opcion elegida y para la otra
	ld hl,08c61h		;8b31
	jr nz,escribe_grande_1		;8b34   ; no: adelante, a 0x8B39: los colores del letrero, que se cambian aqui
	ld hl,08c59h		;8b36   ; para la opcion elegida y para la otra
escribe_grande_1:
	ld (08b77h),hl		;8b39   ; guarda los colores del letrero, que se cambian aqui
	ld a,e			;8b3c
	rlca			;8b3d   ; A: gira a la izquierda
	rlca			;8b3e   ; A: gira a la izquierda
	rlca			;8b3f   ; A: gira a la izquierda
	ld e,a			;8b40
	ld a,d			;8b41
	rlca			;8b42   ; A: gira a la izquierda
	rlca			;8b43   ; A: gira a la izquierda
	rlca			;8b44   ; A: gira a la izquierda
	ld d,a			;8b45
escribe_grande_2:
	ld a,(ix+000h)		;8b46   ; la letra, o una orden
	cp 0ffh		;8b49   ; es 0xFF? (la letra, o una orden)
	jr nz,una_letra_grande		;8b4b   ; no: colores arriba, en medio y abajo
	inc ix		;8b4d   ; IX al byte siguiente: la letra, o una orden
	ld a,(ix+000h)		;8b4f   ; la letra, o una orden
	ld (08c88h),a		;8b52   ; guarda el color de arriba del letrero
	inc ix		;8b55   ; IX al byte siguiente: la letra, o una orden
	ld a,(ix+000h)		;8b57   ; la letra, o una orden
	ld (08c89h),a		;8b5a   ; guarda el color de en medio del letrero
	inc ix		;8b5d   ; IX al byte siguiente: la letra, o una orden
	ld a,(ix+000h)		;8b5f   ; la letra, o una orden
	ld (08c8ah),a		;8b62   ; guarda el color de abajo del letrero
	inc ix		;8b65   ; IX al byte siguiente
	jr escribe_grande_2		;8b67   ; atras, a 0x8B46: la letra, o una orden
una_letra_grande:		; Colores arriba, en medio y abajo
	push bc			;8b69   ; guarda BC mientras llama a donde_van_sus_colores
	push de			;8b6a   ; guarda DE mientras llama a donde_van_sus_colores
	cp 020h		;8b6b   ; la letra, o una orden: 0x20?
	jr z,letra_siguiente		;8b6d   ; si: ocho puntos a la derecha
	push de			;8b6f   ; guarda DE: hace falta para otra cosa (una casilla por letra)
	exx			;8b70   ; cambia al otro juego de registros: una casilla por letra
	pop de			;8b71   ; DE otra vez: una casilla por letra
	exx			;8b72   ; vuelve a los de antes: una casilla por letra
	call donde_van_sus_colores		;8b73   ; una casilla por letra
	ld hl,08c59h		;8b76   ; el numero se escribe aqui desde 0x8B39
	ld a,(08c88h)		;8b79   ; el color de arriba del letrero
	ld (de),a			;8b7c   ; lo guarda donde apunta DE: el color de arriba del letrero
	exx			;8b7d   ; cambia al otro juego de registros
	push bc			;8b7e   ; guarda BC, que saldra en DE
	exx			;8b7f   ; vuelve a los de antes
	pop de			;8b80   ; DE, con lo que habia en BC
	inc e			;8b81
	inc e			;8b82
	inc e			;8b83
	inc e			;8b84
	ld b,004h		;8b85   ; 4 vueltas
una_letra_grande_1:
	ld a,(hl)			;8b87   ; lee el byte que toca
	ld (de),a			;8b88   ; lo guarda donde apunta DE
	inc hl			;8b89   ; HL al byte siguiente, para la proxima
	inc e			;8b8a
	djnz una_letra_grande_1		;8b8b   ; repite desde 0x8B87, 4 vueltas
	push hl			;8b8d   ; guarda HL mientras llama a donde_van_sus_colores
	call donde_van_sus_colores		;8b8e   ; una casilla por letra
	ld a,(08c89h)		;8b91   ; el color de en medio del letrero
	ld (de),a			;8b94   ; lo guarda donde apunta DE: el color de en medio del letrero
	ld a,(ix+000h)		;8b95   ; la letra, o una orden
	ld l,a			;8b98   ; la letra, o una orden, a L
	ld h,000h		;8b99   ; H a cero, para multiplicar solo L
	add hl,hl			;8b9b   ; x 8: la letra, o una orden
	add hl,hl			;8b9c   ; x 8: la letra, o una orden
	add hl,hl			;8b9d   ; x 8: la letra, o una orden
	ld bc,0df00h		;8b9e
	add hl,bc			;8ba1   ; HL + ocho bytes cada una
	dec h			;8ba2   ; ocho bytes cada una - 1
	ld a,002h		;8ba3
una_letra_grande_2:
	ex af,af'			;8ba5   ; guarda A en el otro juego
	exx			;8ba6   ; cambia al otro juego de registros: 4 vueltas
	push bc			;8ba7   ; guarda BC, que saldra en DE
	exx			;8ba8   ; vuelve a los de antes: 4 vueltas
	pop de			;8ba9   ; DE, con lo que habia en BC
	ld b,004h		;8baa   ; 4 vueltas
una_letra_grande_3:
	ld a,(hl)			;8bac   ; lee el byte que toca
	rrca			;8bad   ; ocho bytes cada una, de la 32 en adelante: gira a la derecha
	or (hl)			;8bae   ; ocho bytes cada una, junto con ocho bytes cada una
	ld (de),a			;8baf   ; lo guarda donde apunta DE
	inc e			;8bb0
	ld (de),a			;8bb1   ; lo guarda donde apunta DE
	inc e			;8bb2
	inc hl			;8bb3   ; HL al byte siguiente, para la proxima
	djnz una_letra_grande_3		;8bb4   ; repite desde 0x8BAC, 4 vueltas
	call donde_van_sus_colores		;8bb6   ; una casilla por letra
	ld a,(08c8ah)		;8bb9   ; el color de abajo del letrero
	ld (de),a			;8bbc   ; lo guarda donde apunta DE: el color de abajo del letrero
	ex af,af'			;8bbd   ; recupera el A guardado: el color de arriba del letrero
	dec a			;8bbe
	jr nz,una_letra_grande_2		;8bbf   ; no: atras, a 0x8BA5
	ld a,(08c88h)		;8bc1   ; el color de arriba del letrero
	ld (de),a			;8bc4   ; lo guarda donde apunta DE: el color de arriba del letrero
	pop hl			;8bc5   ; HL otra vez, como en 0x8B8D
	exx			;8bc6   ; cambia al otro juego de registros: 4 vueltas
	push bc			;8bc7   ; guarda BC, que saldra en DE
	exx			;8bc8   ; vuelve a los de antes: 4 vueltas
	pop de			;8bc9   ; DE, con lo que habia en BC
	ld b,004h		;8bca   ; 4 vueltas
una_letra_grande_4:
	ld a,(hl)			;8bcc   ; lee el byte que toca
	ld (de),a			;8bcd   ; lo guarda donde apunta DE
	inc hl			;8bce   ; HL al byte siguiente, para la proxima
	inc e			;8bcf
	djnz una_letra_grande_4		;8bd0   ; repite desde 0x8BCC, 4 vueltas
letra_siguiente:		; Ocho puntos a la derecha
	inc ix		;8bd2   ; IX al byte siguiente
	pop de			;8bd4   ; DE otra vez, como en 0x8B6A
	ld a,e			;8bd5
	add a,008h		;8bd6   ; A + 8
	ld e,a			;8bd8
	pop bc			;8bd9   ; BC otra vez, como en 0x8B69
	dec b			;8bda
	jp nz,escribe_grande_2		;8bdb   ; no: atras, a 0x8B46: la letra, o una orden
	pop bc			;8bde   ; saca BC, que se guardo antes de llegar aqui
	pop de			;8bdf   ; saca DE, que se guardo antes de llegar aqui
	pop af			;8be0   ; saca A y banderas, que se guardo antes de llegar aqui
	push ix		;8be1   ; IX pasa a HL
	pop hl			;8be3   ; y ya esta en HL
	ei			;8be4   ; vuelven las interrupciones, y con ellas la musica
	ret			;8be5   ; fin de letra_siguiente
donde_van_sus_colores:		; Una casilla por letra
	push hl			;8be6   ; guarda HL mientras llama a casilla_de_color
	exx			;8be7   ; cambia al otro juego de registros
	push de			;8be8   ; guarda DE, que saldra en BC
	ld a,d			;8be9
	add a,008h		;8bea   ; A + 8
	ld d,a			;8bec
	exx			;8bed   ; vuelve a los de antes: HL, el color de ese punto
	pop bc			;8bee   ; BC, con lo que habia en DE
	call casilla_de_color		;8bef   ; HL, el color de ese punto
	push hl			;8bf2   ; guarda HL, que saldra en BC
	exx			;8bf3   ; cambia al otro juego de registros
	pop bc			;8bf4   ; BC, con lo que habia en HL
	exx			;8bf5   ; vuelve a los de antes
	pop hl			;8bf6   ; HL otra vez, como en 0x8BE6
	ret			;8bf7   ; fin de donde_van_sus_colores

; ----------------------------------------------------------------------
; DATOS texto_del_menu: Con ordenes de color
;   0x8bf8..0x8c59  (97 bytes)
DATA_texto_del_menu:
	defb 0ffh,042h,007h,04fh,054h,045h,043h,04ch,041h,044h,04fh,020h,053h,054h,049h,043h	; 8bf8  .B.OTECLADO STIC
	defb 04bh,0ffh,042h,006h,04eh,020h,02dh,053h,050h,041h,043h,045h,02dh,020h,050h,041h	; 8c08  K.B.N -SPACE- PA
	defb 052h,041h,020h,04ah,055h,047h,041h,052h,020h,0ffh,000h,005h,001h,040h,020h,050h	; 8c18  RA JUGAR ....@ P
	defb 052h,04fh,047h,052h,041h,04dh,041h,03ah,020h,052h,041h,046h,041h,045h,04ch,020h	; 8c28  ROGRAMA: RAFAEL 
	defb 047h,04fh,04dh,045h,05ah,040h,020h,047h,052h,041h,046h,049h,043h,04fh,053h,03ah	; 8c38  GOMEZ@ GRAFICOS:
	defb 020h,052h,041h,046h,041h,045h,04ch,020h,041h,02eh,020h,047h,041h,052h,043h,049h	; 8c48   RAFAEL A. GARCI
	defb 041h	; 8c58

; ----------------------------------------------------------------------
; DATOS colores_del_letrero: Para la opcion elegida y para la otra
;   0x8c59..0x8c69  (16 bytes)
DATA_colores_del_letrero:
	defb 0ffh,000h,0ffh,0ffh,0ffh,0ffh,000h,0ffh,000h,000h,000h,000h,000h,000h,000h,000h	; 8c59  ................

; ======================================================================
; CODIGO 0x8c69..0x8c71  (8 bytes)
; ======================================================================


pide_ensenarlo:		; Para que la interrupcion lo mande a la pantalla
	ld (0d650h),a		;8c69   ; guarda que hay que ensenar en la pantalla
	xor a			;8c6c   ; A a cero, para si hay sombra en el suelo
	ld (0d7ach),a		;8c6d   ; guarda si hay sombra en el suelo
	ret			;8c70   ; fin de pide_ensenarlo

; ----------------------------------------------------------------------
; DATOS suelto_8C71: 2 bytes que nadie usa
;   0x8c71..0x8c73  (2 bytes)
DATA_suelto_8C71:
	defb 0c9h,023h	; 8c71

; ======================================================================
; CODIGO 0x8c73..0x8c88  (21 bytes)
; ======================================================================


limpia_la_copia:		; Puntos a cero y colores a A
	ld hl,00000h		;8c73
	ld de,00001h		;8c76
	ld (hl),000h		;8c79
	ld bc,01800h		;8c7b   ; 6144 bytes
	ldir		;8c7e   ; copia BC bytes de HL a DE
	ld (hl),a			;8c80   ; lo guarda donde apunta HL
	ld bc,002ffh		;8c81   ; 767 bytes
	ldir		;8c84   ; copia BC bytes de HL a DE
	xor a			;8c86   ; A a cero y Z
	ret			;8c87   ; sale con A a cero y Z de limpia_la_copia

; ----------------------------------------------------------------------
; DATOS colores_que_tocan: Arriba, en medio y abajo
;   0x8c88..0x8c8c  (4 bytes)
DATA_colores_que_tocan:
	defb 000h,000h,000h,000h	; 8c88

; ======================================================================
; CODIGO 0x8c8c..0x8e5d  (465 bytes)
; ======================================================================


pinta_al_monstruo:		; Con su vaina, su disparo y los demas
	push af			;8c8c   ; guarda A y banderas mientras llama a mueve_el_disparo y mueve_a_los_de_la_sala
	push hl			;8c8d   ; guarda HL mientras llama a mueve_el_disparo y mueve_a_los_de_la_sala
	push de			;8c8e   ; guarda DE mientras llama a mueve_el_disparo y mueve_a_los_de_la_sala
	push bc			;8c8f   ; guarda BC mientras llama a mueve_el_disparo y mueve_a_los_de_la_sala
	call pinta_los_objetos_4		;8c90   ; atras, a 0x88E0: pinta el nido
	call mueve_el_disparo		;8c93   ; carga mientras se mantiene el boton, y sale al soltar
	xor a			;8c96   ; A a cero, para con A=255, prepara sus fichas
	call mueve_a_los_de_la_sala		;8c97   ; con A=255, prepara sus fichas
	pop bc			;8c9a   ; BC otra vez, como en 0x8C8F
	pop de			;8c9b   ; DE otra vez, como en 0x8C8E
	pop hl			;8c9c   ; HL otra vez, como en 0x8C8D
	pop af			;8c9d   ; A y banderas otra vez, como en 0x8C8C
	ret			;8c9e   ; fin de pinta_al_monstruo
mueve_el_disparo:		; Carga mientras se mantiene el boton, y sale al soltar
	ld hl,0d69ah		;8c9f   ; si hay disparo
	ld a,(hl)			;8ca2   ; lee si hay disparo
	and a			;8ca3   ; mira si A es cero
	jp nz,avanza_el_disparo		;8ca4   ; no: su curva, y si choca
	ld a,(0d677h)		;8ca7   ; el mando
	bit 4,a		;8caa   ; bit 4 del mando?
	ld hl,0d65ch		;8cac   ; la fuerza del disparo
	ld de,0d65bh		;8caf   ; si se ha soltado el boton
	ld a,(de)			;8cb2   ; lee si se ha soltado el boton
	jr z,sale_el_disparo		;8cb3   ; si: gasta ataque y elige de donde sale segun la postura
	and a			;8cb5   ; mira si A es cero
	jr nz,mueve_el_disparo_1		;8cb6   ; no: adelante, a 0x8CBD
	ld a,001h		;8cb8
	ld (de),a			;8cba   ; lo guarda en si se ha soltado el boton
	ld (hl),000h		;8cbb   ; 0, en la fuerza del disparo
mueve_el_disparo_1:
	ld a,(hl)			;8cbd   ; lee la fuerza del disparo
	cp 00ah		;8cbe   ; la fuerza del disparo: 0x0A?
	ret z			;8cc0   ; sale de mueve_el_disparo si es igual
	inc (hl)			;8cc1   ; la fuerza del disparo + 1
	ret			;8cc2   ; fin de mueve_el_disparo
sale_el_disparo:		; Gasta ataque y elige de donde sale segun la postura
	and a			;8cc3   ; mira si A es cero
	ret z			;8cc4   ; sale de sale_el_disparo si es cero
	ld a,000h		;8cc5
	ld (de),a			;8cc7   ; lo guarda donde apunta DE
	ld hl,(0d697h)		;8cc8   ; el nivel de ataque
	ld bc,0002bh		;8ccb   ; 43: para restarlo
	and a			;8cce   ; quita el acarreo antes de restar
	sbc hl,bc		;8ccf   ; el nivel de ataque - 43: para restarlo
	jr nc,sale_el_disparo_1		;8cd1   ; no: adelante, a 0x8CD6: el nivel de ataque
	ld hl,00000h		;8cd3
sale_el_disparo_1:
	ld (0d697h),hl		;8cd6   ; guarda el nivel de ataque
	ret c			;8cd9   ; sale de sale_el_disparo si hay acarreo: el nivel de ataque
	ld a,(0d67fh)		;8cda   ; la postura
	cp 015h		;8cdd   ; la postura: 0x15?
	ret nc			;8cdf   ; sale de sale_el_disparo si es mayor o igual (la postura)
	cp 003h		;8ce0   ; la postura: 3?
	jr nc,sale_el_disparo_2		;8ce2   ; no: adelante, a 0x8CE9: DE, corregido
	ld a,00bh		;8ce4   ; 0x0B, para la cabeza
	ld (0d680h),a		;8ce6   ; guarda la cabeza
sale_el_disparo_2:
	ld b,a			;8ce9   ; 0x0B, para la cabeza, a B
	call 071ach		;8cea   ; DE, corregido
	ld c,h			;8ced
	dec b			;8cee
	dec b			;8cef
	dec b			;8cf0
	ld l,b			;8cf1
	ld h,000h		;8cf2   ; H a cero, para multiplicar solo L
	ld b,d			;8cf4
	push de			;8cf5   ; guarda DE: hace falta para otra cosa (segun la postura)
	ld de,08e6ch		;8cf6   ; segun la postura
	add hl,hl			;8cf9   ; x 2: segun la postura
	add hl,de			;8cfa   ; HL + segun la postura
	ld a,(hl)			;8cfb   ; lee el byte que toca
	pop de			;8cfc   ; DE otra vez, como en 0x8CF5
	cp 0ffh		;8cfd   ; es 0xFF?
	ret z			;8cff   ; sale de sale_el_disparo si es igual
	push hl			;8d00   ; guarda HL: hace falta para otra cosa (hacia donde mira y si esta en el aire)
	ld l,a			;8d01   ; segun la postura, a L
	ld h,000h		;8d02
	ld d,c			;8d04
	ld a,(0d678h)		;8d05   ; hacia donde mira y si esta en el aire
	and 080h		;8d08   ; hacia donde mira y si esta en el aire: solo los bits de 0x80
	ld (0d69eh),a		;8d0a   ; guarda hacia donde iba el disparo
	ex de,hl			;8d0d   ; HL pasa a DE: hacia donde iba el disparo
	jr nz,sale_el_disparo_3		;8d0e   ; no: adelante, a 0x8D11
	add hl,de			;8d10   ; HL + DE
sale_el_disparo_3:
	ld e,l			;8d11
	ld c,h			;8d12
	pop hl			;8d13   ; HL otra vez, como en 0x8D00
	inc hl			;8d14   ; HL al byte siguiente, que es el que toca
	ld a,(hl)			;8d15   ; lee el byte que toca
	add a,b			;8d16
	cp 0beh		;8d17   ; 0xBE?
	ret nc			;8d19   ; sale de sale_el_disparo si es mayor o igual
	cp 005h		;8d1a   ; 5?
	ret c			;8d1c   ; sale de sale_el_disparo si es menor
	ld hl,0d689h		;8d1d   ; la X del disparo
	ld (hl),e			;8d20   ; guarda E en la X del disparo
	inc hl			;8d21   ; HL al byte siguiente de la X del disparo
	ld (hl),a			;8d22   ; lo guarda en la X del disparo
	inc hl			;8d23   ; HL al byte siguiente de la X del disparo
	ld (hl),c			;8d24   ; guarda C en la X del disparo
	ld hl,0d69ah		;8d25   ; si hay disparo
	ld (hl),001h		;8d28   ; 1, en si hay disparo
	ld hl,(0d1c2h)		;8d2a   ; Y detras, la pila
	ld (0d657h),hl		;8d2d   ; guarda la curva del disparo
	ld hl,0d68ch		;8d30   ; el dibujo del disparo
	ld (hl),061h		;8d33   ; 0x61, en el dibujo del disparo
	ld a,010h		;8d35
	jp suena		;8d37   ; efecto A
avanza_el_disparo:		; Su curva, y si choca
	ld de,(0d689h)		;8d3a   ; la X del disparo
	ld a,(0d68bh)		;8d3e   ; la pantalla del disparo
	ld c,a			;8d41   ; la pantalla del disparo, a C
	ld a,(hl)			;8d42   ; lee el dibujo del disparo
	dec a			;8d43   ; si hay disparo - 1
	jp nz,sigue_reventando		;8d44   ; no: la lista de dibujos hasta el 255
	ld hl,(0d657h)		;8d47   ; la curva del disparo
	ld a,(hl)			;8d4a   ; lee la curva del disparo
	inc hl			;8d4b   ; HL al byte siguiente de la curva del disparo
	cp 008h		;8d4c   ; la curva del disparo: 8?
	jr c,avanza_el_disparo_1		;8d4e   ; si: adelante, a 0x8D53: la curva del disparo
	dec hl			;8d50   ; HL, al byte de antes de la curva del disparo
	ld a,008h		;8d51
avanza_el_disparo_1:
	add a,d			;8d53   ; A + la X del disparo, byte alto
	ld d,a			;8d54
	ld (0d657h),hl		;8d55   ; guarda la curva del disparo
	ld a,(0d65ch)		;8d58   ; la fuerza del disparo
	ld b,d			;8d5b
	ld d,c			;8d5c   ; la pantalla del disparo, a D
	ld l,a			;8d5d   ; la fuerza del disparo, a L
	ld h,000h		;8d5e
	ld a,(0d69eh)		;8d60   ; hacia donde iba el disparo
	bit 7,a		;8d63   ; bit 7 de hacia donde iba el disparo?
	jr nz,avanza_el_disparo_2		;8d65   ; si: adelante, a 0x8D6A
	add hl,de			;8d67   ; HL + DE
	jr avanza_el_disparo_3		;8d68   ; adelante, a 0x8D6E: que clase de sala es
avanza_el_disparo_2:
	ex de,hl			;8d6a   ; HL pasa a DE, y al reves
	scf			;8d6b   ; acarreo: avanza_el_disparo dice que no
	sbc hl,de		;8d6c   ; HL - DE
avanza_el_disparo_3:
	ld c,h			;8d6e
	ld e,l			;8d6f
	ld d,b			;8d70
	ld a,(0d73ch)		;8d71   ; que clase de sala es
	dec a			;8d74   ; que clase de sala es - 1
	jr nz,avanza_el_disparo_4		;8d75   ; no: adelante, a 0x8D7C
	ld a,064h		;8d77
	cp d			;8d79
	jr c,empieza_a_reventar		;8d7a   ; si: el disparo
avanza_el_disparo_4:
	dec h			;8d7c
	ld a,d			;8d7d
	jr z,avanza_el_disparo_5		;8d7e   ; si: adelante, a 0x8D88
	cp 080h		;8d80   ; 0x80?
	jr c,pinta_el_disparo		;8d82   ; si: dos dibujos por turno
	ld a,07fh		;8d84
	jr empieza_a_reventar		;8d86   ; el disparo
avanza_el_disparo_5:
	cp 0c8h		;8d88   ; 0xC8?
	jp nc,se_acabo_el_disparo		;8d8a   ; no: libre
	push de			;8d8d   ; guarda DE: hace falta para otra cosa
	and 0f8h		;8d8e   ; A: solo los bits de 0xF8
	rrca			;8d90   ; A: gira a la derecha
	ld d,a			;8d91
	ld a,e			;8d92
	and 0c0h		;8d93   ; A: solo los bits de 0xC0
	rlca			;8d95   ; A: gira a la izquierda
	rlca			;8d96   ; A: gira a la izquierda
	add a,d			;8d97
	ld l,a			;8d98
	ld h,000h		;8d99
	ld de,09984h		;8d9b   ; un bit por casilla
	add hl,de			;8d9e   ; HL + un bit por casilla
	pop de			;8d9f   ; DE otra vez, como en 0x8D8D
	ld a,e			;8da0
	and 038h		;8da1   ; A: solo los bits de 0x38
	rrca			;8da3   ; A: gira a la derecha
	rrca			;8da4   ; A: gira a la derecha
	rrca			;8da5   ; A: gira a la derecha
	ld b,a			;8da6
	ld a,080h		;8da7
	jr z,avanza_el_disparo_7		;8da9   ; si: adelante, a 0x8DAE
avanza_el_disparo_6:
	rrca			;8dab   ; A: gira a la derecha
	djnz avanza_el_disparo_6		;8dac   ; repite desde 0x8DAB, B vueltas
avanza_el_disparo_7:
	and (hl)			;8dae   ; A, solo lo comun con un bit por casilla
	jr z,pinta_el_disparo		;8daf   ; si: dos dibujos por turno
	dec hl			;8db1   ; HL, al byte de antes de un bit por casilla
	dec hl			;8db2   ; HL, al byte de antes de un bit por casilla
	dec hl			;8db3   ; HL, al byte de antes de un bit por casilla
	dec hl			;8db4   ; HL, al byte de antes de un bit por casilla
	and (hl)			;8db5   ; A, solo lo comun con un bit por casilla
	jr nz,se_acabo_el_disparo		;8db6   ; no: libre
	ld a,d			;8db8
	and 0f8h		;8db9   ; A: solo los bits de 0xF8
	sub 001h		;8dbb   ; A - 1
empieza_a_reventar:		; El disparo
	ld d,a			;8dbd
	ld a,002h		;8dbe   ; 2, para si hay disparo
	ld (0d69ah),a		;8dc0   ; guarda si hay disparo
	ld hl,08e5dh		;8dc3   ; dibujos, hasta un 255
	ld (0d659h),hl		;8dc6   ; guarda por donde va el reventon
	ld hl,0d69fh		;8dc9   ; que sonidos de fondo hay
	set 0,(hl)		;8dcc   ; pone el bit 0 de que sonidos de fondo hay
pinta_el_disparo:		; Dos dibujos por turno
	ld hl,0d689h		;8dce   ; la X del disparo
	ld (hl),e			;8dd1   ; guarda E en la X del disparo
	inc hl			;8dd2   ; HL al byte siguiente de la X del disparo
	ld (hl),d			;8dd3   ; guarda D en la X del disparo
	inc hl			;8dd4   ; HL al byte siguiente de la X del disparo
	ld (hl),c			;8dd5   ; guarda C en la X del disparo
	ld hl,0d68ch		;8dd6   ; el dibujo del disparo
	ld a,(hl)			;8dd9   ; lee el dibujo del disparo
	cp 062h		;8dda   ; el dibujo del disparo: 0x62?
	ld a,061h		;8ddc   ; 0x61, para guardarloa en el dibujo del disparo
	jr z,pinta_el_disparo_1		;8dde   ; si: adelante, a 0x8DE1
	inc a			;8de0   ; 0x61, para guardarloa en el dibujo del disparo + 1
pinta_el_disparo_1:
	ld (hl),a			;8de1   ; lo guarda en el dibujo del disparo
	ld b,a			;8de2   ; 0x61, para guardarloa en el dibujo del disparo, a B
	push bc			;8de3   ; guarda BC mientras llama a sombra_en_el_exterior
	ld a,d			;8de4
	sub 007h		;8de5   ; A - 7
	ld d,a			;8de7
	ld h,c			;8de8
	ld l,e			;8de9
	ld bc,00004h		;8dea   ; 4: para restarlo
	and a			;8ded   ; quita el acarreo antes de restar
	sbc hl,bc		;8dee   ; HL - 4: para restarlo
	ld a,(0d69eh)		;8df0   ; hacia donde iba el disparo
	and a			;8df3   ; es cero? (hacia donde iba el disparo)
	jr nz,pinta_el_disparo_2		;8df4   ; no: adelante, a 0x8DF8: en las zonas exteriores pinta tambien donde
	add hl,bc			;8df6   ; HL + 4: para restarlo
	add hl,bc			;8df7   ; 4: para restarlo + 4: para restarlo
pinta_el_disparo_2:
	ld e,l			;8df8   ; 4: para restarlo, byte bajo, a E
	call sombra_en_el_exterior		;8df9   ; en las zonas exteriores pinta tambien donde cae
	ld (0d69bh),bc		;8dfc   ; guarda donde estaba la sombra del disparo
	ld a,h			;8e00
	ld (0d69dh),a		;8e01
	xor a			;8e04   ; A a cero, para el dibujo B en DE
	pop bc			;8e05   ; BC otra vez, como en 0x8DE3
	ld c,000h		;8e06
	jp pinta_una_figura		;8e08   ; el dibujo B en DE
se_acabo_el_disparo:		; Libre
	ld hl,0d69ah		;8e0b   ; si hay disparo
	ld (hl),000h		;8e0e   ; 0, en si hay disparo
	ld hl,00000h		;8e10
	ld (0d689h),hl		;8e13   ; guarda la X del disparo
	ld hl,0d69fh		;8e16   ; que sonidos de fondo hay
	res 0,(hl)		;8e19   ; quita el bit 0 de que sonidos de fondo hay
	ret			;8e1b   ; fin de se_acabo_el_disparo
sigue_reventando:		; La lista de dibujos hasta el 255
	ld hl,(0d659h)		;8e1c   ; por donde va el reventon
	ld a,(hl)			;8e1f   ; lee por donde va el reventon
	inc hl			;8e20   ; HL al byte siguiente de por donde va el reventon
	cp 0ffh		;8e21   ; es 0xFF?
	jr z,se_acabo_el_disparo		;8e23   ; si: libre
	ld (0d659h),hl		;8e25   ; guarda por donde va el reventon
	ld hl,0d689h		;8e28   ; la X del disparo
	ld e,(hl)			;8e2b   ; E, byte bajo de la X del disparo
	inc hl			;8e2c   ; HL al byte siguiente de la X del disparo
	ld d,(hl)			;8e2d   ; D, byte alto de la X del disparo
	inc hl			;8e2e   ; HL al byte siguiente de la X del disparo
	ld c,(hl)			;8e2f   ; C, de la X del disparo
	inc hl			;8e30   ; HL al byte siguiente de la X del disparo
	jr pinta_el_disparo_1		;8e31   ; atras, a 0x8DE1
sombra_en_el_exterior:		; En las zonas exteriores pinta tambien donde cae
	ld a,(0d73ch)		;8e33   ; que clase de sala es
	cp 002h		;8e36   ; que clase de sala es: 2?
	ld b,000h		;8e38
	ret nz			;8e3a   ; sale de sombra_en_el_exterior si no es cero: que clase de sala es
	push de			;8e3b   ; guarda DE mientras llama a pinta_una_figura
	push hl			;8e3c   ; guarda HL mientras llama a pinta_una_figura
	ld b,063h		;8e3d
	ld c,000h		;8e3f
	ld a,h			;8e41
	sub 001h		;8e42   ; A - 1
	jr z,sombra_en_el_exterior_1		;8e44   ; si: adelante, a 0x8E4C
	ld e,0f0h		;8e46
	jr nc,sombra_en_el_exterior_1		;8e48   ; no: adelante, a 0x8E4C
	ld e,000h		;8e4a
sombra_en_el_exterior_1:
	ld a,d			;8e4c
	cp 0b8h		;8e4d   ; 0xB8?
	jr c,sombra_en_el_exterior_2		;8e4f   ; si: adelante, a 0x8E53: el dibujo B en DE
	ld d,0b8h		;8e51
sombra_en_el_exterior_2:
	ld a,004h		;8e53
	call pinta_una_figura		;8e55   ; el dibujo B en DE
	ld b,d			;8e58
	ld c,e			;8e59
	pop hl			;8e5a   ; HL otra vez, como en 0x8E3C
	pop de			;8e5b   ; DE otra vez, como en 0x8E3B
	ret			;8e5c   ; fin de sombra_en_el_exterior

; ----------------------------------------------------------------------
; DATOS reventon_del_disparo: Dibujos, hasta un 255
;   0x8e5d..0x8e6c  (15 bytes)
DATA_reventon_del_disparo:
	defb 066h,067h,068h,069h,067h,066h,0ffh,068h,067h,068h,069h,068h,067h,066h,0ffh	; 8e5d  fghigf.hghihgf.

; ----------------------------------------------------------------------
; DATOS de_donde_sale_el_disparo: Segun la postura
;   0x8e6c..0x8e94  (40 bytes)
DATA_de_donde_sale_el_disparo:
	defb 00eh,010h,0ffh,0ffh,0ffh,0ffh,00fh,011h,012h,010h,00ch,00ah,00eh,009h,011h,006h	; 8e6c  ................
	defb 00eh,009h,00eh,008h,00fh,006h,0ffh,0ffh,011h,009h,012h,00eh,027h,00ch,026h,00ah	; 8e7c  ............'.&.
	defb 027h,00ch,028h,00fh,0c9h,00fh,0c9h,000h	; 8e8c  '.(.....

; ----------------------------------------------------------------------
; DATOS casillas_del_panel: Las letras y los numeros pequenios
;   0x8e94..0x8fd4  (320 bytes)
DATA_casillas_del_panel:
	defb 000h,03ch,066h,066h,066h,03ch,000h,000h,000h,018h,078h,018h,018h,07eh,000h,000h	; 8e94  .<fff<....x..~..
	defb 000h,03ch,06eh,01ch,038h,07eh,000h,000h,000h,03ch,066h,00ch,066h,03ch,000h,000h	; 8ea4  .<n.8~...<f.f<..
	defb 000h,00ch,018h,034h,07eh,004h,000h,000h,000h,03eh,030h,07ch,006h,07ch,000h,000h	; 8eb4  ...4~....>0|.|..
	defb 000h,03ch,060h,07ch,066h,03ch,000h,000h,000h,07eh,06ch,018h,018h,030h,000h,000h	; 8ec4  .<`|f<...~l..0..
	defb 000h,03ch,066h,03ch,066h,03ch,000h,000h,000h,03ch,066h,03eh,006h,03ch,000h,000h	; 8ed4  .<f<f<...<f>.<..
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,018h,02ch,05eh,06eh,05ch,02ch,018h	; 8ee4  ..........,^n\,.
	defb 000h,0cbh,0c9h,0e9h,0d9h,0cbh,000h,000h,000h,0ech,08ch,08ch,087h,0e2h,000h,000h	; 8ef4  ................
	defb 000h,0beh,0b0h,0bch,030h,03eh,000h,000h,000h,0c7h,0c6h,0c7h,0c6h,0f7h,000h,000h	; 8f04  ....0>..........
	defb 000h,0cfh,018h,08eh,003h,0deh,000h,000h,000h,0d7h,0d3h,0d3h,073h,027h,000h,000h	; 8f14  ............s'..
	defb 000h,0bch,019h,019h,019h,099h,000h,000h,000h,0cch,0ach,0ech,0ach,0afh,000h,000h	; 8f24  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,067h,0d3h,0f3h,0d3h,0d3h,000h,000h	; 8f34  .........g......
	defb 000h,098h,035h,03dh,035h,034h,000h,000h,000h,0e6h,096h,096h,0a6h,0d3h,000h,000h	; 8f44  ..5=54..........
	defb 000h,0bch,0b0h,0b8h,0b0h,03ch,000h,000h,069h,06bh,06bh,06bh,033h,000h,000h,000h	; 8f54  .....<..ikkk3...
	defb 09eh,04ch,0cch,04ch,05eh,000h,000h,000h,0d3h,0d6h,0d7h,0b6h,0b6h,000h,000h,000h	; 8f64  .L.L^...........
	defb 018h,0a0h,098h,084h,0b8h,000h,000h,000h,00fh,017h,03bh,07ch,0bbh,0d7h,0efh,0eeh	; 8f74  ..........;|....
	defb 0ffh,0ffh,0ffh,000h,0ffh,0ffh,000h,000h,0f0h,0e8h,0dch,03eh,0ddh,0ebh,0f7h,077h	; 8f84  ...........>...w
	defb 0ech,0ech,0ech,0ech,0ech,0ech,0ech,0ech,037h,037h,037h,037h,037h,037h,037h,037h	; 8f94  ........77777777
	defb 0eeh,0efh,0d7h,0bbh,07ch,03bh,017h,00fh,077h,0f7h,0ebh,0ddh,03eh,0dch,0e8h,0f0h	; 8fa4  ....|;..w...>...
	defb 000h,000h,0ffh,0ffh,000h,0ffh,0ffh,0ffh,0c0h,080h,000h,000h,000h,000h,000h,000h	; 8fb4  ................
	defb 00fh,003h,001h,000h,000h,000h,000h,000h,000h,066h,06ch,018h,036h,066h,000h,000h	; 8fc4  .........fl.6f..

; ======================================================================
; CODIGO 0x8fd4..0x90c7  (243 bytes)
; ======================================================================


panel_de_niveles:		; Sale con RETURN
	call abre_el_panel		;8fd4   ; vital, ataque y vainas
	jp mira_la_pausa		;8fd7   ; para todo hasta otra tecla
abre_el_panel:		; Vital, ataque y vainas
	ld hl,0d7b3h		;8fda   ; si el panel esta abierto
	ld a,(hl)			;8fdd   ; lee si el panel esta abierto
	and a			;8fde   ; mira si A es cero
	jr nz,panel_abierto		;8fdf   ; no: vuelve a escribir los numeros
	ld a,(0d691h)		;8fe1   ; el nivel vital, byte alto
	dec a			;8fe4   ; el nivel vital, byte alto - 1
	jr nz,abre_el_panel_1		;8fe5   ; no: adelante, a 0x8FEC: si se acaba de pulsar
	call cabe_el_panel		;8fe7   ; no se abre con el ascensor en marcha
	jr nc,abre_el_panel_2		;8fea   ; no: adelante, a 0x8FFA: efecto A
abre_el_panel_1:
	call mira_return		;8fec   ; si se acaba de pulsar
	jr c,abre_el_panel_2		;8fef   ; si: adelante, a 0x8FFA: efecto A
	ld a,(0d699h)		;8ff1   ; si hay que abrir el panel
	dec a			;8ff4   ; si hay que abrir el panel - 1
	ret nz			;8ff5   ; sale de abre_el_panel si no es cero: si hay que abrir el panel
	call cabe_el_panel		;8ff6   ; no se abre con el ascensor en marcha
	ret c			;8ff9   ; sale de abre_el_panel si cabe_el_panel vuelve con C
abre_el_panel_2:
	ld a,018h		;8ffa
	call suena		;8ffc   ; efecto A
	ld a,001h		;8fff   ; 1, para si el panel esta abierto
	ld (0d7b3h),a		;9001   ; guarda si el panel esta abierto
	ld (0d699h),a		;9004   ; guarda si hay que abrir el panel
	nop			;9007
	nop			;9008
	nop			;9009
	call escribe_los_niveles		;900a   ; los dos numeros
	ld a,(0d696h)		;900d   ; las vainas puestas
	ld hl,09187h		;9010
	ld de,09195h		;9013
	inc a			;9016   ; las vainas puestas + 1
	ld c,a			;9017   ; las vainas puestas, a C
	ld a,00ah		;9018   ; 0x0A, para guardarloa donde apunta HL
	ld b,005h		;901a   ; 5 vueltas
una_vaina_del_panel:		; Llena o vacia
	dec c			;901c
	jr nz,una_vaina_del_panel_1		;901d   ; no: adelante, a 0x9020
	inc a			;901f
una_vaina_del_panel_1:
	ld (hl),a			;9020   ; lo guarda donde apunta HL
	dec hl			;9021   ; HL, al byte de antes
	dec c			;9022
	jr nz,una_vaina_del_panel_2		;9023   ; no: adelante, a 0x9026: siete, con sus colores
	inc a			;9025
una_vaina_del_panel_2:
	ld (de),a			;9026   ; lo guarda donde apunta DE
	dec de			;9027   ; DE, al byte de antes
	djnz una_vaina_del_panel		;9028   ; repite desde 0x901C, 5 vueltas
	ld hl,09146h		;902a   ; siete, con sus colores
	ld d,010h		;902d
	ld b,007h		;902f   ; 7 vueltas
una_linea_del_panel:		; Siete
	push bc			;9031   ; guarda BC mientras llama a linea_del_panel
	ld e,014h		;9032
	ld b,00bh		;9034
	call linea_del_panel		;9036   ; B casillas con sus colores
	inc d			;9039
	pop bc			;903a   ; BC otra vez: no se abre con el ascensor en marcha
	djnz una_linea_del_panel		;903b   ; repite desde 0x9031, 7 vueltas: B casillas con sus colores
	call cabe_el_panel		;903d   ; no se abre con el ascensor en marcha
	ret nc			;9040   ; sale de una_linea_del_panel si cabe_el_panel vuelve con NC
	call repinta_y_espera		;9041   ; sin interrupciones hasta que se toque algo
cierra_el_panel:		; Y repinta
	xor a			;9044   ; A a cero, para si hay que abrir el panel
	ld (0d699h),a		;9045   ; guarda si hay que abrir el panel
cierra_el_panel_1:
	xor a			;9048   ; A a cero, para si el panel esta abierto
	ld (0d7b3h),a		;9049   ; guarda si el panel esta abierto
	call manda_los_colores_ya		;904c   ; tras una interrupcion
	ld a,002h		;904f   ; 2, para que hay que ensenar en la pantalla
	ld (0d650h),a		;9051   ; guarda que hay que ensenar en la pantalla
	halt			;9054
	ret			;9055   ; fin de cierra_el_panel
panel_abierto:		; Vuelve a escribir los numeros
	call mira_return		;9056   ; si se acaba de pulsar
	jr c,cierra_el_panel		;9059   ; si: Y repinta
	call cabe_el_panel		;905b   ; no se abre con el ascensor en marcha
	jr c,cierra_el_panel_1		;905e   ; si: atras, a 0x9048: si el panel esta abierto
	call escribe_los_niveles		;9060   ; los dos numeros
	ld hl,09167h		;9063
	ld de,01219h		;9066
	ld b,004h		;9069
	call linea_del_panel		;906b   ; B casillas con sus colores
	ld hl,09176h		;906e
	ld de,0131ah		;9071
	ld b,003h		;9074
	call linea_del_panel		;9076   ; B casillas con sus colores
	ret			;9079   ; fin de panel_abierto
escribe_los_niveles:		; Los dos numeros
	ld hl,(0d690h)		;907a   ; el nivel vital
	ld de,09168h		;907d
	call a_cifras		;9080   ; de HL a cifras de DE
	ld hl,(0d697h)		;9083   ; el nivel de ataque
	ld de,09177h		;9086
	call a_cifras		;9089   ; de HL a cifras de DE
	ld hl,0917ah		;908c
	ld (hl),027h		;908f
	ret			;9091   ; fin de escribe_los_niveles
a_cifras:		; De HL a cifras de DE
	push de			;9092   ; guarda DE: hace falta para otra cosa (1000, 100 y 10)
	exx			;9093   ; cambia al otro juego de registros: 1000, 100 y 10
	pop de			;9094   ; DE otra vez: 1000, 100 y 10
	exx			;9095   ; vuelve a los de antes: 1000, 100 y 10
	ld ix,090c7h		;9096   ; 1000, 100 y 10
	ld de,00000h		;909a
a_cifras_1:
	xor a			;909d   ; A a cero, y sin acarreo
	ld c,(ix+000h)		;909e   ; el divisor
	ld b,(ix+001h)		;90a1   ; el divisor, byte alto
	inc ix		;90a4   ; IX al byte siguiente
	inc ix		;90a6   ; IX al byte siguiente
a_cifras_2:
	inc a			;90a8
	sbc hl,bc		;90a9   ; HL - BC
	jr nc,a_cifras_2		;90ab   ; no: atras, a 0x90A8: la siguiente
	dec a			;90ad
	call pon_una_cifra		;90ae   ; la siguiente
	add hl,bc			;90b1   ; HL + BC
	ld a,b			;90b2   ; BC es cero? (la siguiente)
	or c			;90b3   ; cero si los dos bytes de BC lo son
	cp 00ah		;90b4   ; 0x0A?
	jr nz,a_cifras_1		;90b6   ; no: atras, a 0x909D: el divisor
	ld a,l			;90b8
	call pon_una_cifra		;90b9   ; la siguiente
	ret			;90bc   ; fin de a_cifras
pon_una_cifra:		; La siguiente
	push hl			;90bd   ; guarda HL: hace falta para otra cosa
	exx			;90be   ; cambia al otro juego de registros
	push de			;90bf   ; guarda DE, que saldra en HL
	exx			;90c0   ; vuelve a los de antes
	pop hl			;90c1   ; HL, con lo que habia en DE
	add hl,de			;90c2   ; HL + DE
	ld (hl),a			;90c3   ; lo guarda donde apunta HL
	pop hl			;90c4   ; HL otra vez, como en 0x90BD
	inc e			;90c5
	ret			;90c6   ; fin de pon_una_cifra

; ----------------------------------------------------------------------
; DATOS divisores: 1000, 100 y 10
;   0x90c7..0x90d1  (10 bytes)
DATA_divisores:
	defb 0e8h,003h,064h,000h,00ah,000h,021h,0f9h,090h,011h	; 90c7  ..d...!...

; ----------------------------------------------------------------------
; DATOS piezas_del_panel: Dibujos
;   0x90d1..0x9146  (117 bytes)
DATA_piezas_del_panel:
	defb 014h,05ah,03eh,007h,001h,00bh,000h,0edh,0b0h,0ebh,001h,015h,000h,009h,0ebh,03dh	; 90d1  .Z>............=
	defb 020h,0f2h,0c9h,021h,014h,05ah,011h,0f9h,090h,03eh,007h,001h,00bh,000h,0edh,0b0h	; 90e1   ..!.Z...>......
	defb 001h,015h,000h,009h,03dh,020h,0f4h,0c9h,000h,000h,000h,000h,000h,000h,000h,000h	; 90f1  ....= ..........
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 9101  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 9111  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 9121  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 9131  ................
	defb 000h,000h,000h,000h,085h	; 9141

; ----------------------------------------------------------------------
; DATOS lineas_del_panel: Siete, con sus colores
;   0x9146..0x91a3  (93 bytes)
DATA_lineas_del_panel:
	defb 085h,01dh,01eh,01eh,01eh,01eh,01eh,01eh,01eh,01eh,01eh,01fh,020h,0d0h,025h,0d7h	; 9146  ............ .%.
	defb 00ah,00ch,00dh,00eh,00fh,010h,00ah,0d0h,026h,085h,021h,020h,0ceh,011h,012h,013h	; 9156  ........&.! ....
	defb 014h,0ceh,000h,000h,000h,000h,000h,085h,021h,020h,0cch,015h,016h,017h,018h,00ah	; 9166  ........! ......
	defb 0cch,000h,000h,000h,027h,085h,021h,020h,0cfh,00ah,00ah,00ah,00ah,00bh,00bh,00bh	; 9176  ....'.! ........
	defb 00bh,00bh,085h,021h,020h,0cdh,019h,01ah,01bh,01ch,0cfh,00bh,00bh,00bh,00bh,00bh	; 9186  ...! ...........
	defb 085h,021h,022h,024h,024h,024h,024h,024h,024h,024h,024h,024h,023h	; 9196  .!"$$$$$$$$$#

; ======================================================================
; CODIGO 0x91a3..0x91ed  (74 bytes)
; ======================================================================


mira_la_pausa:		; Para todo hasta otra tecla
	ld a,07fh		;91a3
	nop			;91a5
	nop			;91a6
	nop			;91a7
	xor a			;91a8   ; A a cero, y sin acarreo
	ld b,a			;91a9
	ld a,056h		;91aa
	call mira_una_tecla		;91ac   ; Z si esta pulsada
	nop			;91af
	or b			;91b0
	ret nz			;91b1   ; sale de mira_la_pausa si no es cero
repinta_y_espera:		; Sin interrupciones hasta que se toque algo
	ld e,l			;91b2
	ld d,h			;91b3
	ld bc,00000h		;91b4   ; 0 bytes
	di			;91b7   ; sin interrupciones mientras: el mando
	ldir		;91b8   ; copia BC bytes de HL a DE
	ld hl,0d677h		;91ba   ; el mando
	xor a			;91bd   ; A a cero, y sin acarreo
	ld (hl),a			;91be   ; lo guarda en el mando
repinta_y_espera_1:
	call lee_el_mando		;91bf   ; teclado o palanca
	or (hl)			;91c2
	jr z,repinta_y_espera_1		;91c3   ; si: atras, a 0x91BF: teclado o palanca
	ld (hl),000h		;91c5
	ei			;91c7   ; vuelven las interrupciones, y con ellas la musica
	ret			;91c8   ; fin de repinta_y_espera
mira_return:		; Si se acaba de pulsar
	ld a,077h		;91c9
	call mira_una_tecla		;91cb   ; Z si esta pulsada
	nop			;91ce
	ld a,001h		;91cf
	ld hl,0d65dh		;91d1   ; si return seguia pulsado
	jr nz,mira_return_1		;91d4   ; no: adelante, a 0x91DC
	ld a,(hl)			;91d6   ; lee si return seguia pulsado
	and a			;91d7   ; mira si A es cero
	jr z,mira_return_1		;91d8   ; si: adelante, a 0x91DC
	xor a			;91da   ; A a cero, y sin acarreo
	scf			;91db   ; acarreo: mira_return dice que no
mira_return_1:
	ld (hl),a			;91dc   ; lo guarda en si return seguia pulsado
	ret			;91dd   ; fin de mira_return
cabe_el_panel:		; No se abre con el ascensor en marcha
	ld a,(0d73ch)		;91de   ; que clase de sala es
	cp 002h		;91e1   ; que clase de sala es: 2?
	jr z,cabe_el_panel_1		;91e3   ; si: adelante, a 0x91EB
	ld a,(0d682h)		;91e5   ; si va en el ascensor
	and 003h		;91e8   ; si va en el ascensor: solo los bits de 3
	ret z			;91ea   ; sale de cabe_el_panel si es cero: si va en el ascensor
cabe_el_panel_1:
	scf			;91eb   ; acarreo: cabe_el_panel dice que no
	ret			;91ec   ; sale con acarreo de cabe_el_panel

; ----------------------------------------------------------------------
; DATOS relleno_91ED: Relleno entre rutinas
;   0x91ed..0x91f0  (3 bytes)
DATA_relleno_91ED:
	defb 000h,000h,000h	; 91ed

; ======================================================================
; CODIGO 0x91f0..0x9249  (89 bytes)
; ======================================================================


linea_del_panel:		; B casillas con sus colores
	push de			;91f0   ; guarda DE: se saca mas adelante, en otra parte
	push bc			;91f1   ; guarda BC: se saca mas adelante, en otra parte
	push hl			;91f2   ; HL pasa a IX
	pop ix		;91f3   ; y ya esta en IX
	push bc			;91f5   ; guarda BC mientras llama a punto_de_la_pantalla
	ld a,d			;91f6
	add a,a			;91f7   ; la linea del panel, de casillas a puntos
	add a,a			;91f8   ; van cuatro puntos por casilla
	add a,a			;91f9   ; y ocho
	ld b,a			;91fa
	ld a,e			;91fb
	add a,a			;91fc   ; la columna, de casillas a puntos
	add a,a			;91fd   ; van cuatro puntos por casilla
	add a,a			;91fe   ; y ocho
	ld c,a			;91ff
	call punto_de_la_pantalla		;9200   ; HL, donde esta el punto B, C
	ld a,h			;9203
	nop			;9204
	nop			;9205
	ld h,a			;9206
	pop bc			;9207   ; BC otra vez: la casilla del panel
linea_del_panel_1:
	ld a,(ix+000h)		;9208   ; la casilla del panel
	bit 7,a		;920b   ; bit 7 de la casilla del panel?
	jr z,casilla_del_panel		;920d   ; no: ocho lineas y su color
	and 07fh		;920f   ; la casilla del panel: solo los bits de 0x7F
	ld (09249h),a		;9211   ; guarda un color suelto
	inc ix		;9214   ; IX al byte siguiente
	jr linea_del_panel_1		;9216   ; atras, a 0x9208: la casilla del panel
casilla_del_panel:		; Ocho lineas y su color
	push bc			;9218   ; guarda BC mientras llama a copia_a_la_vram y color_de_una_casilla
	push hl			;9219   ; guarda HL mientras llama a copia_a_la_vram y color_de_una_casilla
	ex de,hl			;921a   ; HL pasa a DE, y al reves
	ld l,a			;921b   ; la casilla del panel, a L
	ld h,000h		;921c   ; H a cero, para multiplicar solo L
	add hl,hl			;921e   ; HL x 2, y quedan 2
	add hl,hl			;921f   ; HL x 2, y quedan 1
	add hl,hl			;9220   ; HL x 2, y ya esta
	ld bc,08e94h		;9221
	add hl,bc			;9224   ; HL + las letras y los numeros pequenios
	ex de,hl			;9225   ; HL pasa a DE, y al reves
	ld bc,00008h		;9226
	push hl			;9229   ; guarda HL mientras llama a copia_a_la_vram
	ex de,hl			;922a   ; HL pasa a DE, y al reves
	di			;922b   ; sin interrupciones mientras: BC bytes de HL a DE
	call copia_a_la_vram		;922c   ; BC bytes de HL a DE
	nop			;922f
	pop hl			;9230   ; HL otra vez: uno solo
	ld a,h			;9231
	add a,020h		;9232   ; A + 0x20
	ld h,a			;9234
	call color_de_una_casilla		;9235   ; uno solo
	nop			;9238
	pop hl			;9239   ; HL otra vez, como en 0x9219
	ld a,l			;923a
	add a,008h		;923b   ; A + 8
	ld l,a			;923d
	inc ix		;923e   ; IX al byte siguiente
	pop bc			;9240   ; BC otra vez, como en 0x9218
	djnz linea_del_panel_1		;9241   ; repite desde 0x9208, B vueltas: la casilla del panel
	push ix		;9243   ; IX pasa a HL
	pop hl			;9245   ; y ya esta en HL
	pop bc			;9246   ; saca BC, que se guardo antes de llegar aqui
	pop de			;9247   ; saca DE, que se guardo antes de llegar aqui
	ret			;9248   ; fin de casilla_del_panel

; ----------------------------------------------------------------------
; DATOS relleno_9249: Relleno entre rutinas
;   0x9249..0x924a  (1 bytes)
DATA_relleno_9249:
	defb 000h	; 9249

; ======================================================================
; CODIGO 0x924a..0x9401  (439 bytes)
; ======================================================================


choca_con_los_de_la_sala:		; Los personajes
	exx			;924a   ; cambia al otro juego de registros
	ld e,083h		;924b
	ld c,080h		;924d
	jr mira_un_choque		;924f   ; segun donde este el monstruo
choca_con_el_monstruo:		; Los que le hacen danio o se come
	exx			;9251   ; cambia al otro juego de registros: si acaba de dejar una vaina
	ld e,009h		;9252
	ld c,000h		;9254
mira_un_choque:		; Segun donde este el monstruo
	ld a,(0d71ah)		;9256   ; si acaba de dejar una vaina
	and a			;9259   ; es cero? (si acaba de dejar una vaina)
	jr z,mira_un_choque_1		;925a   ; si: adelante, a 0x925E: lo que le pasa al monstruo
	exx			;925c   ; cambia al otro juego de registros
	ret			;925d   ; fin de mira_un_choque
mira_un_choque_1:
	push hl			;925e   ; guarda HL mientras llama a compara_con_la_rejilla
	ld d,000h		;925f
	exx			;9261   ; vuelve a los de antes: lo que le pasa al monstruo
	ld a,(0d681h)		;9262   ; lo que le pasa al monstruo
	and a			;9265   ; es cero? (lo que le pasa al monstruo)
	jr nz,mira_un_choque_4		;9266   ; no: adelante, a 0x92AC
	ld a,(0d695h)		;9268   ; si ha chocado en el aire
	and a			;926b   ; es cero? (si ha chocado en el aire)
	jr z,mira_un_choque_2		;926c   ; si: adelante, a 0x9281: la Y del monstruo
	ld a,(0d678h)		;926e   ; hacia donde mira y si esta en el aire
	bit 1,a		;9271   ; bit 1 de hacia donde mira y si esta en el aire?
	jr nz,mira_un_choque_4		;9273   ; si: adelante, a 0x92AC
	ld a,001h		;9275   ; 1, para lo que le pasa al monstruo
	ld (0d681h),a		;9277   ; guarda lo que le pasa al monstruo
	ld a,028h		;927a   ; 0x28, para la espera tras un suceso
	ld (0d694h),a		;927c   ; guarda la espera tras un suceso
	jr mira_un_choque_4		;927f   ; adelante, a 0x92AC
mira_un_choque_2:
	ld a,(0d67ah)		;9281   ; la Y del monstruo
	ld d,a			;9284   ; la Y del monstruo, a D
	ld a,(0d67fh)		;9285   ; la postura
	cp 003h		;9288   ; la postura: 3?
	jr nc,mira_un_choque_3		;928a   ; no: adelante, a 0x92A5: punto a punto, contra lo pintado en la copia
	exx			;928c   ; cambia al otro juego de registros: la cabeza
	set 6,c		;928d   ; pone el bit 6 de C
	exx			;928f   ; vuelve a los de antes: la cabeza
	ld b,003h		;9290
	ld a,(0d680h)		;9292   ; la cabeza
	call compara_con_la_rejilla		;9295   ; punto a punto, contra lo pintado en la copia
	exx			;9298   ; cambia al otro juego de registros
	ld a,c			;9299
	and 080h		;929a   ; A: solo los bits de 0x80
	ld c,a			;929c
	exx			;929d   ; vuelve a los de antes: la postura
	ld a,d			;929e
	add a,007h		;929f   ; A + 7
	ld d,a			;92a1
	ld a,(0d67fh)		;92a2   ; la postura
mira_un_choque_3:
	cp 015h		;92a5   ; la postura: 0x15?
	ld b,008h		;92a7
	call c,compara_con_la_rejilla		;92a9   ; punto a punto, contra lo pintado en la copia
mira_un_choque_4:
	exx			;92ac   ; cambia al otro juego de registros
	pop hl			;92ad   ; HL otra vez, como en 0x925E
	exx			;92ae   ; vuelve a los de antes
	ret			;92af   ; fin de mira_un_choque
compara_con_la_rejilla:		; Punto a punto, contra lo pintado en la copia
	push bc			;92b0   ; guarda BC: hace falta para otra cosa (DE, corregido)
	push de			;92b1   ; guarda DE, que saldra en A y banderas
	ld b,a			;92b2
	call 071ach		;92b3   ; DE, corregido
	pop af			;92b6   ; A y banderas, con lo que habia en DE
	ld d,a			;92b7
	ld a,h			;92b8
	exx			;92b9   ; cambia al otro juego de registros
	ld b,a			;92ba
	exx			;92bb   ; vuelve a los de antes
	ld l,b			;92bc
	pop bc			;92bd   ; BC otra vez, como en 0x92B0
	push de			;92be   ; guarda DE mientras llama a punto_de_la_pantalla y ha_tocado_algo
	push bc			;92bf   ; guarda BC: hace falta para otra cosa
	ld h,000h		;92c0   ; H a cero, para multiplicar solo L
	add hl,hl			;92c2   ; HL x 2, y quedan 1
	add hl,hl			;92c3   ; HL x 2, y ya esta
	push hl			;92c4   ; guarda HL: hace falta para otra cosa
	ld bc,0daa8h		;92c5
	add hl,bc			;92c8   ; HL + donde esta cada uno, lo ancho y lo alto
	inc hl			;92c9   ; HL al byte siguiente, para la proxima
	inc hl			;92ca   ; HL al byte siguiente, que es el que toca
	ld a,(hl)			;92cb   ; lee el byte que toca
	bit 7,a		;92cc   ; bit 7 de donde esta cada uno, lo ancho y lo alto?
	jr z,compara_con_la_rejilla_1		;92ce   ; no: adelante, a 0x92F3
	and 03fh		;92d0   ; donde esta cada uno, lo ancho y lo alto: solo los bits de 0x3F
	ld l,a			;92d2   ; donde esta cada uno, lo ancho y lo alto, a L
	exx			;92d3   ; cambia al otro juego de registros
	ld a,b			;92d4   ; donde esta cada uno, lo ancho y lo alto, byte alto, a A
	exx			;92d5   ; vuelve a los de antes
	ld h,000h		;92d6   ; H a cero, para multiplicar solo L
	add hl,hl			;92d8   ; HL x 2, y quedan 2
	add hl,hl			;92d9   ; HL x 2, y quedan 1
	add hl,hl			;92da   ; HL x 2, y ya esta
	ld c,e			;92db
	ld b,a			;92dc   ; donde esta cada uno, lo ancho y lo alto, byte alto, a B
	add hl,bc			;92dd   ; HL + BC
	ld a,h			;92de
	exx			;92df   ; cambia al otro juego de registros
	ld b,a			;92e0
	exx			;92e1   ; vuelve a los de antes
	ld e,l			;92e2
	ld hl,042edh		;92e3
	ld (l9307h),hl		;92e6   ; lo escribe dentro de la instruccion de 0x9307
	ld a,0c4h		;92e9   ; 0xC4, para lo escribe dentro de la instruccion de 0x932D
	ld (l932dh),a		;92eb   ; lo escribe dentro de la instruccion de 0x932D
	ld a,0cch		;92ee   ; 0xCC, para lo escribe dentro de la instruccion de 0x9336
	ld (l9336h),a		;92f0   ; lo escribe dentro de la instruccion de 0x9336
compara_con_la_rejilla_1:
	pop hl			;92f3   ; HL otra vez, como en 0x92C4
	add hl,hl			;92f4   ; HL x 2, y quedan 1
	add hl,hl			;92f5   ; HL x 2, y ya esta
	ld bc,09401h		;92f6
	add hl,bc			;92f9   ; HL + que zona de cada postura choca
	pop bc			;92fa   ; BC otra vez, como en 0x92BF
una_linea_del_choque:		; Dos puntos laterales
	push bc			;92fb   ; guarda BC mientras llama a punto_de_la_pantalla y ha_tocado_algo
	push hl			;92fc   ; guarda HL: hace falta para otra cosa
	ld c,(hl)			;92fd
	exx			;92fe   ; cambia al otro juego de registros
	ld a,b			;92ff
	exx			;9300   ; vuelve a los de antes: 0 vueltas
	ld h,a			;9301
	ld l,e			;9302
	ld b,000h		;9303   ; 0 vueltas
	dec hl			;9305   ; HL, al byte de antes
	scf			;9306   ; acarreo: una_linea_del_choque dice que no
L_9307:
	adc hl,bc		;9307   ; suma o resta el ancho: mira_un_choque cambia esta instruccion segun hacia donde mire
	ld c,l			;9309
	dec h			;930a
	pop hl			;930b   ; HL otra vez, como en 0x92FC
	inc hl			;930c   ; HL al byte siguiente, que es el que toca
	ld a,(hl)			;930d   ; lee el byte que toca
	inc hl			;930e   ; HL al byte siguiente, para la proxima
	jr nz,una_linea_del_choque_3		;930f   ; no: adelante, a 0x933A
	add a,d			;9311
	ld b,a			;9312
	cp 0c0h		;9313   ; 0xC0?
	jr nc,una_linea_del_choque_3		;9315   ; no: adelante, a 0x933A
	ld a,c			;9317
	add a,002h		;9318   ; A + 2
	jr c,una_linea_del_choque_3		;931a   ; si: adelante, a 0x933A
	push hl			;931c   ; guarda HL mientras llama a punto_de_la_pantalla y ha_tocado_algo
	call punto_de_la_pantalla		;931d   ; HL, donde esta el punto B, C
	ld a,c			;9320
	and 007h		;9321   ; A: solo los bits de 7
	ld b,a			;9323
	ld a,080h		;9324
	jr z,una_linea_del_choque_2		;9326   ; si: adelante, a 0x932B: resta fuerza y decide que le pasa
una_linea_del_choque_1:
	rrca			;9328   ; A: gira a la derecha
	djnz una_linea_del_choque_1		;9329   ; repite desde 0x9328, B vueltas: resta fuerza y decide que le pasa
una_linea_del_choque_2:
	ld b,a			;932b
	and (hl)			;932c
L_932D:
	call z,ha_tocado_algo		;932d   ; resta fuerza y decide que le pasa
	ld a,b			;9330
	rrca			;9331   ; A: gira a la derecha
	call byte_del_lado		;9332   ; ocho mas alla
	and (hl)			;9335
L_9336:
	call nz,ha_tocado_algo		;9336   ; resta fuerza y decide que le pasa
	pop hl			;9339   ; HL otra vez, como en 0x931C
una_linea_del_choque_3:
	pop bc			;933a   ; BC otra vez, como en 0x92FB
	ld a,b			;933b
	cp 004h		;933c   ; 4?
	jr nz,una_linea_del_choque_4		;933e   ; no: adelante, a 0x9343
	exx			;9340   ; cambia al otro juego de registros
	inc c			;9341
	exx			;9342   ; vuelve a los de antes
una_linea_del_choque_4:
	djnz una_linea_del_choque		;9343   ; repite desde 0x92FB, B vueltas
	ld hl,04aedh		;9345
	ld (l9307h),hl		;9348   ; lo escribe dentro de la instruccion de 0x9307
	ld a,0cch		;934b   ; 0xCC, para lo escribe dentro de la instruccion de 0x932D
	ld (l932dh),a		;934d   ; lo escribe dentro de la instruccion de 0x932D
	ld a,0c4h		;9350   ; 0xC4, para lo escribe dentro de la instruccion de 0x9336
	ld (l9336h),a		;9352   ; lo escribe dentro de la instruccion de 0x9336
	pop de			;9355   ; DE otra vez, como en 0x92BE
	ret			;9356   ; fin de una_linea_del_choque
ha_tocado_algo:		; Resta fuerza y decide que le pasa
	push hl			;9357   ; guarda HL: se saca mas adelante, en otra parte
	push de			;9358   ; guarda DE: se saca mas adelante, en otra parte
	push bc			;9359   ; guarda BC: se saca mas adelante, en otra parte
	ld a,r		;935a   ; un numero al azar: el registro R
	ld a,01dh		;935c
	call suena		;935e   ; efecto A
	exx			;9361   ; cambia al otro juego de registros: el nivel vital
	ld hl,(0d690h)		;9362   ; el nivel vital
	and a			;9365   ; quita el acarreo antes de restar
	sbc hl,de		;9366   ; el nivel vital - DE
	push hl			;9368   ; guarda HL: hace falta para otra cosa (hacia donde mira y si esta en el aire)
	exx			;9369   ; vuelve a los de antes: hacia donde mira y si esta en el aire
	pop hl			;936a   ; HL otra vez: hacia donde mira y si esta en el aire
	jp nc,guarda_el_nivel_vital		;936b   ; no: nunca menos de cero
	ld a,(0d678h)		;936e   ; hacia donde mira y si esta en el aire
	bit 1,a		;9371   ; bit 1 de hacia donde mira y si esta en el aire?
	jr z,que_le_pasa		;9373   ; no: cae, muere o se lo traga, segun la sala
	ld hl,0d695h		;9375   ; si ha chocado en el aire
	ld (hl),001h		;9378   ; 1, en si ha chocado en el aire
	ld hl,00000h		;937a
	jr guarda_el_nivel_vital		;937d   ; nunca menos de cero
que_le_pasa:		; Cae, muere o se lo traga, segun la sala
	exx			;937f   ; cambia al otro juego de registros: que clase de sala es
	ld a,c			;9380
	and 0c0h		;9381   ; A: solo los bits de 0xC0
	exx			;9383   ; vuelve a los de antes: que clase de sala es
	ld a,(0d73ch)		;9384   ; que clase de sala es
	jr nz,que_le_pasa_1		;9387   ; no: adelante, a 0x9390: la Y del monstruo
	dec a			;9389   ; que clase de sala es - 1
	jr z,que_le_pasa_2		;938a   ; si: adelante, a 0x9394: la Y del monstruo
	ld a,001h		;938c
	jr deja_lo_que_pasa		;938e   ; en la marca de sucesos
que_le_pasa_1:
	cp 001h		;9390   ; que clase de sala es: 1?
	jr nz,que_le_pasa_3		;9392   ; no: adelante, a 0x93A2
que_le_pasa_2:
	ld a,(0d67ah)		;9394   ; la Y del monstruo
	cp 050h		;9397   ; la Y del monstruo: 0x50?
	ld hl,00001h		;9399
	jr nz,guarda_el_nivel_vital		;939c   ; no: nunca menos de cero
	ld a,004h		;939e
	jr deja_lo_que_pasa		;93a0   ; en la marca de sucesos
que_le_pasa_3:
	jr c,que_le_pasa_4		;93a2   ; si: adelante, a 0x93AB
	ld hl,00000h		;93a4
	ld a,001h		;93a7
	jr deja_lo_que_pasa		;93a9   ; en la marca de sucesos
que_le_pasa_4:
	ld hl,00000h		;93ab
	exx			;93ae   ; cambia al otro juego de registros
	ld a,c			;93af
	exx			;93b0   ; vuelve a los de antes
	bit 7,a		;93b1   ; bit 7 de A?
	jr z,que_le_pasa_7		;93b3   ; no: adelante, a 0x93D2
	bit 6,a		;93b5   ; bit 6 de A?
	jr z,que_le_pasa_6		;93b7   ; no: adelante, a 0x93CA
	ld a,r		;93b9   ; un numero al azar: el registro R
	and 001h		;93bb   ; un numero al azar: solo los bits de 1
	ld a,00ah		;93bd   ; 0x0A, para lo que salta la cabeza
	jr z,que_le_pasa_5		;93bf   ; si: adelante, a 0x93C3: lo que salta la cabeza
	ld a,008h		;93c1   ; 8, para lo que salta la cabeza
que_le_pasa_5:
	ld (0d68eh),a		;93c3   ; guarda lo que salta la cabeza
	ld a,003h		;93c6
	jr deja_lo_que_pasa		;93c8   ; en la marca de sucesos
que_le_pasa_6:
	and 03fh		;93ca   ; A: solo los bits de 0x3F
	ld a,001h		;93cc
	jr nz,deja_lo_que_pasa		;93ce   ; no: en la marca de sucesos
	jr que_le_pasa_10		;93d0   ; adelante, a 0x93ED: lo que le pasa al monstruo
que_le_pasa_7:
	bit 6,a		;93d2   ; bit 6 de A?
	jr z,que_le_pasa_8		;93d4   ; no: adelante, a 0x93DA
	ld a,005h		;93d6
	jr que_le_pasa_5		;93d8   ; atras, a 0x93C3: lo que salta la cabeza
que_le_pasa_8:
	and 03fh		;93da   ; A: solo los bits de 0x3F
	jr nz,que_le_pasa_9		;93dc   ; no: adelante, a 0x93E4: hacia donde mira y si esta en el aire
	ld a,r		;93de   ; un numero al azar: el registro R
	and 007h		;93e0   ; un numero al azar: solo los bits de 7
	jr z,que_le_pasa_10		;93e2   ; si: adelante, a 0x93ED: lo que le pasa al monstruo
que_le_pasa_9:
	ld a,(0d678h)		;93e4   ; hacia donde mira y si esta en el aire
	bit 1,a		;93e7   ; bit 1 de hacia donde mira y si esta en el aire?
	ld a,001h		;93e9   ; 1, para lo que le pasa al monstruo
	jr z,deja_lo_que_pasa		;93eb   ; si: en la marca de sucesos
que_le_pasa_10:
	ld a,002h		;93ed   ; 2, para lo que le pasa al monstruo
deja_lo_que_pasa:		; En la marca de sucesos
	ld hl,00000h		;93ef
	ld (0d681h),a		;93f2   ; guarda lo que le pasa al monstruo
	ld a,02dh		;93f5   ; 0x2D, para la espera tras un suceso
	ld (0d694h),a		;93f7   ; guarda la espera tras un suceso
guarda_el_nivel_vital:		; Nunca menos de cero
	ld (0d690h),hl		;93fa   ; guarda el nivel vital
	pop bc			;93fd   ; saca BC, que se guardo antes de llegar aqui
	pop de			;93fe   ; saca DE, que se guardo antes de llegar aqui
	pop hl			;93ff   ; saca HL, que se guardo antes de llegar aqui
	ret			;9400   ; fin de guarda_el_nivel_vital

; ----------------------------------------------------------------------
; DATOS contornos: Que zona de cada postura choca
;   0x9401..0x956a  (361 bytes)
DATA_contornos:
	defb 00bh,005h,002h,003h,008h,00ch,004h,009h,009h,010h,007h,015h,008h,018h,008h,01fh	; 9401  ................
	defb 007h,001h,007h,005h,002h,006h,008h,00ah,005h,00eh,00ah,014h,005h,018h,002h,01fh	; 9411  ................
	defb 00bh,001h,003h,001h,009h,006h,00dh,00ch,006h,011h,00ah,014h,004h,01ch,00bh,01fh	; 9421  ................
	defb 010h,007h,013h,00ah,008h,009h,00fh,00eh,008h,011h,005h,019h,00ch,01dh,008h,026h	; 9431  ...............&
	defb 009h,002h,005h,007h,009h,007h,003h,00eh,00bh,00fh,006h,019h,00ch,01eh,003h,025h	; 9441  ...............%
	defb 005h,004h,00bh,003h,003h,00bh,00bh,00fh,008h,016h,004h,01dh,00ch,020h,003h,025h	; 9451  ............. .%
	defb 007h,00bh,011h,00dh,002h,011h,00eh,016h,004h,019h,00bh,01fh,002h,026h,010h,026h	; 9461  .............&.&
	defb 00eh,009h,013h,00ch,008h,00bh,00fh,012h,005h,011h,006h,018h,00eh,01ch,008h,026h	; 9471  ...............&
	defb 010h,002h,008h,004h,013h,005h,010h,00bh,007h,00ch,00dh,012h,00ah,01bh,008h,024h	; 9481  ...............$
	defb 00dh,002h,010h,005h,005h,007h,00ah,00eh,007h,014h,00dh,019h,00dh,024h,014h,022h	; 9491  .............$."
	defb 004h,003h,00ch,001h,00eh,005h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 94a1  ................
	defb 004h,003h,00fh,002h,00fh,006h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 94b1  ................
	defb 006h,003h,00bh,001h,00dh,006h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 94c1  ................
	defb 008h,002h,00dh,005h,004h,004h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 94d1  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 94e1  ................
	defb 009h,002h,012h,005h,005h,007h,00dh,00ch,006h,010h,00bh,016h,003h,019h,00dh,019h	; 94f1  ................
	defb 009h,002h,014h,004h,00dh,006h,005h,007h,00fh,00ch,008h,011h,00dh,017h,007h,019h	; 9501  ................
	defb 026h,004h,01ch,004h,013h,008h,028h,008h,020h,00ch,01ch,012h,016h,00ch,00ch,011h	; 9511  &.....(. .......
	defb 018h,001h,026h,002h,028h,006h,01bh,008h,01fh,012h,011h,007h,015h,00bh,007h,012h	; 9521  ..&.(...........
	defb 026h,004h,019h,004h,013h,008h,028h,008h,020h,00ch,01ch,012h,007h,013h,00fh,011h	; 9531  &.....(. .......
	defb 005h,001h,00ch,002h,014h,006h,019h,002h,01dh,009h,022h,008h,02bh,00bh,02bh,003h	; 9541  ..........".+.+.
	defb 0c9h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 9551  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h	; 9561  .........

; ======================================================================
; CODIGO 0x956a..0x96f0  (390 bytes)
; ======================================================================


mueve_las_estrellas:		; Tres planos, cada uno a su velocidad
	ld a,(0d70fh)		;956a   ; si no se ven las estrellas
	and a			;956d   ; es cero? (si no se ven las estrellas)
	ret nz			;956e   ; sale de mueve_las_estrellas si no es cero: si no se ven las estrellas
	ld hl,0d7b2h		;956f   ; las imagenes que han pasado
	ld a,(hl)			;9572   ; lee las imagenes que han pasado
	ld (hl),000h		;9573   ; 0, en las imagenes que han pasado
	and 01eh		;9575   ; las imagenes que han pasado: solo los bits de 0x1E
	ld (09596h),a		;9577   ; guarda cuanto corre la estrella cercana
	srl a		;957a   ; las imagenes que han pasado: entre 2
	ld (0961ah),a		;957c   ; guarda cuanto corre la estrella media
	srl a		;957f   ; las imagenes que han pasado: entre 2
	ld (09695h),a		;9581   ; guarda cuanto corre la estrella lejana
	exx			;9584   ; cambia al otro juego de registros
	push hl			;9585   ; guarda HL mientras llama a punto_de_la_pantalla y tres_bytes_seguidos
	exx			;9586   ; vuelve a los de antes: X de la estrella
	ld ix,0970ah		;9587
	ld b,008h		;958b
estrella_cercana:		; Ocho, de tres lineas
	push bc			;958d   ; guarda BC mientras llama a punto_de_la_pantalla y tres_bytes_seguidos
	ld c,(ix+000h)		;958e   ; X de la estrella
	ld b,(ix+001h)		;9591   ; Y de la estrella
	ld a,c			;9594   ; X de la estrella, a A
	add a,006h		;9595   ; el numero se escribe aqui desde 0x9577
	ld c,a			;9597   ; X de la estrella, a C
	jr nc,estrella_cercana_2		;9598   ; no: adelante, a 0x95B0: X de la estrella
	ld hl,(09708h)		;959a   ; por donde va la lista de alturas
	ld a,(hl)			;959d   ; lee por donde va la lista de alturas
	cp 0ffh		;959e   ; es 0xFF?
	jr nz,estrella_cercana_1		;95a0   ; no: adelante, a 0x95A6: Y de la estrella
	ld hl,09765h		;95a2
	ld a,(hl)			;95a5   ; lee el byte que toca
estrella_cercana_1:
	and 07fh		;95a6   ; A: solo los bits de 0x7F
	ld (ix+001h),a		;95a8   ; guarda Y de la estrella
	ld b,a			;95ab
	inc hl			;95ac   ; HL al byte siguiente, para la proxima
	ld (09708h),hl		;95ad   ; guarda por donde va la lista de alturas
estrella_cercana_2:
	ld (ix+000h),c		;95b0   ; guarda X de la estrella
	ld a,c			;95b3   ; X de la estrella, a A
	cp 0fch		;95b4   ; X de la estrella: 0xFC?
	jr nc,estrella_cercana_4		;95b6   ; no: adelante, a 0x9603
	call punto_de_la_pantalla		;95b8   ; HL, donde esta el punto B, C
	ld de,096f0h		;95bb   ; las mascaras, donde esta cada una y la lista de alturas
	push hl			;95be   ; guarda HL: hace falta para otra cosa (0 vueltas)
	ld a,c			;95bf
	and 006h		;95c0   ; A: solo los bits de 6
	ld c,a			;95c2
	ld b,000h		;95c3   ; 0 vueltas
	ld l,a			;95c5
	ld h,b			;95c6   ; 0 vueltas, a H
	add hl,hl			;95c7   ; x 2: 0 vueltas
	add hl,bc			;95c8   ; HL + BC
	add hl,de			;95c9   ; HL + las mascaras
	ex de,hl			;95ca   ; HL pasa a DE, y al reves
	pop hl			;95cb   ; HL otra vez: 3 vueltas
	ld b,003h		;95cc   ; 3 vueltas
estrella_cercana_3:
	push bc			;95ce   ; guarda BC mientras llama a tres_bytes_seguidos y byte_siguiente_1
	push hl			;95cf   ; guarda HL, que saldra en DE
	push de			;95d0   ; guarda DE, que saldra en HL
	call tres_bytes_seguidos		;95d1   ; el de la izquierda, el de en medio y el de la derecha
	nop			;95d4
	nop			;95d5
	nop			;95d6
	rlc e		;95d7   ; E: gira a la izquierda
	ld a,(hl)			;95d9   ; lee el byte que toca
	rla			;95da   ; A: a la izquierda, con el acarreo
	ld c,a			;95db
	rrc d		;95dc   ; D: gira a la derecha
	ld a,(hl)			;95de   ; lee el byte que toca
	rra			;95df   ; A: a la derecha: el bit 0 sale al acarreo
	or c			;95e0
	ld c,a			;95e1
	ld a,(hl)			;95e2   ; lee el byte que toca
	rrca			;95e3   ; A: gira a la derecha
	call byte_siguiente_1		;95e4   ; ocho mas alla
	ld b,a			;95e7
	ld a,(hl)			;95e8   ; lee el byte que toca
	rla			;95e9   ; A: a la izquierda, con el acarreo
	or b			;95ea
	ld b,a			;95eb
	pop hl			;95ec   ; HL, con lo que habia en DE
	ld a,c			;95ed
	cpl			;95ee
	and (hl)			;95ef
	pop de			;95f0   ; DE, con lo que habia en HL
	ex de,hl			;95f1   ; HL pasa a DE, y al reves
	or (hl)			;95f2
	ld (hl),a			;95f3   ; lo guarda donde apunta HL
	inc de			;95f4   ; DE al byte siguiente, para la proxima
	call byte_siguiente_2		;95f5   ; ocho mas alla
	cpl			;95f8
	and (hl)			;95f9
	ex de,hl			;95fa   ; HL pasa a DE, y al reves
	or (hl)			;95fb
	ld (hl),a			;95fc   ; lo guarda donde apunta HL
	call vuelve_y_baja_una_linea		;95fd   ; siete atras
	pop bc			;9600   ; BC otra vez, como en 0x95CE
	djnz estrella_cercana_3		;9601   ; repite desde 0x95CE, 3 vueltas: el de la izquierda
estrella_cercana_4:
	inc ix		;9603   ; IX al byte siguiente
	inc ix		;9605   ; IX al byte siguiente
	pop bc			;9607   ; BC otra vez: 15 vueltas
	djnz estrella_cercana		;9608   ; repite desde 0x958D, 8 vueltas: X de la estrella
	ld ix,0971ah		;960a
	ld b,00fh		;960e   ; 15 vueltas
estrella_media:		; Quince, de dos lineas
	push bc			;9610   ; guarda BC mientras llama a estrella_por_la_derecha y punto_de_la_pantalla
	ld c,(ix+000h)		;9611   ; X de la estrella
	ld b,(ix+001h)		;9614   ; Y de la estrella
	ld a,c			;9617   ; X de la estrella, a A
	inc a			;9618   ; X de la estrella + 1
	add a,002h		;9619   ; el numero se escribe aqui desde 0x957C: cuanto corre la estrella cercana
	dec a			;961b   ; X de la estrella - 1
	ld c,a			;961c   ; X de la estrella, a C
	call c,estrella_por_la_derecha		;961d   ; entra a una altura al azar
	ld (ix+000h),c		;9620   ; guarda X de la estrella
	dec b			;9623
	call punto_de_la_pantalla		;9624   ; HL, donde esta el punto B, C
	call dos_bytes_1		;9627   ; ocho mas alla
	inc b			;962a
	call punto_de_la_pantalla		;962b   ; HL, donde esta el punto B, C
	push hl			;962e   ; guarda HL: hace falta para otra cosa (HL, donde esta el punto B, C)
	exx			;962f   ; cambia al otro juego de registros: HL, donde esta el punto B, C
	pop hl			;9630   ; HL otra vez: HL, donde esta el punto B, C
	exx			;9631   ; vuelve a los de antes: HL, donde esta el punto B, C
	inc b			;9632
	call punto_de_la_pantalla		;9633   ; HL, donde esta el punto B, C
	ld b,(hl)			;9636
	call dos_bytes_2		;9637   ; ocho mas alla
	and 007h		;963a   ; A: solo los bits de 7
	push bc			;963c   ; guarda BC: el bucle lo gasta
	ld b,a			;963d
	ld a,080h		;963e
	jr z,estrella_media_2		;9640   ; si: adelante, a 0x9645
estrella_media_1:
	rrca			;9642   ; A: gira a la derecha
	djnz estrella_media_1		;9643   ; repite desde 0x9642, B vueltas
estrella_media_2:
	pop bc			;9645   ; BC otra vez, como en 0x963C
	ld l,a			;9646
	and d			;9647
	ld h,a			;9648
	ld a,l			;9649
	and b			;964a
	or h			;964b
	ld h,a			;964c
	ld a,l			;964d
	rlca			;964e   ; A: gira a la izquierda
	jr nc,estrella_media_3		;964f   ; no: adelante, a 0x9652
	xor a			;9651   ; A a cero, y sin acarreo
estrella_media_3:
	exx			;9652   ; cambia al otro juego de registros
	ld e,(hl)			;9653
	and e			;9654
	exx			;9655   ; vuelve a los de antes
	or h			;9656
	ld a,l			;9657
	jr nz,estrella_media_4		;9658   ; no: adelante, a 0x965F: ocho mas alla
	exx			;965a   ; cambia al otro juego de registros
	or (hl)			;965b
	ld (hl),a			;965c   ; lo guarda donde apunta HL
	exx			;965d   ; vuelve a los de antes
	ld a,l			;965e
estrella_media_4:
	rrca			;965f   ; A: gira a la derecha
	jr nc,estrella_media_5		;9660   ; no: adelante, a 0x9668
	ld d,e			;9662
	ld b,c			;9663
	call dos_bytes_3		;9664   ; ocho mas alla
	exx			;9667   ; cambia al otro juego de registros
estrella_media_5:
	ld l,a			;9668
	and d			;9669
	ld h,a			;966a
	ld a,l			;966b
	and b			;966c
	or h			;966d
	ld h,a			;966e
	ld a,l			;966f
	rlca			;9670   ; A: gira a la izquierda
	jr nc,estrella_media_6		;9671   ; no: adelante, a 0x9674
	xor a			;9673   ; A a cero, y sin acarreo
estrella_media_6:
	exx			;9674   ; vuelve a los de antes
	and e			;9675
	exx			;9676   ; cambia al otro juego de registros
	or h			;9677
	ld a,l			;9678
	jr nz,estrella_media_7		;9679   ; no: adelante, a 0x967F
	exx			;967b   ; vuelve a los de antes
	or (hl)			;967c
	ld (hl),a			;967d   ; lo guarda donde apunta HL
	exx			;967e   ; cambia al otro juego de registros
estrella_media_7:
	inc ix		;967f   ; IX al byte siguiente
	inc ix		;9681   ; IX al byte siguiente
	pop bc			;9683   ; BC otra vez: 22 vueltas
	djnz estrella_media		;9684   ; repite desde 0x9610, B vueltas: X de la estrella
	ld ix,09738h		;9686
	ld b,016h		;968a   ; 22 vueltas
estrella_lejana:		; Dieciseis, de un punto
	push bc			;968c   ; guarda BC mientras llama a estrella_por_la_derecha y punto_de_la_pantalla
	ld c,(ix+000h)		;968d   ; X de la estrella
	ld b,(ix+001h)		;9690   ; Y de la estrella
	ld a,c			;9693   ; X de la estrella, a A
	add a,001h		;9694   ; el numero se escribe aqui desde 0x9581: cuanto corre la estrella media
	ld c,a			;9696   ; X de la estrella, a C
	call c,estrella_por_la_derecha		;9697   ; entra a una altura al azar
	ld (ix+000h),c		;969a   ; guarda X de la estrella
	dec b			;969d
	call punto_de_la_pantalla		;969e   ; HL, donde esta el punto B, C
	ld d,(hl)			;96a1
	inc b			;96a2
	call punto_de_la_pantalla		;96a3   ; HL, donde esta el punto B, C
	push hl			;96a6   ; guarda HL mientras llama a punto_de_la_pantalla
	inc b			;96a7
	call punto_de_la_pantalla		;96a8   ; HL, donde esta el punto B, C
	ld e,(hl)			;96ab
	ld a,c			;96ac
	and 007h		;96ad   ; A: solo los bits de 7
	ld b,a			;96af
	ld a,080h		;96b0
	jr z,estrella_lejana_2		;96b2   ; si: adelante, a 0x96B7
estrella_lejana_1:
	rrca			;96b4   ; A: gira a la derecha
	djnz estrella_lejana_1		;96b5   ; repite desde 0x96B4, B vueltas
estrella_lejana_2:
	ld c,a			;96b7
	and d			;96b8
	ld b,a			;96b9
	ld a,c			;96ba
	and e			;96bb
	or b			;96bc
	ld b,a			;96bd
	pop hl			;96be   ; HL otra vez, como en 0x96A6
	ld a,c			;96bf
	rrca			;96c0   ; A: gira a la derecha
	jr nc,estrella_lejana_3		;96c1   ; no: adelante, a 0x96C4
	xor a			;96c3   ; A a cero, y sin acarreo
estrella_lejana_3:
	ld d,a			;96c4
	ld a,c			;96c5
	rlca			;96c6   ; A: gira a la izquierda
	jr nc,estrella_lejana_4		;96c7   ; no: adelante, a 0x96CA
	xor a			;96c9   ; A a cero, y sin acarreo
estrella_lejana_4:
	or d			;96ca
	and (hl)			;96cb
	or b			;96cc
	jr nz,estrella_lejana_5		;96cd   ; no: adelante, a 0x96D2
	ld a,c			;96cf
	or (hl)			;96d0
	ld (hl),a			;96d1   ; lo guarda donde apunta HL
estrella_lejana_5:
	inc ix		;96d2   ; IX al byte siguiente
	inc ix		;96d4   ; IX al byte siguiente
	pop bc			;96d6   ; BC otra vez, como en 0x968C
	djnz estrella_lejana		;96d7   ; repite desde 0x968C, B vueltas: X de la estrella
	exx			;96d9   ; cambia al otro juego de registros
	pop hl			;96da   ; HL otra vez, como en 0x9585
	exx			;96db   ; vuelve a los de antes
	ret			;96dc   ; fin de estrella_lejana
estrella_por_la_derecha:		; Entra a una altura al azar
	ld hl,0d64eh		;96dd   ; un numero que cambia en cada interrupcion
	ld a,(hl)			;96e0   ; lee un numero que cambia en cada interrupcion
	rrca			;96e1   ; entre 2: un numero que cambia en cada interrupcion
	ld (hl),a			;96e2   ; lo guarda en un numero que cambia en cada interrupcion
	and 03fh		;96e3   ; un numero que cambia en cada interrupcion: solo los bits de 0x3F
	add a,040h		;96e5   ; un numero que cambia en cada interrupcion + 0x40
	ld (ix+001h),a		;96e7   ; guarda Y de la estrella
	ld b,a			;96ea   ; un numero que cambia en cada interrupcion, a B
	nop			;96eb
	nop			;96ec
	nop			;96ed
	nop			;96ee
	ret			;96ef   ; fin de estrella_por_la_derecha

; ----------------------------------------------------------------------
; DATOS estrellas_y_alturas: Las mascaras, donde esta cada una y la lista de
;   alturas
;   0x96f0..0x9786  (150 bytes)
DATA_estrellas_y_alturas:
	defb 060h,000h,0f0h,000h,060h,000h,018h,000h,03ch,000h,018h,000h,006h,000h,00fh,000h	; 96f0  `...`...<.......
	defb 006h,000h,001h,080h,003h,0c0h,001h,080h,065h,097h,0deh,058h,014h,070h,04ch,048h	; 9700  ........e..X.pLH
	defb 068h,060h,08ah,050h,070h,068h,034h,040h,0c4h,078h,020h,04eh,046h,06eh,004h,043h	; 9710  h`.Pph4@.x NFn.C
	defb 052h,053h,061h,05dh,06fh,073h,07bh,07bh,0a0h,047h,0c9h,077h,0f3h,063h,09fh,072h	; 9720  RSa]os{{.G.w.c.r
	defb 08fh,04fh,0dfh,06fh,08dh,065h,00ah,07eh,0e5h,05ah,04bh,045h,0c2h,055h,04eh,04ch	; 9730  .O.o.e.~.ZKE.UNL
	defb 030h,053h,03fh,063h,009h,070h,0ach,072h,0eeh,04dh,01dh,07eh,0e8h,05ch,089h,064h	; 9740  0S?c.p.r.M.~.\.d
	defb 0fdh,067h,085h,04dh,06dh,04dh,05fh,04eh,03ch,07bh,008h,073h,019h,05fh,08bh,040h	; 9750  .g.MmM_N<{.s._.@
	defb 0ddh,065h,066h,052h,0c9h,0d0h,070h,058h,0e8h,070h,0f8h,060h,0e8h,0e0h,078h,050h	; 9760  .efR..pX.p.`..xP
	defb 0e8h,048h,058h,070h,0e0h,0e8h,050h,078h,0c8h,0f0h,060h,048h,078h,0e0h,078h,0d0h	; 9770  .HXp..Px..`Hx.x.
	defb 060h,048h,0f0h,0d0h,078h,0ffh	; 9780

; ======================================================================
; CODIGO 0x9786..0x979a  (20 bytes)
; ======================================================================


punto_de_la_pantalla:		; HL, donde esta el punto B, C
	push af			;9786   ; guarda A y banderas: hace falta para otra cosa
	ld a,b			;9787
	srl a		;9788   ; A: entre 2
	srl a		;978a   ; A: entre 2
	srl a		;978c   ; A: entre 2
	ld h,a			;978e
	ld a,b			;978f
	and 007h		;9790   ; A: solo los bits de 7
	ld l,a			;9792
	ld a,c			;9793
	and 0f8h		;9794   ; A: solo los bits de 0xF8
	add a,l			;9796
	ld l,a			;9797
	pop af			;9798   ; A y banderas otra vez, como en 0x9786
	ret			;9799   ; fin de punto_de_la_pantalla

; ----------------------------------------------------------------------
; DATOS colores_del_msx: Los del Spectrum, sin brillo y con el
;   0x979a..0x97aa  (16 bytes)
DATA_colores_del_msx:
	defb 011h,041h,061h,0d1h,0c1h,051h,0a1h,0e1h,001h,031h,081h,091h,021h,071h,0b1h,0f1h	; 979a  .Aa..Q...1..!q..

; ======================================================================
; CODIGO 0x97aa..0x97fe  (84 bytes)
; ======================================================================


manda_un_trozo:		; BC bytes de la copia a la VRAM
	inc b			;97aa
	call z,manda_un_trozo_1		;97ab   ; adelante, a 0x97B4: si hay sombra en el suelo
	dec b			;97ae
	ld l,e			;97af
	ld h,d			;97b0
	jp copia_a_la_vram		;97b1   ; BC bytes de HL a DE
manda_un_trozo_1:
	ld a,(0d7ach)		;97b4   ; si hay sombra en el suelo
	and a			;97b7   ; es cero? (si hay sombra en el suelo)
	jr nz,manda_los_colores_4		;97b8   ; no: adelante, a 0x97EE
manda_los_colores:		; Los 768, traducidos del Spectrum al MSX
	ld hl,02000h		;97ba
	call apunta_a_la_vram		;97bd   ; HL
	di			;97c0   ; sin interrupciones mientras: los del Spectrum, sin brillo
	ld ix,01800h		;97c1
	ld bc,00300h		;97c5
manda_los_colores_1:
	push bc			;97c8   ; guarda BC: hace falta para otra cosa (los del Spectrum, sin brillo)
	ld bc,00008h		;97c9
	ld hl,0979ah		;97cc   ; los del Spectrum, sin brillo y con el
	ld a,(ix+000h)		;97cf   ; el color, como en el Spectrum
	bit 6,a		;97d2   ; bit 6 del color, como en el Spectrum?
	jr z,manda_los_colores_2		;97d4   ; no: adelante, a 0x97D9
	ld hl,097a2h		;97d6
manda_los_colores_2:
	and 007h		;97d9   ; el color, como en el Spectrum: solo los bits de 7
	add a,l			;97db   ; el color, como en el Spectrum + L
	ld l,a			;97dc
	ld h,(hl)			;97dd
manda_los_colores_3:
	ld a,h			;97de
	out (098h),a		;97df   ; a la VRAM
	dec bc			;97e1   ; BC, al byte de antes
	ld a,c			;97e2
	or b			;97e3
	jr nz,manda_los_colores_3		;97e4   ; no: atras, a 0x97DE: a la VRAM
	inc ix		;97e6   ; IX al byte siguiente
	pop bc			;97e8   ; BC otra vez, como en 0x97C8
	dec bc			;97e9   ; BC, una vuelta menos
	ld a,b			;97ea   ; queda algo en BC?
	or c			;97eb   ; cero si los dos bytes de BC lo son
	jr nz,manda_los_colores_1		;97ec   ; no: atras, a 0x97C8: los del Spectrum, sin brillo
manda_los_colores_4:
	ld bc,01900h		;97ee
	ld e,c			;97f1
	ld d,c			;97f2
	ret			;97f3   ; fin de manda_los_colores
prepara_la_interrupcion:		; Tabla de 257 bytes a 0x84 y modo 2
	call llena_la_tabla		;97f4   ; de 0x2800 a 0x2900
	ld a,028h		;97f7
	ld i,a		;97f9
	im 2		;97fb
	ret			;97fd   ; fin de prepara_la_interrupcion

; ----------------------------------------------------------------------
; DATOS suelto_97FE: 3 bytes que nadie usa
;   0x97fe..0x9801  (3 bytes)
DATA_suelto_97FE:
	defb 0b7h,001h,098h	; 97fe

; ======================================================================
; CODIGO 0x9801..0x98a1  (160 bytes)
; ======================================================================


interrupcion:		; Cincuenta veces por segundo: pantalla, teclas, sonido
	push af			;9801   ; guarda A y banderas mientras llama a trabajo_de_la_interrupcion
	push hl			;9802   ; guarda HL mientras llama a trabajo_de_la_interrupcion
	push de			;9803   ; guarda DE mientras llama a trabajo_de_la_interrupcion
	push bc			;9804   ; guarda BC mientras llama a trabajo_de_la_interrupcion
	exx			;9805   ; cambia al otro juego de registros
	ex af,af'			;9806   ; guarda A en el otro juego
	push af			;9807   ; guarda A y banderas mientras llama a trabajo_de_la_interrupcion
	push hl			;9808   ; guarda HL mientras llama a trabajo_de_la_interrupcion
	push de			;9809   ; guarda DE mientras llama a trabajo_de_la_interrupcion
	push bc			;980a   ; guarda BC mientras llama a trabajo_de_la_interrupcion
	exx			;980b   ; vuelve a los de antes: segun lo que se haya pedido ensenar
	push ix		;980c   ; guarda IX mientras llama a trabajo_de_la_interrupcion
	push iy		;980e   ; guarda IY mientras llama a trabajo_de_la_interrupcion
	call trabajo_de_la_interrupcion		;9810   ; segun lo que se haya pedido ensenar
	pop iy		;9813   ; IY otra vez, como en 0x980E
	pop ix		;9815   ; IX otra vez, como en 0x980C
	exx			;9817   ; cambia al otro juego de registros
	pop bc			;9818   ; BC otra vez, como en 0x980A
	pop de			;9819   ; DE otra vez, como en 0x9809
	pop hl			;981a   ; HL otra vez, como en 0x9808
	pop af			;981b   ; A y banderas otra vez, como en 0x9807
	ex af,af'			;981c   ; recupera el A guardado
	exx			;981d   ; vuelve a los de antes: al VDP
	pop bc			;981e   ; BC otra vez: al VDP
	pop de			;981f   ; DE otra vez: al VDP
	pop hl			;9820   ; HL otra vez: al VDP
	in a,(099h)		;9821   ; al VDP
	ld a,0e0h		;9823
	out (099h),a		;9825   ; al VDP
	ld a,081h		;9827
	out (099h),a		;9829   ; al VDP
	pop af			;982b   ; A y banderas otra vez, como en 0x9801
	ei			;982c   ; vuelven las interrupciones, y con ellas la musica
	ret			;982d   ; fin de interrupcion
trabajo_de_la_interrupcion:		; Segun lo que se haya pedido ensenar
	di			;982e   ; sin interrupciones mientras: que hay que ensenar en la pantalla
	ld a,(0d650h)		;982f   ; que hay que ensenar en la pantalla
	ld b,a			;9832   ; que hay que ensenar en la pantalla, a B
	xor a			;9833   ; A a cero, para que hay que ensenar en la pantalla
	ld (0d650h),a		;9834   ; guarda que hay que ensenar en la pantalla
	inc a			;9837
	cp b			;9838   ; A, contra que hay que ensenar en la pantalla
	jr z,trabajo_de_la_interrupcion_1		;9839   ; si: adelante, a 0x9845: el cuerpo del monstruo
	jr nc,trabajo_de_la_interrupcion_6		;983b   ; no: adelante, a 0x987C: teclado o palanca
	ld bc,00800h		;983d
	ld de,01000h		;9840
	jr trabajo_de_la_interrupcion_4		;9843   ; adelante, a 0x9875: BC bytes de la copia a la VRAM
trabajo_de_la_interrupcion_1:
	call manda_los_sprites		;9845   ; el cuerpo del monstruo, y las 16 lineas de la pantalla que tocan
	ld de,00400h		;9848
	ld ix,00000h		;984b
	ld a,(0d73ch)		;984f   ; que clase de sala es
	cp 001h		;9852   ; que clase de sala es: 1?
	jr c,trabajo_de_la_interrupcion_3		;9854   ; si: adelante, a 0x9865: si va en el ascensor
	jr z,trabajo_de_la_interrupcion_2		;9856   ; si: adelante, a 0x985D
	ld bc,0ff00h		;9858
	jr trabajo_de_la_interrupcion_5		;985b   ; adelante, a 0x9879: BC bytes de la copia a la VRAM
trabajo_de_la_interrupcion_2:
	ld bc,00900h		;985d
	ld de,00700h		;9860
	jr trabajo_de_la_interrupcion_5		;9863   ; adelante, a 0x9879: BC bytes de la copia a la VRAM
trabajo_de_la_interrupcion_3:
	ld bc,00c00h		;9865
	ld a,(0d682h)		;9868   ; si va en el ascensor
	and 003h		;986b   ; si va en el ascensor: solo los bits de 3
	jr z,trabajo_de_la_interrupcion_6		;986d   ; si: adelante, a 0x987C: teclado o palanca
	ld bc,01400h		;986f
	ld de,00400h		;9872
trabajo_de_la_interrupcion_4:
	ld ix,00000h		;9875
trabajo_de_la_interrupcion_5:
	call manda_un_trozo		;9879   ; BC bytes de la copia a la VRAM
trabajo_de_la_interrupcion_6:
	call lee_el_mando		;987c   ; teclado o palanca
	ld hl,(0d64eh)		;987f   ; un numero que cambia en cada interrupcion
	inc hl			;9882   ; HL al byte siguiente de un numero que cambia en cada interrupcion
	ld a,(hl)			;9883   ; lee un numero que cambia en cada interrupcion
	xor l			;9884   ; un numero que cambia en cada, comparado, bit a bit, con un numero que cambia en cada
	ld l,a			;9885   ; un numero que cambia en cada interrupcion, a L
	inc h			;9886
	ld (0d64eh),hl		;9887   ; guarda un numero que cambia en cada interrupcion
	ld hl,0d7b2h		;988a   ; las imagenes que han pasado
	inc (hl)			;988d   ; las imagenes que han pasado + 1
	ld a,0ffh		;988e
	jp suena		;9890   ; efecto A
llena_la_tabla:		; De 0x2800 a 0x2900
	ld hl,02800h		;9893
	ld de,02801h		;9896
	ld (hl),084h		;9899
	ld bc,00100h		;989b   ; 256 bytes
	ldir		;989e   ; copia BC bytes de HL a DE
	ret			;98a0   ; fin de llena_la_tabla

; ----------------------------------------------------------------------
; DATOS suelto_98A1: 2 bytes que nadie usa
;   0x98a1..0x98a3  (2 bytes)
DATA_suelto_98A1:
	defb 0c9h,010h	; 98a1

; ======================================================================
; CODIGO 0x98a3..0x98b9  (22 bytes)
; ======================================================================


pinta_si_se_ve:		; Si esta en esta pantalla
	push bc			;98a3   ; guarda BC: hace falta para otra cosa
	push hl			;98a4   ; guarda HL: hace falta para otra cosa
	ld l,e			;98a5
	ld bc,00280h		;98a6   ; 640: para restarlo
	sbc hl,bc		;98a9   ; HL - 640: para restarlo
	pop hl			;98ab   ; HL otra vez: el dibujo B en DE
	pop bc			;98ac   ; BC otra vez: el dibujo B en DE
	call c,pinta_una_figura		;98ad   ; el dibujo B en DE
	ret			;98b0   ; fin de pinta_si_se_ve
suena_guardando_IX:		; El efecto A
	push ix		;98b1   ; guarda IX mientras llama a suena
	call suena		;98b3   ; efecto A
	pop ix		;98b6   ; IX otra vez, como en 0x98B1
	ret			;98b8   ; fin de suena_guardando_IX

; ----------------------------------------------------------------------
; DATOS suelto_98B9: Tres ceros
;   0x98b9..0x98bc  (3 bytes)
DATA_suelto_98B9:
	defb 000h,000h,000h	; 98b9

; ----------------------------------------------------------------------
; DATOS figuras_1: Dibujos con mascara
;   0x98bc..0x9984  (200 bytes)
DATA_figuras_1:
	defb 0fch,03fh,0fbh,0dfh,007h,0e0h,0b7h,0edh,065h,04bh,002h,0a0h,0f9h,05fh,0fch,03fh	; 98bc  .?......eK..._.?
	defb 0feh,05fh,0fch,02bh,0f8h,015h,000h,000h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 98cc  ._.+............
	defb 000h,000h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 98dc  ................
	defb 000h,000h,0ffh,0ffh,0ffh,0ffh,000h,000h,055h,07eh,0aah,0ffh,055h,07eh,000h,000h	; 98ec  ........U~..U~..
	defb 000h,007h,0ffh,000h,000h,000h,078h,000h,000h,000h,000h,087h,0f0h,000h,000h,000h	; 98fc  ......x.........
	defb 0f8h,018h,000h,000h,000h,0ffh,080h,000h,000h,000h,0ffh,0f8h,000h,000h,000h,0ffh	; 990c  ................
	defb 000h,000h,000h,000h,0fch,03fh,0fbh,0dfh,007h,0e0h,0b7h,0edh,065h,04bh,002h,0a0h	; 991c  .....?......eK..
	defb 0f9h,05fh,0fch,03fh,0feh,05fh,0fch,02bh,0f8h,015h,000h,000h,0ffh,0ffh,0ffh,0ffh	; 992c  ._.?._.+........
	defb 0ffh,0ffh,0ffh,0ffh,000h,000h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 993c  ................
	defb 0ffh,0ffh,0ffh,0ffh,000h,000h,0ffh,0ffh,0ffh,0ffh,000h,000h,055h,07eh,0aah,0ffh	; 994c  ............U~..
	defb 055h,07eh,000h,000h,000h,001h,0f0h,000h,000h,000h,00bh,0f8h,000h,000h,000h,0f8h	; 995c  U~..............
	defb 03eh,000h,000h,000h,0e7h,080h,000h,000h,000h,09fh,0f0h,000h,000h,000h,07fh,0ffh	; 996c  >...............
	defb 000h,000h,000h,0ffh,0ffh,000h,000h,000h	; 997c  ........

; ----------------------------------------------------------------------
; DATOS rejilla_de_la_sala: Un bit por casilla: por donde no se pasa
;   0x9984..0x99e8  (100 bytes)
DATA_rejilla_de_la_sala:
	defb 000h,000h,000h,00fh,000h,000h,000h,00fh,000h,000h,000h,00fh,000h,000h,000h,00fh	; 9984  ................
	defb 0ffh,0ffh,0ffh,0ffh,000h,000h,000h,00fh,000h,000h,000h,00fh,000h,000h,000h,00fh	; 9994  ................
	defb 000h,000h,000h,00fh,000h,000h,000h,00fh,000h,000h,000h,00fh,000h,000h,000h,00fh	; 99a4  ................
	defb 000h,000h,000h,00fh,000h,000h,000h,00fh,000h,000h,000h,00fh,000h,000h,000h,00fh	; 99b4  ................
	defb 0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 99c4  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 99d4  ................
	defb 000h,000h,000h,000h	; 99e4

; ======================================================================
; CODIGO 0x99e8..0x9c0a  (546 bytes)
; ======================================================================


mueve_a_los_de_la_sala:		; Con A=255, prepara sus fichas
	cp 0ffh		;99e8   ; es 0xFF?
	jp z,mete_a_los_de_la_sala		;99ea   ; si: cinco bytes de cada uno, y lo demas a cero
	ex af,af'			;99ed   ; guarda A en el otro juego: cuantos personajes hay
	ld a,(0d766h)		;99ee   ; cuantos personajes hay
	and a			;99f1   ; es cero? (cuantos personajes hay)
	ret z			;99f2   ; sale de mueve_a_los_de_la_sala si es cero: cuantos personajes hay
	ld ix,09c0ah		;99f3   ; trece bytes cada uno
un_personaje:		; Su guion, su sitio y su dibujo
	push af			;99f7   ; guarda A y banderas: se saca mas adelante, en otra parte
	ex af,af'			;99f8   ; guarda A en el otro juego
	ld d,a			;99f9
	ex af,af'			;99fa   ; recupera el A guardado
	ld a,d			;99fb
	cp 002h		;99fc   ; 2?
	jp z,pintalo_quieto		;99fe   ; si: en las zonas exteriores
	ld a,(ix+002h)		;9a01   ; marcas del personaje
	and 020h		;9a04   ; marcas del personaje: solo los bits de 0x20
	rlca			;9a06   ; marcas del personaje: gira a la izquierda
	rlca			;9a07   ; marcas del personaje: gira a la izquierda
	rlca			;9a08   ; marcas del personaje: gira a la izquierda
	xor d			;9a09   ; marcas del personaje, comparado, bit a bit, con D
	jp nz,siguiente_personaje		;9a0a   ; no: trece bytes mas alla
	ld l,(ix+006h)		;9a0d   ; su guion
	ld h,(ix+007h)		;9a10   ; su guion, byte alto
	ld a,h			;9a13   ; su guion, byte alto, a A
	and a			;9a14   ; mira si A es cero
	jr z,un_personaje_2		;9a15   ; si: adelante, a 0x9A37: marcas del personaje
	ld a,(ix+008h)		;9a17   ; lo que le queda de parpadear
	and a			;9a1a   ; es cero? (lo que le queda de parpadear)
	jr z,lee_el_guion		;9a1b   ; si: un paso, o una orden
	dec a			;9a1d
	jr nz,un_personaje_1		;9a1e   ; no: adelante, a 0x9A2A: lo que le queda de parpadear, uno menos
	set 5,(ix+002h)		;9a20   ; pone el bit 5: marcas del personaje
	ld (ix+008h),a		;9a24   ; guarda lo que le queda de parpadear
	jp siguiente_personaje		;9a27   ; trece bytes mas alla
un_personaje_1:
	dec (ix+008h)		;9a2a   ; lo que le queda de parpadear, uno menos
	ld e,(ix+009h)		;9a2d   ; X del personaje
	ld d,(ix+00ah)		;9a30   ; Y del personaje
	scf			;9a33   ; acarreo: un_personaje dice que no
	jp anima_y_pinta		;9a34   ; tres dibujos por turno
un_personaje_2:
	ld a,(ix+002h)		;9a37   ; marcas del personaje
	and 00fh		;9a3a   ; marcas del personaje: solo los bits de 0x0F
	ld hl,0d25ah		;9a3c   ; lo que anda cada uno
	jr z,un_personaje_5		;9a3f   ; si: adelante, a 0x9A4C: mira el bit 3: su velocidad y su color
un_personaje_3:
	push af			;9a41   ; guarda A y banderas: hace falta para otra cosa
	ld a,0ffh		;9a42   ; 0xFF, a comparar con lo que anda cada uno
un_personaje_4:
	cp (hl)			;9a44   ; 0xFF, contra lo que anda cada uno
	inc hl			;9a45   ; HL al byte siguiente de lo que anda cada uno
	jr nz,un_personaje_4		;9a46   ; no: atras, a 0x9A44
	pop af			;9a48   ; A y banderas otra vez, como en 0x9A41
	dec a			;9a49
	jr nz,un_personaje_3		;9a4a   ; no: atras, a 0x9A41
un_personaje_5:
	inc hl			;9a4c   ; HL al byte siguiente de lo que anda cada uno
	ld a,001h		;9a4d   ; 1, para su sentido
	bit 3,(ix+004h)		;9a4f   ; mira el bit 3: su velocidad y su color
	jr z,un_personaje_6		;9a53   ; si: adelante, a 0x9A57: su sentido
	or 080h		;9a55   ; 1, para su sentido, con los bits de 0x80 puestos
un_personaje_6:
	ld (ix+005h),a		;9a57   ; guarda su sentido
	ld a,(ix+000h)		;9a5a   ; X de salida
	ld (ix+009h),a		;9a5d   ; guarda X del personaje
	ld a,(ix+001h)		;9a60   ; Y de salida
	ld (ix+00ah),a		;9a63   ; guarda Y del personaje
lee_el_guion:		; Un paso, o una orden
	ld a,(ix+00ch)		;9a66   ; lo que queda de repetir el paso
	ld d,a			;9a69   ; lo que queda de repetir el paso, a D
	and 00fh		;9a6a   ; lo que queda de repetir el paso: solo los bits de 0x0F
	jr z,orden_del_guion		;9a6c   ; si: repetir, dar la vuelta o cambiar de sentido
	ld a,d			;9a6e   ; lo que queda de repetir el paso, a A
	and 030h		;9a6f   ; lo que queda de repetir el paso: solo los bits de 0x30
	rrca			;9a71   ; lo que queda de repetir el paso: gira a la derecha
	rrca			;9a72   ; lo que queda de repetir el paso: gira a la derecha
	rrca			;9a73   ; lo que queda de repetir el paso: gira a la derecha
	rrca			;9a74   ; lo que queda de repetir el paso: gira a la derecha
	dec (ix+00ch)		;9a75   ; lo que queda de repetir el paso, uno menos
	jr da_un_paso		;9a78   ; con lo que diga el guion
orden_del_guion:		; Repetir, dar la vuelta o cambiar de sentido
	ld a,(hl)			;9a7a   ; lee lo que anda cada uno
	and 0c0h		;9a7b   ; A: solo los bits de 0xC0
	cp 0c0h		;9a7d   ; 0xC0?
	ld a,(hl)			;9a7f   ; lee lo que anda cada uno
	jr nz,orden_del_guion_1		;9a80   ; no: adelante, a 0x9A8C: mira el bit 6: marcas del personaje
	call avanza_el_guion		;9a82   ; hacia delante o hacia atras
	and 03fh		;9a85   ; A: solo los bits de 0x3F
	ld (ix+00ch),a		;9a87   ; guarda lo que queda de repetir el paso
	jr lee_el_guion		;9a8a   ; un paso, o una orden
orden_del_guion_1:
	bit 7,a		;9a8c   ; bit 7 de A?
	jr z,orden_del_guion_3		;9a8e   ; no: adelante, a 0x9AA4: un bit de su sentido
	bit 6,(ix+002h)		;9a90   ; mira el bit 6: marcas del personaje
	jr z,orden_del_guion_2		;9a94   ; si: adelante, a 0x9A9B: un bit de su sentido
	ld hl,00000h		;9a96
	jr da_un_paso		;9a99   ; con lo que diga el guion
orden_del_guion_2:
	call cambia_a_lo_alto		;9a9b   ; un bit de su sentido
	call cambia_a_lo_ancho		;9a9e   ; un bit de su sentido
	call guion_del_reves		;9aa1   ; un bit de su sentido
orden_del_guion_3:
	bit 6,a		;9aa4   ; bit 6 de A?
	call nz,cambia_a_lo_alto		;9aa6   ; un bit de su sentido
	bit 5,a		;9aa9   ; bit 5 de A?
	call nz,cambia_a_lo_ancho		;9aab   ; un bit de su sentido
	bit 4,a		;9aae   ; bit 4 de A?
	jr z,orden_del_guion_4		;9ab0   ; no: adelante, a 0x9ABA: hacia delante o hacia atras
	call suena_al_girar		;9ab2   ; el efecto 23
	ld hl,00000h		;9ab5
	jr da_un_paso		;9ab8   ; con lo que diga el guion
orden_del_guion_4:
	ld a,(hl)			;9aba   ; lee el byte que toca: hacia delante o hacia atras
	call avanza_el_guion		;9abb   ; hacia delante o hacia atras
da_un_paso:		; Con lo que diga el guion
	and 00fh		;9abe   ; lo que queda de repetir el paso: solo los bits de 0x0F
	ld (ix+006h),l		;9ac0   ; guarda su guion
	ld (ix+007h),h		;9ac3   ; guarda su guion, byte alto
	ld d,a			;9ac6   ; lo que queda de repetir el paso, a D
	ld a,(ix+00ah)		;9ac7   ; Y del personaje
	add a,d			;9aca   ; Y del personaje + lo que queda de repetir el paso
	bit 6,(ix+005h)		;9acb   ; mira el bit 6: su sentido
	jr nz,da_un_paso_1		;9acf   ; no: adelante, a 0x9AD3: Y del personaje
	sub d			;9ad1   ; Y del personaje + lo que queda de - lo que queda de repetir el paso
	sub d			;9ad2   ; Y del personaje + lo que - lo que queda - lo que queda de repetir el paso
da_un_paso_1:
	ld (ix+00ah),a		;9ad3   ; guarda Y del personaje
	ld d,a			;9ad6   ; Y del personaje + lo que - lo - lo que queda de, a D
	ld a,(ix+004h)		;9ad7   ; su velocidad y su color
	and 007h		;9ada   ; su velocidad y su color: solo los bits de 7
	ld b,000h		;9adc
	ld c,a			;9ade   ; su velocidad y su color, a C
	bit 7,(ix+005h)		;9adf   ; mira el bit 7: su sentido
	jr z,da_un_paso_2		;9ae3   ; si: adelante, a 0x9AE9: con la pantalla en que esta
	dec b			;9ae5
	cpl			;9ae6
	ld c,a			;9ae7   ; su velocidad y su color, a C
	inc bc			;9ae8   ; BC, uno mas
da_un_paso_2:
	call suma_a_su_x		;9ae9   ; con la pantalla en que esta
	ld e,a			;9aec
	and a			;9aed   ; es cero? (con la pantalla en que esta)
anima_y_pinta:		; Tres dibujos por turno
	push af			;9aee   ; guarda A y banderas mientras llama a que_dibujo_lleva y pinta_una_figura
	ld a,(ix+00bh)		;9aef   ; que dibujo toca
	inc a			;9af2   ; que dibujo toca + 1
	cp 003h		;9af3   ; que dibujo toca: 3?
	jr nz,anima_y_pinta_1		;9af5   ; no: adelante, a 0x9B00: que dibujo toca
	xor a			;9af7   ; A a cero, y sin acarreo
	bit 4,(ix+002h)		;9af8   ; mira el bit 4: marcas del personaje
	jr nz,anima_y_pinta_1		;9afc   ; no: adelante, a 0x9B00: que dibujo toca
	ld a,081h		;9afe   ; 0x81, para que dibujo toca
anima_y_pinta_1:
	cp 082h		;9b00   ; 0x81, para que dibujo toca: 0x82?
	jr nz,anima_y_pinta_2		;9b02   ; no: adelante, a 0x9B05: que dibujo toca
	xor a			;9b04   ; A a cero, para que dibujo toca
anima_y_pinta_2:
	ld (ix+00bh),a		;9b05   ; guarda que dibujo toca
	call que_dibujo_lleva		;9b08   ; B, C, H, para pintarlo
	call pinta_una_figura		;9b0b   ; el dibujo B en DE
	pop af			;9b0e   ; A y banderas otra vez: la pantalla del disparo
	jr c,siguiente_personaje		;9b0f   ; si: trece bytes mas alla
	ld a,(0d68bh)		;9b11   ; la pantalla del disparo
	dec a			;9b14   ; la pantalla del disparo - 1
	jr nz,siguiente_personaje		;9b15   ; no: trece bytes mas alla
	ld a,(0d689h)		;9b17   ; la X del disparo
	ld b,a			;9b1a   ; la X del disparo, a B
	add a,003h		;9b1b   ; la X del disparo + 3
	cp e			;9b1d   ; la X del disparo, contra E
	jr c,siguiente_personaje		;9b1e   ; si: trece bytes mas alla
	ld a,(0d644h)		;9b20   ; el ancho del dibujo
	add a,a			;9b23   ; x 8: el ancho del dibujo
	add a,a			;9b24   ; x 8: el ancho del dibujo
	add a,a			;9b25   ; x 8: el ancho del dibujo
	add a,e			;9b26   ; el ancho del dibujo + el + el + el + E
	ld e,a			;9b27
	ld a,b			;9b28   ; la X del disparo, a A
	sub 003h		;9b29   ; la X del disparo - 3
	cp e			;9b2b   ; la X del disparo, contra E
	jr nc,siguiente_personaje		;9b2c   ; no: trece bytes mas alla
	ld a,(0d68ah)		;9b2e   ; la Y del disparo
	ld b,a			;9b31   ; la Y del disparo, a B
	add a,003h		;9b32   ; la Y del disparo + 3
	cp d			;9b34   ; la Y del disparo, contra D
	jr c,siguiente_personaje		;9b35   ; si: trece bytes mas alla
	ld a,(0d645h)		;9b37   ; el alto del dibujo
	add a,d			;9b3a   ; el alto del dibujo + D
	ld d,a			;9b3b
	ld a,b			;9b3c   ; la Y del disparo, a A
	sub 003h		;9b3d   ; la Y del disparo - 3
	cp d			;9b3f   ; la Y del disparo, contra D
	jr nc,siguiente_personaje		;9b40   ; no: trece bytes mas alla
	bit 7,(ix+002h)		;9b42   ; mira el bit 7: marcas del personaje
	jr nz,siguiente_personaje		;9b46   ; no: trece bytes mas alla
	res 5,(ix+002h)		;9b48   ; quita el bit 5: marcas del personaje
	ld (ix+008h),032h		;9b4c   ; lo que le queda de parpadear: 0x32
	ld a,016h		;9b50
	call suena_al_girar_1		;9b52   ; adelante, a 0x9B93: efecto A
siguiente_personaje:		; Trece bytes mas alla
	ld bc,0000dh		;9b55   ; 13: para sumarlo
	add ix,bc		;9b58   ; IX, 13 mas: a lo que sigue
	pop af			;9b5a   ; saca A y banderas, que se guardo antes de llegar aqui
	dec a			;9b5b
	jp nz,un_personaje		;9b5c   ; no: su guion, su sitio y su dibujo
	ret			;9b5f   ; fin de siguiente_personaje
pintalo_quieto:		; En las zonas exteriores
	ld a,(0d73ch)		;9b60   ; que clase de sala es
	cp 002h		;9b63   ; que clase de sala es: 2?
	jr nz,siguiente_personaje		;9b65   ; no: trece bytes mas alla
	ld a,(ix+009h)		;9b67   ; X del personaje
	or (ix+00ah)		;9b6a   ; Y del personaje
	jr z,siguiente_personaje		;9b6d   ; si: trece bytes mas alla
	ld e,(ix+009h)		;9b6f   ; X del personaje
	ld d,(ix+00ah)		;9b72   ; Y del personaje
	call que_dibujo_lleva		;9b75   ; B, C, H, para pintarlo
	ld c,007h		;9b78
	or 003h		;9b7a   ; A, con los bits de 3 puestos
	call pinta_una_figura		;9b7c   ; el dibujo B en DE
	jr siguiente_personaje		;9b7f   ; trece bytes mas alla
cambia_a_lo_alto:		; Un bit de su sentido
	ld a,080h		;9b81
	jr guion_del_reves_1		;9b83   ; adelante, a 0x9B8B: su sentido
cambia_a_lo_ancho:		; Un bit de su sentido
	ld a,040h		;9b85
	jr guion_del_reves_1		;9b87   ; adelante, a 0x9B8B: su sentido
guion_del_reves:		; Un bit de su sentido
	ld a,020h		;9b89   ; 0x20, para su sentido
guion_del_reves_1:
	xor (ix+005h)		;9b8b   ; su sentido
	ld (ix+005h),a		;9b8e   ; guarda su sentido
suena_al_girar:		; El efecto 23
	ld a,017h		;9b91
suena_al_girar_1:
	push ix		;9b93   ; guarda IX mientras llama a suena
	call suena		;9b95   ; efecto A
	pop ix		;9b98   ; IX otra vez, como en 0x9B93
	ld a,(hl)			;9b9a   ; lee el byte que toca
	ret			;9b9b   ; fin de suena_al_girar
suma_a_su_x:		; Con la pantalla en que esta
	push hl			;9b9c   ; guarda HL: hace falta para otra cosa (X del personaje)
	ld l,(ix+009h)		;9b9d   ; X del personaje
	ld a,(ix+005h)		;9ba0   ; su sentido
	and 003h		;9ba3   ; su sentido: solo los bits de 3
	ld h,a			;9ba5   ; su sentido, a H
	add hl,bc			;9ba6   ; HL + BC
	ld a,(ix+005h)		;9ba7   ; su sentido
	and 0fch		;9baa   ; su sentido: solo los bits de 0xFC
	or h			;9bac   ; su sentido, junto con H
	ld (ix+005h),a		;9bad   ; guarda su sentido
	ld a,l			;9bb0
	ld (ix+009h),l		;9bb1   ; guarda X del personaje
	pop hl			;9bb4   ; HL otra vez, como en 0x9B9C
	ret			;9bb5   ; fin de suma_a_su_x
mete_a_los_de_la_sala:		; Cinco bytes de cada uno, y lo demas a cero
	ld a,b			;9bb6
	and a			;9bb7   ; mira si A es cero
	ret z			;9bb8   ; sale de mete_a_los_de_la_sala si es cero
	ld de,09c0ah		;9bb9   ; trece bytes cada uno
mete_a_los_de_la_sala_1:
	push bc			;9bbc   ; guarda BC: el bucle lo gasta
	ld bc,00005h		;9bbd   ; 5 bytes
	ldir		;9bc0   ; copia BC bytes de HL a DE en: trece bytes cada uno
	push hl			;9bc2   ; guarda HL: el bucle lo gasta
	ld h,d			;9bc3
	ld l,e			;9bc4
	inc de			;9bc5   ; DE al byte siguiente de trece bytes cada uno
	ld (hl),000h		;9bc6
	ld bc,00007h		;9bc8   ; 7 bytes
	ldir		;9bcb   ; copia BC bytes de HL a DE en: trece bytes cada uno
	pop hl			;9bcd   ; HL otra vez, como en 0x9BC2
	pop bc			;9bce   ; BC otra vez, como en 0x9BBC
	djnz mete_a_los_de_la_sala_1		;9bcf   ; repite desde 0x9BBC, B vueltas
	ret			;9bd1   ; fin de mete_a_los_de_la_sala
que_dibujo_lleva:		; B, C, H, para pintarlo
	ld a,(ix+004h)		;9bd2   ; su velocidad y su color
	ld b,a			;9bd5   ; su velocidad y su color, a B
	and 070h		;9bd6   ; su velocidad y su color: solo los bits de 0x70
	rrca			;9bd8   ; su velocidad y su color: gira a la derecha
	rrca			;9bd9   ; su velocidad y su color: gira a la derecha
	rrca			;9bda   ; su velocidad y su color: gira a la derecha
	rrca			;9bdb   ; su velocidad y su color: gira a la derecha
	ld c,a			;9bdc   ; su velocidad y su color, a C
	ld a,b			;9bdd   ; su velocidad y su color, a A
	and 080h		;9bde   ; su velocidad y su color: solo los bits de 0x80
	rrca			;9be0   ; su velocidad y su color: gira a la derecha
	xor a			;9be1   ; A a cero, y sin acarreo
	ld c,a			;9be2
	ld a,(ix+00bh)		;9be3   ; que dibujo toca
	add a,(ix+003h)		;9be6   ; su primer dibujo
	and 07fh		;9be9   ; que dibujo toca: solo los bits de 0x7F
	ld b,a			;9beb   ; que dibujo toca, a B
	push bc			;9bec   ; guarda BC: hace falta para otra cosa (su sentido)
	ld a,(ix+005h)		;9bed   ; su sentido
	ld h,a			;9bf0   ; su sentido, a H
	and 080h		;9bf1   ; su sentido: solo los bits de 0x80
	ld c,a			;9bf3   ; su sentido, a C
	ld a,h			;9bf4   ; su sentido, a A
	and 003h		;9bf5   ; su sentido: solo los bits de 3
	ld h,a			;9bf7   ; su sentido, a H
	ld a,(ix+003h)		;9bf8   ; su primer dibujo
	and 080h		;9bfb   ; su primer dibujo: solo los bits de 0x80
	rrca			;9bfd   ; su primer dibujo: gira a la derecha
	xor c			;9bfe   ; su primer dibujo, comparado, bit a bit, con su sentido
	pop bc			;9bff   ; BC otra vez, como en 0x9BEC
	ret			;9c00   ; fin de que_dibujo_lleva
avanza_el_guion:		; Hacia delante o hacia atras
	inc hl			;9c01   ; HL al byte siguiente, para la proxima
	bit 5,(ix+005h)		;9c02   ; mira el bit 5: su sentido
	ret z			;9c06   ; sale de avanza_el_guion si es cero: mira el bit 5: su sentido
	dec hl			;9c07   ; HL, al byte de antes
	dec hl			;9c08   ; HL, al byte de antes
	ret			;9c09   ; fin de avanza_el_guion

; ----------------------------------------------------------------------
; DATOS fichas_de_los_de_la_sala: Trece bytes cada uno
;   0x9c0a..0x9c40  (54 bytes)
DATA_fichas_de_los_de_la_sala:
	defb 048h,070h,060h,03fh,005h,001h,062h,0d2h,000h,0e8h,070h,081h,004h,070h,050h,0e2h	; 9c0a  Hp`?..b...p..pP.
	defb 039h,0f8h,081h,075h,0d2h,000h,070h,050h,081h,001h,078h,0a0h,0f6h,054h,0c7h,001h	; 9c1a  9..u..pP..x..T..
	defb 0cbh,0d2h,000h,0d3h,098h,000h,000h,0a0h,070h,0a0h,054h,000h,0e1h,05bh,0d2h,000h	; 9c2a  ........p.T..[..
	defb 0a0h,070h,000h,002h,0c9h,000h	; 9c3a

; ----------------------------------------------------------------------
; DATOS figuras_2: El monstruo, los humanos y los enemigos, con mascara
;   0x9c40..0xc350  (10000 bytes)
DATA_figuras_2:
	defb 031h,030h,000h,000h,07bh,0f8h,031h,030h,07fh,0fch,009h,078h,0ffh,0f8h,065h,0c0h	; 9c40  10..{.10...x..e.
	defb 07fh,0fch,017h,028h,07fh,0f8h,00bh,050h,0ffh,0fch,066h,0c8h,07fh,0f8h,01eh,0d0h	; 9c50  ...(...P..f.....
	defb 01fh,0f0h,002h,0c0h,01fh,0e0h,009h,040h,00fh,0f0h,007h,060h,007h,0f0h,000h,020h	; 9c60  .......@...`... 
	defb 00fh,0f0h,007h,0a0h,00fh,0f8h,006h,010h,00fh,0f8h,005h,0d0h,007h,0f8h,002h,050h	; 9c70  ...............P
	defb 007h,0fch,002h,048h,003h,0f8h,001h,050h,003h,0f8h,001h,050h,003h,0f0h,001h,040h	; 9c80  ...H...P...P...@
	defb 003h,0c0h,001h,080h,003h,0e0h,001h,040h,001h,0e0h,000h,0c0h,000h,0e0h,000h,040h	; 9c90  .......@.......@
	defb 001h,0c0h,000h,080h,001h,0e0h,000h,0c0h,001h,0c0h,000h,080h,000h,0e0h,000h,040h	; 9ca0  ...............@
	defb 000h,0e0h,000h,040h,000h,0e0h,000h,040h,000h,0c0h,000h,000h,001h,0f0h,000h,080h	; 9cb0  ...@...@........
	defb 003h,0f8h,001h,070h,000h,031h,030h,000h,000h,07bh,0f8h,031h,030h,07fh,0fch,009h	; 9cc0  ...p.10..{.10...
	defb 078h,0ffh,0f8h,065h,0c0h,07fh,0fch,017h,028h,07fh,0f8h,00bh,050h,0ffh,0fch,066h	; 9cd0  x..e....(...P..f
	defb 0c8h,07fh,0f8h,01eh,0d0h,01fh,0f0h,002h,060h,01fh,0f0h,009h,060h,00fh,0f8h,007h	; 9ce0  ........`...`...
	defb 0b0h,007h,0fch,000h,018h,00fh,0feh,007h,0cch,00fh,0cfh,006h,002h,00fh,0eeh,005h	; 9cf0  ................
	defb 0c4h,007h,0eeh,002h,044h,007h,0e4h,002h,0c0h,003h,0f0h,001h,060h,007h,0f8h,002h	; 9d00  ....D.......`...
	defb 0b0h,007h,0f8h,002h,050h,00fh,0fch,005h,028h,00fh,0fch,005h,028h,00fh,03ch,006h	; 9d10  ....P...(...(.<.
	defb 018h,007h,09ch,003h,008h,00fh,038h,004h,010h,00fh,03ch,006h,018h,01eh,038h,008h	; 9d20  ......8...<...8.
	defb 010h,00eh,01ch,004h,008h,01ch,01ch,008h,008h,038h,01ch,010h,008h,038h,018h,010h	; 9d30  .........8...8..
	defb 000h,07ch,03eh,020h,010h,03eh,07fh,01ch,02eh,000h,031h,030h,000h,000h,07bh,0f8h	; 9d40  .|> .>....10..{.
	defb 031h,030h,07fh,0fch,009h,078h,0ffh,0f8h,065h,0c0h,07fh,0fch,017h,028h,07fh,0f8h	; 9d50  10...x..e....(..
	defb 00bh,050h,0ffh,0fch,066h,0c8h,07fh,0f8h,01eh,0d0h,01fh,0f0h,002h,0a0h,01fh,0e8h	; 9d60  .P..f...........
	defb 009h,080h,00fh,0fch,005h,028h,007h,0fch,003h,048h,00fh,0eeh,005h,044h,007h,0c7h	; 9d70  .....(...H...D..
	defb 002h,002h,007h,0e7h,002h,0c2h,00fh,0e2h,004h,080h,00fh,0f0h,005h,0a0h,007h,0f0h	; 9d80  ................
	defb 002h,0a0h,007h,0f8h,002h,0b0h,003h,0f8h,000h,090h,007h,0fch,002h,0a8h,007h,0fch	; 9d90  ................
	defb 001h,028h,00fh,0bch,007h,018h,007h,09ch,001h,008h,00fh,038h,004h,010h,00fh,03ch	; 9da0  .(.........8...<
	defb 006h,018h,01eh,038h,008h,010h,00eh,01ch,004h,008h,01ch,01ch,008h,008h,038h,01ch	; 9db0  ...8..........8.
	defb 010h,008h,038h,018h,010h,000h,07ch,03eh,020h,010h,03eh,07fh,01ch,02eh,000h,000h	; 9dc0  ..8...|> .>.....
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 9dd0  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,01fh,0c0h	; 9de0  ................
	defb 000h,000h,000h,000h,07fh,0f8h,000h,01fh,0c0h,000h,0ffh,0fch,000h,07eh,0b8h,001h	; 9df0  .............~..
	defb 0ffh,0feh,000h,0d3h,0c4h,001h,0ffh,0ffh,000h,0adh,0feh,003h,0ffh,0feh,000h,072h	; 9e00  ...............r
	defb 030h,00fh,0ffh,03fh,003h,004h,01eh,01fh,0dfh,09eh,00ch,08bh,000h,01fh,0ffh,0c0h	; 9e10  0..?............
	defb 002h,05fh,080h,03fh,0ffh,080h,019h,071h,000h,01fh,0ffh,0c0h,005h,0ech,080h,007h	; 9e20  ._.?...q........
	defb 0ffh,080h,003h,0ddh,000h,003h,0ffh,0c0h,001h,092h,080h,007h,0ffh,080h,003h,075h	; 9e30  ...............u
	defb 000h,00fh,0ffh,000h,004h,0c6h,000h,007h,0feh,000h,002h,0d0h,000h,00fh,0f0h,000h	; 9e40  ................
	defb 005h,0a0h,000h,00fh,0e0h,000h,003h,000h,000h,01fh,0e0h,000h,00eh,0c0h,000h,00fh	; 9e50  ................
	defb 0f0h,000h,004h,0e0h,000h,00fh,0f8h,000h,005h,010h,000h,005h,0fch,000h,000h,0b0h	; 9e60  ................
	defb 000h,000h,0feh,000h,000h,04ch,000h,000h,07fh,000h,000h,036h,000h,000h,03fh,000h	; 9e70  .....L.....6..?.
	defb 000h,008h,000h,000h,00fh,080h,000h,007h,000h,000h,00fh,080h,000h,003h,000h,000h	; 9e80  ................
	defb 01fh,000h,000h,00eh,000h,000h,01eh,000h,000h,00ch,000h,000h,03ch,000h,000h,000h	; 9e90  ............<...
	defb 000h,000h,078h,000h,000h,030h,000h,000h,0f0h,000h,000h,060h,000h,000h,0e0h,000h	; 9ea0  ..x..0.....`....
	defb 000h,040h,000h,001h,0f0h,000h,000h,080h,000h,000h,0f8h,000h,000h,070h,000h,000h	; 9eb0  .@...........p..
	defb 000h,000h,000h,001h,0c0h,000h,000h,007h,0f0h,001h,0c0h,00fh,0f8h,007h,0f0h,00fh	; 9ec0  ................
	defb 0f8h,007h,0f0h,01fh,0fch,00fh,0f8h,00fh,0f8h,003h,0e0h,00fh,0f8h,005h,0d0h,01fh	; 9ed0  ................
	defb 0fch,00ah,028h,01fh,0fch,006h,030h,03fh,0feh,011h,044h,07fh,0ffh,025h,052h,07fh	; 9ee0  ..(...0?..D..%R.
	defb 0ffh,02ah,02ah,07fh,0ffh,025h,052h,07fh,0ffh,031h,046h,07fh,0ffh,024h,012h,07fh	; 9ef0  .**..%R..1F..$..
	defb 0ffh,023h,062h,07fh,0ffh,034h,096h,03fh,0feh,011h,044h,017h,0f4h,002h,0a0h,00fh	; 9f00  .#b..4.?..D.....
	defb 0f8h,007h,0f0h,00fh,0f8h,007h,070h,00fh,0f8h,007h,070h,01fh,0fch,00bh,068h,01fh	; 9f10  ......p...p...h.
	defb 07ch,00eh,038h,01fh,07ch,00eh,038h,01eh,07ch,00ch,038h,03eh,03eh,01ch,01ch,01eh	; 9f20  |.8.|.8.|.8>>...
	defb 03ch,00ch,018h,03eh,03eh,014h,014h,01ch,01ch,008h,008h,038h,00eh,010h,004h,03ch	; 9f30  <..>>......8...<
	defb 01eh,018h,00ch,03ch,01eh,018h,00ch,018h,00ch,000h,000h,038h,00eh,010h,004h,038h	; 9f40  ...<.......8...8
	defb 00eh,010h,004h,038h,00eh,010h,004h,038h,00eh,000h,000h,07ch,01fh,028h,00ah,00fh	; 9f50  ...8...8...|.(..
	defb 0f8h,000h,000h,000h,000h,001h,0c0h,000h,000h,007h,0f0h,001h,0c0h,00fh,0f8h,006h	; 9f60  ................
	defb 0b0h,00fh,0f8h,005h,0d0h,01fh,0fch,00fh,0f8h,00fh,0f8h,005h,050h,01fh,0fch,002h	; 9f70  ............P...
	defb 0a0h,03fh,0feh,019h,0cch,01fh,0fch,004h,010h,01fh,0fch,00bh,068h,03fh,0feh,016h	; 9f80  .?..........h?..
	defb 0b4h,07fh,0ffh,02bh,06ah,07fh,0ffh,024h,092h,07fh,0ffh,02ah,02ah,07fh,0ffh,034h	; 9f90  ...+j..$...**..4
	defb 096h,07fh,0ffh,033h,066h,03fh,0feh,015h,0d4h,03fh,0feh,011h,044h,03fh,0feh,012h	; 9fa0  ...3f?...?..D?..
	defb 0a4h,03fh,0feh,013h,0e4h,07fh,0ffh,027h,0f2h,07fh,0ffh,026h,0b2h,03fh,0feh,00fh	; 9fb0  .?.....'...&.?..
	defb 078h,01fh,07ch,00ch,018h,01fh,07ch,00eh,038h,01fh,07ch,00eh,038h,03eh,03eh,018h	; 9fc0  x.|...|.8.|.8>>.
	defb 01ch,03eh,03eh,014h,014h,01ch,01ch,008h,008h,03eh,03eh,01ch,01ch,03ch,01eh,018h	; 9fd0  .>>......>>..<..
	defb 00ch,01ch,01ch,008h,008h,038h,00eh,010h,004h,01ch,01ch,008h,008h,038h,00eh,010h	; 9fe0  .....8.......8..
	defb 004h,038h,00eh,010h,004h,038h,00eh,010h,004h,038h,00eh,000h,000h,07ch,01fh,028h	; 9ff0  .8...8...8...|.(
	defb 00ah,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; a000  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; a010  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; a020  ................
	defb 000h,000h,000h,07fh,000h,000h,000h,000h,001h,0ffh,0e0h,000h,07fh,000h,003h,0ffh	; a030  ................
	defb 0f0h,001h,0fah,0e0h,007h,0ffh,0f8h,003h,04fh,010h,007h,0ffh,0fch,002h,0b7h,0f8h	; a040  ........O.......
	defb 00fh,0ffh,0f8h,001h,0c8h,0c0h,03fh,0fch,0fch,00ch,010h,078h,07fh,07eh,078h,032h	; a050  ......?....x.~x2
	defb 02ch,000h,07fh,0ffh,000h,009h,07eh,000h,0ffh,0feh,000h,065h,0e4h,000h,07fh,0ffh	; a060  ,.....~....e....
	defb 000h,017h,0dah,000h,01fh,0ffh,000h,00fh,0bah,000h,00fh,0feh,000h,007h,0b4h,000h	; a070  ................
	defb 01fh,0f6h,040h,00bh,060h,000h,00fh,0ffh,0e0h,005h,066h,040h,01fh,0ffh,0c0h,00eh	; a080  ..@.`.....f@....
	defb 0b1h,080h,03fh,0ffh,080h,019h,05ch,000h,03fh,05fh,0c0h,01ah,006h,080h,03fh,087h	; a090  ..?...\.?_....?.
	defb 0c0h,01dh,001h,000h,01fh,0c1h,0e0h,00dh,080h,0c0h,00fh,0f0h,0c0h,006h,0c0h,000h	; a0a0  ................
	defb 007h,0f8h,000h,001h,030h,000h,007h,0fch,000h,002h,0c8h,000h,003h,0feh,000h,001h	; a0b0  ....0...........
	defb 034h,000h,001h,0feh,000h,000h,0dch,000h,001h,0ffh,000h,000h,0a6h,000h,007h,0efh	; a0c0  4...............
	defb 000h,001h,0c6h,000h,01fh,0c7h,080h,006h,083h,000h,07fh,087h,080h,01ah,003h,000h	; a0d0  ................
	defb 0fah,003h,0c0h,070h,001h,080h,07ch,001h,0f0h,020h,000h,080h,03eh,000h,0f8h,01ch	; a0e0  ...p..|.. ..>...
	defb 000h,070h,0ffh,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; a0f0  .p..............
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; a100  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,01fh,0c0h	; a110  ................
	defb 000h,000h,000h,000h,07fh,0f8h,000h,01fh,0c0h,000h,0ffh,0fch,000h,07eh,0b8h,001h	; a120  .............~..
	defb 0ffh,0feh,000h,0d3h,0c4h,001h,0ffh,0ffh,000h,0adh,0feh,003h,0ffh,0feh,000h,072h	; a130  ...............r
	defb 030h,00fh,0ffh,03fh,003h,004h,01eh,01fh,0dfh,09eh,00ch,08bh,000h,01fh,0ffh,0c0h	; a140  0..?............
	defb 002h,05fh,080h,03fh,0ffh,080h,019h,071h,000h,01fh,0ffh,0c0h,005h,0ech,080h,007h	; a150  ._.?...q........
	defb 0ffh,080h,003h,0ddh,000h,003h,0ffh,0c0h,001h,0d2h,080h,007h,0ffh,080h,003h,035h	; a160  ...............5
	defb 000h,003h,0ffh,000h,001h,066h,000h,007h,0feh,000h,002h,0b0h,000h,00fh,0fch,000h	; a170  .....f..........
	defb 006h,058h,000h,00fh,0dfh,000h,006h,084h,000h,007h,0ffh,080h,003h,045h,000h,007h	; a180  .X...........E..
	defb 0ffh,0c0h,003h,072h,080h,003h,0feh,080h,000h,0b8h,000h,000h,0ffh,080h,000h,04eh	; a190  ...r...........N
	defb 000h,000h,07fh,0c0h,000h,013h,080h,000h,01fh,0c0h,000h,00ch,080h,000h,00fh,0e0h	; a1a0  ................
	defb 000h,003h,0c0h,000h,007h,0c0h,000h,002h,080h,000h,00fh,080h,000h,006h,000h,000h	; a1b0  ................
	defb 01fh,080h,000h,001h,000h,000h,03fh,000h,000h,01ch,000h,000h,07ch,000h,000h,038h	; a1c0  ......?.....|..8
	defb 000h,000h,0f8h,000h,000h,060h,000h,001h,0f0h,000h,000h,080h,000h,000h,0f8h,000h	; a1d0  .....`..........
	defb 000h,070h,000h,0f8h,000h,01fh,0c0h,000h,000h,000h,000h,07fh,0f8h,000h,01fh,0c0h	; a1e0  .p..............
	defb 000h,0ffh,0fch,000h,07eh,0b8h,001h,0ffh,0feh,000h,0d3h,0c4h,001h,0ffh,0ffh,000h	; a1f0  ....~...........
	defb 0adh,0feh,000h,0ffh,0feh,000h,072h,0b0h,001h,0ffh,0bfh,000h,004h,01eh,003h,0dfh	; a200  ......r.........
	defb 0deh,001h,089h,080h,003h,0ffh,0e0h,000h,04bh,0c0h,007h,0ffh,0c0h,003h,02eh,000h	; a210  ........K.......
	defb 003h,0ffh,0e0h,000h,0b9h,040h,003h,0ffh,0c0h,000h,05ah,080h,007h,0ffh,0e0h,003h	; a220  .....@....Z.....
	defb 036h,040h,003h,0ffh,0c0h,000h,0f6h,080h,000h,0ffh,080h,000h,016h,000h,000h,0ffh	; a230  6@..............
	defb 000h,000h,04ah,000h,000h,07fh,080h,000h,03bh,000h,000h,03fh,080h,000h,001h,000h	; a240  ..J.....;..?....
	defb 000h,07fh,080h,000h,03dh,000h,000h,07fh,0c0h,000h,030h,080h,000h,07fh,0c0h,000h	; a250  ....=.....0.....
	defb 02eh,080h,000h,03fh,0c0h,000h,012h,080h,000h,03fh,0e0h,000h,016h,040h,000h,03fh	; a260  ...?.....?...@.?
	defb 0c0h,000h,016h,080h,000h,07fh,0c0h,000h,024h,080h,000h,07eh,080h,000h,02ch,000h	; a270  ........$..~..,.
	defb 000h,07eh,000h,000h,02ch,000h,000h,07ch,000h,000h,028h,000h,000h,0f8h,000h,000h	; a280  .~..,..|..(.....
	defb 070h,000h,000h,078h,000h,000h,030h,000h,000h,0f8h,000h,000h,050h,000h,000h,0f0h	; a290  p..x..0.....P...
	defb 000h,000h,060h,000h,000h,0e0h,000h,000h,040h,000h,000h,070h,000h,000h,020h,000h	; a2a0  ..`.....@..p.. .
	defb 000h,070h,000h,000h,020h,000h,000h,0e0h,000h,000h,040h,000h,001h,0e0h,000h,000h	; a2b0  .p.. .....@.....
	defb 080h,000h,000h,0f0h,000h,000h,060h,000h,000h,078h,000h,000h,010h,000h,000h,010h	; a2c0  ......`..x......
	defb 000h,000h,000h,000h,0f8h,000h,0feh,000h,000h,000h,000h,003h,0ffh,0c0h,000h,0feh	; a2d0  ................
	defb 000h,007h,0ffh,0e0h,003h,0f5h,0c0h,00fh,0ffh,0f0h,006h,09eh,020h,00fh,0ffh,0f8h	; a2e0  ............ ...
	defb 005h,06fh,0f0h,007h,0ffh,0f0h,003h,095h,080h,00fh,0fdh,0f8h,000h,020h,0f0h,01eh	; a2f0  .o........... ..
	defb 0feh,0f0h,00ch,04ch,000h,01fh,0ffh,000h,002h,05eh,000h,03fh,0feh,000h,019h,070h	; a300  ...L.....^.?...p
	defb 000h,01fh,0ffh,000h,005h,0cah,000h,01fh,0feh,000h,002h,0d4h,000h,03fh,0ffh,000h	; a310  .............?..
	defb 019h,0b2h,000h,01fh,0feh,000h,007h,0b4h,000h,007h,0f4h,000h,000h,060h,000h,007h	; a320  .............`..
	defb 0f8h,000h,002h,0d0h,000h,003h,0f8h,000h,000h,0d0h,000h,003h,0f0h,000h,001h,080h	; a330  ................
	defb 000h,003h,0f0h,000h,001h,0a0h,000h,003h,0e8h,000h,001h,000h,000h,00fh,0fch,000h	; a340  ................
	defb 003h,068h,000h,01fh,0feh,000h,00ch,094h,000h,00dh,0ffh,000h,000h,0b6h,000h,000h	; a350  .h..............
	defb 0ffh,080h,000h,059h,000h,000h,07fh,0c0h,000h,02ah,080h,000h,03fh,0c0h,000h,015h	; a360  ...Y.....*..?...
	defb 080h,000h,01fh,0e0h,000h,00ah,0c0h,000h,01fh,0e0h,000h,00eh,0c0h,000h,00fh,0e0h	; a370  ................
	defb 000h,006h,080h,000h,007h,0f0h,000h,002h,060h,000h,00eh,0e0h,000h,004h,040h,000h	; a380  ........`.....@.
	defb 00fh,070h,000h,006h,020h,000h,00eh,070h,000h,004h,020h,000h,007h,038h,000h,002h	; a390  .p.. ..p.. ..8..
	defb 010h,000h,007h,07eh,000h,002h,028h,000h,00fh,02fh,000h,002h,006h,000h,01eh,006h	; a3a0  ...~..(../......
	defb 000h,00ch,000h,000h,00fh,080h,000h,002h,000h,000h,003h,0c0h,000h,001h,080h,000h	; a3b0  ................
	defb 001h,080h,000h,000h,000h,003h,003h,0f8h,000h,000h,000h,000h,00fh,0ffh,000h,003h	; a3c0  ................
	defb 0f8h,000h,01fh,0ffh,080h,00fh,0d7h,000h,03fh,0ffh,0c0h,01ah,078h,080h,03fh,0ffh	; a3d0  ........?...x.?.
	defb 0e0h,015h,0bfh,0c0h,01fh,0ffh,0c0h,00eh,056h,000h,00fh,0d7h,0e0h,000h,083h,0c0h	; a3e0  ........V.......
	defb 001h,0c3h,0c0h,000h,080h,000h,080h,003h,0f8h,000h,000h,000h,000h,00fh,0ffh,000h	; a3f0  ................
	defb 003h,0f8h,000h,01fh,0ffh,0c0h,00fh,0d7h,000h,03fh,0ffh,0e0h,01ah,078h,0c0h,03fh	; a400  .........?...x.?
	defb 0ffh,0c0h,015h,0bfh,080h,01fh,0ffh,080h,00eh,05eh,000h,00fh,0dfh,0c0h,000h,087h	; a410  .........^......
	defb 000h,001h,0c7h,0e0h,000h,081h,0c0h,000h,081h,0c0h,000h,000h,000h,0feh,007h,0f0h	; a420  ................
	defb 000h,000h,00fh,0f8h,007h,0f0h,01fh,0fch,00fh,028h,01fh,0fch,00eh,0d0h,01fh,0feh	; a430  .........(......
	defb 00fh,03ch,00fh,0ffh,007h,0fah,007h,0feh,000h,0f4h,003h,0ffh,001h,00ah,001h,00eh	; a440  .<..............
	defb 000h,004h,000h,004h,000h,000h,000h,000h,003h,0ffh,001h,00ah,000h,000h,001h,00eh	; a450  ................
	defb 000h,004h,000h,000h,000h,004h,000h,000h,000h,000h,000h,003h,0f0h,000h,000h,00fh	; a460  ................
	defb 0fch,003h,0f0h,01fh,0feh,00fh,0b4h,03fh,0feh,014h,0f8h,01fh,0ffh,00bh,0deh,03fh	; a470  .......?.......?
	defb 0feh,01dh,0bch,01fh,0ffh,00fh,01eh,00fh,0feh,000h,080h,000h,00ah,000h,01fh,00ah	; a480  ................
	defb 03fh,00ah,07fh,036h,07fh,036h,07fh,02eh,0feh,06ch,0feh,06ch,0feh,07ch,0ffh,07ah	; a490  ?..6.6...l.l.|.z
	defb 0ffh,076h,07fh,036h,07fh,032h,07eh,024h,03eh,01ch,01ch,000h,000h,000h,07fh,080h	; a4a0  .v.6.2~$>.......
	defb 000h,000h,000h,000h,000h,000h,0ffh,0f0h,000h,000h,07fh,080h,000h,001h,0ffh,0fch	; a4b0  ................
	defb 000h,000h,0d7h,070h,000h,001h,0ffh,0feh,000h,000h,0abh,0cch,000h,000h,0ffh,0fch	; a4c0  ...p............
	defb 000h,000h,06dh,070h,000h,003h,06fh,0f0h,000h,000h,003h,0e0h,000h,00fh,08fh,0f8h	; a4d0  ..mp..o.........
	defb 040h,003h,004h,030h,000h,01fh,0dfh,0bdh,0f0h,00ch,08bh,018h,040h,01fh,0ffh,0dfh	; a4e0  @..0........@...
	defb 0f8h,002h,05fh,081h,0b0h,03fh,0ffh,08fh,0fch,019h,079h,007h,068h,01fh,0ffh,0c7h	; a4f0  .._..?....y.h...
	defb 0fch,005h,0f6h,081h,0e8h,007h,0ffh,0c7h,0feh,003h,0eeh,083h,0b4h,003h,0ffh,087h	; a500  ................
	defb 0fch,001h,0edh,002h,0f8h,007h,0fdh,09fh,0f8h,002h,0d8h,005h,010h,003h,0ffh,0ffh	; a510  ................
	defb 0f0h,001h,059h,097h,0e0h,007h,0ffh,0ffh,0f0h,003h,0ach,06ah,060h,00fh,0ffh,0efh	; a520  ..Y........j`...
	defb 0e0h,006h,057h,007h,0c0h,00fh,0d7h,0ffh,0c0h,006h,081h,0aah,080h,00fh,0e1h,0ffh	; a530  ..W.............
	defb 0c0h,007h,040h,04dh,080h,007h,0f0h,07fh,080h,003h,060h,036h,000h,003h,0fch,03fh	; a540  ..@M......`6...?
	defb 000h,001h,0b0h,006h,000h,001h,0feh,00eh,000h,000h,04ch,004h,000h,008h,07fh,01eh	; a550  ..........L.....
	defb 000h,000h,032h,00ch,000h,01eh,0ffh,08fh,000h,008h,00dh,002h,000h,01fh,0ffh,082h	; a560  ..2.............
	defb 000h,00eh,0e7h,000h,000h,03fh,0ffh,0c0h,000h,013h,05dh,080h,000h,073h,05fh,080h	; a570  .....?....]..s_.
	defb 000h,020h,00fh,000h,000h,000h,07eh,000h,000h,000h,000h,000h,000h,000h,0ffh,0c0h	; a580  . ....~.........
	defb 000h,000h,07eh,000h,000h,001h,0ffh,0e0h,000h,000h,0d7h,0c0h,000h,001h,0ffh,0f8h	; a590  ..~.............
	defb 000h,000h,0abh,060h,000h,000h,0ffh,0fch,000h,000h,06dh,0d8h,000h,003h,06fh,0feh	; a5a0  ...`......m...o.
	defb 000h,000h,003h,0e0h,000h,00fh,08fh,0ffh,000h,003h,004h,07eh,000h,01fh,0dfh,0feh	; a5b0  ...........~....
	defb 000h,00ch,08bh,010h,000h,01fh,0ffh,0dfh,080h,002h,05fh,08ch,000h,03fh,0ffh,0bfh	; a5c0  .........._..?..
	defb 0c0h,019h,079h,01bh,080h,01fh,0ffh,0dfh,0e0h,005h,0f6h,08fh,040h,007h,0ffh,0ffh	; a5d0  ..y.........@...
	defb 0e0h,003h,0eeh,095h,0c0h,003h,0ffh,0bfh,0e0h,001h,0edh,01fh,040h,007h,0fdh,0ffh	; a5e0  ............@...
	defb 0c0h,002h,0d8h,02bh,080h,003h,0ffh,0efh,080h,001h,059h,0c0h,000h,007h,0ffh,0ffh	; a5f0  ...+......Y.....
	defb 080h,003h,0ach,027h,000h,00fh,0ffh,0ffh,0c0h,006h,053h,0cah,080h,00fh,0d3h,0ffh	; a600  ...'......S.....
	defb 0e0h,006h,080h,032h,040h,00fh,0e0h,03fh,0c0h,007h,040h,00eh,080h,007h,0f0h,01fh	; a610  ...2@..?..@.....
	defb 0e0h,003h,060h,009h,0c0h,003h,0fch,00fh,0c0h,001h,0b0h,006h,000h,001h,0feh,00fh	; a620  ..`.............
	defb 0c0h,000h,04ch,006h,080h,008h,07fh,007h,0e0h,000h,032h,001h,000h,01eh,0ffh,081h	; a630  ..L.......2.....
	defb 0f0h,008h,00dh,000h,060h,01fh,0ffh,081h,0e0h,00eh,0e7h,000h,0c0h,03fh,0ffh,0c0h	; a640  ....`........?..
	defb 0c0h,013h,05dh,080h,000h,073h,05fh,080h,000h,020h,00fh,000h,000h,000h,000h,000h	; a650  ..]..s_.. ......
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; a660  ................
	defb 000h,000h,000h,000h,000h,000h,000h,001h,098h,000h,000h,000h,000h,000h,000h,000h	; a670  ................
	defb 000h,000h,000h,007h,0fch,0feh,000h,000h,000h,001h,098h,000h,000h,000h,000h,00fh	; a680  ................
	defb 0fdh,0ffh,0c0h,000h,000h,006h,048h,0feh,000h,000h,000h,007h,0ffh,0ffh,0e0h,000h	; a690  ......H.........
	defb 000h,001h,025h,0f5h,0c0h,000h,000h,043h,0ffh,0ffh,0f0h,000h,000h,000h,0ach,09eh	; a6a0  ..%....C........
	defb 020h,000h,000h,0f7h,0ffh,0ffh,0f8h,000h,000h,042h,0feh,06fh,0f0h,000h,001h,0ffh	; a6b0   ........B.o....
	defb 0ffh,0ffh,0f0h,000h,000h,0b7h,0ffh,091h,080h,000h,003h,0ffh,0ffh,0f1h,0f8h,000h	; a6c0  ................
	defb 001h,0dbh,0f1h,0a0h,0f0h,000h,003h,0ffh,0ffh,0e0h,0f0h,000h,001h,05bh,08eh,0c0h	; a6d0  .............[..
	defb 000h,000h,003h,0ffh,0ffh,0e0h,000h,000h,001h,06ah,07eh,0c0h,000h,000h,003h,0ffh	; a6e0  .........j~.....
	defb 0ffh,0c0h,000h,000h,000h,0aah,0f1h,080h,000h,000h,007h,0fbh,0ffh,0c0h,000h,000h	; a6f0  ................
	defb 002h,0b0h,0cah,080h,000h,000h,007h,0fch,0ffh,0e0h,000h,000h,002h,058h,065h,040h	; a700  .............Xe@
	defb 000h,004h,00fh,0feh,0f5h,0e0h,000h,000h,005h,02ch,060h,0c0h,000h,00fh,0ffh,0bfh	; a710  .........,`.....
	defb 078h,0e0h,000h,004h,00bh,016h,030h,040h,000h,01fh,0ffh,0ffh,0b8h,07ch,000h,00dh	; a720  x.....0@.....|..
	defb 0eah,029h,010h,020h,000h,07fh,0ffh,0ffh,09fh,03eh,000h,011h,011h,0ebh,008h,01ch	; a730  .). .....>......
	defb 000h,0f1h,0ffh,0ffh,00fh,09ch,000h,060h,0aeh,0eeh,007h,000h,000h,000h,000h,001h	; a740  .......`........
	defb 098h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,007h,0fch,0feh,000h,000h	; a750  ................
	defb 000h,001h,098h,000h,000h,000h,000h,00fh,0fdh,0ffh,0c0h,000h,000h,006h,048h,0feh	; a760  ..............H.
	defb 000h,000h,000h,007h,0ffh,0ffh,0e0h,000h,000h,001h,025h,0f5h,0c0h,000h,000h,003h	; a770  ..........%.....
	defb 0ffh,0ffh,0f0h,000h,000h,000h,0ech,09eh,020h,000h,000h,077h,0ffh,0ffh,0f8h,000h	; a780  ........ ..w....
	defb 000h,002h,0feh,06fh,0f0h,000h,000h,0ffh,0ffh,0ffh,0f0h,000h,000h,076h,0ffh,091h	; a790  ...o.........v..
	defb 080h,000h,001h,0ffh,0ffh,0f1h,0f8h,000h,000h,0dah,07bh,0a0h,0f0h,000h,003h,0ffh	; a7a0  ..........{.....
	defb 0ffh,0e0h,0f0h,000h,001h,05ah,0b0h,0c0h,000h,000h,003h,0ffh,0ffh,0e0h,000h,000h	; a7b0  .....Z..........
	defb 001h,0aah,056h,0c0h,000h,000h,003h,0ffh,0ffh,0c0h,000h,000h,001h,0aah,0aeh,080h	; a7c0  ..V.............
	defb 000h,000h,001h,0feh,0bfh,080h,000h,000h,000h,0b4h,00ch,000h,000h,000h,001h,0fch	; a7d0  ................
	defb 03fh,080h,000h,000h,000h,0d0h,01dh,000h,000h,000h,001h,0f8h,03fh,000h,000h,000h	; a7e0  ?...........?...
	defb 000h,0d0h,01ah,000h,000h,000h,001h,0f8h,07eh,000h,000h,000h,000h,0d0h,034h,000h	; a7f0  ........~.....4.
	defb 000h,000h,000h,0f8h,03ch,000h,000h,000h,000h,050h,018h,000h,000h,000h,002h,0f8h	; a800  ....<....P......
	defb 01eh,000h,000h,000h,000h,050h,00ch,000h,000h,001h,01fh,0f8h,00fh,000h,000h,000h	; a810  .....P..........
	defb 002h,0d0h,006h,000h,000h,00bh,0ffh,0f8h,007h,0e0h,000h,001h,01eh,0d0h,001h,000h	; a820  ................
	defb 000h,01fh,0ffh,0f0h,001h,0f0h,000h,00ah,0eeh,0e0h,000h,0e0h,000h,0e7h,0feh,01eh	; a830  ................
	defb 0ffh,0e0h,003h,060h,00ch,053h,080h,003h,0ffh,0dfh,0ffh,0f0h,000h,0feh,006h,055h	; a840  ...`.S.........U
	defb 0e0h,000h,0ffh,0ffh,0ffh,0f8h,000h,061h,0d3h,066h,070h,000h,07fh,0ffh,0ffh,0fch	; a850  .......a.fp.....
	defb 000h,01ch,069h,0bah,0b8h,000h,01fh,0ffh,0ffh,0feh,000h,00fh,076h,0dch,0ach,000h	; a860  ..i.........v...
	defb 00fh,0ffh,0ffh,0feh,000h,001h,0abh,065h,074h,000h,001h,0ffh,0ffh,07fh,000h,000h	; a870  .......et.......
	defb 057h,07ah,03ah,000h,000h,07fh,0ffh,0ffh,000h,000h,028h,0bbh,03ah,000h,000h,02bh	; a880  Wz:.......(.:..+
	defb 0ffh,0feh,000h,000h,001h,057h,034h,000h,000h,001h,0ffh,03fh,000h,000h,000h,0aah	; a890  .....W4....?....
	defb 016h,000h,000h,000h,0beh,03fh,000h,000h,000h,014h,016h,000h,000h,000h,014h,03eh	; a8a0  .....?.........>
	defb 000h,000h,000h,000h,014h,000h,000h,000h,000h,014h,000h,000h,000h,000h,000h,000h	; a8b0  ................
	defb 000h,0ffh,0ffh,000h,000h,0ffh,0ffh,030h,080h,0cfh,07fh,079h,0c0h,0b6h,0bfh,030h	; a8c0  .......0...y...0
	defb 080h,0cfh,07fh,000h,006h,0ffh,0f9h,001h,08fh,0feh,076h,00bh,0c6h,0f5h,0b9h,01dh	; a8d0  ..........v.....
	defb 080h,0eah,07fh,008h,000h,0f7h,0ffh,000h,000h,0ffh,0ffh,000h,000h,0ffh,0ffh,000h	; a8e0  ................
	defb 00ch,0ffh,0f3h,000h,01eh,0ffh,0edh,060h,08ch,09fh,073h,0f1h,0c0h,06eh,0bfh,060h	; a8f0  .......`..s..n.`
	defb 080h,09fh,07fh,000h,0c0h,0ffh,03fh,001h,0e0h,0feh,0dfh,020h,0cch,0dfh,033h,070h	; a900  ......?.... ..3p
	defb 01eh,0afh,0edh,020h,02ch,0dfh,0d3h,000h,070h,0ffh,0afh,000h,020h,0ffh,0dfh,018h	; a910  ... ,...p... ...
	defb 000h,0e7h,0ffh,03ch,000h,0dbh,0ffh,018h,030h,0e7h,0cfh,000h,078h,0ffh,0b7h,000h	; a920  ...<....0...x...
	defb 030h,0ffh,0cfh,000h,000h,0ffh,0ffh,001h,080h,0feh,07fh,023h,0c0h,0ddh,0bfh,071h	; a930  0..........#...q
	defb 080h,0aeh,07fh,020h,000h,0dfh,0ffh,000h,006h,0ffh,0f9h,018h,00fh,0e7h,0f6h,03ch	; a940  ... ...........<
	defb 006h,0dbh,0f9h,018h,000h,0e7h,0ffh,000h,000h,0ffh,0ffh,000h,000h,0ffh,0ffh,000h	; a950  ................
	defb 000h,0ffh,0ffh,000h,000h,0ffh,0ffh,000h,004h,0ffh,0fbh,000h,00eh,0ffh,0f5h,010h	; a960  ................
	defb 004h,0efh,0fbh,038h,080h,0d7h,07fh,011h,0c0h,0eeh,0bfh,000h,080h,0ffh,07fh,020h	; a970  ...8........... 
	defb 022h,0dfh,0ddh,070h,077h,0afh,0aah,020h,022h,0dfh,0ddh,002h,000h,0fdh,0ffh,007h	; a980  "..pw.. ".......
	defb 000h,0fah,0ffh,002h,000h,0fdh,0ffh,000h,004h,0ffh,0fbh,020h,00eh,0dfh,0f5h,070h	; a990  ........... ...p
	defb 004h,0afh,0fbh,020h,040h,0dfh,0bfh,000h,0e0h,0ffh,05fh,008h,040h,0f7h,0bfh,01ch	; a9a0  ... @....._.@...
	defb 002h,0ebh,0fdh,008h,007h,0f7h,0fah,000h,002h,0ffh,0fdh,000h,000h,0ffh,0ffh,000h	; a9b0  ................
	defb 040h,0ffh,0bfh,000h,0e0h,0ffh,05fh,000h,040h,0ffh,0bfh,020h,000h,0dfh,0ffh,070h	; a9c0  @....._.@.. ...p
	defb 004h,0afh,0fbh,020h,00eh,0dfh,0f5h,001h,004h,0feh,0fbh,003h,080h,0fdh,07fh,001h	; a9d0  ... ............
	defb 000h,0feh,0ffh,000h,000h,0ffh,0ffh,000h,000h,0ffh,0ffh,000h,080h,0ffh,07fh,001h	; a9e0  ................
	defb 0c0h,0feh,0bfh,000h,080h,0ffh,07fh,000h,000h,0ffh,0ffh,000h,000h,0ffh,0ffh,000h	; a9f0  ................
	defb 000h,0feh,000h,000h,003h,0f5h,0c0h,000h,006h,09eh,020h,000h,005h,06fh,0f0h,000h	; aa00  .......... ..o..
	defb 003h,091h,080h,000h,018h,020h,0f0h,000h,064h,058h,000h,000h,012h,0fch,000h,000h	; aa10  ..... ..dX......
	defb 0cbh,088h,000h,000h,02fh,064h,000h,000h,01eh,0e8h,000h,000h,00fh,070h,01ch,000h	; aa20  ..../d.......p..
	defb 01ah,0bch,036h,000h,01dh,047h,0ech,000h,036h,080h,07dh,000h,02ch,000h,04dh,000h	; aa30  ..6..G..6.}.,.M.
	defb 02ah,000h,072h,000h,036h,000h,02ah,000h,017h,000h,018h,000h,018h,080h,000h,000h	; aa40  *.r.6.*.........
	defb 02dh,080h,000h,000h,032h,060h,000h,000h,029h,0b0h,000h,000h,050h,040h,000h,000h	; aa50  -...2`..)...P@..
	defb 050h,038h,000h,000h,0a0h,008h,000h,000h,060h,000h,000h,000h,080h,00eh,000h,001h	; aa60  P8......`.......
	defb 0c0h,004h,000h,000h,080h,002h,000h,001h,000h,002h,000h,001h,000h,002h,000h,002h	; aa70  ................
	defb 000h,001h,040h,001h,0c0h,002h,000h,072h,0eeh,0eeh,0eeh,0eeh,0eeh,0eeh,08eh,08ch	; aa80  ..@....r........
	defb 059h,099h,099h,099h,099h,098h,031h,09bh,09bh,0bbh,0bbh,0bbh,0bbh,0b9h,0d9h,067h	; aa90  Y.....1........g
	defb 0c0h,000h,000h,000h,000h,003h,0e6h,0a7h,0a0h,000h,000h,000h,000h,005h,0e5h,05bh	; aaa0  ...............[
	defb 030h,018h,000h,000h,000h,00ch,0dah,02ch,05ch,0adh,01eh,007h,0f8h,03ah,034h,014h	; aab0  0......,\....:4.
	defb 0e4h,052h,06dh,0bbh,036h,027h,028h,009h,067h,024h,09eh,0ddh,0ech,0e6h,090h,004h	; aac0  .Rm.6'(.g$......
	defb 09bh,099h,03fh,060h,001h,0d9h,020h,002h,0beh,012h,0aah,0afh,0fch,07dh,040h,002h	; aad0  ..?`.. ......}@.
	defb 0bah,020h,000h,000h,01eh,05dh,040h,001h,071h,059h,0efh,0ffh,06eh,08eh,080h,001h	; aae0  . ...]@.qY..n...
	defb 06dh,000h,000h,000h,006h,0b6h,080h,000h,09bh,073h,0dfh,0ffh,0dah,0d9h,000h,000h	; aaf0  m........s......
	defb 00eh,0e7h,0dfh,0ffh,0edh,070h,000h,0f8h,000h,07ch,000h,040h,000h,028h,000h,07ch	; ab00  .....p...|.@.(.|
	defb 000h,0e8h,000h,038h,000h,040h,000h,000h,07fh,000h,000h,000h,000h,001h,0ffh,0e0h	; ab10  ...8.@..........
	defb 000h,07fh,000h,003h,0ffh,0f0h,001h,0fah,0e0h,007h,0ffh,0f8h,003h,04fh,010h,007h	; ab20  .............O..
	defb 0ffh,0fch,002h,0b7h,0f8h,00fh,0ffh,0f8h,001h,0c8h,0c0h,03fh,0fch,0fch,00ch,010h	; ab30  ...........?....
	defb 078h,07fh,07eh,078h,032h,02ch,000h,07fh,0ffh,000h,009h,07eh,000h,0ffh,0feh,000h	; ab40  x.~x2,.....~....
	defb 065h,0c4h,000h,07fh,0ffh,000h,017h,0bah,000h,01fh,0ffh,0c4h,00fh,05eh,000h,00fh	; ab50  e............^..
	defb 0ffh,0feh,007h,02bh,0c4h,01fh,0ffh,0feh,00bh,054h,078h,00fh,0fch,07fh,005h,068h	; ab60  ...+.....Tx....h
	defb 006h,01fh,0f8h,006h,00eh,0a0h,000h,03fh,0e0h,000h,019h,040h,000h,03fh,040h,000h	; ab70  .......?...@.?@.
	defb 01ah,000h,000h,01fh,0a0h,000h,00dh,000h,000h,01fh,0f8h,000h,00dh,0a0h,000h,00fh	; ab80  ................
	defb 0feh,082h,006h,0c8h,000h,007h,0ffh,0c7h,003h,036h,082h,003h,0ffh,0feh,000h,0cbh	; ab90  .........6......
	defb 0c4h,000h,0ffh,0fch,000h,074h,078h,000h,07fh,078h,000h,01ch,000h,000h,01fh,080h	; aba0  .....tx..x......
	defb 000h,007h,000h,000h,007h,0c2h,000h,003h,000h,000h,003h,0f7h,000h,001h,0c2h,000h	; abb0  ................
	defb 001h,0feh,000h,000h,074h,000h,000h,07ch,000h,000h,008h,000h,000h,008h,000h,000h	; abc0  ....t..|........
	defb 000h,017h,040h,000h,000h,000h,000h,000h,000h,03fh,0e0h,000h,000h,017h,040h,000h	; abd0  ..@......?....@.
	defb 000h,01fh,0f0h,000h,000h,00eh,0a0h,000h,000h,03fh,0f8h,060h,000h,01ch,050h,000h	; abe0  .........?.`..P.
	defb 000h,03fh,0fbh,0f0h,000h,01dh,0b0h,060h,000h,07fh,0ffh,0e0h,000h,02dh,093h,080h	; abf0  .?.....`.....-..
	defb 000h,0efh,0ffh,0e0h,000h,046h,0feh,040h,000h,0ffh,0feh,040h,000h,04fh,078h,000h	; ac00  .....F.@...@.Ox.
	defb 000h,07fh,0feh,000h,000h,013h,084h,000h,000h,03fh,0feh,000h,000h,013h,0dch,000h	; ac10  .........?......
	defb 000h,01fh,0ffh,000h,000h,004h,04ah,000h,000h,00eh,0ffh,080h,000h,004h,076h,000h	; ac20  ......J.......v.
	defb 000h,004h,07fh,0c0h,000h,000h,02bh,080h,000h,000h,07fh,0e0h,000h,000h,03dh,080h	; ac30  ......+.......=.
	defb 000h,000h,03fh,0f0h,000h,000h,01eh,0e0h,000h,000h,01fh,0f8h,000h,000h,007h,0b0h	; ac40  ..?.............
	defb 000h,000h,007h,0f8h,000h,000h,001h,0d0h,000h,000h,001h,0feh,000h,000h,000h,078h	; ac50  ...............x
	defb 000h,000h,000h,07fh,000h,000h,000h,016h,000h,000h,000h,01fh,080h,000h,000h,00eh	; ac60  ................
	defb 000h,000h,000h,00fh,0c4h,000h,000h,002h,080h,000h,000h,003h,0eeh,000h,000h,000h	; ac70  ................
	defb 0c4h,000h,000h,000h,0fch,000h,000h,000h,068h,000h,000h,000h,07ch,000h,000h,000h	; ac80  ........h...|...
	defb 028h,000h,000h,000h,038h,000h,000h,000h,010h,000h,028h,000h,000h,000h,000h,000h	; ac90  (...8.....(.....
	defb 000h,000h,000h,000h,07dh,000h,000h,000h,000h,028h,000h,000h,000h,000h,0ffh,080h	; aca0  ....}....(......
	defb 000h,000h,000h,055h,000h,000h,000h,001h,0ffh,0c0h,000h,000h,000h,0ebh,080h,000h	; acb0  ...U............
	defb 000h,001h,0ffh,0f0h,000h,000h,000h,0fdh,040h,000h,000h,001h,0ffh,0feh,000h,000h	; acc0  ........@.......
	defb 000h,0c7h,0b0h,000h,000h,000h,0ffh,0ffh,0c0h,002h,000h,05bh,06eh,000h,000h,000h	; acd0  ...........[n...
	defb 0ffh,0ffh,0f8h,007h,000h,05dh,0afh,0c0h,002h,000h,0ffh,0ffh,0feh,087h,000h,056h	; ace0  .....].........V
	defb 071h,0f8h,002h,001h,0ffh,0ffh,0ffh,0dfh,000h,0a7h,09eh,03eh,082h,001h,0ffh,0ffh	; acf0  q..........>....
	defb 0ffh,0feh,000h,0a8h,0f5h,0fbh,0dch,003h,000h,000h,000h,00fh,0c0h,003h,000h,01fh	; ad00  ................
	defb 0e0h,00fh,0c0h,03fh,0f0h,01fh,0e0h,03fh,0f0h,01fh,0a0h,03fh,0f8h,01fh,0f0h,01fh	; ad10  ...?...?...?....
	defb 0f0h,00eh,0c0h,00fh,0f8h,001h,030h,003h,0b0h,001h,000h,007h,0c0h,003h,080h,007h	; ad20  ......0.........
	defb 0e0h,003h,040h,007h,0f0h,002h,0a0h,00fh,0f0h,006h,0c0h,00fh,0f8h,007h,030h,007h	; ad30  ..@...........0.
	defb 0f0h,003h,0c0h,007h,0c0h,003h,080h,00fh,0e0h,007h,040h,007h,0f0h,001h,040h,00fh	; ad40  ..........@...@.
	defb 0f8h,006h,0b0h,007h,0f0h,003h,060h,000h,000h,000h,000h,003h,000h,000h,000h,00fh	; ad50  ......`.........
	defb 0c0h,003h,000h,01fh,0e0h,00fh,0c0h,03fh,0f0h,01fh,0e0h,03fh,0f0h,01fh,0a0h,03fh	; ad60  .......?...?...?
	defb 0f8h,01fh,0f0h,01fh,0f0h,00eh,0c0h,00fh,0f8h,001h,030h,003h,0b0h,001h,000h,007h	; ad70  ..........0.....
	defb 0c0h,003h,080h,007h,0e0h,003h,040h,00fh,0f0h,006h,0a0h,007h,0f0h,001h,0a0h,00fh	; ad80  ......@.........
	defb 0e0h,006h,040h,007h,0c0h,003h,080h,007h,0e0h,001h,0c0h,00fh,0e0h,006h,080h,01eh	; ad90  ..@.............
	defb 0f0h,00ch,060h,00fh,0e0h,006h,0c0h,034h,000h,000h,000h,07eh,004h,034h,000h,0ffh	; ada0  ..`....4...~.4..
	defb 05eh,05ah,004h,0ffh,0ffh,076h,05ah,0ffh,0ffh,05ch,0f6h,0ffh,0feh,06bh,0a8h,0ffh	; adb0  ^Z...vZ..\...k..
	defb 0ffh,05dh,076h,07fh,0ffh,029h,0aah,039h,0feh,010h,0d8h,003h,0c0h,000h,000h,007h	; adc0  .]v..).9........
	defb 0e0h,003h,0c0h,00fh,0f0h,007h,060h,01fh,0f8h,00dh,0b0h,01fh,0f8h,00fh,050h,01fh	; add0  ......`.......P.
	defb 0f8h,00fh,090h,00fh,0f0h,003h,060h,00fh,0e0h,005h,0c0h,007h,0c0h,001h,080h,007h	; ade0  ......`.........
	defb 0e0h,003h,080h,007h,0f0h,003h,060h,007h,0f0h,003h,060h,00fh,0e0h,004h,0c0h,007h	; adf0  ......`...`.....
	defb 0c0h,001h,080h,001h,080h,000h,000h,005h,040h,007h,0c0h,003h,000h,003h,000h,000h	; ae00  ........@.......
	defb 000h,00fh,070h,000h,000h,01fh,0f8h,00fh,070h,03fh,0fch,000h,0f8h,07fh,0feh,03fh	; ae10  ..p.....p?.....?
	defb 0fch,07fh,0ffh,03fh,0feh,03fh,0ffh,010h,01eh,01fh,0feh,00fh,0e0h,00fh,0e0h,000h	; ae20  ...?.?..........
	defb 000h,004h,000h,000h,000h,02eh,000h,004h,000h,07fh,000h,024h,000h,07fh,080h,015h	; ae30  ...........$....
	defb 000h,0ffh,0c0h,05ch,080h,07fh,0e0h,02dh,040h,07fh,0e0h,019h,040h,0ffh,0c0h,07ah	; ae40  ...\...-@...@..z
	defb 080h,07eh,0e0h,004h,040h,07fh,040h,02ah,000h,03fh,080h,015h,000h,017h,0c0h,003h	; ae50  .~..@.@*.?......
	defb 080h,00fh,0e0h,006h,0c0h,00fh,0e0h,006h,0c0h,00fh,0f0h,007h,060h,007h,0f0h,000h	; ae60  ............`...
	defb 0a0h,007h,0f8h,003h,0b0h,003h,0f8h,001h,050h,007h,0fch,002h,0d8h,007h,0f8h,001h	; ae70  ........P.......
	defb 060h,00fh,0fch,006h,068h,01fh,0feh,00ah,064h,00fh,0fch,004h,0f8h,005h,0f8h,000h	; ae80  `...h...d.......
	defb 0f0h,001h,0f0h,000h,0e0h,003h,0f8h,001h,0d0h,003h,0f8h,001h,0d0h,003h,0f8h,001h	; ae90  ................
	defb 0b0h,003h,0f8h,001h,090h,007h,0bch,001h,008h,00fh,0fch,007h,038h,004h,000h,000h	; aea0  ............8...
	defb 000h,02eh,000h,004h,000h,07fh,000h,024h,000h,07fh,080h,015h,000h,0ffh,0c0h,05ch	; aeb0  .......$.......\
	defb 080h,07fh,0e0h,02dh,040h,07fh,0e0h,019h,040h,0ffh,0c0h,07ah,080h,07eh,0e0h,004h	; aec0  ...-@...@..z.~..
	defb 040h,07fh,040h,02ah,000h,03fh,080h,015h,000h,017h,0c0h,003h,080h,00fh,0e0h,006h	; aed0  @.@*.?..........
	defb 0c0h,00fh,0e0h,006h,0c0h,00fh,0f0h,007h,060h,007h,0f0h,001h,060h,007h,0f0h,003h	; aee0  ........`...`...
	defb 060h,003h,0f0h,000h,0c0h,003h,0f8h,001h,050h,001h,0fch,000h,0d8h,001h,0feh,000h	; aef0  `.......P.......
	defb 094h,003h,0feh,001h,0b4h,001h,0feh,000h,07ch,000h,07ch,000h,038h,000h,07ch,000h	; af00  ........|.|.8.|.
	defb 038h,000h,0f8h,000h,070h,000h,0f8h,000h,070h,000h,0f0h,000h,060h,000h,078h,000h	; af10  8...p...p...`.x.
	defb 030h,000h,0f8h,000h,030h,001h,0f0h,000h,0c0h,004h,000h,000h,000h,02eh,000h,004h	; af20  0...0...........
	defb 000h,07fh,000h,024h,000h,07fh,080h,015h,000h,0ffh,0c0h,05ch,080h,07fh,0e0h,02dh	; af30  ...$.......\...-
	defb 040h,07fh,0e0h,019h,040h,0ffh,0c0h,07ah,080h,07eh,0e0h,004h,040h,07fh,040h,02ah	; af40  @...@..z.~..@.@*
	defb 000h,03fh,080h,015h,000h,017h,0c0h,003h,080h,00fh,0e0h,006h,0c0h,00fh,0e0h,006h	; af50  .?..............
	defb 0c0h,00fh,0e0h,005h,0c0h,00fh,0f0h,005h,0a0h,007h,0f0h,001h,0a0h,007h,0f0h,003h	; af60  ................
	defb 060h,00fh,0f8h,002h,0f0h,01fh,0fch,00eh,0d8h,00fh,0fch,004h,0d8h,01ch,0fch,008h	; af70  `...............
	defb 068h,009h,0fch,000h,078h,003h,0f8h,001h,0b0h,003h,0f8h,001h,070h,007h,0f8h,003h	; af80  h...x.......p...
	defb 070h,007h,0f0h,003h,060h,003h,0f8h,001h,030h,003h,0fch,001h,088h,003h,0deh,000h	; af90  p...`...0.......
	defb 084h,007h,0bch,003h,018h,003h,080h,000h,000h,087h,0c3h,003h,080h,0cfh,0e7h,084h	; afa0  ................
	defb 043h,0ffh,0ffh,0c9h,027h,0ffh,0ffh,0d2h,097h,0ffh,0ffh,0a5h,04bh,0ffh,0ffh,04ah	; afb0  C...'.......K..J
	defb 0a5h,0ffh,0ffh,040h,005h,0ffh,0ffh,05fh,0f5h,0ffh,0ffh,04fh,0e5h,0ffh,0ffh,0a7h	; afc0  ...@..._...O....
	defb 0cbh,0ffh,0ffh,0d3h,097h,0ffh,0ffh,0c8h,027h,0cfh,0e7h,084h,043h,087h,0c3h,003h	; afd0  ........'...C...
	defb 080h,003h,080h,000h,000h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; afe0  ................
	defb 0ffh,0ffh,0ffh,000h,000h,0ffh,0ffh,07fh,0feh,0ffh,0ffh,0bfh,0fdh,0ffh,0feh,0cfh	; aff0  ................
	defb 0f2h,0ffh,0ffh,0b7h,0edh,0cfh,0f3h,04bh,0d2h,087h,0e1h,085h,0a1h,083h,0c1h,082h	; b000  .......K........
	defb 041h,083h,081h,082h,081h,083h,081h,082h,081h,083h,083h,082h,082h,0c3h,087h,042h	; b010  A..............B
	defb 085h,0e3h,08eh,0a2h,08ah,073h,09ch,052h,094h,03bh,0b8h,02ah,0a8h,03fh,0fch,026h	; b020  .....s.R.;.*.?.&
	defb 0d4h,07fh,0eeh,05ah,0aah,0e7h,0c7h,0a4h,045h,0c3h,083h,042h,082h,083h,081h,082h	; b030  ...Z....E..B....
	defb 081h,083h,081h,082h,081h,083h,081h,082h,081h,083h,081h,082h,081h,083h,081h,082h	; b040  ................
	defb 081h,083h,083h,082h,082h,0c3h,087h,042h,085h,0e3h,08fh,0a2h,08bh,07fh,0feh,05eh	; b050  .......B.......^
	defb 0f6h,03fh,0fch,022h,08ch,007h,080h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b060  .?."............
	defb 000h,000h,000h,01fh,0c0h,000h,01fh,0fch,000h,000h,007h,080h,000h,000h,000h,000h	; b070  ................
	defb 000h,07fh,0ffh,0ffh,0ffh,0ffh,000h,000h,018h,0c0h,000h,01fh,0fch,000h,000h,0ffh	; b080  ................
	defb 0ffh,0ffh,0ffh,0ffh,080h,000h,067h,07fh,0ffh,0e7h,0c7h,000h,000h,07fh,0ffh,0ffh	; b090  ......g.........
	defb 0ffh,0ffh,0c0h,000h,018h,0c0h,000h,01bh,0bbh,080h,000h,01fh,0c0h,000h,01fh,0ffh	; b0a0  ................
	defb 0c0h,000h,007h,080h,000h,005h,0bdh,080h,000h,007h,080h,000h,007h,0ffh,0e0h,000h	; b0b0  ................
	defb 000h,000h,000h,002h,0deh,0c0h,000h,000h,000h,01eh,007h,0ffh,0e0h,000h,000h,000h	; b0c0  ................
	defb 000h,002h,0deh,0c0h,000h,000h,000h,07fh,007h,0ffh,0f0h,000h,000h,000h,01eh,002h	; b0d0  ................
	defb 0deh,0e0h,000h,000h,001h,0ffh,0ffh,0ffh,0f0h,000h,000h,000h,063h,002h,0dfh,060h	; b0e0  ............c..`
	defb 000h,000h,003h,0ffh,0ffh,0ffh,0f0h,000h,000h,001h,09dh,0fah,0efh,060h,000h,000h	; b0f0  .............`..
	defb 001h,0ffh,0ffh,0ffh,0f0h,000h,000h,000h,063h,002h,070h,0e0h,000h,000h,000h,07fh	; b100  ........c.p.....
	defb 003h,0ffh,0e0h,000h,000h,000h,01eh,001h,0bfh,0c0h,000h,000h,000h,01eh,001h,0bfh	; b110  ................
	defb 0c0h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,003h,0ffh,000h,000h	; b120  ................
	defb 000h,000h,000h,000h,03eh,000h,000h,000h,000h,000h,007h,0ffh,09fh,0c0h,000h,000h	; b130  ....>...........
	defb 000h,003h,080h,000h,000h,000h,000h,000h,00fh,0ffh,0ffh,0e0h,000h,000h,000h,004h	; b140  ................
	defb 0ffh,09fh,0c0h,000h,000h,000h,01fh,0ffh,0ffh,0f0h,000h,000h,000h,00bh,057h,07fh	; b150  ..............W.
	defb 0a0h,000h,000h,000h,03fh,0ffh,0ffh,0f0h,000h,000h,000h,016h,0ach,0ffh,0a0h,000h	; b160  ....?...........
	defb 000h,000h,07fh,0ffh,0ffh,0f0h,000h,000h,000h,02dh,05bh,080h,020h,000h,000h,000h	; b170  .........-[. ...
	defb 0ffh,0ffh,0ffh,0f0h,000h,000h,000h,06ah,0b7h,07fh,0e0h,000h,000h,001h,0ffh,0ffh	; b180  .......j........
	defb 0ffh,0f8h,000h,000h,000h,0e0h,0eeh,0c0h,050h,000h,000h,00fh,0ffh,0ffh,0ffh,0f8h	; b190  ........P.......
	defb 000h,000h,001h,09fh,01dh,0bfh,0d0h,000h,000h,01fh,0ffh,0ffh,0ffh,0f8h,000h,000h	; b1a0  ................
	defb 00ch,07fh,0fbh,078h,030h,07fh,0ffh,0ffh,0ffh,0f0h,03bh,0f1h,0f6h,0c7h,0e0h,03fh	; b1b0  ...x0.....;....?
	defb 0ffh,0ffh,0ffh,0fch,00ch,00eh,04dh,038h,020h,07fh,0ffh,0ffh,0ffh,0feh,037h,0bfh	; b1c0  ......M8 .....7.
	defb 0bah,0feh,0fch,03fh,0ffh,0ffh,0ffh,0feh,018h,07fh,0c1h,0ffh,00ch,07fh,0ffh,0ffh	; b1d0  ...?............
	defb 0ffh,0ffh,026h,0deh,0ebh,07bh,0beh,03fh,0ffh,0ffh,0ffh,0ffh,01ah,0e1h,0e3h,087h	; b1e0  ..&..{.?........
	defb 08eh,07fh,0ffh,0ffh,0ffh,0ffh,025h,0e4h,0f7h,093h,0deh,03fh,0ffh,0ffh,0ffh,0feh	; b1f0  ......%....?....
	defb 01dh,0eeh,0f7h,0bbh,0dch,01fh,0ffh,0ffh,0ffh,0fch,001h,0c4h,0f7h,011h,0c0h,001h	; b200  ................
	defb 0ffh,0f7h,0ffh,0c0h,000h,0d1h,063h,047h,080h,001h,0ffh,0f7h,0ffh,0c0h,000h,0fbh	; b210  ......cG........
	defb 0e3h,0efh,080h,000h,0ffh,0e3h,0ffh,080h,000h,07bh,0c1h,0efh,000h,000h,07fh,0c1h	; b220  .........{......
	defb 0ffh,000h,000h,03fh,080h,0feh,000h,000h,03fh,080h,0feh,000h,000h,00eh,000h,038h	; b230  ...?....?......8
	defb 000h,000h,00eh,000h,038h,000h,000h,000h,000h,000h,000h,07fh,0ffh,0ffh,0ffh,0f0h	; b240  ....8...........
	defb 03bh,0f1h,0f6h,0c7h,0e0h,03fh,0ffh,0ffh,0ffh,0fch,00ch,00eh,04dh,038h,020h,07fh	; b250  ;....?......M8 .
	defb 0ffh,0ffh,0ffh,0feh,037h,0bfh,0bah,0feh,0fch,03fh,0ffh,0ffh,0ffh,0feh,018h,07fh	; b260  ....7....?......
	defb 0c1h,0ffh,00ch,07fh,0ffh,0ffh,0ffh,0ffh,026h,0fdh,0ebh,0f7h,0beh,03fh,0ffh,0ffh	; b270  ........&....?..
	defb 0ffh,0ffh,01ah,0c1h,0e3h,007h,08eh,07fh,0ffh,0ffh,0ffh,0ffh,025h,0e4h,0f7h,093h	; b280  ............%...
	defb 0deh,03fh,0ffh,0ffh,0ffh,0feh,01dh,0eeh,037h,0b8h,0dch,01fh,0ffh,0ffh,0ffh,0fch	; b290  .?......7.......
	defb 001h,0e4h,0f7h,093h,0c0h,001h,0ffh,0f7h,0ffh,0c0h,000h,0e1h,0e3h,087h,080h,001h	; b2a0  ................
	defb 0ffh,0f7h,0ffh,0c0h,000h,0ddh,0e3h,077h,080h,000h,0ffh,0e3h,0ffh,080h,000h,07eh	; b2b0  .......w.......~
	defb 0c1h,0fbh,000h,000h,07fh,0c1h,0ffh,000h,000h,03fh,080h,0feh,000h,000h,03fh,080h	; b2c0  .........?....?.
	defb 0feh,000h,000h,00eh,000h,038h,000h,000h,00eh,000h,038h,000h,000h,000h,000h,000h	; b2d0  .....8....8.....
	defb 000h,07fh,0ffh,0ffh,0ffh,0f0h,03bh,0f1h,0f6h,0c7h,0e0h,03fh,0ffh,0ffh,0ffh,0fch	; b2e0  ......;....?....
	defb 00ch,00eh,04dh,038h,020h,07fh,0ffh,0ffh,0ffh,0feh,037h,0bfh,0bah,0feh,0fch,03fh	; b2f0  ..M8 .....7....?
	defb 0ffh,0ffh,0ffh,0feh,018h,07bh,0c1h,0efh,00ch,07fh,0ffh,0ffh,0ffh,0ffh,026h,0fbh	; b300  .....{........&.
	defb 0ebh,0efh,0beh,03fh,0ffh,0ffh,0ffh,0ffh,01ah,0f1h,0a3h,0c6h,08eh,07fh,0ffh,0ffh	; b310  ...?............
	defb 0ffh,0ffh,025h,084h,076h,011h,0deh,03fh,0ffh,0ffh,0ffh,0feh,01dh,0eeh,0f7h,0bbh	; b320  ..%.v..?........
	defb 0dch,01fh,0ffh,0ffh,0ffh,0fch,001h,0e4h,0f7h,093h,0c0h,001h,0ffh,0f7h,0ffh,0c0h	; b330  ................
	defb 000h,0f1h,0e3h,0c7h,080h,001h,0ffh,0f7h,0ffh,0c0h,000h,0f7h,063h,0ddh,080h,000h	; b340  ............c...
	defb 0ffh,0e3h,0ffh,080h,000h,06fh,0c1h,0bfh,000h,000h,07fh,0c1h,0ffh,000h,000h,03fh	; b350  .....o.........?
	defb 080h,0feh,000h,000h,03fh,080h,0feh,000h,000h,00eh,000h,038h,000h,000h,00eh,000h	; b360  ....?......8....
	defb 038h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b370  8...............
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b380  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b390  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b3a0  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b3b0  ................
	defb 01fh,0e0h,000h,000h,000h,000h,000h,000h,07fh,0f8h,000h,000h,01fh,0e0h,000h,001h	; b3c0  ................
	defb 0ffh,0feh,000h,000h,070h,038h,000h,003h,0f0h,03fh,000h,001h,0c0h,00eh,000h,007h	; b3d0  ....p8...?......
	defb 0f0h,00fh,080h,003h,000h,003h,000h,00fh,0f8h,003h,0c0h,006h,030h,001h,080h,01fh	; b3e0  ............0...
	defb 0f3h,0c1h,0e0h,00ch,0c0h,000h,0c0h,01fh,0c7h,0f1h,0e0h,009h,080h,000h,040h,03fh	; b3f0  ..............@?
	defb 09fh,0fbh,0f0h,019h,000h,001h,060h,03fh,0bfh,0f9h,0f0h,013h,000h,000h,0a0h,07fh	; b400  ......`?........
	defb 0bfh,0fdh,0f8h,033h,000h,000h,0b0h,07bh,0dfh,0f9h,0f8h,030h,080h,000h,0b0h,03ch	; b410  ...3...{...0...<
	defb 08fh,0f0h,0f0h,018h,000h,000h,060h,03ch,000h,000h,0f0h,018h,000h,000h,060h,000h	; b420  ......`<......`.
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b430  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b440  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,00fh,0c0h,000h,000h,000h,000h,000h,000h	; b450  ................
	defb 03fh,0f0h,000h,000h,00fh,0c0h,000h,000h,07fh,0f8h,000h,000h,038h,070h,000h,000h	; b460  ?...........8p..
	defb 0ffh,0fch,000h,000h,067h,098h,000h,000h,0ffh,09ch,000h,000h,068h,008h,000h,001h	; b470  ....g.......h...
	defb 0f8h,01eh,000h,000h,0d0h,00ch,000h,001h,0f8h,00eh,000h,000h,0d0h,004h,000h,003h	; b480  ................
	defb 0d0h,00fh,000h,001h,080h,006h,000h,003h,0e1h,0e7h,000h,001h,080h,002h,000h,007h	; b490  ................
	defb 0f3h,0f7h,080h,003h,020h,003h,000h,007h,0f3h,0f7h,080h,003h,020h,003h,000h,00fh	; b4a0  .... ....... ...
	defb 0f7h,0e3h,0c0h,006h,060h,001h,080h,00fh,0e7h,0e7h,0c0h,006h,040h,001h,080h,01fh	; b4b0  ....`.......@...
	defb 0e7h,0efh,0e0h,00ch,0c0h,004h,0c0h,01fh,0cfh,0efh,0e0h,00ch,080h,004h,0c0h,03fh	; b4c0  ...............?
	defb 08fh,0e7h,0f0h,019h,000h,002h,060h,03fh,0c7h,0e7h,0f0h,019h,080h,002h,060h,03dh	; b4d0  ......`?......`=
	defb 080h,002h,0f0h,018h,000h,000h,060h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b4e0  ......`.........
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b4f0  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b500  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b510  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b520  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b530  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b540  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b550  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b560  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b570  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b580  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b590  ................
	defb 01fh,0e0h,000h,000h,000h,000h,000h,000h,07fh,0f8h,000h,000h,01fh,0e0h,000h,000h	; b5a0  ................
	defb 0ffh,0fch,000h,000h,060h,018h,000h,001h,0f8h,01eh,000h,000h,0c0h,00ch,000h,003h	; b5b0  ....`...........
	defb 0fch,00fh,000h,001h,098h,006h,000h,003h,0f8h,007h,080h,001h,020h,001h,000h,007h	; b5c0  ............ ...
	defb 0f1h,087h,080h,003h,060h,003h,000h,007h,0e3h,0cfh,080h,003h,040h,003h,000h,007h	; b5d0  ....`.......@...
	defb 0f7h,0dfh,080h,003h,020h,00bh,000h,003h,0a7h,09fh,080h,001h,000h,009h,000h,003h	; b5e0  .... ...........
	defb 0cfh,0bfh,000h,001h,080h,016h,000h,003h,0cfh,09fh,000h,001h,080h,006h,000h,001h	; b5f0  ................
	defb 0efh,0deh,000h,000h,0c0h,00ch,000h,001h,0e7h,0deh,000h,000h,0c0h,00ch,000h,001h	; b600  ................
	defb 0e7h,0deh,000h,000h,0c0h,00ch,000h,001h,0f3h,0deh,000h,000h,0c0h,00ch,000h,003h	; b610  ................
	defb 0fbh,0cfh,000h,001h,090h,006h,000h,003h,0f9h,0cfh,000h,001h,090h,006h,000h,007h	; b620  ................
	defb 0b9h,0e7h,080h,003h,010h,003h,000h,007h,0f9h,0e7h,080h,003h,030h,003h,000h,00fh	; b630  ............0...
	defb 073h,0f3h,0c0h,006h,020h,001h,080h,01eh,0f1h,0f1h,0e0h,00ch,060h,000h,0c0h,03ch	; b640  s... .......`..<
	defb 0e0h,000h,0f0h,018h,040h,000h,060h,008h,020h,082h,040h,024h,000h,012h,040h,000h	; b650  ....@.`. .@$..@.
	defb 000h,000h,000h,000h,000h,000h,000h,03ch,0f3h,0cfh,0e4h,0feh,045h,07fh,0e4h,008h	; b660  .......<....E...
	defb 020h,082h,040h,024h,000h,012h,040h,07fh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0feh,024h	; b670   .@$..@........$
	defb 092h,049h,024h,092h,045h,048h,0a4h,0e7h,09eh,079h,03ch,093h,0ffh,048h,0bch,041h	; b680  .I$.EH...y<..H.A
	defb 004h,010h,008h,000h,092h,000h,008h,002h,024h,040h,049h,000h,005h,050h,000h,000h	; b690  ........$@I..P..
	defb 000h,000h,000h,000h,000h,000h,000h,057h,0ffh,0e9h,0ffh,0d2h,04fh,0fah,0a4h,002h	; b6a0  .......W....O...
	defb 024h,040h,049h,000h,005h,050h,000h,0ffh,0ffh,0ffh,0ffh,0ffh,0fdh,0dfh,0feh,054h	; b6b0  $@I..P.........T
	defb 089h,029h,012h,052h,048h,08ah,0a4h,05ch,0b9h,02fh,013h,0dfh,0f8h,08eh,0fch,008h	; b6c0  .).RH..\./......
	defb 010h,002h,000h,084h,0a0h,004h,048h,005h,048h,022h,048h,008h,0a1h,010h,048h,000h	; b6d0  ......H.H"H...H.
	defb 000h,000h,000h,000h,000h,000h,000h,05fh,0feh,0f7h,0feh,0bfh,0f7h,0f8h,0fch,005h	; b6e0  ......._........
	defb 048h,022h,048h,008h,0a1h,010h,048h,0ffh,07fh,0ffh,0ffh,0ffh,0bfh,0ffh,0feh,052h	; b6f0  H"H...H........R
	defb 012h,095h,022h,0a2h,014h,048h,0a4h,072h,01fh,095h,022h,0e2h,01ch,07fh,0a4h,020h	; b700  .."..H.r..".... 
	defb 009h,000h,000h,040h,008h,012h,000h,00bh,000h,000h,000h,01fh,080h,00bh,000h,03fh	; b710  ...@...........?
	defb 0c0h,01bh,080h,07fh,0c0h,037h,000h,07fh,0e0h,02eh,040h,07fh,0f0h,03ch,0a0h,07fh	; b720  .....7....@..<..
	defb 0f8h,039h,0d0h,07fh,0f8h,021h,0d0h,02fh,0fch,006h,0d8h,00fh,0fch,006h,0d8h,00fh	; b730  .9...!./........
	defb 0fch,006h,0d8h,00fh,0f8h,005h,0b0h,007h,0f8h,003h,070h,007h,0f0h,002h,0e0h,007h	; b740  ..........p.....
	defb 0f8h,002h,090h,00eh,09ch,004h,008h,000h,000h,000h,000h,00eh,000h,000h,000h,01fh	; b750  ................
	defb 0c0h,00eh,000h,03fh,0f0h,016h,0c0h,07fh,0f8h,036h,0f0h,07fh,0fch,035h,0b8h,07fh	; b760  ...?.....6...5..
	defb 0fch,02dh,0d8h,07fh,0feh,039h,0dch,07fh,0feh,03ah,0ech,03fh,0feh,013h,06ch,01fh	; b770  .-...9...:.?..l.
	defb 0feh,007h,0ach,007h,0fch,003h,0a8h,003h,0f8h,000h,0a0h,000h,0f0h,000h,020h,000h	; b780  .............. .
	defb 070h,000h,020h,000h,0e0h,000h,040h,00bh,000h,000h,000h,01fh,080h,00bh,000h,03fh	; b790  p. ...@........?
	defb 0c0h,01bh,080h,07fh,0c0h,037h,000h,07fh,0e0h,02eh,040h,07fh,0f0h,03ch,0a0h,07fh	; b7a0  .....7....@..<..
	defb 0f8h,039h,0d0h,07fh,0f8h,021h,0d0h,02fh,0fch,006h,0d8h,00fh,0fch,006h,058h,00fh	; b7b0  .9...!./......X.
	defb 0fch,007h,048h,007h,0fch,003h,0a8h,007h,0f8h,003h,0a0h,00fh,0f0h,005h,0a0h,00fh	; b7c0  ..H.............
	defb 0f8h,004h,0d0h,01ch,0dch,008h,008h,000h,000h,000h,000h,000h,000h,000h,000h,005h	; b7d0  ................
	defb 000h,000h,000h,00fh,080h,005h,000h,01fh,0c0h,00ah,080h,03fh,0e0h,019h,040h,01fh	; b7e0  ...........?..@.
	defb 0e0h,006h,080h,03fh,0f0h,019h,060h,039h,0f8h,010h,0d0h,03bh,0f8h,011h,010h,011h	; b7f0  ...?..`9...;....
	defb 0f0h,000h,060h,003h,0e0h,001h,000h,007h,0f0h,002h,0e0h,003h,0e0h,001h,0c0h,000h	; b800  ..`.............
	defb 000h,000h,000h,005h,000h,000h,000h,00fh,080h,005h,000h,01fh,0c0h,00ah,080h,03fh	; b810  ...............?
	defb 0e0h,019h,040h,01fh,0e0h,006h,080h,03fh,0f0h,019h,060h,039h,0f8h,010h,0d0h,03bh	; b820  ..@....?..`9...;
	defb 0fch,011h,008h,013h,0fch,001h,068h,001h,0feh,000h,024h,001h,0f4h,000h,080h,003h	; b830  ......h...$.....
	defb 0f8h,001h,070h,001h,0f0h,000h,0e0h,005h,000h,000h,000h,00fh,080h,005h,000h,01fh	; b840  ..p.............
	defb 0c0h,00ah,080h,03fh,0e0h,019h,040h,01fh,0e0h,006h,080h,03fh,0f0h,019h,060h,079h	; b850  ...?..@....?..`y
	defb 0f8h,030h,0d0h,033h,0fch,001h,008h,003h,0fch,001h,068h,003h,0eeh,000h,0c4h,007h	; b860  .0.3......h.....
	defb 0c4h,002h,000h,00fh,0e0h,005h,0c0h,007h,0c0h,003h,080h,003h,080h,000h,000h,000h	; b870  ................
	defb 070h,000h,000h,000h,0f8h,000h,070h,001h,0fch,000h,088h,003h,0fch,001h,078h,003h	; b880  p.....p.......x.
	defb 0fch,001h,078h,003h,0fch,001h,078h,001h,0f8h,000h,0f0h,003h,0f0h,001h,040h,003h	; b890  ..x...x.......@.
	defb 0e0h,001h,0c0h,007h,0c0h,002h,000h,00fh,0c0h,005h,080h,007h,0c0h,003h,080h,003h	; b8a0  ................
	defb 080h,000h,000h,070h,000h,0f8h,070h,0fch,048h,07ch,038h,038h,000h,038h,000h,07ch	; b8b0  ...p..p.H|88.8.|
	defb 038h,0feh,044h,07ch,038h,038h,000h,000h,000h,018h,000h,03ch,018h,07eh,010h,0ffh	; b8c0  8.D|88.....<.~..
	defb 042h,07eh,024h,07ch,038h,038h,000h,000h,000h,000h,000h,010h,000h,038h,010h,034h	; b8d0  B~$|88.......8.4
	defb 000h,07eh,024h,03ch,008h,03ch,018h,000h,000h,000h,000h,020h,000h,074h,020h,03eh	; b8e0  .~$<.<..... .t >
	defb 004h,07eh,010h,0ffh,042h,07eh,018h,008h,000h,05eh,008h,0efh,042h,07eh,008h,07fh	; b8f0  .~..B~...^..B~..
	defb 022h,03eh,008h,07eh,024h,03ch,018h,003h,0e0h,001h,0c0h,007h,0c0h,002h,000h,00fh	; b900  ">.~$<..........
	defb 0c0h,006h,080h,007h,0c0h,002h,080h,002h,080h,000h,000h,00fh,0f0h,000h,000h,03fh	; b910  ...............?
	defb 0fch,00fh,0f0h,07fh,0feh,03fh,0fch,0ffh,0ffh,057h,076h,0ffh,0ffh,06ah,0aah,0ffh	; b920  .....?...Wv..j..
	defb 0ffh,055h,056h,0ffh,0ffh,06ah,0aah,07fh,0feh,035h,05ch,03fh,0fch,00fh,0f0h,00fh	; b930  .UV..j...5\?....
	defb 0f0h,000h,000h,007h,0e0h,003h,0c0h,007h,0e0h,002h,040h,00fh,0f0h,007h,0e0h,007h	; b940  ..........@.....
	defb 0e0h,000h,000h,007h,0c0h,002h,080h,003h,0e0h,001h,040h,007h,0c0h,002h,080h,003h	; b950  ..........@.....
	defb 080h,001h,000h,001h,000h,000h,000h,000h,000h,000h,000h,007h,0e0h,000h,000h,01fh	; b960  ................
	defb 0f8h,007h,0e0h,03fh,0fch,01fh,0f8h,07fh,0feh,03eh,0bch,07fh,0feh,035h,054h,07fh	; b970  ...?.....>...5T.
	defb 0feh,02ah,0ach,03fh,0fch,01dh,058h,01fh,0f8h,00fh,0f0h,00fh,0f0h,000h,000h,007h	; b980  .*.?..X.........
	defb 0e0h,003h,0c0h,007h,0e0h,002h,040h,00fh,0f0h,007h,0e0h,007h,0e0h,000h,000h,007h	; b990  ......@.........
	defb 0f0h,002h,0a0h,00fh,0e0h,005h,040h,007h,0c0h,002h,080h,003h,0e0h,001h,040h,007h	; b9a0  ......@.......@.
	defb 0c0h,002h,080h,002h,080h,000h,000h,000h,000h,000h,000h,003h,0c0h,000h,000h,00fh	; b9b0  ................
	defb 0f0h,003h,0c0h,01fh,0f8h,00fh,0f0h,03fh,0fch,01fh,078h,03fh,0fch,01ah,0a8h,03fh	; b9c0  .......?..x?...?
	defb 0fch,01dh,058h,01fh,0f8h,00fh,0f0h,00fh,0f0h,000h,000h,007h,0e0h,003h,0c0h,007h	; b9d0  ..X.............
	defb 0e0h,002h,040h,00fh,0f0h,007h,0e0h,007h,0e0h,000h,000h,007h,0f0h,002h,0a0h,00fh	; b9e0  ..@.............
	defb 0f8h,005h,050h,01fh,0f0h,00ah,0a0h,00fh,0f8h,005h,050h,01fh,0f0h,00ah,0a0h,00fh	; b9f0  ..P.......P.....
	defb 0e0h,005h,040h,007h,0c0h,002h,080h,002h,080h,000h,000h,000h,000h,000h,000h,000h	; ba00  ..@.............
	defb 000h,000h,000h,01eh,000h,000h,000h,03fh,0a0h,01eh,000h,07fh,0f4h,03fh,0a0h,07fh	; ba10  .......?.....?..
	defb 0feh,03fh,054h,07fh,0ffh,03fh,0aah,07fh,0feh,03fh,054h,03fh,0f4h,01eh,0a0h,01eh	; ba20  .?T..?...?T?....
	defb 0a0h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,001h,000h,000h,000h,01fh	; ba30  ................
	defb 0a0h,001h,000h,03fh,0f4h,01ch,0a0h,07fh,0feh,03fh,054h,0ffh,0ffh,07fh,0aah,0ffh	; ba40  ...?.....?T.....
	defb 0feh,07fh,054h,0ffh,0fch,07fh,0a8h,0ffh,0feh,07fh,054h,07fh,0fch,03eh,0a8h,03fh	; ba50  ..T.......T..>.?
	defb 0f8h,01dh,050h,01dh,0d0h,000h,080h,000h,080h,000h,000h,000h,000h,000h,000h,000h	; ba60  ..P.............
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; ba70  ................
	defb 000h,000h,000h,00fh,0e0h,000h,000h,03fh,0f8h,00fh,0e0h,07fh,0fch,03fh,0f8h,0ffh	; ba80  .......?.....?..
	defb 0feh,07fh,0fch,033h,0fch,000h,000h,067h,0feh,0e7h,0ffh,000h,000h,033h,0fch,033h	; ba90  ...3...g.....3.3
	defb 0fch,073h,0feh,000h,000h,019h,0f8h,039h,0fch,000h,000h,00dh,0f0h,01fh,0fch,01fh	; baa0  .s.....9........
	defb 0fch,00dh,0f8h,00fh,0f8h,006h,070h,007h,0f0h,001h,0c0h,001h,0c0h,000h,000h,003h	; bab0  ......p.........
	defb 0a0h,000h,000h,00fh,0f0h,003h,0a0h,01fh,0f8h,00fh,070h,03fh,0f8h,01fh,060h,03fh	; bac0  ..........p?..`?
	defb 0fch,01eh,0d8h,07fh,0fch,03dh,0b8h,07fh,0fch,03dh,0b8h,07fh,0fch,03bh,078h,07fh	; bad0  .....=...=...;x.
	defb 0f8h,036h,0f0h,03fh,0f8h,00dh,0f0h,03fh,0f0h,01bh,0e0h,01fh,0e0h,00bh,080h,00bh	; bae0  .6.?...?........
	defb 080h,000h,000h,001h,080h,000h,000h,007h,0e0h,001h,080h,00fh,0f0h,007h,0e0h,01fh	; baf0  ................
	defb 0f8h,00fh,0f0h,03fh,0fch,01fh,0f8h,03fh,0fch,000h,000h,07fh,0feh,03fh,0fch,03fh	; bb00  ...?...?.....?.?
	defb 0fch,000h,000h,03fh,0fch,01fh,0f8h,01fh,0f8h,00fh,0f0h,00fh,0f0h,007h,0e0h,007h	; bb10  ...?............
	defb 0e0h,001h,080h,001h,080h,000h,000h,003h,080h,000h,000h,00fh,0e0h,003h,080h,01fh	; bb20  ................
	defb 0f0h,00dh,0e0h,03fh,0f8h,016h,0f0h,03fh,0f8h,01bh,070h,07fh,0fch,03bh,078h,07fh	; bb30  ...?...?..p..;x.
	defb 0fch,03dh,0b8h,07fh,0fch,03eh,0d8h,03fh,0fch,01eh,0d8h,03fh,0fch,01fh,068h,01fh	; bb40  .=...>.?...?..h.
	defb 0f8h,00fh,0b0h,00fh,0f0h,003h,0a0h,003h,0a0h,000h,000h,000h,000h,000h,000h,000h	; bb50  ................
	defb 000h,000h,000h,000h,000h,000h,000h,007h,080h,000h,000h,01fh,0e0h,007h,080h,03fh	; bb60  ...............?
	defb 0f0h,01fh,0e0h,07fh,0f8h,03fh,0f0h,0ffh,0fch,07fh,0f8h,0ffh,0fch,040h,008h,07fh	; bb70  .....?.......@..
	defb 0fch,03fh,0f8h,0ffh,0feh,040h,004h,0ffh,0feh,05fh,0f4h,0ffh,0feh,040h,004h,07fh	; bb80  .?...@..._...@..
	defb 0fch,03fh,0f8h,000h,01ch,000h,000h,000h,03eh,000h,01ch,000h,07fh,000h,022h,007h	; bb90  .?......>.....".
	defb 0ffh,000h,02ah,01fh,0ffh,007h,0aah,03fh,0ffh,01fh,0aah,07fh,0ffh,03fh,0aah,0ffh	; bba0  ..*....?.....?..
	defb 0ffh,07fh,0aah,0ffh,0ffh,07ch,02ah,07fh,0ffh,033h,0aah,03fh,0ffh,00fh,0aah,00fh	; bbb0  .....|*..3.?....
	defb 0ffh,000h,02ah,000h,07fh,000h,022h,000h,03eh,000h,01ch,000h,000h,000h,000h,000h	; bbc0  ..*...".>.......
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,007h,080h,000h	; bbd0  ................
	defb 000h,000h,000h,01fh,0e0h,000h,007h,080h,000h,03fh,0f0h,000h,01fh,0e0h,000h,07fh	; bbe0  .........?......
	defb 0f8h,000h,03fh,0f0h,000h,0ffh,0fch,000h,07fh,0f8h,000h,0ffh,0ffh,0f8h,07ch,000h	; bbf0  ..?...........|.
	defb 000h,07fh,0ffh,0fch,033h,0bfh,0f8h,03fh,0ffh,0feh,00fh,040h,004h,00fh,0ffh,0feh	; bc00  ....3..?...@....
	defb 000h,05fh,0f4h,000h,0ffh,0feh,000h,040h,004h,000h,07fh,0fch,000h,03fh,0f8h,01fh	; bc10  ._.....@.....?..
	defb 000h,000h,000h,03fh,080h,01fh,000h,07fh,0c0h,03fh,080h,07fh,0e0h,03fh,0c0h,0ffh	; bc20  ...?.....?...?..
	defb 0e0h,05fh,0c0h,07fh,0e0h,03fh,0c0h,0ffh,0c0h,05eh,080h,07fh,0e0h,02bh,0c0h,03fh	; bc30  ._...?...^...+.?
	defb 0f0h,015h,0e0h,017h,0f8h,003h,0b0h,003h,0f8h,001h,050h,003h,0f8h,001h,030h,001h	; bc40  ..........P...0.
	defb 0f0h,000h,0e0h,000h,0e0h,000h,000h,01fh,000h,000h,000h,03fh,080h,01fh,000h,07fh	; bc50  ...........?....
	defb 0c0h,03fh,080h,07fh,0e0h,03fh,0c0h,0ffh,0e0h,05fh,0c0h,07fh,0e0h,03fh,0c0h,0ffh	; bc60  .?...?..._...?..
	defb 0c0h,05eh,080h,07fh,0e0h,02bh,040h,03fh,0c0h,017h,080h,01fh,0e0h,006h,0c0h,00fh	; bc70  .^...+@?........
	defb 0e0h,005h,040h,00fh,0e0h,004h,040h,007h,0c0h,003h,080h,003h,080h,000h,000h,01fh	; bc80  ..@...@.........
	defb 000h,000h,000h,03fh,080h,01fh,000h,07fh,0c0h,03fh,080h,07fh,0e0h,03fh,0c0h,0ffh	; bc90  ...?.....?...?..
	defb 0e0h,05fh,0c0h,07fh,0e0h,03fh,0c0h,0ffh,0e0h,057h,0c0h,07fh,0c0h,01ch,080h,07fh	; bca0  ._...?...W......
	defb 0c0h,03eh,080h,07fh,080h,036h,000h,07fh,000h,02ah,000h,07fh,000h,022h,000h,03eh	; bcb0  .>...6...*...".>
	defb 000h,01ch,000h,01ch,000h,000h,000h,07ch,000h,000h,000h,0feh,000h,07ch,000h,0ffh	; bcc0  .......|.....|..
	defb 0c0h,066h,000h,0ffh,0e0h,05dh,0c0h,0ffh,0f0h,058h,020h,0ffh,0f8h,057h,0f0h,07fh	; bcd0  .f...]...X ..W..
	defb 0f8h,03bh,0b0h,03fh,0f0h,004h,040h,03fh,0f8h,011h,010h,07ch,000h,000h,000h,0feh	; bce0  .;.?..@?...|....
	defb 000h,07ch,000h,0ffh,0c0h,066h,000h,0ffh,0e0h,05dh,0c0h,0ffh,0f0h,058h,020h,0ffh	; bcf0  .|...f...]...X .
	defb 0f8h,057h,0f0h,07fh,0f8h,03bh,0b0h,03fh,0f0h,004h,040h,01fh,0f0h,00ah,0a0h,07ch	; bd00  .W...;.?..@....|
	defb 000h,000h,000h,0feh,000h,07ch,000h,0ffh,0c0h,066h,000h,0ffh,0e0h,05dh,0c0h,0ffh	; bd10  .....|...f...]..
	defb 0f0h,058h,020h,0ffh,0f8h,057h,0f0h,07fh,0f8h,03bh,0b0h,03fh,0f0h,004h,040h,00eh	; bd20  .X ..W...;.?..@.
	defb 0e0h,004h,040h,001h,040h,000h,000h,007h,0e0h,001h,040h,00fh,0f0h,004h,0a0h,00fh	; bd30  ..@.@.....@.....
	defb 0f0h,005h,040h,01fh,0f8h,008h,090h,01fh,0f0h,00ah,020h,03fh,0f8h,011h,010h,03fh	; bd40  ..@....... ?...?
	defb 0f0h,004h,040h,07fh,0f0h,029h,020h,02fh,0e0h,004h,080h,01fh,0f0h,00ah,020h,03fh	; bd50  ..@..) /...... ?
	defb 0e0h,014h,080h,07fh,0e0h,029h,040h,03fh,0e0h,000h,080h,03fh,0f0h,014h,0a0h,001h	; bd60  .....)@?...?....
	defb 040h,000h,000h,007h,0e0h,001h,040h,00fh,0f0h,004h,0a0h,00fh,0f0h,005h,040h,01fh	; bd70  @.....@.......@.
	defb 0f8h,008h,090h,01fh,0f0h,00ah,020h,03fh,0f8h,011h,010h,03fh,0f0h,004h,040h,07fh	; bd80  ...... ?...?..@.
	defb 0f0h,029h,020h,02fh,0f0h,004h,020h,00fh,0e0h,004h,080h,007h,080h,002h,000h,00fh	; bd90  .) /.. .........
	defb 080h,005h,000h,007h,000h,000h,000h,00fh,080h,005h,000h,001h,040h,000h,000h,007h	; bda0  ............@...
	defb 0e0h,001h,040h,00fh,0f0h,004h,0a0h,00fh,0f0h,005h,040h,01fh,0f8h,008h,090h,01fh	; bdb0  ..@.......@.....
	defb 0f0h,00ah,020h,03fh,0f8h,011h,010h,03fh,0f0h,004h,040h,07fh,0f0h,029h,020h,02fh	; bdc0  .. ?...?..@..) /
	defb 0e0h,004h,040h,01fh,0e0h,009h,040h,01fh,0c0h,004h,000h,03fh,0c0h,012h,080h,07fh	; bdd0  ..@...@....?....
	defb 0c0h,020h,000h,03fh,0e0h,009h,040h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bde0  . .?..@.........
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,0ffh,000h,000h,000h,000h,007h	; bdf0  ................
	defb 0ffh,0e0h,000h,0ffh,000h,01fh,0ffh,0f8h,007h,0ffh,0e0h,03fh,0ffh,0fch,01fh,0ffh	; be00  ...........?....
	defb 0f8h,07fh,0ffh,0feh,03fh,0ffh,0fch,0ffh,0ffh,0ffh,07fh,0ffh,0feh,0ffh,0ffh,0ffh	; be10  ....?...........
	defb 07fh,0ffh,0feh,000h,0e0h,070h,000h,000h,000h,013h,0f1h,0f8h,000h,0e0h,070h,03fh	; be20  .....p........p?
	defb 0fbh,0feh,013h,071h,0f8h,07fh,0f3h,0ffh,027h,0e1h,0f2h,0ffh,0ffh,0ffh,077h,0f3h	; be30  ...q....'.....w.
	defb 0e6h,0ffh,0ffh,0ffh,063h,0fdh,0f6h,07fh,0ffh,0feh,039h,0ffh,0fch,03fh,0ffh,0feh	; be40  ....c.....9..?..
	defb 01fh,0beh,0fch,07fh,0ffh,0ffh,03fh,0bfh,0deh,0ffh,0ffh,0ffh,07fh,07fh,0eeh,000h	; be50  ......?.........
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,004h	; be60  ................
	defb 010h,000h,000h,00eh,0b8h,004h,010h,01fh,0fch,00ah,088h,02fh,0feh,005h,024h,07dh	; be70  .........../..$}
	defb 0feh,028h,050h,0feh,05fh,054h,00ah,002h,0f8h,000h,050h,000h,050h,000h,000h,01fh	; be80  .(P._T....P.P...
	defb 0e0h,000h,000h,03fh,0f0h,01fh,0e0h,07fh,0f8h,02fh,0d0h,0ffh,0fch,057h,0a8h,0ffh	; be90  ...?...../...W..
	defb 0fch,068h,058h,0ffh,0fch,06fh,0d8h,0ffh,0fch,050h,028h,07fh,0f8h,02fh,0d0h,03fh	; bea0  .hX..o...P(../.?
	defb 0f0h,00ah,0a0h,01fh,0f0h,009h,020h,03bh,0b8h,011h,010h,03bh,0b8h,011h,010h,03bh	; beb0  ...... ;...;...;
	defb 0b8h,011h,010h,03bh,0b8h,011h,010h,01fh,0e0h,000h,000h,03fh,0f0h,01fh,0e0h,07fh	; bec0  ...;.......?....
	defb 0f8h,02fh,0d0h,0ffh,0fch,050h,028h,0ffh,0fch,06fh,0d8h,0ffh,0fch,068h,058h,0ffh	; bed0  ./...P(..o...hX.
	defb 0fch,050h,028h,07fh,0f8h,02fh,0d0h,03fh,0f0h,00ah,0a0h,03bh,0b8h,011h,010h,073h	; bee0  .P(../.?...;...s
	defb 0b8h,021h,010h,0e7h,01ch,042h,008h,0e7h,01ch,042h,008h,0e7h,01ch,042h,008h,000h	; bef0  .!...B...B...B..
	defb 000h,000h,000h,01fh,0e0h,000h,000h,03fh,0f0h,01fh,0e0h,07fh,0f8h,028h,050h,0ffh	; bf00  .......?.....(P.
	defb 0fch,057h,0a8h,0ffh,0fch,068h,058h,0ffh,0fch,068h,058h,0ffh,0fch,050h,028h,07fh	; bf10  .W...hX..hX..P(.
	defb 0f8h,02fh,0d0h,03fh,0f8h,011h,010h,073h,09ch,021h,008h,0e7h,01ch,042h,008h,0c7h	; bf20  ./.?...s.!...B..
	defb 00eh,082h,004h,0c7h,00eh,082h,004h,021h,080h,000h,000h,077h,0e8h,021h,080h,03fh	; bf30  .......!...w.!.?
	defb 0feh,016h,0e8h,07fh,0ffh,00bh,0b2h,0ffh,0feh,06eh,0f4h,07fh,0fch,01bh,0d8h,01fh	; bf40  .........n......
	defb 0fch,00fh,078h,03fh,0fch,01dh,0e8h,03fh,0fch,017h,0b8h,07fh,0feh,02eh,0f4h,07fh	; bf50  ..x?...?........
	defb 0feh,027h,0d4h,07fh,0feh,024h,014h,02fh,0feh,004h,094h,00eh,094h,004h,000h,004h	; bf60  .'...$./........
	defb 000h,000h,000h,011h,080h,000h,000h,03fh,0e8h,011h,080h,07fh,0fch,017h,0e8h,0ffh	; bf70  .......?........
	defb 0fch,04fh,0f0h,07fh,0feh,02fh,0f4h,03fh,0ffh,01fh,0fah,03fh,0feh,01fh,0f8h,03fh	; bf80  .O.../.?...?...?
	defb 0fch,01fh,0f8h,03fh,0fch,01fh,0f8h,07fh,0feh,02fh,0f4h,07fh,0feh,027h,0d4h,0efh	; bf90  ...?...../...'..
	defb 0ffh,044h,012h,04fh,0ffh,004h,092h,00eh,092h,004h,000h,004h,000h,000h,000h,021h	; bfa0  .D.O...........!
	defb 088h,000h,000h,077h,0feh,021h,088h,03fh,0ffh,016h,0eah,03fh,0ffh,00bh,0b2h,07fh	; bfb0  ...w.!.?...?....
	defb 0feh,02eh,0f4h,0ffh,0fch,05bh,0d8h,05fh,0fch,00fh,078h,03fh,0fch,01dh,0e8h,03fh	; bfc0  .....[._..x?...?
	defb 0fch,017h,0b8h,07fh,0feh,02eh,0f4h,0efh,0feh,047h,0d4h,0efh,0feh,044h,014h,05fh	; bfd0  .........G...D._
	defb 0fch,009h,028h,01dh,0fch,008h,048h,008h,048h,000h,000h,000h,000h,000h,000h,000h	; bfe0  ..(...H.H.......
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bff0  ................
	defb 000h,000h,000h,000h,000h,001h,098h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; c000  ................
	defb 000h,007h,0fch,0feh,000h,000h,000h,001h,098h,000h,000h,000h,000h,00fh,0fdh,0ffh	; c010  ................
	defb 0c0h,000h,000h,006h,048h,0feh,000h,000h,000h,007h,0ffh,0ffh,0e0h,000h,000h,001h	; c020  ....H...........
	defb 025h,0f5h,0c0h,000h,000h,043h,0ffh,0ffh,0f0h,000h,000h,000h,0ach,09eh,020h,000h	; c030  %....C........ .
	defb 000h,0f7h,0ffh,0ffh,0f8h,000h,000h,042h,0feh,06fh,0f0h,000h,001h,0ffh,0ffh,0ffh	; c040  .......B.o......
	defb 0f0h,000h,000h,0b6h,0ffh,091h,080h,000h,003h,0ffh,0ffh,0f1h,0f8h,000h,001h,0dah	; c050  ................
	defb 079h,0a0h,0f0h,000h,003h,0ffh,0ffh,0e0h,0f0h,000h,001h,05ah,0b6h,0c0h,000h,000h	; c060  y..........Z....
	defb 003h,0ffh,0ffh,0e0h,000h,000h,001h,06ah,056h,0c0h,000h,000h,007h,0ffh,0ffh,0c0h	; c070  .......jV.......
	defb 000h,000h,003h,04ah,0a6h,080h,000h,000h,007h,0fah,0bfh,080h,000h,000h,002h,0c0h	; c080  ...J............
	defb 006h,000h,000h,000h,007h,0fch,07eh,000h,000h,000h,002h,098h,034h,000h,000h,000h	; c090  ......~.....4...
	defb 007h,0feh,07fh,080h,000h,000h,002h,094h,036h,000h,000h,000h,01fh,0bfh,03fh,0e0h	; c0a0  ........6.....?.
	defb 000h,000h,005h,01ah,011h,080h,000h,008h,0ffh,0ffh,09dh,0fch,000h,000h,015h,00dh	; c0b0  ................
	defb 008h,060h,000h,05fh,0ffh,0ffh,09fh,07eh,000h,008h,0f5h,065h,008h,01ch,000h,0ffh	; c0c0  .`._...~...e....
	defb 0ffh,0ffh,00fh,09ch,000h,057h,076h,0f6h,007h,000h,000h,01fh,0ffh,01fh,0ffh,087h	; c0d0  .....Wv.........
	defb 080h,003h,080h,00eh,033h,000h,000h,03fh,0ffh,0efh,0ffh,0cfh,0e0h,01ch,0ffh,001h	; c0e0  ....3..?........
	defb 088h,087h,080h,01ch,0ffh,0ffh,0ffh,0dfh,0f0h,000h,038h,0e8h,0d4h,08bh,0e0h,000h	; c0f0  ..........8.....
	defb 03fh,0ffh,0ffh,0ffh,0f8h,000h,007h,016h,063h,04ch,0f0h,000h,007h,0ffh,0ffh,0ffh	; c100  ?.......cL......
	defb 0fch,000h,000h,0e6h,0bch,0d5h,038h,000h,000h,0ffh,0ffh,0ffh,0feh,000h,000h,03ah	; c110  ......8........:
	defb 0cfh,039h,05ch,000h,000h,03fh,0ffh,0ffh,0feh,000h,000h,00ah,0b3h,0cah,070h,000h	; c120  .9\..?........p.
	defb 000h,00fh,0ffh,0ffh,0ffh,000h,000h,002h,0bdh,0ech,0b2h,000h,000h,003h,0ffh,0ffh	; c130  ................
	defb 0ffh,000h,000h,000h,0beh,0eeh,03ah,000h,000h,000h,0bfh,0ffh,07eh,000h,000h,000h	; c140  ......:.....~...
	defb 00dh,00eh,034h,000h,000h,000h,00fh,0feh,03fh,000h,000h,000h,003h,09ch,016h,000h	; c150  ..4.....?.......
	defb 000h,000h,003h,0feh,03eh,000h,000h,000h,001h,054h,014h,000h,000h,000h,001h,07ch	; c160  ....>....T.....|
	defb 014h,000h,000h,000h,000h,028h,000h,065h,07bh,0efh,000h,000h,000h,0ffh,0ffh,0ffh	; c170  .....(.e{.......
	defb 065h,07bh,0efh,0ffh,0ffh,0ffh,052h,0bdh,0f7h,07fh,0ffh,0ffh,029h,05eh,0fbh,03fh	; c180  e{....R.....)^.?
	defb 0ffh,0ffh,014h,0afh,07dh,01fh,0ffh,0ffh,00ah,000h,000h,00fh,0ffh,0ffh,005h,02ah	; c190  ....}..........*
	defb 0fdh,007h,0ffh,0feh,002h,095h,07ah,007h,0ffh,0fch,002h,04ah,0f4h,00fh,0ffh,0f9h	; c1a0  ......z....J....
	defb 005h,0a5h,068h,01eh,0ffh,0f2h,00ah,052h,0d0h,03ch,07fh,0e5h,014h,029h,0a0h,078h	; c1b0  ..h....R.<...).x
	defb 03fh,0cah,028h,015h,040h,0f0h,01fh,095h,050h,00bh,080h,0e0h,01fh,0aah,060h,00bh	; c1c0  ?.(.@...P.....`.
	defb 080h,000h,01fh,095h,000h,00dh,080h,03fh,0ffh,0f8h,01fh,0fch,0d0h,03fh,0ffh,0fch	; c1d0  .......?.....?..
	defb 000h,000h,000h,07fh,0ffh,0feh,033h,0ffh,0fch,0ffh,0ffh,0ffh,067h,0ffh,0feh,07fh	; c1e0  ......3.....g...
	defb 0ffh,0feh,000h,000h,000h,0ffh,0ffh,0ffh,067h,0ffh,0feh,07fh,0ffh,0feh,000h,000h	; c1f0  ........g.......
	defb 000h,07fh,0ffh,0feh,033h,0ffh,0fch,03fh,0ffh,0fch,000h,000h,000h,02ch,000h,07eh	; c200  ....3..?.....,.~
	defb 02ch,07fh,05eh,07fh,02eh,07fh,05eh,07fh,02eh,03eh,014h,03ch,000h,07eh,02ch,07fh	; c210  ,.^...^..>.<.~,.
	defb 056h,07eh,058h,07fh,05ah,07fh,05ah,07fh,05ah,07fh,04ah,07eh,054h,07fh,05ah,07eh	; c220  V~X.Z.Z.Z.J~T.Z~
	defb 05ch,07fh,04eh,07fh,056h,07fh,05ah,07eh,05ch,07fh,04eh,07fh,056h,07fh,05ah,030h	; c230  \.N.V.Z~\.N.V.Z0
	defb 070h,000h,007h,000h,000h,070h,00ch,07dh,0feh,000h,03fh,0e0h,003h,0feh,03eh,0feh	; c240  p....p.}..?...>.
	defb 0ffh,080h,0bfh,0f8h,00bh,0ffh,07fh,007h,07fh,0c1h,05fh,0fch,015h,0feh,0e0h,03bh	; c250  .........._....;
	defb 09fh,0e2h,0bfh,0feh,02bh,0f9h,0dch,07dh,0efh,0edh,05fh,0feh,0d5h,0f7h,0beh,07eh	; c260  ....+..}.._....~
	defb 0f7h,0d6h,0afh,0fdh,06ah,0efh,07eh,0ffh,07bh,0afh,057h,0fah,0f5h,05eh,0ffh,0ffh	; c270  ....j.~.{.W..^..
	defb 0bch,057h,080h,005h,078h,03dh,0ffh,07fh,0bfh,080h,0ffh,0f8h,00fh,0fdh,0feh,0beh	; c280  .W..x=..........
	defb 0bfh,0ffh,0ffh,0ffh,0ffh,0fdh,07dh,055h,07fh,0ffh,0ffh,0ffh,0ffh,0feh,0aah,02ah	; c290  ......}U.......*
	defb 0fah,0aah,0aah,0aah,0aah,09fh,054h,015h,0f0h,000h,000h,000h,000h,00fh,0a8h,003h	; c2a0  ......T.........
	defb 0c0h,000h,000h,000h,000h,003h,0c0h,07fh,0fdh,0ffh,0bfh,0feh,0bfh,0fah,000h,05fh	; c2b0  ..............._
	defb 0fdh,0bfh,0f4h,000h,02fh,0fdh,0bfh,0eah,000h,057h,0fdh,09fh,0d5h,000h,0abh,0f9h	; c2c0  ..../....W......
	defb 09fh,0bbh,099h,0ddh,0f9h,08fh,076h,03ch,06eh,0f1h,082h,0ech,0adh,037h,041h,085h	; c2d0  ......v<n....7A.
	defb 0d9h,02ch,09bh,0a1h,088h,0b2h,081h,04dh,011h,090h,065h,042h,0a6h,009h,0ach,0cah	; c2e0  .,.....M..eB....
	defb 0a5h,053h,035h,085h,0e0h,000h,007h,0a1h,003h,0ffh,0ffh,0ffh,0c0h,038h,000h,0bah	; c2f0  .S5..........8..
	defb 000h,038h,077h,0f9h,055h,03fh,0dch,0ach,00ch,0bah,060h,06ah,05bh,0f6h,054h,0dfh	; c300  .8w.U?....`j[.T.
	defb 0b4h,0b4h,00bh,029h,0a0h,05ah,069h,045h,093h,045h,02ch,051h,0c2h,0c6h,08bh,094h	; c310  ...).ZiE.E,Q....
	defb 0e5h,0cdh,07dh,017h,04eh,0a5h,0ceh,082h,02eh,0aah,04dh,0e6h,07ch,077h,054h,016h	; c320  ..}.N.....M.|wT.
	defb 0f0h,000h,03bh,0a8h,02eh,0fch,038h,0edh,0b4h,017h,07ch,03fh,0edh,0bah,02bh,0b8h	; c330  ..;...8...|?..+.
	defb 01fh,0edh,0a6h,015h,0c0h,005h,05bh,05eh,010h,010h,010h,010h,010h,05ch,000h,000h	; c340  ......[^.....\..

; ======================================================================
; CODIGO 0xc350..0xc3e7  (151 bytes)
; ======================================================================


pinta_una_figura:		; El dibujo B en DE; el cuerpo del monstruo va en sprites
	call pinta_el_dibujo		;c350   ; B, en DE, con el color C
	bit 6,a		;c353   ; bit 6 de A?
	ret nz			;c355   ; sale de pinta_una_figura si no es cero: B, en DE, con el color C
	push af			;c356   ; guarda A y banderas: hace falta para otra cosa (que clase de sala es)
	push bc			;c357   ; guarda BC: hace falta para otra cosa (que clase de sala es)
	push hl			;c358   ; guarda HL: hace falta para otra cosa (que clase de sala es)
	ld c,a			;c359
	ld a,(0d73ch)		;c35a   ; que clase de sala es
	and a			;c35d   ; es cero? (que clase de sala es)
	jp nz,la_pinta_en_la_copia		;c35e   ; no: las demas
	ld a,h			;c361
	cp 002h		;c362   ; 2?
	jr z,la_pinta_en_la_copia		;c364   ; si: las demas
	ld a,b			;c366
	cp 011h		;c367   ; 0x11?
	jr nc,la_pinta_en_la_copia		;c369   ; no: las demas
	cp 00ah		;c36b   ; 0x0A?
	jr c,pinta_una_figura_1		;c36d   ; si: adelante, a 0xC380
	cp 00eh		;c36f   ; 0x0E?
	jr z,la_pinta_en_la_copia		;c371   ; si: las demas
	jr nc,pinta_una_figura_1		;c373   ; no: adelante, a 0xC380
	ld a,008h		;c375   ; 8, para el alto del dibujo
	ld (0d645h),a		;c377   ; guarda el alto del dibujo
	ld a,h			;c37a
	ld hl,0c4f0h		;c37b
	jr pinta_una_figura_4		;c37e   ; adelante, a 0xC396
pinta_una_figura_1:
	cp 003h		;c380   ; 3?
	jr nc,pinta_una_figura_2		;c382   ; no: adelante, a 0xC385: el alto del dibujo
	inc d			;c384
pinta_una_figura_2:
	cp 006h		;c385   ; 6?
	jr nz,pinta_una_figura_3		;c387   ; no: adelante, a 0xC392: dos
	ld a,020h		;c389   ; 0x20, para el alto del dibujo
	ld (0d645h),a		;c38b   ; guarda el alto del dibujo
	ld a,d			;c38e
	add a,008h		;c38f   ; A + 8
	ld d,a			;c391
pinta_una_figura_3:
	ld a,h			;c392
	ld hl,0c4e9h		;c393   ; dos
pinta_una_figura_4:
	and a			;c396   ; mira si A es cero
	ld a,00eh		;c397
	jr nz,pinta_una_figura_5		;c399   ; no: adelante, a 0xC39D
	or 080h		;c39b   ; A, con los bits de 0x80 puestos
pinta_una_figura_5:
	push af			;c39d   ; guarda A y banderas: hace falta para otra cosa
	inc hl			;c39e   ; HL al byte siguiente de dos
	bit 7,a		;c39f   ; bit 7 de A?
	ld a,e			;c3a1
	jr z,pinta_una_figura_6		;c3a2   ; si: adelante, a 0xC3A6
	sub 0e0h		;c3a4   ; A - 0xE0
pinta_una_figura_6:
	ld (hl),a			;c3a6   ; lo guarda en dos
	dec hl			;c3a7   ; HL, al byte de antes de dos
	dec d			;c3a8
	ld (hl),d			;c3a9   ; guarda D en dos
	inc hl			;c3aa   ; HL al byte siguiente de dos
	inc hl			;c3ab   ; HL al byte siguiente de dos
	push hl			;c3ac   ; guarda HL: hace falta para otra cosa (que dibujo de la VRAM lleva cada postura)
	ld hl,0c4c7h		;c3ad   ; que dibujo de la VRAM lleva cada postura
	bit 7,c		;c3b0   ; bit 7 de C?
	jr z,pinta_una_figura_7		;c3b2   ; no: adelante, a 0xC3B7
	ld hl,0c4d8h		;c3b4   ; lo mismo, del reves
pinta_una_figura_7:
	ld a,l			;c3b7   ; lo mismo, del reves, byte bajo, a A
	add a,b			;c3b8   ; lo mismo, del reves, byte bajo + B
	ld l,a			;c3b9
	ld a,(hl)			;c3ba   ; lee el byte que toca
	pop hl			;c3bb   ; HL otra vez, como en 0xC3AC
	ld (hl),a			;c3bc   ; lo guarda donde apunta HL
	inc hl			;c3bd   ; HL al byte siguiente, que es el que toca
	pop af			;c3be   ; A y banderas otra vez: el ancho del dibujo
	ld (hl),a			;c3bf   ; lo guarda donde apunta HL
	inc hl			;c3c0   ; HL al byte siguiente, que es el que toca
	ld a,(0d644h)		;c3c1   ; el ancho del dibujo
	ld (hl),a			;c3c4   ; lo guarda donde apunta HL: el ancho del dibujo
	inc hl			;c3c5   ; HL al byte siguiente, para la proxima
	ld a,b			;c3c6
	cp 003h		;c3c7   ; 3?
	ld a,004h		;c3c9
	jr c,pinta_una_figura_8		;c3cb   ; si: adelante, a 0xC3D7
	ld a,(0d645h)		;c3cd   ; el alto del dibujo
	dec a			;c3d0   ; el alto del dibujo - 1
	and 0f8h		;c3d1   ; el alto del dibujo: solo los bits de 0xF8
	rrca			;c3d3   ; el alto del dibujo: gira a la derecha
	rrca			;c3d4   ; el alto del dibujo: gira a la derecha
	rrca			;c3d5   ; el alto del dibujo: gira a la derecha
	inc a			;c3d6   ; el alto del dibujo + 1
pinta_una_figura_8:
	ld (hl),a			;c3d7   ; lo guarda donde apunta HL
	ld a,b			;c3d8
	cp 00fh		;c3d9   ; 0x0F?
	ld a,007h		;c3db   ; 7, para guardarloa donde apunta HL
	jr c,pinta_una_figura_9		;c3dd   ; si: adelante, a 0xC3E1
	ld a,003h		;c3df   ; 3, para guardarloa donde apunta HL
pinta_una_figura_9:
	inc hl			;c3e1   ; HL al byte siguiente, que es el que toca
	ld (hl),a			;c3e2   ; lo guarda donde apunta HL
la_pinta_en_la_copia:		; Las demas
	pop hl			;c3e3   ; HL otra vez, como en 0xC358
	pop bc			;c3e4   ; BC otra vez, como en 0xC357
	pop af			;c3e5   ; A y banderas otra vez, como en 0xC356
	ret			;c3e6   ; fin de la_pinta_en_la_copia

; ----------------------------------------------------------------------
; DATOS relleno_C3E7: Relleno entre rutinas
;   0xc3e7..0xc400  (25 bytes)
DATA_relleno_C3E7:
	defb 07eh,000h,07eh,080h,07eh,080h,07eh,080h,07eh,081h,07eh,081h,07eh,080h,07eh,081h	; c3e7  ~.~.~.~.~.~.~.~.
	defb 07eh,081h,07eh,081h,07eh,081h,07eh,081h,000h	; c3f7  ~.~.~.~..

; ======================================================================
; CODIGO 0xc400..0xc4c7  (199 bytes)
; ======================================================================


manda_los_sprites:		; El cuerpo del monstruo, y las 16 lineas de la pantalla que tocan
	ld a,(0d73ch)		;c400   ; que clase de sala es
	and a			;c403   ; es cero? (que clase de sala es)
	ld ix,02700h		;c404
	jr nz,manda_los_sprites_2		;c408   ; no: adelante, a 0xC422: Y del sprite:
	ld a,(0c4efh)		;c40a   ; si hay cuerpo en sprites
	and a			;c40d   ; es cero? (si hay cuerpo en sprites)
	jr z,manda_los_sprites_1		;c40e   ; si: adelante, a 0xC416: si hay otro cuerpo en sprites
	ld hl,0c4e9h		;c410   ; dos
	call coloca_los_sprites		;c413   ; hasta ocho, en filas
manda_los_sprites_1:
	ld a,(0c4f3h)		;c416   ; si hay otro cuerpo en sprites
	and a			;c419   ; es cero? (si hay otro cuerpo en sprites)
	jr z,manda_los_sprites_2		;c41a   ; si: adelante, a 0xC422: Y del sprite:
	ld hl,0c4f0h		;c41c
	call coloca_los_sprites		;c41f   ; hasta ocho, en filas
manda_los_sprites_2:
	ld (ix+000h),0d0h		;c422   ; Y del sprite: 0xD0
	ld hl,02700h		;c426
	ld de,01b00h		;c429
	ld bc,00042h		;c42c
	call copia_a_la_vram		;c42f   ; BC bytes de HL a DE
	ld a,(0d73ch)		;c432   ; que clase de sala es
	and a			;c435   ; es cero? (que clase de sala es)
	jr nz,manda_los_sprites_5		;c436   ; no: adelante, a 0xC45D: dos
	ld a,(0d682h)		;c438   ; si va en el ascensor
	and a			;c43b   ; es cero? (si va en el ascensor)
	jr nz,manda_los_sprites_5		;c43c   ; no: adelante, a 0xC45D: dos
	ld hl,00f00h		;c43e
	ld bc,00b00h		;c441
	ld a,(0d67ah)		;c444   ; la Y del monstruo
	cp 02dh		;c447   ; la Y del monstruo: 0x2D?
	jr nc,manda_los_sprites_3		;c449   ; no: adelante, a 0xC44C: HL
	inc b			;c44b
manda_los_sprites_3:
	ld d,h			;c44c
	ld e,l			;c44d
	call apunta_a_la_vram		;c44e   ; HL
manda_los_sprites_4:
	ld a,(de)			;c451   ; lee el byte que toca: a la VRAM
	out (098h),a		;c452   ; a la VRAM
	inc de			;c454   ; DE al byte siguiente, para la proxima
	dec c			;c455
	jr nz,manda_los_sprites_4		;c456   ; no: atras, a 0xC451: a la VRAM
	dec h			;c458
	dec b			;c459
	jp nz,manda_los_sprites_3		;c45a   ; no: atras, a 0xC44C: HL
manda_los_sprites_5:
	ld hl,0c4e9h		;c45d   ; dos
	ld e,l			;c460   ; dos, byte bajo, a E
	ld d,h			;c461   ; dos, byte alto, a D
	inc de			;c462   ; DE al byte siguiente, para la proxima
	ld (hl),000h		;c463   ; 0, en dos
	ld bc,0000eh		;c465   ; 14 bytes
	ldir		;c468   ; copia dos
	ret			;c46a   ; fin de manda_los_sprites
coloca_los_sprites:		; Hasta ocho, en filas
	push hl			;c46b   ; HL pasa a IY
	pop iy		;c46c   ; y ya esta en IY
	di			;c46e   ; sin interrupciones mientras: al VDP
	in a,(099h)		;c46f   ; al VDP
	ld a,(iy+006h)		;c471   ; donde estan los dibujos
	out (099h),a		;c474   ; al VDP
	ld a,086h		;c476
	out (099h),a		;c478   ; al VDP
	ld b,(iy+005h)		;c47a   ; cuantos de alto
coloca_los_sprites_1:
	push bc			;c47d   ; guarda BC: el bucle lo gasta
	ld l,(iy+000h)		;c47e   ; Y del cuerpo
	ld c,(iy+001h)		;c481   ; X del cuerpo
	ld h,(iy+003h)		;c484   ; su color
	ld b,(iy+004h)		;c487   ; cuantos sprites de ancho
	ld de,00004h		;c48a
coloca_los_sprites_2:
	ld (ix+000h),l		;c48d   ; guarda Y del sprite
	ld (ix+001h),c		;c490   ; guarda X del sprite
	ld (ix+003h),h		;c493   ; guarda el color del sprite
	ld a,c			;c496   ; X del cuerpo, a A
	add a,008h		;c497   ; X del cuerpo + 8
	jr nc,coloca_los_sprites_3		;c499   ; no: adelante, a 0xC4A1
	bit 7,h		;c49b   ; bit 7 de su color?
	jr nz,coloca_los_sprites_3		;c49d   ; si: adelante, a 0xC4A1
	ld l,0d1h		;c49f
coloca_los_sprites_3:
	bit 7,h		;c4a1   ; bit 7 de su color?
	jr z,coloca_los_sprites_4		;c4a3   ; no: adelante, a 0xC4AD: su dibujo
	cp 020h		;c4a5   ; X del cuerpo: 0x20?
	jr c,coloca_los_sprites_4		;c4a7   ; si: adelante, a 0xC4AD: su dibujo
	res 7,h		;c4a9   ; quita el bit 7 de su color
	sub 020h		;c4ab   ; X del cuerpo - 0x20
coloca_los_sprites_4:
	ld c,a			;c4ad   ; X del cuerpo, a C
	ld a,(iy+002h)		;c4ae   ; su dibujo
	ld (ix+002h),a		;c4b1   ; guarda el dibujo del sprite
	inc (iy+002h)		;c4b4   ; su dibujo, uno mas
	add ix,de		;c4b7   ; IX + DE
	djnz coloca_los_sprites_2		;c4b9   ; repite desde 0xC48D, B vueltas: Y del sprite
	ld a,(iy+000h)		;c4bb   ; Y del cuerpo
	add a,008h		;c4be   ; Y del cuerpo + 8
	ld (iy+000h),a		;c4c0   ; guarda Y del cuerpo
	pop bc			;c4c3   ; BC otra vez, como en 0xC47D
	djnz coloca_los_sprites_1		;c4c4   ; repite desde 0xC47D, B vueltas: Y del cuerpo
	ret			;c4c6   ; fin de coloca_los_sprites

; ----------------------------------------------------------------------
; DATOS sprites_a_la_derecha: Que dibujo de la VRAM lleva cada postura
;   0xc4c7..0xc4d8  (17 bytes)
DATA_sprites_a_la_derecha:
	defb 000h,008h,010h,018h,027h,031h,03bh,047h,056h,065h,074h,077h,07ah,07ch,000h,080h	; c4c7  ....'1;GVetwz|..
	defb 090h	; c4d7

; ----------------------------------------------------------------------
; DATOS sprites_a_la_izquierda: Lo mismo, del reves
;   0xc4d8..0xc4e9  (17 bytes)
DATA_sprites_a_la_izquierda:
	defb 080h,088h,090h,098h,0a7h,0b1h,0bbh,0c7h,0d6h,0e5h,0f4h,0f7h,0fah,0fch,000h,0a0h	; c4d8  ................
	defb 0b0h	; c4e8

; ----------------------------------------------------------------------
; DATOS cuerpos_en_sprites: Dos: sitio, dibujo y tamanio
;   0xc4e9..0xc4f8  (15 bytes)
DATA_cuerpos_en_sprites:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,07eh	; c4e9  ..............~

; ----------------------------------------------------------------------
; DATOS relleno_C4F8: Sin uso visto
;   0xc4f8..0xc5a8  (176 bytes)
DATA_relleno_C4F8:
	defb 081h,07eh,081h,07eh,081h,07eh,081h,000h,000h,0c1h,004h,008h,03dh,020h,0e3h,0afh	; c4f8  .~.~.~......= ..
	defb 032h,0fdh,0c4h,032h,000h,0c5h,03ah,048h,0d6h,0feh,002h,0c1h,0c2h,01eh,0c4h,0e5h	; c508  2..2..:H........
	defb 0cdh,04ah,0c5h,0e1h,0ebh,03eh,004h,008h,006h,004h,03ah,049h,0d6h,04fh,01ah,0a9h	; c518  .J...>....:I.O..
	defb 020h,001h,0a9h,077h,013h,023h,010h,0f6h,001h,01ch,000h,009h,008h,03dh,020h,0e7h	; c528   ..w.#.......= .
	defb 0c3h,01eh,0c4h,0e5h,0cdh,094h,0c5h,028h,007h,00dh,028h,004h,006h,000h,0edh,0b0h	; c538  .......(..(.....
	defb 0e1h,0c9h,0cdh,086h,097h,07ch,0d6h,09dh,00fh,00fh,00fh,0e6h,003h,0c6h,0f5h,057h	; c548  .....|.........W
	defb 05dh,0e5h,0d9h,0c1h,0d9h,0c9h,0c5h,0cbh,06fh,028h,005h,0e6h,01fh,047h,018h,026h	; c558  ].......o(...G.&
	defb 0e6h,03fh,0feh,003h,020h,003h,047h,018h,01dh,0feh,004h,020h,00ch,006h,001h,03eh	; c568  .?.. .G.... ...>
	defb 0ebh,032h,0fdh,0c4h,032h,000h,0c5h,018h,00dh,078h,006h,000h,0feh,06ah,038h,006h	; c578  .2..2....x...j8.
	defb 004h,0feh,07eh,038h,001h,004h,078h,032h,048h,0d6h,0c1h,0c9h,0cdh,04ah,0c5h,03ah	; c588  ..~8..x2H....J.:
	defb 049h,0d6h,0a7h,0c8h,062h,06bh,013h,077h,03ah,044h,0d6h,04fh,0c9h,0c9h,000h,000h	; c598  I...bk.w:D.O....

; ======================================================================
; CODIGO 0xc5a8..0xc6f1  (329 bytes)
; ======================================================================


monta_la_sala:		; Fondo de piezas y colores
	push bc			;c5a8   ; guarda BC mientras llama a limpia_la_copia y banda_de_piezas
	push hl			;c5a9   ; guarda HL mientras llama a limpia_la_copia y banda_de_piezas
	push de			;c5aa   ; guarda DE, que saldra en BC
	ld hl,09984h		;c5ab   ; un bit por casilla
	ld de,09985h		;c5ae
	ld bc,0005fh		;c5b1   ; 95 bytes
	ld (hl),000h		;c5b4   ; 0, en un bit por casilla
	ldir		;c5b6   ; copia un bit por casilla
	ld a,007h		;c5b8
	call limpia_la_copia		;c5ba   ; puntos a cero y colores a A
	pop bc			;c5bd   ; BC, con lo que habia en DE
	ld a,b			;c5be
	cp 00fh		;c5bf   ; 0x0F?
	jr c,sala_exterior		;c5c1   ; si: piezas sueltas de una lista
	push bc			;c5c3   ; guarda BC mientras llama a banda_de_piezas y fila_de_piezas
	ld a,(0d73ch)		;c5c4   ; que clase de sala es
	and a			;c5c7   ; es cero? (que clase de sala es)
	jr nz,monta_la_sala_1		;c5c8   ; no: adelante, a 0xC5D6: ocho de 32 puntos
	ld hl,09990h		;c5ca
	call monta_la_sala_5		;c5cd   ; adelante, a 0xC5FB
	ld hl,099c4h		;c5d0
	call monta_la_sala_5		;c5d3   ; adelante, a 0xC5FB
monta_la_sala_1:
	ld d,000h		;c5d6
	call banda_de_piezas		;c5d8   ; ocho de 32 puntos
	ld d,040h		;c5db
	ld a,(0d7a9h)		;c5dd   ; los colores de la pared
	ld c,a			;c5e0   ; los colores de la pared, a C
	ld b,002h		;c5e1   ; 2 vueltas
	call fila_de_piezas		;c5e3   ; B filas de ocho
	pop bc			;c5e6   ; BC otra vez, como en 0xC5C3
	ld d,080h		;c5e7
	ld b,c			;c5e9
	ld a,b			;c5ea
	cp 067h		;c5eb   ; 0x67?
	jr z,monta_la_sala_2		;c5ed   ; si: adelante, a 0xC5F3: 82 vueltas
	cp 00fh		;c5ef   ; 0x0F?
	jr nc,monta_la_sala_3		;c5f1   ; no: adelante, a 0xC5F5: ocho de 32 puntos
monta_la_sala_2:
	ld b,052h		;c5f3   ; 82 vueltas
monta_la_sala_3:
	call banda_de_piezas		;c5f5   ; ocho de 32 puntos
monta_la_sala_4:
	pop hl			;c5f8   ; HL otra vez, como en 0xC5A9
	pop bc			;c5f9   ; BC otra vez, como en 0xC5A8
	ret			;c5fa   ; fin de monta_la_sala
monta_la_sala_5:
	ld a,0ffh		;c5fb   ; 0xFF, para guardarloa donde apunta HL
	ld (hl),a			;c5fd   ; lo guarda donde apunta HL
	inc hl			;c5fe   ; HL al byte siguiente, que es el que toca
	ld (hl),a			;c5ff   ; lo guarda donde apunta HL
	inc hl			;c600   ; HL al byte siguiente, que es el que toca
	ld (hl),a			;c601   ; lo guarda donde apunta HL
	inc hl			;c602   ; HL al byte siguiente, que es el que toca
	ld (hl),a			;c603   ; lo guarda donde apunta HL
	ret			;c604   ; fin de monta_la_sala
sala_exterior:		; Piezas sueltas de una lista
	ld de,08214h		;c605
	and a			;c608   ; mira si A es cero
	jr z,pieza_exterior		;c609   ; si: sitio, color y dibujo
	ld b,a			;c60b
sala_exterior_1:
	push bc			;c60c   ; guarda BC: hace falta para otra cosa (0 vueltas)
	ld a,(de)			;c60d   ; lee el byte que toca
	ld l,a			;c60e
	ld c,a			;c60f
	ld b,000h		;c610   ; 0 vueltas
	ld h,b			;c612   ; 0 vueltas, a H
	add hl,hl			;c613   ; x 2: 0 vueltas
	add hl,bc			;c614   ; HL + BC
	add hl,de			;c615   ; HL + DE
	ld d,h			;c616
	ld e,l			;c617
	inc de			;c618   ; DE al byte siguiente, para la proxima
	pop bc			;c619   ; BC otra vez, como en 0xC60C
	djnz sala_exterior_1		;c61a   ; repite desde 0xC60C, B vueltas: 0 vueltas
pieza_exterior:		; Sitio, color y dibujo
	ex de,hl			;c61c   ; HL pasa a DE, y al reves
	ld b,(hl)			;c61d
pieza_exterior_1:
	push bc			;c61e   ; guarda BC mientras llama a pinta_una_figura
	inc hl			;c61f   ; HL al byte siguiente, que es el que toca
	ld a,(hl)			;c620   ; lee el byte que toca
	and 01fh		;c621   ; A: solo los bits de 0x1F
	add a,a			;c623   ; la columna, de casillas a puntos
	add a,a			;c624   ; van cuatro puntos por casilla
	add a,a			;c625   ; y ocho
	ld e,a			;c626
	ld a,(hl)			;c627   ; lee el byte que toca
	and 0e0h		;c628   ; A: solo los bits de 0xE0
	rlca			;c62a   ; A: gira a la izquierda
	rlca			;c62b   ; A: gira a la izquierda
	rlca			;c62c   ; A: gira a la izquierda
	ld c,a			;c62d
	inc hl			;c62e   ; HL al byte siguiente, que es el que toca
	ld a,(hl)			;c62f   ; lee el byte que toca
	and 01fh		;c630   ; A: solo los bits de 0x1F
	add a,a			;c632   ; la fila, de casillas a puntos
	add a,a			;c633   ; van cuatro puntos por casilla
	add a,a			;c634   ; y ocho
	ld d,a			;c635
	ld a,(hl)			;c636   ; lee el byte que toca
	and 020h		;c637   ; A: solo los bits de 0x20
	add a,a			;c639   ; el bit 5, que es el brillo, a su sitio
	or c			;c63a
	ld c,a			;c63b
	ld a,(hl)			;c63c   ; lee el byte que toca
	and 0c0h		;c63d   ; A: solo los bits de 0xC0
	add a,021h		;c63f   ; A + 0x21
	inc hl			;c641   ; HL al byte siguiente, que es el que toca
	ld b,(hl)			;c642
	call pinta_una_figura		;c643   ; el dibujo B en DE
	pop bc			;c646   ; BC otra vez: un bit por casilla
	djnz pieza_exterior_1		;c647   ; repite desde 0xC61E, B vueltas: la columna, de casillas a puntos
	ld hl,01800h		;c649
	ld de,09984h		;c64c   ; un bit por casilla
	ld b,060h		;c64f   ; 96 vueltas
	ld a,007h		;c651
rejilla_de_la_exterior:		; Un bit por casilla con color
	push bc			;c653   ; guarda BC: hace falta para otra cosa
	ld c,001h		;c654
rejilla_de_la_exterior_1:
	cp (hl)			;c656
	inc hl			;c657   ; HL al byte siguiente, para la proxima
	scf			;c658   ; acarreo: rejilla_de_la_exterior dice que no
	ccf			;c659   ; el acarreo, del reves: ahora avisa de lo contrario
	jr z,rejilla_de_la_exterior_2		;c65a   ; si: adelante, a 0xC65D
	scf			;c65c   ; acarreo: rejilla_de_la_exterior dice que no
rejilla_de_la_exterior_2:
	rl c		;c65d   ; C: a la izquierda, con el acarreo
	jr nc,rejilla_de_la_exterior_1		;c65f   ; no: atras, a 0xC656
	ex de,hl			;c661   ; HL pasa a DE, y al reves
	ld (hl),c			;c662
	ex de,hl			;c663   ; HL pasa a DE, y al reves
	inc de			;c664   ; DE al byte siguiente, para la proxima
	pop bc			;c665   ; BC otra vez, como en 0xC653
	djnz rejilla_de_la_exterior		;c666   ; repite desde 0xC653, 96 vueltas
	jp monta_la_sala_4		;c668   ; atras, a 0xC5F8
banda_de_piezas:		; Ocho de 32 puntos: techo, pared o suelo
	push de			;c66b   ; guarda DE: hace falta para otra cosa (el color de las piezas repetidas)
	ld a,0ffh		;c66c   ; 0xFF, para el color de las piezas repetidas
	ld (0d71bh),a		;c66e   ; guarda el color de las piezas repetidas
	ld a,b			;c671
	sub 00fh		;c672   ; A - 0x0F
	ld b,a			;c674
	ld l,b			;c675
	ld h,000h		;c676   ; H a cero, para multiplicar solo L
	add hl,hl			;c678   ; x 2: el color de las piezas repetidas
	push hl			;c679   ; guarda HL, que saldra en DE
	add hl,hl			;c67a   ; HL x 2, y quedan 1
	add hl,hl			;c67b   ; HL x 2, y ya esta
	push hl			;c67c   ; guarda HL, que saldra en DE
	add hl,hl			;c67d   ; HL x 2, y ya esta
	pop de			;c67e   ; DE, con lo que habia en HL
	add hl,de			;c67f   ; HL + DE
	pop de			;c680   ; DE, con lo que habia en HL
	add hl,de			;c681   ; HL + DE
	ld de,06784h		;c682   ; 26500: para sumarlo
	add hl,de			;c685   ; HL + 26500: para sumarlo
	ld a,(hl)			;c686   ; lee el byte que toca
	and 007h		;c687   ; 26500: para sumarlo: solo los bits de 7
	ld c,a			;c689   ; 26500: para sumarlo, a C
	ld a,(hl)			;c68a   ; lee el byte que toca
	add a,a			;c68b   ; 26500: para sumarlo + 26500: para sumarlo
	add a,a			;c68c   ; 26500 + 26500
	add a,a			;c68d   ; 26500 + 26500 + 26500 + 26500
	and 040h		;c68e   ; 26500 + 26500 + 26500 + 26500: solo los bits de 0x40
	or c			;c690   ; 26500 + 26500 + 26500 + 26500, junto con 26500: para sumarlo
	ld c,a			;c691   ; 26500 + 26500 + 26500 + 26500, a C
	ld a,(hl)			;c692   ; lee el byte que toca
	and 070h		;c693   ; 26500: para sumarlo: solo los bits de 0x70
	rrca			;c695   ; 26500: para sumarlo: gira a la derecha
	rrca			;c696   ; 26500: para sumarlo: gira a la derecha
	rrca			;c697   ; 26500: para sumarlo: gira a la derecha
	rrca			;c698   ; 26500: para sumarlo: gira a la derecha
	ld b,a			;c699   ; 26500: para sumarlo, a B
	ld a,(hl)			;c69a   ; lee el byte que toca
	rrca			;c69b   ; 26500: para sumarlo: gira a la derecha
	and 040h		;c69c   ; 26500: para sumarlo: solo los bits de 0x40
	or b			;c69e   ; 26500: para sumarlo, junto con 26500: para sumarlo
	pop de			;c69f   ; DE otra vez, como en 0xC66B
	push af			;c6a0   ; guarda A y banderas mientras llama a pieza_o_puerta
	inc hl			;c6a1   ; HL al byte siguiente, que es el que toca
	ld e,000h		;c6a2
	ld a,(hl)			;c6a4   ; lee el byte que toca
	and 03fh		;c6a5   ; 26500: para sumarlo: solo los bits de 0x3F
	jr z,banda_de_piezas_2		;c6a7   ; si: adelante, a 0xC6BF
	add a,06eh		;c6a9   ; 26500: para sumarlo + 0x6E
	ld b,a			;c6ab   ; 26500: para sumarlo, a B
	ld a,008h		;c6ac
banda_de_piezas_1:
	push af			;c6ae   ; guarda A y banderas mientras llama a pieza_o_puerta
	ld a,(hl)			;c6af   ; lee el byte que toca
	and 0c0h		;c6b0   ; 26500: para sumarlo: solo los bits de 0xC0
	add a,022h		;c6b2   ; 26500: para sumarlo + 0x22
	call pieza_o_puerta		;c6b4   ; las que cambian segun las trampillas
	ld a,e			;c6b7
	add a,020h		;c6b8   ; A + 0x20
	ld e,a			;c6ba
	pop af			;c6bb   ; A y banderas otra vez, como en 0xC6AE
	dec a			;c6bc
	jr nz,banda_de_piezas_1		;c6bd   ; no: atras, a 0xC6AE: las que cambian segun las trampillas
banda_de_piezas_2:
	inc hl			;c6bf   ; HL al byte siguiente, para la proxima
	ld a,d			;c6c0
	add a,020h		;c6c1   ; A + 0x20
	ld d,a			;c6c3
	pop af			;c6c4   ; A y banderas otra vez: 1 vueltas
	ld c,a			;c6c5
	ld b,001h		;c6c6   ; 1 vueltas
fila_de_piezas:		; B filas de ocho
	push bc			;c6c8   ; guarda BC mientras llama a pieza_o_puerta
	push af			;c6c9   ; guarda A y banderas mientras llama a pieza_o_puerta
	ld e,000h		;c6ca
	ld b,008h		;c6cc   ; 8 vueltas
fila_de_piezas_1:
	push bc			;c6ce   ; guarda BC mientras llama a pieza_o_puerta
	ld a,(hl)			;c6cf   ; lee el byte que toca
	and 03fh		;c6d0   ; A: solo los bits de 0x3F
	jr z,fila_de_piezas_2		;c6d2   ; si: adelante, a 0xC6DF
	add a,06eh		;c6d4   ; A + 0x6E
	ld b,a			;c6d6
	ld a,(hl)			;c6d7   ; lee el byte que toca
	and 0c0h		;c6d8   ; A: solo los bits de 0xC0
	add a,022h		;c6da   ; A + 0x22
	call pieza_o_puerta		;c6dc   ; las que cambian segun las trampillas
fila_de_piezas_2:
	inc hl			;c6df   ; HL al byte siguiente, para la proxima
	ld a,e			;c6e0
	add a,020h		;c6e1   ; A + 0x20
	ld e,a			;c6e3
	pop bc			;c6e4   ; BC otra vez, como en 0xC6CE
	djnz fila_de_piezas_1		;c6e5   ; repite desde 0xC6CE, 8 vueltas
	ld a,d			;c6e7
	add a,020h		;c6e8   ; A + 0x20
	ld d,a			;c6ea
	pop af			;c6eb   ; A y banderas otra vez, como en 0xC6C9
	pop bc			;c6ec   ; BC otra vez, como en 0xC6C8
	ld c,a			;c6ed
	djnz fila_de_piezas		;c6ee   ; repite desde 0xC6C8, 1 vueltas: 8 vueltas
	ret			;c6f0   ; fin de fila_de_piezas

; ----------------------------------------------------------------------
; DATOS relleno_C6F1: Sin uso visto
;   0xc6f1..0xc738  (71 bytes)
DATA_relleno_C6F1:
	defb 0c9h,0b7h,006h,097h,021h,082h,041h,06fh,041h,05eh,021h,04eh,021h,03fh,021h,0b7h	; c6f1  ....!.AoA^!N!?!.
	defb 006h,0f8h,010h,04fh,000h,0f8h,010h,05dh,01ch,03eh,015h,04bh,018h,0deh,012h,018h	; c701  ...O...].>.K....
	defb 000h,017h,000h,00fh,022h,05dh,01ch,097h,021h,04eh,041h,01ah,041h,0f3h,060h,0d4h	; c711  ...."]..!NA.A.`.
	defb 060h,0bch,060h,0d4h,060h,0f3h,060h,01ah,041h,04eh,041h,097h,021h,004h,022h,0bbh	; c721  `.`.`.`.ANA.!.".
	defb 022h,027h,004h,000h,000h,000h,000h	; c731

; ======================================================================
; CODIGO 0xc738..0xc88b  (339 bytes)
; ======================================================================


lee_la_sala:		; Las piezas, los objetos, los personajes y la clase
	ld hl,(0d692h)		;c738   ; en que sala del mapa esta
	ld a,(hl)			;c73b   ; lee en que sala del mapa esta
	push af			;c73c   ; guarda A y banderas mientras llama a busca_la_sala y monta_la_sala
	push hl			;c73d   ; guarda HL mientras llama a busca_la_sala
	ld bc,00008h		;c73e   ; 8: para sumarlo
	add hl,bc			;c741   ; en que sala del mapa esta + 8: para sumarlo
	ld a,(hl)			;c742   ; lee en que sala del mapa esta
	sub 096h		;c743   ; en que sala del mapa esta - 0x96
	jr c,lee_la_sala_1		;c745   ; si: adelante, a 0xC74A: HL, su descripcion
	ld c,a			;c747   ; en que sala del mapa esta, a C
	jr lee_las_marcas		;c748   ; puertas, trampillas y clase
lee_la_sala_1:
	call busca_la_sala		;c74a   ; HL, su descripcion
	inc hl			;c74d   ; HL al byte siguiente, que es el que toca
	ld a,(hl)			;c74e   ; lee el byte que toca
	and 07fh		;c74f   ; A: solo los bits de 0x7F
	ld c,a			;c751
lee_las_marcas:		; Puertas, trampillas y clase
	pop hl			;c752   ; HL otra vez: HL, su descripcion
	push bc			;c753   ; guarda BC mientras llama a busca_la_sala
	call busca_la_sala		;c754   ; HL, su descripcion
	ld a,(hl)			;c757   ; lee el byte que toca
	and 080h		;c758   ; A: solo los bits de 0x80
	rlca			;c75a   ; A: gira a la izquierda
	ld (0d70ch),a		;c75b   ; guarda si aqui hay ascensor
	ld a,(hl)			;c75e   ; lee el byte que toca
	and 040h		;c75f   ; A: solo los bits de 0x40
	rlca			;c761   ; A: gira a la izquierda
	rlca			;c762   ; A: gira a la izquierda
	ld (0d70dh),a		;c763   ; guarda si las trampillas van a la derecha
	inc hl			;c766   ; HL al byte siguiente, que es el que toca
	pop bc			;c767   ; BC otra vez: si no se ven las estrellas
	ld a,(hl)			;c768   ; lee el byte que toca
	and 080h		;c769   ; A: solo los bits de 0x80
	ld (0d70fh),a		;c76b   ; guarda si no se ven las estrellas
	xor (hl)			;c76e
	ld b,a			;c76f
	inc hl			;c770   ; HL al byte siguiente, para la proxima
	push hl			;c771   ; guarda HL: hace falta para otra cosa
	inc hl			;c772   ; HL al byte siguiente, que es el que toca
	ld a,(hl)			;c773   ; lee el byte que toca
	and 01ch		;c774   ; A: solo los bits de 0x1C
	rrca			;c776   ; A: gira a la derecha
	rrca			;c777   ; A: gira a la derecha
	ld d,a			;c778
	ld a,(hl)			;c779   ; lee el byte que toca
	and 020h		;c77a   ; A: solo los bits de 0x20
	add a,a			;c77c   ; el bit 5, que es el brillo, a su sitio
	or d			;c77d
	ld (0d7a9h),a		;c77e   ; guarda los colores de la pared
	ld a,(hl)			;c781   ; lee el byte que toca
	rlca			;c782   ; A: gira a la izquierda
	rlca			;c783   ; A: gira a la izquierda
	and 003h		;c784   ; A: solo los bits de 3
	ld (0d73ch),a		;c786   ; guarda que clase de sala es
	pop hl			;c789   ; HL otra vez, como en 0xC771
	push bc			;c78a   ; guarda BC, que saldra en DE
	ld b,(hl)			;c78b
	inc hl			;c78c   ; HL al byte siguiente, que es el que toca
	ld a,(hl)			;c78d   ; lee el byte que toca
	inc hl			;c78e   ; HL al byte siguiente, para la proxima
	and 003h		;c78f   ; A: solo los bits de 3
	ld (0d7a8h),a		;c791   ; guarda a donde va el ascensor
	ld a,b			;c794
	and 003h		;c795   ; A: solo los bits de 3
	ld (0d73dh),a		;c797   ; guarda que trampillas hay
	ld de,00000h		;c79a
	bit 0,a		;c79d   ; bit 0 de A?
	jr z,lee_las_marcas_1		;c79f   ; no: adelante, a 0xC7A7: a que sala va la de arriba
	ld e,(hl)			;c7a1
	inc hl			;c7a2   ; HL al byte siguiente, para la proxima
	ld (0d73eh),de		;c7a3   ; guarda a que sala va la de arriba
lee_las_marcas_1:
	bit 1,a		;c7a7   ; bit 1 de A?
	jr z,lee_las_marcas_2		;c7a9   ; no: adelante, a 0xC7B1: fondo de piezas y colores
	ld d,(hl)			;c7ab
	inc hl			;c7ac   ; HL al byte siguiente, para la proxima
	ld (0d73eh),de		;c7ad   ; guarda a que sala va la de arriba
lee_las_marcas_2:
	pop de			;c7b1   ; DE, con lo que habia en BC
	call monta_la_sala		;c7b2   ; fondo de piezas y colores
	ld a,b			;c7b5
	and 01ch		;c7b6   ; A: solo los bits de 0x1C
	rrca			;c7b8   ; A: gira a la derecha
	rrca			;c7b9   ; A: gira a la derecha
	call mete_los_objetos_de_la_sala		;c7ba   ; A objetos de tres bytes, de HL a la lista
	ld a,b			;c7bd
	and 0e0h		;c7be   ; A: solo los bits de 0xE0
	rlca			;c7c0   ; A: gira a la izquierda
	rlca			;c7c1   ; A: gira a la izquierda
	rlca			;c7c2   ; A: gira a la izquierda
	ld (0d766h),a		;c7c3   ; guarda cuantos personajes hay
	ld b,a			;c7c6
	ld a,0ffh		;c7c7
	call mueve_a_los_de_la_sala		;c7c9   ; con A=255, prepara sus fichas
	pop af			;c7cc   ; A y banderas otra vez, como en 0xC73C
	cp 00fh		;c7cd   ; 0x0F?
	ret c			;c7cf   ; sale de lee_las_marcas si es menor
	cp 03ah		;c7d0   ; 0x3A?
	jr c,cierra_la_izquierda		;c7d2   ; si: en la rejilla
	cp 045h		;c7d4   ; 0x45?
	jr c,cierra_los_dos_lados		;c7d6   ; si: en la rejilla
	cp 06ch		;c7d8   ; 0x6C?
	jr c,cierra_la_derecha		;c7da   ; si: en la rejilla
	ret			;c7dc   ; fin de lee_las_marcas
busca_la_sala:		; HL, su descripcion: cada una dice lo que mide
	ld a,(hl)			;c7dd   ; lee el byte que toca
	ld hl,07468h		;c7de
	and a			;c7e1   ; mira si A es cero
	ret z			;c7e2   ; sale de busca_la_sala si es cero
	ld c,03fh		;c7e3
	ld d,000h		;c7e5   ; D a cero: solo cuenta E
	ld b,a			;c7e7
busca_la_sala_1:
	ld a,(hl)			;c7e8   ; lee el byte que toca
	and c			;c7e9
	ld e,a			;c7ea
	add hl,de			;c7eb   ; HL + DE
	djnz busca_la_sala_1		;c7ec   ; repite desde 0xC7E8, B vueltas
	ret			;c7ee   ; fin de busca_la_sala
cierra_la_izquierda:		; En la rejilla
	ld a,00fh		;c7ef
	ld hl,09987h		;c7f1
	jr cierra_la_derecha_1		;c7f4   ; adelante, a 0xC7FB: 16 vueltas
cierra_la_derecha:		; En la rejilla
	ld a,0f0h		;c7f6   ; 0xF0, para guardarloa en un bit por casilla
	ld hl,09984h		;c7f8   ; un bit por casilla
cierra_la_derecha_1:
	ld b,010h		;c7fb   ; 16 vueltas
	ld c,a			;c7fd   ; 0xF0, para guardarloa en un bit por casilla, a C
	ld de,00004h		;c7fe   ; 4: para sumarlo
cierra_la_derecha_2:
	ld a,c			;c801   ; 0xF0, para guardarloa en un bit por casilla, a A
	or (hl)			;c802   ; 0xF0, junto con un bit por casilla
	ld (hl),a			;c803   ; lo guarda en un bit por casilla
	add hl,de			;c804   ; un bit por casilla + 4: para sumarlo
	djnz cierra_la_derecha_2		;c805   ; repite desde 0xC801, 16 vueltas
	ret			;c807   ; fin de cierra_la_derecha
cierra_los_dos_lados:		; En la rejilla
	call cierra_la_izquierda		;c808   ; en la rejilla
	jr cierra_la_derecha		;c80b   ; en la rejilla
cierra_los_dos_lados_1:
	ld hl,0e500h		;c80d
	ld de,0f800h		;c810
	ld bc,00800h		;c813   ; 2048 bytes
	ldir		;c816   ; copia BC bytes de HL a DE
	ret			;c818   ; fin de cierra_los_dos_lados
lee_el_mando:		; Teclado o palanca
	ld a,(0d676h)		;c819   ; si el juego lleva el mando
	and a			;c81c   ; es cero? (si el juego lleva el mando)
	ret nz			;c81d   ; sale de lee_el_mando si no es cero: si el juego lleva el mando
	di			;c81e   ; sin interrupciones mientras: si se juega con palanca
	ld a,(0d64ah)		;c81f   ; si se juega con palanca
	and a			;c822   ; es cero? (si se juega con palanca)
	jr z,lee_el_mando_1		;c823   ; si: adelante, a 0xC859
	ld a,007h		;c825
	out (0a0h),a		;c827   ; elige el registro del PSG
	in a,(0a2h)		;c829
	or 0c0h		;c82b   ; A, con los bits de 0xC0 puestos
	out (0a1h),a		;c82d   ; su valor
	ld a,00fh		;c82f
	out (0a0h),a		;c831   ; elige el registro del PSG
	in a,(0a2h)		;c833
	and 0afh		;c835   ; A: solo los bits de 0xAF
	or 003h		;c837   ; A, con los bits de 3 puestos
	out (0a1h),a		;c839   ; su valor
	ld a,00eh		;c83b
	out (0a0h),a		;c83d   ; elige el registro del PSG
	in a,(0a2h)		;c83f
	ld d,000h		;c841
	cpl			;c843
	and 03fh		;c844   ; A: solo los bits de 0x3F
	rra			;c846   ; A: a la derecha: el bit 0 sale al acarreo
	rl d		;c847   ; D: a la izquierda, con el acarreo
	rra			;c849   ; A: a la derecha: el bit 0 sale al acarreo
	rl d		;c84a   ; D: a la izquierda, con el acarreo
	rra			;c84c   ; A: a la derecha: el bit 0 sale al acarreo
	rl d		;c84d   ; D: a la izquierda, con el acarreo
	rra			;c84f   ; A: a la derecha: el bit 0 sale al acarreo
	rl d		;c850   ; D: a la izquierda, con el acarreo
	and a			;c852   ; mira si A es cero
	jr z,lee_el_mando_5		;c853   ; si: adelante, a 0xC884: el mando
	set 4,d		;c855   ; pone el bit 4 de D
	jr lee_el_mando_5		;c857   ; adelante, a 0xC884: el mando
lee_el_mando_1:
	ld a,008h		;c859
	in a,(0aah)		;c85b
	and 0f0h		;c85d   ; A: solo los bits de 0xF0
	add a,008h		;c85f   ; A + 8
	out (0aah),a		;c861
	in a,(0a9h)		;c863
	cpl			;c865
	ld e,a			;c866
	ld d,000h		;c867
	rla			;c869   ; A: a la izquierda, con el acarreo
	rl d		;c86a   ; D: a la izquierda, con el acarreo
	bit 6,e		;c86c   ; bit 6 de E?
	jr z,lee_el_mando_2		;c86e   ; no: adelante, a 0xC872
	set 2,d		;c870   ; pone el bit 2 de D
lee_el_mando_2:
	bit 5,e		;c872   ; bit 5 de E?
	jr z,lee_el_mando_3		;c874   ; no: adelante, a 0xC878
	set 3,d		;c876   ; pone el bit 3 de D
lee_el_mando_3:
	bit 4,e		;c878   ; bit 4 de E?
	jr z,lee_el_mando_4		;c87a   ; no: adelante, a 0xC87E: el mando
	set 1,d		;c87c   ; pone el bit 1 de D
lee_el_mando_4:
	and 01eh		;c87e   ; A: solo los bits de 0x1E
	jr z,lee_el_mando_5		;c880   ; si: adelante, a 0xC884: el mando
	set 4,d		;c882   ; pone el bit 4 de D
lee_el_mando_5:
	ld hl,0d677h		;c884   ; el mando
	ld a,(hl)			;c887   ; lee el mando
	or d			;c888   ; el mando, junto con D
	ld (hl),a			;c889   ; lo guarda en el mando
	ret			;c88a   ; fin de lee_el_mando

; ----------------------------------------------------------------------
; DATOS relleno_C88B: Sin uso visto
;   0xc88b..0xc95e  (211 bytes)
DATA_relleno_C88B:
	defb 021h,077h,0d6h,07eh,0b2h,077h,0fbh,0c9h,0cbh,063h,028h,002h,0cbh,0cah,0e6h,01eh	; c88b  !w.~.w...c(.....
	defb 028h,002h,0cbh,0e2h,021h,077h,0d6h,07eh,0b2h,077h,0fbh,0c9h,010h,0c6h,050h,0c6h	; c89b  (...!w.~.w....P.
	defb 058h,0c6h,010h,0c6h,010h,0c6h,058h,0c6h,058h,0c6h,010h,0c6h,010h,0c6h,058h,0c7h	; c8ab  X.....X.X.....X.
	defb 058h,0c7h,010h,0c7h,010h,046h,010h,0c6h,010h,0c6h,000h,0c6h,010h,046h,010h,046h	; c8bb  X....F.......F.F
	defb 010h,0c6h,010h,0c6h,010h,044h,010h,0c6h,010h,0c6h,010h,0c6h,010h,046h,010h,046h	; c8cb  .....D.......F.F
	defb 010h,0c6h,018h,046h,050h,046h,010h,046h,010h,042h,050h,046h,050h,046h,010h,046h	; c8db  ...FPF.F.BPFPF.F
	defb 010h,046h,058h,046h,058h,046h,010h,047h,010h,0c6h,058h,0c6h,058h,046h,010h,097h	; c8eb  .FXFXF.G..X.XF..
	defb 001h,04eh,021h,01ah,021h,0f3h,020h,0d4h,020h,0bch,020h,0a0h,040h,08ah,040h,078h	; c8fb  .N!.!. . . .@.@x
	defb 040h,06ah,060h,05eh,060h,097h,001h,097h,0a1h,04eh,0a1h,01ah,0c1h,018h,000h,015h	; c90b  @j`^`....N......
	defb 000h,012h,000h,00fh,022h,097h,001h,031h,000h,02ah,000h,015h,000h,012h,000h,027h	; c91b  ...."..1.*.....'
	defb 064h,0c4h,083h,071h,083h,02bh,0a3h,0efh,0a2h,0bbh,0a2h,08dh,0c2h,065h,0c2h,041h	; c92b  d..q.+.......e.A
	defb 0e2h,0eeh,081h,0bfh,081h,03fh,0c1h,02ah,0c1h,075h,0a1h,016h,0e1h,097h,061h,032h	; c93b  .....?.*.u....a2
	defb 0a1h,0f3h,0c0h,0c8h,0e0h,005h,0e1h,071h,003h,0c7h,041h,052h,0e0h,0bch,060h,06dh	; c94b  .......q..AR..`m
	defb 008h,000h,000h	; c95b

; ======================================================================
; CODIGO 0xc95e..0xcc20  (706 bytes)
; ======================================================================


mueve_al_monstruo:		; Segun donde este y lo que haga
	call coge_su_sitio		;c95e   ; de la memoria
	ld a,(0d682h)		;c961   ; si va en el ascensor
	and a			;c964   ; es cero? (si va en el ascensor)
	jp nz,en_el_ascensor		;c965   ; no: sube o baja con el
	ld a,(0d681h)		;c968   ; lo que le pasa al monstruo
	and a			;c96b   ; es cero? (lo que le pasa al monstruo)
	jp nz,le_pasa_algo		;c96c   ; no: tragado, arrastrado, partido en dos o muerto
	ld a,(0d73ch)		;c96f   ; que clase de sala es
	cp 001h		;c972   ; que clase de sala es: 1?
	jr c,en_una_sala_normal		;c974   ; si: andar, saltar, agacharse
	jp z,en_un_conducto		;c976   ; si: se arrastra
	jp en_el_exterior		;c979   ; con sombra
en_una_sala_normal:		; Andar, saltar, agacharse
	ld hl,0d678h		;c97c   ; hacia donde mira y si esta en el aire
	bit 1,(hl)		;c97f   ; bit 1 de hacia donde mira y si esta en el aire?
	jp nz,en_el_aire		;c981   ; si: sigue la curva del salto o de la caida
	bit 5,(hl)		;c984   ; bit 5 de hacia donde mira y si esta en el aire?
	jp nz,devora		;c986   ; si: quince imagenes, y cada una da fuerza
	ld a,005h		;c989
	cp b			;c98b
	jp z,se_da_la_vuelta		;c98c   ; si: un paso intermedio
	ld a,(0d677h)		;c98f   ; el mando
	bit 2,a		;c992   ; bit 2 del mando?
	jp z,empieza_a_saltar		;c994   ; no: con el sonido
	ld a,(0d67ah)		;c997   ; la Y del monstruo
	cp 058h		;c99a   ; la Y del monstruo: 0x58?
	scf			;c99c   ; acarreo: en_una_sala_normal dice que no
	jr nz,entra_en_el_ascensor_1		;c99d   ; no: adelante, a 0xC9D0
	ld a,(0d7a8h)		;c99f   ; a donde va el ascensor
	bit 2,a		;c9a2   ; bit 2 de a donde va el ascensor?
	jr nz,entra_en_el_ascensor		;c9a4   ; si: si esta delante de la puerta
	and 003h		;c9a6   ; a donde va el ascensor: solo los bits de 3
	jr z,entra_en_el_ascensor		;c9a8   ; si: si esta delante de la puerta
	ld a,e			;c9aa
	cp 064h		;c9ab   ; 0x64?
	jr c,entra_en_el_ascensor		;c9ad   ; si: si esta delante de la puerta
	cp 06eh		;c9af   ; 0x6E?
	jr nc,entra_en_el_ascensor		;c9b1   ; no: si esta delante de la puerta
	ld a,(0d70ch)		;c9b3   ; si aqui hay ascensor
	and a			;c9b6   ; es cero? (si aqui hay ascensor)
	jr nz,entra_en_el_ascensor		;c9b7   ; no: si esta delante de la puerta
	ld b,004h		;c9b9
	ld c,001h		;c9bb
	ld e,068h		;c9bd
	ld d,058h		;c9bf
	ld hl,0d682h		;c9c1   ; si va en el ascensor
	ld (hl),003h		;c9c4   ; 3, en si va en el ascensor
	jp deja_su_postura		;c9c6   ; la B
entra_en_el_ascensor:		; Si esta delante de la puerta
	push de			;c9c9   ; guarda DE mientras llama a mira_las_trampillas
	ld d,00ah		;c9ca
	call mira_las_trampillas		;c9cc   ; si esta debajo de una, cambia de sala
	pop de			;c9cf   ; DE otra vez, como en 0xC9C9
entra_en_el_ascensor_1:
	ld b,007h		;c9d0
	jp c,deja_su_postura		;c9d2   ; si: la B
	ld b,004h		;c9d5
	jp deja_su_postura		;c9d7   ; la B
mira_las_trampillas:		; Si esta debajo de una, cambia de sala
	ld a,(0d73dh)		;c9da   ; que trampillas hay
	ld b,000h		;c9dd
	bit 0,a		;c9df   ; bit 0 de que trampillas hay?
	jr z,mira_las_trampillas_4		;c9e1   ; no: adelante, a 0xC9FF: si las trampillas van a la derecha
	ex af,af'			;c9e3   ; guarda A en el otro juego: que clase de sala es
	ld l,0c2h		;c9e4
	ld a,(0d73ch)		;c9e6   ; que clase de sala es
	dec a			;c9e9   ; que clase de sala es - 1
	jr nz,mira_las_trampillas_1		;c9ea   ; no: adelante, a 0xC9EE: si las trampillas van a la derecha
	ld l,0a4h		;c9ec
mira_las_trampillas_1:
	ld a,(0d70dh)		;c9ee   ; si las trampillas van a la derecha
	and a			;c9f1   ; es cero? (si las trampillas van a la derecha)
	jr z,mira_las_trampillas_2		;c9f2   ; si: adelante, a 0xC9F6
	ld l,0b2h		;c9f4
mira_las_trampillas_2:
	ld a,l			;c9f6
	cp e			;c9f7
	jr nc,mira_las_trampillas_3		;c9f8   ; no: adelante, a 0xC9FE: si las trampillas van a la derecha
	add a,d			;c9fa
	cp e			;c9fb
	jr nc,mira_las_trampillas_6		;c9fc   ; no: adelante, a 0xCA1A: que trampilla ha cogido
mira_las_trampillas_3:
	ex af,af'			;c9fe   ; recupera el A guardado
mira_las_trampillas_4:
	bit 1,a		;c9ff   ; bit 1 de que trampillas hay?
	jr z,mira_las_trampillas_8		;ca01   ; no: adelante, a 0xCA22
	ld l,022h		;ca03
	ld a,(0d70dh)		;ca05   ; si las trampillas van a la derecha
	and a			;ca08   ; es cero? (si las trampillas van a la derecha)
	jr z,mira_las_trampillas_5		;ca09   ; si: adelante, a 0xCA0D
	ld l,032h		;ca0b
mira_las_trampillas_5:
	ld a,l			;ca0d
	cp e			;ca0e
	jr nc,mira_las_trampillas_8		;ca0f   ; no: adelante, a 0xCA22
	add a,00ah		;ca11   ; A + 0x0A
	cp e			;ca13
	jr c,mira_las_trampillas_8		;ca14   ; si: adelante, a 0xCA22
	set 1,b		;ca16   ; pone el bit 1 de B
	jr mira_las_trampillas_7		;ca18   ; adelante, a 0xCA1C: que trampilla ha cogido
mira_las_trampillas_6:
	set 0,b		;ca1a   ; pone el bit 0 de B
mira_las_trampillas_7:
	ld a,b			;ca1c
	ld (0d70eh),a		;ca1d   ; guarda que trampilla ha cogido
	xor a			;ca20   ; A a cero y Z
	ret			;ca21   ; sale con A a cero y Z de mira_las_trampillas
mira_las_trampillas_8:
	scf			;ca22   ; acarreo: mira_las_trampillas dice que no
	ret			;ca23   ; sale con acarreo de mira_las_trampillas
empieza_a_saltar:		; Con el sonido
	bit 3,a		;ca24   ; bit 3 del mando?
	jr z,empieza_a_saltar_2		;ca26   ; no: adelante, a 0xCA4D: la espera al andar
	res 3,(hl)		;ca28   ; quita el bit 3 de hacia donde mira y si esta en el aire
	res 0,(hl)		;ca2a   ; quita el bit 0 de hacia donde mira y si esta en el aire
	set 1,(hl)		;ca2c   ; pone el bit 1 de hacia donde mira y si esta en el aire
	res 4,(hl)		;ca2e   ; quita el bit 4 de hacia donde mira y si esta en el aire
	ld hl,0cc21h		;ca30
	ld a,b			;ca33
	cp 007h		;ca34   ; 7?
	ld a,008h		;ca36   ; 8, para lo que avanza al saltar
	jr nz,empieza_a_saltar_1		;ca38   ; no: adelante, a 0xCA3D: lo que avanza al saltar
	ld a,003h		;ca3a   ; 3, para lo que avanza al saltar
	dec hl			;ca3c   ; HL, al byte de antes
empieza_a_saltar_1:
	ld (0d65eh),a		;ca3d   ; guarda lo que avanza al saltar
	ld (0d67dh),hl		;ca40   ; guarda la curva del salto
	ld b,003h		;ca43
	ld a,011h		;ca45
	call suena_el_paso_1		;ca47   ; adelante, a 0xD18F: efecto A
	jp deja_su_postura		;ca4a   ; la B
empieza_a_saltar_2:
	and 003h		;ca4d   ; el mando: solo los bits de 3
	jr nz,anda		;ca4f   ; no: hacia el lado que mira
	ld hl,0d7abh		;ca51   ; la espera al andar
	ld a,b			;ca54
	cp 003h		;ca55   ; 3?
	jr c,empieza_a_saltar_5		;ca57   ; si: adelante, a 0xCA6C
	cp 007h		;ca59   ; 7?
	jr z,empieza_a_saltar_3		;ca5b   ; si: adelante, a 0xCA64: el paso de andar
	ld a,(hl)			;ca5d   ; lee la espera al andar
	and a			;ca5e   ; mira si A es cero
	jr z,empieza_a_saltar_3		;ca5f   ; si: adelante, a 0xCA64: el paso de andar
	dec (hl)			;ca61   ; la espera al andar - 1
	jr empieza_a_saltar_4		;ca62   ; adelante, a 0xCA67: el paso de andar
empieza_a_saltar_3:
	ld b,000h		;ca64   ; 0, para B en la espera al andar
	ld (hl),b			;ca66   ; guarda B en la espera al andar
empieza_a_saltar_4:
	ld hl,0d67ch		;ca67   ; el paso de andar
	ld (hl),001h		;ca6a   ; 1, en el paso de andar
empieza_a_saltar_5:
	ld h,c			;ca6c
	jr mira_si_cae		;ca6d   ; si no hay suelo debajo
anda:		; Hacia el lado que mira
	dec a			;ca6f   ; el mando - 1
	rrca			;ca70   ; el mando: gira a la derecha
	xor (hl)			;ca71   ; el mando, comparado, bit a bit, con hacia donde mira y si esta en el
	bit 7,a		;ca72   ; bit 7 del mando?
	jr z,se_da_la_vuelta_1		;ca74   ; no: adelante, a 0xCA87
	ld b,005h		;ca76
	jr deja_su_postura		;ca78   ; la B
se_da_la_vuelta:		; Un paso intermedio
	ld a,080h		;ca7a   ; 0x80, para guardarloa donde apunta HL
	xor (hl)			;ca7c   ; 0x80, comparado, bit a bit, con hacia donde mira y si esta en el
	ld (hl),a			;ca7d   ; lo guarda donde apunta HL
	xor a			;ca7e   ; A a cero, y sin acarreo
	ld b,a			;ca7f
	ld hl,0d680h		;ca80   ; la cabeza
	ld (hl),00ah		;ca83   ; 0x0A, en la cabeza
	jr deja_su_postura		;ca85   ; la B
se_da_la_vuelta_1:
	bit 7,(hl)		;ca87   ; bit 7 de hacia donde mira y si esta en el aire?
	ld h,c			;ca89
	ld l,e			;ca8a
	ld b,000h		;ca8b
	ld a,004h		;ca8d
	jr z,se_da_la_vuelta_5		;ca8f   ; si: adelante, a 0xCAA8: todo y mira la rejilla
se_da_la_vuelta_2:
	ex af,af'			;ca91   ; guarda A en el otro juego: todo y mira la rejilla
	ld e,l			;ca92
	call choca_ahi		;ca93   ; guarda todo y mira la rejilla
	jr nz,se_da_la_vuelta_3		;ca96   ; no: adelante, a 0xCAA1
	dec hl			;ca98   ; HL, al byte de antes
	ex af,af'			;ca99   ; recupera el A guardado
	dec a			;ca9a
	jr nz,se_da_la_vuelta_2		;ca9b   ; no: atras, a 0xCA91: todo y mira la rejilla
	ld b,0ffh		;ca9d
	jr se_da_la_vuelta_6		;ca9f   ; adelante, a 0xCAB6: todo y mira la rejilla
se_da_la_vuelta_3:
	inc hl			;caa1   ; HL al byte siguiente, para la proxima
	inc hl			;caa2   ; HL al byte siguiente, para la proxima
se_da_la_vuelta_4:
	dec hl			;caa3   ; HL, al byte de antes
	ld c,h			;caa4
	ld e,l			;caa5
	jr deja_su_postura_1		;caa6   ; adelante, a 0xCAF7: la X del monstruo
se_da_la_vuelta_5:
	ex af,af'			;caa8   ; guarda A en el otro juego: todo y mira la rejilla
	ld e,l			;caa9
	call choca_ahi		;caaa   ; guarda todo y mira la rejilla
	jr nz,se_da_la_vuelta_4		;caad   ; no: atras, a 0xCAA3
	inc hl			;caaf   ; HL al byte siguiente, para la proxima
	ex af,af'			;cab0   ; recupera el A guardado
	dec a			;cab1
	jr nz,se_da_la_vuelta_5		;cab2   ; no: atras, a 0xCAA8: todo y mira la rejilla
	ld b,0ffh		;cab4
se_da_la_vuelta_6:
	ld e,l			;cab6
mira_si_cae:		; Si no hay suelo debajo
	inc d			;cab7
	push bc			;cab8   ; guarda BC mientras llama a choca_ahi
	ld b,000h		;cab9
	call choca_ahi		;cabb   ; guarda todo y mira la rejilla
	pop bc			;cabe   ; BC otra vez, como en 0xCAB8
	dec d			;cabf
	and a			;cac0   ; es cero? (todo y mira la rejilla)
	jr nz,mira_si_cae_1		;cac1   ; no: adelante, a 0xCAD6: el paso de andar
	push hl			;cac3   ; guarda HL: hace falta para otra cosa (hacia donde mira y si esta en el aire)
	ld hl,0d678h		;cac4   ; hacia donde mira y si esta en el aire
	set 1,(hl)		;cac7   ; pone el bit 1 de hacia donde mira y si esta en el aire
	res 0,(hl)		;cac9   ; quita el bit 0 de hacia donde mira y si esta en el aire
	set 4,(hl)		;cacb   ; pone el bit 4 de hacia donde mira y si esta en el aire
	set 3,(hl)		;cacd   ; pone el bit 3 de hacia donde mira y si esta en el aire
	ld hl,0cc27h		;cacf   ; lo que baja
	ld (0d67dh),hl		;cad2   ; guarda la curva del salto
	pop hl			;cad5   ; HL otra vez, como en 0xCAC3
mira_si_cae_1:
	ld c,h			;cad6
	ld a,b			;cad7
	cp 0ffh		;cad8   ; es 0xFF?
	jr nz,deja_su_postura_1		;cada   ; no: adelante, a 0xCAF7: la X del monstruo
	ld hl,0d67ch		;cadc   ; el paso de andar
	ld a,(hl)			;cadf   ; lee el paso de andar
	bit 0,a		;cae0   ; bit 0 del paso de andar?
	jr nz,paso_siguiente		;cae2   ; si: de los cuatro de andar
	xor a			;cae4   ; A a cero, y sin acarreo
	jr paso_siguiente_1		;cae5   ; adelante, a 0xCAEE
paso_siguiente:		; De los cuatro de andar
	and 002h		;cae7   ; el paso de andar: solo los bits de 2
	ld a,001h		;cae9
	jr z,paso_siguiente_1		;caeb   ; si: adelante, a 0xCAEE
	inc a			;caed
paso_siguiente_1:
	inc (hl)			;caee   ; el paso de andar + 1
	ld b,a			;caef
	jr deja_su_postura_1		;caf0   ; adelante, a 0xCAF7: la X del monstruo
deja_su_postura:		; La B
	ld hl,0d67ch		;caf2   ; el paso de andar
	ld (hl),001h		;caf5   ; 1, en el paso de andar
deja_su_postura_1:
	ld (0d679h),de		;caf7   ; guarda la X del monstruo
pintalo_y_guardalo:		; Sitio y postura
	call pon_la_sombra		;cafb   ; debajo del monstruo
	call pinta_al_monstruo		;cafe   ; con su vaina, su disparo y los demas
pintalo_y_guardalo_1:
	ld a,c			;cb01
	ld (0d67bh),a		;cb02   ; guarda en que pantalla de la sala esta
	ld hl,0d678h		;cb05   ; hacia donde mira y si esta en el aire
	ld a,(0d71ah)		;cb08   ; si acaba de dejar una vaina
	and a			;cb0b   ; es cero? (si acaba de dejar una vaina)
	push af			;cb0c   ; guarda A y banderas mientras llama a pinta_la_cabeza y pintalo_en_la_sala
	ld a,b			;cb0d
	jr z,pintalo_y_guardalo_3		;cb0e   ; si: adelante, a 0xCB25: la postura
	ld b,07dh		;cb10
	ld a,d			;cb12
	add a,006h		;cb13   ; A + 6
	ld d,a			;cb15
	bit 7,(hl)		;cb16   ; bit 7 de hacia donde mira y si esta en el aire?
	jr z,pintalo_y_guardalo_2		;cb18   ; no: adelante, a 0xCB1E: la espera al andar
	ld a,e			;cb1a
	sub 008h		;cb1b   ; A - 8
	ld e,a			;cb1d
pintalo_y_guardalo_2:
	ld a,003h		;cb1e   ; 3, para la espera al andar
	ld (0d7abh),a		;cb20   ; guarda la espera al andar
	ld a,006h		;cb23   ; 6, para la postura
pintalo_y_guardalo_3:
	ld (0d67fh),a		;cb25   ; guarda la postura
	ld a,b			;cb28
	cp 003h		;cb29   ; 3?
	call c,pinta_la_cabeza		;cb2b   ; se mueve por su cuenta
	ld a,(hl)			;cb2e   ; lee el byte que toca
	ld h,c			;cb2f
	ld c,000h		;cb30
	and 080h		;cb32   ; A: solo los bits de 0x80
	call pintalo_en_la_sala		;cb34   ; corrigiendo lo que cambia al mirar al otro lado
	pop af			;cb37   ; A y banderas otra vez, como en 0xCB0C
	ret z			;cb38   ; sale de pintalo_y_guardalo si es cero: corrigiendo lo que cambia al mirar al otro
	ld hl,002bch		;cb39
	ld de,003deh		;cb3c
	jp 07210h		;cb3f   ; suma DE al nivel vital y HL al ataque
pinta_la_cabeza:		; Se mueve por su cuenta
	ld a,r		;cb42   ; un numero al azar: el registro R
	and 00fh		;cb44   ; un numero al azar: solo los bits de 0x0F
	push bc			;cb46   ; guarda BC mientras llama a pintalo_en_la_sala
	ld a,(0d680h)		;cb47   ; la cabeza
	jr nz,pinta_la_cabeza_2		;cb4a   ; no: adelante, a 0xCB5C
	ld a,(0d64eh)		;cb4c   ; un numero que cambia en cada interrupcion
	and 00fh		;cb4f   ; un numero que cambia en cada interrupcion: solo los bits de 0x0F
	add a,00ah		;cb51   ; un numero que cambia en cada interrupcion + 0x0A
	cp 00eh		;cb53   ; un numero que cambia en cada interrupcion: 0x0E?
	jr c,pinta_la_cabeza_1		;cb55   ; si: adelante, a 0xCB59: la cabeza
	ld a,00ah		;cb57   ; 0x0A, para la cabeza
pinta_la_cabeza_1:
	ld (0d680h),a		;cb59   ; guarda la cabeza
pinta_la_cabeza_2:
	ld b,a			;cb5c   ; 0x0A, para la cabeza, a B
	ld a,(hl)			;cb5d   ; lee el byte que toca
	push hl			;cb5e   ; guarda HL mientras llama a pintalo_en_la_sala
	push de			;cb5f   ; guarda DE mientras llama a pintalo_en_la_sala
	and 080h		;cb60   ; A: solo los bits de 0x80
	ld h,c			;cb62
	ld c,000h		;cb63
	call pintalo_en_la_sala		;cb65   ; corrigiendo lo que cambia al mirar al otro lado
	pop de			;cb68   ; DE otra vez, como en 0xCB5F
	pop hl			;cb69   ; HL otra vez, como en 0xCB5E
	ld a,d			;cb6a
	add a,007h		;cb6b   ; A + 7
	ld d,a			;cb6d
	pop bc			;cb6e   ; BC otra vez, como en 0xCB46
	ret			;cb6f   ; fin de pinta_la_cabeza
en_el_aire:		; Sigue la curva del salto o de la caida
	ld hl,0d678h		;cb70   ; hacia donde mira y si esta en el aire
	ld ix,(0d67dh)		;cb73   ; la curva del salto
	ld a,(ix+000h)		;cb77   ; hacia donde mira y si esta en el aire
	ld c,a			;cb7a   ; hacia donde mira y si esta en el aire, a C
	inc ix		;cb7b   ; IX al byte siguiente: la curva del salto
	ld (0d67dh),ix		;cb7d   ; guarda la curva del salto
	ld ix,0d678h		;cb81   ; hacia donde mira y si esta en el aire
	ld b,008h		;cb85
	bit 3,(hl)		;cb87   ; bit 3 de hacia donde mira y si esta en el aire?
	jr z,en_el_aire_1		;cb89   ; no: adelante, a 0xCB8C: la cabeza
	inc b			;cb8b
en_el_aire_1:
	cp 0ffh		;cb8c   ; es 0xFF?
	jr nz,en_el_aire_2		;cb8e   ; no: adelante, a 0xCB9A: en que pantalla de la sala esta
	ld a,00ah		;cb90   ; 0x0A, para la cabeza
	ld (0d680h),a		;cb92   ; guarda la cabeza
	set 3,(hl)		;cb95   ; pone el bit 3 de hacia donde mira y si esta en el aire
	xor a			;cb97   ; A a cero, y sin acarreo
	ld b,a			;cb98
	ld c,a			;cb99
en_el_aire_2:
	ld a,(0d67bh)		;cb9a   ; en que pantalla de la sala esta
	ld h,a			;cb9d   ; en que pantalla de la sala esta, a H
	ld a,c			;cb9e
	and a			;cb9f   ; mira si A es cero
	jr z,en_el_aire_de_lado		;cba0   ; si: mientras no choque
	bit 3,(ix+000h)		;cba2   ; mira el bit 3: hacia donde mira y si esta en el aire
	jr z,en_el_aire_5		;cba6   ; si: adelante, a 0xCBC7: todo y mira la rejilla
en_el_aire_3:
	ex af,af'			;cba8   ; guarda A en el otro juego: todo y mira la rejilla
	inc d			;cba9
	call choca_ahi		;cbaa   ; guarda todo y mira la rejilla
	jr z,en_el_aire_4		;cbad   ; si: adelante, a 0xCBC1
	dec d			;cbaf
	set 0,(ix+000h)		;cbb0   ; pone el bit 0: hacia donde mira y si esta en el aire
	res 1,(ix+000h)		;cbb4   ; quita el bit 1: hacia donde mira y si esta en el aire
	ld b,007h		;cbb8
	ld a,012h		;cbba
	call suena_el_paso_1		;cbbc   ; adelante, a 0xD18F: efecto A
	jr en_el_aire_de_lado		;cbbf   ; mientras no choque
en_el_aire_4:
	ex af,af'			;cbc1   ; recupera el A guardado
	dec a			;cbc2
	jr nz,en_el_aire_3		;cbc3   ; no: atras, a 0xCBA8: todo y mira la rejilla
	jr en_el_aire_de_lado		;cbc5   ; mientras no choque
en_el_aire_5:
	ex af,af'			;cbc7   ; guarda A en el otro juego: todo y mira la rejilla
	dec d			;cbc8
	call choca_ahi		;cbc9   ; guarda todo y mira la rejilla
	jr z,en_el_aire_6		;cbcc   ; si: adelante, a 0xCBE1: mira el bit 4
	inc d			;cbce
	push hl			;cbcf   ; guarda HL: hace falta para otra cosa (hacia donde mira y si esta en el aire)
	ld hl,0d678h		;cbd0   ; hacia donde mira y si esta en el aire
	set 3,(hl)		;cbd3   ; pone el bit 3 de hacia donde mira y si esta en el aire
	ld hl,0cc27h		;cbd5   ; lo que baja
	ld (0d67dh),hl		;cbd8   ; guarda la curva del salto
	pop hl			;cbdb   ; HL otra vez: el efecto 13
	call suena_el_paso		;cbdc   ; el efecto 13
	jr en_el_aire_de_lado		;cbdf   ; mientras no choque
en_el_aire_6:
	ex af,af'			;cbe1   ; recupera el A guardado
	dec a			;cbe2
	jr nz,en_el_aire_5		;cbe3   ; no: atras, a 0xCBC7: todo y mira la rejilla
en_el_aire_de_lado:		; Mientras no choque
	ld l,e			;cbe5
	bit 4,(ix+000h)		;cbe6   ; mira el bit 4: hacia donde mira y si esta en el aire
	jr nz,en_el_aire_de_lado_5		;cbea   ; no: adelante, a 0xCC1B
	ld a,(0d65eh)		;cbec   ; lo que avanza al saltar
	bit 7,(ix+000h)		;cbef   ; mira el bit 7: hacia donde mira y si esta en el aire
	jr nz,en_el_aire_de_lado_4		;cbf3   ; no: adelante, a 0xCC0F: todo y mira la rejilla
en_el_aire_de_lado_1:
	ex af,af'			;cbf5   ; guarda A en el otro juego: todo y mira la rejilla
	inc hl			;cbf6   ; HL al byte siguiente, para la proxima
	ld e,l			;cbf7
	call choca_ahi		;cbf8   ; guarda todo y mira la rejilla
	jr nz,en_el_aire_de_lado_3		;cbfb   ; no: adelante, a 0xCC05: pone el bit 4
	ex af,af'			;cbfd   ; recupera el A guardado
	dec a			;cbfe   ; lo que avanza al saltar - 1
	jr nz,en_el_aire_de_lado_1		;cbff   ; no: atras, a 0xCBF5: todo y mira la rejilla
	jr en_el_aire_de_lado_5		;cc01   ; adelante, a 0xCC1B
en_el_aire_de_lado_2:
	inc hl			;cc03   ; HL al byte siguiente, para la proxima
	inc hl			;cc04   ; HL al byte siguiente, para la proxima
en_el_aire_de_lado_3:
	dec hl			;cc05   ; HL, al byte de antes
	set 4,(ix+000h)		;cc06   ; pone el bit 4: hacia donde mira y si esta en el aire
	call suena_el_paso		;cc0a   ; el efecto 13
	jr en_el_aire_de_lado_5		;cc0d   ; adelante, a 0xCC1B
en_el_aire_de_lado_4:
	ex af,af'			;cc0f   ; guarda A en el otro juego: todo y mira la rejilla
	dec hl			;cc10   ; HL, al byte de antes
	ld e,l			;cc11
	call choca_ahi		;cc12   ; guarda todo y mira la rejilla
	jr nz,en_el_aire_de_lado_2		;cc15   ; no: atras, a 0xCC03: pone el bit 4
	ex af,af'			;cc17   ; recupera el A guardado
	dec a			;cc18   ; lo que avanza al saltar - 1
	jr nz,en_el_aire_de_lado_4		;cc19   ; no: atras, a 0xCC0F: todo y mira la rejilla
en_el_aire_de_lado_5:
	ld e,l			;cc1b
	ld c,h			;cc1c
	jp deja_su_postura		;cc1d   ; la B

; ----------------------------------------------------------------------
; DATOS curva_del_salto: Lo que sube cada imagen
;   0xcc20..0xcc27  (7 bytes)
DATA_curva_del_salto:
	defb 00eh,00ch,00ah,008h,006h,004h,002h	; cc20

; ----------------------------------------------------------------------
; DATOS curva_de_la_caida: Lo que baja
;   0xcc27..0xcc41  (26 bytes)
DATA_curva_de_la_caida:
	defb 0ffh,002h,004h,006h,008h,00ah,00ch,00eh,010h,012h,014h,017h,019h,01bh,01dh,01fh	; cc27  ................
	defb 021h,023h,025h,027h,029h,02bh,02dh,02fh,031h,033h	; cc37  !#%')+-/13

; ======================================================================
; CODIGO 0xcc41..0xd197  (1366 bytes)
; ======================================================================


devora:		; Quince imagenes, y cada una da fuerza
	ld d,065h		;cc41
	ld ix,0d7aah		;cc43   ; la cuenta de devorar
	ld a,(ix+000h)		;cc47   ; la cuenta de devorar
	cp 010h		;cc4a   ; la cuenta de devorar: 0x10?
	jr nz,devora_1		;cc4c   ; no: adelante, a 0xCC54
	ld b,007h		;cc4e
	ld d,058h		;cc50
	jr devora_3		;cc52   ; adelante, a 0xCC7A: la cuenta de devorar, uno menos
devora_1:
	and a			;cc54   ; mira si A es cero
	jr nz,devora_2		;cc55   ; no: adelante, a 0xCC63
	res 5,(hl)		;cc57   ; quita el bit 5 de hacia donde mira y si esta en el aire
	ld b,007h		;cc59
	ld d,058h		;cc5b
	ld (ix+000h),000h		;cc5d   ; la cuenta de devorar, a cero
	jr devora_4		;cc61   ; adelante, a 0xCC7D: la B
devora_2:
	and 001h		;cc63   ; A: solo los bits de 1
	add a,00fh		;cc65   ; A + 0x0F
	ld b,a			;cc67
	push de			;cc68   ; guarda DE: hace falta para otra cosa
	push hl			;cc69   ; guarda HL: hace falta para otra cosa (suma DE al nivel vital y HL al ataque)
	ld a,01ah		;cc6a
	call suena_el_paso_1		;cc6c   ; adelante, a 0xD18F: efecto A
	ld hl,0000dh		;cc6f
	ld de,00008h		;cc72
	call 07210h		;cc75   ; suma DE al nivel vital y HL al ataque
	pop hl			;cc78   ; HL otra vez: la cuenta de devorar, uno menos
	pop de			;cc79   ; DE otra vez: la cuenta de devorar, uno menos
devora_3:
	dec (ix+000h)		;cc7a   ; la cuenta de devorar, uno menos
devora_4:
	jp deja_su_postura		;cc7d   ; la B
en_un_conducto:		; Se arrastra
	ld ix,0d678h		;cc80   ; hacia donde mira y si esta en el aire
	ld hl,0d677h		;cc84   ; el mando
	bit 3,(hl)		;cc87   ; bit 3 del mando?
	jr z,en_un_conducto_2		;cc89   ; no: adelante, a 0xCCA8
	ld a,d			;cc8b
	cp 044h		;cc8c   ; 0x44?
	jr c,en_un_conducto_1		;cc8e   ; si: adelante, a 0xCC97
	cp 050h		;cc90   ; 0x50?
	jr nz,en_un_conducto_2		;cc92   ; no: adelante, a 0xCCA8
	call suena_el_paso		;cc94   ; el efecto 13
en_un_conducto_1:
	ld a,014h		;cc97
	ld d,03ch		;cc99
	cp b			;cc9b
	ld b,a			;cc9c
	jp z,en_un_conducto_14		;cc9d   ; si: adelante, a 0xCD2B
	ld d,041h		;cca0
	call suena_el_paso		;cca2   ; el efecto 13
	jp deja_su_postura_1		;cca5   ; atras, a 0xCAF7: la X del monstruo
en_un_conducto_2:
	ld a,b			;cca8
	cp 014h		;cca9   ; 0x14?
	jr nz,en_un_conducto_3		;ccab   ; no: adelante, a 0xCCB4
	ld b,012h		;ccad
	ld d,046h		;ccaf
	jp deja_su_postura_1		;ccb1   ; atras, a 0xCAF7: la X del monstruo
en_un_conducto_3:
	ld a,d			;ccb4
	cp 046h		;ccb5   ; 0x46?
	jr nz,en_un_conducto_4		;ccb7   ; no: adelante, a 0xCCC3
	ld d,050h		;ccb9
	ld h,c			;ccbb
	ld a,012h		;ccbc
	call suena_el_paso_1		;ccbe   ; adelante, a 0xD18F: efecto A
	jr en_un_conducto_11		;ccc1   ; adelante, a 0xCD16: el paso de andar
en_un_conducto_4:
	bit 0,(hl)		;ccc3   ; bit 0 del mando?
	ld d,050h		;ccc5
	ld a,002h		;ccc7
	jr z,en_un_conducto_6		;ccc9   ; si: adelante, a 0xCCEB: pone el bit 7
	ld h,c			;cccb
	ld l,e			;cccc
	res 7,(ix+000h)		;cccd   ; quita el bit 7: hacia donde mira y si esta en el aire
en_un_conducto_5:
	ex af,af'			;ccd1   ; guarda A en el otro juego
	inc hl			;ccd2   ; HL al byte siguiente, para la proxima
	inc hl			;ccd3   ; HL al byte siguiente, para la proxima
	push hl			;ccd4   ; guarda HL mientras llama a choca_ahi
	push bc			;ccd5   ; guarda BC mientras llama a choca_ahi
	ld bc,0001ch		;ccd6   ; 28: para sumarlo
	add hl,bc			;ccd9   ; HL + 28: para sumarlo
	ld e,l			;ccda   ; 28: para sumarlo, byte bajo, a E
	ld b,000h		;ccdb
	call choca_ahi		;ccdd   ; guarda todo y mira la rejilla
	pop bc			;cce0   ; BC otra vez, como en 0xCCD5
	pop hl			;cce1   ; HL otra vez, como en 0xCCD4
	ld e,l			;cce2
	jr nz,en_un_conducto_8		;cce3   ; no: adelante, a 0xCD06
	ex af,af'			;cce5   ; recupera el A guardado
	dec a			;cce6
	jr nz,en_un_conducto_5		;cce7   ; no: atras, a 0xCCD1
	jr en_un_conducto_11		;cce9   ; adelante, a 0xCD16: el paso de andar
en_un_conducto_6:
	bit 1,(hl)		;cceb   ; bit 1 del mando?
	jr z,en_un_conducto_14		;cced   ; no: adelante, a 0xCD2B
	ld h,c			;ccef
	ld l,e			;ccf0
	set 7,(ix+000h)		;ccf1   ; pone el bit 7: hacia donde mira y si esta en el aire
en_un_conducto_7:
	ex af,af'			;ccf5   ; guarda A en el otro juego
	dec hl			;ccf6   ; HL, al byte de antes
	dec hl			;ccf7   ; HL, al byte de antes
	ld e,l			;ccf8
	ld a,h			;ccf9
	and a			;ccfa   ; mira si A es cero
	call nz,choca_ahi		;ccfb   ; guarda todo y mira la rejilla
	jr nz,en_un_conducto_9		;ccfe   ; no: adelante, a 0xCD0A: el paso de andar
	ex af,af'			;cd00   ; recupera el A guardado
	dec a			;cd01
	jr nz,en_un_conducto_7		;cd02   ; no: atras, a 0xCCF5
	jr en_un_conducto_11		;cd04   ; adelante, a 0xCD16: el paso de andar
en_un_conducto_8:
	dec hl			;cd06   ; HL, al byte de antes
	dec hl			;cd07   ; HL, al byte de antes
	jr en_un_conducto_10		;cd08   ; adelante, a 0xCD0C: el paso de andar
en_un_conducto_9:
	inc hl			;cd0a   ; HL al byte siguiente, para la proxima
	inc hl			;cd0b   ; HL al byte siguiente, para la proxima
en_un_conducto_10:
	ld c,h			;cd0c
	ld e,l			;cd0d
	ld hl,0d67ch		;cd0e   ; el paso de andar
	ld (hl),000h		;cd11   ; 0, en el paso de andar
	jp deja_su_postura_1		;cd13   ; atras, a 0xCAF7: la X del monstruo
en_un_conducto_11:
	ld c,h			;cd16
	ld hl,0d67ch		;cd17   ; el paso de andar
	bit 0,(hl)		;cd1a   ; bit 0 del paso de andar?
	jr nz,en_un_conducto_12		;cd1c   ; si: adelante, a 0xCD22
	ld b,012h		;cd1e
	jr en_un_conducto_13		;cd20   ; adelante, a 0xCD2A
en_un_conducto_12:
	bit 1,(hl)		;cd22   ; bit 1 del paso de andar?
	ld b,011h		;cd24
	jr z,en_un_conducto_13		;cd26   ; si: adelante, a 0xCD2A
	ld b,013h		;cd28
en_un_conducto_13:
	inc (hl)			;cd2a   ; el paso de andar + 1
en_un_conducto_14:
	push hl			;cd2b   ; guarda HL: hace falta para otra cosa (el mando)
	push de			;cd2c   ; guarda DE: hace falta para otra cosa (el mando)
	call deja_su_postura_1		;cd2d   ; atras, a 0xCAF7: la X del monstruo
	pop de			;cd30   ; DE otra vez: el mando
	pop hl			;cd31   ; HL otra vez: el mando
	ld a,(0d677h)		;cd32   ; el mando
	bit 2,a		;cd35   ; bit 2 del mando?
	ld d,02ch		;cd37
	jp nz,mira_las_trampillas		;cd39   ; no: si esta debajo de una, cambia de sala
	ret			;cd3c   ; fin de en_un_conducto
en_el_exterior:		; Con sombra
	call borra_la_sombra		;cd3d   ; la de la vuelta anterior
	jp en_una_sala_normal		;cd40   ; andar, saltar, agacharse
borra_la_sombra:		; La de la vuelta anterior
	ld a,(0d73ch)		;cd43   ; que clase de sala es
	cp 002h		;cd46   ; que clase de sala es: 2?
	ret nz			;cd48   ; sale de borra_la_sombra si no es igual (que clase de sala es)
	push de			;cd49   ; guarda DE mientras llama a pintalo_en_la_sala
	push bc			;cd4a   ; guarda BC mientras llama a pintalo_en_la_sala
	ld hl,0d7ach		;cd4b   ; si hay sombra en el suelo
	ld a,(hl)			;cd4e   ; lee si hay sombra en el suelo
	and a			;cd4f   ; mira si A es cero
	jr nz,borra_la_sombra_1		;cd50   ; no: adelante, a 0xCD56: donde esta la sombra
	ld (hl),001h		;cd52   ; 1, en si hay sombra en el suelo
	jr borra_la_sombra_2		;cd54   ; adelante, a 0xCD74
borra_la_sombra_1:
	ld de,(0d7adh)		;cd56   ; donde esta la sombra
	ld a,021h		;cd5a
	ld c,000h		;cd5c
	ld b,028h		;cd5e
	call pintalo_en_la_sala		;cd60   ; corrigiendo lo que cambia al mirar al otro lado
	ld de,(0d69bh)		;cd63   ; donde estaba la sombra del disparo
	ld a,d			;cd67   ; donde estaba la sombra del disparo, byte alto, a A
	and a			;cd68   ; mira si A es cero
	jr z,borra_la_sombra_2		;cd69   ; si: adelante, a 0xCD74
	ld b,063h		;cd6b
	ld a,021h		;cd6d
	ld c,000h		;cd6f
	call pintalo_en_la_sala		;cd71   ; corrigiendo lo que cambia al mirar al otro lado
borra_la_sombra_2:
	pop bc			;cd74   ; BC otra vez, como en 0xCD4A
	pop de			;cd75   ; DE otra vez, como en 0xCD49
	ret			;cd76   ; fin de borra_la_sombra
pon_la_sombra:		; Debajo del monstruo
	ld a,(0d73ch)		;cd77   ; que clase de sala es
	cp 002h		;cd7a   ; que clase de sala es: 2?
	ret nz			;cd7c   ; sale de pon_la_sombra si no es igual (que clase de sala es)
	push de			;cd7d   ; guarda DE mientras llama a pintalo_en_la_sala
	push bc			;cd7e   ; guarda BC mientras llama a pintalo_en_la_sala
	ld a,e			;cd7f
	sub 008h		;cd80   ; A - 8
	ld e,a			;cd82
	jr c,pon_la_sombra_1		;cd83   ; si: adelante, a 0xCD90
	ld a,c			;cd85
	cp 001h		;cd86   ; 1?
	jr z,pon_la_sombra_2		;cd88   ; si: adelante, a 0xCD92
	jr c,pon_la_sombra_1		;cd8a   ; si: adelante, a 0xCD90
	ld e,0d8h		;cd8c
	jr pon_la_sombra_2		;cd8e   ; adelante, a 0xCD92
pon_la_sombra_1:
	ld e,000h		;cd90
pon_la_sombra_2:
	ld a,d			;cd92
	cp 098h		;cd93   ; 0x98?
	jr c,pon_la_sombra_3		;cd95   ; si: adelante, a 0xCD9F: donde esta la sombra
	ld d,098h		;cd97
	cp 0c0h		;cd99   ; 0xC0?
	jr c,pon_la_sombra_3		;cd9b   ; si: adelante, a 0xCD9F: donde esta la sombra
	ld d,000h		;cd9d
pon_la_sombra_3:
	ld (0d7adh),de		;cd9f   ; guarda donde esta la sombra
	ld b,028h		;cda3
	ld a,004h		;cda5
	ld c,000h		;cda7
	call pintalo_en_la_sala		;cda9   ; corrigiendo lo que cambia al mirar al otro lado
	pop bc			;cdac   ; BC otra vez, como en 0xCD7E
	pop de			;cdad   ; DE otra vez, como en 0xCD7D
	ret			;cdae   ; fin de pon_la_sombra
en_el_ascensor:		; Sube o baja con el
	ld a,b			;cdaf
	cp 014h		;cdb0   ; 0x14?
	jr nc,en_el_ascensor_1		;cdb2   ; no: adelante, a 0xCDC1
	ld hl,0d7afh		;cdb4   ; la cuenta del ascensor
	ld a,(hl)			;cdb7   ; lee la cuenta del ascensor
	inc (hl)			;cdb8   ; la cuenta del ascensor + 1
	cp 001h		;cdb9   ; la cuenta del ascensor: 1?
	jp nz,deja_su_postura		;cdbb   ; no: la B
	ld (hl),000h		;cdbe   ; 0, en la cuenta del ascensor
	ld a,b			;cdc0
en_el_ascensor_1:
	cp 004h		;cdc1   ; 4?
	jr nz,en_el_ascensor_2		;cdc3   ; no: adelante, a 0xCDCA
	ld b,002h		;cdc5
	jp deja_su_postura		;cdc7   ; la B
en_el_ascensor_2:
	cp 002h		;cdca   ; 2?
	jr nz,en_el_ascensor_3		;cdcc   ; no: adelante, a 0xCDD5: si va en el ascensor
	ld b,005h		;cdce
	ld (hl),0fdh		;cdd0   ; 0xFD, en la cuenta del ascensor
	jp deja_su_postura		;cdd2   ; la B
en_el_ascensor_3:
	ld hl,0d682h		;cdd5   ; si va en el ascensor
	ld ix,0d677h		;cdd8   ; el mando
	ld e,068h		;cddc
	bit 0,(hl)		;cdde   ; bit 0 de si va en el ascensor?
	ld a,(0d7a8h)		;cde0   ; a donde va el ascensor
	jr nz,en_el_ascensor_7		;cde3   ; no: adelante, a 0xCE0A
	bit 1,a		;cde5   ; bit 1 de a donde va el ascensor?
	jr nz,en_el_ascensor_4		;cde7   ; si: adelante, a 0xCDEE: mira el bit 2: el mando
	ld a,d			;cde9
	cp 020h		;cdea   ; 0x20?
	jr c,en_el_ascensor_6		;cdec   ; si: adelante, a 0xCE01: el efecto 13
en_el_ascensor_4:
	dec d			;cdee
	dec d			;cdef
	dec d			;cdf0
	dec d			;cdf1
	bit 2,(ix+000h)		;cdf2   ; mira el bit 2: el mando
	jr z,en_el_ascensor_9		;cdf6   ; si: adelante, a 0xCE26
en_el_ascensor_5:
	ld a,(ix+000h)		;cdf8   ; el mando
	and 00ch		;cdfb   ; el mando: solo los bits de 0x0C
	cp 00ch		;cdfd   ; el mando: 0x0C?
	jr z,en_el_ascensor_9		;cdff   ; si: adelante, a 0xCE26
en_el_ascensor_6:
	ld a,003h		;ce01   ; 3, para guardarloa en si va en el ascensor
	xor (hl)			;ce03   ; 3, comparado, bit a bit, con si va en el ascensor
	ld (hl),a			;ce04   ; lo guarda en si va en el ascensor
	call suena_el_paso		;ce05   ; el efecto 13
	jr en_el_ascensor_9		;ce08   ; adelante, a 0xCE26
en_el_ascensor_7:
	bit 1,(hl)		;ce0a   ; bit 1 de si va en el ascensor?
	jp nz,en_el_ascensor_13		;ce0c   ; si: adelante, a 0xCEAD: el mando
	bit 0,a		;ce0f   ; bit 0 de a donde va el ascensor?
	jr nz,en_el_ascensor_8		;ce11   ; si: adelante, a 0xCE1C: mira el bit 3: el mando
	ld a,d			;ce13
	cp 078h		;ce14   ; 0x78?
	jr c,en_el_ascensor_8		;ce16   ; si: adelante, a 0xCE1C: mira el bit 3: el mando
	cp 080h		;ce18   ; 0x80?
	jr c,en_el_ascensor_6		;ce1a   ; si: atras, a 0xCE01: el efecto 13
en_el_ascensor_8:
	inc d			;ce1c
	inc d			;ce1d
	inc d			;ce1e
	inc d			;ce1f
	bit 3,(ix+000h)		;ce20   ; mira el bit 3: el mando
	jr nz,en_el_ascensor_5		;ce24   ; no: atras, a 0xCDF8: el mando
en_el_ascensor_9:
	ld a,d			;ce26
	cp 052h		;ce27   ; 0x52?
	jr c,en_el_ascensor_10		;ce29   ; si: adelante, a 0xCE44: la X del monstruo
	cp 058h		;ce2b   ; 0x58?
	jr nc,en_el_ascensor_10		;ce2d   ; no: adelante, a 0xCE44: la X del monstruo
	ld a,(ix+000h)		;ce2f   ; el mando
	and 003h		;ce32   ; el mando: solo los bits de 3
	jr z,en_el_ascensor_10		;ce34   ; si: adelante, a 0xCE44: la X del monstruo
	ld a,017h		;ce36
	call suena_el_paso_1		;ce38   ; adelante, a 0xD18F: efecto A
	ld a,0fch		;ce3b   ; 0xFC, para guardarloa donde apunta HL
	and (hl)			;ce3d   ; 0xFC, solo lo comun con .
	ld (hl),a			;ce3e   ; lo guarda donde apunta HL
	ld d,058h		;ce3f
	ld b,005h		;ce41
	scf			;ce43   ; acarreo: en_el_ascensor dice que no
en_el_ascensor_10:
	ld (0d679h),de		;ce44   ; guarda la X del monstruo
	ld a,r		;ce48   ; un numero al azar: el registro R
	and 007h		;ce4a   ; un numero al azar: solo los bits de 7
	ld c,a			;ce4c   ; un numero al azar, a C
	ld a,b			;ce4d
	ld b,015h		;ce4e
	cp b			;ce50
	ld a,c			;ce51   ; un numero al azar, a A
	jr nz,en_el_ascensor_11		;ce52   ; no: adelante, a 0xCE56: la postura
	ld b,029h		;ce54
en_el_ascensor_11:
	ld a,019h		;ce56
	call suena_el_paso_1		;ce58   ; adelante, a 0xD18F: efecto A
	ld a,b			;ce5b
	ld (0d67fh),a		;ce5c   ; guarda la postura
	ld c,000h		;ce5f
	push af			;ce61   ; guarda A y banderas mientras llama a pintalo_en_la_sala
	ld hl,0d67ch		;ce62   ; el paso de andar
	inc (hl)			;ce65   ; el paso de andar + 1
	ld a,(hl)			;ce66   ; lee el paso de andar
	and 002h		;ce67   ; el paso de andar: solo los bits de 2
	rrca			;ce69   ; el paso de andar: gira a la derecha
	rrca			;ce6a   ; el paso de andar: gira a la derecha
	ld h,001h		;ce6b
	call pintalo_en_la_sala		;ce6d   ; corrigiendo lo que cambia al mirar al otro lado
	pop af			;ce70   ; A y banderas otra vez, como en 0xCE61
	jr c,en_el_ascensor_12		;ce71   ; si: adelante, a 0xCEA9: con su vaina, su disparo y los demas
	ld e,068h		;ce73
	ld d,000h		;ce75
	ld c,d			;ce77
	ld h,001h		;ce78
	ld a,021h		;ce7a
	ld b,026h		;ce7c
	call pintalo_en_la_sala		;ce7e   ; corrigiendo lo que cambia al mirar al otro lado
	ld d,080h		;ce81
	inc b			;ce83
	call pintalo_en_la_sala		;ce84   ; corrigiendo lo que cambia al mirar al otro lado
	ld a,(0d7a8h)		;ce87   ; a donde va el ascensor
	bit 0,a		;ce8a   ; bit 0 de a donde va el ascensor?
	ld a,000h		;ce8c
	ld d,0a0h		;ce8e
	ld b,025h		;ce90
	call nz,pintalo_en_la_sala		;ce92   ; corrigiendo lo que cambia al mirar al otro lado
	ld d,020h		;ce95
	call pintalo_en_la_sala		;ce97   ; corrigiendo lo que cambia al mirar al otro lado
	ld d,040h		;ce9a
	ld a,(0d682h)		;ce9c   ; si va en el ascensor
	cpl			;ce9f
	and 001h		;cea0   ; si va en el ascensor: solo los bits de 1
	rrca			;cea2   ; si va en el ascensor: gira a la derecha
	rrca			;cea3   ; si va en el ascensor: gira a la derecha
	ld b,023h		;cea4
	call pintalo_en_la_sala		;cea6   ; corrigiendo lo que cambia al mirar al otro lado
en_el_ascensor_12:
	call pinta_al_monstruo		;cea9   ; con su vaina, su disparo y los demas
	ret			;ceac   ; fin de en_el_ascensor
en_el_ascensor_13:
	ld a,(ix+000h)		;cead   ; el mando
	and 00ch		;ceb0   ; el mando: solo los bits de 0x0C
	jp z,en_el_ascensor_9		;ceb2   ; si: atras, a 0xCE26
	rrca			;ceb5   ; el mando: gira a la derecha
	rrca			;ceb6   ; el mando: gira a la derecha
	ld (hl),a			;ceb7   ; lo guarda donde apunta HL
	jp en_el_ascensor_9		;ceb8   ; atras, a 0xCE26
le_pasa_algo:		; Tragado, arrastrado, partido en dos o muerto
	cp 002h		;cebb   ; 2?
	jr c,le_pasa_algo_1		;cebd   ; si: adelante, a 0xCECA: la de la vuelta anterior
	jp z,se_lo_llevan		;cebf   ; si: el suceso 2
	cp 004h		;cec2   ; 4?
	jp z,rodando		;cec4   ; si: el suceso 4
	jp c,salta_la_cabeza		;cec7   ; si: el suceso 3
le_pasa_algo_1:
	call borra_la_sombra		;ceca   ; la de la vuelta anterior
	ld a,b			;cecd
	cp 019h		;cece   ; 0x19?
	jr nz,cae_en_dos_trozos_1		;ced0   ; no: adelante, a 0xCEF2: HL puntos hacia donde mira
cae_en_dos_trozos:		; Con el charco
	ld h,c			;ced2
	push bc			;ced3   ; guarda BC mientras llama a pintalo_en_la_sala
	push de			;ced4   ; guarda DE mientras llama a pintalo_en_la_sala
	ld b,00eh		;ced5
	ld c,000h		;ced7
	ld a,(0d678h)		;ced9   ; hacia donde mira y si esta en el aire
	and 080h		;cedc   ; hacia donde mira y si esta en el aire: solo los bits de 0x80
	call pintalo_en_la_sala		;cede   ; corrigiendo lo que cambia al mirar al otro lado
	pop de			;cee1   ; DE otra vez: HL puntos hacia donde mira
	pop bc			;cee2   ; BC otra vez: HL puntos hacia donde mira
	ld hl,00000h		;cee3
	call suma_de_lado		;cee6   ; HL puntos hacia donde mira
	ld a,d			;cee9
	add a,005h		;ceea   ; A + 5
	ld d,a			;ceec
	ld b,019h		;ceed
	jp pintalo_y_guardalo		;ceef   ; sitio y postura
cae_en_dos_trozos_1:
	cp 018h		;cef2   ; 0x18?
	jr nz,cae_en_dos_trozos_2		;cef4   ; no: adelante, a 0xCF0E: HL puntos hacia donde mira
	ld hl,00010h		;cef6
	call suma_de_lado		;cef9   ; HL puntos hacia donde mira
	ld a,d			;cefc
	add a,018h		;cefd   ; A + 0x18
	ld d,a			;ceff
	ld (0d679h),de		;cf00   ; guarda la X del monstruo
	ld a,012h		;cf04
	call suena_el_paso_1		;cf06   ; adelante, a 0xD18F: efecto A
	call suena_el_paso		;cf09   ; el efecto 13
	jr cae_en_dos_trozos		;cf0c   ; con el charco
cae_en_dos_trozos_2:
	ld hl,00018h		;cf0e
	call suma_de_lado		;cf11   ; HL puntos hacia donde mira
	ld a,e			;cf14
	and 0f8h		;cf15   ; A: solo los bits de 0xF8
	ld e,a			;cf17
	call pon_la_sombra		;cf18   ; debajo del monstruo
	push de			;cf1b   ; guarda DE: hace falta para otra cosa
	push bc			;cf1c   ; guarda BC: hace falta para otra cosa
	ld b,018h		;cf1d
	ld a,d			;cf1f
	add a,007h		;cf20   ; A + 7
	ld d,a			;cf22
	call se_lo_llevan_3		;cf23   ; adelante, a 0xCF72: bota dos veces y se queda
	pop bc			;cf26   ; BC otra vez: la X del monstruo
	pop de			;cf27   ; DE otra vez: la X del monstruo
	ld (0d679h),de		;cf28   ; guarda la X del monstruo
	bit 7,a		;cf2c   ; bit 7 de A?
	jr z,cae_en_dos_trozos_3		;cf2e   ; no: adelante, a 0xCF36: se mueve por su cuenta
	ld hl,0000ch		;cf30
	call suma_de_lado		;cf33   ; HL puntos hacia donde mira
cae_en_dos_trozos_3:
	call pinta_la_cabeza		;cf36   ; se mueve por su cuenta
	ret			;cf39   ; fin de cae_en_dos_trozos
suma_de_lado:		; HL puntos hacia donde mira
	push hl			;cf3a   ; guarda HL: hace falta para otra cosa
	push bc			;cf3b   ; guarda BC: hace falta para otra cosa (hacia donde mira y si esta en el aire)
	ld b,h			;cf3c
	ld h,c			;cf3d
	ld c,l			;cf3e
	ld l,e			;cf3f
	ld a,(0d678h)		;cf40   ; hacia donde mira y si esta en el aire
	and 080h		;cf43   ; hacia donde mira y si esta en el aire: solo los bits de 0x80
	jr nz,suma_de_lado_1		;cf45   ; no: adelante, a 0xCF4C
	and a			;cf47   ; quita el acarreo antes de restar
	sbc hl,bc		;cf48   ; HL - BC
	jr suma_de_lado_2		;cf4a   ; adelante, a 0xCF4D
suma_de_lado_1:
	add hl,bc			;cf4c   ; HL + BC
suma_de_lado_2:
	ld e,l			;cf4d
	pop bc			;cf4e   ; BC otra vez, como en 0xCF3B
	ld c,h			;cf4f
	pop hl			;cf50   ; HL otra vez, como en 0xCF3A
	ret			;cf51   ; fin de suma_de_lado
se_lo_llevan:		; El suceso 2
	ld a,b			;cf52
	cp 017h		;cf53   ; 0x17?
	jr nz,se_lo_llevan_1		;cf55   ; no: adelante, a 0xCF60
	ld hl,00010h		;cf57
	call suma_de_lado		;cf5a   ; HL puntos hacia donde mira
	jp deja_su_postura		;cf5d   ; la B
se_lo_llevan_1:
	cp 007h		;cf60   ; 7?
	jr nz,se_lo_llevan_2		;cf62   ; no: adelante, a 0xCF6D: el efecto 13
	ld b,017h		;cf64
	ld a,d			;cf66
	sub 004h		;cf67   ; A - 4
	ld d,a			;cf69
	jp deja_su_postura		;cf6a   ; la B
se_lo_llevan_2:
	ld b,007h		;cf6d
	call suena_el_paso		;cf6f   ; el efecto 13
se_lo_llevan_3:
	jp pintalo_y_guardalo_1		;cf72   ; atras, a 0xCB01: en que pantalla de la sala esta
salta_la_cabeza:		; El suceso 3
	ld a,b			;cf75
	cp 019h		;cf76   ; 0x19?
	jr nz,salta_la_cabeza_1		;cf78   ; no: adelante, a 0xCF7F
	call mueve_la_cabeza_suelta		;cf7a   ; bota dos veces y se queda
	jr se_lo_llevan_3		;cf7d   ; atras, a 0xCF72: bota dos veces y se queda
salta_la_cabeza_1:
	cp 018h		;cf7f   ; 0x18?
	jr nz,salta_la_cabeza_2		;cf81   ; no: adelante, a 0xCFA1: la curva de la cabeza suelta
	ld a,012h		;cf83
	call suena_el_paso_1		;cf85   ; adelante, a 0xD18F: efecto A
	ld a,d			;cf88
	add a,015h		;cf89   ; A + 0x15
	ld d,a			;cf8b
	ld b,019h		;cf8c
	ld hl,00018h		;cf8e
	call suma_de_lado		;cf91   ; HL puntos hacia donde mira
	ld (0d679h),de		;cf94   ; guarda la X del monstruo
	ld a,c			;cf98
	ld (0d67bh),a		;cf99   ; guarda en que pantalla de la sala esta
	call mueve_la_cabeza_suelta		;cf9c   ; bota dos veces y se queda
	jr se_lo_llevan_3		;cf9f   ; atras, a 0xCF72: bota dos veces y se queda
salta_la_cabeza_2:
	ld a,014h		;cfa1
	call suena_el_paso_1		;cfa3   ; adelante, a 0xD18F: efecto A
	ld hl,0cc28h		;cfa6
	ld (0d685h),hl		;cfa9   ; guarda la curva de la cabeza suelta
	push de			;cfac   ; guarda DE mientras llama a suma_de_lado y mueve_la_cabeza_suelta
	push bc			;cfad   ; guarda BC mientras llama a suma_de_lado y mueve_la_cabeza_suelta
	ld a,d			;cfae
	sub 004h		;cfaf   ; A - 4
	ld d,a			;cfb1
	ld hl,00018h		;cfb2
	call suma_de_lado		;cfb5   ; HL puntos hacia donde mira
	ld (0d683h),de		;cfb8   ; guarda la X de la cabeza suelta
	ld a,c			;cfbc
	ld (0d687h),a		;cfbd   ; guarda la pantalla de la cabeza suelta
	call mueve_la_cabeza_suelta		;cfc0   ; bota dos veces y se queda
	pop bc			;cfc3   ; BC otra vez, como en 0xCFAD
	pop de			;cfc4   ; DE otra vez, como en 0xCFAC
	ld a,d			;cfc5
	add a,008h		;cfc6   ; A + 8
	ld d,a			;cfc8
	ld hl,00018h		;cfc9
	call suma_de_lado		;cfcc   ; HL puntos hacia donde mira
	ld (0d679h),de		;cfcf   ; guarda la X del monstruo
	ld a,c			;cfd3
	ld (0d67bh),a		;cfd4   ; guarda en que pantalla de la sala esta
	ld b,018h		;cfd7
	jr se_lo_llevan_3		;cfd9   ; atras, a 0xCF72: bota dos veces y se queda
mueve_la_cabeza_suelta:		; Bota dos veces y se queda
	push de			;cfdb   ; guarda DE mientras llama a suma_de_lado y pintalo_en_la_sala
	push bc			;cfdc   ; guarda BC mientras llama a suma_de_lado y pintalo_en_la_sala
	ld de,(0d683h)		;cfdd   ; la X de la cabeza suelta
	ld a,(0d687h)		;cfe1   ; la pantalla de la cabeza suelta
	ld c,a			;cfe4   ; la pantalla de la cabeza suelta, a C
	ld a,(0d686h)		;cfe5   ; si la cabeza esta suelta
	and a			;cfe8   ; es cero? (si la cabeza esta suelta)
	jr z,mueve_la_cabeza_suelta_9		;cfe9   ; si: adelante, a 0xD058
	ld ix,(0d685h)		;cfeb   ; la curva de la cabeza suelta
	ld hl,0d688h		;cfef   ; si la cabeza sube o baja
	ld a,(ix+000h)		;cff2   ; un paso de la curva
	cp 0ffh		;cff5   ; es 0xFF? (un paso de la curva)
	jr nz,mueve_la_cabeza_suelta_1		;cff7   ; no: adelante, a 0xCFFF: un paso de la curva
	ld a,001h		;cff9   ; 1, para guardarloa en si la cabeza sube o baja
	xor (hl)			;cffb   ; 1, comparado, bit a bit, con si la cabeza sube o baja
	ld (hl),a			;cffc   ; lo guarda en si la cabeza sube o baja
	jr mueve_la_cabeza_suelta_4		;cffd   ; adelante, a 0xD00D: la curva de la cabeza suelta
mueve_la_cabeza_suelta_1:
	ld a,(hl)			;cfff   ; lee si la cabeza sube o baja
	and a			;d000   ; mira si A es cero
	ld a,d			;d001   ; la X de la cabeza suelta, byte alto, a A
	jr z,mueve_la_cabeza_suelta_2		;d002   ; si: adelante, a 0xD009: un paso de la curva
	sub (ix+000h)		;d004   ; un paso de la curva
	jr mueve_la_cabeza_suelta_3		;d007   ; adelante, a 0xD00C: la curva de la cabeza suelta
mueve_la_cabeza_suelta_2:
	add a,(ix+000h)		;d009   ; un paso de la curva
mueve_la_cabeza_suelta_3:
	ld d,a			;d00c   ; la X de la cabeza suelta, byte alto, a D
mueve_la_cabeza_suelta_4:
	inc ix		;d00d   ; IX al byte siguiente: la curva de la cabeza suelta
	ld (0d685h),ix		;d00f   ; guarda la curva de la cabeza suelta
	ld hl,(0d68eh)		;d013   ; lo que salta la cabeza
	call suma_de_lado		;d016   ; HL puntos hacia donde mira
	ld l,078h		;d019
	ld a,(0d68dh)		;d01b   ; los botes de la cabeza
	and a			;d01e   ; es cero? (los botes de la cabeza)
	ld a,d			;d01f
	jr nz,mueve_la_cabeza_suelta_5		;d020   ; no: adelante, a 0xD024: si la cabeza sube o baja
	ld l,068h		;d022
mueve_la_cabeza_suelta_5:
	cp l			;d024
	jr c,mueve_la_cabeza_suelta_12		;d025   ; si: adelante, a 0xD06E: la X de la cabeza suelta
	ld a,017h		;d027
	call suena_el_paso_1		;d029   ; adelante, a 0xD18F: efecto A
	ld hl,0d688h		;d02c   ; si la cabeza sube o baja
	ld a,001h		;d02f   ; 1, para guardarloa en si la cabeza sube o baja
	xor (hl)			;d031   ; 1, comparado, bit a bit, con si la cabeza sube o baja
	ld (hl),a			;d032   ; lo guarda en si la cabeza sube o baja
	ld hl,0d68dh		;d033   ; los botes de la cabeza
	ld a,(hl)			;d036   ; lee los botes de la cabeza
	and a			;d037   ; mira si A es cero
	jr nz,mueve_la_cabeza_suelta_6		;d038   ; no: adelante, a 0xD041
	ld (hl),001h		;d03a   ; 1, en los botes de la cabeza
	ld hl,0cc23h		;d03c
	jr mueve_la_cabeza_suelta_7		;d03f   ; adelante, a 0xD049: la curva de la cabeza suelta
mueve_la_cabeza_suelta_6:
	dec a			;d041
	jr nz,mueve_la_cabeza_suelta_8		;d042   ; no: adelante, a 0xD053: si la cabeza esta suelta
	ld (hl),002h		;d044   ; 2, en los botes de la cabeza
	ld hl,0cc24h		;d046
mueve_la_cabeza_suelta_7:
	ld d,078h		;d049
	ld (0d685h),hl		;d04b   ; guarda la curva de la cabeza suelta
	ld hl,00008h		;d04e
	jr mueve_la_cabeza_suelta_11		;d051   ; adelante, a 0xD06B: HL puntos hacia donde mira
mueve_la_cabeza_suelta_8:
	ld hl,0d686h		;d053   ; si la cabeza esta suelta
	ld (hl),000h		;d056   ; 0, en si la cabeza esta suelta
mueve_la_cabeza_suelta_9:
	ld a,c			;d058
	cp 001h		;d059   ; 1?
	jr z,mueve_la_cabeza_suelta_10		;d05b   ; si: adelante, a 0xD064: lo que salta la cabeza
	jr nc,mueve_la_cabeza_suelta_14		;d05d   ; no: adelante, a 0xD093
	ld a,e			;d05f
	cp 0c8h		;d060   ; 0xC8?
	jr c,mueve_la_cabeza_suelta_14		;d062   ; si: adelante, a 0xD093
mueve_la_cabeza_suelta_10:
	ld d,078h		;d064
	ld hl,(0d68eh)		;d066   ; lo que salta la cabeza
	srl l		;d069   ; entre 2: lo que salta la cabeza
mueve_la_cabeza_suelta_11:
	call suma_de_lado		;d06b   ; HL puntos hacia donde mira
mueve_la_cabeza_suelta_12:
	ld (0d683h),de		;d06e   ; guarda la X de la cabeza suelta
	ld h,c			;d072
	ld c,000h		;d073
	ld a,h			;d075
	ld (0d687h),a		;d076   ; guarda la pantalla de la cabeza suelta
	ld a,(0d678h)		;d079   ; hacia donde mira y si esta en el aire
	and 080h		;d07c   ; hacia donde mira y si esta en el aire: solo los bits de 0x80
	ld l,a			;d07e   ; hacia donde mira y si esta en el aire, a L
	ld b,00eh		;d07f
	ld a,(0d68dh)		;d081   ; los botes de la cabeza
	and a			;d084   ; es cero? (los botes de la cabeza)
	jr z,mueve_la_cabeza_suelta_13		;d085   ; si: adelante, a 0xD08F: corrigiendo lo que cambia al mirar al otro
	ld a,l			;d087   ; hacia donde mira y si esta en el aire, a A
	xor 080h		;d088   ; hacia donde mira y si esta en el aire, con los bits de 0x80 del reves
	or 040h		;d08a   ; hacia donde mira y si esta en el aire, con los bits de 0x40 puestos
	ld b,00ah		;d08c
	ld l,a			;d08e   ; hacia donde mira y si esta en el aire, a L
mueve_la_cabeza_suelta_13:
	ld a,l			;d08f   ; hacia donde mira y si esta en el aire, a A
	call pintalo_en_la_sala		;d090   ; corrigiendo lo que cambia al mirar al otro lado
mueve_la_cabeza_suelta_14:
	pop bc			;d093   ; BC otra vez, como en 0xCFDC
	pop de			;d094   ; DE otra vez, como en 0xCFDB
	ret			;d095   ; fin de mueve_la_cabeza_suelta
rodando:		; El suceso 4
	ld hl,0d681h		;d096   ; lo que le pasa al monstruo
	ld (hl),001h		;d099   ; 1, en lo que le pasa al monstruo
	ld b,007h		;d09b
	ld a,d			;d09d
	sub 014h		;d09e   ; A - 0x14
	ld d,a			;d0a0
	ld a,(0d678h)		;d0a1   ; hacia donde mira y si esta en el aire
	bit 7,a		;d0a4   ; bit 7 de hacia donde mira y si esta en el aire?
	ld hl,0000ch		;d0a6
	jr z,rodando_1		;d0a9   ; si: adelante, a 0xD0AE: HL puntos hacia donde mira
	ld hl,00020h		;d0ab
rodando_1:
	call suma_de_lado		;d0ae   ; HL puntos hacia donde mira
	ld (0d679h),de		;d0b1   ; guarda la X del monstruo
	jp se_lo_llevan_3		;d0b5   ; atras, a 0xCF72: bota dos veces y se queda
choca_ahi:		; Guarda todo y mira la rejilla
	ex af,af'			;d0b8   ; guarda A en el otro juego
	push af			;d0b9   ; guarda A y banderas mientras llama a mira_la_rejilla
	ex af,af'			;d0ba   ; recupera el A guardado
	push de			;d0bb   ; guarda DE mientras llama a mira_la_rejilla
	push bc			;d0bc   ; guarda BC mientras llama a mira_la_rejilla
	push hl			;d0bd   ; guarda HL mientras llama a mira_la_rejilla
	call mira_la_rejilla		;d0be   ; el ancho del cuerpo contra las casillas cerradas
	pop hl			;d0c1   ; HL otra vez, como en 0xD0BD
	pop bc			;d0c2   ; BC otra vez, como en 0xD0BC
	pop de			;d0c3   ; DE otra vez, como en 0xD0BB
	ex af,af'			;d0c4   ; guarda A en el otro juego
	pop af			;d0c5   ; A y banderas otra vez, como en 0xD0B9
	ex af,af'			;d0c6   ; recupera el A guardado
	ret			;d0c7   ; fin de choca_ahi
mira_la_rejilla:		; El ancho del cuerpo contra las casillas cerradas
	ld a,(0d678h)		;d0c8   ; hacia donde mira y si esta en el aire
	bit 7,a		;d0cb   ; bit 7 de hacia donde mira y si esta en el aire?
	jr nz,mira_la_rejilla_1		;d0cd   ; si: adelante, a 0xD0D7: que clase de sala es
	ld c,h			;d0cf
	ld hl,0fff7h		;d0d0
	call suma_de_lado		;d0d3   ; HL puntos hacia donde mira
	ld h,c			;d0d6
mira_la_rejilla_1:
	dec h			;d0d7
	jr z,mira_la_rejilla_2		;d0d8   ; si: adelante, a 0xD0E8
	ld a,(0d73ch)		;d0da   ; que clase de sala es
	dec a			;d0dd   ; que clase de sala es - 1
	ret z			;d0de   ; sale de mira_la_rejilla si es cero: que clase de sala es
	ld a,d			;d0df
	cp 058h		;d0e0   ; 0x58?
	ret nc			;d0e2   ; sale de mira_la_rejilla si es mayor o igual
	cp 028h		;d0e3   ; 0x28?
	ret c			;d0e5   ; sale de mira_la_rejilla si es menor
	xor a			;d0e6   ; A a cero y Z
	ret			;d0e7   ; sale con A a cero y Z de mira_la_rejilla
mira_la_rejilla_2:
	ld c,002h		;d0e8
	ld a,b			;d0ea
	cp 00ah		;d0eb   ; 0x0A?
	jr c,mira_la_rejilla_3		;d0ed   ; si: adelante, a 0xD104
	ld l,b			;d0ef
	ld h,000h		;d0f0   ; H a cero, para multiplicar solo L
	ld bc,0daa8h		;d0f2
	add hl,hl			;d0f5   ; HL x 2, y quedan 1
	add hl,hl			;d0f6   ; HL x 2, y ya esta
	add hl,bc			;d0f7   ; HL + donde esta cada uno, lo ancho y lo alto
	inc hl			;d0f8   ; HL al byte siguiente, para la proxima
	inc hl			;d0f9   ; HL al byte siguiente, que es el que toca
	ld a,(hl)			;d0fa   ; lee el byte que toca
	and 03fh		;d0fb   ; donde esta cada uno, lo ancho y lo alto: solo los bits de 0x3F
	ld c,a			;d0fd   ; donde esta cada uno, lo ancho y lo alto, a C
	ld a,e			;d0fe
	and 007h		;d0ff   ; A: solo los bits de 7
	jr z,mira_la_rejilla_3		;d101   ; si: adelante, a 0xD104
	inc c			;d103   ; donde esta cada uno, lo ancho y lo alto + 1
mira_la_rejilla_3:
	srl e		;d104   ; E: entre 2
	srl e		;d106   ; E: entre 2
	srl e		;d108   ; E: entre 2
	ld a,c			;d10a   ; donde esta cada uno, lo ancho y lo alto, a A
	add a,e			;d10b   ; donde esta cada uno, lo ancho y lo alto + E
	and 0e0h		;d10c   ; A: solo los bits de 0xE0
	jr z,mira_la_rejilla_4		;d10e   ; si: adelante, a 0xD114
	ld a,020h		;d110   ; 0x20 menos E
	sub e			;d112   ; 0x20 menos E - E
	ld c,a			;d113
mira_la_rejilla_4:
	ld a,c			;d114
	ld hl,00000h		;d115
mira_la_rejilla_5:
	add hl,hl			;d118   ; HL x 2, y ya esta
	set 0,l		;d119   ; pone el bit 0 de L
	dec a			;d11b
	jr nz,mira_la_rejilla_5		;d11c   ; no: atras, a 0xD118
	ld a,e			;d11e
	and 007h		;d11f   ; A: solo los bits de 7
	add a,c			;d121
	cpl			;d122
	and 00fh		;d123   ; A: solo los bits de 0x0F
	inc a			;d125
mira_la_rejilla_6:
	add hl,hl			;d126   ; HL x 2, y ya esta
	dec a			;d127
	jr nz,mira_la_rejilla_6		;d128   ; no: atras, a 0xD126: 5 vueltas
	ld b,005h		;d12a   ; 5 vueltas
	ld a,(0d73ch)		;d12c   ; que clase de sala es
	dec a			;d12f   ; que clase de sala es - 1
	jr nz,mira_la_rejilla_7		;d130   ; no: adelante, a 0xD134
	ld b,003h		;d132   ; 3 vueltas
mira_la_rejilla_7:
	ld a,d			;d134
	and 007h		;d135   ; A: solo los bits de 7
	jr z,mira_la_rejilla_8		;d137   ; si: adelante, a 0xD13A
	inc b			;d139   ; 3 vueltas + 1
mira_la_rejilla_8:
	ld a,d			;d13a
	and 0f8h		;d13b   ; A: solo los bits de 0xF8
	ld d,a			;d13d
	rrca			;d13e   ; A: gira a la derecha
	rrca			;d13f   ; A: gira a la derecha
	rrca			;d140   ; A: gira a la derecha
	ld c,a			;d141
	ld a,e			;d142
	srl a		;d143   ; A: entre 2
	srl a		;d145   ; A: entre 2
	srl a		;d147   ; A: entre 2
	srl d		;d149   ; D: entre 2
	add a,d			;d14b
	push hl			;d14c   ; guarda HL: hace falta para otra cosa (un bit por casilla)
	ld l,a			;d14d
	ld h,000h		;d14e
	ld de,09984h		;d150   ; un bit por casilla
	add hl,de			;d153   ; HL + un bit por casilla
	ex de,hl			;d154   ; HL pasa a DE: un bit por casilla
	pop hl			;d155   ; HL otra vez, como en 0xD14C
mira_la_rejilla_9:
	ld a,c			;d156
	and 01fh		;d157   ; A: solo los bits de 0x1F
	jr nz,mira_la_rejilla_10		;d159   ; no: adelante, a 0xD164
	ld d,099h		;d15b
	ld a,e			;d15d
	and 003h		;d15e   ; A: solo los bits de 3
	add a,084h		;d160   ; A + 0x84
	ld e,a			;d162
	xor a			;d163   ; A a cero, y sin acarreo
mira_la_rejilla_10:
	cp 018h		;d164   ; 0x18?
	jr nc,mira_la_rejilla_12		;d166   ; no: adelante, a 0xD177
	ld a,(de)			;d168   ; lee el byte que toca
	and h			;d169
	ret nz			;d16a   ; sale de mira_la_rejilla si no es cero
	inc de			;d16b   ; DE al byte siguiente, que es el que toca
	ld a,(de)			;d16c   ; lee el byte que toca
	and l			;d16d
	ret nz			;d16e   ; sale de mira_la_rejilla si no es cero
mira_la_rejilla_11:
	inc de			;d16f   ; DE al byte siguiente, para la proxima
	inc de			;d170   ; DE al byte siguiente, para la proxima
	inc de			;d171   ; DE al byte siguiente, para la proxima
	inc c			;d172
	djnz mira_la_rejilla_9		;d173   ; repite desde 0xD156, B vueltas
	xor a			;d175   ; A a cero y Z
	ret			;d176   ; sale con A a cero y Z de mira_la_rejilla
mira_la_rejilla_12:
	inc de			;d177   ; DE al byte siguiente, para la proxima
	jr mira_la_rejilla_11		;d178   ; atras, a 0xD16F
coge_su_sitio:		; De la memoria
	ld de,(0d679h)		;d17a   ; la X del monstruo
	ld a,(0d67bh)		;d17e   ; en que pantalla de la sala esta
	ld c,a			;d181   ; en que pantalla de la sala esta, a C
	ld a,(0d67fh)		;d182   ; la postura
	ld b,a			;d185   ; la postura, a B
	ret			;d186   ; fin de coge_su_sitio
pintalo_en_la_sala:		; Corrigiendo lo que cambia al mirar al otro lado
	call 071b8h		;d187   ; los puntos que se desplaza cada postura
	jp pinta_una_figura		;d18a   ; el dibujo B en DE
suena_el_paso:		; El efecto 13
	ld a,013h		;d18d
suena_el_paso_1:
	push ix		;d18f   ; guarda IX mientras llama a suena
	call suena		;d191   ; efecto A
	pop ix		;d194   ; IX otra vez, como en 0xD18F
	ret			;d196   ; fin de suena_el_paso

; ----------------------------------------------------------------------
; DATOS relleno_D197: Sin uso visto
;   0xd197..0xd1c2  (43 bytes)
DATA_relleno_D197:
	defb 0c9h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; d197  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; d1a7  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; d1b7  ...........

; ----------------------------------------------------------------------
; DATOS curva_del_disparo: Y detras, la pila
;   0xd1c2..0xd227  (101 bytes)
DATA_curva_del_disparo:
	defb 028h,0cch,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,0f0h	; d1c2  (...............
	defb 089h,0f0h,089h,0f0h,089h,0fbh,000h,000h,000h,00eh,0dah,000h,000h,044h,000h,09bh	; d1d2  .............D..
	defb 098h,010h,098h,0a1h,087h,098h,0edh,014h,000h,0fdh,0d9h,000h,000h,044h,000h,09bh	; d1e2  .............D..
	defb 098h,010h,098h,05fh,097h,082h,0e7h,018h,000h,014h,058h,000h,000h,044h,000h,09bh	; d1f2  ..._......X..D..
	defb 098h,010h,098h,0b8h,0d6h,000h,000h,03fh,0fch,000h,000h,044h,000h,09bh,098h,010h	; d202  .......?...D....
	defb 098h,0a1h,087h,006h,003h,007h,05ch,04dh,000h,0c0h,087h,000h,002h,05dh,0d6h,054h	; d212  ......\M.....].T
	defb 001h,01dh,098h,07fh,0d8h	; d222

; ----------------------------------------------------------------------
; DATOS fondo_de_la_pila: Un byte
;   0xd227..0xd228  (1 bytes)
DATA_fondo_de_la_pila:
	defb 000h	; d227

; ======================================================================
; CODIGO 0xd228..0xd23e  (22 bytes)
; ======================================================================


repon_la_sala:		; De la copia limpia a la de trabajo
	call las_dos_copias		;d228   ; de donde, a donde y cuanto
repon_la_sala_1:
	ld a,(0d73ch)		;d22b   ; que clase de sala es
	cp 002h		;d22e   ; que clase de sala es: 2?
	ret z			;d230   ; sale de repon_la_sala si es igual (que clase de sala es)
	ldir		;d231   ; copia BC bytes de HL a DE
	ret			;d233   ; fin de repon_la_sala
las_dos_copias:		; De donde, a donde y cuanto
	ld hl,01b00h		;d234
	ld de,00400h		;d237
	ld bc,00c00h		;d23a
	ret			;d23d   ; fin de las_dos_copias

; ----------------------------------------------------------------------
; DATOS resto_D23E: Sin uso visto
;   0xd23e..0xd24b  (13 bytes)
DATA_resto_D23E:
	defb 085h,07eh,001h,07ah,000h,07eh,080h,07eh,081h,07eh,000h,07eh,001h	; d23e  .~.z.~.~.~.~.

; ======================================================================
; CODIGO 0xd24b..0xd251  (6 bytes)
; ======================================================================


guarda_la_sala_limpia:		; Al reves
	call las_dos_copias		;d24b   ; de donde, a donde y cuanto
	ex de,hl			;d24e   ; HL pasa a DE: de donde, a donde y cuanto
	jr $-36		;d24f   ; atras, a 0xD22B: que clase de sala es

; ----------------------------------------------------------------------
; DATOS relleno_D251: Sin uso visto
;   0xd251..0xd25a  (9 bytes)
DATA_relleno_D251:
	defb 07eh,081h,07eh,081h,07eh,081h,07eh,001h,07eh	; d251  ~.~.~.~.~

; ----------------------------------------------------------------------
; DATOS guiones_de_los_personajes: Lo que anda cada uno; 255 separa
;   0xd25a..0xd4a8  (590 bytes)
DATA_guiones_de_los_personajes:
	defb 010h,000h,0cfh,0cfh,040h,0cah,040h,0cfh,0c4h,000h,080h,0ffh,010h,00ch,00ch,00ah	; d25a  ....@.@.........
	defb 009h,008h,006h,005h,004h,002h,083h,0ffh,010h,000h,0cfh,0cfh,000h,080h,0ffh,010h	; d26a  ................
	defb 000h,0cch,001h,001h,002h,003h,004h,006h,008h,047h,005h,003h,003h,001h,001h,0cbh	; d27a  .........G......
	defb 000h,000h,080h,0ffh,010h,000h,000h,003h,001h,021h,003h,000h,020h,006h,003h,001h	; d28a  .........!.. ...
	defb 021h,003h,006h,000h,021h,006h,004h,002h,001h,000h,021h,002h,006h,00bh,0c0h,000h	; d29a  !...!.....!.....
	defb 080h,0ffh,010h,00dh,00ah,009h,008h,006h,005h,004h,002h,001h,001h,021h,001h,003h	; d2aa  .............!..
	defb 005h,007h,008h,00ah,00ah,00eh,060h,0cfh,000h,080h,0ffh,010h,000h,0cbh,002h,043h	; d2ba  ......`........C
	defb 043h,044h,000h,0c3h,000h,000h,001h,042h,0c3h,000h,003h,00ah,00ch,00ch,003h,042h	; d2ca  CD.....B.......B
	defb 042h,043h,043h,046h,045h,048h,004h,002h,001h,0c6h,021h,003h,003h,007h,008h,000h	; d2da  BCCFEH....!.....
	defb 000h,003h,00bh,00fh,003h,000h,003h,008h,00ah,047h,005h,004h,0c4h,000h,080h,0ffh	; d2ea  .........G......
	defb 010h,002h,0efh,0d6h,023h,044h,001h,001h,002h,004h,008h,009h,042h,042h,042h,042h	; d2fa  ....#D......BBBB
	defb 042h,043h,004h,008h,008h,005h,004h,003h,000h,002h,003h,009h,008h,003h,000h,022h	; d30a  BC............."
	defb 004h,007h,006h,004h,003h,045h,045h,044h,043h,044h,045h,045h,084h,0ffh,010h,009h	; d31a  .....EEDCDEE....
	defb 007h,006h,006h,005h,005h,004h,004h,003h,003h,002h,002h,001h,000h,022h,004h,005h	; d32a  ............."..
	defb 00ah,00bh,00bh,08eh,0ffh,010h,007h,007h,006h,005h,005h,004h,003h,002h,001h,000h	; d33a  ................
	defb 000h,021h,002h,003h,005h,006h,007h,009h,007h,007h,006h,006h,005h,002h,001h,000h	; d34a  .!..............
	defb 000h,021h,002h,004h,006h,007h,008h,048h,006h,005h,005h,005h,004h,003h,002h,001h	; d35a  .!.....H........
	defb 000h,000h,021h,002h,005h,006h,008h,00bh,009h,007h,006h,005h,003h,002h,001h,000h	; d36a  ..!.............
	defb 000h,000h,021h,002h,003h,003h,004h,086h,0ffh,010h,002h,003h,002h,0ech,002h,002h	; d37a  ..!.............
	defb 004h,006h,045h,002h,002h,005h,007h,0dah,004h,005h,005h,003h,0c5h,001h,002h,004h	; d38a  ..E.............
	defb 005h,044h,001h,002h,001h,021h,0efh,001h,000h,001h,0e5h,045h,001h,000h,0cdh,003h	; d39a  .D...!.....E....
	defb 007h,005h,0dbh,004h,043h,040h,040h,001h,0c6h,005h,00ah,089h,000h,006h,008h,005h	; d3aa  ....C@@.........
	defb 0d7h,001h,001h,002h,000h,002h,042h,042h,042h,042h,042h,004h,009h,003h,044h,005h	; d3ba  ......BBBBB...D.
	defb 0c4h,0ffh,010h,007h,007h,007h,006h,006h,005h,004h,003h,001h,000h,022h,006h,008h	; d3ca  ............."..
	defb 009h,00bh,00ah,000h,028h,007h,007h,006h,005h,004h,003h,002h,001h,001h,022h,005h	; d3da  ....(.........".
	defb 008h,00ch,00ah,087h,0ffh,010h,00ch,00bh,007h,003h,001h,000h,021h,002h,007h,00ch	; d3ea  ............!...
	defb 00ch,00bh,003h,002h,000h,021h,004h,00bh,00dh,00ch,006h,001h,001h,021h,002h,005h	; d3fa  .....!.......!..
	defb 00ch,00dh,00ah,002h,001h,000h,021h,003h,00ah,00dh,00bh,088h,0ffh,010h,028h,00ah	; d40a  ......!.......(.
	defb 00fh,008h,002h,001h,000h,000h,003h,003h,002h,0c9h,000h,002h,002h,002h,001h,0c3h	; d41a  ................
	defb 022h,005h,009h,005h,002h,001h,0c3h,002h,005h,006h,009h,005h,022h,001h,062h,042h	; d42a  "...........".bB
	defb 042h,041h,042h,041h,042h,042h,041h,041h,040h,040h,044h,004h,007h,00bh,00bh,006h	; d43a  BABABBAA@@D.....
	defb 003h,001h,021h,005h,005h,009h,004h,002h,001h,000h,000h,000h,040h,040h,040h,040h	; d44a  ..!.........@@@@
	defb 040h,040h,040h,040h,001h,0dfh,000h,021h,004h,006h,005h,003h,001h,000h,021h,004h	; d45a  @@@@...!......!.
	defb 006h,006h,0c5h,0ffh,010h,000h,0c5h,000h,000h,026h,00ah,00ah,006h,0c3h,006h,00ah	; d46a  .........&......
	defb 0c7h,029h,005h,002h,001h,026h,009h,00fh,003h,0cbh,006h,00ah,0c4h,060h,0c2h,000h	; d47a  .)...&.......`..
	defb 000h,04ch,00bh,00ah,008h,005h,004h,003h,000h,025h,040h,040h,040h,040h,040h,040h	; d48a  .L.......%@@@@@@
	defb 080h,0ffh,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; d49a  ..............

; ======================================================================
; CODIGO 0xd4a8..0xd554  (172 bytes)
; ======================================================================


el_final:		; Diez vainas: el letrero y el desfile
	xor a			;d4a8   ; A a cero, para donde esta el nido, byte alto
	ld (0d70bh),a		;d4a9   ; guarda donde esta el nido, byte alto
	ld (0d766h),a		;d4ac   ; guarda cuantos personajes hay
	ld (0d69ah),a		;d4af   ; guarda si hay disparo
	ld e,l			;d4b2
	ld d,h			;d4b3
	di			;d4b4   ; sin interrupciones mientras: puntos a cero y colores a A
	ldir		;d4b5   ; copia BC bytes de HL a DE
	ld a,007h		;d4b7
	call limpia_la_copia		;d4b9   ; puntos a cero y colores a A
	call escribe_el_final		;d4bc   ; cuatro lineas
	call espera_el_haz		;d4bf   ; una interrupcion
	ld hl,0d678h		;d4c2   ; hacia donde mira y si esta en el aire
	ld (hl),001h		;d4c5   ; 1, en hacia donde mira y si esta en el aire
	inc hl			;d4c7   ; HL al byte siguiente de hacia donde mira y si esta en el aire
	ld (hl),084h		;d4c8   ; 0x84, en hacia donde mira y si esta en el aire
	inc hl			;d4ca   ; HL al byte siguiente de hacia donde mira y si esta en el aire
	ld (hl),058h		;d4cb   ; 0x58, en hacia donde mira y si esta en el aire
	xor a			;d4cd   ; A a cero, para que clase de sala es
	ld (0d73ch),a		;d4ce   ; guarda que clase de sala es
	dec a			;d4d1
	ld (099c6h),a		;d4d2   ; guarda una fila de la rejilla
	call cierra_los_dos_lados_1		;d4d5   ; atras, a 0xC80D
	call guarda_la_sala_limpia		;d4d8   ; el acarreo, del reves: ahora avisa de lo contrario
	ld b,000h		;d4db   ; 0 vueltas
el_final_1:
	push bc			;d4dd   ; guarda BC mientras llama a repon_la_sala y mueve_al_monstruo
	ld a,004h		;d4de   ; 4, para el mando
	bit 6,b		;d4e0   ; bit 6 de 0 vueltas?
	jr nz,el_final_2		;d4e2   ; si: adelante, a 0xD4E6: el mando
	ld a,000h		;d4e4   ; 0, para el mando
el_final_2:
	ld (0d677h),a		;d4e6   ; guarda el mando
	call repon_la_sala		;d4e9   ; de la copia limpia a la de trabajo
	ld hl,0d555h		;d4ec
	ld b,00ah		;d4ef   ; 10 vueltas
el_final_3:
	push bc			;d4f1   ; guarda BC mientras llama a mueve_al_monstruo y pinta_una_figura
	ld a,b			;d4f2   ; 10 vueltas, a A
	cp 005h		;d4f3   ; 10 vueltas: 5?
	push hl			;d4f5   ; guarda HL mientras llama a mueve_al_monstruo
	call z,mueve_al_monstruo		;d4f6   ; segun donde este y lo que haga
	pop hl			;d4f9   ; HL otra vez, como en 0xD4F5
	ld a,(hl)			;d4fa   ; lee el byte que toca
	and 07fh		;d4fb   ; A: solo los bits de 0x7F
	bit 7,(hl)		;d4fd   ; bit 7 de lo que hay en HL?
	jr z,el_final_5		;d4ff   ; no: adelante, a 0xD510
	sub 002h		;d501   ; A - 2
	ld b,000h		;d503
el_final_4:
	cp 050h		;d505   ; 0x50?
	jr c,el_final_6		;d507   ; si: adelante, a 0xD516
	ld a,080h		;d509   ; 0x80, para guardarloa donde apunta HL
	xor (hl)			;d50b   ; 0x80, comparado, bit a bit, con .
	ld (hl),a			;d50c   ; lo guarda donde apunta HL
	ld a,b			;d50d
	jr el_final_6		;d50e   ; adelante, a 0xD516
el_final_5:
	add a,002h		;d510   ; A + 2
	ld b,050h		;d512
	jr el_final_4		;d514   ; atras, a 0xD505
el_final_6:
	ld b,a			;d516
	ld a,(hl)			;d517   ; lee el byte que toca
	and 080h		;d518   ; A: solo los bits de 0x80
	or b			;d51a
	ld (hl),a			;d51b   ; lo guarda donde apunta HL
	ld a,b			;d51c
	add a,058h		;d51d   ; A + 0x58
	ld e,a			;d51f
	ld a,(hl)			;d520   ; lee el byte que toca
	ex af,af'			;d521   ; guarda A en el otro juego: diez monstruos
	inc hl			;d522   ; HL al byte siguiente, para la proxima
	push hl			;d523   ; guarda HL mientras llama a pinta_una_figura
	ld hl,0d554h		;d524   ; diez monstruos
	inc (hl)			;d527   ; diez monstruos + 1
	ld a,(hl)			;d528   ; lee diez monstruos
	and 001h		;d529   ; diez monstruos: solo los bits de 1
	add a,04fh		;d52b   ; diez monstruos + 0x4F
	ld b,a			;d52d   ; diez monstruos, a B
	ld h,001h		;d52e
	ld d,06fh		;d530
	ld c,000h		;d532
	ex af,af'			;d534   ; recupera el A guardado: el dibujo B en DE
	and 080h		;d535   ; A: solo los bits de 0x80
	call pinta_una_figura		;d537   ; el dibujo B en DE
	pop hl			;d53a   ; HL otra vez: diez monstruos
	pop bc			;d53b   ; BC otra vez: diez monstruos
	djnz el_final_3		;d53c   ; repite desde 0xD4F1, 10 vueltas: segun donde este y lo que haga
	pop bc			;d53e   ; BC otra vez: diez monstruos
	ld hl,0d554h		;d53f   ; diez monstruos
	inc (hl)			;d542   ; diez monstruos + 1
	call espera_el_haz		;d543   ; una interrupcion
	djnz el_final_1		;d546   ; repite desde 0xD4DD, 256 vueltas
	jp partida_nueva		;d548   ; menu, y todo a cero
espera_el_haz:		; Una interrupcion
	ld a,001h		;d54b   ; 1, para que hay que ensenar en la pantalla
	ld (0d650h),a		;d54d   ; guarda que hay que ensenar en la pantalla
	ei			;d550   ; vuelven las interrupciones, y con ellas la musica
	halt			;d551
	di			;d552   ; sin interrupciones: va a usar la pila o el VDP
	ret			;d553   ; fin de espera_el_haz

; ----------------------------------------------------------------------
; DATOS desfile_del_final: Diez monstruos
;   0xd554..0xd55f  (11 bytes)
DATA_desfile_del_final:
	defb 000h,09eh,032h,00ah,043h,0ceh,017h,0abh,04bh,025h,085h	; d554  ..2.C...K%.

; ======================================================================
; CODIGO 0xd55f..0xd5a9  (74 bytes)
; ======================================================================


escribe_el_final:		; Cuatro lineas
	ld de,00105h		;d55f
	ld b,017h		;d562   ; 23 vueltas
	ld hl,0d5a9h		;d564   ; cuatro lineas
	call linea_del_final		;d567   ; descifra sumando 40 a cada letra
	ld de,00402h		;d56a
	ld b,01dh		;d56d   ; 29 vueltas
	call linea_del_final		;d56f   ; descifra sumando 40 a cada letra
	ld de,0070ch		;d572
	ld b,009h		;d575   ; 9 vueltas
	call linea_del_final		;d577   ; descifra sumando 40 a cada letra
	ld de,00a01h		;d57a
	ld b,01fh		;d57d   ; 31 vueltas
	call linea_del_final		;d57f   ; descifra sumando 40 a cada letra
	ret			;d582   ; fin de escribe_el_final
linea_del_final:		; Descifra sumando 40 a cada letra
	push bc			;d583   ; guarda BC: el bucle lo gasta
	push de			;d584   ; guarda DE: el bucle lo gasta
	ld de,0d9f8h		;d585   ; mascara y dibujo mientras se corren
	ex de,hl			;d588   ; HL pasa a DE: mascara y dibujo mientras se corren
	ld (hl),0ffh		;d589   ; 0xFF, en mascara y dibujo mientras se corren
	inc hl			;d58b   ; HL al byte siguiente, que es el que toca
	ld (hl),007h		;d58c   ; 7, en mascara y dibujo mientras se corren
	inc hl			;d58e   ; HL al byte siguiente, que es el que toca
	ld (hl),047h		;d58f   ; 0x47, en mascara y dibujo mientras se corren
	inc hl			;d591   ; HL al byte siguiente, que es el que toca
	ld (hl),045h		;d592   ; 0x45, en mascara y dibujo mientras se corren
	inc hl			;d594   ; HL al byte siguiente, que es el que toca
	ex de,hl			;d595   ; HL pasa a DE, y al reves
linea_del_final_1:
	ld a,(hl)			;d596   ; lee el byte que toca
	add a,028h		;d597   ; A + 0x28
	ld (de),a			;d599   ; lo guarda donde apunta DE
	inc de			;d59a   ; DE al byte siguiente, para la proxima
	inc hl			;d59b   ; HL al byte siguiente, para la proxima
	djnz linea_del_final_1		;d59c   ; repite desde 0xD596, B vueltas
	pop de			;d59e   ; DE otra vez: mascara y dibujo mientras se corren
	pop bc			;d59f   ; BC otra vez: mascara y dibujo mientras se corren
	push hl			;d5a0   ; guarda HL mientras llama a escribe_grande
	ld hl,0d9f8h		;d5a1   ; mascara y dibujo mientras se corren
	call escribe_grande		;d5a4   ; letras de doble alto, con ordenes de color
	pop hl			;d5a7   ; HL otra vez, como en 0xD5A0
	ret			;d5a8   ; fin de linea_del_final

; ----------------------------------------------------------------------
; DATOS texto_del_final: Cuatro lineas; cada letra, menos 40
;   0xd5a9..0xd606  (93 bytes)
DATA_texto_del_final:
	defb 024h,019h,0f8h,027h,01ch,021h,02bh,01dh,019h,0f8h,020h,019h,0f8h,02ch,01dh,02ah	; d5a9  $..'.!+... ..,.*
	defb 025h,021h,026h,019h,01ch,027h,004h,024h,019h,0f8h,026h,019h,02eh,01dh,0f8h,019h	; d5b9  %!&..'.$..&.....
	defb 01bh,019h,01ah,019h,0f8h,01ch,01dh,0f8h,02bh,01dh,02ah,0f8h,02bh,027h,025h,01dh	; d5c9  ........+.*.+'%.
	defb 02ch,021h,01ch,019h,031h,0f8h,024h,019h,0f8h,02ah,019h,032h,019h,02eh,02dh,01dh	; d5d9  ,!..1.$..*.2..-.
	defb 024h,02eh,01dh,0f8h,019h,0f8h,021h,025h,028h,01dh,02ah,019h,02ah,0f8h,01dh,026h	; d5e9  $.....!%(.*.*..&
	defb 0f8h,01dh,024h,0f8h,02dh,026h,021h,02eh,01dh,02ah,02bh,027h,0c9h	; d5f9  ..$.-&!..*+'.

; ======================================================================
; CODIGO 0xd606..0xd641  (59 bytes)
; ======================================================================


pieza_o_puerta:		; Las que cambian segun las trampillas
	push hl			;d606   ; guarda HL: hace falta para otra cosa
	push af			;d607   ; guarda A y banderas: hace falta para otra cosa
	ld a,b			;d608
	cp 091h		;d609   ; 0x91?
	jr c,pieza_o_puerta_2		;d60b   ; si: adelante, a 0xD617
	cp 094h		;d60d   ; 0x94?
	jr z,pieza_o_puerta_5		;d60f   ; si: adelante, a 0xD633: el color de las piezas repetidas
	jr nc,pieza_o_puerta_2		;d611   ; no: adelante, a 0xD617
pieza_o_puerta_1:
	ld c,000h		;d613
	jr pieza_o_puerta_7		;d615   ; adelante, a 0xD63C
pieza_o_puerta_2:
	cp 08ch		;d617   ; 0x8C?
	jr nz,pieza_o_puerta_4		;d619   ; no: adelante, a 0xD62F: el color de las piezas repetidas
	ld a,e			;d61b
	ld c,002h		;d61c
	cp 020h		;d61e   ; 0x20?
	ld hl,0d73dh		;d620   ; que trampillas hay
	jr z,pieza_o_puerta_3		;d623   ; si: adelante, a 0xD62B: el color de las piezas repetidas
	bit 0,(hl)		;d625   ; bit 0 de que trampillas hay?
	jr z,pieza_o_puerta_7		;d627   ; no: adelante, a 0xD63C
	jr pieza_o_puerta_1		;d629   ; atras, a 0xD613
pieza_o_puerta_3:
	bit 1,(hl)		;d62b   ; bit 1 de que trampillas hay?
	jr nz,pieza_o_puerta_1		;d62d   ; si: atras, a 0xD613
pieza_o_puerta_4:
	cp 070h		;d62f   ; 0x70?
	jr nz,pieza_o_puerta_7		;d631   ; no: adelante, a 0xD63C
pieza_o_puerta_5:
	ld hl,0d71bh		;d633   ; el color de las piezas repetidas
	ld a,(hl)			;d636   ; lee el color de las piezas repetidas
	inc a			;d637   ; el color de las piezas repetidas + 1
	jr nz,pieza_o_puerta_6		;d638   ; no: adelante, a 0xD63B
	ld (hl),c			;d63a   ; guarda C en el color de las piezas repetidas
pieza_o_puerta_6:
	ld c,(hl)			;d63b   ; C, del color de las piezas repetidas
pieza_o_puerta_7:
	pop af			;d63c   ; A y banderas otra vez, como en 0xD607
	pop hl			;d63d   ; HL otra vez, como en 0xD606
	jp pinta_una_figura		;d63e   ; el dibujo B en DE

; ----------------------------------------------------------------------
; DATOS suelto_D641: Un RET
;   0xd641..0xd642  (1 bytes)
DATA_suelto_D641:
	defb 0c9h	; d641

; ----------------------------------------------------------------------
; DATOS variables: Todas las de la partida
;   0xd642..0xd7b4  (370 bytes)
DATA_variables:
	defb 014h,080h,002h,021h,040h,09ch,000h,000h,000h,000h,000h,022h,051h,0dah,000h,000h	; d642  ...!@......"Q...
	defb 000h,05ch,02dh,0f0h,023h,030h,0cch,06eh,08eh,000h,006h,001h,000h,000h,000h,000h	; d652  .\-.#0.n........
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; d662  ................
	defb 000h,000h,000h,000h,000h,01fh,009h,014h,058h,001h,001h,031h,0cch,000h,00ah,000h	; d672  ........X..1....
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,066h,000h,000h,000h,056h,013h	; d682  ..........f...V.
	defb 087h,073h,000h,000h,000h,0c7h,003h,000h,000h,004h,000h,001h,000h,000h,055h,000h	; d692  .s............U.
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,0ffh,000h	; d6a2  ................
	defb 000h,01fh,000h,000h,0a1h,087h,000h,000h,0ffh,000h,000h,000h,000h,000h,000h,000h	; d6b2  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; d6c2  ................
	defb 000h,000h,000h,000h,000h,000h,097h,021h,0c3h,040h,027h,041h,075h,080h,0b2h,060h	; d6d2  .......!.@'Au..`
	defb 0e8h,040h,0b6h,060h,00eh,041h,0f8h,010h,004h,002h,046h,00bh,0bch,020h,094h,005h	; d6e2  .@.`.A....F.. ..
	defb 04ch,003h,073h,040h,004h,022h,02ah,0a0h,073h,040h,04ch,003h,01ah,021h,04fh,060h	; d6f2  L.s@."*.s@L..!O`
	defb 04ch,003h,02ah,000h,039h,040h,0bbh,002h,000h,000h,001h,000h,000h,000h,000h,000h	; d702  L.*.9@..........
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; d712  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; d722  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,01eh,000h,014h,082h	; d732  ................
	defb 000h,00ah,0cfh,001h,010h,0ceh,001h,009h,0cdh,001h,016h,0cbh,001h,01ah,04ch,002h	; d742  ..............L.
	defb 01dh,04ch,082h,01dh,04fh,082h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; d752  .L..O...........
	defb 000h,000h,001h,000h,000h,000h,020h,000h,0e0h,020h,0c0h,02ah,0a0h,020h,0c0h,01fh	; d762  ...... .. .*. ..
	defb 0e0h,021h,0c0h,04ch,003h,020h,0c0h,0f8h,010h,046h,00bh,06dh,008h,073h,040h,094h	; d772  .!.L. ...F.m.s@.
	defb 005h,06dh,008h,0bbh,002h,0e8h,004h,097h,001h,073h,040h,0bch,020h,04ch,003h,0a0h	; d782  .m.......s@. L..
	defb 080h,0f8h,010h,02ah,0a0h,02ch,0a0h,02bh,0a0h,029h,0c0h,015h,0e0h,012h,0e0h,000h	; d792  ...*.,.+.)......
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; d7a2  ................
	defb 02bh,000h	; d7b2

; ======================================================================
; CODIGO 0xd7b4..0xd9f6  (578 bytes)
; ======================================================================


partida_nueva:		; Menu, y todo a cero
	ld sp,0d227h		;d7b4   ; un byte
	ld hl,0d674h		;d7b7
	ld de,0d675h		;d7ba
	ld bc,00062h		;d7bd   ; 98 bytes
	ld (hl),000h		;d7c0
	ldir		;d7c2   ; copia BC bytes de HL a DE
	call 0ef90h		;d7c4   ; teclado o palanca, y ESPACIO para jugar
	ld a,015h		;d7c7
	call suena		;d7c9   ; efecto A
	ld hl,0d680h		;d7cc   ; la cabeza
	ld (hl),00ah		;d7cf   ; 0x0A, en la cabeza
	ld hl,0d65fh		;d7d1   ; que clase de comienzo toca
	ld a,(hl)			;d7d4   ; lee que clase de comienzo toca
	inc a			;d7d5   ; que clase de comienzo toca + 1
	and 001h		;d7d6   ; que clase de comienzo toca: solo los bits de 1
	ld (hl),a			;d7d8   ; lo guarda en que clase de comienzo toca
	dec a			;d7d9   ; que clase de comienzo toca - 1
	ld (0d70bh),a		;d7da   ; guarda donde esta el nido, byte alto
	call z,072e9h		;d7dd   ; el monstruo sale del exterior de la nave y entra
	ld hl,003e7h		;d7e0
	ld (0d697h),hl		;d7e3   ; guarda el nivel de ataque
	ld hl,01388h		;d7e6
	ld (0d690h),hl		;d7e9   ; guarda el nivel vital
	ld hl,0d678h		;d7ec   ; hacia donde mira y si esta en el aire
	ld (hl),001h		;d7ef   ; 1, en hacia donde mira y si esta en el aire
	inc hl			;d7f1   ; HL al byte siguiente de hacia donde mira y si esta en el aire
	ld (hl),080h		;d7f2   ; 0x80, en hacia donde mira y si esta en el aire
	inc hl			;d7f4   ; HL al byte siguiente de hacia donde mira y si esta en el aire
	ld (hl),058h		;d7f5   ; 0x58, en hacia donde mira y si esta en el aire
	inc hl			;d7f7   ; HL al byte siguiente de hacia donde mira y si esta en el aire
	ld (hl),001h		;d7f8   ; 1, en hacia donde mira y si esta en el aire
	call donde_empieza		;d7fa   ; uno de tres sitios, al azar
	ld (0d692h),hl		;d7fd   ; guarda en que sala del mapa esta
entra_en_una_sala:		; La monta, y coloca al monstruo
	ld hl,0d7a8h		;d800   ; a donde va el ascensor
	ld de,0d7a9h		;d803   ; los colores de la pared
	ld bc,0000bh		;d806   ; 11 bytes
	ld (hl),000h		;d809   ; 0, en a donde va el ascensor
	ldir		;d80b   ; copia a donde va el ascensor en: los colores de la pared
	ld hl,0d70ah		;d80d   ; donde esta el nido
	ld de,0d70bh		;d810   ; donde esta el nido, byte alto
	ld bc,00031h		;d813   ; 49 bytes
	ld (hl),000h		;d816   ; 0, en donde esta el nido
	ldir		;d818   ; copia donde esta el nido en: donde esta el nido, byte alto
	ld a,(0d73ch)		;d81a   ; que clase de sala es
	push af			;d81d   ; guarda A y banderas, que saldra en BC
	call lee_la_sala		;d81e   ; las piezas, los objetos, los personajes y la clase
	ld hl,04fb1h		;d821
	ld (088d3h),hl		;d824   ; guarda si los objetos llevan color, dos instrucciones que se cambian aqui
	call revienta_3		;d827   ; atras, a 0x8822: los que tenga la lista
	ld hl,0000eh		;d82a
	ld (088d3h),hl		;d82d   ; guarda si los objetos llevan color, dos instrucciones que se cambian aqui
	pop bc			;d830   ; BC, con lo que habia en A y banderas
	ld a,(0d73ch)		;d831   ; que clase de sala es
	cp 002h		;d834   ; que clase de sala es: 2?
	jr z,entra_en_una_sala_1		;d836   ; si: adelante, a 0xD841: disparo, sombras y lo que cae
	xor b			;d838   ; que clase de sala es, comparado, bit a bit, con B
	dec a			;d839   ; que clase de sala es - 1
	jr nz,entra_en_una_sala_2		;d83a   ; no: adelante, a 0xD844: en que sala del mapa esta
	ld a,058h		;d83c   ; 0x58, para la Y del monstruo
	ld (0d67ah),a		;d83e   ; guarda la Y del monstruo
entra_en_una_sala_1:
	call 072d5h		;d841   ; disparo, sombras y lo que cae
entra_en_una_sala_2:
	ld hl,(0d692h)		;d844   ; en que sala del mapa esta
	ld a,(hl)			;d847   ; lee en que sala del mapa esta
	cp 06ch		;d848   ; en que sala del mapa esta: 0x6C?
	jr c,entra_en_una_sala_3		;d84a   ; si: adelante, a 0xD856: si va en el ascensor
	cp 06fh		;d84c   ; en que sala del mapa esta: 0x6F?
	jp nc,entra_en_una_sala_3		;d84e   ; no: adelante, a 0xD856: si va en el ascensor
	call 072b0h		;d851   ; puntos sueltos en las dos salas grandes
	jr una_vuelta		;d854   ; la vuelta entera de la partida
entra_en_una_sala_3:
	ld a,(0d682h)		;d856   ; si va en el ascensor
	and a			;d859   ; es cero? (si va en el ascensor)
	jr nz,entra_en_una_sala_5		;d85a   ; no: adelante, a 0xD871
	ld a,(0d73ch)		;d85c   ; que clase de sala es
	cp 001h		;d85f   ; que clase de sala es: 1?
	ld a,006h		;d861   ; 6, para la postura
	jr nz,entra_en_una_sala_4		;d863   ; no: adelante, a 0xD867: la postura
	ld a,011h		;d865   ; 0x11, para la postura
entra_en_una_sala_4:
	ld (0d67fh),a		;d867   ; guarda la postura
	ld a,00fh		;d86a   ; 0x0F, para la espera al andar
	ld (0d7abh),a		;d86c   ; guarda la espera al andar
	jr nc,una_vuelta		;d86f   ; no: la vuelta entera de la partida
entra_en_una_sala_5:
	ld e,068h		;d871
	ld d,000h		;d873
	ld c,d			;d875
	ld a,004h		;d876
	ld b,026h		;d878
	call pinta_una_figura		;d87a   ; el dibujo B en DE
	ld d,080h		;d87d
	inc b			;d87f
	call pinta_una_figura		;d880   ; el dibujo B en DE
una_vuelta:		; La vuelta entera de la partida
	ld a,0ffh		;d883
	call pinta_todo_lo_que_se_mueve		;d885   ; con A=255, solo prepara la sala
	call busca_el_sitio_de_la_vaina		;d888   ; una por cada zona exterior
	call prepara_la_copia		;d88b   ; con la clase 2, que solo manda puntos
	ld (0d677h),a		;d88e   ; guarda el mando
	inc a			;d891
	ld (0d719h),a		;d892   ; guarda si los objetos estan pintados
una_vuelta_1:
	ld a,016h		;d895
	call mira_una_tecla		;d897   ; Z si esta pulsada
	nop			;d89a
	jr nz,una_vuelta_2		;d89b   ; no: adelante, a 0xD8A8: de la copia limpia a la de trabajo
	ld a,047h		;d89d
	call mira_una_tecla		;d89f   ; Z si esta pulsada
	nop			;d8a2
	call z,mira_el_boton_de_bajar		;d8a3   ; se deja caer o entra en el conducto
	bit 2,a		;d8a6   ; bit 2 de A?
una_vuelta_2:
	call repon_la_sala		;d8a8   ; de la copia limpia a la de trabajo
	call mueve_las_estrellas		;d8ab   ; tres planos, cada uno a su velocidad
	xor a			;d8ae   ; A a cero, para con A=255, solo prepara la sala
	call pinta_todo_lo_que_se_mueve		;d8af   ; con A=255, solo prepara la sala
	xor a			;d8b2   ; A a cero, para si el juego lleva el mando
	ld (0d676h),a		;d8b3   ; guarda si el juego lleva el mando
	nop			;d8b6
	nop			;d8b7
	nop			;d8b8
	call panel_de_niveles		;d8b9   ; sale con RETURN
	call ensenia_todo		;d8bc   ; Y espera a que acabe
	ld hl,072d4h		;d8bf
	ld a,(0d67fh)		;d8c2   ; la postura
	and a			;d8c5   ; es cero? (la postura)
	jr nz,una_vuelta_3		;d8c6   ; no: adelante, a 0xD8D2: que trampilla ha cogido
	or (hl)			;d8c8
	ld a,01ch		;d8c9
	call z,suena		;d8cb   ; efecto A
	ld (hl),001h		;d8ce
	jr cambia_de_sala_por_trampilla		;d8d0   ; A la que diga la sala
una_vuelta_3:
	ld (hl),000h		;d8d2
cambia_de_sala_por_trampilla:		; A la que diga la sala
	ld a,(0d70eh)		;d8d4   ; que trampilla ha cogido
	and a			;d8d7   ; es cero? (que trampilla ha cogido)
	ld hl,(0d692h)		;d8d8   ; en que sala del mapa esta
	jr z,sale_por_un_lado		;d8db   ; si: O le ha pasado algo
	push af			;d8dd   ; guarda A y banderas mientras llama a suena
	ld a,01bh		;d8de
	call suena		;d8e0   ; efecto A
	pop af			;d8e3   ; A y banderas otra vez: que clase de sala es
	bit 0,a		;d8e4   ; bit 0 de A?
	jr z,cambia_de_sala_por_trampilla_4		;d8e6   ; no: adelante, a 0xD916: a que sala va la de abajo
	ld a,(0d73ch)		;d8e8   ; que clase de sala es
	dec a			;d8eb   ; que clase de sala es - 1
	ld a,0b2h		;d8ec   ; 0xB2, para la X del monstruo
	jr nz,cambia_de_sala_por_trampilla_1		;d8ee   ; no: adelante, a 0xD8F2: la X del monstruo
	ld a,0c2h		;d8f0   ; 0xC2, para la X del monstruo
cambia_de_sala_por_trampilla_1:
	ld (0d679h),a		;d8f2   ; guarda la X del monstruo
	ld a,(0d73eh)		;d8f5   ; a que sala va la de arriba
cambia_de_sala_por_trampilla_2:
	ld b,000h		;d8f8
	ld c,a			;d8fa   ; a que sala va la de arriba, a C
	bit 7,a		;d8fb   ; bit 7 de a que sala va la de arriba?
	jr z,cambia_de_sala_por_trampilla_3		;d8fd   ; no: adelante, a 0xD905: en que sala del mapa esta
	dec b			;d8ff
	res 7,a		;d900   ; quita el bit 7 de a que sala va la de arriba
	cpl			;d902
	ld c,a			;d903   ; a que sala va la de arriba, a C
	inc bc			;d904   ; BC, uno mas
cambia_de_sala_por_trampilla_3:
	add hl,bc			;d905   ; HL + BC
	ld (0d692h),hl		;d906   ; guarda en que sala del mapa esta
	call 072d5h		;d909   ; disparo, sombras y lo que cae
	ld hl,0d678h		;d90c   ; hacia donde mira y si esta en el aire
	ld a,080h		;d90f   ; 0x80, para guardarloa en hacia donde mira y si esta en el
	xor (hl)			;d911   ; 0x80, comparado, bit a bit, con hacia donde mira y si esta en el
	ld (hl),a			;d912   ; lo guarda en hacia donde mira y si esta en el aire
	jp entra_en_una_sala		;d913   ; la monta, y coloca al monstruo
cambia_de_sala_por_trampilla_4:
	ld a,(0d73fh)		;d916   ; a que sala va la de abajo
	jr cambia_de_sala_por_trampilla_2		;d919   ; atras, a 0xD8F8
sale_por_un_lado:		; O le ha pasado algo
	ld a,(0d681h)		;d91b   ; lo que le pasa al monstruo
	and a			;d91e   ; es cero? (lo que le pasa al monstruo)
	jr z,sale_por_un_lado_1		;d91f   ; si: adelante, a 0xD928: segun el numero de la que tiene
	cp 002h		;d921   ; 2?
	jr z,sala_de_al_lado		;d923   ; si: izquierda o derecha
	jp 072a1h		;d925   ; antes de empezar otra vez
sale_por_un_lado_1:
	jp a_que_sala_va		;d928   ; segun el numero de la que tiene
sale_por_un_lado_2:
	cp 002h		;d92b   ; 2?
	ld a,(0d67ah)		;d92d   ; la Y del monstruo
	ld bc,00008h		;d930
	ld d,a			;d933   ; la Y del monstruo, a D
	jr nz,pon_la_sala_5		;d934   ; no: adelante, a 0xD984
	cp 0d6h		;d936   ; la Y del monstruo: 0xD6?
	jr c,pon_la_sala_3		;d938   ; si: adelante, a 0xD977
	cp 0ddh		;d93a   ; la Y del monstruo: 0xDD?
	jr nc,pon_la_sala_3		;d93c   ; no: adelante, a 0xD977
	ld a,09ah		;d93e   ; 0x9A, para la Y del monstruo
sale_por_un_lado_3:
	and a			;d940   ; quita el acarreo antes de restar
	sbc hl,bc		;d941   ; HL - BC
pon_la_sala:		; Y vuelve a entrar
	ld b,080h		;d943
pon_la_sala_1:
	ld (0d692h),hl		;d945   ; guarda en que sala del mapa esta
	ld d,a			;d948
	ld (0d67ah),a		;d949   ; guarda la Y del monstruo
	ld a,001h		;d94c   ; 1, para en que pantalla de la sala esta
	ld (0d67bh),a		;d94e   ; guarda en que pantalla de la sala esta
	push hl			;d951   ; guarda HL: hace falta para otra cosa (la pantalla del disparo)
	ld hl,0d68bh		;d952   ; la pantalla del disparo
	ld a,b			;d955
	add a,(hl)			;d956   ; A + la pantalla del disparo
	ld (hl),a			;d957   ; lo guarda en la pantalla del disparo
	ld hl,0d6bah		;d958   ; la pantalla de la bomba
	ld a,b			;d95b
	add a,(hl)			;d95c   ; A + la pantalla de la bomba
	ld (hl),a			;d95d   ; lo guarda en la pantalla de la bomba
	ld hl,0d6b0h		;d95e   ; la pantalla del humano
	ld a,b			;d961
	add a,(hl)			;d962   ; A + la pantalla del humano
	ld (hl),a			;d963   ; lo guarda en la pantalla del humano
	pop hl			;d964   ; HL otra vez, como en 0xD951
	ld a,(hl)			;d965   ; lee el byte que toca
	cp 00fh		;d966   ; 0x0F?
	jr nc,pon_la_sala_2		;d968   ; no: adelante, a 0xD974: la monta, y coloca al monstruo
	ld a,d			;d96a
	cp 050h		;d96b   ; 0x50?
	jr nc,pon_la_sala_2		;d96d   ; no: adelante, a 0xD974: la monta, y coloca al monstruo
	ld a,050h		;d96f   ; 0x50, para la Y del monstruo
	ld (0d67ah),a		;d971   ; guarda la Y del monstruo
pon_la_sala_2:
	jp entra_en_una_sala		;d974   ; la monta, y coloca al monstruo
pon_la_sala_3:
	cp 09bh		;d977   ; la Y del monstruo: 0x9B?
	jr c,sala_de_al_lado		;d979   ; si: izquierda o derecha
	cp 0b4h		;d97b   ; la Y del monstruo: 0xB4?
	jr nc,sala_de_al_lado		;d97d   ; no: izquierda o derecha
	ld a,0e8h		;d97f
pon_la_sala_4:
	add hl,bc			;d981   ; HL + BC
	jr pon_la_sala		;d982   ; Y vuelve a entrar
pon_la_sala_5:
	cp 0f8h		;d984   ; la Y del monstruo: 0xF8?
	jr nc,pon_la_sala_6		;d986   ; no: adelante, a 0xD98E
	cp 0f4h		;d988   ; la Y del monstruo: 0xF4?
	ld a,074h		;d98a
	jr nc,sale_por_un_lado_3		;d98c   ; no: atras, a 0xD940: en que sala del mapa esta
pon_la_sala_6:
	ld a,d			;d98e   ; la Y del monstruo, a A
	cp 0a0h		;d98f   ; la Y del monstruo: 0xA0?
	jr c,sala_de_al_lado		;d991   ; si: izquierda o derecha
	cp 0a4h		;d993   ; la Y del monstruo: 0xA4?
	ld a,03ch		;d995
	jr c,pon_la_sala_4		;d997   ; si: atras, a 0xD981
sala_de_al_lado:		; Izquierda o derecha
	ld a,(0d67bh)		;d999   ; en que pantalla de la sala esta
	cp 001h		;d99c   ; en que pantalla de la sala esta: 1?
	ld a,(0d679h)		;d99e   ; la X del monstruo
	jp nc,07256h		;d9a1   ; no: de la sala
	cp 0f4h		;d9a4   ; la X del monstruo: 0xF4?
	jr c,sala_de_al_lado_1		;d9a6   ; si: adelante, a 0xD9B2: con el suceso 2
	cp 0feh		;d9a8   ; la X del monstruo: 0xFE?
	jp nc,07295h		;d9aa   ; no: las diez vainas
	ld b,002h		;d9ad
	jp 07283h		;d9af   ; del exterior
sala_de_al_lado_1:
	call puede_salir_volando		;d9b2   ; con el suceso 2
	jr nz,sala_de_al_lado_2		;d9b5   ; no: adelante, a 0xD9C3
	cp 06dh		;d9b7   ; 0x6D?
	jp z,partida_nueva		;d9b9   ; si: menu, y todo a cero
	cp 06ch		;d9bc   ; 0x6C?
	jr z,sala_de_al_lado_2		;d9be   ; si: adelante, a 0xD9C3
	ld hl,073c7h		;d9c0
sala_de_al_lado_2:
	dec hl			;d9c3   ; HL, al byte de antes
	ld b,001h		;d9c4
	ld a,0f0h		;d9c6
	jp 0727ah		;d9c8
ensenia_todo:		; Y espera a que acabe
	ld a,001h		;d9cb   ; 1, para que hay que ensenar en la pantalla
	ld (0d650h),a		;d9cd   ; guarda que hay que ensenar en la pantalla
	halt			;d9d0
	ret			;d9d1   ; fin de ensenia_todo
puede_salir_volando:		; Con el suceso 2
	ld a,(0d681h)		;d9d2   ; lo que le pasa al monstruo
	cp 002h		;d9d5   ; lo que le pasa al monstruo: 2?
	ret nz			;d9d7   ; sale de puede_salir_volando si no es igual (lo que le pasa al monstruo)
	xor a			;d9d8   ; A a cero, para si hay bomba
	ld (0d6b9h),a		;d9d9   ; guarda si hay bomba
	ld (0d6aeh),a		;d9dc   ; guarda el humano que corre
	ld a,(hl)			;d9df   ; lee el byte que toca
	ret			;d9e0   ; fin de puede_salir_volando
prepara_la_copia:		; Con la clase 2, que solo manda puntos
	call guarda_la_sala_limpia		;d9e1   ; el acarreo, del reves: ahora avisa de lo contrario
	call mueve_las_estrellas		;d9e4   ; tres planos, cada uno a su velocidad
	ld hl,0d73ch		;d9e7   ; que clase de sala es
	ld b,(hl)			;d9ea   ; B, de que clase de sala es
	ld (hl),002h		;d9eb   ; 2, en que clase de sala es
	call ensenia_todo		;d9ed   ; Y espera a que acabe
	ld (hl),b			;d9f0
	nop			;d9f1
	nop			;d9f2
	nop			;d9f3
	xor a			;d9f4   ; A a cero y Z
	ret			;d9f5   ; sale con A a cero y Z de prepara_la_copia

; ----------------------------------------------------------------------
; DATOS suelto_D9F6: Dos bytes
;   0xd9f6..0xd9f8  (2 bytes)
DATA_suelto_D9F6:
	defb 0c9h,000h	; d9f6

; ----------------------------------------------------------------------
; DATOS linea_a_medio_pintar: Mascara y dibujo mientras se corren
;   0xd9f8..0xda26  (46 bytes)
DATA_linea_a_medio_pintar:
	defb 000h,03fh,080h,000h,017h,000h,000h,000h,0aeh,0eeh,000h,00eh,000h,000h,025h,000h	; d9f8  .?............%.
	defb 0ffh,0ffh,0ffh,00fh,047h,047h,047h,047h,000h,000h,000h,000h,000h,000h,000h,000h	; da08  ....GGGG........
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; da18  ..............

; ======================================================================
; CODIGO 0xda26..0xda56  (48 bytes)
; ======================================================================


dale_la_vuelta_al_dibujo:		; Izquierda y derecha, en la memoria
	push af			;da26   ; guarda A y banderas: se saca mas adelante, en otra parte
	push hl			;da27   ; guarda HL: se saca mas adelante, en otra parte
	push de			;da28   ; guarda DE: se saca mas adelante, en otra parte
	push bc			;da29   ; guarda BC: se saca mas adelante, en otra parte
	push af			;da2a   ; guarda A y banderas: se saca mas adelante, en otra parte
	ld bc,(0d644h)		;da2b   ; el ancho del dibujo
	ld hl,(0d646h)		;da2f   ; donde esta el dibujo
dale_la_vuelta_al_dibujo_1:
	push bc			;da32   ; guarda BC: el bucle lo gasta
	push hl			;da33   ; guarda HL: el bucle lo gasta
	ld b,c			;da34   ; el ancho del dibujo, byte bajo, a B
	push bc			;da35   ; guarda BC: el bucle lo gasta
	ld de,0da0fh		;da36
dale_la_vuelta_al_dibujo_2:
	push bc			;da39   ; guarda BC: el bucle lo gasta
	ld c,(hl)			;da3a   ; C, de donde esta el dibujo
	ld b,008h		;da3b   ; 8 vueltas
dale_la_vuelta_al_dibujo_3:
	rlc c		;da3d   ; donde esta el dibujo: gira a la izquierda
	rra			;da3f   ; A: a la derecha: el bit 0 sale al acarreo
	djnz dale_la_vuelta_al_dibujo_3		;da40   ; repite desde 0xDA3D, 8 vueltas
	ld (de),a			;da42   ; lo guarda donde apunta DE
	inc hl			;da43   ; HL al byte siguiente de donde esta el dibujo
	dec de			;da44   ; DE, al byte de antes
	pop bc			;da45   ; BC otra vez, como en 0xDA39
	djnz dale_la_vuelta_al_dibujo_2		;da46   ; repite desde 0xDA39, B vueltas: 8 vueltas
	pop bc			;da48   ; BC otra vez, como en 0xDA35
	pop hl			;da49   ; HL otra vez, como en 0xDA33
	inc de			;da4a   ; DE al byte siguiente, para la proxima
	ld b,000h		;da4b   ; 256 vueltas
	ex de,hl			;da4d   ; HL pasa a DE, y al reves
	ldir		;da4e   ; copia BC bytes de HL a DE
	ex de,hl			;da50   ; HL pasa a DE, y al reves
	pop bc			;da51   ; BC otra vez, como en 0xDA32
	djnz dale_la_vuelta_al_dibujo_1		;da52   ; repite desde 0xDA32, B vueltas
	jr $+75		;da54   ; adelante, a 0xDA9F

; ----------------------------------------------------------------------
; DATOS relleno_DA56: Relleno entre rutinas
;   0xda56..0xda62  (12 bytes)
DATA_relleno_DA56:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; da56  ............

; ======================================================================
; CODIGO 0xda62..0xdaa6  (68 bytes)
; ======================================================================


pon_el_dibujo_boca_abajo:		; En la memoria
	push af			;da62   ; guarda A y banderas: el bucle lo gasta
	push hl			;da63   ; guarda HL: el bucle lo gasta
	push de			;da64   ; guarda DE: el bucle lo gasta
	push bc			;da65   ; guarda BC: el bucle lo gasta
	ld hl,(0d646h)		;da66   ; donde esta el dibujo
	ld d,h			;da69   ; donde esta el dibujo, byte alto, a D
	ld e,l			;da6a   ; donde esta el dibujo, byte bajo, a E
	ld a,(0d645h)		;da6b   ; el alto del dibujo
	or a			;da6e   ; el alto del dibujo: es cero?
pon_el_dibujo_boca_abajo_1:
	ld c,a			;da6f   ; el alto del dibujo, a C
	push af			;da70   ; guarda A y banderas: el bucle lo gasta
	ld a,(0d644h)		;da71   ; el ancho del dibujo
	ld b,000h		;da74   ; 0 vueltas
pon_el_dibujo_boca_abajo_2:
	add hl,bc			;da76   ; donde esta el dibujo + BC
	dec a			;da77   ; el ancho del dibujo - 1
	jr nz,pon_el_dibujo_boca_abajo_2		;da78   ; no: atras, a 0xDA76: 0 vueltas
pon_el_dibujo_boca_abajo_3:
	ld b,000h		;da7a   ; 0 vueltas
	ld a,(0d644h)		;da7c   ; el ancho del dibujo
	ld c,a			;da7f   ; el ancho del dibujo, a C
	and a			;da80   ; quita el acarreo antes de restar
	sbc hl,bc		;da81   ; donde esta el dibujo - BC
	ld a,d			;da83   ; donde esta el dibujo, byte alto, a A
	xor h			;da84   ; donde esta el dibujo, byte alto, comparado, bit a bit, con donde esta el dibujo, byte alto
	jr nz,pon_el_dibujo_boca_abajo_4		;da85   ; no: adelante, a 0xDA8B
	ld a,e			;da87   ; donde esta el dibujo, byte bajo, a A
	xor l			;da88   ; donde esta el dibujo, byte bajo, comparado, bit a bit, con donde esta el dibujo, byte bajo
	jr z,pon_el_dibujo_boca_abajo_6		;da89   ; si: adelante, a 0xDA9F
pon_el_dibujo_boca_abajo_4:
	push hl			;da8b   ; guarda HL: el bucle lo gasta
	ld b,c			;da8c   ; el ancho del dibujo, a B
pon_el_dibujo_boca_abajo_5:
	ld a,(de)			;da8d   ; lee el byte que toca
	ld c,(hl)			;da8e   ; C, de donde esta el dibujo
	ld (hl),a			;da8f   ; lo guarda en donde esta el dibujo
	ld a,c			;da90   ; donde esta el dibujo, a A
	ld (de),a			;da91   ; lo guarda donde apunta DE
	inc de			;da92   ; DE al byte siguiente, para la proxima
	inc hl			;da93   ; HL al byte siguiente de donde esta el dibujo
	djnz pon_el_dibujo_boca_abajo_5		;da94   ; repite desde 0xDA8D, B vueltas
	pop hl			;da96   ; HL otra vez, como en 0xDA8B
	ld a,d			;da97   ; donde esta el dibujo, byte alto, a A
	xor h			;da98   ; donde esta el dibujo, byte alto, comparado, bit a bit, con H
	jr nz,pon_el_dibujo_boca_abajo_3		;da99   ; no: atras, a 0xDA7A: 0 vueltas
	ld a,e			;da9b   ; donde esta el dibujo, byte bajo, a A
	xor l			;da9c   ; donde esta el dibujo, byte bajo, comparado, bit a bit, con L
	jr nz,pon_el_dibujo_boca_abajo_3		;da9d   ; no: atras, a 0xDA7A: 0 vueltas
pon_el_dibujo_boca_abajo_6:
	pop af			;da9f   ; A y banderas otra vez, como en 0xDA70
	ret c			;daa0   ; sale de pon_el_dibujo_boca_abajo si hay acarreo
	pop bc			;daa1   ; BC otra vez, como en 0xDA65
	pop de			;daa2   ; DE otra vez, como en 0xDA64
	pop hl			;daa3   ; HL otra vez, como en 0xDA63
	pop af			;daa4   ; A y banderas otra vez, como en 0xDA62
	ret			;daa5   ; fin de pon_el_dibujo_boca_abajo

; ----------------------------------------------------------------------
; DATOS suelto_DAA6: Dos ceros
;   0xdaa6..0xdaa8  (2 bytes)
DATA_suelto_DAA6:
	defb 000h,000h	; daa6

; ----------------------------------------------------------------------
; DATOS tabla_de_dibujos: Donde esta cada uno, lo ancho y lo alto; dos bits
;   dicen como esta en la memoria
;   0xdaa8..0xdd00  (600 bytes)
DATA_tabla_de_dibujos:
	defb 040h,09ch,002h,021h,0c5h,09ch,002h,021h,04ah,09dh,002h,021h,0cfh,09dh,003h,028h	; daa8  @..!...!J..!...(
	defb 0bfh,09eh,002h,028h,061h,09fh,002h,028h,002h,0a0h,003h,028h,0f3h,0a0h,003h,028h	; dab8  ...(a..(...(...(
	defb 0e4h,0a1h,003h,028h,0d5h,0a2h,003h,028h,0c6h,0a3h,003h,008h,0f7h,0a3h,003h,009h	; dac8  ...(...(........
	defb 02eh,0a4h,002h,00ah,06bh,0a4h,002h,008h,08ch,0a4h,001h,010h,0adh,0a4h,004h,01bh	; dad8  ....k...........
	defb 085h,0a5h,004h,01bh,05dh,0a6h,006h,014h,04dh,0a7h,006h,014h,0ebh,0bfh,006h,014h	; dae8  ....]...M.......
	defb 0dbh,0c0h,006h,00dh,05fh,0a9h,002h,028h,0ffh,0a9h,004h,023h,017h,0abh,003h,01fh	; daf8  ...._..(...#....
	defb 0d1h,0abh,004h,019h,099h,0ach,005h,00bh,007h,0adh,002h,014h,057h,0adh,002h,014h	; db08  ............W...
	defb 0a7h,0adh,002h,009h,0cbh,0adh,002h,00fh,0e5h,081h,002h,00ah,011h,0aeh,082h,008h	; db18  ................
	defb 031h,0aeh,082h,01fh,0adh,0aeh,082h,01fh,029h,0afh,082h,01fh,0a5h,0afh,002h,010h	; db28  1.......).......
	defb 000h,0f5h,020h,018h,0e5h,0afh,002h,020h,0bch,098h,002h,020h,020h,099h,002h,020h	; db38  .. .... ...  .. 
	defb 0bch,098h,005h,028h,0bfh,0a8h,002h,028h,077h,0b3h,004h,017h,02fh,0b4h,004h,017h	; db48  ...(...(w.../...
	defb 09fh,0b5h,004h,017h,057h,0b6h,008h,004h,097h,0b6h,008h,004h,0d7h,0b6h,008h,004h	; db58  ....W...........
	defb 017h,0b7h,082h,010h,057h,0b7h,082h,010h,097h,0b7h,082h,010h,0d7h,0b7h,082h,00eh	; db68  ....W...........
	defb 00fh,0b8h,082h,00eh,047h,0b8h,082h,00eh,077h,0c1h,003h,010h,0ddh,0c1h,003h,008h	; db78  ....G...w.......
	defb 00dh,0c2h,001h,018h,01bh,0b9h,002h,013h,067h,0b9h,002h,014h,0b7h,0b9h,002h,015h	; db88  ........g.......
	defb 00ch,07bh,005h,00fh,057h,07bh,002h,00ch,06fh,07bh,002h,00eh,0bfh,0bah,002h,00dh	; db98  .{..W{..o{......
	defb 0f3h,0bah,002h,00dh,027h,0bbh,002h,00dh,05bh,0bbh,002h,00eh,093h,0bbh,002h,00eh	; dba8  ....'...[.......
	defb 0cbh,0bbh,003h,00eh,01fh,0bch,002h,00eh,057h,0bch,002h,00eh,08fh,0bch,002h,00eh	; dbb8  ........W.......
	defb 0c7h,0bch,002h,009h,0ebh,0bch,002h,009h,00fh,0bdh,002h,009h,033h,0bdh,002h,00fh	; dbc8  ............3...
	defb 06fh,0bdh,002h,00fh,0abh,0bdh,002h,00fh,093h,0bah,002h,00dh,080h,07ah,002h,011h	; dbd8  o............z..
	defb 0c4h,07ah,002h,011h,08fh,0beh,002h,00eh,0c7h,0beh,002h,00eh,0ffh,0beh,002h,00eh	; dbe8  .z..............
	defb 037h,0bfh,002h,00fh,073h,0bfh,002h,00fh,0afh,0bfh,002h,00fh,0b5h,0b1h,085h,00eh	; dbf8  7...s...........
	defb 04bh,0b2h,085h,00eh,0e1h,0b2h,085h,00eh,065h,0b0h,087h,018h,00bh,0bah,082h,00ch	; dc08  K.......e.......
	defb 03bh,0bah,082h,00ch,044h,07ah,003h,00ah,0e7h,0bdh,003h,00ah,023h,0beh,003h,00ah	; dc18  ;...Dz......#...
	defb 05fh,0beh,002h,00ah,0b3h,0b8h,001h,005h,0bdh,0b8h,001h,005h,000h,0f8h,002h,008h	; dc28  _...............
	defb 08bh,07bh,002h,00dh,0a5h,07bh,002h,00dh,0c7h,0b8h,001h,008h,0d7h,0b8h,001h,008h	; dc38  .{...{..........
	defb 0e7h,0b8h,001h,008h,0f7h,0b8h,001h,008h,087h,0aah,008h,010h,03fh,0c2h,008h,00fh	; dc48  ............?...
	defb 0b7h,0c2h,005h,00eh,0fdh,0c2h,005h,00fh,03ch,0f1h,004h,020h,0cch,0f1h,004h,020h	; dc58  ........<.. ... 
	defb 094h,05bh,004h,020h,0d4h,066h,004h,020h,0b4h,065h,004h,020h,044h,066h,004h,020h	; dc68  .[. .f. .e. Df. 
	defb 0bfh,07bh,002h,00ch,0d9h,07bh,002h,040h,059h,07ch,008h,010h,0d9h,07ch,002h,040h	; dc78  .{...{.@Y|...|.@
	defb 059h,07dh,008h,010h,0d9h,07dh,002h,040h,059h,07eh,008h,010h,0d9h,07eh,002h,00fh	; dc88  Y}...}.@Y~...~..
	defb 0f7h,07eh,002h,00fh,0ffh,0a9h,004h,022h,015h,07fh,004h,020h,0a5h,07fh,004h,020h	; dc98  .~....."... ... 
	defb 035h,080h,004h,020h,0c5h,080h,004h,020h,055h,081h,004h,020h,004h,05bh,004h,020h	; dca8  5.. ... U.. .[. 
	defb 094h,05bh,004h,020h,024h,05ch,004h,020h,0b4h,05ch,004h,020h,044h,05dh,004h,020h	; dcb8  .[. $\. .\. D]. 
	defb 0d4h,05dh,004h,020h,064h,05eh,004h,020h,0f4h,05eh,004h,020h,084h,05fh,004h,020h	; dcc8  .]. d^. .^. ._. 
	defb 014h,060h,004h,020h,0a4h,060h,004h,020h,034h,061h,004h,020h,0c4h,061h,004h,020h	; dcd8  .`. .`. 4a. .a. 
	defb 054h,062h,004h,020h,0e4h,062h,004h,020h,074h,063h,004h,020h,004h,064h,004h,020h	; dce8  Tb. .b. tc. .d. 
	defb 094h,064h,004h,020h,024h,065h,004h,020h	; dcf8  .d. $e. 

; ======================================================================
; CODIGO 0xdd00..0xdd23  (35 bytes)
; ======================================================================


mira_una_tecla:		; Z si esta pulsada: bits 4 a 6, el bit; 0 a 3, la fila
	push bc			;dd00   ; guarda BC: el bucle lo gasta
	push af			;dd01   ; guarda A y banderas: hace falta para otra cosa
	and 00fh		;dd02   ; A: solo los bits de 0x0F
	ld c,a			;dd04
	di			;dd05   ; sin interrupciones: va a usar la pila o el VDP
	in a,(0aah)		;dd06
	and 0f0h		;dd08   ; A: solo los bits de 0xF0
	add a,c			;dd0a
	out (0aah),a		;dd0b
	in a,(0a9h)		;dd0d
	ei			;dd0f   ; vuelven las interrupciones, y con ellas la musica
	ld c,a			;dd10
	pop af			;dd11   ; A y banderas otra vez, como en 0xDD01
	rrca			;dd12   ; entre 16: A y banderas otra vez, como
	rrca			;dd13   ; entre 16: A y banderas otra vez, como
	rrca			;dd14   ; entre 16: A y banderas otra vez, como
	rrca			;dd15   ; entre 16: A y banderas otra vez, como
	and 007h		;dd16   ; A: solo los bits de 7
	ld b,a			;dd18
	ld a,001h		;dd19
	jr z,mira_una_tecla_2		;dd1b   ; si: adelante, a 0xDD20
mira_una_tecla_1:
	rlca			;dd1d   ; A: gira a la izquierda
	djnz mira_una_tecla_1		;dd1e   ; repite desde 0xDD1D, B vueltas
mira_una_tecla_2:
	and c			;dd20
	pop bc			;dd21   ; BC otra vez, como en 0xDD00
	ret			;dd22   ; fin de mira_una_tecla

; ----------------------------------------------------------------------
; DATOS resto_DD23: Sin uso visto
;   0xdd23..0xdd50  (45 bytes)
DATA_resto_DD23:
	defb 07eh,080h,07eh,080h,07eh,080h,07eh,080h,07eh,080h,07eh,080h,07eh,0f5h,0cdh,070h	; dd23  ~.~.~.~.~.~.~..p
	defb 0ddh,0fbh,0f1h,0d3h,098h,0c9h,07eh,081h,07eh,081h,07eh,081h,07eh,0cdh,07eh,0ddh	; dd33  ......~.~.~.~.~.
	defb 0fbh,0dbh,098h,0c9h,07eh,080h,07eh,080h,07eh,080h,07eh,080h,07eh	; dd43  ....~.~.~.~.~

; ======================================================================
; CODIGO 0xdd50..0xdd5e  (14 bytes)
; ======================================================================


copia_a_la_vram:		; BC bytes de HL a DE
	ex de,hl			;dd50   ; HL pasa a DE, y al reves
	call apunta_a_la_vram		;dd51   ; HL
copia_a_la_vram_1:
	ld a,(de)			;dd54   ; lee el byte que toca: a la VRAM
	out (098h),a		;dd55   ; a la VRAM
	inc de			;dd57   ; DE al byte siguiente, para la proxima
	dec bc			;dd58   ; BC, al byte de antes
	ld a,c			;dd59
	or b			;dd5a
	jr nz,copia_a_la_vram_1		;dd5b   ; no: atras, a 0xDD54: a la VRAM
	ret			;dd5d   ; fin de copia_a_la_vram

; ----------------------------------------------------------------------
; DATOS resto_DD5E: Sin uso visto
;   0xdd5e..0xdd70  (18 bytes)
DATA_resto_DD5E:
	defb 080h,07eh,0cdh,07eh,0ddh,0fbh,0dbh,098h,012h,013h,00bh,079h,0b0h,020h,0f7h,0c9h	; dd5e  .~.~.......y. ..
	defb 080h,07eh	; dd6e

; ======================================================================
; CODIGO 0xdd70..0xdd7e  (14 bytes)
; ======================================================================


apunta_a_la_vram:		; HL
	ld a,l			;dd70
	di			;dd71   ; sin interrupciones mientras: al VDP
	out (099h),a		;dd72   ; al VDP
	ld a,h			;dd74
	and 03fh		;dd75   ; solo 14 bits de direccion
	or 040h		;dd77   ; bit 6: es para escribir
	out (099h),a		;dd79   ; al VDP
	ex (sp),hl			;dd7b   ; tiempo muerto: el VDP no va mas deprisa
	ex (sp),hl			;dd7c   ; tiempo muerto: el VDP no va mas deprisa
	ret			;dd7d   ; fin de apunta_a_la_vram

; ----------------------------------------------------------------------
; DATOS resto_DD7E: Sin uso visto
;   0xdd7e..0xdd90  (18 bytes)
DATA_resto_DD7E:
	defb 07dh,0f3h,0d3h,099h,07ch,0e6h,03fh,0d3h,099h,0e3h,0e3h,0c9h,080h,07eh,080h,07eh	; dd7e  }...|.?......~.~
	defb 080h,07eh	; dd8e

; ======================================================================
; CODIGO 0xdd90..0xdda9  (25 bytes)
; ======================================================================


casilla_de_color:		; HL, el color de ese punto
	call punto_de_la_pantalla		;dd90   ; HL, donde esta el punto B, C
	ld a,l			;dd93
	and 0f8h		;dd94   ; A: solo los bits de 0xF8
	ld e,a			;dd96
	ld d,h			;dd97
	rr d		;dd98   ; D: a la derecha, con el acarreo
	rr e		;dd9a   ; E: a la derecha, con el acarreo
	rr d		;dd9c   ; D: a la derecha, con el acarreo
	rr e		;dd9e   ; E: a la derecha, con el acarreo
	rr d		;dda0   ; D: a la derecha, con el acarreo
	rr e		;dda2   ; E: a la derecha, con el acarreo
	ld a,d			;dda4
	add a,018h		;dda5   ; A + 0x18
	ld d,a			;dda7
	ret			;dda8   ; fin de casilla_de_color

; ----------------------------------------------------------------------
; DATOS relleno_DDA9: Relleno entre rutinas
;   0xdda9..0xddb0  (7 bytes)
DATA_relleno_DDA9:
	defb 07eh,081h,07fh,081h,07eh,080h,07eh	; dda9

; ======================================================================
; CODIGO 0xddb0..0xddc5  (21 bytes)
; ======================================================================


cambia_el_modo_de_pintar:		; Escribe dos instrucciones dentro del bucle
	and a			;ddb0   ; mira si A es cero
	push hl			;ddb1   ; guarda HL: hace falta para otra cosa (la rutina: sigue en pinta_una_pieza)
	ld hl,0e294h		;ddb2   ; la rutina: sigue en pinta_una_pieza
	jr z,cambia_el_modo_de_pintar_1		;ddb5   ; si: adelante, a 0xDDBE
	ld (hl),01ah		;ddb7   ; 0x1A, en la rutina: sigue en pinta_una_pieza
	inc hl			;ddb9   ; HL al byte siguiente de la rutina: sigue en pinta_una_pieza
	ld (hl),077h		;ddba   ; 0x77, en la rutina: sigue en pinta_una_pieza
	pop hl			;ddbc   ; HL otra vez, como en 0xDDB1
	ret			;ddbd   ; fin de cambia_el_modo_de_pintar
cambia_el_modo_de_pintar_1:
	ld (hl),07eh		;ddbe   ; 0x7E, en la rutina: sigue en pinta_una_pieza
	inc hl			;ddc0   ; HL al byte siguiente, que es el que toca
	ld (hl),012h		;ddc1   ; 0x12, en la rutina: sigue en pinta_una_pieza
	pop hl			;ddc3   ; saca HL, que se guardo antes de llegar aqui
	ret			;ddc4   ; fin de cambia_el_modo_de_pintar

; ----------------------------------------------------------------------
; DATOS relleno_DDC5: Relleno entre rutinas
;   0xddc5..0xddd0  (11 bytes)
DATA_relleno_DDC5:
	defb 07eh,080h,07eh,080h,07eh,081h,07eh,080h,07eh,081h,07eh	; ddc5  ~.~.~.~.~.~

; ======================================================================
; CODIGO 0xddd0..0xdddd  (13 bytes)
; ======================================================================


tres_bytes_seguidos:		; El de la izquierda, el de en medio y el de la derecha
	ld a,l			;ddd0
	sub 008h		;ddd1   ; A - 8
	ld l,a			;ddd3
	ld d,(hl)			;ddd4
	add a,010h		;ddd5   ; A + 0x10
	ld l,a			;ddd7
	ld e,(hl)			;ddd8
	sub 008h		;ddd9   ; A - 8
	ld l,a			;dddb
	ret			;dddc   ; fin de tres_bytes_seguidos

; ----------------------------------------------------------------------
; DATOS relleno_DDDD: Relleno entre rutinas
;   0xdddd..0xdde0  (3 bytes)
DATA_relleno_DDDD:
	defb 07eh,080h,07eh	; dddd

; ======================================================================
; CODIGO 0xdde0..0xdde9  (9 bytes)
; ======================================================================


byte_siguiente_1:		; Ocho mas alla
	push af			;dde0   ; guarda A y banderas: hace falta para otra cosa
	ld a,l			;dde1
	add a,008h		;dde2   ; A + 8
	ld l,a			;dde4
	pop af			;dde5   ; A y banderas otra vez, como en 0xDDE0
	ld a,(hl)			;dde6   ; lee el byte que toca
	rra			;dde7   ; A: a la derecha: el bit 0 sale al acarreo
	ret			;dde8   ; fin de byte_siguiente_1

; ----------------------------------------------------------------------
; DATOS relleno_DDE9: Relleno entre rutinas
;   0xdde9..0xddf0  (7 bytes)
DATA_relleno_DDE9:
	defb 07fh,080h,07fh,081h,07fh,081h,07fh	; dde9

; ======================================================================
; CODIGO 0xddf0..0xddf7  (7 bytes)
; ======================================================================


byte_siguiente_2:		; Ocho mas alla
	ld a,l			;ddf0
	add a,008h		;ddf1   ; A + 8
	ld l,a			;ddf3
	ex de,hl			;ddf4   ; HL pasa a DE, y al reves
	ld a,b			;ddf5
	ret			;ddf6   ; fin de byte_siguiente_2

; ----------------------------------------------------------------------
; DATOS relleno_DDF7: Relleno entre rutinas
;   0xddf7..0xde00  (9 bytes)
DATA_relleno_DDF7:
	defb 07eh,081h,07eh,081h,07eh,081h,07eh,081h,000h	; ddf7  ~.~.~.~..

; ======================================================================
; CODIGO 0xde00..0xde06  (6 bytes)
; ======================================================================


vuelve_y_baja_una_linea:		; Siete atras
	ld a,l			;de00
	sub 007h		;de01   ; A - 7
	ld l,a			;de03
	inc de			;de04   ; DE al byte siguiente, para la proxima
	ret			;de05   ; fin de vuelve_y_baja_una_linea

; ----------------------------------------------------------------------
; DATOS relleno_DE06: Relleno entre rutinas
;   0xde06..0xde08  (2 bytes)
DATA_relleno_DE06:
	defb 080h,07eh	; de06

; ======================================================================
; CODIGO 0xde08..0xde0f  (7 bytes)
; ======================================================================


dos_bytes_1:		; Ocho mas alla
	ld d,(hl)			;de08
	ld a,l			;de09
	add a,008h		;de0a   ; A + 8
	ld l,a			;de0c
	ld e,(hl)			;de0d
	ret			;de0e   ; fin de dos_bytes_1

; ----------------------------------------------------------------------
; DATOS relleno_DE0F: Relleno entre rutinas
;   0xde0f..0xde10  (1 bytes)
DATA_relleno_DE0F:
	defb 07eh	; de0f

; ======================================================================
; CODIGO 0xde10..0xde17  (7 bytes)
; ======================================================================


dos_bytes_2:		; Ocho mas alla
	ld a,l			;de10
	add a,008h		;de11   ; A + 8
	ld l,a			;de13
	ld a,c			;de14
	ld c,(hl)			;de15
	ret			;de16   ; fin de dos_bytes_2

; ----------------------------------------------------------------------
; DATOS relleno_DE17: Relleno entre rutinas
;   0xde17..0xde18  (1 bytes)
DATA_relleno_DE17:
	defb 07eh	; de17

; ======================================================================
; CODIGO 0xde18..0xde21  (9 bytes)
; ======================================================================


dos_bytes_3:		; Ocho mas alla
	push af			;de18   ; guarda A y banderas: hace falta para otra cosa
	exx			;de19   ; cambia al otro juego de registros
	ld a,l			;de1a
	add a,008h		;de1b   ; A + 8
	ld l,a			;de1d
	ld e,(hl)			;de1e
	pop af			;de1f   ; A y banderas otra vez, como en 0xDE18
	ret			;de20   ; fin de dos_bytes_3

; ----------------------------------------------------------------------
; DATOS relleno_DE21: Relleno entre rutinas
;   0xde21..0xde25  (4 bytes)
DATA_relleno_DE21:
	defb 07eh,080h,07eh,080h	; de21

; ======================================================================
; CODIGO 0xde25..0xde2c  (7 bytes)
; ======================================================================


acaba_la_partida:		; Todas las vainas: al final
	xor a			;de25   ; A a cero, para si hay sombra en el suelo
	ld (0d7ach),a		;de26   ; guarda si hay sombra en el suelo
	jp el_final		;de29   ; diez vainas

; ----------------------------------------------------------------------
; DATOS relleno_DE2C: Relleno entre rutinas
;   0xde2c..0xde30  (4 bytes)
DATA_relleno_DE2C:
	defb 080h,07eh,080h,07eh	; de2c

; ======================================================================
; CODIGO 0xde30..0xde38  (8 bytes)
; ======================================================================


manda_los_colores_ya:		; Tras una interrupcion
	ei			;de30   ; vuelven las interrupciones, y con ellas la musica
	halt			;de31
	di			;de32   ; sin interrupciones mientras: los 768, traducidos del Spectrum al MSX
	call manda_los_colores		;de33   ; los 768, traducidos del Spectrum al MSX
	ei			;de36   ; vuelven las interrupciones, y con ellas la musica
	ret			;de37   ; fin de manda_los_colores_ya

; ----------------------------------------------------------------------
; DATOS relleno_DE38: Relleno entre rutinas
;   0xde38..0xde3a  (2 bytes)
DATA_relleno_DE38:
	defb 080h,07eh	; de38

; ======================================================================
; CODIGO 0xde3a..0xde4d  (19 bytes)
; ======================================================================


color_de_una_casilla:		; Uno solo
	call apunta_a_la_vram		;de3a   ; HL
	push ix		;de3d   ; guarda IX: hace falta para otra cosa (un color suelto)
	ld ix,09249h		;de3f   ; un color suelto
	ld bc,00001h		;de43
	call manda_los_colores_1		;de46   ; atras, a 0x97C8: los del Spectrum, sin brillo
	pop ix		;de49   ; IX otra vez, como en 0xDE3D
	ei			;de4b   ; vuelven las interrupciones, y con ellas la musica
	ret			;de4c   ; fin de color_de_una_casilla

; ----------------------------------------------------------------------
; DATOS relleno_DE4D: Relleno entre rutinas
;   0xde4d..0xde50  (3 bytes)
DATA_relleno_DE4D:
	defb 07eh,080h,07eh	; de4d

; ======================================================================
; CODIGO 0xde50..0xde5c  (12 bytes)
; ======================================================================


come_o_suelta:		; Suena y guarda
	ld a,015h		;de50
	call suena		;de52   ; efecto A
	ld e,l			;de55
	ld d,h			;de56
	ld b,0a0h		;de57
	ldir		;de59   ; copia BC bytes de HL a DE
	ret			;de5b   ; fin de come_o_suelta

; ----------------------------------------------------------------------
; DATOS relleno_DE5C: Relleno entre rutinas
;   0xde5c..0xde60  (4 bytes)
DATA_relleno_DE5C:
	defb 080h,07eh,080h,07eh	; de5c

; ======================================================================
; CODIGO 0xde60..0xde8f  (47 bytes)
; ======================================================================


mira_el_boton_de_bajar:		; Se deja caer o entra en el conducto
	ld a,(0d681h)		;de60   ; lo que le pasa al monstruo
	and a			;de63   ; es cero? (lo que le pasa al monstruo)
	ret nz			;de64   ; sale de mira_el_boton_de_bajar si no es cero: lo que le pasa al monstruo
	ld a,(0d682h)		;de65   ; si va en el ascensor
	and a			;de68   ; es cero? (si va en el ascensor)
	jp nz,partida_nueva		;de69   ; no: menu, y todo a cero
	ld a,(0d678h)		;de6c   ; hacia donde mira y si esta en el aire
	bit 5,a		;de6f   ; bit 5 de hacia donde mira y si esta en el aire?
	ret nz			;de71   ; sale de mira_el_boton_de_bajar si no es cero: hacia donde mira y si esta en el aire
	bit 1,a		;de72   ; bit 1 de hacia donde mira y si esta en el aire?
	ld a,01eh		;de74   ; 0x1E, para la espera tras un suceso
	ld (0d694h),a		;de76   ; guarda la espera tras un suceso
	jr z,mira_el_boton_de_bajar_1		;de79   ; si: adelante, a 0xDE81: que clase de sala es
	ld a,001h		;de7b   ; 1, para si ha chocado en el aire
	ld (0d695h),a		;de7d   ; guarda si ha chocado en el aire
	ret			;de80   ; fin de mira_el_boton_de_bajar
mira_el_boton_de_bajar_1:
	ld a,(0d73ch)		;de81   ; que clase de sala es
	dec a			;de84   ; que clase de sala es - 1
	ld a,001h		;de85   ; 1, para lo que le pasa al monstruo
	jr nz,mira_el_boton_de_bajar_2		;de87   ; no: adelante, a 0xDE8B: lo que le pasa al monstruo
	ld a,004h		;de89   ; 4, para lo que le pasa al monstruo
mira_el_boton_de_bajar_2:
	ld (0d681h),a		;de8b   ; guarda lo que le pasa al monstruo
	ret			;de8e   ; fin de mira_el_boton_de_bajar

; ----------------------------------------------------------------------
; DATOS relleno_DE8F: Relleno entre rutinas
;   0xde8f..0xde90  (1 bytes)
DATA_relleno_DE8F:
	defb 07eh	; de8f

; ======================================================================
; CODIGO 0xde90..0xde96  (6 bytes)
; ======================================================================


mueve_a_los_dos:		; El vehiculo y el monstruo
	call no_lo_pintes_todavia		;de90   ; cambia una instruccion
	jp mueve_al_monstruo		;de93   ; segun donde este y lo que haga

; ----------------------------------------------------------------------
; DATOS relleno_DE96: Relleno entre rutinas
;   0xde96..0xde98  (2 bytes)
DATA_relleno_DE96:
	defb 080h,07eh	; de96

; ======================================================================
; CODIGO 0xde98..0xdec3  (43 bytes)
; ======================================================================


deja_pintar_el_vehiculo:		; Cambia una instruccion
	ld a,(0d682h)		;de98   ; si va en el ascensor
	and a			;de9b   ; es cero? (si va en el ascensor)
	ld a,0c9h		;de9c
	jr z,no_lo_pintes_todavia_1		;de9e   ; si: adelante, a 0xDEAE: en que sala del mapa esta
	ld a,021h		;dea0
	jr no_lo_pintes_todavia_1		;dea2   ; adelante, a 0xDEAE: en que sala del mapa esta
no_lo_pintes_todavia:		; Cambia una instruccion
	ld a,(0d682h)		;dea4   ; si va en el ascensor
	and a			;dea7   ; es cero? (si va en el ascensor)
	ld a,021h		;dea8   ; 0x21, para lo escribe dentro de la instruccion de 0x86DB
	jr z,no_lo_pintes_todavia_1		;deaa   ; si: adelante, a 0xDEAE: en que sala del mapa esta
	ld a,0c9h		;deac   ; 0xC9, para lo escribe dentro de la instruccion de 0x86DB
no_lo_pintes_todavia_1:
	ld (086dbh),a		;deae   ; lo escribe dentro de la instruccion de 0x86DB
	ld hl,(0d692h)		;deb1   ; en que sala del mapa esta
	ld a,(hl)			;deb4   ; lee en que sala del mapa esta
	cp 00fh		;deb5   ; en que sala del mapa esta: 0x0F?
	ret c			;deb7   ; sale de no_lo_pintes_todavia si es menor
	cp 06ch		;deb8   ; en que sala del mapa esta: 0x6C?
	jp c,mueve_el_vehiculo		;deba   ; si: el de la segunda lista
	cp 06fh		;debd   ; en que sala del mapa esta: 0x6F?
	ret c			;debf   ; sale de no_lo_pintes_todavia si es menor
	jp mueve_el_vehiculo		;dec0   ; el de la segunda lista

; ----------------------------------------------------------------------
; DATOS relleno_DEC3: Relleno entre rutinas
;   0xdec3..0xdec8  (5 bytes)
DATA_relleno_DEC3:
	defb 07eh,080h,07eh,080h,07eh	; dec3

; ======================================================================
; CODIGO 0xdec8..0xdeda  (18 bytes)
; ======================================================================


donde_empieza:		; Uno de tres sitios, al azar
	ld a,r		;dec8   ; un numero al azar: el registro R
	and 003h		;deca   ; un numero al azar: solo los bits de 3
	cp 001h		;decc   ; un numero al azar: 1?
	ld hl,07386h		;dece
	ret c			;ded1   ; sale de donde_empieza si hay acarreo
	ld hl,073bfh		;ded2
	ret z			;ded5   ; sale de donde_empieza si es cero
	ld hl,07370h		;ded6
	ret			;ded9   ; fin de donde_empieza

; ----------------------------------------------------------------------
; DATOS relleno_DEDA: Sin uso visto
;   0xdeda..0xdf00  (38 bytes)
DATA_relleno_DEDA:
	defb 080h,07eh,080h,07eh,000h,07eh,000h,07eh,000h,07eh,000h,07eh,000h,07eh,000h,07eh	; deda  .~.~.~.~.~.~.~.~
	defb 000h,07eh,080h,07eh,080h,07eh,080h,07eh,081h,07eh,080h,07eh,081h,07eh,081h,07eh	; deea  .~.~.~.~.~.~.~.~
	defb 081h,07eh,081h,07eh,081h,000h	; defa

; ----------------------------------------------------------------------
; DATOS letras: Ocho bytes cada una, de la 32 en adelante
;   0xdf00..0xe0e0  (480 bytes)
DATA_letras:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,010h,010h,010h,010h,000h,010h,000h	; df00  ................
	defb 000h,024h,024h,000h,000h,000h,000h,000h,000h,024h,07eh,024h,024h,07eh,024h,000h	; df10  .$$......$~$$~$.
	defb 000h,008h,03eh,028h,03eh,00ah,03eh,008h,000h,062h,064h,008h,010h,026h,046h,000h	; df20  ..>(>.>..bd..&F.
	defb 000h,010h,028h,010h,02ah,044h,03ah,000h,000h,008h,010h,000h,000h,000h,000h,000h	; df30  ..(.*D:.........
	defb 000h,004h,008h,008h,008h,008h,004h,000h,000h,020h,010h,010h,010h,010h,020h,000h	; df40  ......... .... .
	defb 000h,000h,014h,008h,03eh,008h,014h,000h,000h,000h,008h,008h,03eh,008h,008h,000h	; df50  ....>.......>...
	defb 000h,000h,000h,000h,000h,008h,008h,010h,000h,000h,000h,000h,03eh,000h,000h,000h	; df60  ............>...
	defb 000h,000h,000h,000h,000h,018h,018h,000h,000h,000h,002h,004h,008h,010h,020h,000h	; df70  .............. .
	defb 000h,03ch,046h,04ah,052h,062h,03ch,000h,000h,018h,028h,008h,008h,008h,03eh,000h	; df80  .<FJRb<...(...>.
	defb 000h,03ch,042h,002h,03ch,040h,07eh,000h,000h,03ch,042h,00ch,002h,042h,03ch,000h	; df90  .<B.<@~..<B..B<.
	defb 000h,008h,018h,028h,048h,07eh,008h,000h,000h,07eh,040h,07ch,002h,042h,03ch,000h	; dfa0  ...(H~...~@|.B<.
	defb 000h,03ch,040h,07ch,042h,042h,03ch,000h,000h,07eh,002h,004h,008h,010h,010h,000h	; dfb0  .<@|BB<..~......
	defb 000h,03ch,042h,03ch,042h,042h,03ch,000h,000h,03ch,042h,042h,03eh,002h,03ch,000h	; dfc0  .<B<BB<..<BB>.<.
	defb 000h,000h,000h,010h,000h,000h,010h,000h,000h,000h,010h,000h,000h,010h,010h,020h	; dfd0  ............... 
	defb 000h,000h,004h,008h,010h,008h,004h,000h,000h,000h,000h,03eh,000h,03eh,000h,000h	; dfe0  ...........>.>..
	defb 000h,000h,010h,008h,004h,008h,010h,000h,000h,03ch,042h,004h,008h,000h,008h,000h	; dff0  .........<B.....
	defb 07ch,082h,092h,0a2h,0a2h,092h,082h,07ch,000h,03ch,042h,042h,07eh,042h,042h,000h	; e000  |......|.<BB~BB.
	defb 000h,07ch,042h,07ch,042h,042h,07ch,000h,000h,03ch,042h,040h,040h,042h,03ch,000h	; e010  .|B|BB|..<B@@B<.
	defb 000h,078h,044h,042h,042h,044h,078h,000h,000h,07eh,040h,07ch,040h,040h,07eh,000h	; e020  .xDBBDx..~@|@@~.
	defb 000h,07eh,040h,07ch,040h,040h,040h,000h,000h,03ch,042h,040h,04eh,042h,03ch,000h	; e030  .~@|@@@..<B@NB<.
	defb 000h,042h,042h,07eh,042h,042h,042h,000h,000h,03eh,008h,008h,008h,008h,03eh,000h	; e040  .BB~BBB..>....>.
	defb 000h,002h,002h,002h,042h,042h,03ch,000h,000h,044h,048h,070h,048h,044h,042h,000h	; e050  ....BB<..DHpHDB.
	defb 000h,040h,040h,040h,040h,040h,07eh,000h,000h,042h,066h,05ah,042h,042h,042h,000h	; e060  .@@@@@~..BfZBBB.
	defb 000h,042h,062h,052h,04ah,046h,042h,000h,000h,03ch,042h,042h,042h,042h,03ch,000h	; e070  .BbRJFB..<BBBB<.
	defb 000h,07ch,042h,042h,07ch,040h,040h,000h,000h,03ch,042h,042h,052h,04ah,03ch,000h	; e080  .|BB|@@..<BBRJ<.
	defb 000h,07ch,042h,042h,07ch,044h,042h,000h,000h,03ch,040h,03ch,002h,042h,03ch,000h	; e090  .|BB|DB..<@<.B<.
	defb 000h,0feh,010h,010h,010h,010h,010h,000h,000h,042h,042h,042h,042h,042h,03ch,000h	; e0a0  .........BBBBB<.
	defb 000h,042h,042h,042h,042h,024h,018h,000h,000h,042h,042h,042h,042h,05ah,024h,000h	; e0b0  .BBBB$...BBBBZ$.
	defb 000h,042h,024h,018h,018h,024h,042h,000h,000h,082h,044h,028h,010h,010h,010h,000h	; e0c0  .B$..$B...D(....
	defb 000h,07eh,004h,008h,010h,020h,07eh,000h,000h,00eh,008h,008h,008h,008h,00eh,000h	; e0d0  .~... ~.........

; ======================================================================
; CODIGO 0xe0e0..0xe336  (598 bytes)
; ======================================================================


pinta_el_dibujo:		; B, en DE, con el color C
	push af			;e0e0   ; guarda A y banderas: se saca mas adelante, en otra parte
	push hl			;e0e1   ; guarda HL, que saldra en A y banderas
	push de			;e0e2   ; guarda DE, que saldra en HL
	push bc			;e0e3   ; guarda BC, que saldra en DE
	push af			;e0e4   ; guarda A y banderas mientras llama a que_color_y_modo
	call que_color_y_modo		;e0e5   ; segun los bits de C
	ld (0d642h),de		;e0e8   ; guarda donde va el dibujo
	ld a,e			;e0ec
	and 0f8h		;e0ed   ; A: solo los bits de 0xF8
	rr h		;e0ef   ; H: a la derecha, con el acarreo
	rra			;e0f1   ; A: a la derecha: el bit 0 sale al acarreo
	rr h		;e0f2   ; H: a la derecha, con el acarreo
	rra			;e0f4   ; A: a la derecha: el bit 0 sale al acarreo
	rra			;e0f5   ; A: a la derecha: el bit 0 sale al acarreo
	ld (0d64dh),a		;e0f6   ; guarda la columna del dibujo
	ld a,c			;e0f9
	ld (0d649h),a		;e0fa   ; guarda el color del dibujo
	ld l,b			;e0fd
	ld h,000h		;e0fe   ; H a cero, para multiplicar solo L
	ld bc,0daa8h		;e100
	add hl,hl			;e103   ; x 4: el color del dibujo
	add hl,hl			;e104   ; x 4: el color del dibujo
	add hl,bc			;e105   ; HL + donde esta cada uno, lo ancho y lo alto
	ld c,(hl)			;e106   ; C, byte bajo de la direccion leida
	inc hl			;e107   ; HL al byte siguiente, que es el que toca
	ld b,(hl)			;e108   ; B, byte alto de la direccion leida
	inc hl			;e109   ; HL al byte siguiente, que es el que toca
	ld a,(hl)			;e10a   ; lee el byte que toca
	and 03fh		;e10b   ; donde esta cada uno, lo ancho y lo alto: solo los bits de 0x3F
	ld e,a			;e10d   ; donde esta cada uno, lo ancho y lo alto, a E
	inc hl			;e10e   ; HL al byte siguiente, que es el que toca
	ld d,(hl)			;e10f   ; D, de donde esta cada uno, lo ancho y lo alto
	ld (0d646h),bc		;e110   ; guarda donde esta el dibujo
	ld (0d644h),de		;e114   ; guarda el ancho del dibujo
	dec hl			;e118   ; HL, al byte de antes de donde esta cada uno, lo ancho y lo alto
	pop af			;e119   ; A y banderas otra vez, como en 0xE0E4
	and 0c0h		;e11a   ; A: solo los bits de 0xC0
	ld d,a			;e11c
	ld a,(hl)			;e11d   ; lee el byte que toca
	and 0c0h		;e11e   ; donde esta cada uno, lo ancho y lo alto: solo los bits de 0xC0
	xor d			;e120   ; donde esta cada uno, comparado, bit a bit, con D
	ld d,a			;e121   ; donde esta cada uno, lo ancho y lo alto, a D
	and 080h		;e122   ; donde esta cada uno, lo ancho y lo alto: solo los bits de 0x80
	jr z,mira_si_va_boca_abajo		;e124   ; si: el otro bit
	ld a,080h		;e126   ; 0x80, para guardarloa donde apunta HL
	xor (hl)			;e128   ; 0x80, comparado, bit a bit, con donde esta cada uno
	ld (hl),a			;e129   ; lo guarda donde apunta HL
	ld a,(0d648h)		;e12a   ; que clase de dibujo es
	cp 002h		;e12d   ; que clase de dibujo es: 2?
	jr nz,pinta_el_dibujo_3		;e12f   ; no: adelante, a 0xE150: el alto del dibujo
	push de			;e131   ; guarda DE mientras llama a salta_el_dibujo
	push hl			;e132   ; guarda HL mientras llama a salta_el_dibujo
	call salta_el_dibujo		;e133   ; 128 bytes
	ld a,010h		;e136   ; 0x10, para guardarloa donde apunta HL
pinta_el_dibujo_1:
	ex af,af'			;e138   ; guarda A en el otro juego: 8 vueltas
	ld c,(hl)			;e139
	ld b,008h		;e13a   ; 8 vueltas
pinta_el_dibujo_2:
	rlc c		;e13c   ; C: gira a la izquierda
	rra			;e13e   ; A: a la derecha: el bit 0 sale al acarreo
	djnz pinta_el_dibujo_2		;e13f   ; repite desde 0xE13C, 8 vueltas
	ld (hl),a			;e141   ; lo guarda donde apunta HL
	inc hl			;e142   ; HL al byte siguiente, para la proxima
	ex af,af'			;e143   ; recupera el A guardado
	dec a			;e144   ; 0x10, para guardarloa donde apunta HL - 1
	jr nz,pinta_el_dibujo_1		;e145   ; no: atras, a 0xE138: 8 vueltas
	ld a,020h		;e147
	pop hl			;e149   ; HL otra vez, como en 0xE132
	pop de			;e14a   ; DE otra vez, como en 0xE131
	push af			;e14b   ; guarda A y banderas, que saldra en BC
	ld a,024h		;e14c
	jr pinta_el_dibujo_4		;e14e   ; adelante, a 0xE158: el alto del dibujo
pinta_el_dibujo_3:
	and a			;e150   ; mira si A es cero
	ld a,(0d645h)		;e151   ; el alto del dibujo
	jr nz,pinta_el_dibujo_5		;e154   ; no: adelante, a 0xE15C: izquierda y derecha, en la memoria
	push af			;e156   ; guarda A y banderas: hace falta para otra cosa (el alto del dibujo)
	add a,a			;e157   ; x 2: el alto del dibujo
pinta_el_dibujo_4:
	ld (0d645h),a		;e158   ; guarda el alto del dibujo
	pop af			;e15b   ; A y banderas otra vez: izquierda y derecha, en la memoria
pinta_el_dibujo_5:
	call dale_la_vuelta_al_dibujo		;e15c   ; izquierda y derecha, en la memoria
	ld (0d645h),a		;e15f   ; guarda el alto del dibujo
mira_si_va_boca_abajo:		; El otro bit
	ld a,d			;e162   ; donde esta cada uno, lo ancho y lo alto, a A
	and 040h		;e163   ; donde esta cada uno, lo ancho y lo alto: solo los bits de 0x40
	jr z,que_clase_de_dibujo		;e165   ; si: entero, con mascara o de piezas
	ld a,040h		;e167   ; 0x40, para guardarloa donde apunta HL
	xor (hl)			;e169   ; 0x40, comparado, bit a bit, con donde esta cada uno
	ld (hl),a			;e16a   ; lo guarda donde apunta HL
	ld a,(0d648h)		;e16b   ; que clase de dibujo es
	cp 002h		;e16e   ; que clase de dibujo es: 2?
	jr nz,mira_si_va_boca_abajo_1		;e170   ; no: adelante, a 0xE180: el ancho del dibujo
	call salta_el_dibujo		;e172   ; 128 bytes
	ld d,h			;e175
	ld e,l			;e176
	ld a,004h		;e177
	scf			;e179   ; acarreo: mira_si_va_boca_abajo dice que no
	call pon_el_dibujo_boca_abajo_1		;e17a   ; atras, a 0xDA6F: el ancho del dibujo
	or a			;e17d   ; sin acarreo
	jr mira_si_va_boca_abajo_2		;e17e   ; adelante, a 0xE18C: en la memoria
mira_si_va_boca_abajo_1:
	and a			;e180   ; mira si A es cero
	ld a,(0d644h)		;e181   ; el ancho del dibujo
	jr nz,mira_si_va_boca_abajo_2		;e184   ; no: adelante, a 0xE18C: en la memoria
	push af			;e186   ; guarda A y banderas: hace falta para otra cosa (el ancho del dibujo)
	add a,a			;e187   ; x 2: el ancho del dibujo
	ld (0d644h),a		;e188   ; guarda el ancho del dibujo
	pop af			;e18b   ; A y banderas otra vez: en la memoria
mira_si_va_boca_abajo_2:
	call pon_el_dibujo_boca_abajo		;e18c   ; en la memoria
	ld (0d644h),a		;e18f   ; guarda el ancho del dibujo
que_clase_de_dibujo:		; Entero, con mascara o de piezas
	ld a,(0d648h)		;e192   ; que clase de dibujo es
	and a			;e195   ; es cero? (que clase de dibujo es)
	jr nz,que_clase_de_dibujo_1		;e196   ; no: adelante, a 0xE19D
	call pinta_con_mascara		;e198   ; linea a linea
	jr que_clase_de_dibujo_2		;e19b   ; adelante, a 0xE1AE
que_clase_de_dibujo_1:
	cp 003h		;e19d   ; 3?
	jp nz,pinta_una_pieza		;e19f   ; no: de ocho en ocho puntos, sin correr
	ld hl,le23ch		;e1a2
	ld (hl),000h		;e1a5
	push hl			;e1a7   ; guarda HL mientras llama a pinta_con_mascara
	call pinta_con_mascara		;e1a8   ; linea a linea
	pop hl			;e1ab   ; HL otra vez, como en 0xE1A7
	ld (hl),077h		;e1ac
que_clase_de_dibujo_2:
	pop bc			;e1ae   ; BC, con lo que habia en A y banderas
	pop de			;e1af   ; DE, con lo que habia en BC
	pop hl			;e1b0   ; HL, con lo que habia en DE
	pop af			;e1b1   ; A y banderas, con lo que habia en HL
	ret			;e1b2   ; fin de que_clase_de_dibujo
salta_el_dibujo:		; 128 bytes
	ld hl,(0d646h)		;e1b3   ; donde esta el dibujo
	ld de,00080h		;e1b6   ; 128: para sumarlo
	add hl,de			;e1b9   ; donde esta el dibujo + 128: para sumarlo
	ret			;e1ba   ; fin de salta_el_dibujo
pinta_con_mascara:		; Linea a linea
	ld bc,(0d642h)		;e1bb   ; donde va el dibujo
	ld a,0bfh		;e1bf   ; 0xBF, a comparar con donde va el dibujo, byte alto
	cp b			;e1c1   ; 0xBF, contra donde va el dibujo, byte alto
	call nc,colorea_la_casilla		;e1c2   ; al cambiar de fila
	ld hl,0d645h		;e1c5   ; el alto del dibujo
	ld b,(hl)			;e1c8   ; B, del alto del dibujo
	ld hl,(0d646h)		;e1c9   ; donde esta el dibujo
una_linea_con_mascara:		; La corre y la mezcla
	push bc			;e1cc   ; guarda BC mientras llama a colorea_la_casilla
	ld de,0d9f8h		;e1cd   ; mascara y dibujo mientras se corren
	ld b,000h		;e1d0   ; 0 vueltas
	ld a,(0d644h)		;e1d2   ; el ancho del dibujo
	ld c,a			;e1d5   ; el ancho del dibujo, a C
	push bc			;e1d6   ; guarda BC: el bucle lo gasta
	ldir		;e1d7   ; copia donde esta el dibujo en: mascara y dibujo mientras se corren
	pop bc			;e1d9   ; BC otra vez, como en 0xE1D6
	xor a			;e1da   ; A a cero, y sin acarreo
	ld (de),a			;e1db   ; lo guarda en mascara y dibujo mientras se corren
	inc de			;e1dc   ; DE al byte siguiente de mascara y dibujo mientras se corren
	ldir		;e1dd   ; copia donde esta el dibujo en: mascara y dibujo mientras se corren
	ld (de),a			;e1df   ; lo guarda en mascara y dibujo mientras se corren
	ld a,(0d643h)		;e1e0   ; la linea del dibujo
	cp 0c0h		;e1e3   ; la linea del dibujo: 0xC0?
	jr nc,un_byte_de_dibujo_2		;e1e5   ; no: adelante, a 0xE246: la linea del dibujo
	push hl			;e1e7   ; guarda HL mientras llama a colorea_la_casilla
	ld hl,0d9f8h		;e1e8   ; mascara y dibujo mientras se corren
	push hl			;e1eb   ; guarda HL, que saldra en DE
	ld bc,(0d642h)		;e1ec   ; donde va el dibujo
	push bc			;e1f0   ; guarda BC: el bucle lo gasta
	ld a,c			;e1f1   ; donde va el dibujo, byte bajo, a A
	and 007h		;e1f2   ; donde va el dibujo, byte bajo: solo los bits de 7
	ld b,a			;e1f4   ; donde va el dibujo, byte bajo, a B
	jr z,una_linea_con_mascara_3		;e1f5   ; si: adelante, a 0xE20A: al cambiar de fila
	ld a,(0d644h)		;e1f7   ; el ancho del dibujo
	add a,a			;e1fa   ; x 2: el ancho del dibujo
	inc a			;e1fb   ; el ancho del dibujo + el ancho del dibujo + 1
	inc a			;e1fc   ; el ancho del dibujo + el ancho del dibujo + 1
una_linea_con_mascara_1:
	push bc			;e1fd   ; guarda BC: el bucle lo gasta
	ld b,a			;e1fe   ; el ancho del dibujo + el ancho del dibujo, a B
	push hl			;e1ff   ; guarda HL: el bucle lo gasta
	and a			;e200   ; mira si A es cero
una_linea_con_mascara_2:
	rr (hl)		;e201   ; mascara y dibujo mientras se corren: a la derecha, con el acarreo
	inc hl			;e203   ; HL al byte siguiente de mascara y dibujo mientras se corren
	djnz una_linea_con_mascara_2		;e204   ; repite desde 0xE201, B vueltas
	pop hl			;e206   ; HL otra vez, como en 0xE1FF
	pop bc			;e207   ; BC otra vez, como en 0xE1FD
	djnz una_linea_con_mascara_1		;e208   ; repite desde 0xE1FD, B vueltas
una_linea_con_mascara_3:
	pop bc			;e20a   ; BC otra vez: al cambiar de fila
	ld a,b			;e20b
	and 007h		;e20c   ; A: solo los bits de 7
	call z,colorea_la_casilla		;e20e   ; al cambiar de fila
	exx			;e211   ; cambia al otro juego de registros
	push bc			;e212   ; guarda BC, que saldra en HL
	inc c			;e213
	exx			;e214   ; vuelve a los de antes: el ancho del dibujo
	pop hl			;e215   ; HL, con lo que habia en BC
	pop de			;e216   ; DE, con lo que habia en HL
	ld a,(0d644h)		;e217   ; el ancho del dibujo
	push hl			;e21a   ; guarda HL: el bucle lo gasta
	ld b,a			;e21b   ; el ancho del dibujo, a B
	inc b			;e21c   ; el ancho del dibujo + 1
	ld a,(0d64dh)		;e21d   ; la columna del dibujo
	ld c,a			;e220   ; la columna del dibujo, a C
	push bc			;e221   ; guarda BC: el bucle lo gasta
un_byte_de_mascara:		; Si cae dentro
	bit 5,c		;e222   ; bit 5 de C?
	jp z,un_byte_de_mascara_1		;e224   ; no: adelante, a 0xE22F
	ld a,(de)			;e227   ; lee el byte que toca
	cpl			;e228
	and (hl)			;e229
	ld (hl),a			;e22a   ; lo guarda donde apunta HL
	ld a,l			;e22b
	add a,008h		;e22c   ; A + 8
	ld l,a			;e22e
un_byte_de_mascara_1:
	inc c			;e22f
	inc de			;e230   ; DE al byte siguiente, para la proxima
	djnz un_byte_de_mascara		;e231   ; repite desde 0xE222, B vueltas
	pop bc			;e233   ; BC otra vez, como en 0xE221
	pop hl			;e234   ; HL otra vez, como en 0xE21A
un_byte_de_dibujo:		; Si cae dentro
	bit 5,c		;e235   ; bit 5 de C?
	jp z,un_byte_de_dibujo_1		;e237   ; no: adelante, a 0xE241: la linea del dibujo
	ld a,(de)			;e23a   ; lee el byte que toca
	or (hl)			;e23b
L_E23C:
	ld (hl),a			;e23c   ; lo guarda donde apunta HL
	ld a,l			;e23d
	add a,008h		;e23e   ; A + 8
	ld l,a			;e240
un_byte_de_dibujo_1:
	inc c			;e241
	inc de			;e242   ; DE al byte siguiente, para la proxima
	djnz un_byte_de_dibujo		;e243   ; repite desde 0xE235, B vueltas
	pop hl			;e245   ; HL otra vez: la linea del dibujo
un_byte_de_dibujo_2:
	ld de,0d643h		;e246   ; la linea del dibujo
	ld a,(de)			;e249   ; lee la linea del dibujo
	inc a			;e24a
	ld (de),a			;e24b   ; lo guarda en la linea del dibujo
	pop bc			;e24c   ; BC otra vez, como en 0xE1CC
	dec b			;e24d
	jp nz,una_linea_con_mascara		;e24e   ; no: la corre y la mezcla
	xor a			;e251   ; A a cero y Z
	ret			;e252   ; sale con A a cero y Z de un_byte_de_dibujo
colorea_la_casilla:		; Al cambiar de fila
	ld a,(0d64dh)		;e253   ; la columna del dibujo
	bit 5,a		;e256   ; bit 5 de la columna del dibujo?
	jr nz,colorea_la_casilla_1		;e258   ; si: adelante, a 0xE25C: la fila de casillas
	ld c,000h		;e25a
colorea_la_casilla_1:
	call llena_de_color		;e25c   ; la fila de casillas
	ret z			;e25f   ; sale de colorea_la_casilla si llena_de_color vuelve con Z
	ld a,(0d642h)		;e260   ; donde va el dibujo
	and 007h		;e263   ; donde va el dibujo: solo los bits de 7
	jr nz,colorea_la_casilla_2		;e265   ; no: adelante, a 0xE269: 0 vueltas
	dec c			;e267
	ret z			;e268   ; sale de colorea_la_casilla si es cero
colorea_la_casilla_2:
	ld b,000h		;e269   ; 0 vueltas
	ldir		;e26b   ; copia BC bytes de HL a DE
	ret			;e26d   ; fin de colorea_la_casilla
pinta_una_pieza:		; De ocho en ocho puntos, sin correr
	ld hl,(0d646h)		;e26e   ; donde esta el dibujo
	ld bc,(0d642h)		;e271   ; donde va el dibujo
	push bc			;e275   ; guarda BC mientras llama a colorea_la_fila
	ld a,(0d648h)		;e276   ; que clase de dibujo es
	dec a			;e279   ; que clase de dibujo es - 1
	call z,colorea_la_fila		;e27a   ; de la pieza
	pop bc			;e27d   ; BC otra vez: el alto del dibujo
	push bc			;e27e   ; guarda BC mientras llama a colorea_la_fila y cambia_el_modo_de_pintar
	ld a,(0d645h)		;e27f   ; el alto del dibujo
pinta_una_pieza_1:
	ex af,af'			;e282   ; guarda A en el otro juego
	push bc			;e283   ; guarda BC mientras llama a colorea_la_fila
	ld a,b			;e284
	and 007h		;e285   ; A: solo los bits de 7
	call z,colorea_la_fila		;e287   ; de la pieza
	exx			;e28a   ; cambia al otro juego de registros
	push bc			;e28b   ; guarda BC, que saldra en DE
	inc c			;e28c
	exx			;e28d   ; vuelve a los de antes: el ancho del dibujo
	pop de			;e28e   ; DE, con lo que habia en BC
	ld a,(0d644h)		;e28f   ; el ancho del dibujo
	ld b,a			;e292   ; el ancho del dibujo, a B
	nop			;e293
pinta_una_pieza_2:
	ld a,(hl)			;e294   ; lee el byte que toca
	ld (de),a			;e295   ; lo guarda donde apunta DE
	inc hl			;e296   ; HL al byte siguiente, para la proxima
	ld a,e			;e297
	add a,008h		;e298   ; A + 8
	ld e,a			;e29a
	djnz pinta_una_pieza_2		;e29b   ; repite desde 0xE294, B vueltas
	nop			;e29d
	pop bc			;e29e   ; BC otra vez, como en 0xE283
	inc b			;e29f
	ex af,af'			;e2a0   ; recupera el A guardado
	dec a			;e2a1   ; el alto del dibujo - 1
	jr nz,pinta_una_pieza_1		;e2a2   ; no: atras, a 0xE282: de la pieza
	xor a			;e2a4   ; A a cero, para escribe dos instrucciones dentro del bucle
	call cambia_el_modo_de_pintar		;e2a5   ; escribe dos instrucciones dentro del bucle
	nop			;e2a8
	nop			;e2a9
	nop			;e2aa
	ld a,(0d648h)		;e2ab   ; que clase de dibujo es
	cp 002h		;e2ae   ; que clase de dibujo es: 2?
	pop bc			;e2b0   ; BC otra vez: la de la figura
	jp nz,que_clase_de_dibujo_2		;e2b1   ; no: atras, a 0xE1AE
	push hl			;e2b4   ; guarda HL mientras llama a casilla_del_color
	call casilla_del_color		;e2b5   ; la de la figura
	pop hl			;e2b8   ; HL otra vez: 4 vueltas
	ex de,hl			;e2b9   ; HL pasa a DE: la de la figura
	ld a,004h		;e2ba
pinta_una_pieza_3:
	ex af,af'			;e2bc   ; guarda A en el otro juego: 4 vueltas
	ld b,004h		;e2bd   ; 4 vueltas
	ld a,(0d649h)		;e2bf   ; el color del dibujo
	ld c,a			;e2c2   ; el color del dibujo, a C
pinta_una_pieza_4:
	ld a,(de)			;e2c3   ; lee el byte que toca
	xor c			;e2c4   ; el color del dibujo, comparado, bit a bit, con el color del dibujo
	jr nz,pinta_una_pieza_5		;e2c5   ; no: adelante, a 0xE2C8
	xor c			;e2c7   ; el color del dibujo, comparado, bit a bit, con el color del dibujo
pinta_una_pieza_5:
	ld (hl),a			;e2c8   ; lo guarda donde apunta HL
	inc de			;e2c9   ; DE al byte siguiente, para la proxima
	inc hl			;e2ca   ; HL al byte siguiente, para la proxima
	djnz pinta_una_pieza_4		;e2cb   ; repite desde 0xE2C3, 4 vueltas
	ld bc,0001ch		;e2cd   ; 28: para sumarlo
	add hl,bc			;e2d0   ; HL + 28: para sumarlo
	ex af,af'			;e2d1   ; recupera el A guardado
	dec a			;e2d2
	jr nz,pinta_una_pieza_3		;e2d3   ; no: atras, a 0xE2BC: 4 vueltas
	jp que_clase_de_dibujo_2		;e2d5   ; atras, a 0xE1AE
colorea_la_fila:		; De la pieza
	push hl			;e2d8   ; guarda HL mientras llama a llena_de_color
	call llena_de_color		;e2d9   ; la fila de casillas
	jr z,colorea_la_fila_1		;e2dc   ; si: adelante, a 0xE2E5
	dec c			;e2de
	jr z,colorea_la_fila_1		;e2df   ; si: adelante, a 0xE2E5
	ld b,000h		;e2e1
	ldir		;e2e3   ; copia BC bytes de HL a DE
colorea_la_fila_1:
	pop hl			;e2e5   ; HL otra vez, como en 0xE2D8
	ret			;e2e6   ; fin de colorea_la_fila
casilla_del_color:		; La de la figura
	call casilla_de_color		;e2e7   ; HL, el color de ese punto
	push hl			;e2ea   ; guarda HL, que saldra en BC
	exx			;e2eb   ; cambia al otro juego de registros
	pop bc			;e2ec   ; BC, con lo que habia en HL
	exx			;e2ed   ; vuelve a los de antes
	ret			;e2ee   ; fin de casilla_del_color
que_color_y_modo:		; Segun los bits de C
	push bc			;e2ef   ; guarda BC mientras llama a cambia_el_modo_de_pintar
	bit 5,a		;e2f0   ; bit 5 de A?
	jr z,que_color_y_modo_1		;e2f2   ; no: adelante, a 0xE2F9
	and 01fh		;e2f4   ; A: solo los bits de 0x1F
	ld b,a			;e2f6
	jr que_color_y_modo_4		;e2f7   ; adelante, a 0xE31F: que clase de dibujo es
que_color_y_modo_1:
	and 03fh		;e2f9   ; A: solo los bits de 0x3F
	cp 003h		;e2fb   ; 3?
	jr nz,que_color_y_modo_2		;e2fd   ; no: adelante, a 0xE302: escribe dos instrucciones dentro del bucle
	ld b,a			;e2ff
	jr que_color_y_modo_4		;e300   ; adelante, a 0xE31F: que clase de dibujo es
que_color_y_modo_2:
	cp 004h		;e302   ; 4?
	jr nz,que_color_y_modo_3		;e304   ; no: adelante, a 0xE312
	ld b,001h		;e306
	ld a,0ffh		;e308
	call cambia_el_modo_de_pintar		;e30a   ; escribe dos instrucciones dentro del bucle
	nop			;e30d
	nop			;e30e
	nop			;e30f
	jr que_color_y_modo_4		;e310   ; adelante, a 0xE31F: que clase de dibujo es
que_color_y_modo_3:
	ld a,b			;e312
	ld b,000h		;e313
	cp 06ah		;e315   ; 0x6A?
	jr c,que_color_y_modo_4		;e317   ; si: adelante, a 0xE31F: que clase de dibujo es
	inc b			;e319
	cp 07eh		;e31a   ; 0x7E?
	jr c,que_color_y_modo_4		;e31c   ; si: adelante, a 0xE31F: que clase de dibujo es
	inc b			;e31e
que_color_y_modo_4:
	ld a,b			;e31f
	ld (0d648h),a		;e320   ; guarda que clase de dibujo es
	pop bc			;e323   ; BC otra vez, como en 0xE2EF
	ret			;e324   ; fin de que_color_y_modo
llena_de_color:		; La fila de casillas
	call casilla_del_color		;e325   ; la de la figura
	ld a,(0d649h)		;e328   ; el color del dibujo
	and a			;e32b   ; es cero? (el color del dibujo)
	ret z			;e32c   ; sale de llena_de_color si es cero: el color del dibujo
	ld h,d			;e32d
	ld l,e			;e32e
	inc de			;e32f   ; DE al byte siguiente, para la proxima
	ld (hl),a			;e330   ; lo guarda donde apunta HL
	ld a,(0d644h)		;e331   ; el ancho del dibujo
	ld c,a			;e334   ; el ancho del dibujo, a C
	ret			;e335   ; fin de llena_de_color

; ----------------------------------------------------------------------
; DATOS relleno_E336: Sin uso visto
;   0xe336..0xe400  (202 bytes)
DATA_relleno_E336:
	defb 0c9h,0cah,041h,0e2h,01ah,0b6h,077h,07dh,0c6h,008h,06fh,00ch,013h,010h,0f0h,0e1h	; e336  ..A...w}..o.....
	defb 011h,043h,0d6h,01ah,03ch,012h,0c1h,005h,0c2h,0cch,0e1h,0afh,0c9h,03ah,04dh,0d6h	; e346  .C..<........:M.
	defb 0cbh,06fh,020h,002h,00eh,000h,0cdh,025h,0e3h,0c8h,03ah,042h,0d6h,0e6h,007h,020h	; e356  .o ....%..:B... 
	defb 002h,00dh,0c8h,006h,000h,0edh,0b0h,0c9h,02ah,046h,0d6h,0edh,04bh,042h,0d6h,0c5h	; e366  ........*F..KB..
	defb 03ah,048h,0d6h,03dh,0cch,0d8h,0e2h,0c1h,0c5h,03ah,045h,0d6h,008h,0c5h,078h,0e6h	; e376  :H.=.....:E...x.
	defb 007h,0cch,0d8h,0e2h,0d9h,0c5h,00ch,0d9h,0d1h,03ah,044h,0d6h,047h,000h,07eh,012h	; e386  .........:D.G.~.
	defb 023h,07ah,0c6h,008h,057h,010h,0f7h,000h,0c1h,004h,008h,03dh,020h,0deh,0afh,032h	; e396  #z..W......= ..2
	defb 093h,0e2h,032h,09dh,0e2h,03ah,048h,0d6h,0feh,002h,0c1h,0c2h,0aeh,0e1h,0e5h,0cdh	; e3a6  ..2..:H.........
	defb 0e7h,0e2h,0e1h,0ebh,03eh,004h,008h,006h,004h,03ah,049h,0d6h,04fh,01ah,0a9h,020h	; e3b6  ....>....:I.O.. 
	defb 001h,0a9h,077h,013h,023h,010h,0f6h,001h,01ch,000h,009h,008h,03dh,020h,0e7h,0c3h	; e3c6  ..w.#.......= ..
	defb 0aeh,0e1h,0e5h,0cdh,025h,0e3h,028h,007h,00dh,028h,004h,006h,000h,0edh,0b0h,0e1h	; e3d6  ....%.(..(......
	defb 0c9h,0cdh,090h,0ddh,0e5h,0d9h,0c1h,0d9h,0c9h,0c5h,0cbh,06fh,028h,005h,0e6h,01fh	; e3e6  ...........o(...
	defb 047h,018h,026h,0e6h,03fh,0feh,003h,020h,003h,047h	; e3f6  G.&.?.. .G

; ======================================================================
; CODIGO 0xe400..0xe42d  (45 bytes)
; ======================================================================


arranque:		; Pila, RAM, interrupcion y la primera musica
	ld a,001h		;e400   ; 1, para el color del borde de la BIOS
	ld (0f3ebh),a		;e402   ; guarda el color del borde de la BIOS
	call 00072h		;e405   ; BIOS INIGRP - Switches to SCREEN 2 (high resolution screen with 256*192 pixels)
	di			;e408   ; sin interrupciones mientras: un byte
	ld sp,0d227h		;e409   ; un byte
	ld a,(0f310h)		;e40c   ; las ranuras del juego
	out (0a8h),a		;e40f   ; las ranuras de las cuatro paginas
	ld hl,0e450h		;e411
	ld de,07b0ch		;e414
	ld bc,00992h		;e417   ; 2450 bytes
	ldir		;e41a   ; copia BC bytes de HL a DE
	call 0eed0h		;e41c   ; los dibuja en la copia y los manda a la VRAM
	call prepara_la_interrupcion		;e41f   ; tabla de 257 bytes a 0x84 y modo 2
	di			;e422   ; sin interrupciones mientras: colores traducidos y puntos
	call 03f00h		;e423   ; colores traducidos y puntos
	call 03900h		;e426   ; tres voces, hasta que se pulse una tecla
	ei			;e429   ; vuelven las interrupciones, y con ellas la musica
	jp partida_nueva		;e42a   ; menu, y todo a cero

; ----------------------------------------------------------------------
; DATOS relleno_E42D: Relleno entre rutinas
;   0xe42d..0xe430  (3 bytes)
DATA_relleno_E42D:
	defb 000h,081h,07eh	; e42d

; ======================================================================
; CODIGO 0xe430..0xe438  (8 bytes)
; ======================================================================


byte_del_lado:		; Ocho mas alla
	ret nc			;e430   ; sale de byte_del_lado si no hay acarreo
	push af			;e431   ; guarda A y banderas: hace falta para otra cosa
	ld a,l			;e432
	add a,008h		;e433   ; A + 8
	ld l,a			;e435
	pop af			;e436   ; A y banderas otra vez, como en 0xE431
	ret			;e437   ; fin de byte_del_lado

; ----------------------------------------------------------------------
; DATOS suelto_E438: 8 bytes que nadie usa
;   0xe438..0xe440  (8 bytes)
DATA_suelto_E438:
	defb 02bh,07dh,0c6h,008h,06fh,013h,0c9h,07eh	; e438  +}..o..~

; ======================================================================
; CODIGO 0xe440..0xe44c  (12 bytes)
; ======================================================================


a_que_sala_va:		; Segun el numero de la que tiene
	ld a,(hl)			;e440   ; lee el byte que toca
	cp 00dh		;e441   ; en que sala del mapa esta: 0x0D?
	jp z,sala_de_al_lado		;e443   ; si: izquierda o derecha
	ld a,(0d73ch)		;e446   ; que clase de sala es
	jp sale_por_un_lado_2		;e449   ; atras, a 0xD92B: la Y del monstruo

; ----------------------------------------------------------------------
; DATOS relleno_E44C: Relleno entre rutinas
;   0xe44c..0xe450  (4 bytes)
DATA_relleno_E44C:
	defb 081h,07eh,081h,07eh	; e44c
